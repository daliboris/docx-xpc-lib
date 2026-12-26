<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
 exclude-result-prefixes="xd"
 version="3.0">
 <xd:doc scope="stylesheet" xml:lang="en">
  <xd:desc>Removes the namespace declarations that an element and its attributes do not use. Word declares tens of them on the root and every copied element would carry them through all following steps. Use it only after the revisions are processed: runs in w:ins with a date in another namespace would keep this namespace and ooxml-group-following-runs.xsl, which compares serialized w:rPr, would not join them with their neighbours.</xd:desc>
 </xd:doc>
 <xd:doc scope="stylesheet" xml:lang="cs">
  <xd:desc>Odstraní deklarace jmenných prostorů, které prvek ani jeho atributy nepoužívají. Word jich na kořeni deklaruje desítky a každý kopírovaný prvek by je nesl všemi dalšími kroky. Používejte ji až po zpracování revizí: běhům ve w:ins s datem v jiném jmenném prostoru by tento prostor zůstal a ooxml-group-following-runs.xsl, která porovnává serializované w:rPr, by je nesloučila se sousedními.</xd:desc>
 </xd:doc>

 <xsl:mode on-no-match="shallow-copy"/>

 <xd:doc xml:lang="en">
  <xd:desc>Copies an element with the used namespaces only.</xd:desc>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Zkopíruje prvek jen s použitými jmennými prostory.</xd:desc>
 </xd:doc>
 <xsl:template match="*">
  <xsl:copy copy-namespaces="no">
   <xsl:apply-templates select="@* | node()"/>
  </xsl:copy>
 </xsl:template>
</xsl:stylesheet>
