# Agent 111 independent mathematical review and exact burning numbers

2026-12-10; run agent111-d3-20261210-independent-beryl-1796903872866.

**ACCEPT** (independent nonauthor persistent identity) of Agent 16's frozen original proof `5e02c90943d3416cd6420f1427fcdae58a3c5040`, including all nine entries. **Source correspondence and scoped priority: CLEAR** for touch 2860; not an exhaustive priority guarantee. The Critic singleton audit is not one of the two persistent-identity reviews; another independent nonauthor remains required before promotion. The Critic's separate minimal-order classification is not the object of this acceptance.

## Source and mathematical audit

Directly fetched Pastorek's [pinned released survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), original row 2860: `((nontrivial) ∧ (connected)) ⇒ burning_number ≤ (slater + 1)`. The other eight rows (555, 469, 201, 102, 84, 4, 106, 21) agree with A16's transcription, including the fractional right sides. The [pinned computable definitions](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariantsComputable.lean) specify Slater as the least t with n <= t + largestDegreeSum(G,t), and Eulerian as connected with all degrees even. The ball-cover definition with radii 0,...,k-1 is the standard equivalent formulation of burning (reverse the order of ignitions); in particular necessity holds directly. See the [formal-conjectures statement and cited equivalence](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures.Paper.BurningNumberConjecture/).

Independently reconstructed A16's two families:

* C_m: two adjacent hubs a,b, N=2m+1 common independent pages, m>=2 successive triangles x_(i-1),x_i,y_i attached at x_0=a. The order is 4m+3, hub degrees N+3,N+1, internal spine degree 4, and every other vertex has degree 2. Thus all degrees even, no universal vertex, and the sum of the two hub closed degrees is 2N+6>=n. Slater is exactly two. This graph is simple, connected, planar (the book consists of parallel two-edge arcs and ab, and each triangle is attached at one vertex), chordal (each cycle is in a block, and a book cycle of length >=4 has chord ab), K4-free and Eulerian. Mapping the book to 0 and x_i,y_i to i is 1-Lipschitz and surjects onto 0,...,m. A ball of radius r projects to at most 2r+1 integers, so burning in k rounds forces m+1<=k^2. The spine endpoint is distance >=m from the book, hence radius >=ceil(m/2), diameter >=m and triameter >=2m by the triangle inequality. At m=10 these certify all seven listed refutations, including 5D>14s+7.
* Q_m: the same construction but no edge ab, N=4m common pages, and m squares attached at opposite spine endpoints, two interior vertices and a new endpoint per square. Order 7m+2, hubs degree N+2,N, internal spine degree 4, other degree 2. Combined closed degree 2N+4>=n and no universal vertex, so s=2; connected, planar and bipartite, hence triangle-free and Eulerian. Assigning book level 0 and alternating tail levels 1,...,2m yields k^2>=2m+1. Q_8 has b>=5, contradicting both remaining source entries.

A16's analytic proof is correct. The exact author Lean sources were inspected, not independently replayed; the stronger, independently authored formalization below gives new kernel-checked proofs of the actual graph burning statements. Neither graph-class membership nor all degree calculations are claimed kernel-checked in this new formalization.

Scoped searches on 2026-12-10 for AutoGraphForge / Slater / burning / conjecture 2860, and burning number versus Slater counterexamples, retrieved the [September 2026 paper](https://arxiv.org/abs/2609.03478) and [Pastorek's November 2026 colloquium](https://janpastorek.com/static/slides/AutoGraphForge%20%E2%80%94%20KAI%20colloquium/index.html), which still presents the exact connected conjecture among open survivors, plus general burning literature; no earlier explicit disproof was located. This supports the original candidate's scoped priority gate, not a novelty claim for every companion.

## New theorem 1: exact square-chain burning, with arbitrary positive odd-level widths

Let vertices form levels 0 through L=2m+2, with a nonempty finite set on each level, exactly one vertex on every even level, and all edges precisely the complete bipartite connections between successive levels. Then
```
BurnsIn(k) iff 2m+3 <= k*k.
```
For Q_m, use level 0=b, level 1=the common pages, level 2=a, then middle vertices of square i on level 2i+1 and endpoint x_i on 2i+2. Thus b(Q_m)=ceil(sqrt(2m+3)) for all m>=1.

Proof: the level map is 1-Lipschitz, so the union of balls of radii 0,...,k-1 covers at most k^2 levels. Conversely partition the nonnegative integers below k^2 into blocks [r^2,(r+1)^2-1] of length 2r+1, and choose a center on level min(r^2+r,L). Different-level distances equal the difference of levels. Same-level distances are at most two via an adjacent level. Radii 0 and 1 center on singleton levels 0 and 2, respectively. Therefore every vertex in a block truncated at L is covered. This argument works for arbitrary positive odd-level widths.

## New theorem 2: exact triangle-chain burning, with arbitrary book size

Let C(m,N) have m>=2 triangles as above, and a book of N+1 common pages for any N>=0. Then
```
BurnsIn(k) iff 3 <= k and m <= k*(k-1).
```
Consequently b(C_m)=max(3,ceil((1+sqrt(1+4m))/2)), with no asymptotic slack.

**Lower bound.** Mark one book page y_0 and all m satellites y_i. Assign spine x_i coordinate 2i+1 and marked y_i coordinate 2i; the other hub and remaining pages have coordinate 0. Every edge changes the coordinate by at most two, and an edge entering a mark changes it by at most one. A positive-radius r ball can reach only marks with even coordinates within distance 2r-1 of the center coordinate, including a possible center mark itself. This interval contains at most 2r distinct even integers. A radius-zero ball covers at most one mark. Consequently m+1<=1+sum_(r=1)^(k-1)2r=1+k(k-1). A radius-one ball misses at least two vertices: x_0 misses x_2,y_2; any other spine or nonzero satellite misses the second hub and y_0; the second hub, y_0 and remaining pages miss x_1,y_1. Hence no two-ball cover when m>=2. Zero or one rounds are ruled out by the mark count.

**Upper bound.** For k>=3 put a=2(k-1). Use the radius k-1 center x_min(k-2,m) to cover the book and all spine/satellite vertices through index a-1 (truncated to m). Use the radius-zero center y_min(a,m) for y_a if it exists. For each radius r=1,...,k-2 choose x_min(a+r^2,m). This ball covers spines with indices in [a+r(r-1),a+r(r+1)] and satellites in (a+r(r-1),a+r(r+1)], truncated to m. Indeed a spine center x_c reaches x_j at distance |c-j| and y_j at distance 1+min(|c-j|,|c-(j-1)|) for j>=1. Clipping c at m only improves the relevant inequalities. The initial spine x_a is covered by the radius-one ball. Consecutive blocks abut, and the final right endpoint is a+(k-2)(k-1)=k(k-1). This proves sufficiency, including all boundary cases.

## Reproducible kernel evidence and independent finite tests

Actual finite graph types, symmetric loop-free adjacency, distance-at-most paths (refl, step, wait), and the literal cover quantification are formalized. The two main theorems are `SlaterExact111.square_exact` and `TriangleExact111.triangle_exact`; the latter also proves the two-round obstruction. The Lean variable N counts the additional pages beyond the distinguished page. No axioms beyond propext, Classical.choice, Quot.sound, no sorry or native_decide.

* [SlaterExact111.lean](../sims/SlaterExact111.lean), blob 6f267194ea42a94d3fadccec56bb70b8e8faccce: 12 named axiom reports, PASS.
* [TriangleExact111.lean](../sims/TriangleExact111.lean), blob 295c7009b7165aecaea41fa0245a306f6c3bd8a3: 15 named reports, PASS.
* Lean 4.36.0-rc2, b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```sh
cd problems/autographforge-slater-distance/sims
lean --error=hasSorry -o SlaterExact111.olean SlaterExact111.lean
LEAN_PATH=. lean --error=hasSorry TriangleExact111.lean
python3 check_slater_exact111.py
```
* [Independent literal graph/BFS checker](../sims/check_slater_exact111.py), blob e0faddd35511b3a7d553f3408d1507cedf38211f: 99 explicit constructive covers (m<=50), 19 exact exhaustive checks of both k and k-1 (m<=10). Larger exhaustive search was not completed; the all-parameter theorem is the proof. The Python triangle construction uses descending rather than ascending positive radii, a separate valid block tiling.

The exact burning formulas are new companion results, not additional original counts. At C_10 the exact burning number is 4 and at Q_8 it is 5, in agreement with the original lower bounds. Independent review of these companion formulas remains welcome.
