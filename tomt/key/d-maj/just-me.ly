\version "2.26.0"
% $Id: song.ly 2026-12-30 03:44:19 -0600 rapidcow $

% found :)

% from struthless
% https://www.youtube.com/watch?v=1Yews2s3cZo&t=436

% Myself and I - Niklas Gabrielsson with Martin Landstrom & His Orchestra
% https://www.youtube.com/watch?v=6xfT_xRI7fI&t=16

% (I only transcribed the part that was in the
%  video... because god was that sequence good)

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

\score {
	\new Staff { \clef treble \notesR }
	\layout {}
	\midi {}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

songMelody = \relative c' {
	\key d \major
	\time 2/2
	\tempo 4 = 118
% \( ... \) is a PhrasingSlur and doesn't affect lyrics!
	\partial 2 { a4\( g } |
	\tuplet 3/2 { fis4 eis8 } \tuplet 3/2 { fis4 a8~ }
		4 \tuplet 3/2 { r fis8 } |
	\tuplet 3/2 { g4 fis8 } \tuplet 3/2 { g4 cis8[ }
		\tuplet 3/2 {
			% Fake quarter rest (hack by GPT)
			\once \override Rest.duration-log = #2
			r8*2
		b8]~ } 4\) |
\break
	\tuplet 3/2 { a4\( gis8 } \tuplet 3/2 { a4 d8~ } 4
		\tuplet 3/2 { r d8 } |
% e seems more apt than eis with the half-dim 7th
% (or as jazz musicians call it, minor 7 flat 5...)
% It's virtually indistinguishable from eis, though.
% (also the sax solo in the opening plays eis...)
	\tuplet 3/2 { e!4 f8 } \tuplet 3/2 { d4 bes8 } g4\)
		\tuplet 3/2 { g_\( eis8 } |
	\tuplet 3/2 { fis4 eis8 } \tuplet 3/2 { fis4 cis'8~ } 2 |
\break
	\tuplet 3/2 { b,!4 ais8 } \tuplet 3/2 { b4 a'8~ } 4\) fis_\( |
	\tuplet 3/2 { fis4 8~ } 4 b4-. \tuplet 3/2 { fis4 e!8~ } |
	2\) r4 \tuplet 3/2 { a!4_\( g8 } |
\break % again
	\tuplet 3/2 { fis4 eis8 } \tuplet 3/2 { fis4 a8~ } 2 |
% This is a much weaker fis that almost sounds a g...
% But i'm still keeping it as fis... consider it for
% distinction :x (It's vocal, not keyboard after all)
	\tuplet 3/2 { g4 fis8 } \tuplet 3/2 { g4 cis8[ }
		\tuplet 3/2 {
			\once \override Rest.duration-log = #2
			r8*2 cis8]~
		} \tuplet 3/2 { 4 b8 } |
	\tuplet 3/2 { a4 gis8 } \tuplet 3/2 { a4 d8~ }
		4\) \tuplet 3/2 { r d8\( } |
\break
	\tuplet 3/2 { e4 f8 } \tuplet 3/2 { d4 bes8~ }
% Now this one's a real slur...
		\tuplet 3/2 { 4\) bes8^(_~\( }
% syncopation?
		\once \override TupletBracket.direction = #DOWN
		\tuplet 3/2 { bes8 a4) } |
	\tuplet 3/2 { a4 gis8 } \tuplet 3/2 { a4 cis8~ } \tuplet 3/2 { 4 b!8~ } 4
	\tuplet 3/2 { b,4 8~ } 4 fis' \tuplet 3/2 { 4 d8~ } | 4\)
}

songChords = \chordmode {
	s2          |   % no r2 -- don't show me North Carolina >:(
	d1          |
	e:m7        |	% the top d is audibly preserved here
	d2:/fis d2  |
	e1:m7.5-/g  |	% it could be a plain g minor 3rd.  but...
	fis2:m b:7  |
	e:m7   a:7  |
	d      e:7  |
	a1:7        |

	d1          |
	e2.:m7 eis4:dim7 |
	d2:/fis d2  |
	e1:m7.5-/g  |
	fis2:m b:7  |
	e:m7   a:7  |
	d4
}

songLyrics = \lyricmode {
	I am stroll -- ing a -- long,
	just mind -- ing my busi -- ness,
	Hum -- ming a song,
	I'm hap -- py by my -- self; not a
	care in the world,
	this is the life, just
	me, my -- self, and I.

	I am watch -- ing the clouds
	up in the sky, all but
	laugh -- ing out loud,
	I'm tell -- ing you why; I'm
	liv -- ing the life, just
	me, my -- self, and I.
}

\score {
<<
	\new ChordNames { \songChords }
	\new Staff {
		\new Voice = "song" {
			\clef treble \ottava -1 \songMelody
		}
	}
	\new Lyrics \lyricsto "song" { \songLyrics }
>>
	\layout {}
	\midi {}
}
