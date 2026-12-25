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

solo = \markup \tiny "SOLO"
tutti = \markup \tiny "TUTTI"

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
  R2.*4 R2.\fermata
  
  
  R1*54
  
  cis1 ~ |
  4. e ~ |
  4. cis\fermata |
  R2.*2 R2.\fermata
  e,4.\mf fis4 8 |
  a4. e4 r8 |
  a4. b4 8 |
  d4. cis4 r8 |
  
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

TenorPart = <<
  \new Staff \with {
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
  e\!\fermata \bar "||" \pageBreak
  \time 4/4
  
  
  \tempo "Con moto"
  R1*4
  cis2\p 4 a8 [ b ]  |
  cis2 2 |\break
  
  R1*2
  cis2\p 4 a8 [ b ] |
  cis2 2
  R1*2\pageBreak
  
  cis2 4 a8 [ b ] |
  cis2 2
  R1*4 \break
  
  cis2\f 4 a8 [ b ] |
  cis2 2
  R1*4 \pageBreak
  
  R1
  fis2\f d4 b |
  g'2 fis4 e |
  d8 [ cis b cis ] d [ e ] fis4 ~ |
  8 [ e ] d4. cis8 b4 ~ |
  8 [ d cis b ] e2 ~ |\break
  
  4 d2 cis8 b |
  cis2 4 4 ~ |
  4 b2 a8 gis |
  a4 cis, r fis'\f |
  d ais b r |
  r fis' d b |
  gis'!1 |\pageBreak
  
  
  fis2 e |
  d r
  R1
  cis2\pp 4 4 |
  2 2 |
  8 [ b a b ] cis [ dis ] e4 ~ |
  2. ~ 8 [ dis ] |
  e4 fis dis2 | \break
  
  cis r |
  2\p 4 a8 [ b ] |
  cis2 4r |
  2 4 a8 [ b ] |
  cis2 4 r
  R1*2
  gis2\p 4 e8 [ fis ] |\pageBreak
  
  
  gis1 |
  1 |
  \bar "||" \tempo "Andante" \time 6/8
  R2. R2.\fermata
  a2.\p\< |
  b\> |
  cis\!\fermata
  R2.*4 \pageBreak
  
  
  R2.*2 |
  r4.
  <<\new Voice = "sopOneSl" {\voiceOne \autoBeamOff
    e^\p^\solo ~ |
    8 8 d cis4 b8 |
    a4. ~ 8 gis fis |
    a4. e8 r r |
  } {\voiceTwo
    s4. |
    s2. |
    e4._\p_\tutti fis4 8 |
    e4. 4 r8 |
  }>>
  \oneVoice a4. b4 8 |\pageBreak
  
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
  
  
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro __ no -- bis,
  
  san -- cta Ma -- ri -- a, __ _
  san -- _ _ _ _ _ _ _
  cta Ma -- ri -- a, san -- _ cta
  Ma -- ri -- a,
  pro no -- _ bis,
  san -- cta Ma -- ri
  -- a, __ _
  nunc, nunc et in ho -- ra
  mor -- _ _ _ tis nos -- træ,
  
  o -- ra pro __ no -- bis,
  o -- ra pro __ no -- bis,
  o -- ra pro __ no -- bis.
  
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
  cis2.\!\fermata
  
  
  R1*4
  gis2\p a4 8 [ gis ] |
  2 2 |
  
  R1*2
  gis2\p a4 8 [ gis ] |
  2 2
  R1*2
  
  gis2 a4 8 [ gis ] |
  2 2
  R1*2
  r2 r4 b4\mf |
  cis\cresc b a gis8 [ fis ] |
  
  eis4 fis8 [ gis ] a [ gis ] fis4 |
  cis'2\! r4 4 ~ |
  4 b2 a8 [ gis ] |
  cis4 fis2 b,4 ~ |
  8 [ d cis b ] ais [ b ] cis4 |
  fis, r r fis |
  
  4 b4. a8 gis4 |
  fis\f fis' d b |
  g'2 fis4 e |
  d8 [ cis b cis ] d [ cis ] d4 ~ |
  8 [ cis ] b4 4. a8 |
  gis [ b a gis ] e'4 cis ~ |
  
  4 d2 cis8 b |
  cis2 4 r
  R1
  4 eis, fis r |
  r2 r4 fis'\f |
  d ais b r |
  cis1 |
  
  
  fis2 cis |
  d fis,4\p 4 |
  b2 2 |
  1 |
  a2 eis |
  fis8\pp [ gis fis gis ] a [ b ] cis4 ~ |
  2 ~ 8 [ bis cis bis ] |
  cis4 dis bis2 |
  
  cis2 r |
  gis\p a4 8 [ gis ] |
  2 4 r |
  2 a4 8 [ gis ] |
  2 4 r
  R1*2
  2\p 4 e8 [ fis ] |
  
  
  gis1 |
  1
  R2.
  R2.\fermata
  e2.\p\< ~ |
  4.\> e' |
  2.\!\fermata
  R2.*4
  
  
  R2.*3
  <<\new Voice = "sopTwoSl" {\voiceOne \autoBeamOff
    cis8^\p^\solo 8 b a4 gis8 |
    a4 r8
  } {\voiceTwo
    s2. |
    e4._\p_\tutti
  }>>
  \oneVoice  fis4 8 |
  a4. e4 r8 |
  a4. b4 8 |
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
  
  
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  
  pro no -- bis
  pec -- ca -- to -- _ _ ri -- bus,
  
  san -- _ _ _ _ _ _ _ cta Ma -- 
  ri -- _ _ a,
  san -- _ cta Ma -- ri -- a, __ _
  san -- _ _ _ _ _ _ _ _ _
  cta Ma -- ri -- a,
  o -- _ ra pro no -- _ bis, o
  -- _ ra nunc et in ho -- ra
  mor -- _ _ _ _ _ _ tis nos -- træ,
  
  o -- ra pro __ no -- bis,
  o -- ra pro __ no -- bis,
  o -- ra pro __ no -- bis.
  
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
  d2.\!\fermata
  
  
  R1*4
  eis2\p fis4 8 [ gis ] |
  eis2 2
  
  R1*2
  eis2\p fis4 8 [ gis ] |
  eis2 2
  R1*2
  
  eis2 fis4 8 [ gis] |
  eis2 2
  R1*2
  r4 fis\mf gis fis |
  eis gis cis d |
  
  cis dis8 [ eis ] fis [ gis ] a4 |
  eis8 [ gis fis eis ] fis [ gis ] a4 ~ |
  8 [ fis eis fis ] gis4 eis |
  fis8 [ e! d cis ] b, [ cis ] d4
  R1
  r4 b\f a fis |
  
  d'2 cis'4 b |
  a8 [ fis gis a ] b4 4 ~ |
  8 [ d' cis' b ] ais [ b ] cis'4 |
  b8 [ ais b fis ] 4 r |
  r2 d4 e8 [ fis ] |
  gis4 a8 [ b ] a [ d' cis' b ] |
  
  a4 gis8 [ a ] b4 e |
  cis'8 [ b a gis ] fis [ gis ] a4 ~ |
  4 gis2 fis8 eis |
  fis4 cis r ais |
  b8 [ g fis e ] d4 r |
  r fis4 4 b |
  eis1 |
  
  
  d'2 cis' |
  b r
  R1
  cis2\pp 4 4 |
  2 4 4 |
  4 4 4 4 |
  e1 ~ |
  2 fis |
  
  eis r |
  2\p fis4 8 [ gis ] |
  eis2 4 r |
  2 fis4 8 [ gis ] |
  eis2 4 r |
  r d cis b, |
  a,8 [ b, ] cis2 fis4 |
  dis2 cis4 e |
  
  
  dis1 |
  e
  R2.
  R2.\fermata
  4.\p \< a ~ |
  a\> gis |
  a2.\!\fermata
  R2.*4
  
  
  r4 a8\p^\solo ~ 8 8 g |
  fis [ e d ] cis4 r8
  R2.
  e4. ~ 8 8 d |
  <<{\voiceOne
    s2. |
    e4._\p_\tutti
  }\new Voice = "aTwoltOneSl" {\voiceTwo \autoBeamOff
    cis8^\p^\solo 8 b a4 gis8 |
    a4 r8
  } >>
  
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
  
  
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  
  pro no -- bis
  pec -- _ _ ca -- to -- _ _ ri -- bus, __
  
  pro __ no -- _ _ _ _ bis,
  san -- cta Ma -- ri -- a __ _
  san -- _ cta __ _ Ma -- ri -- a,
  san -- _ _ _ _
  _ _ _ cta,
  san -- _ _ _ cta Ma -- ri -- a,
  pro no -- bis, Ma -- ri -- a, o
  -- _ ra nunc,
  nunc et in ho -- ra,
  in ho -- ra
  mor -- tis nos -- _ træ,
  
  o -- ra pro __ no -- bis,
  o -- ra pro __ no -- bis,
  o -- ra pro no -- _ bis,
  o -- ra pro no -- bis.
  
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
  a2.\!\fermata
  
  
  R1*4
  cis2\p 4 fis |
  cis2 2
  
  R1*2
  cis2 4 fis |
  cis2 2
  R1*2
  
  cis2 4 fis |
  cis2 2
  R1*4
  
  gis2\f cis'4 fis8 [ gis ] |
  8 [ b a gis ] cis' [ b a gis ] |
  fis [ a gis fis ] eis4 cis' ~ |
  8 [ ais b cis' ]fis4 b8 [ a ] |
  g [ fis ] e4 r2 |
  r4 b4\f a fis |
  
  d'2 cis'4 b |
  a8 [ fis gis a ] b4 4 |
  r2 fis |
  4 b8 [ ais ] b2 ~ |
  4 r r2 |
  r4 e e a8 [ gis ] |
  
  fis4 b b r |
  a8 [ gis fis eis ] fis [ eis ] fis4 |
  4 gis8 [ fis ] eis4 r |
  cis2 fis4 r |
  r2 r4 ais b8 [ g fis e ] fis4 r |
  b1 |
  
  
  e2 a |
  d\p 4 4 |
  2 2 |
  gis!1 |
  fis2 eis |
  fis2 4 cis' |
  ais1\pp |
  cis'2 gis |
  
  gis2 r |
  cis\p 4 fis |
  cis2 4 r |
  2 4 fis |
  cis2 4 r |
  r d cis b, |
  a,8 [ b, ] cis2 4 |
  4 bis, cis4 4 |
  
  
  cis2 bis, |
  cis1
  R2.
  R2.\fermata
  2.\p\< |
  d4.\> e |
  2.\!\fermata
  R2.*3
  r4 e8\p^\solo ~ 8 8 d |
  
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
  
  
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  
  o -- ra pro __ no -- _ _ _ _ _ _ _ bis,
  san -- cta Ma -- ri -- a __ _
  san -- _ cta, Ma -- ri -- _ a, __ san -- cta Ma --
  ri -- _ a,
  san -- cta __ Ma -- ri -- _ a,
  o -- ra pro no -- bis, o
  -- _ ra nunc et in ho -- ra
  mor -- _ tis nos -- træ, __ _
  nos -- _ _  træ,
  
  o -- ra pro no -- bis,
  o -- ra pro no -- bis,
  o -- ra pro no -- _ bis,
  o -- _ ra pro no -- _ bis.
  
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
  e\!\fermata
  
  
  cis2\mf b4 cis |
  a gis fis2 |
  gis a4 b |
  cis2 2 ~ |
  4 r r2
  R1
  
  R1*4
  fis,2 b4 4 |
  cis2 b
  
  R1*3
  r2 r4 cis |
  d\cresc cis b a |
  gis4. 8 fis2 |
  
  r4\! gis4 fis2 |
  eis4 r r2
  R1
  fis'2\f d4 b |
  g'2 fis4 e |
  
  d8 [ fis e d ] cis4 fis8 [ e ] |
  d [ cis b 	a ] gis4 cis |
  4 d8 [ cis b ais ] b4 |
  4 r fis gis!8 [ ais ] |
  b [ cis d cis ] b4. a!8 |
  gis4. a8 b4 cis8 [ d ] |
  e2\f cis4 a |
  
  fis'2. e8 [ d ] |
  cis4 4 4 fis |
  2 cis4 r |
  r2 r4 cis4\f |
  d e fis r |
  r4 4 4 b,8 [ a ] |
  gis2 ~ 8 [ a ] b4 |
  
  
  a2 cis |
  fis, r
  R1
  cis'2\pp 4 4 |
  2 4 4 |
  4 4 4 4 |
  e,2 2 |
  2 gis |
  
  r4 cis\mf b a |
  gis b a r |
  r cis b a |
  gis b a r |
  r cis b a |
  gis a b gis |
  a2 gis4 fis |
  2 e4 cis |
  
  
  dis2 gis |
  1
  R2.
  R2.\fermata
  cis2.\p\< |
  b\> |
  a\!\fermata
  R2.*4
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
  
  
  San -- cta Ma -- ri -- _ a,
  Ma -- _ _ ri -- a, __
  
  
  o -- ra pro no -- bis,
  
  pro no -- bis
  pec -- ca -- to -- ri -- bus,
  
  pro no -- bis,
  san -- cta Ma -- ri -- a, __ _
  san -- _ _ _ cta
  Ma -- ri -- _ _ a,
  san -- _ _ _ _ _ _ _ _ _ cta Ma
  -- ri -- _ a,
  san -- cta Ma -- ri -- a,
  pro no -- _ bis,
  Ma -- ri -- a, __
  o -- _
  _ ra nunc,
  et in ho -- ra,
  in ho -- ra
  mor -- _ tis nos -- træ,
  nos -- træ,
  
  san -- cta Ma -- ri -- _ a,
  ma -- _ ter De -- _ i,
  o -- ra pro no -- _ bis,
  Ma -- ri -- _ a,
  o -- ra pro no -- _ bis.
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
  
  
  cis2\mf b4 cis |
  a gis fis2 |
  gis a4 b |
  cis2 2 ~ |
  4 r r2
  R1
  
  R1*4
  fis,2 b4 4 |
  cis2 b
  
  R1*6
  
  eis,2\f a4 4 |
  gis cis2 fis4 |
  4 r r2 |
  2\f d4 b |
  g'2 fis4 e |
  d cis8 [ b ] cis4 fis, ~ |
  
  8 [ a gis fis ] eis4 gis |
  a b8 [ a ] d2 ~ |
  8 [ b ais b ] cis [ d e cis ] |
  d [ e fis e ] d4. cis8 |
  b4. cis8 e4 r |
  r e\f cis a |
  
  fis'2 gis, |
  a4 cis a fis |
  d'2 cis |
  fis8 [ d cis b ] cis4 r |
  r2 r4 cis |
  d e d r |
  cis2 eis, |
  
  
  fis4 d e!2 |
  b' d,4\p 4 |
  fis2 2 |
  gis!1 |
  a2 b |
  fis2 4 gis |
  ais2\pp 2 |
  gis2 2 |
  
  r4 cis\mf b a |
  gis b a r |
  r cis b a |
  gis b a r |
  r cis b a |
  gis a b gis |
  a2 gis4 fis |
  gis4 dis e8 [ fis ] cis4 |
  
  
  gis'1 |
  e
  R2.
  R2.\fermata
  e2.\p\< ~ |
  e\> |
  cis'\!\fermata
  R2.*3
  a8\p^\solo 8 b cis4 b8 |
  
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
  
  
  San -- cta Ma -- ri -- _ a,
  Ma -- _ _ ri -- a, __
  
  o -- ra pro no -- bis,
  
  o -- ra pro no -- _ _ bis,
  san -- cta Ma -- ri -- a, __ _
  san -- _ _ _ _ _ cta
  Ma -- ri -- _ _ _ _ _ _ a,
  san -- cta Ma
  -- ri -- a,
  san -- _ cta Ma -- ri -- a,
  o -- ra pro no -- _ bis, o -- _
  _ _ ra nunc,
  et in ho -- ra,
  mor -- _ tis nos -- træ, __ _
  mor -- tis nos -- træ,
  
  san -- cta Ma -- ri -- _ a,
  ma -- _ ter De -- _ i,
  o -- ra pro no -- _ bis,
  Ma -- ri -- _ a,
  o -- _ ra __ pro no -- bis.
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
  
  
  cis''2\mf b'4 cis'' |
  a' gis' fis'2 |
  gis' a'4 b' |
  cis''2 2 ~ |
  4 r r2
  R1
  
  cis''2 d''4 cis'' |
  b'2 a'
  R1*2
  fis'2 b'4 4 |
  cis''2 b' |
  
  R1
  r2 r4 cis'' |
  d''\cresc cis'' b' a' |
  gis'4. 8 fis'2 ~ |
  4\! r d''2 |
  cis''4 eis' fis' b |
  
  cis'4. 8 fis2 |
  r4 cis''4\f a' fis' |
  d''2 cis''4 b' |
  ais'8 [ fis' gis' ais' ] b'4 g' |
  e'2 fis'4 gis'!8 [ ais' ] |
  b'4 b fis'8 [ e' ] d' [ cis' ] |
  b2 cis'4 dis'8 [ eis' ] |
  fis'2 g'8 [ fis' g' fis' ] |
  e'!2 ~ 8 [ d' cis' fis' ] |
  b2 2
  R1
  r4 e''4\f cis'' a' |
  
  fis''2 gis' |
  a'4 cis'' a' fis' |
  d''2 cis''4 r |
  r2 r4 fis'4\f |
  b' cis'' d'' r |
  r2 r4 gis'8 fis' |
  eis'4 gis' cis''2 |
  
  
  fis'4 a'4 2 |
  b r
  R1
  cis'2\pp 4 4 |
  2 2 |
  2 2 |
  2 2 |
  2 gis' |
  
  r4 cis''\mf b' a' |
  gis' b' a' r |
  r4 cis'' b' a' |
  gis' b' a' r |
  r cis'' gis' fis' |
  eis' fis' gis' eis' |
  fis' cis'2 4 |
  gis1 |
  
  
  1 |
  cis'
  R2.
  R2.\fermata
  a2.\p\< |
  e'\> |
  2.\!\fermata
  R2.*2
  r4 a'8\p^\solo ~ 8 8 gis' |
  fis'4 gis'8 a'4. |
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
  
  
  San -- cta Ma -- ri -- _ a,
  Ma -- _ _ ri -- a, __
  
  ma -- _ ter De -- i,
  o -- ra pro no -- bis,
  
  pro no -- bis
  pec -- ca -- to -- ri -- bus, __
  
  
  pro no -- bis
  pec -- ca -- to --
  
  ri -- bus,
  san -- cta Ma -- ri -- a, __ _
  san -- _ _ _ _ cta, __
  san -- _ cta __ Ma --
  
  ria -- _ _
  a, san -- _ _ cta, san -- cta Ma
  -- ri -- a,
  san -- _ cta Ma -- ri -- a,
  pro no -- _ bis, Ma -- ri -- _ _ _
  _ _ a nunc,
  nunc et in ho -- ra
  mor -- tis,
  mor -- tis
  nos -- træ,
  
  san -- cta Ma -- ri -- _ a,
  ma -- _ ter De -- _ i,
  o -- ra pro no -- _ bis,
  Ma -- ri -- _ a,
  pro no -- bis.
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
 
 
  cis''2\mf b'4 cis'' |
  a' gis' fis'2 |
  gis' a'4 b' |
  cis''2 2 ~ |
  4 r r2
  R1
  
  cis''2 d''4 cis'' |
  b'2 a'
  R1*2
  fis'2 b'4 4 |
  cis''2 b' |
  
  R1
  r2 r4 cis'' |
  d''\cresc cis'' b' a' |
  gis'4. 8 fis'2 ~ |
  4\! r r2
  R1
  
  cis'2 4 fis' |
  cis' cis'' a' fis' |
  d''2 cis''4 b' |
  ais'8 [ fis' gis' ais' ] b'4 g' |
  e'2 fis'4 gis'!8 [ ais' ] |
  b'4 b fis'8 [ e' ] d' [ cis' ] |
  
  b2 cis'4 dis'8 [ eis' ] |
  fis'2 g'8 [ fis' g' fis' ] |
  e'!2 ~ 8 [ d' cis' fis' ] |
  b2 2
  R1*2
  
  R1
  r4 cis''4\f a' fis' |
  d''2 cis''4 b' |
  a' gis' a' r |
  r2 r4 fis' |
  b' cis'' d'' r |
  cis'1 |
  
  
  d'2 a |
  b2 4\p 4 |
  4 cis' d' b |
  eis1 |
  fis2 gis |
  a2 4 gis |
  fisis2\pp 2 |
  gis2 2 |
  
  cis'1\mf |
  2 fis |
  cis'1 ~ |
  2 fis |
  cis'1 |
  1 |
  r4 4 b a |
  gis1 |
  
  
  1 |
  cis' |
  R2.
  R2.\fermata
  a2.\p\< |
  e\> |
  a\!\fermata
  R2.*4
  
  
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
  
  
  San -- cta Ma -- ri -- _ a,
  Ma -- _ _ ri -- a, __
  
  ma -- _ ter De -- i,
  o -- ra pro no -- bis,
  
  pro no -- bis
  pec -- ca -- to -- ri -- bus, __
  
  o -- ra pro no -- _ bis,
  Ma -- ri -- a, __ _
  san -- _ _ _ _ cta, __
  san -- _ cta __ Ma --
  
  ri -- _ _ a,
  san -- _ _ cta,
  
  san -- cta Ma -- ri -- a, __ _
  o -- _ ra pro no -- _ bis, o
  -- _ ra nunc,
  et in ho -- _ ra, __ _
  mor -- _ tis nos -- træ, __ _
  mor -- tis nos -- træ,
  
  san -- cta Ma -- ri -- a,
  o -- ra, o -- _ ra pro
}



ChoeurPart = \new ChoirStaff \with {
  midiInstrument = "choir aahs"
} <<
  \new Staff = "choirStaffOne" \with {
    instrumentName = "Soprano 1"
    shortInstrumentName = "S1."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
  }  \new Voice = "sopranoOne" {\sopranoOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "sopranoOne" \sopranoOneVerseOne

  \new Staff = "choirStaffTwo" \with {
    instrumentName = "Soprano 2"
    shortInstrumentName = "S2."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
  }  \new Voice = "sopranoTwo" {\sopranoTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "sopranoTwo" \sopranoTwoVerseOne

  \new Staff = "choirStaffThree" \with {
    instrumentName = "Alto 1"
    shortInstrumentName = "A1."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
  }  \new Voice = "altoOne" {\altoOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "altoOne" \altoOneVerseOne

  \new Staff = "choirStaffFour" \with {
    instrumentName = "Alto 2"
    shortInstrumentName = "A2."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
  }  \new Voice = "altoTwo" {\altoTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "altoTwo" \altoTwoVerseOne

  \new Staff = "choirStaffFive" \with {
    instrumentName = "Ténor 1"
    shortInstrumentName = "T1."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
    \clef "treble_8"
  }  \new Voice = "tenorOne" {\tenorOne }
  \new Lyrics = "tenorOneLyrics" \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "tenorOne" \tenorOneVerseOne
  
  \new Staff = "choirStaffSix" \with {
    instrumentName = "Ténor 2"
    shortInstrumentName = "T2."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
    \clef "treble_8"
  }  \new Voice = "tenorTwo" {\tenorTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "tenorTwo" \tenorTwoVerseOne

  \new Staff = "choirStaffSeven" \with {
    instrumentName = "Basse 1"
    shortInstrumentName = "B1."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
    \clef bass
  }  \new Voice = "bassOne" {\bassOne }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "bassOne" \bassOneVerseOne

  \new Staff = "choirStaffEight" \with {
    instrumentName = "Basse 2"
    shortInstrumentName = "B2."
    \consists "Ambitus_engraver"
    \consists Merge_rests_engraver
    \clef bass
  }  \new Voice = "bassTwo" {\bassTwo }
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "bassTwo" \bassTwoVerseOne
>>

rightOne = \relative c' {
  \global
  \autoBeamOn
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
  <d fis>4 <fis a>8 ~ 8 <e gis> <d fis> |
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
  
  
  s1*4 |
  <cis gis eis>2 <cis a fis>4 a8 b |
  <cis gis eis>2 2 |
  
  s1*2 |
  <cis gis eis>2 <cis a fis>4 a8 b |
  <cis gis eis>2 2 |
  s1*2 |
  
  s1*4 |
  s4 fis, gis b |
  cis b a gis8 fis |
  
  cis'2 4 a8 b |
  gis2 fis4 cis' ~ |
  4 b2 a8 gis |
  fis2. b8 a |
  g d' cis b ais b cis4 |
  r b a! fis |
  
  d'2 cis4 b |
  fis'2 d4 b |
  g'2 fis4 e |
  d8 cis b cis d e fis4 ~ |
  8 e d4. cis8 b4 ~ |
  8 d cis b e2 ~ |
  4 d2 cis8 b |
  cis1 ~ |
  4 b2 a8 gis |
  fis4 r r <cis' fis> |
  <b d> r r <cis fis> |
  <b d> r r b |
  s1 |
  
  <d fis>2 <cis e> |
  <b d> fis |
  b b |
  cis1 ~ |
  2 eis, |
  fis2 4 cis |
  \clef bass ais1 |
  gis ~ |
  
  2 r |
  \clef treble <eis' gis cis>2 <fis a cis>4 a8 b |
  <eis, gis cis>2 4 r |
  2 <fis a cis>4 a8 <gis b> |
  <eis gis cis>2 4 r |
  r d cis b |
  a2 gis4 r |
  <dis' gis>2 gis4 e8 fis |
  
  
  \oneVoice <dis gis>1 |
  <cis e gis>
  R2.
  R2.\fermata
  <cis e a>2. |
  <d a' b>4. <e gis e'> |
  <e a cis e>2.\fermata |
  \voiceOne \clef bass e,4. ( fis |
  e4. 4 ) r8 |
  a4. ( b |
  d cis4 ) r8 |
  
}

rightTwo = \relative c {
  \global
  \autoBeamOn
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
  
  
  \oneVoice
  cis,2 b4 cis |
  a gis fis2 |
  gis2 a4 b |
  cis2 2 ~ |
  \voiceTwo
  2 4 fis |
  cis2 2  |
  
  \oneVoice
  cis2 d4 cis |
  b2 a |
  \voiceTwo
  cis2 4 fis |
  cis2 2 |
  \oneVoice
  fis,2 b4 4 |
  cis2 b |
  
  <eis gis cis>2 <fis a cis>4 a8 b |
  <cis gis eis>2 2 |
  d,4 cis b a |
  gis4. 8 fis4 cis' |
  d \voiceTwo cis b fis' |
  eis gis cis, d |
  
  eis4 fis8 gis a gis fis4 |
  eis2 fis |
  8 a gis fis eis2 |
  fis4. e!8 d4 r |
  gis2 fis4 e |
  <d fis>2 cis4 fis ~ |
  
  4 b4. a8 gis4 |
  a fis r b ~ |
  8 d cis b ais b cis4 |
  b8 ais b ais b cis d4 ~ |
  8 cis b4. cis8 b4 |
  gis a4 4 cis ~ |
  
  4 b2 cis8 b |
  a b a gis fis gis a4 ~ |
  4 gis2 eis4 |
  fis r r fis ~ |
  4 r r fis ~ |
  4 r r b ~ |
  <b cis gis'!>1 |
  
  a1 |
  fis2 d |
  2 2 |
  <gis b>1 |
  <fis a>2 cis |
  2 4 gis |
  <e cis ais>1 ~ |
  <e cis>2 <fis dis> |
  
  eis2 r |
  cis'2 4 fis |
  cis2 4 r |
  2 4 fis |
  cis2 4 r |
  r s2. |
  s2. r4 |
  cis4 bis cis2 |
  
  
  s1*2 |
  s2.*5 |
  cis,4. d |
  d cis4 r8 |
  a'4. 4 gis8 |
  <fis a>4 <e b'>8 <e a>4 r8 |
  
} 

leftOne = \relative c {
  \global
  \autoBeamOn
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
  
  
  \oneVoice
  fis8-.\p gis-. a-. fis-. gis-. fis-. eis-. cis-. |
  fis-. cis-. b-. cis-. a-. cis-. fis-. a-. |
  eis-. cis-. dis-. eis-. fis-. fis-. e-. d-. |
  cis-. cis'-. b-. a-. gis-. fis-. eis-. dis-. |
  cis-. b-. a-. gis-. fis-. a-. gis-. fis-. |
  cis'-. eis-. gis-. cis-. b-. a-. b-. gis-. |
  
  a-. cis-. a-. gis-. fis-. gis-. a-. fis-. |
  d-. fis-. e-. d-. cis-. b-. a-. b-. |
  cis-. b-. a-. gis-. fis-. a-. gis-. fis-. |
  cis'-. eis-. gis-. cis-. b-. gis-. cis-. b-. |
  ais-. g-. fis-. e!-. d-. b-. g'-. fis-. |
  e-. g-. fis-. e-. d-. fis-. b-. d,-. |
  
  cis-. b-. a-. gis!-.  fis-. a-. gis-. fis-. |
  cis'-. eis-. gis-. cis-. b-. a-. gis-. a-. |
  b-. gis-. a-. fis-. gis-. cis,-. fis-. d-. |
  b-. d-. cis-. b-. a-. cis-. fis-. a,-. |
  b-. gis-. a-. fis-. b-. cis-. d-. b-. |
  eis-. cis-. dis-. eis-. fis-. a,-. b-. gis-. |
  
  cis-. b-. a-. gis-. fis-. a-. cis-. fis-. |
  cis4 cis' a fis |
  d'2 cis4 b |
  ais8 fis gis ais b4 g |
  e2 fis4 gis!8 ais |
  b2 fis8 e d cis |
  
  b2 cis4 dis8 eis |
  fis2 \voiceOne b ~ |
  4 ais8 b cis d e <ais, cis> |
  <b d> <cis e> <d fis> <cis e> <b d>4. <a! cis>8 |
  \oneVoice 
  <gis b>4. <a cis>8 <b d>4 <cis e>8 <d fis> |
  e4 4 cis a |
  \voiceOne
  fis'2. e8 d |
  \oneVoice
  <cis a>4 cis a r |
  d2 cis4 b |
  a gis a <cis ais fis> |
  \voiceOne
  <b d> r r \oneVoice <cis ais fis> |
  \voiceOne <b d> r r b |
  <gis eis cis>1 |
  
  <fis d'>2 <a cis e!> |
  <fis d'>2 <d b> |
  fis2 2 |
  cis'2\pp 4 4 |
  2 b |
  fis2 4 e |
  s1*2 |
  
  r4 cis' b a |
  gis b a r |
  r cis b a |
  gis b a r |
  r cis <b gis> <a fis> |
  <gis eis> <a fis> <gis eis>2 |
  fis eis4 fis |
  gis2 e!8 fis gis4 |
  
  
  1 |
  1
  R2.
  R2.\fermata
  <e a> |
  <e b'> |
  <e a cis>\fermata |
  s2. |
  s4. s4 r8 |
  e4. 4. |
  s2. |
  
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
  
  
  s1*25
  
  s2 g'8 fis g fis |
  e!2 ~ 8 d! cis fis |
  b,1 |
  s1*2 |
  
  r2 gis |
  s1*3 |
  b4 r r s |
  b r r s |
  s1 |
  
  d2 a |
  b s |
  b4 cis d b |
  eis,1 |
  fis2 gis |
  a2. gis4 |
  fisis1 |
  gis |
  
  cis1 ~ |
  2 fis, |
  cis'1 ~ |
  2 fis, |
  cis'1 ~ |
  1 |
  r4 4 b a |
  gis1 ~ |
  
  
  1 |
  cis
  R2.
  R2.
  a2. |
  e |
  a |
  4. ( d, |
  a' ~ 4 ) r8 |
  cis4. e, |
  \oneVoice fis4 gis8 a4. ~ |
  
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
