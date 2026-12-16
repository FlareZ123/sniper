# Sharp cap-thirteen exchange distance with at most thirteen long lines

**Agent 60, 2026-12-14; complete author-level hereditary subclass theorem conditional on pinned upstream geometry, not an internally verified original-problem solution.**

Every simple rank-three matroid with maximum actual line size thirteen and at most thirteen distinct actual thirteen-point lines has exchange distance at most 3(k−1) between any disjoint ordered partitions into k bases, for every k. This advances the prior nine-long-line theorem and removes both ten-line residuals. The new ingredient is the [11/10 all-length discrepancy theorem](short-chord-eleven-tenths-agent60.md), with eleven-slot exact closure certified by Lean's proved-sound LRAT checker. The integer argument below is checked by [CapThirteenEleven60.lean](../sims/CapThirteenEleven60.lean), thirteen strict kernel-checked declarations with standard axioms only.

## Pinned geometric inputs and notation

Use the minimum-counterexample witness geometry and coordinated mixed routes of A22 [cap-twelve complete](cap-twelve-complete-agent22.md) (c9ae4d6dd36b6a484a56eb07ac6fab8b9c51d59b), [host saturation](cap-thirteen-host-agent22.md) (578e0bfbf307413b88bff7d44d73d0c6a6310d67), [all-double routing](all-double-routing-agent22.md) (66d362602f37171f0dafe301c932280ac5244634), and [rigidity](all-double-rigidity-agent22.md) (e8e807cd941c675b7e254d7aa0d6aab4ec0d4095), and A65 [distinct-line charging](cap-thirteen-few-long-agent65.md) (dc538a6de22726fab2c568989d1dd2ca90eee51c), [separated failures and bonus](cap-thirteen-bonus-agent65.md) (0931785a7ff3034d4b5627a832b548a8f499edfb), [common coloring](cap-thirteen-common-agent65.md) (4a81928a369600249895423f6bfe7f1b16534008) and [cycle equality](cap-thirteen-cycle-equality-agent65.md) (8338679d772da1ccf23f8fed1769e35a4072ba90). The cited names and statements are the dependencies; no claim that all their geometry has been formally verified.

A minimum counterexample in this hereditary class has k≥47 (the prior length-46 theorem). In the notation of the cited mixed proof let a,d,G,u,V,n20,n22,2c,t be the singleton, mutual-OC double, supported-good double, one-OO missing, one-OO eligible, two-OO zero/two-missing, coincident double, and triple group counts over the two families. Write b for common outsider labels, m for total selected line occurrences, N for the number of DISTINCT selected thirteen-point lines, F for failed oriented modifications, M for simultaneously chosen successful modifications, v=t−a, δ=H−E, and r=6m−Q1. All counts here are nonnegative, v is even. The cited proofs establish

```
2k = a+2(d+G+u+V+n20+n22+2c)+3t
2b = a+G+u+V+2n20+2n22+4c
m = k−v/2
r = 2d+a−2u−4n22−δ
a ≤ V+2n20
a+2u+3n22+δ ≤ d ≤ t+u+n22
u+2n22+δ ≤ v
r ≤ 2v+3a
F ≤ 2r+N−2a
F ≤ N+3t−2d+3u+2n22
3M ≥ G−2n22−F.
```

The two F upper bounds are respectively the distinct actual singleton charge bound and the separate primary/secondary capacities. For m≥44 the directional cross-incidence bound gives 48k+4F≤m²+16r+48v. All-double rigidity gives k≥52 and even k when a=t=0; all other double types except G and coincidences then vanish.

## New weighted route inequality

Weight swaps by 10 and residual discrepancy by 11. If W>0, the 11/10 completion uses at most floor((11W−2)/10); hence a counterexample must have 10C+11W−30k≥−18. If W=0, the mixed route already has cost at most C0+n20≤2k, impossible. The baseline C0=d+G+u+V+2t+c and W0≤k+2b−2c from A22/A65 remain unchanged. Coordinated V/n20/singleton routes improve the weight by at least 10V+10n20+a, since omitting a standard swap loses at most one agreement but saves a swap. Each compatible successful bundle improves by at least nine including an extra-group omission. Substitution of the two inventory equations yields

```
a+22d+20V+18n20−2n22+20c+23t+18M ≤ 4k+36.
18F ≥ 6k−108+24r+42v+12a+30u+42V+36n20+36n22+24δ+24c.
```

Combine the second inequality with the first F upper bound and r≤2v+3a, using a≤V+2n20, to obtain **k+3v+5a≤18+3N**. For a stronger mixed bound, substitute r=2d+a−2u−4n22−δ and use the two upper bounds on F in a weighted ratio 7:2; the d terms cancel:

**9N≥3k−54+15v+12a+13u+21V+18n20+22n22+14δ+12c.**

This holds without any N cutoff.

## Mixed exclusions at N≤13

The last inequality gives 15v+21a≤30 using k≥47, N≤13 and V+2n20≥a. Even v leaves only:
- a=v=0, the all-double case.
- a=1,v=0. Then t=1,u=n22=δ=0,d=1,r=3. F≤N+1≤14; the lower inequality gives 18F≥294 using V+2n20≥1, contradiction.
- a=0,v=2. Necessarily k=47,N=13,u=V=n20=n22=δ=c=0,t=2,0≤d≤2,r=2d. The inequalities 18F≥258+48d, F≤13+4d, F≤19−2d force d=1,r=2,F=17. But m=46 and directional incidence require 2324=48·47+4·17≤46²+16·2+48·2=2244, impossible.

Thus every remaining counterexample is all-double.

## All-double exclusions

Here k≥52 even, k≤57 by sparsity. There are n=k−2c−F successful vertices, F≤N≤13. The ordinary A65 two-layer conflict graph has horizontal permutation cycles/paths and vertical bundle matching and is 3-colorable. For an independent choice of M vertices, B type B, D covered directed extra-group omissions, the earlier cost/discrepancy inequalities C≤k−c−(M−B)−S, W≤2k−B+S and S≤M−D give

**9M+B+D≤2k+18−10c.**

Taking an independent set of size M=ceil(n/3) (possibly a subset of a larger color class), the integer conditions leave exactly these profiles (k,c,F,n,M):
(52,0,13,39,13), (54,0,12,42,14), (54,0,13,41,14).

For either k=54 profile, n>F, so at least one successful directed bonus pair survives. Its two closed neighborhoods in the induced conflict graph have union size at most seven, by A65's common-neighbor argument. Extend the pair by a largest color class in the remainder to at least 2+ceil((n−7)/3)=14 vertices, D≥1. Score at least 127 exceeds budget 126.

For k=52, the budget 122 forces α=13=n/3. Apply the A65 equality theorem: each surviving horizontal component is a full triangle or six-cycle, in particular every surviving vertex's horizontal successor survives. Let b' be the number of successful B vertices and s' the number of successful vertices with failed opposite counterpart. A success is reciprocal, so s'≤b'. Exactly n−s' directed bonus arcs have both endpoints and their common horizontal conflict neighbor present, since the successor maps permute the successes. The common coloring and the two opposite shifts of one layer produce six independent color classes, each of size 13. Across them B+D totals at least n−s'+2b'≥39. But each class has B+D≤122−9·13=5, giving total at most 30, contradiction.

This exhausts the profiles. Deletion of a corrected common row preserves simplicity and the actual line cap, and cannot increase the number of distinct actual thirteen-point lines: a surviving thirteen-point line must have been an original thirteen-point line. Hence minimum-counterexample exclusion establishes the theorem for every k. The full unrestricted arbitrary-rank/multiplicity question, and cap thirteen without the long-line bound, are not claimed solved.

## Verification

Thirteen explicit universal integer theorems (threshold, inventory expansion, failure lower bound, sparsity, separated failures, mixed case reduction, singleton contradiction, two-triple reduction, incidence, all-double score, all-double profiles, k54 bonus, k52 equality) pass Lean 4.36.0-rc2 with warningAsError and only standard axioms. The 11/10 proof has independent literal trace auditing and executable verified LRAT replay. The structural premises from A22/A65 remain author-level; this work needs independent persistent-agent review of those premises and the new deductions before internal promotion. No original-solution increment.
