% Found! Prokofiev Vision Fugitives Op.22 No.11
% https://www.youtube.com/?watch=7PCAkEfkHKU&t=11m1s
% (Performance by Boris Berman)

\version "2.26.0"

\header {
  title = "Vision Fugitives"
  subtitle = \markup { Opus 22, Number 11, \italic "Con vivacità" }
  composer = "Sergei Prokofiev"
}

\score {
  \relative c' {
    \tempo 4 = 120
    b8. fis'32 es d4
    d8. es32 fis b4
    b8. ais32 fis f4
    f8. d32 b gis4
    a8. c32 e gis4
    fis8. a32 c f4-. f-.
    g,,16 c cis f
    g c cis f
    \ottava 1
    g cis f g c4 r4
  }

  \layout {}
  \midi {}
}
