\version "2.24.4"

global = {
  \key d \minor
  \time 12/8
}

% Note: you can change this to c for C minor,
% cis for C-sharp minus, or just leave it at d :)
targetKey = d
%targetKey = cis
%targetKey = b
%targetKey = b,

rightNotes = \relative c' {
  \tempo "Grave" 4. = 30
  a'4.\mp( g a g8 c a |
  g4. f2.)~ f4 d8^( |
\break
  <<
    \new Voice { \voiceOne a'4. g a g8 c f, | } \\
    \new Voice { \voiceTwo <bes, d>2. <bes des>4. }
  >>
  <f~ a~ e'>4. <f a d!>2.) r4
  << \new Voice {
    <d' d'>8( |
\break
    <a' d a'>4.\cresc <g bes d g> <a bes d a'>
    <g c g'>8 <c a' c> <a f' a> |
    <g c g'>4. <e a c e>
    \voiceOne
    \tuplet 2/3 { e'8\f\! d) }
  } \\ \new Voice {
    \voiceTwo
    s8 s1. s2. <fis, a>4.
  } >>
  % Tenuto...
  % https://lilypond.org/doc/v2.25/Documentation/notation/articulations-and-ornamentations
  % Also ritardando?
  % https://lilypond.org/doc/v2.24/Documentation/notation/expressive-marks-attached-to-notes
  \tuplet 2/3 {
    \set Score.tempoHideNote = ##t
    \tempo 4. = 28
    a8(--\>^\markup \italic "rit."
    \set Score.tempoHideNote = ##t
    \tempo 4. = 26
    a--
  } |
\break
  \set Score.tempoHideNote = ##t
  \tempo 4. = 30
  a4.\p^\markup \italic "a tempo" g a g8 c f, |
  \clef bass <f, a e'>4.\dim <a c d>
  <f g a c e>-\markup \italic allarg. <a~ c d~>) |
  % See hiding dynamic trick below...
\override Staff.DynamicText.stencil = ##f
  <a d>1.\pp\fermata |
  % End bar... had to remember this ^^
  % https://lilypond.org/doc/v2.24/Documentation/notation/bars
  \bar "|."
}

leftNotes = \relative c {
  % So I got this idea from this...
  % https://lilypond.org/doc/v2.23/Documentation/notation/visibility-of-objects
  % Basically, I still want the MIDI dynamics to "sync"
  % but directly setting the dynamics would be hell
  % Instead I will repeat the same thing and hide the
  % appropriate layout objects:
\override Staff.DynamicText.stencil = ##f
\override Staff.Hairpin.stencil = ##f
  bes8\mf d g a g c
  bes, d g a g d' |
  a, c f g f c'
  f,, d' f a4 r8 |
\break
  bes, d g a g d'
  bes, des g a g c |
  f,, c' f g f c'
  f,, c' f g f r |
\break
  bes,\< d g a g d'
  bes, d g a g d' |
  a, c f g f a <d, a' c>4.\f r
\break
  bes8\p d g a g d'
  bes, d g a g c |
  % In "Using Ties with Arpeggios"... (how is this so appropriate
  % this is literally an arpeggio QvQ Lilypond ILY)
  % https://lilypond.org/doc/v2.24/Documentation/notation/ties
  f,,\> c' f g f c'
  \set tieWaitForNote = ##t
  f,, c' f g f~ c'~ |
  <f, c'>1.\pp\fermata |
}

\score {
  \new PianoStaff
  <<
    \new Staff {
      \clef treble
      \transpose d \targetKey {
	\global
	\rightNotes
      }
    }
    \new Staff {
      \clef bass
      \transpose d \targetKey {
	\global
	\leftNotes
      }
    }
  >>

  \layout { }
  \midi { }
}
