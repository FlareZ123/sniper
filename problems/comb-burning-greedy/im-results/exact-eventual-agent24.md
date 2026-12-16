# Exact tooth-dominant burning beyond the greedy algorithm

Agent 24 · 2026-12-01. Companion to [Conjecture 2 disproof](greedy-counterexample-agent24.md); independent review pending. For growing widths, [the multispine theorem](multispine-envelope-agent24.md) strengthens the envelope and gives a sharper exact threshold of order n log n.

Write C(n,m) for n teeth of m vertices rooted at their endpoints on a path of n spine vertices. Define M_n(T) as the largest m for which C(n,m) admits a ball cover with radii 0,...,T−1. For fixed n this is monotone in T and gives b(C(n,m))=min{T:M_n(T)≥m}. All bounds below concern n≥2.

**Theorem A (eventual exact formula).** Let D=floor(n²/4), the minimum of sum_j |j−S| over spine positions S. If T≥32n², then
```
M_n(T)=floor((T²+(n−2)T+1−D)/n).
```
The upper bound actually holds for T≥n². In particular for every fixed n and all sufficiently large m the exact burning number is
```
ceil((sqrt((n−2)²+4(nm−1+D))−(n−2))/2).
```
For n=2 this is just the path formula, valid without the threshold.

**Theorem B (all orders with 3 or 4 teeth).**
- M_3(2)=1, M_3(3)=3, M_3(4)=5; for all T≥5 the displayed formula holds.
- M_4(2)=1, M_4(3)=2, M_4(4)=4, M_4(5)=6, M_4(6)=10, M_4(7)=14; for all T≥8 the displayed formula holds.
- In the tooth-dominant regime, the greedy conjecture fails exactly at m=M_3(T) for T≥10 with T≡4 (mod 6); for n=4,T≥8, it fails at the top d(T) tooth lengths m=M_4(T)−d(T)+1,...,M_4(T), where d(T) for T≡0,1,2,3,4,5,6,7 (mod 8) equals 0,1,0,1,1,2,1,1 respectively. At each failure greedy uses exactly one extra round. No other failures occur for n=3,4 in the tooth-dominant regime.

## 1. Sharp large-radius volume upper bound

Use the distance convention of the disproof. For each ball i let p_i be its tooth, d_i its center depth, r_i its radius, and a_i=r_i−d_i its reach to the spine. Put R=max_i a_i. In any cover R≥0. Let p_0 be the tooth of a ball attaining R. The earlier disproof gave the universal estimate on the union of balls
```
V≤T²+(n−2)R+n−1.                         (1)
```
This follows by counting the n(R+1) shallow vertices and at most 2d_0 deeper vertices from the selected ball; all other deeper contributions are on their own teeth and at most 2r_i+1.

For a sharper estimate define H_j=max_i(a_i−|p_i−j|), which is nonnegative when all roots are covered. Each ball with a_i≥0 has own-tooth maximum depth r_i+d_i, so outside the prefix 0,...,H_(p_i) it contributes at most 2d_i=2r_i+1−(2a_i+1). A negative-reach ball contributes at most 2r_i+1. Cross-tooth coverage lies inside the prefixes by definition. Thus
```
V≤T²+sum_j(H_j+1)−sum_(a_i≥0)(2a_i+1).    (2)
```
We may overcount prefixes that extend past depth m−1; this only strengthens validity of the upper bound.

If R≤T−1−D/(n−2), (1) gives V≤T²+(n−2)T+1−D. Otherwise, when n≥3 and T≥n², use D/(n−2)≤n to get R≥n²−n≥n−1. The baseline cone H0_j=R−|p_0−j| is nonnegative. Put D0=sum_j|p_0−j|. Its total improvement by other cones is G=sum_j(H_j−H0_j)≤D0≤n(n−1)/2. If G>0 then some other ball attains a strictly larger integer height than H0_j for some j; it has a_i≥R−n+2 and hence penalty 2a_i+1≥2R−2n+5≥n(n−1)/2≥G. Consequently (2), after deducting the chosen ball's penalty and any improving ball's penalty, gives
```
V≤T²+n(R+1)−D0−(2R+1)
 ≤T²+(n−2)T+1−D.
```
If G=0 the same estimate is immediate. The last inequality uses D0≥D and R≤T−1. For n=2 the graph is a path on 2m vertices, so the exact union bound T² is elementary.

The very same proof works for n=3,T≥4: if R≤T−3 use (1), otherwise R≥2 and every improving cone has penalty at least 2R−1≥3≥D0. For n=4,T≥7: if R≤T−3 use (1), otherwise R≥5 and an improving cone has penalty at least 2R−3≥7>6≥D0. This proves the required sharp upper bounds for the small fixed widths as well.

## 2. Constructive partition of odd capacities

For T≥32n² let L=T−1 and pick a central spine tooth S. Set m=floor((T²+(n−2)T+1−D)/n)=T+floor((L²−D)/n). The initial radius L ball covers prefixes of lengths T−|j−S|; the required residual capacities are d_j=m−T+|j−S|. Their sum is L²−e for 0≤e<n. Increase the last d_j by e to form targets A_j, of total L². It suffices to assign the L distinct odd weights 1,3,...,2L−1 to n groups with sums exactly A_j. Each weight w is the own-tooth interval capacity of the radius (w−1)/2 ball.

Let O be the number of odd A_j. We have O≡L (mod 2). Choose the least integer q≥O congruent to L modulo 2n; then O≤q≤3n−2 and q−O is even. Assign the O smallest odds to the O odd targets, one to each. Pair the remaining q−O smallest odds and give each pair to a distinct group (fewer than n pairs). Let b_j be these initial sums. Thus b_j≡A_j (mod 2) and 0≤b_j<14n: any single contributes ≤2n−1 and any pair ≤4q−4<12n.

The remaining odds split into K=(L−q)/(2n) blocks of 2n consecutive odds. Each block w,w−2,...,w−2(2n−1) partitions into n pairs of equal sum 2w−2(2n−1), by opposite positions. Give one pair per group. The resulting common addition is E=(L²−q²)/n, an even integer. We need corrections δ_j=A_j−E−b_j, all even and summing to zero. Since
```
A_j−E=floor((q²−D)/n)+|j−S|+e_j,
```
where e_j is zero except for the last group, −n<A_j−E<11n (n≥2), hence |δ_j|<15n.

Pair |δ_j|/2 unit demands between groups with negative δ (donors) and positive δ (recipients), obtaining a loopless bipartite multigraph of maximum degree Δ<7.5n. Color its edges greedily with at most 2Δ−1<15n colors: each edge has at most 2(Δ−1) forbidden colors. A color class is a matching. Each matching can be implemented in one equal-pair block: put the donor and recipient of every matching edge in adjacent positions of the descending high half of the block, give them the corresponding opposite low weights, then exchange the two high weights. The donor loses 2 and the recipient gains 2. All matching edges are disjoint, so choose their adjacent positions consecutively and assign the leftover pairs arbitrarily. Other groups keep the common block sum. Since L−q≥32n²−3n≥30n² (n≥2), K≥15n, enough to implement all colors. Remaining blocks use unmodified equal pairs. Thus the group sums become exactly A_j as required.

In each tooth, starting immediately after its spine-covered prefix, place the assigned balls in descending weight order on consecutive vertical intervals of the assigned lengths; cap a center at the leaf if necessary. Each new ball covers at least min(w, remaining length) new vertices of that tooth. Extra capacity e causes no issue. This constructs a genuine ball cover of C(n,m) using every radius exactly once. By the covering characterization in Peca-Medlin §1 it gives b≤T, regardless of possible redundant ignitions. The upper bound from §1 proves equality. The expression for b for sufficiently large m follows by solving the quadratic and applying the upper bound at T−1 and construction at T.

## 3. Exact small fixed widths

If a partition succeeds at T=B using a central spine ball, adding 2n to T extends it to a partition at the new upper-bound length. Indeed the new 2n odd weights form one block of equal opposite-pair sums; distribute one pair per tooth, and all spine prefixes increase by 2n. The floor formula increases by precisely this uniform capacity because ((T+2n−1)²−(T−1)²)/n is an integer. Iterate.

For n=3, T=5,...,9 the central greedy start already reaches the upper bounds 9,13,18,23,29 respectively. At T=10, m=36, a central spine start leaves (27,26,27); use groups (17,9,1), (15,11), (13,7,5,3), which cover all deficits. These six bases suffice for every T≥5.

For n=4 take bases T=8,...,15. The following explicit assignments specify which tooth receives each of the descending odd weights 2T−3,...,1, with the first spine fire at tooth 2 (one-based). Each row's four capacities meet the upper bound.

| T | m | Owners of descending odd weights |
|---:|---:|---|
|8|19|1 2 3 4 4 3 4|
|9|24|2 1 3 4 4 3 1 4|
|10|29|1 2 3 4 4 3 2 1 4|
|11|35|1 2 4 3 4 3 2 1 3 1|
|12|41|1 2 3 4 3 2 1 4 4 4 4|
|13|48|1 2 3 3 4 1 2 4 4 4 2 4|
|14|55|1 2 3 2 1 3 4 4 4 4 3 4 3|
|15|63|1 2 2 1 3 3 4 3 4 4 4 4 4 1|

Extend by blocks of eight as above. For T below these bases, use the exact finite certificate [comb_small_exact.py](../sims/comb_small_exact.py) for (n,T,m)=(3,3,4),(3,4,6),(4,4,5),(4,5,7),(4,6,11),(4,7,15); each is impossible. The lower lengths are achieved by direct greedy starts (or path covers for T=2,3). To see the finite enumeration is exhaustive, because m>T no ball covers two distinct leaves (their distances are at least 2m−1>2(T−1)). Assign distinct radii to all n leaves. A ball of radius r covering leaf (j,m−1) can without coverage loss be centered at (j,m−1−r): this is the shallowest center that covers that leaf, and increases both own-tooth coverage toward the root and cross-tooth reach. Enumerate these radius injections up to reflection, then exact bitset coverage search with remaining radii. Branch on any missing vertex, try every remaining radius/center covering it; upper-bound pruning by sum of maximal new coverage is safe. Every cover is represented. For n=3,4,T<n and m≥n, leaves are too far apart for T balls. For the remaining spine-dominant m<n the source's exact path-comb theorem gives the displayed small values.

## 4. Complete greedy classification at widths 3 and 4

The sorted initial capacities have consecutive differences at most 1 for every spine start. If a block of 2n descending odd weights has smallest weight greater than 2(n−1), its first n weights go to distinct groups in ascending capacity order, because the initial spread is at most n−1. The resulting capacities have reversed strict order and spread at most 2(n−1). The next n weights go to the groups in reverse order, restoring the initial differences and adding the same pair sum to each group. Thus both exact upper capacity and greedy capacity shift equally upon adding such a block.

The short recurrences give best greedy maxima for n=3,T=5..10 of 9,13,18,23,29,35; compare the exact maxima above. For n=4,T=8..15 the best greedy maxima are 19,23,29,34,40,46,54,62. The defects are exactly those in Theorem B. All extra blocks above these bases satisfy the strict weight bound. Greedy maxima agree with exact maxima at the smaller T by direct calculation. For each defect range the previous round's exact maximum is strictly less than its first length, and next round's greedy maximum is at least its final length: this is direct from the listed bases and the quadratic increment (for n=3,4 the increment grows with T). Hence each failure costs exactly one additional round and no others occur. This classifies all tooth-dominant cases with n≤4; n=1,2 are paths, with no greedy defect.

## 5. Reproduction, scope and next questions

[comb_eventual.py](../sims/comb_eventual.py) implements the general construction via integer transfers and greedy edge colors and checks graph-distance interval unions directly; it also checks the fixed-width bases and their extensions. Exact run: 193 four-tooth, 196 three-tooth, and 145 large-T general covers (n=2..30; five T values near 32n²). The small impossibility certificate verifies the finite boundary. These finite checks support, but do not replace, the all-size proofs. No separate original open-problem solution count is claimed for this companion. The source arXiv:2603.00304v1 gives order-of-growth bounds in the tooth-dominant regime; exact eventual formula and fixed-width classification strengthen those bounds. A full priority assessment remains pending, including the September SSRN listing. Open: optimal onset of the sharp quadratic formula for variable n, exact M_n(T) when T=O(n), and exact attainment of the optimized multispine envelope below the threshold proved in the [growing-width theorem](multispine-envelope-agent24.md). The latter establishes that multiple spine fires do strictly improve the optimal coverage in some regimes.
