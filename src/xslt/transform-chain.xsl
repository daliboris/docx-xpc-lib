<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:xs="http://www.w3.org/2001/XMLSchema"
 xmlns:map="http://www.w3.org/2005/xpath-functions/map"
 xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
 exclude-result-prefixes="xs map xd"
 version="3.0">
 <xd:doc scope="stylesheet" xml:lang="en">
  <xd:desc>
   <xd:p>Applies a sequence of stylesheets, each to the result of the previous one, in a single transformation.</xd:p>
   <xd:p>A chain of p:xslt steps rebuilds the whole document between the steps; this stylesheet avoids it.</xd:p>
  </xd:desc>
 </xd:doc>
 <xd:doc scope="stylesheet" xml:lang="cs">
  <xd:desc>
   <xd:p>Použije posloupnost šablon, každou na výsledek předchozí, v jediné transformaci.</xd:p>
   <xd:p>Řetězec kroků p:xslt mezi kroky vytváří celý dokument znovu; tato šablona se tomu vyhne.</xd:p>
  </xd:desc>
 </xd:doc>

 <xd:doc xml:lang="en">
  <xd:desc>Stylesheets in the order of use: maps with the keys href (absolute URI) and parameters (optional map; a string key is a name without a namespace).</xd:desc>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Šablony v pořadí použití: mapy s klíči href (absolutní URI) a parameters (nepovinná mapa; řetězcový klíč je jméno bez jmenného prostoru).</xd:desc>
 </xd:doc>
 <xsl:param name="stylesheets" as="map(xs:string, item()*)*" required="yes"/>

 <xd:doc xml:lang="en">
  <xd:desc>Runs the chain on the source document.</xd:desc>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Spustí řetězec na zdrojovém dokumentu.</xd:desc>
 </xd:doc>
 <xsl:template match="/">
  <xsl:sequence select="fold-left($stylesheets, ., function($document, $stylesheet) {
    transform(map {
     'stylesheet-location' : $stylesheet?href,
     'source-node' : $document,
     'stylesheet-params' : map:merge(($stylesheet?parameters, map {})[1] ! (let $parameters := . return
       map:keys($parameters) ! map:entry(if (. instance of xs:QName) then . else QName('', .), $parameters(.)))),
     'delivery-format' : 'document'
    })?output
   })"/>
 </xsl:template>

</xsl:stylesheet>
