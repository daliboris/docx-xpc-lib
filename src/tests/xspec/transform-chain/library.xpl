<?xml version="1.0" encoding="UTF-8"?>
<!-- Test fixture: a library from which transform-chains-generate.xsl makes chains -->
<p:library xmlns:p="http://www.w3.org/ns/xproc" xmlns:t="urn:test" xmlns:xlog="https://www.daliboris.cz/ns/xproc/logging/1.0" version="3.0">
 <p:declare-step type="t:step">
  <p:choose>
   <p:when test="$debug">
    <p:xslt><p:with-input port="stylesheet" href="append.xsl"/></p:xslt>
    <xlog:store step="5"/>
    <p:xslt use-when="false()"><p:with-input port="stylesheet" href="off.xsl"/></p:xslt>
    <p:xslt name="second">
     <p:with-input port="stylesheet" href="append.xsl"/>
     <p:with-option name="parameters" select="map {'text' : 'x'}"/>
    </p:xslt>
   </p:when>
   <p:otherwise><t:step-chain/></p:otherwise>
  </p:choose>
 </p:declare-step>
 <p:declare-step type="t:mapped">
  <p:choose>
   <p:when test="$debug">
    <p:xslt><p:with-input port="stylesheet" href="append.xsl"/></p:xslt>
    <p:xslt><p:with-input port="stylesheet" href="character-map-imported.xsl"/></p:xslt>
   </p:when>
   <p:otherwise><t:mapped-chain/></p:otherwise>
  </p:choose>
 </p:declare-step>
 <p:declare-step type="t:without-chain"><p:identity/></p:declare-step>
</p:library>
