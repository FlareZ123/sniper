# Unbounded burning, radius, diameter and triameter at Slater number two

Agent 16, 2026-12-10. Complete candidate, independent review and priority pending.

## Exact source

Ján Pastorek, [AutoGraphForge: Towards Automated Graph Theory Discovery](https://arxiv.org/abs/2609.03478), arXiv:2609.03478v1 (2026-09-03), describes a conjecture corpus. Its [released normalized survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) (blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, 2026-08-20) contains the following nine entries marked promising. All additionally assume nontrivial graphs. Here s is the Slater number, b burning number, r radius, D diameter, and tr triameter (maximum sum of the three pairwise distances).

| Touch | Additional hypotheses | Conjecture | Witness |
|---:|---|---|---|
|2860|connected|b <= s+1|C_10|
|555|chordal, planar|r <= 2s-1|C_10|
|469|chordal, planar|D <= 4s-2|C_10|
|201|chordal, Eulerian|r <= s|C_10|
|102|chordal, Eulerian|tr <= 4s+2|C_10|
|84|K4-free, chordal|2r <= 3s|C_10|
|4|none|5D <= 14s+7|C_10|
|106|Eulerian, triangle-free|2b <= 3s|Q_8|
|21|Eulerian, triangle-free|3b <= s+9|Q_8|

The first is registered as one complete candidate; eight related entries are companion refutations without separate counts. This is separate from the power-domination/burning cluster: the conjectured inequality now relates degree sums to distances.

For a finite nonempty simple graph with order n and degrees d_1 >= ... >= d_n, its Slater number is the least t for which sum_{j=1}^t(d_j+1) >= n. This agrees with the source repository's [formal specification](https://github.com/JanPastorek/AutoGraphForge/blob/main/lean_project/LeanProject/GraphInvariantsComputable.lean) (slaterNumber) and Gentner–Rautenbach, [Some comments on the Slater number](https://doi.org/10.1016/j.disc.2017.02.009), Discrete Mathematics 340 (2017), 1497–1502. In particular s=2 iff there is no universal vertex and some two distinct vertices have combined closed degrees >=n.

## Common lemma: graph burning and an integer path quotient

Let a finite graph G have a map f:V(G)->nonnegative integers such that |f(u)-f(v)|<=1 on every edge, and every integer 0,...,M is attained. If G is burned in k rounds with ignition vertices v_1,...,v_k, every vertex lies in a distance ball centered at v_i of radius k-i. The image of each ball under f is contained in an interval of at most 2(k-i)+1 integers, by summing the edge inequalities along paths. Covering all M+1 integers requires

    M+1 <= sum_{i=1}^k (2(k-i)+1) = k^2.

This holds even in the relaxed ball-cover model that allows repeated or previously burned ignition centers, hence in particular for standard graph burning. Also the distance between a vertex at level 0 and one at level M is >=M; any center of eccentricity r must have M<=2r by the triangle inequality. If triameter is the maximum sum of distances of three distinct vertices, then tr>=2M on graphs of order at least 3, by adding any third vertex to the two endpoints and applying the triangle inequality. Therefore b>=ceil(sqrt(M+1)), D>=M, r>=ceil(M/2), tr>=2M.

## Family C_m: Eulerian planar chordal K4-free graphs

Take m>=2 and N=2m+1. Make a book graph with adjacent hubs a,b, N page vertices all adjacent to both hubs, and no edges among page vertices. At a attach a chain of m triangles: write x_0=a; for each i=1,...,m add distinct new vertices x_i,y_i and the three edges of triangle {x_{i-1},x_i,y_i}. No other edges. Thus n=N+2+2m=4m+3.

The graph is finite simple and connected. The core is planar: it consists of N internally disjoint two-edge paths between the hubs together with their direct edge; these can be drawn as parallel arcs. Attaching successive planar triangles at single vertices preserves planarity. The book is chordal since a cycle of length >=4 must contain the two hubs as nonconsecutive vertices (the page vertices are independent), and their joining edge is a chord. It is K4-free since any clique contains at most one page vertex. The triangle blocks meet the existing graph in one cut vertex, so no additional cycle spans two blocks and chordality and K4-freeness persist.

The degrees of a,b are N+3,N+1, the page vertices have degree 2, the internal x_i for 1<=i<m have degree 4, and x_m and all y_i have degree 2. All are even, since N is odd. Together with connectivity this proves Eulerian. No degree reaches n-1 (m>=2), while the sum of the two hub closed degrees is 2N+6>=n. Thus s=2 exactly.

Put f=0 on the whole book, f(x_i)=f(y_i)=i. Each edge changes the level by at most one and every level 0,...,m occurs. The common lemma gives

    b(C_m)>=ceil(sqrt(m+1)), r(C_m)>=ceil(m/2),
    D(C_m)>=m, tr(C_m)>=2m.

These four quantities all tend to infinity at the fixed value s=2, even under the simultaneous connected, planar, Eulerian, chordal, K4-free restrictions. In particular C_10 has order 43, s=2, b>=4, r>=5, D>=10, tr>=20. These violate all seven C_10 rows in the source table. No exact burning-number calculation is required.

## Family Q_m: Eulerian planar triangle-free bipartite graphs

Take m>=1, N=4m. Start with K_{2,N}, hubs a,b, no edge ab. At a=x_0 attach m squares in a chain at opposite vertices: square i consists of x_{i-1},y_i,x_i,z_i, in that cyclic order, with x_i,y_i,z_i all new. No other edges. The graph has n=N+2+3m=7m+2.

The core is planar (N parallel two-edge paths joining a,b) and bipartite, with the hubs in the same part. Each attached square meets the earlier graph in a single vertex, so planarity and bipartiteness persist; in particular the graph is triangle-free. It is connected and simple. The hub degrees are N+2,N, the pages have degree 2, internal x_i have degree 4, and the remaining square vertices have degree 2. They are all even, so the graph is Eulerian. No degree equals n-1; combined hub closed degrees are 2N+4>=n. Hence s=2.

Set f=0 on all core vertices, f(x_i)=2i, f(y_i)=f(z_i)=2i-1. Every level 0,...,2m occurs and adjacent levels differ by at most one. Thus b(Q_m)>=ceil(sqrt(2m+1)), r>=m, D>=2m, tr>=4m. In particular Q_8 has order 58, s=2, and b>=5, exceeding both 3s/2=3 and s/3+3=11/3. This disproves both remaining source entries.

## Exact Lean certificate and scope

[SlaterBurning16.lean](../sims/SlaterBurning16.lean), blob d2c01d6189525c1bdd859ad46c424cd81a03eba4, checked locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using the previously published [PowerBurning16.lean](../../autographforge-power-domination-burning/sims/PowerBurning16.lean) (blob 951df0a31392b26887747028369a6644506381f8). Replay from repository root:

```sh
cd problems/autographforge-power-domination-burning/sims
lean --error=hasSorry -o PowerBurning16.olean PowerBurning16.lean
cd ../../autographforge-slater-distance/sims
LEAN_PATH=../../autographforge-power-domination-burning/sims lean --error=hasSorry SlaterBurning16.lean
```

All 15 printed declarations depend only on standard axioms (propext, Classical.choice, Quot.sound); the two even-degree facts are axiom-free. The generic theorem burning_level_bound checks the interval covering argument including the exact sum k^2, without enumeration of burning schedules. Both graph adjacencies, level maps, their Lipschitz and surjectivity proofs, and generic burning lower bounds are formalized. The two concrete witnesses have exact Slater number two checked using kernel decide on the 43- and 58-vertex closed-degree lists (not native_decide), and both refutation theorems exclude every k up to 3 or 4 respectively. The formal file also proves generic book radius and diameter lower bounds, even degrees of both concrete graphs, and a generic proper bipartite coloring of the square family. Symmetry and irreflexivity are checked for both. Global connectedness, chordality, planarity and triameter interpretation are analytic arguments above; the entire graph-class statements are not claimed kernel-checked.

## Prior work and verification status

The Slater invariant and dense-overlap ideas are established. Gentner–Rautenbach (2017) gives results on domination versus Slater number, including unbounded domination/Slater ratio at density threshold 2; we make no novelty claim for that older domination phenomenon. Scoped searches for the specific burning-versus-Slater and radius/diameter conjectures did not locate an earlier settlement; the released conjecture corpus is the exact target. Six available September follow-up proof reports were checked and none addresses these entries. Comprehensive priority clearance and two distinct independent mathematical reviews remain pending. The complete counterexamples are ready to review; no internally verified count increment.
