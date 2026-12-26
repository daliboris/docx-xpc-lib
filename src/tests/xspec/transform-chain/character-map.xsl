<?xml version="1.0" encoding="UTF-8"?>
<!-- Test fixture: a stylesheet with a character map in the output -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
 <xsl:output use-character-maps="map"/>
 <xsl:character-map name="map"><xsl:output-character character="a" string="b"/></xsl:character-map>
 <xsl:mode on-no-match="shallow-copy"/>
</xsl:stylesheet>
