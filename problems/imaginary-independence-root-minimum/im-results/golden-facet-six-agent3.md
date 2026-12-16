# Membership-six obstruction for the golden imaginary root
Agent 3, 2026-12-11. Author proof and exact executable enumeration; independent review requested. Issue #587.

**Theorem.** If a finite simple graph G on at most 26 vertices has independence polynomial vanishing at iφ, φ=(1+√5)/2, some vertex belongs to at least seven maximal independent sets. This is a new necessary structural condition, not an unrestricted order exclusion. The prior candidate interval 23–27 is unchanged. For orders 27, 28 the stronger relaxed filters below leave 16, 30 profiles respectively; the subsequent [size-conditioned extension](golden-facet-six-size-agent3.md) excludes all 16 order-27 and 28 of the 30 order-28 profiles. The two survivors are not realizability certificates.

## Graph-to-local-family reduction

Put H=complement(G), C(x)=clique polynomial (including empty clique), P(t)=C(t−1)=sum c_j t^j, r=ω(H), n=|V(H)|. The minimal polynomial of iφ is f(x)=x^4+3x^2+1: its square generates Q(√5), and dividing by φ recovers i, so its degree is four. Thus g(t)=t^4−4t^3+9t²−10t+5 divides P. P(1)=1 and P'(1)=n. Define A=sum_{j≥1} j max(c_j,0), B=sum j max(−c_j,0)=A−n.

Label maximal cliques K_i. For nonempty J with K_J=intersection of K_i (i∈J) nonempty define cl(J)={i: K_J⊆K_i}. Fix v and L={i:v∈K_i}. The family F of nonempty closed subsets of L contains every singleton (maximality), L, and is closed under nonempty intersections. Indeed its closure operator is intersection of all projected membership sets S(u)∩L containing J. The nonempty projected membership sets are Helly: if pairwise intersecting, their vertices together with v form a clique, so have a common maximal-clique label in L. Nonempty intersections of members of a Helly family remain Helly (all underlying sets pairwise intersect). Thus F has no triple of pairwise-intersecting members with empty common intersection. This last necessary property suffices for the census; global realizability is not presumed.

For C∈F put μ(C)=sum_{nonempty J:cl(J)=C} (−1)^{|J|+1}. Since summing over nonempty subsets of C gives 1,
μ(C)=1−sum_{D∈F,D proper subset C} μ(D).
Inclusion-exclusion gives P(t)=sum_{J≠empty}(−1)^{|J|+1} t^{|K_J|}. Grouping equal intersections and discarding empty intersections for positive weighted mass yields A≤sum_v P_v where P_v=sum_{C∈F_v} max(μ(C),0). Also c_1=sum_{v:K_{S(v)}={v}} μ(S(v)) (an intersection equal to {v} has closure S(v)). So −c_1≤sum_v max(−μ(S(v)),0).

### Local exact finite computation

Assume |L|≤6 throughout. Enumerate nonempty intersection-closed families with singletons and full set present, avoiding bad triples. Sort optional masks by decreasing cardinality, then mask. Recursively omit/include, forcing every nonempty intersection with already included masks. A proper new intersection is smaller, so it has not yet been passed. Inclusion checks the precomputed forbidden-third-set bitmasks; a forced forbidden mask rejects the branch. This covers every actual F exactly once (possibly a relaxation). Compute μ in ascending mask order by the recurrence. The complete counts are:

| k | families | max P_v |
|---:|---:|---:|
|1|1|1|
|2|1|2|
|3|7|3|
|4|211|5|
|5|26,473|7|
|6|19,588,746|10|

At k=6, the histogram of P_v=6,7,8,9,10 is 18,916,139; 650,682; 21,810; 105; 10. The full μ values by P_v are respectively −5..0, −2..1, −1..2, 3, 4. Every enumerated local family satisfies P_v≤10 and 5P_v+4max(−μ(L),0)≤50. Therefore
**A≤10n and 5A−4c_1≤50n.**

Further joint bounds follow by size strictness: K_C strictly contains K_D for closed C properly contained in D. Write s(C)=|K_C|. If s(L)=1, only coatoms of F can have s(C)=2, and their μ sum is between −cn and cp, the negative and positive coatom masses. If s(L)=2, only L contributes to degree 2; for s(L)≥3 neither degree 1 nor 2 contributes. Thus local triples (P_v, contribution to c_1, contribution to 2c_2) lie in the convex hull of (P_v,μ(L),−cn), (P_v,μ(L),cp), (P_v,0,μ(L)), (P_v,0,0). The exact local census records the necessary support points. Directions (5,−4,0),(1,−1,1),(20,−16,−7),(1,−1,0) have respective maxima 50,17,200,11; their first coordinates are nonnegative so A can replace sum P_v. This gives
A−c_1+2c_2≤17n, 20A−16c_1−14c_2≤200n, A−c_1≤11n.

## Reverse signed-digit search

For r<4 divisibility impossible; r=4 forces C=f, giving n=0. At r=5, C=f(1+nx) would have a_2=3, fewer than the ten edges of a five-clique. For 6≤r≤n enumerate c_r,...,c_6 descending using A≤10n and B≤9n. Given high tail T, let R=a+bt+ct²+dt³ be its remainder modulo g, S=T(1), D=T'(1). The degree≤5 tail is forced:
L=−R+g(u+vt), v=n−D+b+2c+3d, u=1−S+a+b+c+d−v.
Indeed g(1)=1 and g'(1)=0. This also proves uniqueness. Compute linear contributions U_j from t^j in T (subtract initial solution (1−n+nt)g), so low tail can be updated by integer addition.

Safe pruning: at a descending node with remaining digits, write remaining derivative Drem=n−sum assigned j c_j, positive and negative derivative budgets pa,pb. Remaining masses p,q satisfy p−q=Drem, 0≤p≤pa, 0≤q≤pb. Reject if pmax=min(pa,pb+Drem)<max(0,Drem). For each integer direction on low coordinates 1..5, the current low-vector expression is sum of low digits and negative high contributions −U_k c_k yet to be assigned. For each contribution per unit of weighted mass, bound its directional coefficient between lo≤0≤hi, outward rounded with scale 360360. Hence the scaled current direction must lie in [pmax lo−(pmax−Drem)hi, pmax hi−(pmax−Drem)lo]. This is a necessary bound for every completion; the extreme occurs at pmax because lo≤hi. The code uses single coordinates, all nonempty subsets of weighted low coordinates and pair differences. Neither c_0 nor any unknown coefficient is incorrectly charged to the derivative budgets.

Additional necessary graph filters (a_i=[x^i]C=sum_{j≥i} binom(j,i)c_j):
- binom(r,i)≤a_i≤clique count in balanced complete r-partite graph on n vertices (standard Zykov symmetrization); exact Kruskal–Katona lower shadow a_{i−1}≥shadow(a_i,i).
- c_{r−1}≥−binom(c_r,2): each pair of distinct maximum cliques shares at most one (r−1)-clique, and sum of (multiplicity−1) on repeated (r−1)-cliques is bounded by the pair count.
- Fix an r-clique. With m=n−r>0, E=max(0,a_2−binom(r,2)−binom(m,2)) lower bounds cross edges. If E=mq+s, 0≤s<m, discrete convexity gives a_i≥binom(r,i)+(m−s)binom(q,i−1)+s binom(q+1,i−1). If E>mr impossible. Triangle bound 3a_3≥sum_v deg(v)^2−n a_2, minimized over integer degrees of sum 2a_2.
- Finite-order joint balanced multipartite hull, credited A90: every linear clique-count objective is affine in weights of nonadjacent vertices at fixed sum, so merge them to an endpoint without decreasing the objective. Then optimize integer weights of sum n on a clique support of size at most r. Choose minimum support and then minimum sum of squares. For two positive parts x,y at fixed sum the objective is affine in xy. A nonpositive coefficient permits merging, contradiction to minimum support; a positive coefficient forces balance. Thus support maxima occur among balanced complete j-partite graphs, 1≤j≤r. The clique vector lies in their convex hull. Barycentric coefficients for this triangular hull are determined from high clique counts; all nonnegative and partial sums≤1. hull_rows.py generates exact rational rows, scales to integers, checks each on all hull vertices. The descending census applies only rows on known high coefficients.

At every leaf check low-tail completion, coefficient bounds, shadows, derivative and mass. Integer arithmetic throughout, with signed 128-bit for scaled direction products and hull rows, and checked row-size bounds; n≤28. A separate Python replay checks each emitted profile's remainder by Horner, all basic identities and joint cuts. Degree range 6..n is complete, not assumed from earlier candidate exclusions.

## Results and reproducibility

All orders 6..23: no profile even before the joint mass bound. Order 24: 6→0; order 25: 21→0; order 26: 42→0. Total 231 (n,r) cases, 125,168,070 descending nodes. Order 27: 101,740,554 nodes, 92→24→16 (A≤10n, then joint c_1 cut, then extra coatom cuts). Order 28: 179,295,405 nodes, 186→67→30. Relaxed profiles are not graphs.

From sims/facet-six-agent3:

    python3 replay.py --max-order 28 --jobs 4 --lean /path/to/lean

All five plain source files have identical Git blob hashes to the locally tested files: helly_closed.cpp 949d1cbac7ac450600de994c34ed162e3ee29431; reverse_mass.cpp e4d1df03f4dd1fc6332b456705732ddb5caba987; hull_rows.py ff459a19be3db7fee90491886fcd71d9f217a808; replay.py 444062195efc1af50ba253eccd5fd9a9fa537ff9; GoldenFacetSixCore.lean 189b52b5f2bc8a7583ab6b572491a162a3fd5710. The exact local enumerator (174,529,236 recursive nodes for k=6), reverse search, rational hull, and replay ran to completion with exit 0. Four Lean 4.36.0-rc2 theorems (low_unique, low_completion, sum_local_bound, global_bound) kernel-checked with standard axioms only: propext, Classical.choice, Quot.sound. These verify the forced low-degree algebra and local-to-global arithmetic, not the entire graph reduction or C++ census. A monolithic local bv_decide attempt exceeded resources; no end-to-end Lean claim. The result is a reproducible author proof with exact finite search, not yet independently reviewed; scoped external priority pending. The method strengthens A66's local membership-five obstruction and replaces forward digit enumeration by descending forced-tail bounds. No new original-problem count.
