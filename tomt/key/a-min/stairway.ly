% Also hummed to Google lately...
% Found https://www.youtube.com/watch?v=T7xN19iUnp4
% though with 6% match.... (it's not even the top one! >:c)

\version "2.26.0"

\new PianoStaff
<<
\new Staff = "m.d." {
	\clef treble
	\time 4/4
	\key a \minor
	\relative {
		a8 c e a b e, c b' |
		c e, c c' fis, d a fis'
	}
}
\new Staff = "m.s." {
	\clef bass
	\time 4/4
	\key a \minor
	\relative {
		a2 gis | g! fis
	}
}
>>
