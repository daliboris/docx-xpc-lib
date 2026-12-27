<?xml version="1.0" encoding="UTF-8"?>
<p:library version="3.0"
           xmlns:p="http://www.w3.org/ns/xproc"
           xmlns:dxd="https://www.daliboris.cz/ns/xproc/docx">
   <!-- Generated from docx-xpc-lib.xpl by transform-chains-generate.xsl; do not edit. -->
   <p:declare-step type="dxd:clean-runs-chain">
      <p:input port="source"
               primary="true"
               sequence="true"/>
      <p:output port="result"
                primary="true"
                sequence="true"/>
      <!-- stylesheets to run before and after the chain, in the same transformation -->
      <p:option name="preceding"
                as="map(*)*"
                select="()"/>
      <p:option name="following"
                as="map(*)*"
                select="()"/>
      <p:variable name="s01"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-remove-proofErrors.xsl', static-base-uri())}"/>
      <p:variable name="s02"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-remove-smartTags.xsl', static-base-uri())}"/>
      <p:variable name="s03"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-remove-view-bookmarks.xsl', static-base-uri())}"/>
      <p:variable name="s04"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-group-following-runs.xsl', static-base-uri())}"/>
      <p:variable name="s05"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-group-following-texts.xsl', static-base-uri())}"/>
      <p:variable name="s06"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-move-space-to-another-run.xsl', static-base-uri())}"/>
      <p:variable name="s07"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-remove-duplicated-run-styles.xsl', static-base-uri())}"/>
      <p:variable name="s08"
                  as="map(*)"
                  select="map {'href' : resolve-uri('../Xslt/ooxml-remove-empty-run-styles.xsl', static-base-uri())}"/>
      <p:xslt>
         <p:with-input port="stylesheet"
                       href="../includes/meta-xpc-lib/src/xslt/transform-chain.xsl"/>
         <p:with-option name="parameters"
                        select="map {'stylesheets' : ($preceding, $s01, $s02, $s03, $s04, $s05, $s06, $s07, $s08, $following)}"/>
      </p:xslt>
   </p:declare-step>
</p:library>