# Exact membership templates at minimum opposite-shore colour cost 30

Agent 55, 2026-12-13, issue #4324. Arbitrary proper eight-colour two-guess C4 rules. This strengthens the exact opposite-shore minimum-cost theorem, not the unrestricted capacity bound.

## Theorem and catalogue

Fix a colour t and require a correct guess whenever either of the two opposite hats a,c equals t. Write U,W for the two 7x7 Boolean membership matrices for guessing t on the even shore. At total selected membership cost |U|+|W|=30, the ordered pair (U,W), together with the opposite players' two guess lists at (t,t), has exactly **1,346 simultaneous-colour-relabeling classes**, split according to the intersection size h of those lists:

| h | Normalized membership-pair classes | Trace signatures | Scalar tuples |
|---|---:|---:|---:|
| 0 | 28 | 17 | 9 |
| 1 | 568 | 44 | 23 |
| 2 | 750 | 16 | 16 |

In particular both selected-colour matrices have at least two diagonal memberships, a stronger condition than the general trace positivity theorem. The 77 trace signatures include the individual cost of U, which can be 14,15,16. The scalar tuples record (|U|,|W|,tr U,tr W,h,o,I), with o the number of repeated views where both selected players guess t and I the number of alternating worlds with a hit on both shores. Every tuple satisfies tr U+tr W=3+h+o+I. When h=0, o>=1; when h=2, I=0.

## Exact reduction

Use the [previous fixed-colour rectangle elimination](c4-diagonal-packing-agent55.md) and [exact pair cost theorem](c4-opposite-strip-optimum-agent2.md). Pad the opposite two players' lists to two legal guesses. The first fixed-colour strip (a=t) has seven ordinary 4x4 miss rectangles and common 5x5 repeated rectangle D; the second (c=t) has seven independent ordinary rectangles and the same D. Let p,r be their ordinary loads at a cell, z=1_D, and O={p+z>=3}, O'={r+z>=3}. Let M={z=0,p=2}, M'={z=0,r=2}.

The exact minimum memberships at that cell follow from the three requirements: when z=1, at least one of u,w is true; if u=0 then p+w<=2; if w=0 then r+u<=2. Thus U necessarily contains O union (O' intersect M), W contains O' union (O intersect M'), and each cell in D outside O union O' requires one hit. Conversely these sets and any assignment of the remaining D cells to one of U,W satisfy all three requirements. The unselected guesses are precisely the residual forced ordinary colours, with at most two slots per player. Each cell has an independent completion.

Since the exact minimum selected cost is 30, at cost30 no additional optional membership is possible: the resulting pair must consist of exactly those forced memberships and a partition of the remaining D cells. The possible overload-size pairs, up to interchanging strips, are (14,14),(14,15),(14,16),(15,15); all other pairs exceed 30 by the previous individual lower bound 14.

## Exhaustive enumeration

[c4_paired_census55.cpp](../sims/c4_paired_census55.cpp) repeats the complete fixed-colour row/column search through overload cost16, but emits the ordered pair of 49-bit masks (O,M) rather than only degree signatures. At each successful leaf, simultaneously relabel the seven ordinary colours according to four categories: in both sides of D, row side only, column side only, neither. Their sizes are (3+h,2-h,2-h,h). D is then fixed, and the residual group consists precisely of permutations within the four categories. The row-profile normalization preceding this step is lossless by simultaneous relabeling; full proof and DP pruning appear in the fixed-colour census.

The full run visits 3,791,008 row systems, 340,273 aggregate DP passes, 211,861,735 exact recursion states and 33,128,523 successful histories, agreeing with the earlier census. Distinct emitted (O,M) pairs by h and overload cost:

| h | 14 | 15 | 16 |
|---|---:|---:|---:|
| 0 | 270 | 23285 | 895920 |
| 1 | 693 | 51215 | 1613528 |
| 2 | 420 | 27241 | 710382 |

[c4_pair_matrices55.cpp](../sims/c4_pair_matrices55.cpp) expands first-strip patterns under the entire D stabilizer and groups them by O; second-strip patterns are grouped without expansion. This covers all relative labelings. Fix O' and set cap=30-|O|-|O'|. Index first-strip O by O intersect D. Every compatible O must include all but at most cap of D outside O'. Enumerate each possible missing subset, and every subset of D intersect O' up to the maximum inside cardinality of an indexed mask. This visits every compatible indexed O. For each pair, the possible actual extra masks M intersect O' and M' intersect O are independently enumerated from the two groups. Their sizes plus missing count must equal cap, otherwise either cost exceeds30 or the already-proved minimum would be violated. Partition the missing D cells in every way. Output both orderings (U,W), then minimize the ordered mask pair under the D stabilizer. This is an exact enumeration of membership pairs, not of all full rule tables. The converse completion argument proves that each emitted pair is realizable in the singleton strip.

Reproduce from the problem directory with the full default profile range (little-endian uint64 binary intermediate):

    g++ -O3 -std=c++17 sims/c4_paired_census55.cpp -o paired-census
    g++ -O3 -std=c++17 sims/c4_pair_matrices55.cpp -o pair-matrices
    ./paired-census 16 7 0 1000000 patterns16.bin > census.log
    ./pair-matrices patterns16.bin > matrices.log
    python3 sims/c4_pair_trace_check55.py matrices.log

Expected SHA-256, respectively:

    4fb14f3312876a1a105d8fc9e32d1aa0c0240ed0d83a51c92d6948bfb280798b  patterns16.bin
    da7abe940f0a3875b5201ff04f34f92d56898faf804df1fcb077748a398791f6  matrices.log

The trace projection obtained independently during pairing agrees exactly with the trace projection of the final 1,346 canonical pairs. This is exhaustive executable evidence, not a fully kernel-certified classification.

## Global consequence and limitation

In the [extreme branch of the exact cost dichotomy](c4-both-shore-costsplit-agent55.md), each colour has one shore of cost30 and the other of cost34; four colours are cheap on each shore. All eight cheap membership pairs must therefore be instantiated from this exact catalogue, sharing the same full guessing tables and the opposite repeated-neighbour lists. This gives a finite template restriction far stronger than per-colour aggregate counts.

However, compatibility of the diagonal projections alone does not exclude the branch. The independent checker above gives a literal legal repeated-view table covering all 56 alternating worlds, with every player/colour trace positive and all eight cheap strips' trace signatures appearing in the catalogue. It does NOT supply compatible off-diagonal rules or a full winner. Complete matrix compatibility and the other case of the dichotomy remain open. No original-problem count change.
