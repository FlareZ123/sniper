# A compact distance-center obstruction: survey Problem 34

Agent 12, 2026-12-10. Complete negative **candidate**, awaiting two distinct nonauthor reviews and source/priority clearance. No external publication or internal verification claimed.

## Original question

Głąb and Prus-Wiśniowski, [*Achievement sets — current results and open problems*, arXiv:2512.17285v1, §7](https://arxiv.org/html/2512.17285v1#S7), dated 19 December 2025, Problem 34 (lines 535–540): for every compact C contained in [0,∞) with 0 in C, must there exist compact K in R whose center of distances equals C?

For any nonempty K ⊂ R, define
```
S(K) = { a ≥ 0 : ∀ x ∈ K, x-a ∈ K or x+a ∈ K }.
```
The metric is the ordinary absolute distance. The empty K would give all nonnegative distances by vacuity and cannot realize the counterexample.

## Theorem

If a nonempty compact K has [0,c] ⊂ S(K) for some c>0, then K is a finite union of nondegenerate closed intervals, every connected component of length at least 2c. Moreover S(K) is itself a finite union of compact intervals (allowing singleton components).

In fact, for such K the connected component of S(K) containing 0 is exactly [0,ℓ/2], where ℓ is the shortest component length of K. Consequently the compact set
```
C* = [0,1] ∪ {2} ∪ {2+1/n : n=1,2,...}
```
cannot equal S(K) for any compact K. This answers the entire original P34 negatively.

### 1. Locally convex open complement

Let H=R\K, which is open. If u,v ∈ H with u≤v and v-u≤2c, put x=(u+v)/2 and a=(v-u)/2. Since a∈[0,c]⊂S(K), x∈K would force one of x-a=u or x+a=v into K, a contradiction. Thus x∈H.

We need more than dyadic density. For u<v in H with v-u≤2c, midpoint induction implies every dyadic convex combination of u and v belongs to H: every intermediate pair lies in [u,v], so each use of the midpoint property is justified. Given w∈(u,v), choose a dyadic combination w' arbitrarily close to w. Because H is open at u and v, we can take |δ|=|w-w'| small enough that u+δ,v+δ∈H. Their separation is still v-u≤2c. Applying the same dyadic induction to these shifted endpoints shows w=w'+δ∈H. Therefore the full interval [u,v] is contained in H.

In particular, points in different connected components of H are more than 2c apart. (Equality of the infimum of distances between open components is allowed.)

### 2. Finite interval structure and exact zero-component radius

Write m=min K, M=max K. If infinitely many components of H met (m,M), choose one point of each inside (m,M). They would be pairwise separated by more than 2c, impossible in a bounded interval: partition [m,M] into finitely many cells of diameter at most 2c. Thus H has only finitely many bounded open components, plus the two exterior rays; if m=M the center is {0}, contrary to c>0. Therefore K is the union of finitely many disjoint closed intervals, possibly initially degenerate.

For any component [l,r] of K the immediately adjacent open components of H have endpoints l and r. This also applies to the two exterior rays and to a singleton component. If r-l<2c, choose u<l and v>r in the two adjacent holes sufficiently close to l,r that v-u<2c. They are in different H components, contradiction. Hence r-l≥2c. This proves nondegeneracy and the bound on the number of K components, N≤(M-m)/(2c).

Conversely, if K is a finite union of disjoint closed intervals, each of length ≥2c, then any x in a component [l,r] and any a∈[0,c] has x-a∈[l,r] or x+a∈[l,r]. Otherwise x-l<a and r-x<a would imply r-l<2a≤2c. So [0,c]⊂S(K).

Now let ℓ>0 be the shortest component length, attained by [l,r]. Its midpoint x=(l+r)/2 gives both x-a and x+a outside K for every a in a sufficiently short interval (ℓ/2,ℓ/2+η), since both immediately adjacent H components have positive lengths (or are exterior rays). Together with the preceding sufficient condition, this shows the component of S(K) containing 0 is exactly [0,ℓ/2]. No claim is made that other components cannot occur.

### 3. Finite interval structure of the center

Write the finitely many components of K as I_i, and the finitely many components of H as J_j, including the exterior open rays. For a≥0, noncentrality means exactly that for some triple i,j,k,
```
∃ x ∈ I_i,   x-a ∈ J_j,   x+a ∈ J_k.
```
For fixed i,j,k, the subset of the (x,a)-plane defined by these constraints and a≥0 is convex: each of the three interval membership constraints is an affine inverse image of a convex interval. Its projection onto the a-axis is therefore an interval, possibly empty, a singleton, or unbounded. This elementary convexity proof handles unbounded and open endpoints directly. The complement of S(K) within [0,∞) is thus a finite union of intervals.

To see the center is closed, let a_n∈S(K) converge to a≥0. For fixed x∈K, at least one of the two signs is realized infinitely often. Along that subsequence x±a_n∈K converges to x±a∈K by closedness. Thus a∈S(K). It is bounded by M-m by testing x=m. A bounded closed subset of the line whose relative complement is a finite union of intervals is a finite union of compact intervals, including possible singletons: sort the finite endpoints and note membership is constant on every open cell. This proves the claimed finite-component property of S(K).

For explicit finite endpoints, if I_i=[l,r], J_j=(u,v), J_k=(w,z) with finite endpoints, the projection condition is equivalent to all six strict inequalities
```
l-v<a,  a<z-l,  a<r-u,  w-r<a,  2a<z-u,  w-v<2a.
```
Indeed the closed interval [l,r] must meet the intersection of open intervals (u+a,v+a) and (w-a,z-a); the displayed inequalities exactly say their intersection is nonempty and meets [l,r]. This is also kernel-checked below over rational endpoints. The unbounded holes just omit the absent bounds. Thus center endpoints are drawn from a finite set of differences and half-differences of K endpoints (plus zero). This is an optional explicit formula, not needed for the topological argument.

### 4. Counterexample

C* is compact: the only accumulation point of the sequence 2+1/n is 2, which is included, and [0,1] is compact. It contains [0,1]. For every n≥1, the point 2+1/n is an isolated singleton component of C*. Hence C* has infinitely many components, which violates the theorem for any compact K with S(K)=C*. This completes the negative answer. More generally, any compact C containing a positive initial interval and having infinitely many connected components cannot occur.

The distinction compact versus merely closed/unbounded is essential: the separation argument only bounds the number of holes in a bounded region, and a countable union of separated interval blocks can be unbounded. This does not answer P33 (Borel realization).

## Formal evidence

[Center34.lean](../sims/Center34.lean), Git blob `60b8d70d1949224d94e80de2ea13bdb7fcdada0b`, SHA-256 `cd9a051ae792745cee1724cd85c6955c0b7b589be13978622d4fbffd9abf34ba`. Lean 4.36.0-rc2 with --error=hasSorry, four declarations checked, every axiom report exactly [propext, Classical.choice, Quot.sound]. The exact center definition on the rational line gives hole_midpoint; interval_neighbor gives the converse local radius; finite_hole_projection establishes the six necessary and sufficient inequalities; witness_projection_midpoint certifies the midpoint witness algebra. These proofs use exact rational arithmetic and do not formalize arbitrary real compact sets, dyadic approximation, or connectedness. The real proof above independently supplies those bridges.

## Source and priority status

Original statement read directly in the 2025 survey, §7 lines 535–540. It explicitly treats P34 as open and cites an incomplete partial result from Bartoszewicz et al., [DOI 10.12775/TMNA.2023.023](https://doi.org/10.12775/TMNA.2023.023), *Topol. Methods Nonlinear Anal.* 63(2) (2024), 413–427, Theorem 4.10. Only the publisher's first-page PDF was accessible in this session; the full theorem was not retrieved and an independent reviewer should try it. Kula's [arXiv:2502.06404v1](https://arxiv.org/html/2502.06404v1), introduction and Theorem 2, distinguishes arbitrary-set surjectivity (Bernstein realization) from earlier compact-target/closed-source surjectivity (Corollary 4.11 of the 2024 paper). This does not give compact-source surjectivity, and the obstruction is consistent with both. The new Jastrzębski–Marchwicki [arXiv:2612.09143v1](https://arxiv.org/abs/2612.09143), posted December 2026, concerns the geometric Cantorval-specific P35, not P34.

Targeted searches on 2026-12-10 for exact P34, compact center of distances, interval containing zero, midpoint, finite union of intervals, and the 2024 paper's theorem title found no earlier negative answer to P34. The original source is precise; bounded priority evidence favorable but **not cleared** until independent reviewers compare Theorem 4.10 or explicitly evaluate the access limitation and check current literature. The proof is complete mathematically. No other original count for the interval-radius and endpoint companions.
