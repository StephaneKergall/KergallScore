\version "2.26.0"
\include "settings.ily"
\include "composers.ily"

global = {
  \autoBeamOff
  \mergeDifferentlyHeadedOn
  \mergeDifferentlyDottedOn
  \key f \major
  \time 6/8
  \partial 8
}

soloVoice = \fixed c' {
  \global
  \markChanson "Couplets"
  c8
  a4 g8 a4 bes8 |
  g4. ~ 4 c8 |
  g4 f8 g4 a8 |
  4 . f4 c8 |
  a4 g8 a4 bes8 |
  g4. 4 c8 |
  g4 f8 g4 a8 |
  f4. ~ 4 \bar "||" \break
  \markChanson "Refrain"
  a8 |
  4 c'8 4 f'8 |
  4. ~ 4 a8 |
  c'4 f8 a4 bes8 |
  g4. ~ 4 a8 |
  4 c'8 4 f'8 |
  4. ~ 4 a8 |
  c'4 f8 a4 g8 |
  f4. ~ 4 \bar "|."
}

soloVerseOne = \strophemode 1 ##f \lyricmode {
  J’i -- rai la voir un jour,
  au Ciel dans ma Pa -- tri -- e_:
  oui, j’i -- rai voir Ma -- ri -- e,
  ma joie et mon a -- mour.
  
  \repeat unfold 2 {
    Au Ciel, au Ciel, au Ciel,
    j’i -- rai la voir un jour_!
  }
}

soloVerseTwo = \strophemode 2 ##t \lyricmode {
  J’i -- rai la voir un jour_!
  Cette ai -- mable es -- pé -- ran -- ce
  con -- so -- le ma souf -- fran -- ce,
  en ce loin -- tain sé -- jour.
}

SoloPart = \new Staff \with {
  midiInstrument = "choir aahs"
} <<
  \new Voice = "solo" { \soloVoice }
  \new Lyrics \lyricsto "solo" \soloVerseOne
  \new Lyrics \lyricsto "solo" \soloVerseTwo
>>

\tocItemComposer "J'irai la voir un jour" "Janin"
\score {
  \header {
    title = "J'IRAI LA VOIR UN JOUR"
    composer = \janin
  }
  \SoloPart
  \layout {\context{\Staff \RemoveAllEmptyStaves }}
  \midi {\tempo 4=70 }
}

\markup \couplets-markup #3 #3 {
  \column {
    "J’irai la voir un jour,"
    "J’irai près de son trône,"
    "Recevoir la couronne"
    "Et régner à mon tour."
  }
  \column {
    "J’irai la voir un jour,"
    "J’irai m’unir aux anges"
    "Pour chanter ses louanges"
    "Et pour former sa cour."
  }
  \column {
    "J’irai la voir un jour,"
    "J’irai loin de la terre,"
    "Sur le cœur de ma Mère,"
    "Reposer pour toujours."
  }
}
