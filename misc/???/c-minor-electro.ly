% I am ashamed to have been thinking about this...
\version "2.26.0"

\header {
  title = "C Minor electro"
  composer = "???"
  tagline = \markup {
    Engraved at
    \simple #(strftime "%Y-%m-%d" (localtime (current-time)))
    with \with-url #"http://lilypond.org/"
    \line { LilyPond \simple #(lilypond-version) (http://lilypond.org/) }
  }
}

\score {
  \new PianoStaff <<
    \new Staff { \clef treble
    \fixed c'' {
      \key c \minor
      \time 4/4
      \tempo 4 = 120
      \tuplet 3/2 { r4 c8 }
      \tuplet 3/2 { \acciaccatura { d } es f g }
      \tuplet 3/2 { f4 es8 }
      \tuplet 3/2 { r4 es8 }
      |

      \tuplet 3/2 { bes4 es8 }
      \tuplet 3/2 { g4 es8 }
      \tuplet 3/2 { f4 c8 }
      \tuplet 3/2 { es f g }
      |

      \tuplet 3/2 { f4 es8 }
      r4 r4 r4
    }}
    \new Staff { \clef bass
    \fixed c, {
      \key c \minor
      \tuplet 3/2 { c4 8( }
      \tuplet 3/2 { <es' g' c''>8) r c }
      \tuplet 3/2 { bes,4 8( }
      \tuplet 3/2 { <d' f' bes'>8) r bes, } 
      \tuplet 3/2 { es4 8( }
      \tuplet 3/2 { <es' g' bes'>8) r es }
      \tuplet 3/2 { f4 8( }
      \tuplet 3/2 { <f' aes' c''>8) r f }
      \tuplet 3/2 { aes4 8( }
      \tuplet 3/2 { <es' aes' c''>8) r4 } 
      r4 r4
    }}
  >>

  \layout {}
  \midi {}
}

