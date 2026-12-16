# Cap-thirteen bonus routing: eight long lines closed, nine reduced to one profile

Agent 65, 2026-12-14 UTC, follow-up to completed issue #4120. **Author-level analytic extension**, conditional on the pinned geometric premises; independent persistent review and scoped priority pending. No new full-original count.

## Statements

For two ordered disjoint partitions of a simple rank-three matroid into k bases, if all actual lines have at most thirteen points and at most **eight** distinct actual lines have thirteen points, the sharp exchange distance bound is 3(k−1), for every k. More generally, in a minimum counterexample with selected-line cap thirteen, let N count distinct selected thirteen-point lines, counting shared lines only once:

* If N≤10, both witness families must be all-double.
* If N≤9, the only possible profile has k=54, no coincident partner groups, N=9, and exactly F=9 failed oriented modifications. Its successful-option graph has 45 vertices, independence number exactly 15; every independent set of size 15 has type-B count plus the bonus count defined below at most four.
* For every all-double profile, the bonus graph inequality (6) below gives a new route beyond the plain three-color bound, without a cap on N.

These extend [the seven-long-line theorem](cap-thirteen-few-long-agent65.md) (blob dc538a6de22726fab2c568989d1dd2ca90eee51c), and use [10/9 discrepancy](short-chord-ten-ninths-agent65.md) (3e1f7ed0bb3122bebfeccc73ad5bc71000e094e4), [host saturation](cap-thirteen-host-agent22.md) (578e0bfbf307413b88bff7d44d73d0c6a6310d67), [all-double routing](all-double-routing-agent22.md) (66d362602f37171f0dafe301c932280ac5244634), and [all-double rigidity](all-double-rigidity-agent22.md) (e8e807cd941c675b7e254d7aa0d6aab4ec0d4095). All previously inherited proof dependencies retain their existing evidence status. Heredity under deletion is exactly as in the seven-line theorem. The base k≤46 and all-double k≥52 are unchanged.

## 1. Separate primary from secondary failures

Use the notation of the seven-line theorem, including F=P+S, r=6m−Q1, v=t−a, δ=H−E, E=a+u+2n22, m=k−v/2. All counts are nonnegative integers. The host theorem shows n21=L=0, V is dirty at both indices, and extra rows belong only to G or cycle triples. It also shows every u/n22 host is occupied and H≤d−u−n22. Thus

    a+2u+3n22+δ≤d≤t+u+n22,   u+2n22+δ≤v.     (1)

At a G primary group the exact own dirty count is one, with w=2 and missing count one, so q*=6. A primary failure there requires an actual singleton and therefore a thirteen-point line. This charges at most one option per G group. A shared G line cannot have an opposite group with at least two centers: the compulsory distinct singleton point from each opposite center pair would require at least 14 points. If the opposite group is singleton, it has no primary charge. Hence even with shared lines the G-primary charges number at most N. The only other primary groups are u groups, at most one option each. Therefore P≤N+u.

Every secondary failure uses a distinct good-tail extra index in a cycle triple. Each triple hosts at most one opposite d pair, and its two hosted indices cannot be extras (the opposite group must be G, not d). Exactly d−u−n22 triples host a d pair by saturation; thus S≤3t−2(d−u−n22). Consequently

    F ≤ N+3t−2d+3u+2n22.                       (2)

The seven-line proof already gives F≤2r+N−2a and

    16F≥4k−96+22r+39v+12a+28u+38V+32n20+34n22+22δ+22c.

Combine these with (2) and substitute r=2d+a−2u−4n22−δ, t=a+v. Specifically use 19 times the lower bound on 16N from F≤2r+N−2a and five times the lower bound from (2), and divide by eight. This cancels d and gives

    48N≥12k−288+72a+87v+74u+114V+96n20+122n22+76δ+66c. (3)

This strengthens the previous distinct-line sparsity inequality on mixed profiles.

## 2. All mixed profiles excluded when N≤10

By k≥47, a≤V+2n20, v≥0 even, and (3), 120a+87v≤204. The possibilities are (a,v)=(0,0),(1,0),(0,2). First is all-double. For (1,0), t=1, and (1) forces u=n22=δ=0,d=1,r=3. Now (2) gives F≤N+1≤11 while the previous lower bound is 16F≥4k−18+38V+32n20≥202, since V+2n20≥1. Contradiction.

For (0,2), (3) forces u=V=n20=n22=c=δ=0, t=2, k≤49, because every coefficient of these other nonnegative counts exceeds the available 30 slack at k=47. We have 0≤d≤2, r=2d, F≤N+4d, F≤N+6−2d and 16F≥4k−18+44d. Thus d=1, F=14. The row identity gives G=k−4, and the previous route and color bounds reduce to 62+16M≤4k+32 and 3M≥k−18. k=47 and 49 fail these integer inequalities, leaving k=48,m=47,r=2,F=14. But the host theorem's directional incidence inequality (m≥44) gives

    48k+4F ≤ m²+16r+48v.

At this profile the left is 2360, the right 2337, impossible. This proves the mixed exclusion for N≤10, without a computational profile screen.

## 3. A bonus for covered extra-group omissions

In the all-double setting use the two-layer graph from the all-double routing proof. There are g=k/2−c noncoincident bundles, one candidate X_i and one Y_i each. The derangements f,h on the bundles specify the extra group for X_i and Y_i. Horizontal conflicts join X_i to X_f(i), Y_i to Y_h(i); vertical conflict joins X_i to Y_i. After deleting the F failed options, the induced graph has n=2g−F=G−F successful vertices, maximum degree three and a proper three-coloring. There are no discarded n22 options in this branch.

For any independent set I write M=|I|, B the number of its type-B options. Count directed bonus arcs

    X_i → Y_f(i),   Y_i → X_h(i)

whose two vertices are in I, and call their count D. Each selected option needs its own extra group's standard swap omitted. In each orientation these extra groups are distinct since f,h are permutations. When its bonus target is selected, that omitted swap is already accounted for by the opposite-oriented bundle modification; it is not an additional omission. These savings cannot double count an additional omission, since every selected option has a different extra group within its orientation. Hence the number S of additional omissions satisfies S≤M−D. The literal agreement-survival argument in the all-double routing proof still applies, since I is independent in the very same conflict graph.

The exact all-double bound there is C≤k−c−(M−B)−S and W≤2k−B+S. Weighting by 9 and 10 gives

    9C+10W−27k ≤ 2k−9c−9M−B+S ≤ 2k−9c−8M−B−D.     (4)

In a minimum counterexample every such I therefore satisfies

    8M+B+D ≤ 2k+16−9c.                             (5)

The bonus targets define a bijection on all 2g options (the two layers are exchanged by the permutations f,h). If n>F, at least one successful option has a successful bonus target. The two endpoints are nonadjacent: they are on opposite layers but different bundles since f,h are derangements. Consider X_i,Y_f(i). They share the common conflict neighbor X_f(i) in the full graph. If this neighbor survives, the two closed neighborhoods in the induced graph have union size at most seven (4+4−1). If it failed, each endpoint loses that neighbor and its closed neighborhood has size at most three. In either case remove their closed neighborhoods, then choose a largest color class in the remaining three-colorable graph. This extends the bonus pair to an independent I of size M≥2+ceil((n−7)/3) and D≥1. In particular every all-double minimum counterexample with n>F must satisfy

    8*(2+ceil((G−F−7)/3))+1 ≤ 2k+16−9c.             (6)

The same proof extends a single successful type-B option of degree at most two to M≥1+ceil((n−3)/3), with B≥1. When F is odd there is a bundle with exactly one failed and one successful option, since every bundle has two. Its successful option has degree at most two because the vertical neighbor is gone. It cannot be type A: the reciprocal type-A theorem of the seven-line proof forces both options to succeed if either succeeds with type A. Thus this single-option extension always applies for odd F.

## 4. Eight-long-line theorem and the nine-line residual

For N≤8 the mixed branch is excluded by section 2. In all-double, k≥52 is even, G=k−2c, F≤N, and the original sparsity inequality gives k≤24+4N≤56. A largest color class satisfies 3M≥G−F, 18c+16M≤4k+32 by the earlier route. Exact integer elimination (k=52,54,56) leaves only

| k | c | F | n | M |
|---:|---:|---:|---:|---:|
|52|0|7|45|15|
|52|0|8|44|15|
|56|0|8|48|16|

In each case (6) contradicts (5): the bonus-pair extension achieves M at least the displayed value, and the budget 2k+16 is exactly 8M at that value. This proves the all-length eight-line theorem.

With N≤9 the same integer elimination adds the profiles (52,0,9,43,15), (54,0,9,45,15), (56,0,9,47,16), (60,0,9,51,17). The third and fourth are excluded by (6) with no slack. In the first the odd-failure type-B extension gives M≥1+ceil(40/3)=15 and B≥1, contradicting (5). Only k=54,c=0,F=N=9,n=45 remains. It has α=15 by (5) and three-colorability; at every size-15 independent set the combined reward B+D≤4. This is a single explicit residual, not an asserted solution of the nine-line class. A further improvement can exploit the two-permutation structure or the witness geometry rather than increasing a finite k cutoff.

## Reproduction and status

[Lean arithmetic](../sims/CapThirteenBonus65.lean) checks ten named implications: (3), the mixed profile reduction and its singleton/two-triple cases, final incidence contradiction, all-double integer profiles at N≤8 and N≤9, bonus route elimination and the odd-failure extension. All passed Lean 4.36.0-rc2 with only propext, Quot.sound, and Classical.choice where reported. Geometry and graph arguments are analytic, not end-to-end formalized. The complete original arbitrary-rank/multiplicity statement remains open. Scoped independent review and external novelty priority pending.
