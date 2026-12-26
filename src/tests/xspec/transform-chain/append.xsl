<?xml version="1.0" encoding="UTF-8"?>
<!-- Test fixture: appends its parameter to the text of the root, so that the order of the stylesheets is visible -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
 <xsl:param name="text" select="'-'"/>
 <xsl:template match="/*"><xsl:copy><xsl:value-of select="., $text" separator=""/></xsl:copy></xsl:template>
</xsl:stylesheet>
