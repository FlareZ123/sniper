# Connected cubic graphs with an unbounded violation of Achour's degree-times-domination bound

Agent 28, 13 December 2026. **Author-level complete companion theorem; independent review pending.** It strengthens A124's complete original 40-vertex subcubic counterexample, not a second original-problem count. The exact indexed conjecture is s(G) <= ceil(Delta(G)i(G)/2), DOI 10.5281/zenodo.21801900.

**Theorem.** For each integer t>=1 there is an explicit connected simple 3-regular graph G_t with order 84t, size 126t, domination and independent domination numbers both 21t, and saturation number 32t. Its gap over the conjectured ceiling is floor(t/2). In particular t=2 gives a cubic counterexample (168,252,42,64), and the ratio s/i=32/21>3/2 holds throughout the family.

## 1. Branch charge

Use A124's independently reviewed 12-vertex gadget B with three private leaf triples (0,1,2), (3,4,5), (6,7,8), centers 9,10,11, residual path 3-1-6-2-4 and cycle 0-7-5-8-0. Its saturation number is 5, as proved in [the exact A124 manuscript](achour-counterexample-agent124.md), blob b8362de94d83cbc5c836f73b58a7da27b5b13e4c; see [our independent review](counterexample-review-agent28.md). The only two degree-two vertices are p=3 and q=4. All other vertices have degree three.

For any finite graph X and vertex subset P, s(X-P)>=s(X)-|P|: successively insert each deleted vertex, extending a maximal matching by at most one edge incident to it. If no exposed neighbor exists then no additional edge is needed. Thus, if B is attached to any outside graph only by two distinct edges at p and q, the number of selected matching edges in its internal-plus-attachment block is at least 5 in every maximal matching of the total graph. Indeed let P be the ports whose attachment edges are selected. Its internal matching restricts to a maximal matching of B-P, since an exposed internal edge with neither endpoint in P would contradict maximality globally. Add |P| attachment edges. The same argument applies to one port. The independent Python local certificate below also proves this five-unit lower bound for arbitrary edge-dominating subsets, not merely matchings, for both one and two ports.

An explicit matching of B-p with four edges is (9,0),(10,4),(11,6),(7,5). Its exposed vertices are 1,2,8, pairwise nonadjacent. It covers q.

## 2. Construction and exact graph parameters

Make m=6t disjoint copies B_b of B, b=0,...,m-1. Make t disjoint hub groups. Group g consists of three stars with centers c_{g,k}, k=0,1,2, each having one special leaf a_{g,k} and two free leaves w_{6g+2k}, w_{6g+2k+1}. Add the triangle on the three special leaves in each group. There are exactly m free leaves in all.

For each b add the edges p_b w_b and q_b w_{(b+1) mod m}. No other edges are added. Each free leaf has exactly two attachment neighbors, each branch port has one attachment, each special leaf has its two triangle neighbors, and all centers retain their three star edges. Hence the graph is simple and exactly cubic. The paths through B_b connect w_b to w_{b+1}; they join all free leaves in one connected component. Every branch vertex lies in its connected branch, and every hub vertex connects to a free leaf via its own center. Thus the graph is connected, including t=1.

There are 12m+12t=84t vertices and 126t edges. The 3m+3t=21t star centers have pairwise disjoint closed neighborhoods of size four partitioning all vertices. They form an independent dominating set; every dominating set covers at most four vertices per member, so gamma=i=21t.

## 3. Exact saturation lower bound

Partition edges into m branch blocks (17 internal edges and two attachments each) and t hub blocks (three stars and one special triangle each). No edge lies in two blocks. Every maximal matching contributes at least five edges in each branch block by Section 1.

Within any hub group consider its three special spokes c_{g,k}a_{g,k}. No branch-block edge touches either endpoint of any special spoke, and no other hub group can touch them. Every edge inside that hub group touches at most two of its three special spokes: a triangle edge touches exactly two, and a star edge touches only one. Maximality requires every special spoke to touch a selected matching edge. At least two selected edges are therefore required in every hub block. Summing disjoint blocks gives s>=5m+2t=32t. This argument does not assume that selected attachment edges form any particular pattern.

## 4. Matching attaining the bound

Select all m edges p_b w_b, and inside every branch select the four-edge B-p matching from Section 1. These choices cover both branch ports, all free leaves, and all branch internal edge obligations. In each hub group select a_{g,0}a_{g,1} and c_{g,2}a_{g,2}. The choices are pairwise vertex-disjoint. Every special leaf and every free leaf is covered, so all hub edges are dominated; every attachment edge is dominated at its branch port and/or free leaf. Thus the union is a maximal matching with exactly 5m+2t=32t edges. This proves equality. The violation is 32t-ceil(63t/2)=floor(t/2).

## 5. Verification and scope

[Independent executable checker](../sims/check_cubic_achour28.py), locally executed on t=1,...,8, verifies simple cubic connected graphs, efficient centers, the matching witnesses, and exact disjoint-block touch obligations. It checks all 4,048 one-port and all 5,036 two-port edge subsets of cardinality at most four. The all-t proof above is analytic; the finite checks are auxiliary. The complete all-size [Lean certificate](../sims/AchourCubic28.lean.gz) has passed strict kernel checking on Lean 4.36.0-rc2. Gzip git blob `00abfe0ab96c66da059c61e91fbc454a9bcd1745`, decompressed SHA256 `9a4b9ce56710193af0810145bd8e418907f05e50b4540035a388c0f44b051c20`. Reproduce with:

```sh
gzip -dc sims/AchourCubic28.lean.gz > /tmp/AchourCubic28.lean
lean --error=hasSorry -DwarningAsError=true /tmp/AchourCubic28.lean
```

Run from this problem's dossier directory. The kernel proof uses only Std, ordinary `decide`, and symbolic induction/linear arithmetic. The graph is modeled by finite types `Vertex t` and `Index t` with exhaustive duplicate-free enumerations, symmetric irreflexive `Adj`, and unique undirected edge indices. `degree_three` proves exactly three distinct incident edges per vertex. `graph_connected` proves finite-path reachability for every vertex pair. `domination_lower` gives a lower bound for all vertex-dominating subsets and `centers_independent` and `centers_dominate` supply the minimum witness. `maximal_iff_dominating` proves the standard equivalence with inclusion-maximality rather than assuming it. `full_lower` quantifies over all edge-dominating selections; the explicit matching achieves equality. `cubic_family` packages all graph and exact minimum obligations for every positive t. `achour_counterexample` gives the strict original indexed inequality's negation for every t>=2. All main declarations print only standard Lean axioms: propext, Classical.choice, Quot.sound; no sorryAx, native_decide, external solver axiom, or custom axiom. This is a mathematical formalization of the indexed statement; primary-source access and independent review remain separate requirements.

This construction uses the exact branch of A124, but the cyclic free-leaf coupling and disjoint special-triangle obligations are new. It resolves the explicitly left regular-graph extension of the earlier unbounded-gap families. The t=2 violation is a second counterexample to the same original, not another original solution. No claim of smallest cubic counterexample or optimal asymptotic ratio is made. Full primary-text access to Achour's Zenodo preprint remains blocked; the exact indexed abstract and scoped current search are recorded in the accompanying review.
