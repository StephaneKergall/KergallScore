\version "2.26.0"
\include "settings.ily"
\include "composers.ily"

global = {
  \autoBeamOff
  \mergeDifferentlyHeadedOn
  \mergeDifferentlyDottedOn
  \key a \major
  \time 6/8
  \tempo "Andante"
  \dynamicUp
}

#(set-global-staff-size 11.5 )

tenorSolo = \relative c' {
  \global
  cis2.  \p \< |
  e2.\> |
  cis\!\fermata |
  R2.*2 R2.\fermata
  e,4.  fis4 8 |
  a4. e4 r8 |
  a4. b4 8 |
  d4. cis4 r8 |
  4. d |
  
  fis4. e4 a,8 |
  cis4. b4 d8 |
  cis2. ~ |
  4 r8 r4.
  R2.*5
  
  R2.
  r4. cis ~ |
  cis fis4 cis8 |
  d4. cis4 r8 |
  fis4. 4 cis8 |
  d4. cis4 r8 |
  d4.\< e |
  fis4\! a8 ~ 8 [ gis ] fis |
  e4 cis8 a4 d8 |
  cis4. b4 cis8 |
  
  cis2.
  R2.*8
  
  cis4 e8 a4 gis8 |
  fis4 e8 d4 cis8 |
  b [ cis ] d b4 a8 |
  4. r
  R2.*5
}

tenorVerse = \lyricmode {
  A -- _ ve, 
  
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple -- na,
  a -- ve, a -- ve
  Ma -- ri -- _ _ a_! __
  
  
  Do -- mi -- nus te -- cum,
  Do -- mi -- nus te -- cum,
  be -- ne -- di -- _ cta tu
  in mu -- li -- e -- _ ri -- bus.
  
  Be -- _ ne -- _ di -- cta
  tu in mu -- li -- e -- ri -- bus.
}

TenorPart = << \new Staff \with {
  instrumentName = "Ténor Solo"
  shortInstrumentName = "T.Sl."
  \clef "treble_8"
} \new Voice = "tenorSolo" \tenorSolo
\new Lyrics \with {
  \override VerticalAxisGroup.staff-affinity = #CENTER
} \lyricsto "tenorSolo" \tenorVerse
>>



sopranoOne = \relative c'' {
  \global
  R2.*2 R2.\fermata
  a2.\p \< |
  b\> |
  cis2.\!\fermata |
  R2.*5\pageBreak
  
  R2.*3
  e,4.\p fis4 8 |
  a4. e4 r8 |
  a4. b4 8 |
  d4. cis4 r8 |
  4.\< d |
  fis\! e4 a,8 | \break
  
  cis4. b4 d8 |
  cis2.
  R2.*8 \break
  
  r4. cis4. ~ |
  4. fis4 cis8 |
  d4. cis4 r8 |
  2. |
  b4 8 cis4 r8 |
  d4.\< e |
  fis4\f a8 ~ 8 [ gis ] fis |
  e4\> cis8 a4 d8 |
  cis4.\! b4 cis8 | \break
  
  4. r
  R2.*2
  e4.\p cis4 b8 |
  d4. cis4 r8
  R2.
  fis2.\p\< ~ |
  2.\> |
  e\!\fermata \bar "||" \break
  \time 4/4
  
  
}

sopranoOneVerseOne = \lyricmode {
  A -- _ ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple -- na,
  a -- ve, a -- ve
  Ma -- ri -- _ _ a_!
  
  Do -- mi -- nus te -- cum,
  Do -- _ mi -- nus,
  be -- ne -- di -- _ cta tu
  in mu -- li -- e -- _ ri -- bus.
  
  A -- ve Ma -- ri -- a,
  a -- ve_!
}


sopranoTwo = \relative c' {
  \global
  R2.*2 R2.\fermata
  e2. ~\p \< |
  4.\> e' |
  2.\!\fermata |
  R2.*5
  
  R2.*3
  e,4.\p fis4 8 |
  a4. e4 r8 |
  a4. b4 8 |
  d4 cis8 a4 r8 |
  4.\< d |
  4.\! cis4 a8 |
  
  cis4. b8 d4 |
  cis2.
  R2.*8
  
  r4. cis ~ |
  4. 4 fis,8 |
  4. 4 r8 |
  cis'4. fis4 cis8 |
  d4. cis4 r8 |
  b4.\< cis |
  d4\f fis8 ~ 8 [ e ] d |
  cis4\> 8 a4 d8 |
  cis4.\! b4 e8 |
  
  4. r
  R2.*2
  e4.\p cis4 b8 |
  d4. cis4 r8
  R2.
  d2.\p\< ~ |
  2.\> |
  cis2.\!\fermata |
  
}

sopranoTwoVerseOne = \lyricmode {
  A -- _ ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple _ -- na,
  a -- ve, a -- ve
  Ma -- ri -- _ _ a_!
  
  Do -- mi -- nus te -- cum,
  Do -- mi -- nus te -- cum,
  be -- ne -- di -- _ cta tu
  in mu -- li -- e -- _ ri -- bus.
  
  A -- ve Ma -- ri -- a,
  a -- ve_!
}


altoOne = \fixed c' {
  \global
  R2.*2 R2.\fermata
  e4. \p \< a ~ |
  4.\> gis |
  a2.\!\fermata |
  R2.*5
  
  R2.*3
  e4.\p 4 d8 |
  4. cis4 d8 |
  e4 a8 4 gis8 |
  a4 e8 4 r8 |
  a4.\< a |
  4\! gis8 e4 a8 |
  
  a4. ~ 4 gis8 |
  a2.
  R2.*8
  
  R2.
  fis4. 4 ais8 |
  b4. ais4 r8 |
  2. |
  fis4 b8 ais4 r8 |
  fis4.\< a! |
  a\f d' |
  a4 e8 fis4 a8 |
  4. gis4 a8 |
  
  4. r
  R2.*2
  cis'4.\p a4 gis8 |
  b4. a4 r8
  R2.
  2.\p\< ~ |
  4.\> gis |
  d2.\!\fermata |
}

altoOneVerseOne = \lyricmode {
  A -- _ _ ve,
  A -- ve Ma -- ri -- _ a,
  gra -- _ ti -- a ple _ -- na,
  a -- ve, a -- _ ve
  Ma -- ri -- _ a_!
  
  Do -- mi -- nus te -- cum,
  Do -- _ mi -- nus,
  be -- ne -- di -- cta tu
  in mu -- li -- e -- _ ri -- bus.
  
  A -- ve Ma -- ri -- a,
  a -- _ ve_!
}


altoTwo = \fixed c' {
  \global
  R2.*2 R2.\fermata
  cis2. \p \< |
  d4.\> e |
  2.\!\fermata |
  R2.*5
  
  R2.*3
  cis4.\p fis4 8 |
  e4. ~ 4 d8 |
  cis4. b,4 gis8 |
  fis4 e8 4 r8 |
  e4.\< fis |
  4\! gis8 a4 cis8 |
  
  fis8 [ e fis ] b,4. |
  cis2.
  R2.*8
  
  R2.
  cis4. 4 fis8 |
  d4. fis4 r8 |
  cis4. 4 fis8 |
  4. 4 r8 |
  4.\< cis |
  a4.\f ~ 4 b8 |
  e4 a8 4 d8 |
  a4. e |
  
  4. r
  R2.*2
  cis'4.\p a4 gis8 |
  b4. a4 r8
  R2.
  fis2.\p\< ~ |
  4.\> gis |
  a2.\!\fermata |
  
  
}

altoTwoVerseOne = \lyricmode {
  A -- _ _ ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple _ -- na,
  a -- ve, a -- _ ve
  Ma -- ri -- _ a_!
  
  Do -- mi -- nus te -- cum,
  Do -- mi -- nus te -- cum,
  be -- ne -- di -- cta tu
  in mu -- li -- e -- ri -- bus.
  
  A -- ve Ma -- ri -- a,
  a -- _ ve_!
}


tenorOne = \relative c' {
  \global
  R2.*3
  
  cis2.  \p \< |
  b2.\> |
  a\!\fermata |
  R2.*5
  
  R2.*3
  r4. a ~  \p |
  4. ~ 4 b8 |
  cis4. r4 b8 |
  a4 b8 cis4 d8 |
  e4.\< d4 r8\! |
  fis,4 gis8 cis4 8 |
  a4. e' |
  e2.
  R2.*8
 
  R2.
  ais,4. fis4 8 |
  4 gis8 ais4. ~ |
  4 r8 fis'4. ~ |
  4 fis,8 4 r8 |
  d'4.\< cis |
  fis\f ~ 4 b,8 |
  cis4 8 4 d8 |
  a4. b |
  
  a4. r |
  R2.*4
  e'4.\p cis4 b8 |
  d2.\< ~ |
  2.\> |
  e\!\fermata |
}

tenorOneVerseOne = \lyricmode {
  A -- _ ve,
  
  A -- _ ve Ma -- ri -- _ _ _ _ a,
  a -- _ ve Ma -- ri _ -- a_!
  
  Do -- mi -- nus te -- _ cum, __
  Do -- mi -- nus,
  be -- ne -- di -- cta tu
  in mu -- li -- e -- ri -- bus.
  
  A -- ve Ma -- ri -- a_!
}

tenorTwo = \relative c {
  \global
  R2.*2 R2.\fermata
  e2. ~\p \< |
  2.\> |
  cis'2.\!\fermata |
  R2.*5
  
  R2.*3
  a4.\p fis4 d8 |
  a'4. 4 r8 |
  4. e4 8 |
  a4. ~ 4 b8 |
  cis4.\< a4 r8\! |
  fis4 d8 a'4 8 |
  4 fis8 b4. |
  a2.
  R2.*8
  
  R2.
  ais4. 4 cis8 |
  b4. cis ~ |
  4 r8 r4. |
  d4 b8 fis4 r8 |
  d'4.\<  a |
  d\f 4 r8 |
  r4 e,8 a4 8 |
  cis4 d8 e4. |
  
  e, r
  R2.*4
  cis'4.\p a4 gis8 |
  fis2.\< ~ |
  4.\> d |
  a'2. \!\fermata |
}

tenorTwoVerseOne = \lyricmode {
  A -- ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple -- na,
  a -- ve, a -- _ ve
  Ma -- ri -- _ _ a_!
  
  Do -- mi -- nus te -- cum, __
  te -- _ cum,
  be -- ne -- di -- cta
  in mu -- li -- e -- _ ri -- bus.
  
  A -- ve Ma -- ri -- _ a_!
}


bassOne = \fixed c, {
  \global
  R2.*2 R2.\fermata
  a2.\p \< |
  e'\> |
  2.\!\fermata |
  R2.*5
  R2.*3
  e'4.\p d'4 8 |
  e'4. 4 r8 |
  4. 4 8 |
  fis'4 gis'8 a'4 r8 |
  4.\< 4. |
  d''4.\! cis''4 a'8 |
  fis'8 [ cis' d' ] e'4. |
  2.
  R2.*8
  
  R2.
  fis'4. 4 8 |
  4. fis4 r8 |
  4. ais4 fis8 |
  b4. fis'4 r8 |
  b'4.\< a'! |
  4.\f fis'4 gis'8 |
  a'4 cis'8 fis'4 8 |
  e'4. gis' |
  
  cis'4. r
  R2.*4
  a4.\p a' |
  2.\< ~ |
  4.\> b' |
  cis''2.\!\fermata |
}

bassOneVerseOne = \lyricmode {
  A -- _ ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple -- _ na,
  a -- ve, a -- ve
  Ma -- ri -- _ a_!
  
  Do -- mi -- nus te -- cum,
  Do -- mi -- nus te -- cum,
  be -- ne -- di -- _ cta
  tu in mu -- li -- e -- ri -- bus.
  
  A -- ve, a -- _ ve_!
}


bassTwo = \fixed c, {
  \global
  R2.*2 R2.\fermata
  a2.\p \< |
  e\> |
  a\!\fermata |
  R2.*5
  R2.*3
  a4.\p d'4 8 |
  a4. 4 r8 |
  cis'4. e'4 8 |
  fis'4 gis'8 a'4 r8 |
  4\< gis'8 fis'4 e'8 |
  d'4.\! a4 r8 |
  r4 a'8 e'4. |
  a2.
  R2.*8
  
  R2.
  fis4. ais4 fis8 |
  b4. fis'4 r8 |
  2. ~ |
  4 8 4 r8 |
  b'4.\< a'! |
  d'4.\f fis'4 gis'8 |
  a'4 8 fis'4 d'8 |
  e'4. 4. |
  
  cis'4. r
  R2.*5
  d'2.\p\< ~ |
  2.\> |
  a\!\fermata |
  
}

bassTwoVerseOne = \lyricmode {
  A -- _ ve,
  A -- ve Ma -- ri -- a,
  gra -- ti -- a ple -- _ na,
  a -- _ ve, __ _ a -- ve
  Ma -- ri -- a_!
  
  Do -- mi -- nus te -- cum,
  Do -- mi -- nus,
  be -- ne -- di -- _ cta
  tu in mu -- li -- e -- ri -- bus.
  
  A -- ve_!
}



ChoeurPart = \new ChoirStaff \with {
	midiInstrument = "choir aahs"
} <<
  \new Staff = "choirStaffOne" \with {
    instrumentName = "Soprano 1"
    shortInstrumentName = "S1."
    \consists "Ambitus_engraver"
  }  \new Voice = "sopranoOne" {\sopranoOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "sopranoOne" \sopranoOneVerseOne

  \new Staff = "choirStaffTwo" \with {
    instrumentName = "Soprano 2"
    shortInstrumentName = "S2."
    \consists "Ambitus_engraver"
  }  \new Voice = "sopranoTwo" {\sopranoTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "sopranoTwo" \sopranoTwoVerseOne

  \new Staff = "choirStaffThree" \with {
    instrumentName = "Alto 1"
    shortInstrumentName = "A1."
    \consists "Ambitus_engraver"
  }  \new Voice = "altoOne" {\altoOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "altoOne" \altoOneVerseOne

  \new Staff = "choirStaffFour" \with {
    instrumentName = "Alto 2"
    shortInstrumentName = "A2."
    \consists "Ambitus_engraver"
  }  \new Voice = "altoTwo" {\altoTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "altoTwo" \altoTwoVerseOne

  \new Staff = "choirStaffFive" \with {
    instrumentName = "Ténor 1"
    shortInstrumentName = "T1."
    \consists "Ambitus_engraver"
    \clef "treble_8"
  }  \new Voice = "tenorOne" {\tenorOne }
  \new Lyrics = "tenorOneLyrics" \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "tenorOne" \tenorOneVerseOne
  
  \new Staff = "choirStaffSix" \with {
    instrumentName = "Ténor 2"
    shortInstrumentName = "T2."
    \consists "Ambitus_engraver"
    \clef "treble_8"
  }  \new Voice = "tenorTwo" {\tenorTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "tenorTwo" \tenorTwoVerseOne

  \new Staff = "choirStaffSeven" \with {
    instrumentName = "Basse 1"
    shortInstrumentName = "B1."
    \consists "Ambitus_engraver"
    \clef bass
  }  \new Voice = "bassOne" {\bassOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "bassOne" \bassOneVerseOne

  \new Staff = "choirStaffEight" \with {
    instrumentName = "Basse 2"
    shortInstrumentName = "B2."
    \consists "Ambitus_engraver"
    \clef bass
  }  \new Voice = "bassTwo" {\bassTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "bassTwo" \bassTwoVerseOne
>>

rightOne = \relative c' {
  \global
  \oneVoice
  R2.*2 R2.\fermata
  <cis e a>2. |
  <d a' b>4. <e gis e'> |
  <e a cis e>2. \fermata |
  \clef bass
  \voiceOne d,4. ( fis |
  e ~ 4 ) r8 |
  a4. ( <gis b> |
  d' cis4 ) r8 |
  4. d ~ |
  <d fis> <cis e>4 a8 |
  cis4. b |
  cis ~ 4 r8 |
  \clef treble e4. fis4 8 |
  <e a>4. e4 r8 |
  a4. b4 8 |
  d4. cis4 r8 |
  4. <a d> |
  <d fis> <cis e>4 a8 |
  cis4. b4 d8 |
  cis2. |
  cis,4. fis4 cis8 |
  d4. cis ~ |
  4. fis4 cis8 |
  d4. cis |
  d e |
  <d fis>2. |
  \oneVoice
  <cis e>4. a4 <d a fis>8 |
  <cis a>4. <b gis> |
  <cis a>
  \voiceOne
  cis' ~ |
  4. <cis fis>4 <ais cis>8 |
  <b d>4. <ais cis>4 r8 |
  cis4. fis4 cis8 |
  <b d>4. <ais cis>4 r8 |
  <b d>4. <cis e> |
  <d fis>4 <fis a>8 ~ 8 [ <e gis> <d fis> ] |
  e4 cis8 a4 d8 |
  <a cis>4. b4 cis8 |
  \clef bass
  
  e,4. cis |
  d4 e8 4 cis8 |
  b4. ~ 4 a8 |
  \clef treble
  <cis' e>4. <a cis>4 <gis b>8 |
  <b d>4. <a cis>4 r8
  R2.
  <fis' a>2. ~ |
  2. |
  <cis e>\fermata |
}

rightTwo = \relative c {
  \global
  s2.*6
  cis4. d |
  d cis4 r8 |
  e2. |
  <fis a>4 <e b'>8 <e a>4 r8 |
  <e a>4. <fis a>4. ~ |
  4. a4 8 |
  4. ~ 4 gis8 |
  a4. ~ 4 r8 |
  cis4. e4 d8 |
  4. cis4 d8 |
  e4. a4 gis8 |
  a4 e8 4 d8 |
  e4. fis |
  a4 gis8 a4 8 |
  4. ~ 4 gis8 |
  a2. |
  ais,4. cis4 ais8 |
  b4. ais ~ |
  4. cis4 ais8 |
  b4. ais |
  b cis |
  a ~ 4 b8 |
  s2.*2
  s4. r4. |
  fis'4. 4 8 |
  4. 4 r8 |
  ais2. |
  fis4. 4 r8 |
  4. a! |
  4. ~ 4 b8 |
  cis4 a8 fis4 <fis a>8 |
  e4. gis4 e8 |
  
  <a, e>2. ~ |
  <a fis>4 ~ a8 ~ 4. ~ |
  4. ~ 8 [ gis a ] |
  4. s4. |
  s4. s4 r8
  R2.
  <a' fis>2. ~ |
  4. gis |
  <a e>2. |
}

leftOne = \relative c {
  \global
  R2.*2 R2.\fermata
  <e a>2.\p |
  <e b'> |
  <e a cis> \fermata |
  s2.*5
  s2. |
  s4. \oneVoice e4. ~ |
  \voiceOne e4. ~ 4 r8 |
  a4.\p 4. |
  4. 4 b8 |
  a4. e'4 b8 |
  a4 b8 cis4 b8 |
  cis4. a |
  4 b8 cis4 8 |
  a4 fis8 b4. |
  <a e>2. |
  fis\pp |
  2. ~ |
  4. 4. |
  2. ~ |
  4. a! |
  s2.*2 |
  e2. ~ |
  
  4. r |
  <ais cis> q4 8 |
  fis4 gis8 <ais cis>4. ~ |
  4. <fis cis'> |
  <fis d'>4 ~ <fis b>8 <fis cis'>4 r8 |
  d'4. cis |
  <d fis> ~ 4 b8 |
  e4 8 cis4 d8 |
  cis4 d8 e4. |
  
  \oneVoice
  cis,4.\pp a |
  d4 a8 fis'4 e8 |
  d [ cis b ] e4. |
  a, r
  R2.
  \voiceOne
  <cis' e>4. <cis a>4 <gis b>8 |
  <fis a>2.\p |
  4. <b d,> |
  <a cis>2.\fermata |
  
  
}

leftTwo = \relative c {
  \global
  \autoBeamOn
  R2.*2 R2.
  a2. |
  e |
  a |
  \oneVoice
  4. ( d, |
  a'4. ~ 4 ) r8 |
  cis4. ( e, |
  fis4 gis8 a4 ) r8 |
  4. fis4 e8 |
  d4. a' |
  fis'8 cis d s4. |
  \voiceTwo
  a4. ~ 4 r8 |
  a4. d |
  a2. |
  cis4. e |
  fis4 gis8 a4 r8 |
  4 gis8 fis4 e8 |
  d4. a' |
  
  fis8 cis d e4. |
  a,2. |
  fis4. ais4 fis8 |
  b4. fis4 r8 |
  4. ais4 fis8 |
  b4. fis4 r8 |
  b4. a! |
  d, fis4 gis8 |
  a4. fis4 d8 |
  e2. |
  
  a4. r |
  fis ais4 fis8 |
  b4. fis4 r8 |
  4. ais4 fis8 |
  b4. fis4 r8 |
  b'4. a! |
  d,4. fis4 gis8 |
  a4 cis,8 fis4 d8 |
  e4. 4. |
  
  s2.*5 |
  a,4. s |
  d,2. ~ |
  2. |
  a' |
}

ClavierPart = \new PianoStaff \with {
	instrumentName = "Orgue"
	shortInstrumentName = "Org."
	midiInstrument = "church organ"
	midiMinimumVolume = #0.1
	midiMaximumVolume = #0.3
} <<
  \new Staff = "right" \with {
    \consists Merge_rests_engraver
  } { << \rightOne \\ \rightTwo >> }
  \new Staff = "left" \with {
    \consists Merge_rests_engraver
  } { \clef bass << \leftOne \\ \leftTwo >> }
>>

\tocItemComposer "Ave Maria" "Mendelssohn"
\score {
  \header {
    title = "AVE MARIA"
    composer = \mendelssohn
  }
  <<
    \TenorPart
    \ChoeurPart
    \ClavierPart
  >>
  \layout {}%\context{\Staff \RemoveAllEmptyStaves }}
  \midi {\tempo 4=70 }
}
