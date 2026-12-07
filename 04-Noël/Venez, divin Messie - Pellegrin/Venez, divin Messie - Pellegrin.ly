\version "2.26.0"
\include "settings.ily"
\include "composers.ily"

global = {
  \autoBeamOff
  \mergeDifferentlyHeadedOn
  \mergeDifferentlyDottedOn
  \key bes \major
  \time 6/8
  \partial 8
  \tempo "Andante e legato"
}

soprano = \relative c' {
  \global
  \markRefrain
  \repeat segno 2 {
    \bar ".|:" f8 |
    bes4 c8 d4 8 |
    es4. d4 c8 |
    bes4 a8 g4 c8 |
    bes8 [ a ] g f4 \breathe 8 | 
    bes4 c8 d4 8 |
    es4. d4 f8 |
    \tempo "Largo" d4 8 c8 [ bes ] c |
    bes4. ~ 4\fermata r8 \fine \bar "|." |
    \markCouplets
    c4. bes4 a8 |
    bes2. |
    c4. bes4 a8 |
    bes4 8 es4 d8 |
    c4 f8 es4 d8 |
    c4 f8 es4 d8 |
    c4 bes8 a4 bes8 |
    c4.\fermata r4 \bar "||"
  } 
}


alto = \fixed c' {
  \global
  f8 |
  4 8 4 8 |
  g4. f4 a8 |
  g4 fis8 g4 8 |
  f4 es8 f4 8 |
  4 8 4 8 |
  g4. f4 8 |
  4 8 es8 [ d ] es |
  d4. ~ 4 r8 |
  f4. 8 [ es ] 8 |
  4. ( d ) |
  f4. 8 [ es ] 8 |
  d4 f8 g [ f ] 8 |
  4 c8 es [ f ] 8 |
  4 c8 es [ f ] 8 |
  4 8 4 8 |
  4. r4
}


tenor = \relative c {
  \global
  f8 bes4 a8 bes4 8 |
  4. 4 es8 |
  d4 c8 bes4 c8 |
  d [ c ] bes8 a4 8 |
  bes4 a8 bes4 8 |
  4. 4 c8 |
  bes4 8 a [ bes ] a |
  bes4. ~ 4 r8|
  a4. bes8 [ c ] 8 |
  bes2. |
  a4. bes8 [ c ] 8 |
  bes4 d8 bes [ c ] bes |
  a4 8 bes [ c ] bes |
  a4 8 bes [ c ] d |
  es4 d8 es4 d16 [ bes ] |
  a4.\fermata r4
}


bass = \fixed c {
  \global
  f8 |
  d4 f8 bes4 8 |
  es4. bes4 f8 |
  g4 d8 es4 e8 |
  f4 c8 f4 es8 |
  d4 f8 bes4 8 |
  es4. bes4 a8 |
  bes4 8 f [ g ] 8 |
  <bes, f>4. ~ 4 r8 |
  f4 ( es8 ) d [ es ] f |
  bes,2. |
  f4 ( es8 ) d [ es ] f |
  bes,4 bes8 g [ a ] bes |
  f4 8 g [ a ] bes |
  f4 8 g [ a ] bes |
  a4 bes8 c'4 bes8 |
  f4. r4 
}


VerseRefrain = \lyricmode {
  \set stanza = "Refrain"
  Ve -- nez, di -- vin Mes -- si -- e,
  sau -- ver nos jours
  in -- for -- tu -- nés,
  vous ê -- tes no -- tre vi -- e,
  ve -- nez, ve -- nez, __ ve -- nez. __
}

VerseOne = \strophemode 1 ##t \lyricmode {
  Les temps se re -- nou -- vel -- lent,
  sans voir nos cri -- mes
  par -- don -- nés,
  les peu -- ples vous ap -- pel -- lent,
  \repeat unfold 6 \skip1
  Ah_! Des -- cen -- dez, __
  hâ -- tez __ vos pas,
  Sei -- gneur __ de
  l'é -- ter -- nel __ tré -- pas,
  dé -- li -- vrez -_nous,
  ne tar -- dez pas.
}

VerseTwo = \strophemode 2 ##f \lyricmode {
  Vo -- yez cou -- ler
  nos lar -- mes,
  Grand Dieu si vous
  nous par -- don -- nez,
  nous n'au -- rons plus
  d'a -- lar -- mes,
  \repeat unfold 6 \skip1
  Que nos sou -- pirs
  soient en -- ten -- dus,
  les biens que nous
  a -- vons per -- dus,
  ne nous se -- rons
  -_ils pas ren -- dus.
}

VerseThree = \strophemode 3 ##t \lyricmode {
  À nous li -- vrer la guer -- re,
  tous les dé -- mons
  sont a -- char -- nés,
  pour vain -- cre leur co -- lè -- re,
  \repeat unfold 6 \skip1
  Ah_! Puis -- sions -_nous
  chan -- ter un jour
  dans vo -- tre
  bien -- heu -- reu -- se cour
  et vo -- tre gloire
  et votre a -- mour.
}


ChoeurPart = \new ChoirStaff \with {
	midiInstrument = "choir aahs"
} <<
  \new Staff \with {
    \consists Merge_rests_engraver
  } <<
    \new Voice = "soprano" {\voiceOne \soprano }
    \new Voice = "alto" {\voiceTwo \alto }
  >>
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "soprano" \VerseRefrain
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "alto" \VerseOne
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "soprano" \VerseTwo
  \new Lyrics \with {
    \override VerticalAxisGroup.staff-affinity = #CENTER
  } \lyricsto "soprano" \VerseThree

  \new Staff \with {
    \consists Merge_rests_engraver
    \clef bass
  } <<
    \new Voice = "tenor" {\voiceOne \tenor }
    \new Voice = "bass" {\voiceTwo \bass }
  >>
>>

\tocItemComposer "Venez, divin Messie" "Pellegrin"
\score {
  \header {
    title = "VENEZ, DIVIN MESSIE"
    composer = \pellegrin
    arranger = \markup {"Harmonisation :" \lambert}
  }
  \ChoeurPart
  \layout {\context{\Staff \RemoveAllEmptyStaves }}
  \midi {\tempo 4.=70 }
}
