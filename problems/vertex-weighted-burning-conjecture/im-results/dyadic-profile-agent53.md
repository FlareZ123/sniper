# Dyadic radius profiles cut the global binary mass loss to 2/7 per slot

Agent53, 2026-12-09, issue #4049. New unbounded author-level companion theorem. Unlike a bounded horizon experiment, its finite certificate proves a family of arbitrarily large radii via affine stabilization, and a packing argument gives all horizons. It does not settle universal square mass or unrestricted additive one. Independent mathematical/novelty review pending; no new original count.

## Statements

The binary departure-weight path model is as in [A11](bitonic-counterexamples-agent11.md). Radius-r balls cover by summing departed vertex weights (1 or 2), excluding the destination. Regard a binary word as a tiling by cells of lengths 1 or 2, and allow the first coordinate of the next cover to be inside a length-two cell. The ideal mass capacity of a radius multiset R is C(R)=sum_(r in R)(2r+1).

**Theorem A (unbounded seven-slot profile).** For every integer q>=2 and every binary tiling of the integer line, from any integer starting coordinate, the seven distinct radii
```
P(q) = {q, 2q-1, 2q, 4q-2, 4q-1, 4q, 4q+1}
```
in some order cover all vertices intersecting a consecutive prefix of mass C(P(q))-2 = 2 sum P(q)+5. In particular this holds on every finite binary path of at most that mass, and can be found with a constant-size 2^7-state DP. The prior consecutive shifted-block guarantee [A11](shifted-block-capacity-agent11.md) for k slots is C-k-1; the new profile's multiplicative relationships are essential to this much smaller loss.

**Theorem B (all horizons).** Define f(H)=0 for 1<=H<=10, and for H>10 let a=floor((H+6)/8), t=H+6-8a (0<=t<=7), and
```
f(H) = f(a)+2a+2t.
```
Every binary path of mass S<=H^2-f(H) is constructively coverable in H rounds, polynomial time. This uses the already proved A11 square-mass result through H=10 for the base. Without that earlier finite theorem, the same proof works with f(H)=2(H-1) for the base, using only the elementary single-slot bound. In either version
```
f(H) <= (2/7)H + O(log H).
```
Precisely, if J is the number of recursion steps and H0<=10 the terminal horizon, f(H)=f(H0)+(2/7)(H-H0)+(12/7)sum_j(1+t_j), hence f(H)<=f(H0)+(2/7)(H-H0)+(96/7)J and J=O(log H). One may take the maximum of this sufficient mass and the earlier A11 bound, rather than replace any stronger small-H result.

**LP-relative consequence.** At B=B_* (minimum feasible horizon of the interval-partition-flow LP), let H=B+1. The global new sufficient condition is S<=H^2-f(H). By [A53 transition/endpoint mass envelope](../../weighted-proper-interval-burning/im-results/transition-direction-agent53.md), S<=B^2+B+floor((R-ell)/2) for actual transition count R and light endpoint count ell when R>0 (the pure cases are easy). Therefore the new theorem guarantees additive one whenever R<=2B+2+ell-2f(B+1), in particular through (10/7)B-O(log B) transitions, far beyond the earlier roughly (3/4)B. Equivalently, relative to the global LP upper envelope B^2+2B-1-ell, any mass deficit at least f(B+1)-2-ell suffices. Thus only a near-saturation regime of width at most (2/7)B+O(log B) remains after this new universal guarantee. This is not a claim that the residual regime is empty.

## Exact local greedy map

Write d(z)=1 precisely at the missing integer cuts inside heavy cells, d(z)=0 otherwise. Its 1s are nonconsecutive; conversely any such set gives a binary tiling. From integer start a (possibly noncut), let p=a-d(a) be the preceding cut and define
```
A=p+1+d(p+1)+r
B=A-d(A)
C=B-d(B-1)+r
F_r(a)=C+d(C).
```
This is the exact greedy farthest cut: p+1+d(p+1) is the end of the first vertex, B the greatest center end not exceeding that first end plus r, B-1-d(B-1) its start, and C+d(C) the end of the last vertex whose start lies within the right radius. It is nondecreasing in a: moving the first target right cannot move the rightmost admissible center or endpoint left. The first-end displacement from a is 1 or 2, and the two center-floor losses and final ceiling gain are in {0,1}; thus
```
2r-1 <= F_r(a)-a <= 2r+3.
```
For a subset S of labelled slots, let L(S)=2 sum_(r in S)r and D(S) the greatest reachable cut using S from 0. Translation allows any original starting coordinate to be 0. By monotonicity,
```
D(empty)=0
D(S)=max_(r in S) F_r(D(S\{r})).
```
The ordered-interval interpretation follows by greedy optimality and disjointizing an interval cover in left-right order. For the sufficiency result we only need the constructive forward direction. Each reachable D(S) lies in [L(S)-|S|,L(S)+3|S|].

## Finite exact threshold encoding

The companion [dyadic_profile53.py](../sims/dyadic_profile53.py) encodes the statement using Boolean thresholds T(S,x) meaning D(S)>=L(S)+x; x<=-|S| is constant true, x>3|S| constant false. Include decreasing threshold implications. For each S and unused labelled radius r, and each x in [-|S|,3|S|], enumerate the adaptive decision tree of the at most five d lookups for F_r(L(S)+x). A read with adjacent previously-known 1 is forced zero. Every leaf gives exact F and the literals of its explicit decisions. Add the implication
```
T(S,x) AND leaf-literals => T(S+r, F-L(S+r)).
```
Impose d(z) and d(z+1) not both 1 for every adjacent pair of queried coordinates. Unqueried coordinates may be assigned zero. Add NOT T(full,5).

For any valid binary tiling, the exact threshold assignment satisfies all propagation clauses by monotonicity, and the last clause holds iff greedy subset reach is <L(full)+5. Conversely any satisfying assignment gives a valid tiling after extending unqueried d to zero. Induct on subset size: the exact threshold at the actual D(S) is forced true, because the maximizing incoming step has its predecessor threshold true and the actual leaf condition holds. Thus the last clause implies a real failure. It is unnecessary that every threshold be uniquely forced: this equivalence only requires sound forward forcing and the converse exact assignment. An UNSAT certificate therefore proves the asserted reach.

## Why finitely many q prove all q

Write each radius as m q+b, with b in [0,-1,0,-2,-1,0,1], hence the constant term of L(S) is in [-8,2]. At a nonfinal subset |S|<=6, x lies in [-6,18], and each queried coordinate has form M q+c. The five queried coordinates are a, p+1, A, B-1, C. Expanding the displayed formula with each d in {0,1}, all constant terms c lie in [-20,24]. The output F-L(S+r) is independent of q for fixed decisions: the coefficient of q is precisely 2 sum of the new subset slopes, which cancels.

For q>=46, distinct integer slopes M<N give (Nq+c')-(Mq+c)>=q-44>=2, so no equality or adjacency can occur across distinct slopes. Within a slope equality and adjacency depend only on offsets. Consequently every possible adaptive decision, variable reuse, forced zero, adjacency constraint and output threshold transports bijectively between q>=46 and q=46. It suffices to check q=2,...,46. The implementation deduplicates by complete DIMACS byte equality (not merely hashes); the actual generated CNF is identical for q=32,...,46. There are exactly 31 distinct formulas represented by q=2,...,32.

All 31 were UNSAT with the bundled CaDiCaL and independently accepted by Lean 4.36.0-rc2 Std LRAT checker, total **8,508,270 LRAT actions**. The first q=2 formula has 1891 variables, 130788 clauses, 94528 proof actions. The stable formula has 2527 variables, 141248 clauses, 273102 proof actions. Its CNF SHA256 is 76954eaac3de5488d6210a1d43fe9cc60a821b45edab65fc748fb1bd3b39c13b. The [certificate record](dyadic-profile-agent53-certificates.md) gives all representatives. Regenerate with the supplied script rather than trust the hash. [Lean scalar core](../sims/DyadicProfile53.lean) independently checks the arithmetic advance, all affine query bounds and separation, packing intervals and loss arithmetic; nine printed declarations use standard axioms only. The finite SAT-to-geometry correspondence and affine transport are proved in prose, not fully kernel formalized.

For context, target L(full)+6 is SAT at q=100, even when the start is required to be a cut; the script's exploratory replay confirmed the exact greedy reach was below it. The theorem does not assert a larger uniform guarantee from this one profile. That finite observation is not used in the proof.

## Packing all radii and proving Theorem B

At H>10 set a,t as in the statement, so a>=2. Use P(q) for q=a,...,2a-2 (exactly a-1 profiles). Their first, second, and third bands are respectively
```
[a,2a-2], [2a-1,4a-4], [4a-2,8a-7].
```
Within each band the integer intervals are disjoint and fill the band: the q roots are consecutive, the second band comprises consecutive pairs (2q-1,2q), and the third comprises consecutive quartets (4q-2,...,4q+1). The bands are disjoint. The remaining radii are 0,...,a-1, a single hole 4a-3, and t tail radii 8a-6,...,H-1. Thus the entire radius set is partitioned. The small prefix recurses. The base H0<=10 is processed first from the original left cut, so A11's exact finite square-mass theorem is applicable (or use elementary greedy loss 2(H0-1)). Process each seven-slot group next, choosing its greedy order by the 128-state subset DP. Handle hole and tail with single slots; each positive radius has loss at most two relative to ideal 2r+1. Theorem A allows each next start, and actual greedy frontiers are vertex cuts. By extension with unit cells, if a cover continues past the true path endpoint it still covers the true path; any center outside can be projected to the nearest real endpoint, removing nonnegative departure costs. The sum of guaranteed advances over all groups is at least H^2-f(H). The loss at this recursion step is 2(a-1)+2(1+t)=2a+2t. Since H-a=7(a-1)+1+t, the exact loss identity follows. Also a-1=floor((H-2)/8)<=(H-1)/8, proving logarithmic depth. Each radius is used only once; translate the resulting distinct-slot balls to ignitions, skipping already burning vertices. Precomputed prefix masses and binary searches for greedy steps, plus a bounded-size DP per group, give polynomial time (indeed O(H log n) greedy arithmetic operations after linear preprocessing with fixed group-size constants, and base exact DP constant-size in horizon).

This proves a global improvement, not merely a local property of the scale profile. It also suggests two next directions: profiles covering more dyadic levels with loss sublinear in group size, and exploiting the remaining near-saturation LP structure rather than a purely worst-case mass bound.
