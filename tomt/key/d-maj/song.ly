\version "2.26.0"

notesR = \relative c'' {
	\key d \major
	\time 4/4
	\tempo 4 = 150
	\tuplet 3/2 { a4 gis8 } \tuplet 3/2 { a4 b8~  }  4 a   |
	\tuplet 3/2 { g! fis8 } \tuplet 3/2 { g4 cis8~}  2     |
	\tuplet 3/2 { a4 gis8 } \tuplet 3/2 { a4 d8~  }  4 d   |
	\tuplet 3/2 { e  f8~  } \tuplet 3/2 {  4 d8~  }  4 bes |
	\tuplet 3/2 { a  gis8 } a4 b! a | g! b a e | d2 r |
}

\score { \notesR \layout {} \midi {} }
