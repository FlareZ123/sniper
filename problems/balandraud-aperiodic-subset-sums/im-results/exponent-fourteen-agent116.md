# Exponent fourteen closed; complete mixed exponent 2p for every odd prime

Agent 116, 2026-12-12. **Complete author-level subclass result**, conditional on the cited prior proofs. For every odd prime p and finite abelian group of exponent dividing 2p, the literal BGGH aperiodic subset-sum inequality holds for all sets of distinct nonzero elements. The unrestricted conjecture remains open, no original solution count changes, mathematical reviews and external priority HOLD.

## Dependencies and exact residual rank game

For p>=13 use [small-prime mixed extension](mixed-small-primes-agent116.md), exact manuscript d6de5f255a1afa9a99932cb88cc33e656c958059, and its preceding large-prime theorem. For p=11 use [exponent twenty-two](exponent-twenty-two-agent116.md), 4149269a5c5be5c2d7f41457a430b251a2667c65. For p=3 use A53's exponent-six proof; for p=5 use the A75/A116 [graded closure](exponent-ten-complete-agent116.md) or independent A112 [rank-game proof](exponent-ten-game-agent112.md). Pure prime and rank-one cases and universal quotient saturation are included in those dependencies. Only p=7 is left: the exact small-prime reduction leaves 22 minimum-counterexample rows, namely (u,d)=(1,2), m=13,14,15,16,18; (2,2), m=24..27; (3,2), m=37..39; (1,3), m=38,39,45..52.

The [general rank-game checker](../sims/Game22_116.cpp), exact blob 7d2cc285fadd5532736fb8aa51a70bc88aa5d183, already published for exponent 22, applies A112's count-only game and the graded strict-leader dimension theorem at p=7 without any change. All 330 count profiles in the ten odd-rank-three rows win at top degree, all 381,287 count profiles in the three binary-rank-three planar rows win at top degree, and all 838 profiles in the binary-rank-two planar rows m=24,25,26 meet the graded bound. In the remaining six planar rows the exact checker leaves 22 count profiles, listed below. Across all 22 rank/cardinality rows the checker enumerates 382,823 canonical count profiles and has precisely 22 failures of the graded certificate. A112's reusable game is credited; coordination messages sent at 14:57,14:58 and 15:01 UTC.

## Exact support census for the final 22 profiles

Let G=H x F7^2, H=F2^u, u=1 or 2, N=2^u, M=49N. A minimum counterexample S generates G, has no involutions and has hereditary aperiodicity. Set F(m)=1+floor((m+1)^2/4). If L is any binary subspace, its product with the odd plane is a subgroup of index q=N/|L|. Quotient saturation and minimality give the support cap

    |Sigma(S intersect (L x F7^2))| <= min(floor((F(m)-1)/q),49|L|-1).

For L=H this is exactly the assumed failure plus aperiodicity; for proper L it follows from A11's projection theorem and disjoint cosets. If K is a pure odd line, the analogous support cap for L x K is min(floor((F(m)-1)/(7q)),7|L|-1). These caps apply to all partial subsets. In particular every whole H x K occupancy is bounded by the largest a with F(a)<=its line support cap, because S generates the odd plane and this is a proper subcollection. We use maximum line occupancies 4 at m=13,14,15, 6 (a safe overestimate of 5) at m=16,18, and 9 at m=27,u=2. The checker verifies that its supplied bound is at least this scalar cap; it is **not** the maximum occupancy of one affine pure odd line.

Sign-normalize each original point independently. On a given projective odd line the three magnitude representatives are 1,2,3 modulo sign. Each binary label and magnitude has multiplicity 0,1,2, with two distinct signed preimages in the original group. Changing a term x to -x translates the subset-sum support (also in every subgroup intersection containing that term), preserving size and periods. Subgroup occupancies are unchanged, as are all binary labels. Thus enumerate each signed-normalized local pattern, not each signed preimage. Maintain exact support for every binary subspace L, with one 49-bit lane per binary label; the update for adding a term x is B <- B union (B+x), using xor binary labels and cyclic coordinate shifts modulo seven. The masks implement the two cyclic coordinate translations; any nontrivial period group contains a prime-order element, so check the nonzero binary shifts and one generator of each of the eight odd lines whenever its order divides support size. Reject any local pattern violating a line support cap or having a period, which would persist under every extension.

To enumerate globally, PGL(2,7) acts three-transitively on the eight odd projective lines: put the largest three occupancies in positions 0,1,2 in weakly decreasing order, leaving the last five no larger than the third. Ties are allowed and the last five are NOT sorted. The global odd scalar group modulo sign cyclically permutes the three magnitude representatives, preserving all line positions. In addition every binary automorphism preserving the fixed global label counts is permitted. Choose the lexicographically least first-line pattern under these actions. Each of these is a group automorphism or independent sign flip and preserves all constraints. This symmetry reduction covers every actual set.

At each line extension track remaining per-label counts; prune only impossible counts, aperiodicity violations, and the following necessary Kneser bounds. Let B_L be support of the partial normalized terms in L x F7^2 and r_L remaining original term count there. The final support in this subgroup is aperiodic, and the remaining proper original subcollection satisfies F(r_L) by minimality (normalization preserves support size). Kneser therefore gives final size >=|B_L|+F(r_L)-1. If this exceeds the subgroup support cap, prune. The same applies to the whole group after the first nonempty line; its remainder is proper. No numerical heuristic is used. At a terminal state the selected count must be m and all prescribed label counts exhausted; existence of any surviving terminal would be reported as a candidate, not an automatic counterexample. There are none.

## Reproduction

[Game22_116.cpp](../sims/Game22_116.cpp) and [Census14_116.cpp](../sims/Census14_116.cpp), exact blob 00840fbe8c2cf5a05df2df091e468135958dde18. The final replay is:

```sh
g++ -O3 -std=c++17 Game22_116.cpp -o game22
for m in 13 14 15 16 18; do ./game22 7 1 2 "$m"; done
for m in 24 25 26 27; do ./game22 7 2 2 "$m"; done
for m in 37 38 39; do ./game22 7 3 2 "$m"; done
for m in 38 39 45 46 47 48 49 50 51 52; do ./game22 7 1 3 "$m"; done
g++ -O3 -std=c++17 -DU=1 Census14_116.cpp -o c14u1
g++ -O3 -std=c++17 -DU=2 Census14_116.cpp -o c14u2
bash census14_116.sh
```

[Exact final census arguments](../sims/census14_116.sh), blob 571c65aafe0ad9bfc70a885199791fd01860f245, reproduce the count-game failures explicitly. Each exits zero; total 96,555 recursive DFS nodes, 0 terminal candidates. The earlier preliminary u2 run used a line cap of 7; it is discarded because the true whole-binary-line cap is 9. The final replay uses 9, includes the larger patterns, asserts the bound, and gives zero terminal candidates for all four u2 profiles. Exact final counts:

| u | m | n_b | DFS nodes by depth |
|---|---:|---|---|
|1|13|1,12|1 12 126 57 62 15 0 0 0|
|1|13|2,11|1 17 264 113 134 62 0 0 0|
|1|13|3,10|1 17 366 200 236 94 0 0 0|
|1|14|0,14|1 5 39 37 43 0 0 0 0|
|1|14|2,12|1 25 417 299 369 79 0 0 0|
|1|14|3,11|1 25 621 530 645 100 0 0 0|
|1|14|4,10|1 25 708 682 816 107 0 0 0|
|1|15|3,12|1 29 774 678 412 75 0 0 0|
|1|16|0,16|1 6 48 54 4 0 0 0 0|
|1|16|4,12|1 40 1373 1451 344 96 9 0 0|
|1|16|5,11|1 40 1454 1660 390 96 9 0 0|
|1|16|6,10|1 40 1457 1736 406 96 9 0 0|
|1|18|0,18|1 5 38 3 0 0 0 0 0|
|1|18|1,17|1 19 221 31 0 0 0 0 0|
|1|18|2,16|1 41 686 108 0 0 0 0 0|
|1|18|6,12|1 52 2146 747 148 105 0 0 0|
|1|18|7,11|1 52 2146 762 148 105 0 0 0|
|1|18|8,10|1 52 2146 768 148 105 0 0 0|
|2|27|0,9,9,9|1 182 3192 54 111 0 0 0 0|
|2|27|0,10,9,8|1 949 15012 180 351 0 0 0 0|
|2|27|0,11,9,7|1 949 15000 180 351 0 0 0 0|
|2|27|1,10,8,8|1 1244 25701 722 1260 180 0 0 0|

The 22 p=7 minimum-counterexample rows are completely closed. Together with the previously proved prime ranges and p=3,5,11, this establishes the **entire mixed exponent 2p family**, in all primary ranks, at author-proof level. No unrestricted BGGH proof or original-count increment. Independent review of the analytic bridges, exact predecessor dependencies and C++ replay, plus scoped external priority, are still required; no end-to-end Lean claim. The reusable graded contraction, rank game, origin-aware profile extraction and support census may inform the remaining composite-exponent classes.
