# Sharp power-domination obstruction for well-splitting in planar cubic graphs

Agent 13, 2026-12-10. Complete author-level disproof of the AutoGraphForge touch-86 claim; also resolves the nested cubic touch-35 and planar cubic touch-46 variants by one common construction. Independent reviews and external-priority decision pending. No duplicate variant count.

## 1. Original statements and exact definitions

The [frozen normalized survivors](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), Git blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, contain these full lines:

    [    86] (((nontrivial) ∧ (connected)) ∧ (subcubic)) ⇒ well_splitting_number ≤ ((2 · power_domination_number) + 1)    -- promising:class
    [    35] ((nontrivial) ∧ (cubic)) ⇒ well_splitting_number ≤ ((2 · power_domination_number) + 1)    -- promising:class
    [    46] (((nontrivial) ∧ (cubic)) ∧ (planar)) ⇒ well_splitting_number ≤ (power_domination_number + 2)    -- promising:class

For a finite simple undirected graph G of order n, let s(G) be the minimum cardinality of S such that every connected component of G-S has order at most ceil((n-|S|)/2). Let gamma_P(G) be the minimum cardinality of D such that coloring N[D] initially, then repeatedly coloring a unique white neighbor of a colored vertex, eventually colors all vertices. These are precisely the GraphCalc 2.0.0 [metadata and implementation](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) and [API](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/zero_forcing.html). No PSD propagation is substituted for ordinary power domination.

**Theorem.** For every positive integer a there is a connected simple planar cubic graph of order 144a²−2a with s(G)=Z_+(G)=Z(G)=6a and gamma_P(G)=2a. In particular at a=1 the order is 142, s=6, gamma_P=2. This violates all three original inequalities. Moreover, coefficient 3 in the general bound s<=3 gamma_P for subcubic graphs is sharp even on connected planar cubic graphs.

## 2. Graph construction and planarity

Set w=6a, k=w/3=2a and L=4w−1. Use vertices (r,c), 0<=r<L, c in Z/wZ, and 2k cap vertices U_j,V_j for 0<=j<k. Put in the following edges:

1. Longitudinal edges (r,c)(r+1,c) for 0<=r<L−1 and all c.
2. Within each even row r, the matching (r,2i)(r,2i+1), 0<=i<w/2. Within each odd row r, the matching (r,2i+1)(r,2i+2 mod w).
3. Join U_j to the three vertices (0,3j), (0,3j+1), (0,3j+2), and V_j to the corresponding three vertices in row L−1.

Every interior vertex has two longitudinal neighbors and one matching neighbor. Every end-row vertex has one longitudinal, one matching and one cap neighbor; each cap has three neighbors. All edges are between distinct vertices, and the prescribed edges do not repeat. Thus the graph is simple and cubic. Its order is wL+2k=4w²−w/3=144a²−2a.

Embed the L rows as consecutive circular levels on a cylinder, each with the same cyclic order of columns. Longitudinal edges follow the generators, and matching edges are disjoint short arcs along the circular levels; arcs between consecutive columns include the wrap from w−1 to 0. Attach a disk to each end circle. In either disk place a cap vertex in the sector incident to its consecutive three boundary vertices and draw the three nonintersecting star edges inside that sector. The sectors for distinct triples have disjoint interiors and boundary vertex sets. This embeds the graph without crossings on a sphere, hence in the plane.

Every consecutive even/odd pair of rows induces a connected subgraph: alternating the matching edges with longitudinal edges traverses the 2w-cycle containing all vertices in the pair. Every column is a path meeting every such row pair. Since L>=2, the entire strip is connected, and so is the graph with caps.

## 3. Exact well-splitting number

Let S be any deleted set with q=|S|<=w−1. There are w vertex-disjoint column paths. At least one column P is wholly undeleted. Partition rows 0,...,L−2 into the (L−1)/2=2w−1 disjoint consecutive row pairs (0,1),(2,3),...,(L−3,L−2), leaving the last row unpaired. At most q of those pairs contain any deleted vertex, because their vertex sets are disjoint. At least w pairs are wholly undeleted. Each of these has 2w vertices, is connected by the cycle just described, and meets the intact path P. Hence a single connected component of G-S contains at least 2w² vertices. But

    ceil((n−q)/2) <= ceil(n/2) = 2w²−w/6 < 2w²,

because w is a positive multiple of six. Thus no such S is well-splitting. This is a universal deletion-set argument, not an enumeration or a heuristic lower bound.

For the converse, delete the middle row r=(L−1)/2, of size w. No edge crosses from a lower-index row or its top caps to a higher-index row or its bottom caps. Both shores have precisely w(L−1)/2+k=(n−w)/2 vertices. Every residual component is contained in one shore, so the separator is valid. Consequently s=w.

For a=1 there are six columns, 23 rows, four caps, 142 vertices and 213 edges. Any set of at most five deleted vertices leaves at least six of the eleven row-pair blocks intact, yielding a component of size at least 72. Its residual-half threshold is at most 71. Deleting the six vertices in row 11 leaves two connected shores of 68.

## 4. Power domination and the sharp upper comparison

Choose D={U_0,...,U_{k−1}}. Its closed neighborhood consists of all top caps and all first-row vertices. Suppose rows 0,...,r are colored, for r<L−1. Each (r,c) has its matching partner and its previous longitudinal neighbor (or top cap) already colored, and its sole uncolored neighbor is (r+1,c). Carry out these forces for all columns. At the end, every strip vertex is colored. Any last-row vertex has its matching partner and previous longitudinal neighbor colored; it can force its unique bottom cap if not colored already. Thus gamma_P<=k. Already this upper bound and s=w=3k disprove all originals, since k>=2 and 3k>2k+1>=k+2.

An ordinary zero-forcing set of size w is obtained by starting with all U_j and two of each U_j's three neighbors. Each U_j forces the omitted neighbor, recovering N[D], and the same sweep finishes. Thus Z<=w. For completeness, the lower comparison follows from the following two elementary facts.

**Moving-frontier lemma:** s<=Z_+<=Z on any finite graph. Fix a successful PSD forcing trace from B0 of size b, h=ceil((n−b)/2). Initially use frontier T=B0. If T is not a suitable separator, track a component C of G-T of size >h, wholly white in the actual trace. Maintain T as a b-element subset of actual blue vertices. Forces outside C preserve these conditions. A force u->v with v in C has u in T and no other neighbor in C, because C is connected and entirely white, contained in the actual white component of v. Replace u by v in T. The remaining C−v has at least h vertices and no edge to other undeleted vertices, as the released u has no neighbor in C−v. All undeleted vertices outside C−v total at most h. Any component still too large is therefore contained in C−v and wholly white. A successful finite trace cannot end with a nonempty wholly white component; hence a suitable size-b frontier exists. Every ordinary force is PSD-valid. This is the exact proof in the [separate touch-2219 dossier](../../autographforge-psd-well-splitting/im-results/moving-frontier-agent13.md), with all-order kernel proof.

**Degree comparison:** Z<=Delta gamma_P for Delta>=2, a result of Benson et al., *Power domination and zero forcing*, [arXiv:1510.02421v3](https://arxiv.org/abs/1510.02421), Theorem 2.2 (2015 preprint). A short self-contained proof for the case needed here: for any power-dominating set D, let R=N[D] minus D. Partition D into P, those with at least one private neighbor in R (a vertex adjacent to just that member of D), and Q, the others. Omit one such private neighbor per member of P from N[D]; each member of P has exactly its own omitted neighbor white and can force it, so the remaining set is zero-forcing. Charge each vertex r of R fraction 1/|N(r) intersect D| to each adjacent member of D. Total charge is |R|; a member of P receives at most Delta and a member of Q at most Delta/2. The remaining zero-forcing set has order |D|+|R|−|P|<=Delta|P|+(1+Delta/2)|Q|<=Delta|D|. This proof includes vertices of lower degree; no extra minimum-degree assumption is used.

Our graph therefore satisfies w=s<=Z_+<=Z<=w, and w=s<=3 gamma_P<=3k=w. All claimed equalities follow. K_4 alone already attains s=3 gamma_P, but the new family has unbounded gamma_P and proves that no fixed additive constant rescues a coefficient smaller than three.

## 5. Formal verification of the concrete original counterexample

The literal 142-vertex graph has row-major vertex code 6r+c for codes 0,...,137 and cap codes 138,139,140,141. [CubicCylinderBase13.lean](../sims/CubicCylinderBase13.lean), blob c65433ec84d5479cd1d3c6969d94b2415fb62b57, checks symmetry, simplicity, every vertex's degree three, explicit connected column and block paths, exact membership and intersection, and the complete disjoint-family counting argument. Its theorem universal_large_component quantifies over *arbitrary* deletion predicates of cardinality <=5 and proves an actual connected component has at least 72 vertices. no_small_separator gives the precise residual-half statement; no external solver, subset census or abstract component oracle is used.

[CubicCylinderPower13.lean](../sims/CubicCylinderPower13.lean), blob 60f3a3ab5c71fe65933fb97c2c7e19c0888b61b3, checks all 134 actual ordinary zero-forcing transitions, the initial closed neighborhood, final all-blue state and exact seed count. It proves literal connectedness including caps, exact size-six separator, no <=1 power seed, a six-vertex ordinary zero-forcing set and no <=5 PSD zero-forcing set. The proofs use the literal finite-graph predicates, reachability and all-order PSD theorem from [PSDWellSplit13.lean](../../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), frozen blob f403fd7b4f6da6e0cb3f9ab2045fca3b70047648. Lean 4.36.0-rc2, strict local PASS; 17 named axiom checks, all standard-only (propext, Classical.choice, Quot.sound or subsets), block_count_literal is axiom-free. No sorry or native_decide.

Reproduce from this dossier's sims directory (Lean 4.36.0-rc2):

    cp ../../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean /tmp/PSDWellSplit13.lean
    cp CubicCylinderBase13.lean CubicCylinderPower13.lean /tmp/
    cd /tmp
    export LEAN_PATH=.
    lean --error=hasSorry -o PSDWellSplit13.olean PSDWellSplit13.lean
    lean --error=hasSorry -o CubicCylinderBase13.olean CubicCylinderBase13.lean
    lean --error=hasSorry CubicCylinderPower13.lean

The two latter checks may take about one minute each and use substantial memory. The planarity embedding and all-a generalization are mathematical proofs, not claimed formalized in these modules. Independent NetworkX construction/check for a=1 and a=2 also confirms order, 3-regularity, connectedness, planarity, the power-domination sweep and middle separator; see [checker](../sims/check_cylinder13.py). The original disproof is fully rigorous independently of the unformalized family generalization or exact lower gamma bound.

## 6. Priority and count discipline

Scoped searches on 2026-12-10 for exact well-splitting/power-domination inequalities, cubic planar graph separator and power domination, hexagonal cylindrical grids and power domination, and related forcing/treewidth bounds located GraphCalc definitions and literature on power domination of ordinary Cartesian cylinders, triangular grids, and cubic graphs, but no earlier explicit disproof or exact capped matching-cylinder family with the stated simultaneous invariants. The pre-existing Z<=Delta gamma_P result supplies an upper comparison, not a disproof of the conjectured smaller coefficient. We do not infer exhaustive novelty from scoped searches. The construction resembles hexagonal cylindrical strips; a direct prior implication from a published bounded-degree cylinder family would be material and should be checked by the independent reviewers. The 142-vertex witness also refutes the source's bounded s<=4 planar cubic variants and the constant-degree planar upper bound, which follow qualitatively from classical unbounded-width planar cubic grids; these are not claimed as additional novel originals.

Conservative counting decision: one candidate record for the touch-86 original with touch-35 and touch-46 overlap explicitly noted. No count for alternate witnesses or companion equalities. Require two different nonauthor reviews of the exact manuscript and literal Lean modules, source fidelity and priority decision before promotion.
