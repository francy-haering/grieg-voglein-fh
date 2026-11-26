<?xml version='1.0' encoding='utf-8'?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" xmlns:mei="http://www.music-encoding.org/ns/mei" queryBinding="xslt2" xml:base="file:///C:/Users/franc/miniforge3/envs/seminar/Lib/site-packages/camat/schemas/mei-CMN-5.1.rng"><sch:ns prefix="xi" uri="http://www.w3.org/2001/XInclude"/><sch:ns prefix="teix" uri="http://www.tei-c.org/ns/Examples"/><sch:ns prefix="rng" uri="http://relaxng.org/ns/structure/1.0"/><sch:ns prefix="mei" uri="http://www.music-encoding.org/ns/mei"/><sch:ns prefix="tei" uri="http://www.tei-c.org/ns/1.0"/>
   <sch:pattern id="mei-CMN-att.notationType-notationsubtype-When_notationsubtype-constraint-rule-5">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@notationsubtype]">
         <sch:assert test="@notationtype" id="mei.sch.5608814f5d4f343e">An element with a notationsubtype attribute must have
                a notationtype attribute.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.beamRend-place-check_beam_place-constraint-rule-6">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:beam[@place eq 'mixed' and not(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'][@staff != ./@staff] or descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'][@staff != ancestor::mei:staff/@n])]">
         <sch:assert test="count(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'][@stem.dir]) = count(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'])" role="warning" id="mei.sch.44e06e0daa0b2d6c">Stem directions should be specified for all notes and chords under the
                beam.</sch:assert>
         <sch:assert test="count(distinct-values(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord']/@stem.dir)) != 1" id="mei.sch.0357d6f1410355e1">Opposing stem directions are required for a beam with @place="mixed".</sch:assert>
      </sch:rule>
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:beam[@place eq 'mixed' and (descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'][@staff != ./@staff] or descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'][@staff != ancestor::mei:staff/@n]) and count(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord']/@stem.dir) = count(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord'])]">
         <sch:assert test="count(distinct-values(descendant::mei:*[local-name() eq 'note' or local-name() eq 'chord']/@stem.dir)) != 1" id="mei.sch.ca1773a5a0308aca">Opposing stem directions are required for a beam with @place="mixed".</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-attacca-attacca_start-type_attributes_required-constraint-rule-8">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:attacca[not(ancestor::mei:syllable)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.f36c0162703ed5b5">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-beam-When_not_copyof_beam_content-constraint-rule-9">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:beam[not(@copyof or @sameas)]">
               <sch:assert test="count(descendant::*[local-name()='note' or local-name()='rest' or               local-name()='chord' or local-name()='space']) &gt; 1" id="mei.sch.ddea40e42041f6ad">A beam that contains neither a copyof nor sameas attribute must have at least 2 note, rest, chord, or space
            descendants.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-beamSpan-beamspan_start-_and_end-type_attributes_required-constraint-rule-10">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:beamSpan">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.cb3c958689594994">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.35dbe22c901eae02">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-bend-bend_start-_and_end-type_attributes_required-constraint-rule-11">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:bend">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.40cb190a4c45b870">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.91ddadb625a455ff">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-bracketSpan-bracketSpan_start-_and_end-type_attributes_required-constraint-rule-12">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:bracketSpan">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.9ee2cb21dd50f1c5">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.7fb80392d115f1ea">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-breath-breath_start-type_attributes_required-constraint-rule-13">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:breath">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.f73339582bf34bbe">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-fermata-fermata_start-type_attributes_required-constraint-rule-14">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:fermata">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.288751d490a57dae">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-gliss-gliss_start-_and_end-type_attributes_required-constraint-rule-15">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:gliss">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.9fb68c1be7b75d17">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.82e91121702984fe">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-graceGrp-When_not_copyof_graceGrp_content-constraint-rule-16">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:graceGrp[not(@copyof)]">
               <sch:assert test="count(descendant::*[local-name()='note' or local-name()='rest' or               local-name()='chord' or local-name()='space']) &gt; 0" id="mei.sch.f245c60ece781c02">A graceGrp without a copyof attribute must have at least 1 note, rest, chord, or space
            descendants.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-graceGrp-When_graced-constraint-rule-17">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:graceGrp[@grace]">
               <sch:assert test="not(descendant::mei:*[@grace])" id="mei.sch.794aa5bdd4650286">The grace attribute is not allowed on
            descendants of a graceGrp with a grace attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-hairpin-hairpin_start-_and_end-type_attributes_required-constraint-rule-18">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:hairpin">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.4516d986666f3b59">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.3ba9a064f522115f">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-harpPedal-harpPedal_start-type_attributes_required-constraint-rule-19">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:harpPedal">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.ecea5fd95d859e58">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-lv-lv_start-_and_end-type_attributes_required-constraint-rule-20">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:lv">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.5a438688ef06bf36">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-lv-lv_containing_curve-constraint-rule-21">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:lv[mei:curve[@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or              @endvo or @x or @y or @x2 or @y2]]">
               <sch:assert test="not(@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2)" role="warning" id="mei.sch.6af6582cd843dc98">The visual attributes of the lv element (@bezier, @bulge, @curvedir,
            @lform, @lwidth, @ho, @startho, @endho, @to, @startto, @endto, @vo, @startvo, @endvo,
            @x, @y, @x2, and @y2) will be overridden by visual attributes of the contained curve
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-octave-octave_start-_and_end-type_attributes_required-constraint-rule-22">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:octave">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.7e658b3a2b3ff0d0">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.29b0332733d61ba7">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude">
            <sch:rule context="mei:measure/mei:ossia">
               <sch:assert test="count(mei:*) = count(mei:staff)+count(mei:oStaff)" id="mei.sch.04a15a671f36c576">In a measure, ossia
              may only contain staff and oStaff elements.</sch:assert>
            </sch:rule>
            <sch:rule context="mei:staff/mei:ossia">
               <sch:assert test="count(mei:*) = count(mei:layer)+count(mei:oLayer)" id="mei.sch.75c612348aab4711">In a staff, ossia
              may only contain layer and oLayer elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-pedal-pedal_start-type_attributes_required-constraint-rule-25">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:pedal">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.42a0dedc595edaae">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-repeatMark-repeatMark_start-type_attributes_required-constraint-rule-26">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:repeatMark">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.0e0b7c42342fb36d">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-repeatMark-repeatMark_with_glyph_has_to_be_empty-constraint-rule-27">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:repeatMark[@glyph.num or @glyph.name]">
               <sch:assert test="not(element()) and not(text())" id="mei.sch.e0c4a4da3300348a">When @glyph.name or @glyph.num is present, repeatMark must not have content.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-slur-slur_start-_and_end-type_attributes_required-constraint-rule-28">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:slur">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.f5e9a5680a989490">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.e67ea01ea9ccf6c6">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-slur-slur_containing_curve-constraint-rule-29">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:slur[mei:curve[@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2]]">
               <sch:assert test="not(@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2)" role="warning" id="mei.sch.f9a3cbe0bb1a42a6">The visual attributes of the slur (@bezier, @bulge, @curvedir, @lform,
            @lwidth, @ho, @startho, @endho, @to, @startto, @endto, @vo, @startvo, @endvo, @x, @y,
            @x2, and @y2) will be overridden by visual attributes of the contained curve
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tie-tie_start-_and_end-type_attributes_required-constraint-rule-30">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:tie">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.a04ca70bfc3e70d7">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.f14c2adca4030b16">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tie-tie_containing_curve-constraint-rule-31">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:tie[mei:curve[@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2]]">
               <sch:assert test="not(@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2)" role="warning" id="mei.sch.7568864d907ed6b7">The visual attributes of the tie (@bezier, @bulge, @curvedir, @lform,
            @lwidth, @ho, @startho, @endho, @to, @startto, @endto, @vo, @startvo, @endvo, @x, @y,
            @x2, and @y2) will be overridden by visual attributes of the contained curve
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tupletSpan-tupletSpan_start-_and_end-type_attributes_required-constraint-rule-32">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:tupletSpan">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.ea8f0f3e47d8ab91">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.b0887b8e138c837a">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-mordent-mordent_start-type_attributes_required-constraint-rule-33">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:mordent">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.54a7278c74697e62">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-trill-trill_start-type_attributes_required-constraint-rule-34">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:trill">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.63c32c1da15ae507">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-turn-turn_start-type_attributes_required-constraint-rule-35">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:turn">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.7effb7794b3e9f1a">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-sp-sp_start-type_attributes_required-constraint-rule-36">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:sp[ancestor::mei:layer or ancestor::mei:measure or ancestor::mei:staff][not(ancestor::mei:sp)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.c7922b1ee695fb58">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-sp-sp_start-type_attributes_forbidden-constraint-rule-37">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:sp[not(ancestor::mei:layer or ancestor::mei:measure or ancestor::mei:staff)]">
               <sch:assert test="not(@startid or @endid or @tstamp or @tstamp2 or @tstamp.ges or @tstamp.real or                @startho or @endho or @to or @startto or @endto or @staff or @layer or @place or @plist)" id="mei.sch.03fa66895f2e06c6">Must not have any of the attributes: startid, endid, tstamp, tstamp2, tstamp.ges,
            tstamp.real, startho, endho, to, startto, endto, staff, layer, place, or
            plist.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-stageDir-stageDir_start-type_attributes_required-constraint-rule-38">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:stageDir[ancestor::mei:layer or ancestor::mei:measure or ancestor::mei:staff][not(ancestor::mei:sp)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.26811db570016b18">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-stageDir-stageDir_start-type_attributes_forbidden-constraint-rule-39">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:stageDir[not(ancestor::mei:layer or ancestor::mei:measure or ancestor::mei:staff) or ancestor::mei:sp]">
               <sch:assert test="not(@startid or @endid or @tstamp or @tstamp2 or @tstamp.ges or @tstamp.real or @startho or @endho or @to or                @startto or @endto or @staff or @layer or @place or @plist)" id="mei.sch.4ecc9f69acd041f9">Must not have any of the attributes: startid, endid, tstamp, tstamp2, tstamp.ges,
            tstamp.real, startho, endho, to, startto, endto, staff, layer, place, or
            plist.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-cpMark-cpMark_start-_and_end-type_attributes_required-constraint-rule-40">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:cpMark">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.2cbe0e623c911564">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.f74aad6a6a8c6f3e">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-handShift-new-check_newTarget-constraint-rule-41">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@new">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.9656d171bc8bb200">@new attribute should
                have content.</sch:assert>
               <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:hand/@xml:id" id="mei.sch.40f2b204b614e19f">The value in @new should correspond to the @xml:id attribute of a hand
                element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-handShift-old-check_oldTarget-constraint-rule-42">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@old">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.c79c212d36a69f21">@old attribute should
                have content.</sch:assert>
               <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:hand/@xml:id" id="mei.sch.655b0e1135c6d854">The value in @old should correspond to the @xml:id attribute of a hand
                element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-metaMark-metaMark_start-type_attributes_required-constraint-rule-43">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:metaMark">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.72638d2d17d8e959">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.extSym.names-glyph.name-check_glyph.name-constraint-rule-44">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@glyph.name">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.496f344167288ea2">@glyph.name attribute
                should have content.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.extSym.names-glyph.num-check_glyph.num-constraint-rule-45">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@glyph.num and (lower-case(@glyph.auth) eq 'smufl' or @glyph.uri eq 'http://www.smufl.org/')]">
         <sch:assert role="warning" test="matches(normalize-space(@glyph.num), '^(#x|U\+)E([0-9AB][0-9A-F][0-9A-F]|C[0-9A][0-9A-F]|CB[0-9A-F])$')" id="mei.sch.24e516f039d7375c">SMuFL version 1.18 uses the range U+E000 - U+ECBF.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.facsimile-facs-check_facsTarget-constraint-rule-46">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@facs">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.9d149420b9aa8165">@facs attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[local-name() eq 'surface' or local-name() eq 'zone']/@xml:id" id="mei.sch.966aaa5c85cf735d">Each value in @facs should correspond to the @xml:id attribute of a surface or zone
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-graphic-graphic_attributes-constraint-rule-47">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:zone/mei:graphic">
               <sch:assert role="warning" test="count(mei:*) = 0" id="mei.sch.fe61ac7b29ce4124">Graphic child of zone should not have
            children.</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:symbolDef/mei:graphic">
               <sch:assert role="warning" test="@startid or (@ulx and @uly)" id="mei.sch.5aa0e26551c10c61">Graphic should have either a
            startid attribute or ulx and uly attributes.</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:graphic[not(ancestor::mei:symbolDef or ancestor::mei:zone)]">
               <sch:assert role="warning" test="not(@ulx or @uly)" id="mei.sch.5c64dd7f1e7c5061">Graphic should not have @ulx or @uly
            attributes.</sch:assert>
               <sch:assert role="warning" test="not(@ho or @vo)" id="mei.sch.e2d3b33744b66f40">Graphic should not have @ho or @vo
            attributes.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-fing-fing_start-type_attributes_required-constraint-rule-50">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:fing[not(ancestor::mei:fingGrp)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.35eb5aefe66ddb54">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-fing-stack_exclusion-constraint-rule-51">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:fing">
               <sch:assert test="not(descendant::mei:stack)" id="mei.sch.ab5152e37a4890f3">The stack element is not allowed as a
            descendant of fing.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-fingGrp-require_fingeringLike_children-constraint-rule-52">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:fingGrp">
               <sch:assert test="count(mei:fing) + count(mei:fingGrp) &gt; 1" id="mei.sch.5de87c2017857f16">At least 2 fing or fingGrp
            elements are required.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude">
            <sch:rule context="mei:fingGrp[not(ancestor::mei:fingGrp)][@tstamp or @startid]">
               <sch:assert test="not(child::mei:*[@tstamp or @startid])" id="mei.sch.7856a99627ffb568">When @tstamp or @startid is
              present on fingGrp, its child elements cannot have a @tstamp or @startid
              attribute.</sch:assert>
            </sch:rule>
            <sch:rule context="mei:fingGrp[not(ancestor::mei:fingGrp)][not(@tstamp or @startid)]">
               <sch:assert test="count(descendant::mei:*[@tstamp or @startid]) = count(child::mei:*[local-name()='fing' or local-name()='fingGrp'])" id="mei.sch.1ff2d9558c9ab1c5">When @tstamp or @startid is not present on fingGrp, each of its child elements must
              have a @tstamp or @startid attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-manifestation-check_singleton-constraint-rule-55">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:manifestation[@singleton eq 'true']">
               <sch:assert test="not(mei:itemList)" id="mei.sch.7f0215d37451be5f">Item children are not permitted when @singleton
            equals "true".</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-manifestation-check_singleton_availability-constraint-rule-56">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:manifestation[@singleton eq 'false'] | mei:manifestation[not(@singleton)]">
               <sch:assert test="not(mei:availability)" id="mei.sch.037d1aa7ae70b5d7">Availability is only permitted when @singleton equals "true".</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.geneticState-check_changeState.targets-constraint-rule-57">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@state">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.c310b57a9c6304eb">@state attribute should
            have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:genState/@xml:id" id="mei.sch.67704b1f24961aa4">The value in @state should correspond to the @xml:id attribute of a genState (genetic state)
            element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.accidental.ges-accid.ges-check_accid_duplication-constraint-rule-58">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@accid.ges">
         <sch:assert role="warning" test="not(. eq ../@accid)" id="mei.sch.46a6d5956e5a98af">The value of @accid.ges should
                not duplicate the value of @accid.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.note.ges-extremis_disallows_gestural_pitch-constraint-rule-59">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:note[@extremis]">
         <sch:assert test="not(@pname.ges) and not(@oct.ges)" id="mei.sch.1ca52121032b3daf">When the @extremis attribute is used,
            the @pname.ges and @oct.ges attributes are not allowed.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.harm.log-chordref-check_chordrefTarget-constraint-rule-60">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@chordref">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.a46dccdc71b31ee7">@chordref attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:chordDef/@xml:id" id="mei.sch.bb1e1da5eae3ddba">The value in @chordref should correspond to the @xml:id attribute of a chordDef
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-harm-harm_start-type_attributes_required-constraint-rule-61">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:harm">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.a0265e09f9438622">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-attUsage-context_attribute_requires_content-constraint-rule-62">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@context">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.6fce4e8f44131439">@context attribute should
            contain an XPath expression.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-category-category_id-constraint-rule-63">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:category">
               <sch:assert test="@xml:id" role="warning" id="mei.sch.63e9f2f578157b91">To be addressable, the category element must
            have an xml:id attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-change-check_change-constraint-rule-64">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:change">
               <sch:assert test="@isodate or mei:date" id="mei.sch.1fbdebd68e50ddf0">The date of the change must be recorded in an
            isodate attribute or date element.</sch:assert>
               <sch:assert test="@resp or mei:respStmt[mei:name or mei:corpName or mei:persName]" role="warning" id="mei.sch.8cdd14119b1c16e0">It is recommended that the agent responsible for the change be recorded
            in a resp attribute or in a name, corpName, or persName element in the respStmt
            element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-componentList-checkComponentList-constraint-rule-65">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:componentList">
               <sch:assert test="every $i in ./child::mei:*[not(local-name()='head')] satisfies             $i/local-name() eq ./parent::mei:*/local-name()" id="mei.sch.d4dc8b6e445dd46b">Only child elements of the same name as the parent of the componentList are
            allowed.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-componentList-checkComponents-constraint-rule-66">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:componentList[mei:*[@comptype]]">
               <sch:assert role="warning" test="count(mei:*[@comptype]) = count(mei:*[local-name() ne 'head'])" id="mei.sch.a2db861223e9e5ec">When any child
            element has a comptype attribute, it is recommended that comptype appear on all child
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-contents-checkContentsLabels-constraint-rule-67">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:contents[mei:label]">
               <sch:assert role="warning" test="count(mei:label) = count(mei:contentItem)" id="mei.sch.ea809f7ef9e86d53">When labels
            are used, usually each content item has one.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-handList-checkHandListLabels-constraint-rule-68">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:handList[mei:label]">
               <sch:assert role="warning" test="count(mei:label) = count(mei:hand)" id="mei.sch.98636c5eca52dbec">When labels are used,
            usually each hand has one.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-history-history_restriction-constraint-rule-69">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:history[parent::mei:work or parent::mei:expression or parent::mei:manifestation[not(@singleton='true')]]">
               <sch:assert test="not(mei:acquisition or mei:provenance or mei:exhibHist or mei:treatHist or mei:treatSched)" id="mei.sch.a8d301c86a5f513d">The elements acquisition, provenance, exhibHist, treatHist and treatSched are not permitted at the work or expression level and are only permitted at the manifestation level, if the manifestation is a manifestation singleton.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-incipCode-Check_incipCode_form_mimetype-constraint-rule-70">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:incipCode">
               <sch:assert test="@form or @mimetype" id="mei.sch.4e516e0a7ca112e4">incipCode must have a form or mimetype
            attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-meiHead-check_meiHead_type-constraint-rule-71">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:meiHead[@type eq 'music']">
               <sch:assert test="ancestor::mei:mei" id="mei.sch.f960b540570b7107">The meiHead type attribute can have the value 'music'
            only when the document element is "mei".</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:meiHead[@type eq 'corpus']">
               <sch:assert test="ancestor::mei:meiCorpus" id="mei.sch.0065208136d9d664">The meiHead type attribute can have the value
            'corpus' only when the document element is "meiCorpus".</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:meiHead[@type eq 'independent']">
               <sch:assert test="not(ancestor::mei:*)" id="mei.sch.308ec6dd15e09aef">The meiHead type attribute can have the value
            'independent' only when the document element is "meiHead".</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-patch-check_attached_position-constraint-rule-74">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:patch">
               <sch:assert test="(parent::mei:folium and @attached.to = ('recto','verso')) or              (parent::mei:bifolium and @attached.to = ('outer.recto','inner.verso','inner.recto','outer.verso'))" id="mei.sch.f1a84c73725c7d3c">The allowed positions of a patch depend on its parent element.</sch:assert>
               <sch:assert test="count(child::node()) gt 0" id="mei.sch.85d62e09dba88372">A patch element must contain either a folium
            or a bifolium element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-source-check_source_target-constraint-rule-75">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:source/@target">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.54b2e755799d6a49">@target attribute should
            have content.</sch:assert>
               <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[local-name()              eq 'source' or local-name() eq 'manifestation']/@xml:id or matches($i, '^([a-z]+://|\.{1,2}/)')" id="mei.sch.602955930c0d2d2f">Each value in @target should correspond to the @xml:id attribute of a source or
            manifestation element or be an external URI.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tagUsage-context_attribute_requires_content-constraint-rule-76">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@context">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.ad6bb743fa5ebb31">@context attribute should
            contain an XPath expression.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-termList-checkTermListLabels-constraint-rule-77">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:termList[mei:label]">
               <sch:assert role="warning" test="count(mei:label) = count(mei:term)" id="mei.sch.941ba93b8f0a3338">When labels are used,
            usually each term has one.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.instrumentIdent-instr-check_instrTarget-constraint-rule-78">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@instr">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.4649614e551931fd">@instr attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:instrDef/@xml:id" id="mei.sch.a6fd8d5096cbef65">The value in @instr should correspond to the @xml:id attribute of an instrDef
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.midiInstrument-One_of_instrname_or_instrnum-constraint-rule-79">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@midi.instrname]">
         <sch:assert test="not(@midi.instrnum)" id="mei.sch.fcdc667c72a2394b">Only one of @midi.instrname and @midi.instrnum
            allowed.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.midiInstrument-One_of_patchname_or_patchnum-constraint-rule-80">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@midi.patchname]">
         <sch:assert test="not(@midi.patchnum)" id="mei.sch.10ebb48d0c11c804">Only one of @midi.patchname and @midi.patchnum
            allowed.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.componentType-comptype-checkComponentType-constraint-rule-81">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@comptype]">
         <sch:let name="elementName" value="local-name()"/>
         <sch:assert test="ancestor::mei:componentList" id="mei.sch.7e6c730634496658">The comptype attribute may occur on
                <sch:value-of select="$elementName"/> only when it is a descendant of a
                componentList.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-catchwords-check_catchwords_inline-constraint-rule-82">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:catchwords">
               <sch:assert test="ancestor::mei:physDesc" id="mei.sch.2d10880c1472be68">The catchwords element may only appear as a
            descendant of the physDesc element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-locusGrp-check_locusGrp_inline-constraint-rule-83">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:locusGrp">
               <sch:assert test="ancestor::mei:physDesc or parent::mei:contentItem or              ancestor::mei:source[ancestor::mei:componentList[ancestor::mei:sourceDesc or              ancestor::mei:sourceList or ancestor::mei:workList]]" id="mei.sch.de3ca97a70570899">The locusGrp element may only appear as a descendant of a physDesc element, a
            contentItem element, or a source element that is a component of another source or
            work.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-secFolio-check_secFolio_inline-constraint-rule-84">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:secFolio">
               <sch:assert test="ancestor::mei:physDesc" id="mei.sch.ee85942dca131389">The secFolio element may only appear as a
            descendant of the physDesc element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-signatures-check_signatures_inline-constraint-rule-85">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:signatures">
               <sch:assert test="ancestor::mei:physDesc" id="mei.sch.7f3b39862cfcc75e">The signatures element may only appear as a
            descendant of the physDesc element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.alignment-check_whenTarget-constraint-rule-86">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@when">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.ecf46346611763ad">@when attribute should
            have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:when/@xml:id" id="mei.sch.c5c534405decf247">A
            value in @when should correspond to the @xml:id attribute of a when
            element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-avFile-avFile_child_of_clip-constraint-rule-87">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:clip/mei:avFile">
               <sch:assert test="count(mei:*) = 0" id="mei.sch.93ee94dc891cfaa0">An avFile child of clip cannot have
            children.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-clip-betype_required_when_begin_or_end-constraint-rule-88">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:clip[@begin or @end]">
               <sch:assert role="warning" test="@betype or ancestor::mei:*[@betype]" id="mei.sch.761ed61022e1f8f4">When @begin or @end
            is used, @betype should appear on clip or one of its ancestors.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-recording-betype_required_when_begin_or_end-constraint-rule-89">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:recording[@begin or @end]">
               <sch:assert role="warning" test="@betype" id="mei.sch.85000649b07b77d9">When @begin or @end is used, @betype should be
            present.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-when-check_when_interval-constraint-rule-90">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:when[@interval]">
               <sch:assert test="@since" id="mei.sch.eae0700ca8365e58">@since must be present when @interval is used.</sch:assert>
               <sch:assert role="warning" test="every $i in tokenize(@since, '\s+') satisfies substring($i,2)=//mei:when/@xml:id" id="mei.sch.38715e8307288ccf">The value in @since should correspond to the @xml:id attribute of a when
            element.</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:when[matches(@interval, '^[0-9]+$')]">
               <sch:assert test="not(@inttype eq 'time')" id="mei.sch.098d6debb4d35426">When @interval contains an integer value,
            @inttype cannot be 'time'.</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:when[matches(@interval, ':')]">
               <sch:assert test="@inttype eq 'time'" id="mei.sch.a47c741a44428d35">When @interval contains a time value, @inttype must
            be 'time'.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-when-check_when_absolute-constraint-rule-93">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:when[@absolute]">
               <sch:assert role="warning" test="@abstype or ancestor::mei:*[@betype]" id="mei.sch.aa2c0d1fab4ff7d7">When @absolute is
            present, @abstype should be present or @betype should be present on an
            ancestor.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-when-since-check_sinceTarget-constraint-rule-94">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@since">
               <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.4382bdae4a63400e">@since attribute
                should have content.</sch:assert>
               <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:when/@xml:id" id="mei.sch.03056ac3e0ab09dd">The value in @since should correspond to the @xml:id attribute of a when
                element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.attacca.log-target-check_attaccaTarget-constraint-rule-95">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:attacca/@target">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.3a965259fab67e08">@target attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[local-name() eq 'section' or local-name() eq 'mdiv']/@xml:id" id="mei.sch.020e7e1757c5d75c">The value in @target should correspond to the @xml:id attribute of a section or
                mdiv element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.augmentDots-dots-dots_attribute_requires_dur-constraint-rule-96">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@dots]">
         <sch:assert test="@dur" id="mei.sch.d08973620f34b281">An element with a dots attribute must also have a dur
                attribute.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.barring-bar.method-check_barmethod-constraint-rule-97">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@bar.method[parent::*[matches(local-name(), '(staffDef|measure)')]]">
         <sch:assert test="not(. eq 'mensur')" id="mei.sch.7f97f47061555dc2">"mensur" not allowed in this
                context.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.classed-class-check_classURI-constraint-rule-98">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@class">
         <sch:assert test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:category/@xml:id or matches($i, '^([a-z]+://|\.{1,2}/)')" id="mei.sch.40e932b76d85a8ce">The value in @class must either correspond to the @xml:id attribute of a category
                element or be an external URL.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.cleffing.log-clef_shape_requires_clef_line-constraint-rule-99">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[matches(@clef.shape, '[FCG]')]">
         <sch:assert test="@clef.line" id="mei.sch.c7a6f4e4d833d1bc">An 'F', 'C', or 'G' clef requires that its position be
            specified.</sch:assert>
      </sch:rule>
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[matches(@clef.shape, '(TAB|perc)')]">
         <sch:assert test="@lines" id="mei.sch.ab7a719152c1615d">A TAB or percussion clef requires that the number of lines be
            specified.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.clefShape-shape_requires_line-constraint-rule-101">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:clef[matches(@shape, '[FCG]')]">
         <sch:assert test="@line" id="mei.sch.8e62c9a8da1207a3">When @shape is present, @line must also be
            specified.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.custos.log-target-check_custosTarget-constraint-rule-102">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:custos/@target">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.a8fd561a2013df78">@target attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:note/@xml:id" id="mei.sch.33d1d1032c919dd2">The value in @target should correspond to the @xml:id attribute of a note
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.dataPointing-data-check_dataTarget-constraint-rule-103">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@data">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.4a74959a94449644">@data attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[ancestor::mei:music]/@xml:id" id="mei.sch.37461000f4f67f29">The value in @data should correspond to the @xml:id attribute of a descendant of
                the music element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.metadataPointing-decls-check_declsTarget-constraint-rule-104">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@decls">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.a18661835a0367f0">@decls attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[ancestor::mei:meiHead]/@xml:id" id="mei.sch.21974f63f50caf6a">Each value in @decls should correspond to the @xml:id attribute of an element
                within the metadata header.</sch:assert>
         <sch:assert test="every $i in tokenize(., '\s+') satisfies not(substring($i,2)=//mei:term/@xml:id)" id="mei.sch.04a440680ef45392">No value in @decls should correspond to the @xml:id attribute of a classification
                term. Use @class for this purpose.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.extent-extent-check_extent-constraint-rule-105">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@extent[matches(normalize-space(.), '^\d+(\.\d+)?$')]">
         <sch:assert role="warning" test="../@unit" id="mei.sch.ad4a9e27882e6b0b">The @unit attribute is
                recommended.</sch:assert>
      </sch:rule>
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@extent[matches(., '\d+(\.\d+)?\s')]">
         <sch:assert role="warning" test="../@unit" id="mei.sch.439e988c757a6544">Separation into value (@extent) and unit
                (@unit) is recommended.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.handIdent-hand-check_handTarget-constraint-rule-107">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@hand">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.8de64931d89c9973">@hand attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:hand/@xml:id" id="mei.sch.8e9eab45364fb23f">Each value in @hand should correspond to the @xml:id attribute of a hand
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.joined-join-check_joinTarget-constraint-rule-108">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@join">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.4211cc57a5e65c51">@join attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.4290e763878e841a">Each
                value in @join should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.layer.log-def-check_defTarget_layer-constraint-rule-109">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:layer/@def">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.1e01c945f36db7a3">@def attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:layerDef/@xml:id" id="mei.sch.4a4fe43fe9440c50">The value in @def should correspond to the @xml:id attribute of a layerDef
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.lineRend.base-lsegs-check_lsegs-constraint-rule-110">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@lsegs">
         <sch:assert test="matches(../@lform, '(dashed|dotted|wavy)')" id="mei.sch.9985359fd233fc26">@lform attribute
                matching "dashed", "dotted", or "wavy" required.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-copyof-When_copyof_element_empty-constraint-rule-111">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@copyof]">
         <sch:assert test="count(child::*[not(comment() or processing-instruction())]) = 0" id="mei.sch.67d13c3da1ea266d">An
                element with a copyof attribute can only have comment or processing instruction
                descendents.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-copyof-check_copyofTarget-constraint-rule-112">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@copyof">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.8f8c6ed2f99581c2">@copyof attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.426e388ebda4656d">The
                value in @copyof should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-corresp-check_correspTarget-constraint-rule-113">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@corresp">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.00f484f851cb34a4">@corresp attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.7ec8dc892f373e60">Each
                value in @corresp should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-follows-check_followsTarget-constraint-rule-114">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@follows">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.6e109ea868fbf443">@follows attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.101d625e1514e18f">Each
                value in @follows must correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-next-check_nextTarget-constraint-rule-115">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@next">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.baa99b4a4eca4001">@next attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.c2592822e9292e76">Each
                value in @next should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-precedes-check_precedesTarget-constraint-rule-116">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@precedes">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.52cc16d83bfd0675">@precedes attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.cdaf47e358116a95">Each
                value in @precedes must correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-prev-check_prevTarget-constraint-rule-117">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@prev">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.ae4e6b6efc2b8803">@prev attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.333f4a64ad59c5a3">Each
                value in @prev should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-sameas-check_sameasTarget-constraint-rule-118">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@sameas">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.657c7584290945d8">@sameas attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.39cd2718c08d8b5c">Each
                value in @sameas should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.linking-synch-check_synchTarget-constraint-rule-119">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@synch">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.4bc5bab4a7d483b8">@synch attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.a3088dce4ef60552">Each
                value in @synch should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.meiVersion-meiVersion.onlyRoot-constraint-rule-120">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="/mei:*//*">
         <sch:report test="@meiversion" id="mei.sch.c69eb0fb6936f803">The @meiversion attribute is not allowed on elements that are not the document root element.</sch:report>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.name-nymref-check_nymrefTarget-constraint-rule-121">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@nymref">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.942d6c1a4f588727">@nymref attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.3bad0f8f15e8a58d">The
                value in @nymref should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.noteHeads-head.altsym-check_head.altsymTarget-constraint-rule-122">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@head.altsym">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.76dfd5ae8e2e4e44">@head.altsym attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:symbolDef/@xml:id" id="mei.sch.ee8c12bf58e05a74">The value in @head.altsym should correspond to the @xml:id attribute of a symbolDef
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.noteHeads-head.auth-check_head.auth-constraint-rule-123">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[lower-case(@head.auth) eq 'smufl']">
         <sch:assert test="matches(@head.shape, '^#x') or matches(@head.shape, '^U+')" id="mei.sch.b5f935993a8bb415">When
                @head.auth matches 'smufl', @head.shape must contain a numeric glyph reference in
                hexadecimal notation, like "#xE000" or "U+E000".</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.noteHeads-head.shape-check_headshape_num-constraint-rule-124">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[(matches(@head.shape, '#x') or matches(@head.shape, 'U+')) and (lower-case(@head.auth) eq 'smufl')]">
         <sch:assert role="warning" test="matches(normalize-space(@head.shape), '^(#x|U\+)E([0-9AB][0-9A-F][0-9A-F]|C[0-9A][0-9A-F]|CB[0-9A-F])$')" id="mei.sch.8971eb748c9e5195">SMuFL version 1.18 uses the range U+E000 - U+ECBF.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.origin.timestamp.log-origin.tstamp2-origin.tstamp2_requires_origin.tstamp-constraint-rule-125">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@origin.tstamp2]">
         <sch:assert test="@origin.tstamp" id="mei.sch.866471f93cf70b69">When @origin.tstamp2 is used @origin.tstamp must
                also be present.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.partIdent-part-check_part_attr_all-constraint-rule-126">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@part[some $i in tokenize(., '\s+') satisfies (matches($i, '^%all$'))]">
         <sch:assert test="count(tokenize(., '\s+')) = 1" id="mei.sch.c929528ab74f4940">'%all' cannot be mixed with other
                values.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.partIdent-partstaff-check_partstaff_attr_all-constraint-rule-127">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@partstaff[some $i in tokenize(., '\s+') satisfies (matches($i, '^%all$'))]">
         <sch:assert test="count(tokenize(., '\s+')) = 1" id="mei.sch.68f5ba7d5fd88912">'%all' cannot be mixed with other
                values.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.plist-plist-check_plistTarget-constraint-rule-128">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@plist">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.7eb55f0af4ecc5b9">@plist attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.710e1f8ad86ee9a1">Each
                value in @plist should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.ranging-confidence-check_confidence-constraint-rule-129">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@confidence]">
         <sch:assert test="@min and @max" id="mei.sch.3b4a458b0e76ec5b">The attributes @min and @max are required when
                @confidence is present.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.responsibility-resp-check_respTarget-constraint-rule-130">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@resp">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.0db3b7bf04364efd">@resp attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[ancestor::mei:meiHead]/@xml:id" id="mei.sch.7e57e217f6913ffc">The value in @resp should correspond to the @xml:id attribute of an element within
                the metadata header.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.source-source-check_sourceTarget-constraint-rule-131">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@source">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.f3b8f0c4c943eaf8">@source attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*[local-name() eq 'source' or local-name() eq 'manifestation']/@xml:id" id="mei.sch.6240ba389ffa66dc">Each value in @source should correspond to the @xml:id attribute of a source or
                manifestation element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.staff.log-def-check_defTarget_staff-constraint-rule-132">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staff/@def">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.3fbc939741cec1d0">@def attribute should
                have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:staffDef/@xml:id" id="mei.sch.b4c7136920ecff6c">The value in @def should correspond to the @xml:id attribute of a staffDef
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.startEndId-endid-check_endidTarget-constraint-rule-133">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@endid">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.934ee65b180a4310">@endid attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.c4fde944669ea32f">The
                value in @endid should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.startId-startid-check_startidTarget-constraint-rule-134">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@startid">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.5648c4b5f0232d1a">@startid attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:*/@xml:id" id="mei.sch.e81dc91a526925d3">The
                value in @startid should correspond to the @xml:id attribute of an
                element.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern id="mei-CMN-att.stems-stem.sameas-check_stem.sameasTarget-constraint-rule-135">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@stem.sameas">
         <sch:let name="layer.n" value="self::node()/ancestor::mei:layer/@n"/>
         <sch:let name="ref.id" value="substring(.,2)"/>
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.005fa63e0058a0bc">@stem.sameas attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="substring(.,2)=//mei:note[not(ancestor::mei:layer/@n=$layer.n)]/@xml:id" id="mei.sch.afeea6d47ba3fb1c">
                The value in @stem.sameas should correspond to the @xml:id attribute of the linked note
                element of a different layer.</sch:assert>
         <sch:assert role="warning" test="../@dur=//mei:note[@xml:id=$ref.id]/@dur" id="mei.sch.b9880fafc2e31c66">
                The linked notes by @stem.sameas should have the same @dur values.
              </sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-annot-Check_annot_data-constraint-rule-136">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:annot[@data]">
               <sch:assert test="ancestor::mei:notesStmt" id="mei.sch.61b25e18a3ac302b">The @data attribute may only occur on an
            annotation within the notesStmt element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-biblList-checkBiblLabels-constraint-rule-137">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:biblList[mei:label]">
               <sch:assert role="warning" test="count(mei:label) = count(mei:bibl)" id="mei.sch.15b63d063a35c3fd">When labels are used,
            usually each bibliographic item has one.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-caesura-caesura_start-type_attributes_required-constraint-rule-138">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:caesura">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.099f8c0376885c98">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-cb-n-check_cb-constraint-rule-139">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:cb">
               <sch:let name="totalColumns" value="preceding::mei:colLayout[1]/@cols"/>
               <sch:assert test="preceding::mei:colLayout" id="mei.sch.11c200a81e12b31d">Column beginning must be preceded by a
                colLayout element.</sch:assert>
               <sch:assert test="@n &lt;= $totalColumns" id="mei.sch.94dc0bcf4d9172e8">The value of @n should be less than or equal
                to the value of @cols (<sch:value-of select="$totalColumns"/>) of the preceding
                colLayout element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-clef-Clef_position_lines-constraint-rule-140">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:clef[matches(@shape, '[FCG]')][ancestor::mei:staffDef[@lines]]">
               <sch:let name="thisstaff" value="ancestor::mei:staffDef/@n"/>
               <sch:assert test="number(@line) &lt;= number(ancestor::mei:staffDef[@n=$thisstaff and @lines][1]/@lines)" id="mei.sch.022c7820f3657120">The clef position must be less than or equal to the number of lines of an ancestor
            staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-clef-Clef_position_nolines-constraint-rule-141">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:clef[ancestor::mei:staffDef[not(@lines)]]">
               <sch:let name="thisstaff" value="ancestor::mei:staffDef/@n"/>
               <sch:assert test="number(@line) &lt;= number(preceding::mei:staffDef[@n=$thisstaff and @lines][1]/@lines)" id="mei.sch.d8b4f6e650784f69">The clef position must be less than or equal to the number of lines of a preceding
            staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-contributor-check_contributor_role-constraint-rule-142">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:contributor">
               <sch:assert test="not(matches(normalize-space(lower-case(@role)), '(arranger|author|composer|contributor|editor|funder|librettist|lyricist|sponsor)'))" id="mei.sch.59322c7a52aca105">The value of @role must not contain the name of another element available in this
            context.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-dedicatee-check_dedicatee-constraint-rule-143">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:dedicatee">
               <sch:assert test="not(ancestor::mei:dedicatee)" id="mei.sch.4f98b36d352bb0a5">The dedicatee element may not be
            recursively nested.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-dimensions-check_dimensions-constraint-rule-144">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:physDesc/mei:dimensions">
               <sch:assert test="not(count(mei:depth) &gt; 1)" id="mei.sch.af8b1e40b737561f">The depth element may only appear
            once.</sch:assert>
               <sch:assert test="not(count(mei:height) &gt; 1)" id="mei.sch.748294fb1bd38a9c">The height element may only appear
            once.</sch:assert>
               <sch:assert test="not(count(mei:width) &gt; 1)" id="mei.sch.87e78cea1cf70825">The width element may only appear
            once.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-dir-dir_start-type_attributes_required-constraint-rule-145">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:dir[not(ancestor::mei:syllable)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.e90f6327bd6d3d81">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-dynam-dynam_start-type_attributes_required-constraint-rule-146">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:dynam">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.0b48f55131ac290b"> Must have one of
            the attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-dynam-dynam_end-type_attributes-constraint-rule-147">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:dynam[@val2]">
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.4145ec87ef93e272">When @val2 is present, either
            @dur, @dur.ges, @endid, or @tstamp2 must also be present.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-grpSym-check_grpSym_attributes_scoreDef-constraint-rule-148">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:grpSym[parent::mei:scoreDef]">
               <sch:assert test="@startid and @endid and @level" id="mei.sch.3cf7197ba1b3aa73">In scoreDef, grpSym must have startid,
            endid, and level attributes.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-grpSym-check_grpSym_attributes_staffDef-constraint-rule-149">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:grpSym[parent::mei:staffGrp]">
               <sch:assert test="not(@startid or @endid or @level)" id="mei.sch.6fdef46f437a53d0">In staffGrp, grpSym must not have
            startid, endid, or level attributes.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-keyAccid-Check_keyAccidPlacement-constraint-rule-150">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:keyAccid">
               <sch:assert test="(@x and @y) or @pname or @loc" id="mei.sch.dc06a186e3d8c586">One of the following is required: @x and
            @y attribute pair, @pname attribute, or @loc attribute. </sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-keySig-check_keyAccid_oct-constraint-rule-151">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:keySig[mei:keyAccid[@oct]]">
               <sch:assert test="count(mei:keyAccid[@oct]) = count(mei:keyAccid)" id="mei.sch.de9bd851ba87f822">If the @oct attribute
            appears on any keyAccid element, it must be provided on all keyAccid
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-keySig-check_keySig_editorial-constraint-rule-152">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:keySig/mei:*[local-name() eq 'add' or local-name() eq 'corr'             or local-name() eq 'damage' or local-name() eq 'del' or local-name() eq 'orig' or              local-name() eq 'reg' or local-name() eq 'restore' or local-name() eq 'sic' or              local-name() eq 'supplied' or local-name() eq 'unclear']">
               <sch:assert test="count(mei:keyAccid) = count(mei:*)" id="mei.sch.3cc3a2f520aa67d7">Only keyAccid elements are allowed
            here.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-mei-Check_staff-constraint-rule-153">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:*[@staff]">
               <sch:assert test="every $i in tokenize(normalize-space(@staff), '\s+') satisfies $i=//mei:staffDef/@n" id="mei.sch.82ce0b88ef580c15">The values in @staff must correspond to @n attribute of a staffDef
            element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-name-nameParts-constraint-rule-154">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:name">
               <sch:assert role="warning" test="not(mei:geogName or mei:persName or mei:corpName)" id="mei.sch.45f2e8e448083db1">Recommended practice is to use name elements to capture sub-parts of a generic
            name.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-ornam-ornam_start-type_attributes_required-constraint-rule-155">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:ornam">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.d7196bc0e63d8d79">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-phrase-phrase_start-_and_end-type_attributes_required-constraint-rule-156">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:phrase">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.b42e22a0c8456077">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2" id="mei.sch.92c7668b0614911e">Must have one of the attributes:
            dur, dur.ges, endid, or tstamp2.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-phrase-phrase_containing_curve-constraint-rule-157">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:phrase[mei:curve[@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or              @startho or @endho or @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2]]">
               <sch:assert test="not(@bezier or @bulge or @curvedir or @lform or @lwidth or @ho or @startho or @endho or                @to or @startto or @endto or @vo or @startvo or @endvo or @x or @y or @x2 or @y2)" role="warning" id="mei.sch.db4d93a55cb95ca3">The visual attributes of the phrase (@bezier, @bulge, @curvedir, @lform,
            @lwidth, @ho, @startho, @endho, @to, @startto, @endto, @vo, @startvo, @endvo, @x, @y,
            @x2, and @y2) will be overridden by visual attributes of the contained curve
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-relation-FRBR_relation-constraint-rule-158">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:relationList/mei:relation[parent::mei:work or parent::mei:expression or           parent::mei:source or parent::mei:item]">
               <sch:assert test="matches(@rel, 'hasAbridgement') or             matches(@rel, 'hasAbridgement') or             matches(@rel, 'isAbridgementOf') or             matches(@rel, 'hasAdaptation') or             matches(@rel, 'isAdaptationOf') or             matches(@rel, 'hasAlternate') or             matches(@rel, 'isAlternateOf') or             matches(@rel, 'hasArrangement') or             matches(@rel, 'isArrangementOf') or             matches(@rel, 'hasComplement') or             matches(@rel, 'isComplementOf') or             matches(@rel, 'hasEmbodiment') or             matches(@rel, 'isEmbodimentOf') or             matches(@rel, 'hasExemplar') or             matches(@rel, 'isExemplarOf') or             matches(@rel, 'hasImitation') or             matches(@rel, 'isImitationOf') or             matches(@rel, 'hasPart') or             matches(@rel, 'isPartOf') or             matches(@rel, 'hasRealization') or             matches(@rel, 'isRealizationOf') or             matches(@rel, 'hasReconfiguration') or             matches(@rel, 'isReconfigurationOf') or             matches(@rel, 'hasReproduction') or             matches(@rel, 'isReproductionOf') or             matches(@rel, 'hasRevision') or             matches(@rel, 'isRevisionOf') or             matches(@rel, 'hasSuccessor') or             matches(@rel, 'isSuccessorOf') or             matches(@rel, 'hasSummarization') or             matches(@rel, 'isSummarizationOf') or             matches(@rel, 'hasSupplement') or             matches(@rel, 'isSupplementOf') or             matches(@rel, 'hasTransformation') or             matches(@rel, 'isTransformationOf') or             matches(@rel, 'hasTranslation') or             matches(@rel, 'isTranslationOf')" id="mei.sch.81256b30ca733056">Within work, expression, source, or item, the value of the rel attribute must match one
            of the following: hasAbridgement, isAbridgementOf, hasAdaptation, isAdaptationOf,
            hasAlternate, isAlternateOf, hasArrangement, isArrangementOf, hasComplement,
            isComplementOf, hasEmbodiment, isEmbodimentOf, hasExemplar, isExemplarOf, hasImitation,
            isImitationOf, hasPart, isPartOf, hasRealization, isRealizationOf, hasReconfiguration,
            isReconfigurationOf, hasReproduction, isReproductionOf, hasRevision, isRevisionOf,
            hasSuccessor, isSuccessorOf, hasSummarization, isSummarizationOf, hasSupplement,
            isSupplementOf, hasTransformation, isTransformationOf, hasTranslation,
            isTranslationOf</sch:assert>
               <sch:assert test="@target" id="mei.sch.b5efb604d985b590">Within work, expression, source or item, the target attribute
            must be present.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-respStmt-check_respStmt-constraint-rule-159">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:respStmt[not(ancestor::mei:change)]">
               <sch:assert test="(mei:resp and (mei:name or mei:corpName or mei:persName)) or             count(mei:*[@role]) = count(mei:*) and count(mei:*) &gt; 0" role="warning" id="mei.sch.1e3321fa86065263">At least one element pair (a resp element and a name-like element) is
            recommended. Alternatively, each name-like element may have a @role
            attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-rest-Check_restline-constraint-rule-160">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:rest[@line]">
               <sch:let name="thisstaff" value="ancestor::mei:staff/@n"/>
               <sch:assert test="number(@line) &lt;= number(preceding::mei:staffDef[@n=$thisstaff and @lines][1]/@lines)" id="mei.sch.4c8e4f32d83fdc2c">The value of @line must be less than or equal to the number of lines on the
            staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-section-Check_sectionexpansion-constraint-rule-161">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:section[mei:expansion]">
               <sch:assert test="descendant::mei:section|descendant::mei:ending|descendant::mei:rdg" id="mei.sch.a001016982d56ff5">A
            section containing an expansion element must have descendant section, ending, or rdg
            elements.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staff-checkStaff_n-constraint-rule-162">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staff[@n]">
               <sch:let name="thisstaff" value="@n"/>
               <sch:assert test="preceding::mei:staffDef[@n=$thisstaff] or preceding::mei:staff[@n=$thisstaff]/mei:staffDef or mei:staffDef" id="mei.sch.46c8687418b202ad">There must be a preceding staffDef with a matching value of @n, a preceding staff with
            a matching @n value containing a staffDef, or a staffDef child element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_staffDefn-constraint-rule-163">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[not(ancestor::mei:staff)]">
               <sch:let name="thisstaff" value="@n"/>
               <sch:assert test="@n" id="mei.sch.8254f93967a0d18f">StaffDef must have an n attribute.</sch:assert>
               <sch:assert test="@lines or preceding::mei:staffDef[@n=$thisstaff and @lines]" id="mei.sch.6d50ef2dbf2d8b68"> Either
            @lines must be present or a preceding staffDef with the same value for @n and @lines
            must exist.</sch:assert>
               <sch:assert test="count(mei:clef) + count(mei:clefGrp) &lt; 2" id="mei.sch.b255799be020df84">Only one clef or clefGrp is
            permitted.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_ancestor_staff-constraint-rule-164">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[ancestor::mei:staff and @n]">
               <sch:let name="thisstaff" value="@n"/>
               <sch:assert test="ancestor::mei:staff/@n eq $thisstaff" id="mei.sch.bc4ce8dbe82738ec">@n must have the same value as the
            current staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_ancestor_staff_lines-constraint-rule-165">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[ancestor::mei:staff and not(@n)]">
               <sch:let name="thisstaff" value="ancestor::mei:staff/@n"/>
               <sch:assert test="@lines or preceding::mei:staffDef[@n=$thisstaff and @lines]" id="mei.sch.43d4d55624e05009"> Either
            @lines must be present or a preceding staffDef with matching @n value and @lines must
            exist.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_clef_position_staffDef-constraint-rule-166">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[@clef.line and @lines]">
               <sch:assert test="number(@clef.line) &lt;= number(@lines)" id="mei.sch.4dc6f187215a2c87">The clef position must be less
            than or equal to the number of lines on the staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_clef_position_staffDef_nolines-constraint-rule-167">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[@clef.line and not(@lines)]">
               <sch:let name="thisstaff" value="@n"/>
               <sch:let name="stafflines" value="preceding::mei:staffDef[@n=$thisstaff and @lines][1]/@lines"/>
               <sch:assert test="number(@clef.line) &lt;= number($stafflines)" id="mei.sch.e8cd21dd5dd6c065">The clef position must be
            less than or equal to the number of lines on the staff.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_tab_strings_lines-constraint-rule-168">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[@tab.strings and @lines]">
               <sch:let name="countTokens" value="count(tokenize(normalize-space(@tab.strings), '\s'))"/>
               <sch:assert test="$countTokens = @lines" id="mei.sch.158626ade946d25b">The tab.strings attribute must have the same
            number of values as there are staff lines.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffDef-Check_tab_strings_nolines-constraint-rule-169">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffDef[@tab.strings and not(@lines)]">
               <sch:let name="countTokens" value="count(tokenize(normalize-space(@tab.strings), '\s'))"/>
               <sch:let name="thisstaff" value="@n"/>
               <sch:assert test="$countTokens = preceding::mei:staffDef[@n=$thisstaff and @lines][1]/@lines" id="mei.sch.25e3f0454339e0f4">The
            tab.strings attribute must have the same number of values as there are staff
            lines.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude">
            <sch:rule context="mei:staffDef[@lines.color and @lines]">
               <sch:let name="countTokens" value="count(tokenize(normalize-space(@lines.color), '\s'))"/>
               <sch:assert test="$countTokens = 1 or $countTokens = @lines" id="mei.sch.4e7ac7437d02ccfc">The lines.color attribute
              must have either 1) a single value or 2) the same number of values as there are staff
              lines.</sch:assert>
            </sch:rule>
            <sch:rule context="mei:staffDef[@lines.color and not(@lines)]">
               <sch:let name="countTokens" value="count(tokenize(normalize-space(@lines.color), '\s'))"/>
               <sch:let name="thisstaff" value="@n"/>
               <sch:assert test="$countTokens = 1 or $countTokens = preceding::mei:staffDef[@n=$thisstaff and @lines][1]/@lines" id="mei.sch.919438a67c9a2407">The lines.color attribute must have either 1) a single value or 2) the same number of
              values as there are staff lines.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude">
            <sch:rule context="mei:staffDef[@ppq][ancestor::mei:scoreDef[@ppq]]">
               <sch:let name="staffPPQ" value="@ppq"/>
               <sch:let name="scorePPQ" value="ancestor::mei:scoreDef[@ppq][1]/@ppq"/>
               <sch:assert test="($scorePPQ mod $staffPPQ) = 0" id="mei.sch.823bd24d3dd330db">The value of ppq must be a factor of
              the value of ppq on an ancestor scoreDef.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude">
            <sch:rule context="mei:staffDef[@ppq][preceding::mei:scoreDef[@ppq]]">
               <sch:let name="staffPPQ" value="@ppq"/>
               <sch:let name="scorePPQ" value="preceding::mei:scoreDef[@ppq][1]/@ppq"/>
               <sch:assert test="($scorePPQ mod $staffPPQ) = 0" id="mei.sch.4937490a89a754aa">The value of ppq must be a factor of
              the value of ppq on a preceding scoreDef.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-staffGrp-Check_staffGrp_unique_staff_n_values-constraint-rule-174">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:staffGrp">
               <sch:let name="countstaves" value="count(descendant::mei:staffDef)"/>
               <sch:let name="countuniqstaves" value="count(distinct-values(descendant::mei:staffDef/@n))"/>
               <sch:assert test="$countstaves eq $countuniqstaves" id="mei.sch.c773016952323d97">Each staffDef must have a unique value
            for the n attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-symbol-symbolDef_symbol_attributes_required-constraint-rule-175">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:symbol[ancestor::mei:symbolDef]">
               <sch:assert test="@startid or (@x and @y)" id="mei.sch.6467d47fde4bf9d0">In the symbolDef context, symbol must have
            either a startid attribute or x and y attributes.</sch:assert>
               <sch:assert test="@altsym or @glyph.name or @glyph.num" id="mei.sch.d85ae7bf4b39ed35">In the symbolDef context, symbol
            must have one of the following attributes: altsym, glyph.name, or
            glyph.num.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tempo-tempo_in_header_disallow_most_attrs-constraint-rule-176">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:tempo[not(ancestor::mei:score or ancestor::mei:part)]">
               <sch:assert test="not(@*[name() != 'analog' and name() != 'class' and name() != 'label' and name() != 'mm' and name() != 'mm.dots' and name() != 'translit' and name() != 'type' and name() != 'mm.unit' and name() != 'n' and name() != 'xml:base' and name() != 'xml:id' and name() != 'xml:lang'])" id="mei.sch.95bd83d3500cce58">Only analog, class, label, mm, mm.dots, mm.unit, n, translit, type, xml:base, xml:id,
            and xml:lang attributes are allowed when tempo is not a descendant of a score or
            part.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-tempo-tempo_start-type_attributes_required-constraint-rule-177">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:tempo[not(ancestor::mei:syllable) and not(ancestor::mei:work) and not(ancestor::mei:expression) and not(count(ancestor::mei:*) = 0)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real" id="mei.sch.c9bcec49e252ac7a">Must have one of the
            attributes: startid, tstamp, tstamp.ges or tstamp.real.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-term-Check_term_dataTarget-constraint-rule-178">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:term[@data]">
               <sch:assert test="ancestor::mei:classification" id="mei.sch.3340ae9c89279840">The @data attribute may only occur on a
            term which is a descendant of a classification element.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-list-list_type_constraint-constraint-rule-179">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:list[contains(@type,'gloss')]">
               <sch:assert test="count(mei:label) = count(mei:li)" id="mei.sch.a5415dedad025c74">In a list of type "gloss" all items
            must be immediately preceded by a label.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.altSym-altsym-check_altsymTarget-constraint-rule-180">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="@altsym">
         <sch:assert role="warning" test="not(normalize-space(.) eq '')" id="mei.sch.182bb4380b5391d0">@altsym attribute
                should have content.</sch:assert>
         <sch:assert role="warning" test="every $i in tokenize(., '\s+') satisfies substring($i,2)=//mei:symbolDef/@xml:id" id="mei.sch.46932fdb1a9e8041">The value in @altsym should correspond to the @xml:id attribute of a symbolDef
                element.</sch:assert>
         <sch:assert test="not(substring(., 2) eq ancestor::mei:symbolDef/@xml:id)" id="mei.sch.6362a9761ef0cb87">The value
                in @altsym must not correspond to the @xml:id attribute of a symbolDef
                ancestor.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-curve-symbolDef_curve_attributes_required-constraint-rule-181">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:curve[ancestor::mei:symbolDef]">
               <sch:assert test="@startid or (@x and @y)" id="mei.sch.e0d6bd003adbba68">In the symbolDef context, curve must have
            either a startid attribute or x and y attributes.</sch:assert>
               <sch:assert test="@endid or (@x2 and @y2)" id="mei.sch.cbd30176b3127f8d">In the symbolDef context, curve must have
            either an endid attribute or both x2 and y2 attributes.</sch:assert>
               <sch:assert test="@bezier or @bulge" id="mei.sch.f55a2296323f4885">In the symbolDef context, curve must have either a
            bezier or bulge attribute.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern xmlns:rng="http://relaxng.org/ns/structure/1.0" id="mei-CMN-line-line_start-_and_end-type_attributes_required-constraint-rule-182">
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:line[ancestor::mei:symbolDef]">
               <sch:assert test="@startid or (@x and @y)" id="mei.sch.8acfcae7bc43d0d5">When used in the symbolDef context, must have
            either a startid attribute or x and y attributes.</sch:assert>
               <sch:assert test="@endid or (@x2 and @y2)" id="mei.sch.6dbeec6f7f1baf13">When used in the symbolDef context, must have
            either an endid attribute or both x2 and y2 attributes.</sch:assert>
            </sch:rule>
            <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:line[not(ancestor::mei:symbolDef)]">
               <sch:assert test="@startid or @tstamp or @tstamp.ges or @tstamp.real or (@x and @y)" id="mei.sch.17d13597a82b3fe8">When
            used in the score context, must have a startid, tstamp, tstamp.ges or tstamp.real
            attribute or both x and y attributes.</sch:assert>
               <sch:assert test="@dur or @dur.ges or @endid or @tstamp2 or (@x2 and @y2)" id="mei.sch.9ddd088b6f06ec84">When used in
            the score context, must have an endid, dur, dur.ges, or tstamp2 attribute or both x2 and
            y2 attributes.</sch:assert>
            </sch:rule>
         </sch:pattern>
         <sch:pattern id="mei-CMN-att.fTrem.vis-beams.float-check_beams.floating-constraint-rule-184">
      <sch:rule xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" xmlns:xi="http://www.w3.org/2001/XInclude" context="mei:fTrem[@beams and @beams.float]">
         <sch:assert test="@beams.float &lt;= @beams" id="mei.sch.9d1aab72560ee993">The number of floating beams must be less
                than or equal to the total number of beams.</sch:assert>
      </sch:rule>
   </sch:pattern>
   <sch:ns xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" prefix="mei" uri="http://www.music-encoding.org/ns/mei"/>
   <sch:ns xmlns="http://www.tei-c.org/ns/1.0" xmlns:rng="http://relaxng.org/ns/structure/1.0" prefix="xlink" uri="http://www.w3.org/1999/xlink"/>
</sch:schema>