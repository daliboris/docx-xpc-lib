<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:xs="http://www.w3.org/2001/XMLSchema"
 xmlns:p="http://www.w3.org/ns/xproc"
 xmlns:f="https://www.daliboris.cz/ns/xslt/functions/transform-chains"
 xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
 exclude-result-prefixes="xs f xd"
 version="3.0">
 <xd:doc scope="stylesheet" xml:lang="en">
  <xd:desc>
   <xd:p>Generates a library with the steps {step}-chain from an XProc step library.</xd:p>
   <xd:p>A chain is generated for every step with p:choose, whose p:when[@test = '$debug'] holds the single p:xslt steps and whose p:otherwise calls {step}-chain.
    The generated step runs the same stylesheets in the same order through transform-chain.xsl.</xd:p>
   <xd:p>Anything in p:when that a chain cannot express ends the transformation with an error.</xd:p>
  </xd:desc>
 </xd:doc>
 <xd:doc scope="stylesheet" xml:lang="cs">
  <xd:desc>
   <xd:p>Z knihovny kroků XProc vygeneruje knihovnu s kroky {krok}-chain.</xd:p>
   <xd:p>Řetězec vznikne pro každý krok s p:choose, jehož p:when[@test = '$debug'] obsahuje jednotlivé kroky p:xslt a jehož p:otherwise volá {krok}-chain.
    Vygenerovaný krok spustí tytéž šablony ve stejném pořadí pomocí transform-chain.xsl.</xd:p>
   <xd:p>Vše, co v p:when nelze řetězcem vyjádřit, ukončí transformaci chybou.</xd:p>
  </xd:desc>
 </xd:doc>

 <xsl:output method="xml" indent="yes"/>
 <xsl:mode on-no-match="fail" name="step"/>

 <xd:doc xml:lang="en"><xd:desc>URI of transform-chain.xsl relative to the library.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>URI šablony transform-chain.xsl relativní ke knihovně.</xd:desc></xd:doc>
 <xsl:param name="chain-stylesheet-href" as="xs:string" required="yes"/>

 <xd:doc xml:lang="en"><xd:desc>The generated library.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>Vygenerovaná knihovna.</xd:desc></xd:doc>
 <xsl:template match="/">
  <xsl:variable name="steps" select="//p:declare-step[p:choose/p:otherwise/*[name() = ancestor::p:declare-step[1]/@type || '-chain']]"/>
  <xsl:if test="empty($steps)">
   <xsl:sequence select="f:error(/*, 'no step calls its chain in p:otherwise')"/>
  </xsl:if>
  <p:library version="3.0">
   <xsl:for-each select="distinct-values($steps/@type ! substring-before(., ':'))">
    <xsl:namespace name="{.}" select="namespace-uri-for-prefix(., $steps[1])"/>
   </xsl:for-each>
   <xsl:comment select="' Generated from ' || tokenize(base-uri(/), '/')[last()] || ' by transform-chains-generate.xsl; do not edit. '"/>
   <xsl:apply-templates select="$steps"/>
  </p:library>
 </xsl:template>

 <xd:doc xml:lang="en"><xd:desc>A step with the chain.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>Krok s řetězcem.</xd:desc></xd:doc>
 <xsl:template match="p:declare-step">
  <xsl:variable name="chain" select="p:choose[p:otherwise/*[name() = current()/@type || '-chain']]"/>
  <xsl:if test="count($chain) ne 1 or count($chain/p:when) ne 1 or $chain/p:when/@test ne '$debug'">
   <xsl:sequence select="f:error(., 'expected one p:choose with one p:when test=&quot;$debug&quot;')"/>
  </xsl:if>
  <xsl:variable name="stylesheets" as="element(p:xslt)*">
   <xsl:apply-templates select="$chain/p:when/*" mode="step"/>
  </xsl:variable>
  <!-- the serialization properties of the last stylesheet belong to the result, transform() would lose its character map -->
  <xsl:variable name="last" select="$stylesheets[last()][f:has-character-map(resolve-uri(@href, base-uri($chain)))]"/>
  <p:declare-step type="{@type}-chain">
   <p:input port="source" primary="true" sequence="true"/>
   <p:output port="result" primary="true" sequence="true"/>
   <xsl:comment> stylesheets to run before and after the chain, in the same transformation </xsl:comment>
   <p:option name="preceding" as="map(*)*" select="()"/>
   <xsl:if test="empty($last)">
    <p:option name="following" as="map(*)*" select="()"/>
   </xsl:if>
   <xsl:variable name="chained" select="$stylesheets except $last"/>
   <!-- a variable for each stylesheet: the list stays readable, also in diffs -->
   <xsl:for-each select="$chained">
    <p:variable name="s{format-integer(position(), '00')}" as="map(*)"
     select="map {{'href' : resolve-uri('{@href}', static-base-uri()){@parameters ! (', ''parameters'' : ' || .)}}}"/>
   </xsl:for-each>
   <p:xslt>
    <p:with-input port="stylesheet" href="{$chain-stylesheet-href}"/>
    <p:with-option name="parameters"
     select="map {{'stylesheets' : ({string-join(('$preceding', (1 to count($chained)) ! ('$s' || format-integer(., '00')), '$following'[empty($last)]), ', ')})}}"/>
   </p:xslt>
   <xsl:for-each select="$last">
    <p:xslt>
     <p:with-input port="stylesheet" href="{@href}"/>
     <xsl:if test="@parameters">
      <p:with-option name="parameters" select="{@parameters}"/>
     </xsl:if>
    </p:xslt>
   </xsl:for-each>
  </p:declare-step>
 </xsl:template>

 <xd:doc xml:lang="en"><xd:desc>Steps switched off, debug dumps and documentation are not a part of the chain.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>Vypnuté kroky, ladicí výpisy a dokumentace do řetězce nepatří.</xd:desc></xd:doc>
 <xsl:template mode="step" priority="2" match="p:*[@use-when = 'false()'] | *[@p:use-when = 'false()'] | *[local-name() = 'store'] 
  | p:if[@test = '$debug'][every $child in * satisfies local-name($child) = 'store'] | p:identity[not(*)] | p:documentation"/>

 <xd:doc xml:lang="en"><xd:desc>One stylesheet of the chain.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>Jedna šablona řetězce.</xd:desc></xd:doc>
 <xsl:template mode="step" match="p:xslt">
  <xsl:variable name="stylesheet" select="p:with-input[@port = 'stylesheet']"/>
  <xsl:variable name="parameters" select="p:with-option[@name = 'parameters']"/>
  <xsl:choose>
   <xsl:when test="@* except (@name, @message) or * except ($stylesheet, $parameters) or $stylesheet/(* | @* except (@port, @href)) or $parameters/(* | @* except (@name, @select))">
    <xsl:sequence select="f:error(., 'only p:with-input port=&quot;stylesheet&quot; with @href and p:with-option name=&quot;parameters&quot; with @select are supported')"/>
   </xsl:when>
   <xsl:when test="count($stylesheet/@href) ne 1 or matches($stylesheet/@href, '[{}'']')">
    <xsl:sequence select="f:error(., 'the stylesheet must have a constant @href')"/>
   </xsl:when>
   <xsl:when test="contains($parameters/@select, '$')">
    <xsl:sequence select="f:error(., 'variables in the parameters are not available in the chain')"/>
   </xsl:when>
  </xsl:choose>
  <p:xslt href="{$stylesheet/@href}">
   <xsl:if test="$parameters">
    <xsl:attribute name="parameters" select="$parameters/@select"/>
   </xsl:if>
  </p:xslt>
 </xsl:template>

 <xd:doc xml:lang="en"><xd:desc>Anything else cannot be a part of the chain.</xd:desc></xd:doc>
 <xd:doc xml:lang="cs"><xd:desc>Cokoli jiného nemůže být součástí řetězce.</xd:desc></xd:doc>
 <xsl:template mode="step" match="*" priority="-1">
  <xsl:sequence select="f:error(., 'a chain cannot contain this step')"/>
 </xsl:template>

 <xd:doc xml:lang="en">
  <xd:desc>Tells whether a stylesheet or a module that it includes or imports uses a character map in the output.</xd:desc>
  <xd:param name="href">Absolute URI of the stylesheet.</xd:param>
  <xd:return>True if it uses one.</xd:return>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Zjistí, zda šablona nebo modul, který vkládá či importuje, používá ve výstupu mapu znaků.</xd:desc>
  <xd:param name="href">Absolutní URI šablony.</xd:param>
  <xd:return>True, pokud ji používá.</xd:return>
 </xd:doc>
 <xsl:function name="f:has-character-map" as="xs:boolean">
  <xsl:param name="href" as="xs:anyURI"/>
  <xsl:variable name="stylesheet" select="doc($href)/*"/>
  <xsl:sequence select="exists($stylesheet/xsl:output/@use-character-maps)
   or (some $module in $stylesheet/(xsl:import | xsl:include) satisfies f:has-character-map(resolve-uri($module/@href, base-uri($module))))"/>
 </xsl:function>

 <xd:doc xml:lang="en">
  <xd:desc>Ends the transformation and names the place.</xd:desc>
  <xd:param name="node">Element that cannot be processed.</xd:param>
  <xd:param name="message">What is wrong.</xd:param>
  <xd:return>Never returns.</xd:return>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Ukončí transformaci a uvede místo.</xd:desc>
  <xd:param name="node">Prvek, který nelze zpracovat.</xd:param>
  <xd:param name="message">Co je špatně.</xd:param>
  <xd:return>Nikdy nevrací hodnotu.</xd:return>
 </xd:doc>
 <xsl:function name="f:error" as="item()*">
  <xsl:param name="node" as="element()"/>
  <xsl:param name="message" as="xs:string"/>
  <xsl:sequence select="error(QName('https://www.daliboris.cz/ns/xslt/functions/transform-chains', 'f:unsupported'),
   $node/ancestor-or-self::p:declare-step[1]/@type || ': ' || name($node) || ' ' || string-join($node/p:with-input/@href, ' ') || ': ' || $message)"/>
 </xsl:function>

</xsl:stylesheet>
