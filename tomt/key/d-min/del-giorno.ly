\version "2.26.0"

% https://www.youtube.com/watch?v=vE5-evmttMk&t=34
% Del giorno · Daniel Fridell · Sven Lindvall

% via https://www.youtube.com/watch?v=ibILQXo61R0?t=265
% -ss $(( 4*60 + 25 )) -t $(( 36 - 25 ))

% via https://www.youtube.com/watch?v=l4B8FwSXtlw

% https://lilypond.org/doc/v2.24/Documentation/notation/displaying-chords

<<
\new ChordNames { \chordmode {
  d2   a:7/e
  a:/e d
  g:m  d:/f
  e:7  a:7
}}
\relative c'' {
\key d \minor
% melody (Marimba?)
  a4 f' f e
  a, e' e d
  bes d a d
  e b cis2
}
>>
