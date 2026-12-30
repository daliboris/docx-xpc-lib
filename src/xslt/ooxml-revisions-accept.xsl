<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:math="http://www.w3.org/2005/xpath-functions/math" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl" xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
 exclude-result-prefixes="xs math xd" version="3.0">
 <xd:doc scope="stylesheet">
  <xd:desc>
   <xd:p><xd:b>Created on:</xd:b> May 14, 2024</xd:p>
   <xd:p><xd:b>Author:</xd:b> Boris</xd:p>
   <xd:p />
  </xd:desc>
 </xd:doc>
 <xsl:strip-space elements="*" />
 <xsl:output method="xml" indent="yes" />
 <xsl:mode on-no-match="shallow-copy" />
 <xsl:mode on-no-match="shallow-skip" name="deleted-comment-end" />
 
 <xd:doc xml:lang="en">
  <xd:desc>Whether to leave out the namespaces that an element and its attributes do not use. Word declares tens of them and copying them takes most of the time. Only for a document that will not be stored back to DOCX: values such as mc:Ignorable refer to prefixes that would not be declared.</xd:desc>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Zda vynechat jmenné prostory, které prvek ani jeho atributy nepoužívají. Word jich deklaruje desítky a jejich kopírování zabere většinu času. Jen pro dokument, který se neuloží zpět do DOCX: hodnoty jako mc:Ignorable odkazují na předpony, které by nebyly deklarované.</xd:desc>
 </xd:doc>
 <xsl:param name="remove-unused-namespaces" as="xs:boolean" select="false()" />

 <xd:doc xml:lang="en">
  <xd:desc>Copies an element with the used namespaces only.</xd:desc>
 </xd:doc>
 <xd:doc xml:lang="cs">
  <xd:desc>Zkopíruje prvek jen s použitými jmennými prostory.</xd:desc>
 </xd:doc>
 <xsl:template match="*[$remove-unused-namespaces]" priority="-1">
  <xsl:copy copy-namespaces="no">
   <xsl:apply-templates select="@* | node()"/>
  </xsl:copy>
 </xsl:template>

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_delInstrText_topic_ID0EGGS1.html">See</xd:a>
   </xd:p>
   <w:fldchar w:type="begin" />
   <w:ins>
    <w:r>
     <w:instrText>FORMCHECKBOX</w:instrText>
    </w:r>
    <w:del>
     <w:r>
      <w:delInstrText>FORMFIELDTEXT</w:delInstrText>
     </w:r>
    </w:del>
    <w:fldChar w:type="seperate" /> … <w:fldChar w:type="end" />
   </w:ins>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:delInstrText" />

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_moveTo_topic_ID0EXMJW.html?hl=w%3Amoveto">See</xd:a>
   </xd:p>
   <w:p>
    <w:moveToRangeStart w:id="0" w:name="move1" />
    <w:moveTo w:id="1">
     <w:r>
      <w:t>Some moved text.</w:t>
     </w:r>
    </w:moveTo>
    <w:moveToRangeEnd w:id="0" />
    <w:r>
     <w:t xml:space="preserve">Some text.</w:t>
    </w:r>
    <w:moveFromRangeStart w:id="2" w:name="move1" />
    <w:moveFrom w:id="3">
     <w:r>
      <w:t>Some moved text.</w:t>
     </w:r>
    </w:moveFrom>
    <w:moveFromRangeEnd w:id="2" />
   </w:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:moveToRangeStart | w:moveFromRangeStart | w:moveToRangeEnd | w:moveFromRangeEnd" />

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_moveTo_topic_ID0EXMJW.html?hl=w%3Amoveto">See</xd:a>
   </xd:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:moveFrom" />

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_moveTo_topic_ID0EXMJW.html?hl=w%3Amoveto">See</xd:a>
   </xd:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:moveTo">
  <xsl:apply-templates />
 </xsl:template>

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_rPrChange_topic_ID0E4JSW.html?hl=w%3Arprchange">See</xd:a>
   </xd:p>
   <xd:p>The child element of this element contains the complete set of run properties which were applied to this run before this revision.</xd:p>
   <w:rPr>
    <w:b />
    <w:i />
    <w:rPrChange w:id="0" w:date="01-01-2006T12:00:00" w:author="John Doe">
     <w:rPr>
      <w:i />
     </w:rPr>
    </w:rPrChange>
   </w:rPr>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:rPrChange" />

 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_pPrChange_topic_ID0EXXRW.html?hl=pprchange">See</xd:a>
   </xd:p>
   <xd:p>The child element of this element contains the complete set of paragraph properties which were applied to this paragraph before this revision.</xd:p>
   <w:pPr>
    <w:jc w:val="center" />
    <w:pPrChange w:id="0" w:date="01-01-2006T12:00:00" w:author="John Doe">
     <w:pPr />
    </w:pPrChange>
   </w:pPr>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:pPrChange" />

 <xd:doc>
  <xd:desc>
   <xd:p><xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_Inline_topic_ID0EW2IV.html?hl=w%3Adel">See</xd:a> amd <xd:a href="https://c-rex.net/samples/ooxml/e1/Part3/OOXML_P3_Primer_Revisions_topic_ID0E3PCK.html?hl=w%3Ains">w:ins</xd:a></xd:p>
   <w:p>
    <w:r>
     <w:t xml:space="preserve">The quick brown fox jumps over the </w:t>
    </w:r>
    <w:del>
     <w:r>
      <w:delText>lazy</w:delText>
     </w:r>
    </w:del>
    <w:ins>
     <w:r>
      <w:t>jet lagged</w:t>
     </w:r>
    </w:ins>
    <w:r>
     <w:t xml:space="preserve"> dog.</w:t>
    </w:r>
   </w:p>
   <w:p>
    <w:r>
     <w:t>Some</w:t>
    </w:r>
    <w:ins w:id="0" w:author="Joe Smith" w:date="2006-03-31T12:50:00Z">
     <w:r>
      <w:t>text</w:t>
     </w:r>
    </w:ins>
   </w:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:del | w:delText" />
 
 <xd:doc>
  <xd:desc>
   <xd:p>Deleted comments should stay after accepting revisions.</xd:p>
   <w:del w:id="2" w:author="Boris Lehečka" w:date="2026-07-02T22:22:00Z">
    <w:r w:rsidR="000874C7" w:rsidRPr="00360440" w:rsidDel="00D73FCE">
     <w:delText xml:space="preserve"> </w:delText>
    </w:r>
    <w:commentRangeEnd w:id="1" />
    <w:r w:rsidR="000874C7" w:rsidRPr="00360440" w:rsidDel="00D73FCE">
     <w:rPr>
      <w:rStyle w:val="Odkaznakoment" />
     </w:rPr>
     <w:commentReference w:id="1" />
    </w:r>
   </w:del>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:del[w:commentRangeEnd[let $id := ./@w:id return following-sibling::*[1][self::w:r[w:commentReference/@w:id = $id]]]]" 
  priority="2">
  <xsl:apply-templates mode="deleted-comment-end" />
 </xsl:template>
 
 <xd:doc>
  <xd:desc>
   <xd:p>If deletion contains start and the end of the comment, comment should be deleted.</xd:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:del[let $id := w:commentRangeStart/@w:id return w:commentRangeEnd[@w:id = $id]]" priority="3" />
 
 <xsl:template match="w:rPr[w:del]" />
 
 <xsl:template match="w:ins">
  <xsl:apply-templates />
 </xsl:template>
 
 <xd:doc>
  <xd:desc>
   <xd:p>
    <xd:a href="https://c-rex.net/samples/ooxml/e1/Part4/OOXML_P4_DOCX_del_topic_ID0EMM3V.html?hl=w%3Adel">See</xd:a>
   </xd:p>
   <xd:p>Following paragraph previously formatted with default paragraph style, now formatted wih "Bezmezer" style.</xd:p>
   <w:p>
    <w:pPr>
     <w:pStyle w:val="Bezmezer" />
     <w:pPrChange w:id="7" w:author="Boris Lehečka" w:date="2024-10-16T12:55:00Z">
      <w:pPr />
     </w:pPrChange>
    </w:pPr>
   </w:p>
   <xd:p>This element specifies that the paragraph mark delimiting the end of a paragraph within a WordprocessingML document shall be treated as deleted (i.e. the contents of this paragraph are no longer delimited by this paragraph mark, and are combined with the following paragraph - but those
    contents shall not automatically be marked as deleted) as part of a tracked revision.</xd:p>
   <xd:p>Místo Delimitator_hesel + Heslove_zahlavi má být Delimitator_hesel </xd:p>
   <w:p>
    <w:pPr>
     <w:pStyle w:val="Heslovezahlavi" />
     <w:rPr>
      <w:del w:id="799" w:author="Kateřina Voleková" w:date="2023-01-17T10:05:00Z" />
     </w:rPr>
     <w:pPrChange w:id="800" w:author="Kateřina Voleková" w:date="2023-01-17T10:05:00Z">
      <w:pPr>
       <w:pStyle w:val="Delimitatorhesel" />
      </w:pPr>
     </w:pPrChange>
    </w:pPr>
   </w:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:pPr[w:rPr[w:del]][w:pPrChange]">
  <xsl:copy>
   <xsl:copy-of select="@*" />
   <!--<xsl:apply-templates select="w:pPrChange/*" />-->
   <xsl:apply-templates />
  </xsl:copy>
 </xsl:template>
 
 <xd:doc>
  <xd:desc>
   <xd:p>Completely removed paragraph, i.e. paragraph sign and text (runs).</xd:p>
   <w:p>
    <w:pPr>
     <w:rPr>
      <w:del w:id="8" />
     </w:rPr>
    </w:pPr>
    <w:del w:id="9">
     <w:r w:rsidDel="00537E71">
      <w:delText>Deleted</w:delText>
     </w:r>
     <w:r w:rsidR="00145B73" w:rsidDel="00537E71">
      <w:delText xml:space="preserve"> </w:delText>
     </w:r>
     <w:r w:rsidDel="00537E71">
      <w:delText>paragraph</w:delText>
     </w:r>
    </w:del>
   </w:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:p[w:pPr[w:rPr[w:del]]][not(w:r)][not(w:ins)]" priority="2" />

 <xd:doc>
  <xd:desc>
   <xd:p>Merged paragraph with the following one.</xd:p>
   <w:p>
    <w:pPr>
     <w:rPr>
      <w:del w:id="10" />
     </w:rPr>
    </w:pPr>
    <w:r>
     <w:t>First</w:t>
    </w:r>
    <w:r w:rsidR="00145B73">
     <w:t xml:space="preserve"> </w:t>
    </w:r>
    <w:r>
     <w:t>paragraph</w:t>
    </w:r>
    <w:ins w:id="11">
     <w:r w:rsidR="00537E71">
      <w:t xml:space="preserve"> </w:t>
     </w:r>
    </w:ins>
   </w:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:p[w:pPr[w:rPr[w:del]]][w:r or w:ins]">
  <xsl:copy>
   <xsl:copy-of select="@*" />
   <!--<xsl:apply-templates select="following-sibling::w:p[w:r or w:ins][1]/w:pPr" />
   <xsl:apply-templates select="* except w:pPr" />-->
   <xsl:apply-templates />
   <xsl:apply-templates select="following-sibling::w:p[w:r or w:ins][1]/(* except w:pPr)" />
  </xsl:copy>
 </xsl:template>
 
 <xsl:template match="w:p[preceding-sibling::*[self::w:p[w:pPr[w:rPr[w:del]]][w:r or w:ins]]][1]" />
 
 <xsl:template match="w:p[not(w:pPr[w:rPr[w:del]])]"  priority="2">
  <!-- the nearest preceding paragraph that decides: a kept one, or a merged one (it has already taken the content of this one) -->
  <xsl:variable name="nearest" select="
    preceding-sibling::w:p
    [following-sibling::*[1][self::w:p]]
    [not(w:pPr/w:rPr/w:del) or w:r or w:ins]
    [1]" />
  <xsl:if test="not($nearest/w:pPr/w:rPr/w:del) or empty(preceding-sibling::w:p
    [following-sibling::*[1][self::w:p]]
    [not(w:pPr/w:rPr/w:del)])">
   <xsl:copy>
    <xsl:copy-of select="@*" />
    <xsl:apply-templates />
   </xsl:copy>
  </xsl:if>
 </xsl:template>
 
 <xsl:template match="w:r[w:delTex]" />
 
 <xd:doc>
  <xd:desc>
   <xd:p>Deleted comments should stay after accepting revisions.</xd:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:commentRangeEnd[let $id := ./@w:id return following-sibling::*[1][self::w:r[w:commentReference/@w:id = $id]]]" mode="deleted-comment-end">
  <xsl:copy-of select="." />
 </xsl:template>
 
 <xd:doc>
  <xd:desc>
   <xd:p>Deleted comments should stay after accepting revisions.</xd:p>
  </xd:desc>
 </xd:doc>
 <xsl:template match="w:r[w:commentReference][let $id := w:commentReference/@w:id return preceding-sibling::*[1][self::w:commentRangeEnd/@w:id = $id]]" mode="deleted-comment-end">
  <xsl:copy-of select="." />
 </xsl:template>

</xsl:stylesheet>


