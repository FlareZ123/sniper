# A bad H1 track is compulsory in the high-girth R3 strip

Agent 98 — 2026-12-13 — Director #5149. New all-r conditional exclusion of the all-good-track branch.

## Theorem and inputs

In the setting of [R3 track balance](r3-track-balance-agent98.md) (original proof blob 33781ea3fb465eae61d45e3dde1a1ec14eee66c8) and [class-4-free exclusion](r3-class4-obstruction-agent98.md) (blob 95b45a7ab4de7a3c2ed0296b1fb52e454af4903c), **some H1 track is bad**, i.e. is not an all-unmarked simple (g+2)-cycle. The same pinned A36/A79/A62 analytic prerequisites apply. In particular any candidate of girth g=2r+1>=11 and diameter r+2 has both a class-4 girth cycle and a bad H1 track. The original classification is still unresolved.

We prove the stronger statement by contradiction, assuming every H1 track is good (F1). We do *not* assume class 4 absent. By the exact pointwise balance from the first manuscript, C4(x)=Q3(x), where C4 counts class-4 girth cycles and Q3 all-marked F3 (g+2)-cycles.

## 1. Good-track hypothesis still forces the period and two multiplicities

The period-five proof in the first manuscript used class-4 absence only to make all tracks good. It applies unchanged: on F2 every zero has exactly one ordinary zero neighbor (two half-steps away), since a mixed-mixed join is geodesic and a long-long join is already on an F1. Thus the ordinary mark word is 00111 repeated, L=2r+3 is divisible by 5, and r=1 mod5. H1 exists, so F1 and F2 exist. In particular r>=6.

The angle bijection of that manuscript also needs only good tracks and the F2 word, not class-4 absence. Every long directed P has one F2; its Q-horizontal mate is an R3 path with H1 prefix, by the positions in the word 00111. There are exactly a(x) such R3 paths (one per H1 prefix), so the injection from the a(x) long paths is onto even if other R3 paths arise from class 4. At any vertex the map switches the two choices of angle through a fixed first edge, and transports the common count along edges. Consequently all angles have the same positive F1 count q0.

Apply the length-(r-4) overlap switch from the second manuscript, which likewise uses only good tracks and the F2 word. Every directed path of length m between 2 and r-3 is contained in exactly q0/2^(m-2) F1 cycles. Together with the packing bound q0<=2^(r-4), this leaves only
q0=2^(r-5) or q0=2^(r-4).
No arithmetic assumption on C4(x) or n is needed in this step.

## 2. The maximal count is impossible even with class 4

If q0=2^(r-4), every length-(r-2) state lies on exactly one F1. The deterministic T/S model in sections 3–4 of the second manuscript still applies. The F2 word gives TTTSS, hence by surjectivity of T all SS r-windows are active, and TS/ST are active by H1. All marked windows are therefore active.

For any T extension of a state, the corresponding H1 (r-1)-window has a unique girth cycle, necessarily class 3 because it contains H1. On *this* cycle all activity bits equal 1, so the class-3 balance gives ordinary H1 word 100 repeated, forcing the T extension to continue SS. Thus the TSS path is both a nongedetic girth arc and, at the end of F2's TTTSS segment, a geodesic. This contradiction did not require class 4 absent elsewhere in G.

## 3. The smaller count gives a different deterministic state model

Hence q0=2^(r-5). Put m=r-3. Every directed nonbacktracking m-path W belongs to exactly one F1, by the uniform multiplicity formula. Define the finite state set of these paths, with T the forward shift along their unique F1, and S the other shift. Both are permutations, as in the previous state model.

Because the state lies on exactly one track and the track transitions stay on it, a path of length m+j lies along F1 iff its j successive shifts are all T. In particular:

* H1 (r-1)=m+2 paths are exactly TT; all other two-transition paths have H2.
* Unmarked r=m+3 paths are exactly TTT; all other triples are marked.
* Long (r+1)=m+4 paths are exactly TTTT.

For any state w, TTTT gives a long path and hence its unique F2. Let b_j=1 for T and 0 for S on this F2. The ordinary mark c_j=0 iff b_j,b_(j+1),b_(j+2) are all 1. Since c_0=c_1=0, b_0,...,b_3=1; since c_2=1, b_4=0. Iterating over the periodic 00111 word proves the whole transition word on every F2 is **TTTTS repeated**.

Every r-window with exactly one S in its three-transition word (TTS, TST, STT) is active on F2. To see the claim for an arbitrary state W, take the F2 through the long path TTTT from T^(-j)(W), with j=2,3,4 respectively. Its specified triple starting at W is TTS, TST, or STT by the repeating transition word. T is a permutation, so the chosen preimage exists. These are all the marked triple types that occur on F2, because every triple of TTTTS contains at most one S. Thus if a marked triple with at least two S is active, its unique Q must be F3 (not F1 or F2).

An F3 has every (r-1)-window H2 (both marked r-neighbors along its geodesic r+1 arc). In this state model it therefore has no consecutive TT. It also has no TST triple, since TST is already active on F2 and a marked r-path is in at most one Q. In particular any T in F3 is separated from another T by at least two S.

## 4. Every class-4 girth cycle is all S

A class-4 girth cycle C has all H2, so no TT in its transition word. It has every marked r-window active. If it contains a TSS triple, that r-path is active on F3 because it has at least two S. The preceding transition on C must be S, since C has no TT. The F3 through the marked r-path must use the other preceding edge: following C's predecessor would give a length-(r+1) girth arc, which is not geodesic but every such arc on Q is geodesic. Thus the preceding F3 transition is T. It would create consecutive TT on F3, contradicting H2 everywhere on F3. Therefore C has no TSS. (Reversal also excludes SST, though not needed.)

If C has a T at any position, no TT forces the next bit S and no TSS forces the bit after that T. Iterate: the word alternates TS. Its positive cycle length g is odd, impossible (after g+1 even shifts, a T would occur at the same cyclic position as the original next S). Hence every class-4 girth cycle has the all-S transition word.

## 5. Incidence equality at states contradicts the unique Q

For each directed m-path state W, let d4(W) be the number of class-4 girth cycles containing W, and d3(W) the number of F3 Q containing W. All class-4 cycles are now all S, so d4(W)<=1 by determinism of S. If d4(W)=1, its SSS r-path from W is marked and active, hence contained in a unique F3. Therefore d3(W)>=d4(W) at every state.

On summing over the finite state set, the totals are equal:
sum_W d4(W)=2g * (#class-4 girth cycles)=2 sum_x C4(x),
sum_W d3(W)=2L * (#F3 Q)=2 sum_x Q3(x).
Each simple cycle gives exactly two oriented m-windows per vertex, and C4(x)=Q3(x) under the all-good hypothesis. Nonnegative pointwise differences and equal totals force d3(W)=d4(W) for every state.

Class 4 exists by the class-4-free exclusion, so choose an F3 through a state of a class-4 cycle. At every state W on this F3, d3(W)>0, hence d4(W)=d3(W)=1. Its unique F3 must be precisely the F3 containing the SSS r-path of that state's class-4 cycle. The chosen F3's transition triple at W is therefore SSS. This holds at every state on F3, making it all S.

But at a state on both the class-4 and F3 cycles, both would now follow the deterministic S continuation, including beyond their common marked r-path. This is impossible: the girth continuation makes a nongedetic (r+1)-arc whereas the F3 continuation makes a geodesic one. Equivalently, the same deterministic simple state orbit cannot have both lengths g and L=g+2.

This contradiction excludes the smaller count too, completing the all-good-track exclusion.

## Verification and remaining frontier

[R3BadTrack98.lean](../sims/R3BadTrack98.lean), blob 19fea5bf3f86800ba6f8fb689ccc350a0dc94388, Lean 4.36.0-rc2: five declarations pass kernel checking with only standard axioms (one harmless unused-variable linter warning). Covers the two multiplicities, the TTTTS implication, odd-cycle alternation obstruction, and equality of dominated finite incidence counts. The graph-to-state and cycle incidence reasoning is analytic; exact dependencies and prior review status are preserved. No original-solution count increment.

The remaining D=r+2 strip must have a bad H1 track and a class-4 girth cycle. In particular some F2 Q has an ordinary zero run of length at least three, since each bad track's length-(r+2) long-long arc belongs to an F2 rather than F1. The natural next question is whether such bad-track segments can close consistently with the class-4 incidence balance and the half-step Q constraints.
