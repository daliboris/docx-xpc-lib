<p:declare-step xmlns:p="http://www.w3.org/ns/xproc"
 xmlns:xs="http://www.w3.org/2001/XMLSchema"
 xmlns:xmeta="https://www.daliboris.cz/ns/xproc/meta/1.0"
 xmlns:xhtml="http://www.w3.org/1999/xhtml"
 version="3.0">

 <p:import href="../includes/meta-xpc-lib/src/xproc/meta-xpc-lib.xpl" />

 <p:documentation>
  <xhtml:section>
   <xhtml:h2>Generates or checks src/xproc/_docx-chains.xpl</xhtml:h2>
   <xhtml:p>Run it after every change of the p:xslt steps in dxd:clean-runs.</xhtml:p>
  </xhtml:section>
 </p:documentation>

 <p:output port="result" primary="true" serialization="map {'indent' : true()}" />

 <p:option name="check" as="xs:boolean" select="false()" />
 <p:option name="base-uri" as="xs:anyURI" select="static-base-uri()" />

 <xmeta:generate-chains base-uri="{$base-uri}" source="../xproc/docx-xpc-lib.xpl" target="_docx-chains.xpl"
  chain-stylesheet-href="../includes/meta-xpc-lib/src/xslt/transform-chain.xsl" check="{$check}" />

</p:declare-step>
