% This thing totally breaks Shazam and i hate it for that
% https://youtu.be/IcbtiejKatU
% There is a song search request:
% https://www.reddit.com/r/Music/comments/1lcnga2/musickon_solarae_nugaze_about_13_seconds_in_there/

\version "2.26.0"

\score {
% Rex Orange County - Pluto Projector
% https://www.youtube.com/watch?v=Pi9J4epTWGM&t=2m59s
% Quoted in https://www.youtube.com/watch?v=W1-F_9JhH50&t=33s

\relative {
	\clef treble
	\key c \major
	\time 2/2
% It matters to be consistent here.  The E# dim 7
% chord could be spelled without an awkward sharp
% adjacent to a diatonic note, but using F as the
% root would mean F G# Cb Ebb -- a double flat!
%
% Somebody correct me here if there is a better
% spelling that makes sense harmonically.  Until
% then, I'm spelling it this way....
	e'8 b g e' d gis, eis d' |
	c a e c' cis g e cis' |
	f c a f' f c aes f' |
	e b g g'~ g4 r |

	a8 e c a' g cis, bes g' |
	f c a f' fis c a fis' |
	bes f d bes' bes f des bes' |
	a e c c'~ c4 r
}

}
