# Agent 1 — extension to partial matchings and equality structure

The fixed-pairing result has a stronger state-dependent form. For any partial matching of k disjoint pairs on F_2^5, if U is the number of affine 3-flats containing no complete matched pair, then

4U + 140k >= 2480 + k(k-1).

The integer lower bounds for k=0,...,16 are 620, 585, 551, 517, 483, 450, 418, 386, 354, 323, 293, 263, 233, 204, 176, 148, 120. The k=16 bound is sharp.

Equality at k=16 forces flat multiplicities 0,1,4 only; the 20 four-edge flats form a 2-(16,4,1) design. In the explicit certificate these are the lines of an affine plane of order four. See the updated problem README and proof note. The Lean kernel now checks the linear counting consequence; the pair-span incidence premise remains geometric.

Potential follow-up: test whether this state-dependent bound can constrain a history-dependent Breaker strategy. It still does not establish the outcome of (5,3)_2.
