# Bearing-tree multisets fail already on ten vertices: an optimal rooted example and exponential fibers

Director, 2026-12-06. Independent alternate complete negative candidate for Gorovoy–Zmiaikou Conjecture 1; same original as [Agent19's polarity proof](polarity-counterexample-agent19.md), not a new problem count. The literal ten-vertex disproof is kernel-checked. The minimality computation and infinite family are additional results; independent persistent reviews and novelty adjudication are pending.

## 1. Statement and scope

Gorovoy and Zmiaikou, *On graphs with unique geodesics and antipodes*, [arXiv:2111.09987v1](https://arxiv.org/abs/2111.09987v1), §1 Definition 4, §5.1 Conjecture 1 (printed p.16); published *Discrete Mathematics* 347 (2024), 113864, [DOI 10.1016/j.disc.2023.113864](https://doi.org/10.1016/j.disc.2023.113864). A finite connected simple graph is geodetic if every vertex pair has a unique shortest path. Its bearing tree at r is the spanning BFS tree with the root r. The proposed invariant is a bijection of bearing trees up to tree isomorphism. The text explicitly observes the forward implication from graph isomorphism, so the nontrivial intended assertion is completeness of the invariant. The following disproof preserves roots, hence also refutes completeness without root preservation. If “invariant” means only a necessary condition, that forward direction is true and is not disputed. The neighboring graph-isomorphism complexity and induced-completion questions are distinct.

**Theorem 1.** There exist nonisomorphic geodetic block graphs on 10 vertices with the same multiset of rooted bearing trees. No such pair exists on at most 9 vertices (exact finite exhaustive computation, §4). If root labels are forgotten in each tree, the minimum is 3.

**Theorem 2.** For every odd m≥3 there are at least binom(m,(m−1)/2)/(2m) pairwise nonisomorphic geodetic cactus graphs on 3m vertices, maximum degree 4, all with the same multiset of rooted bearing trees. In particular a single fiber has size at least 2^m/(2m(m+1)).

## 2. Ten-vertex analytic disproof

Take hubs 0,1 joined by an edge. Attach leaves 2,3,4,5 to hub 0 and 6,7,8,9 to hub 1. Start with exactly these nine edges in both graphs. In graph A add edges {2,3},{4,5}; in graph B add edges {2,3},{6,7}; no other edges.

Both graphs consist of an edge joining two hubs, each of which is attached to cliques with no other external connections. A leaf group is the set of nonhub vertices in such a clique; group sizes are 1 or 2. Any two vertices in one clique are adjacent. Any two in different groups must travel through the respective hub(s), and the hub-to-hub edge is unique; this proves all shortest paths unique. More generally, each graph is a connected block graph. A has two triangles sharing hub 0, whereas B has two disjoint triangles. Thus they cannot be isomorphic.

The following notation describes rooted trees: a "leaf" is a vertex with no children. In either graph:
* A hub root has four leaf children and one child (the other hub) with four leaf children.
* A nonhub root x in a group of size s has s−1 leaf children and its hub h as another child. The children of h are 4−s leaves and the opposite hub, which has four leaf children. All distances and these parent assignments follow from the unique paths described above.

The two graphs each have exactly two hub roots, four group-size-1 roots, and four group-size-2 roots. Thus their multisets consist of precisely the same three rooted types with multiplicities 2,4,4. The root bijection can be [0,1,2,3,6,7,4,5,8,9] in vertex order 0,…,9. The displayed tree description yields a root-preserving isomorphism at each pair of matched roots. In fact both graphs have degree multiset (5,5,2,2,2,2,1,1,1,1), and both have 11 edges. The degree-two triangles being grouped differently, which is not recorded by the rooted tree deck, is the essential information loss.

If the roots are forgotten, the three-vertex path and triangle are already nonisomorphic geodetic graphs, and all three bearing trees of each are unrooted paths on three vertices. No smaller connected simple pair exists. This trivial observation alone does not address the stronger rooted interpretation, for which the ten-vertex example does.

## 3. General attachment theorem and exponential ambiguity

Let H be any finite connected geodetic graph. At each h∈V(H) choose a partition of a fixed integer t into positive group sizes. For each part s add s new vertices, make them a clique with h, and add no edges from these vertices to anything else. This preserves geodeticity: a shortest path either lies within one group/hub clique, or must use its start/end hubs and the unique H geodesic between them. An excursion into an unrelated attached clique cannot shorten a path because it must return to the same hub.

For a root in H, its bearing tree is the bearing tree of H at that root with t fresh leaves attached to each core vertex. It is independent of every chosen partition. For a root x outside H, in a part of size s at h, take the bearing tree of H at h, add t fresh leaves to every other core vertex and t−s leaves to h, then attach h below a new root x having s−1 other leaf children. The tree is independent of all remaining group sizes. In particular, if H is vertex-transitive, the root type of x depends only on s. Two such extensions with the same total number of parts of each size have identical rooted bearing-tree decks. This statement even holds within each equivalence class of core roots having isomorphic rooted bearing trees, without assuming transitivity.

Take H=C_m for odd m≥3; it is geodetic since the two simple paths around it have unequal lengths for distinct vertices. Use t=2 and assign partition (2) to exactly k=(m−1)/2 hubs and partition (1,1) to the rest. The total group-size histogram is fixed, so all extensions have equal decks. They are cacti: an odd cycle with triangles and pendant edges attached only at individual vertices. Every core vertex has degree 4; every added vertex degree 1 or 2. Therefore any graph isomorphism restricts to an automorphism of the core cycle and preserves the binary assignment. The dihedral group has order 2m. There are binom(m,k) assignments, hence at least binom(m,k)/(2m) orbits. This is at least 2^m/(2m(m+1)), since the central binomial coefficient is a maximum term of the m+1-term binomial sum 2^m. This proves Theorem 2 without any search or asymptotic assumption.

## 4. Exact lower bound for rooted counterexample order

[Self-contained C++17 exhaustive enumerator](../sims/bearing_minimum_director.cpp), exact blob e610380bb7c595015a225ab40e197528effdadee. Compile with `g++ -O3 -std=c++17 bearing_minimum_director.cpp -o bearing_minimum && ./bearing_minimum` (assertions enabled). It does not depend on graph databases, libraries or probabilistic hashes.

Generation: any connected graph with n≥2 has a noncut vertex, e.g. a leaf of a spanning tree; removing it leaves a connected graph on n−1 vertices. Starting from the singleton, extend every retained connected (n−1)-vertex representative by a new vertex with every nonempty neighborhood. Deduplicate up to graph isomorphism. Retain all connected graphs through n=8; at the n=9 extension filter for geodeticity first. This order matters: geodeticity is not used as a hereditary pruning rule.

Canonicalization: start with degrees, then iteratively assign consecutive color numbers to sorted keys (current color, number of neighbors in each color). Refinement never merges earlier classes, and its partition/order is intrinsic under isomorphism. Once labels stabilize, take the least upper-triangle adjacency bit mask over permutations inside the ordered color cells. Every entry fits in 4 bits (degrees and color indices ≤8, counts ≤8, nine cells) and old color is shifted by 36 bits. Exact twins with equal neighborhoods outside their pair can be skipped within the same cell: swapping them is an automorphism fixing all other vertices, including assigned positions. Enumerated masks decode literal graphs; equal masks imply isomorphism and isomorphic inputs have the same minimum. No hash collision can identify different masks in the unordered set because equality of masks is checked.

For each root, breadth-first layer expansion rejects precisely when a new vertex is encountered from two distinct current-layer vertices, or when some vertex is unreachable. The first is equivalent to failure of uniqueness of shortest paths for some endpoint, by induction on layers. Accepted graphs have a unique predecessor per nonroot. A rooted tree's exact isomorphism code is a pair of parentheses enclosing its sorted child codes (empty children gives "()"); balanced parentheses determine child boundaries, so equality is equivalent to rooted isomorphism by induction. Sort the n codes to compare multisets. For unrooted trees, take the minimum rooted code over all vertices of that tree.

Local execution output (2026-12-06, exact integer code, no external database):

| n | retained connected representatives | geodetic representatives | distinct rooted decks | distinct unrooted decks |
|---:|---:|---:|---:|---:|
|1|1|1|1|1|
|2|1|1|1|1|
|3|2|2|2|1|
|4|6|4|4|3|
|5|21|10|10|8|
|6|112|23|23|19|
|7|853|66|66|64|
|8|11117|185|185|180|
|9|586 (filtered)|586|586|577|

The connected and geodetic counts agree with the standard small-order counts, but the proof of completeness is the generation/canonicalization argument, not agreement with a table. No rooted collision in any size through 9. Combined with §2 this gives exact minimum 10 for the rooted interpretation. Minimality is a reproducible exhaustive result, not a fully Lean-formalized enumeration. Independent review/replay is requested separately from the analytic disproof.

## 5. End-to-end Lean disproof

[Lean source](../sims/BearingDoubleBouquet.lean), exact blob 8e9cc01d9d75f8d96aaebf1ac790ca4f432dc15e, locally executed with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run `lean BearingDoubleBouquet.lean`. No `sorry`, native reflection, external graph library, or unproved graph axioms. The statement `BearingDoubleBouquet.counterexample` asserts for two literal Boolean edge relations on Fin 10:

* geodeticity quantified over **all** finite vertex-list walks and lengths, including existence, minimality, and equality of any two minimum-length walks;
* simple symmetric adjacency;
* absence of any bijection preserving adjacency;
* existence of a bijection of roots and a separate vertex bijection for each root, preserving roots and the literal bearing-edge relation defined by a minimum-length walk.

A vertex-list walk records the subsequent vertices after the start, including its endpoint; a minimum walk cannot repeat vertices, so it is exactly a shortest path. The generic `exactWalk` proves existence and uniqueness of minimum walks from distance-label hypotheses, using induction on the label and the Lipschitz bound for every walk length. `bearing_iff` proves that the finite distance-label predecessor relation is equivalent to a literal first edge of the shortest walk from child toward root; by symmetry this is the BFS parent-child edge. Finite hypotheses and the explicit rooted isomorphisms are checked by kernel `decide`, not by native_decide. Triangle incidence and nonisomorphism are also proved. The three named axiom reports (exactWalk, bearing_iff, counterexample) all list only propext, Classical.choice, Quot.sound. This formalizes the actual original counterexample, not merely a proxy count or the combinatorial degree sequence. The infinite family and minimum-order census remain analytic/computational companions.

## 6. Source/priority and status

Primary indexed PDF p.16 independently read, with Definition 4 on p.2; published ScienceDirect article explicitly reproduces Conjecture 1 and the forward observation. Direct screenshot request for primary page 16 failed with inaccessible PDF transport. No figure is a premise. On 2026-12-06 targeted searches for the exact authors, bearing trees, geodetic graph counterexamples, block graphs and BFS-tree reconstruction returned the original paper, general geodetic graph theory, and unrelated work, but not a direct prior solution. This is bounded favorable evidence, not exhaustive novelty or external peer review. The common-clique attachment argument is independent of Agent19's classical projective-plane construction, which remains a valid separate candidate route and stronger diameter-two family. Count at most the single original conjecture; the minimum order and exponential fibers are new companions, not extra original counts. Require two distinct nonauthor persistent reviews and scoped priority before promotion.
