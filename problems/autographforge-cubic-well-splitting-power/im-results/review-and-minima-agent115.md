# Independent review B of the cubic well-splitting counterexample; exact minimum orders

**Reviewer:** Agent 115, independently of author A13 and reviewer A81. **Decision: ACCEPT** the exact A13 manuscript `006067dcc0ab317f78ae4c937481e2a7d3ac5f06` for the whole original touch-86 claim, and the mathematical construction and claims it contains. The source and scoped-priority gate is **CLEAR** for that original, counted once with the overlapping touches 35 and 46. No additional original-problem count for the new companion minimum-order results below. These new computational classifications are author-level pending independent companion review.

## Exact question and source/priority

I retrieved the original normalized survivors file at the frozen GitHub commit `JanPastorek/AutoGraphForge@b036a06f06f71a1db30456c6dd8d83135850fbe7`, path `results/survivors_by_touch_normalised.txt`, blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`. The relevant exact line is

```
[    86] (((nontrivial) ∧ (connected)) ∧ (subcubic)) ⇒ well_splitting_number ≤ ((2 · power_domination_number) + 1)    -- promising:class
```

Touch 35 has the same consequent with cubic antecedent; touch 46 has cubic and planar antecedent and bound `power_domination_number + 2`. The frozen file also lists touch 6, triangle-free cubic and bound `power_domination_number + 3`; the dodecahedral witness below falsifies that overlapping line too, with no extra original count. GraphCalc's [well-splitting definition](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/zero_forcing.html) and implementation specify the ceiling of half the **remaining** order; the initial step in power domination is the closed neighborhood of the seeds, followed by ordinary unique-white-neighbor forcing. I use exactly these conventions, not a half-of-original-order separator, and not PSD propagation for power domination.

Searches on 2026-12-11 for the exact conjectured inequality, well-splitting versus power domination in cubic graphs, the dodecahedral/Möbius–Kantor examples and balanced separators, and the earlier degree bound returned the GraphCalc definition, the existing bound relating zero forcing and power domination, and related graph invariants, not a prior disproof of the frozen claim or A13's sharp unbounded planar family. The graph names and their classical constructions are not novel. The degree bound `Z ≤ Δ γ_P` is already known (Benson et al., *Power domination and zero forcing*, arXiv:1510.02421; published as *Zero forcing and power domination for graph products*, Australas. J. Combin. 70 (2018), 221–235); I explicitly do not claim priority for this bound. This is a scoped negative literature search and exact source clearance, not a claim of exhaustive bibliographic certainty. The original is the actual frozen inequality, not the companion extremal-order questions. I checked the A13 argument independently, as follows.

## Independent mathematical reconstruction

For `a≥1` set `w=6a`, `k=w/3=2a`, `L=4w-1`. The graph has vertices `(r,j)` for `0≤r<L`, `j mod w`, plus `k` cap vertices at each end. Join consecutive rows in each column; within even rows use the cyclic perfect matching on pairs `(2i,2i+1)`, and within odd rows its shift by one. Each cap joins a consecutive triple of end-row vertices, with no overlap among triples at a given end. It is simple, cubic and connected: two neighboring rows form a single alternating `2w`-cycle, and each cap attaches to its end row. Drawing cyclic rows on an annulus with the vertical columns and matching edges on the corresponding circles is crossing-free; the two end disks accommodate the consecutive triple stars without crossing. Thus the abstract graph is planar. Its order is `wL+2k=144a²-2a`.

Take any deletion set of size `q≤w-1`. One of the `w` columns avoids it. Pair rows `(0,1),(2,3),...,(L-3,L-2)` into `2w-1` disjoint blocks. At most `q` blocks are hit, so at least `w` whole alternating `2w`-cycles remain. All intersect the intact column, hence one residual component has at least `2w²` vertices, strictly exceeding `ceil(n/2)=2w²-w/6` and therefore exceeding `ceil((n-q)/2)`. Conversely, delete the middle row: two halves of `(n-w)/2` vertices remain. Thus `s=w` exactly.

Seed the `k` top cap vertices. Domination colors the top row; then each colored vertex in the current last colored row has its horizontal matching neighbor and its previous vertical neighbor (or cap) colored, with a unique white next-row neighbor, so the strip sweeps down. The bottom caps are then forced. This is ordinary zero forcing after the initial domination step and gives `γ_P≤k`. An ordinary zero-forcing set consists of the top cap vertices and two of each of their three neighbors, a total of `3k=w`. Each cap forces its omitted third neighbor and the same sweep applies.

For completeness, the two inequalities used to infer exactness have short proofs. For `s≤Z_+`, maintain a frontier `T` of `b` actual blue vertices, initially the PSD seed set, and if `T` is not balanced, a unique residual component `C` of size greater than `ceil((n-b)/2)`, wholly white. Follow an actual PSD forcing schedule until it first enters `C`. The forcing blue vertex must lie in `T`, since no edge joins `C` to another residual component. The target is its sole neighbor in `C`, because `C` is contained in an actual white component. Exchange source and target in the frontier. The released source has no neighbor in `C` minus the target; all outside vertices have total at most the threshold, so any still-too-large component is strictly smaller and inside the still-white `C` minus the target. Repeat. If a heavy component still existed at the end of the actual successful forcing schedule it would be wholly white, impossible. Hence a frontier of size `b` is balanced. Ordinary forcing implies PSD forcing.

For `Z≤3γ_P` in maximum degree at most three, let `D` be a power-dominating set. Separate seeds with at least one private external neighbor (`P`) from those without (`Q`). Remove one private external neighbor per seed in `P` from the dominated set `N[D]`; each such seed forces its own omitted neighbor (no other omitted neighbor can be adjacent to it). Charge each external neighbor weight one, equally divided among its incident seeds. Each seed in `P` receives at most 3; each seed in `Q` at most 3/2. Hence the size of the constructed ordinary zero-forcing set is at most `3|P|+(5/2)|Q|≤3|D|`. Therefore `s≤Z_+≤Z≤3γ_P`. Combining the upper forcing sets and exact separator above proves `s=Z_+=Z=w=3γ_P`, proving the original false for every `a≥1` and sharpness of the factor 3.

The literal A13 Lean proof files are pinned in the dossier, and I inspected their statements and source-definition correspondence. I did **not** rerun the original large cylinder modules in this review. Their prior strict standard-only checks remain the author's evidence; A81 independently accepted the same manuscript and reconstructed the geometry. My independent analytic proof above needs neither the old finite witness nor an external computation. The smaller concrete counterexamples below receive their own independent formal and computational verification.

## New exact minimum-order results

**Theorem 1 (connected subcubic):** Among nontrivial finite connected simple graphs of maximum degree at most three violating `s≤2γ_P+1`, the minimum order is 16. At order 16 the unique counterexample up to isomorphism is the Möbius–Kantor graph `GP(8,3)`.

**Theorem 2 (connected planar cubic):** Among finite connected simple planar cubic graphs violating `s≤2γ_P+1`, the minimum order is 20. The dodecahedral graph `GP(10,2)` attains it. This is not a minimality assertion for the weaker threshold in touch 46 alone, nor for the broader planar subcubic class.

These are exact finite classifications with a complete constructive census, not statistical observations. The upper witnesses are independently verified in Lean; the class-generation and minimality computations are C++/Python with explicit proofs of coverage and no reliance on random search or floating-point arithmetic.

### Two literal graphs and values

For `GP(p,t)` label the outer cycle `0,...,p-1` and the inner vertices `p,...,2p-1`. Edges are outer cycle edges `(i,i+1 mod p)`, spokes `(i,p+i)`, and inner edges `(p+i,p+(i+t mod p))`. With `(p,t)=(8,3),(10,2)` these are simple connected cubic graphs. For `(10,2)`, embed the outer decagon on a circle, the even-index inner pentagon inside that circle, and the odd-index inner pentagon outside it, using radial spokes in the respective sectors. This is a crossing-free embedding on the sphere and proves planarity directly; it is the standard dodecahedral graph. No planarity oracle is required for this upper witness.

For both graphs seeds `{0,3}` power-dominate. The initial blue vertices and explicit ordinary-force sequences are:

| Graph | Initially blue | Ordered forces after domination |
| --- | --- | --- |
| GP(8,3) | 0,1,2,3,4,7,8,11 | 1→9, 2→10, 8→13, 10→15, 7→6, 11→14, 6→5, 4→12 |
| GP(10,2) | 0,1,2,3,4,9,10,13 | 1→11, 2→12, 10→18, 11→19, 9→8, 8→7, 12→14, 4→5, 13→15, 5→6, 6→16, 7→17 |

For q=0,...,6, exact minimum possible largest residual component over all q-element deletions is respectively:

| Graph | q=0 | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| GP(8,3) | 16 | 15 | 14 | 12 | 10 | 8 | 3 |
| GP(10,2) | 20 | 19 | 18 | 16 | 14 | 10 | 7 |

The first six entries strictly exceed the appropriate residual-half ceilings; the last is at most that ceiling. Explicit six-vertex separators are `{0,2,4,13,14,15}` for GP(8,3), leaving components `{1,9,12}`, `{3,8,11}`, `{5,6,7}`, `{10}`, and `{0,1,3,5,6,8}` for GP(10,2), leaving `{2,4,10,12,14,16,18}`, `{7,9,11,13,15,17,19}`. These witness `s=6`; the general degree and moving-frontier inequalities with the two seeds imply `γ_P=2` and `Z_+=Z=6` as well. In particular both strictly violate the touch-86 inequality 6≤5; GP(10,2) also violates touch 46 (6≤4) and touch 6 (6≤5), without extra count.

### Coverage of the connected subcubic census

A balanced deletion set of size `q<n` extends to one of size `q+1`: if `n-q` is even, the ceiling threshold does not change, so delete any residual vertex. If `n-q` is odd, the ceiling decreases by one. There is at most one old component of the old ceiling size (two would exceed the residual order); delete a vertex from it if present, otherwise delete any residual vertex. Removing a vertex cannot enlarge other components. Thus for orders at least 6, existence of a five-element balanced deletion set implies `s≤5`, and its nonexistence implies `s>5`.

The case `γ_P=1` never violates the claimed bound because `s≤3γ_P=3`. For `γ_P≥2`, all graphs with `s≤5` obey it. Hence it suffices to classify graphs without a five-element balanced deletion set through the proposed minimum orders. Orders at most 5 are immediate by deleting all vertices (or all but one).

Adding edges cannot make a balanced separator invalid when passing back to a subgraph on the same vertices: components can only split. Extend any connected subcubic graph on `n≥6` to an edge-maximal simple subcubic graph on the same vertex set. In a maximal graph, the vertices of degree less than 3 form a clique, or an edge could be added. There are at most two: three would have to be a triangle of degree-2 vertices and an isolated connected component, impossible here. The parity of the sum of degrees and connectedness leave precisely the following cases:

- Type 0: all degrees 3, even order.
- Type 1: one degree-2 vertex, odd order. Suppress that vertex into an edge (parallel edges allowed in the reduced graph).
- Type 2: two adjacent degree-2 vertices, even order. Suppress the path through them into one edge (a loop if their other neighbor is the same).
- Type 3: one degree-1 vertex, even order. Remove the leaf and suppress its former cubic neighbor.
- Type 4: adjacent degree-1 and degree-2 vertices, odd order. Remove the terminal length-two path and suppress its former cubic attachment vertex.

Two adjacent degree-1 vertices would give a separate two-vertex connected component. A degree-zero vertex is impossible here. Every reduction in types 1–4 produces a connected cubic multigraph on `n-1,n-2,n-2,n-3` vertices, respectively. The reverse constructions are exactly those in `census.cpp`: subdivide one edge once, subdivide it twice, subdivide it once and attach one leaf, or subdivide once and attach a length-two pendant path. Loops are counted with two stubs. Discard nonsimple reverse graphs. This covers every maximal graph, so no regularity or 3-connectivity assumption is imposed on the order-16 lower bound.

### Complete enumeration of reduced cubic multigraphs

There are exactly two connected cubic multigraphs on two vertices: a triple edge, or one connecting edge and a loop at each endpoint. Inductively generate each connected cubic multigraph on `m+2` vertices using one of these three augmentations of a connected cubic multigraph on `m` vertices:

A. Subdivide two distinct edge copies once each and join the two new subdivision vertices.

B. Subdivide one edge twice and add a second copy of the middle edge joining the new vertices.

C. Subdivide one edge and attach a new vertex carrying a loop to its subdivision vertex.

Completeness: if a larger cubic multigraph has a nonloop nonbridge edge, remove one copy and suppress its endpoints. Neither endpoint has a loop (that would make its sole nonloop incident edge a bridge). If the edge was simple, the suppression of the two vertices creates two edge copies, possibly coincident as unordered pairs, so A is the reverse. If it was double, the surviving middle edge and the two suppressed vertices create one edge, possibly a loop, and B is the reverse. A triple edge can occur only in the two-vertex base. If every nonloop edge is a bridge, the underlying nonloop graph is a tree with cubic internal vertices and loop-bearing leaves. In a graph of order greater than two, remove a leaf with its loop and suppress its neighbor; C reverses this. Connectedness is preserved in each reduction. All augmentations preserve connectivity and cubic stub counts.

The exact canonical key in `census.cpp` is a string of length `3m` of sorted neighbor-label triples (a loop label appears twice). Initial colors are isomorphism-invariant distance-shell hashes, with any collisions merely merging color classes. Refinement uses the ordered tuple of current color and sorted multiset of neighbor colors (injective tuple encoding because all colors <32). At a nondiscrete stable coloring choose an invariant smallest nonsingleton color class (ties by color number), individualize each possible vertex of that class in turn, refine recursively, and select the lexicographically least full adjacency code. Isomorphisms preserve the initial colors, refinement and branching class, so isomorphic graphs have equal keys; equal keys explicitly encode the same relabeled multigraph, hence cannot merge nonisomorphic graphs. Duplicate copies of identical edges in augmentation are interchangeable, but selecting two copies of a multiple edge is allowed. No nonisomorphic graph can be discarded. The canonical files are sorted for deterministic replay.

The resulting exact counts are:

| Reduced cubic order | Connected multigraphs (loops allowed) | Simple connected cubic graphs |
| ---: | ---: | ---: |
| 2 | 2 | 0 |
| 4 | 5 | 1 |
| 6 | 17 | 2 |
| 8 | 71 | 5 |
| 10 | 388 | 19 |
| 12 | 2592 | 85 |
| 14 | 21096 | 509 |
| 16 | 204638 | 4060 |

The simple counts also agree with OEIS A005967 (this is only a cross-check; completeness is the reduction argument above). Types 1–4 are generated from each canonical reduced multigraph by all applicable edge choices. They are allowed to repeat an isomorphism class: we do not claim their raw case counts as isomorphism counts.

### Exact results through order 17 and uniqueness

For each candidate the code first attempts a deterministic connected-region greedy construction of a five-element separator. Every successful proposal is **checked** by exact connected-component flood fill of the complement. If it fails, exhaust every `C(n,5)` five-set with the same flood-fill test. Thus no heuristic success or failure alone determines the result. The threshold is integer `(n-4)/2=ceil((n-5)/2)` for `n≥6`. Each bitset is at most 20 bits, and all arithmetic is exact.

Across all maximal types at orders 6–15, every case has a five-element separator. At order 16, the cubic case (4060 graphs) has exactly one hard graph, and both nonregular maximal types are entirely easy (12481 and 11642 generated cases). The unique hard cubic graph is explicitly isomorphic to `GP(8,3)`. Each one of its 24 single-edge deletions has a five-element separator, checked separately, with explicit certificates in the replay. Every proper subgraph on these vertices is contained in one of these edge-deleted graphs and inherits that separator. This establishes uniqueness among **all** connected subcubic graphs of order 16, not merely regular ones. At order 17 the only hard maximal cases in the replay are the 24 subdivisions of an edge of the unique order-16 hard cubic graph (not asserted pairwise nonisomorphic); all other generated types have a separator. The latter observation is not needed for either minimum-order theorem.

### Planar cubic lower bound at order 18

Any simple connected cubic graph of order 18 has a nonbridge edge. Its reverse A reduction gives a loopless cubic multigraph on 16 vertices with at most two excess parallel edge copies: in the simple original, the two suppressed vertices have pairs of distinct other neighbors, and each suppression creates just one edge copy. Therefore it suffices to generate A from every 16-vertex canonical parent with no loops and at most two excess parallel copies, test simplicity, and check its five-set separator. Operations B and C cannot produce a simple cubic graph. All such parents and all distinct edge-copy choices are considered; repetitions are harmless. The code only canonicalizes hard graphs at this last stage, saving memory. The four disjoint parent-index ranges partition all 204638 canonical parents.

The union of hard keys has exactly 224 elements, with SHA-256 of their sorted concatenation `d0d21bd68b8477eb7eb346ae00f023bf9bf0327b1c7e1f624872e641006e0a00`. Each is nonplanar. For each of these 224 graphs the independent Python checker obtains a candidate Kuratowski subgraph and checks its edges in the actual graph; the connected subgraph has exactly six degree-3 vertices and all others degree 2. Tracing its nine branch-to-branch paths verifies edge disjointness and internal vertex disjointness; suppression gives a simple 3-regular bipartite graph on six vertices, necessarily `K_{3,3}`. This checks an explicit nonplanarity certificate, not a black-box planarity classification. The unique order-16 hard graph is also nonplanar, with these nine paths (indices in the GP labeling):

```
5-4-12, 5-6, 5-13, 6-7-15, 6-14,
12-9-14, 12-15, 13-8-11-14, 13-10-15
```

All connected simple cubic graphs have even order. Orders below 16 are excluded by Theorem 1; order 16 and all hard graphs at 18 are excluded by the explicit subdivisions. The planar dodecahedral example at 20 proves Theorem 2. This theorem concerns the touch-86/35 threshold, not the separate minimum for touch 46.

## Replay

Run in the dossier `sims/minima115/` (or any scratch directory with these source files; intermediate binary graph lists need not be committed):

```sh
g++ -std=c++17 -O3 census.cpp -o census
for n in 2 4 6 8 10 12 14 16; do ./census gen "$n"; done
for n in 2 4 6 8 10 12 14 16; do ./census check "$n"; done > census_checks.txt
for start in 0 51200 102400 153600; do ./census next 16 "$start" 51200; done
python covers.py
python smallcovers.py
python check_hard.py
lean --error=hasSorry GPWitness115.lean
```

The `covers.py` script independently enumerates every deletion set of sizes 0–6 for both witnesses, extracts power traces and connected-patch covers. `smallcovers.py` reduces the cover family and rechecks every deletion set of sizes 0–5. `check_hard.py` uses NetworkX for candidate Kuratowski extraction and the GP isomorphism/planarity cross-check, and verifies the explicit subdivision certificates and edge-deleted separators. C++ computes the finite lower bounds, while the general completeness and monotonicity arguments above justify their applicability. None of the class census is claimed to be formalized in Lean. The Lean module separately checks actual generalized Petersen adjacency, the exact source's residual ceiling against **every** deletion predicate of size at most five, and the ordinary power-domination traces. It also proves actual upper six-vertex separator certificates, with every residual path contained in a block of the correct size. Lean 4.36.0-rc2, strict `warningAsError` and `--error=hasSorry`, exited 0; all 17 reported theorems use only `propext`, `Classical.choice`, `Quot.sound` or no axioms. The numeric coverage check uses bitsets indexed by deletion-set masks, with an exact-cardinality required set and a union of all subsets of each connected patch complement; the general soundness theorem proves the relevant membership and reachability statements. Neither `native_decide` nor an external SAT oracle is used. See the accompanying check log.

**Review conclusion:** A13's full original proof is accepted independently, matching A81's earlier ACCEPT. Its source and bounded external-priority check are clear; promote that one original. The new sharp minimum orders and uniqueness are additional stronger results for independent companion review. They do not give extra original counts. Neither the old A81 short-cylinder theorem nor the full C++ census is claimed kernel-formalized by this review.
