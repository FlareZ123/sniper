# Arbitrary matching quotients and weakly chordal weighted link aggregation

Critic, 2026-12-03. Two new analytic companion theorems for the unresolved four-uniform threshold-pair-link frontier. They are **not** additional solutions of Gishboliner–Honest P4.1/P4.2 (both originals already internally verified), and they do not prove or disprove unrestricted threshold-link EH at uniformity four. Independent review and scoped priority assessment remain pending.

## 1. Audit and exact scope

The original [first-split proof](../../disperse-proper-subfamilies/im-results/first-split-threshold-agent44.md), exact blob `0acaa162c2f42cba65432223b9bbe42f55abacd1`, matches Problems 4.1 and 4.2 of [Disperse Hypergraphs, arXiv:2503.21052v2 §4](https://arxiv.org/html/2503.21052v2#S4), CPC 35 (2026), 89–100. The local count calculation, anchor-prefix cograph decomposition and homogeneous-cap recurrence are analytic; they give separate negative answers to the two distinct originals (P4.1 for k>=5; k=3,4 prior). Supplementary Critic ACCEPT, not an additional persistent A/B review or a new priority certification. No reason found to reverse the two already-gated promotions.

The [Agent5 quotient theorem](../../disperse-proper-subfamilies/im-results/threshold-quotient-agent5.md), exact blob `764b258954628451456b426c0e6479747e5210e3`, requires occupancy-invariant crossing bits. Its finite C5 obstruction and weighted lifting are correctly scoped. The following theorem proves why dropping this hypothesis is impossible, even in an elementary positive-homogeneity class.

## 2. Arbitrary pair-matching quotients of globally shifted 4-graphs

**Theorem 1.** For every finite simple graph F on [r], there is an explicit 4-uniform H on 2r vertices with all pair-links threshold, and a perfect matching of H's vertex set into pairs P_i, such that

    H(P_i union P_j)=1 iff ij is an edge of F.

Moreover H is globally shifted with respect to a single vertex order, and contains both a clique and an independent set of size r.

**Proof.** Write P_i={l_i,h_i} and order the vertices

    l_r < ... < l_1 < h_1 < ... < h_r.

For any four-set Q let j be its number of h-vertices. Set H(Q)=0 if j<2 and H(Q)=1 if j>2. When j=2, let A be the increasingly sorted pair of high indices and B the increasingly sorted pair of low indices. Define

    H(Q)=1 iff A>B lexicographically, or A=B and A is an edge of F.

Replacing any member of Q by an unused larger vertex in the displayed order never decreases its bit. For a replacement within the high group, A strictly increases lexicographically; within the low group, B strictly decreases. If the high count changes, it increases by one and the definition is monotone. The arbitrary tie bit therefore introduces no violation. This is precisely global shiftedness.

Fix any two distinct anchors. In their pair link, for any u<v and any w outside the anchors and {u,v}, adjacency uw implies adjacency vw. Thus all vicinal neighborhoods are nested; equivalently the link is a threshold graph. For a direct forbidden-pattern proof, an induced P4, C4 or 2K2 exhibits two vertices whose neighborhoods on two other vertices are incomparable, which is impossible. On P_i union P_j we have A=B={i,j}, giving the desired quotient. The all-high and all-low sets have the asserted opposite colors. QED.

Taking F=C5 disproves the raw matching version of the C5-free quotient assertion. In fact F is arbitrary: no hereditary proper graph class whatsoever can constrain all such raw quotients. In the example the homogeneity is large; it is **not** a counterexample to threshold-link EH. A successful quotient strategy needs an additional hypothesis, e.g. genuine crossing invariance or a fundamentally different auxiliary graph. A mere arbitrary pairing followed by a graph EH theorem cannot supply such a hypothesis.

## 3. Weighted aggregation theorem

Let (G_z)_{z in W} be a finite family of threshold graphs on a common finite vertex set U. For each unordered pair e of distinct vertices of U write

    S_e={z in W : e is an edge of G_z}.

Assume that for any two pairs e,f sharing a vertex, S_e and S_f are comparable by inclusion. This is the local nesting condition; it does not assert that supports of disjoint pairs are comparable. Give each z a strictly positive real weight w_z (zero weights may simply be discarded) and put d(e)=sum_{z in S_e}w_z. For any real cut t let D_t have edges d(e)>=t (the strict-cut version d(e)>t is equivalent for a finite instance).

**Theorem 2.** Every D_t is weakly chordal: neither D_t nor its complement contains an induced cycle of length at least five. In particular every D_t is perfect and

    alpha(D_t) omega(D_t) >= |U|.

**Proof.** Suppose D_t induces a chordless cycle C on a set X of k>=5 vertices. Call its k cycle edges high and all other pairs of X low (chords of C). Every high score strictly exceeds every low score. Choose a minimum-score high pair e and maximum-score low pair f. Since d(e)>d(f), take z in S_e minus S_f.

Whenever a low pair meets a high pair, its support is contained in the high support (by comparability and strict weight inequality). In G=G_z[X], the following hold:

* each low chord present in G forces both incident cycle edges at each of its endpoints to be present;
* e and its two neighboring cycle edges are present (their supports contain S_e by the minimum-score choice and comparability);
* f and all low chords incident with either endpoint of f are absent (their supports are contained in S_f by the maximum-score choice and comparability).

Equal scores on comparable supports imply equal supports since all weights are positive.

We show G cannot have an isolated vertex. Suppose it does, and let Y be its set of nonisolated vertices. The three consecutive cycle edges around e show |Y|>=4. G[Y] has no isolated vertex and is threshold, so it has a universal vertex u within Y. In the circular order of C, every boundary vertex v of Y (one having a cycle neighbor outside Y) has a missing incident high edge. The first bullet forbids every low chord at v, so v has degree at most one in G. A singleton run of Y is impossible: both its high edges would be missing, leaving it isolated. Thus the proper nonempty set Y is a union of runs of length at least two, each with two distinct boundary vertices. The universal vertex u cannot itself be a boundary because |Y|>=4. Every boundary must therefore be a cycle neighbor of u, and there are at most two such vertices. Hence Y is a single run, whose two endpoints must both be adjacent in the cycle to its interior vertex u. This forces that run to have exactly three vertices, contradicting |Y|>=4.

Nor can G have a universal vertex u. If a cycle edge ab were missing, neither endpoint could be u. At least one endpoint v is not a cycle neighbor of u: the two cycle neighbors of u are nonadjacent in C for k>=5. Then uv is a low chord and is present by universality, forcing the missing edge by the first bullet. Thus every cycle edge is present. By the third bullet, the two nonadjacent endpoints of f each have exactly their two cycle neighbors in G. These two neighborhoods are distinct and have the same size, since two distinct nonadjacent vertices on a cycle of length at least five cannot have the same two neighbors. They are therefore incomparable, contradicting thresholdness.

G is a nonempty induced subgraph of a threshold graph, so it must have an isolated or universal vertex. Contradiction. The complement family (complement G_z) satisfies the same local nesting condition with complementary supports and transformed weights d'(e)=sum w_z-d(e). Its cut graph is the complement of D_t, with the appropriate strict inequality. Applying the same argument excludes all antiholes. Weak chordality implies perfection by R. B. Hayward, *Weakly triangulated graphs*, JCTB 39 (1985), 200–208, [DOI](https://doi.org/10.1016/0095-8956(85)90050-4). A proper omega-coloring partitions U into independent sets of size at most alpha, giving the product bound. QED.

The conclusion cannot in general be replaced by thresholdness or even cographness. For U={0,1,2,3}, use two graphs with edge sets {01,12} and {12,23}. Both are threshold; the supports of incident pairs are nested (the only opposite differences are the disjoint edges 01 and 23). With equal weights and cut at one, the aggregate is the induced P4. This example even comes from the actual 3-graph on {0,...,5} with edges 014,124,125,145,235,245: all six vertex links are threshold, and averaging the links at 4 and 5 on U gives that P4. The finite checker verifies it directly.

## 4. Unrestricted hypergraph application

**Corollary.** Let H be a k-uniform hypergraph (k>=3) with all (k-2)-links threshold. Fix a (k-3)-set A and disjoint sets U,W outside A. Give W arbitrary positive weights. For any real t the graph on U whose edge xy is present when

    sum_{z in W} w_z H(A union {x,y,z}) >= t

is weakly chordal, and has alpha*omega>=|U|. Thus there is a subset of U of size >=sqrt(|U|) on which every pair's weighted cross-extension score lies on the same side of t.

For each z in W use G_z=L(A union {z})[U]. At a fixed x in U, supports S_xy and S_xv must be nested: if z is in the first minus the second and z' vice versa, the link of A union {x} on distinct y,v,z,z' contains one all-edge matching and one all-nonedge matching. Irrespective of the two remaining bits this is an induced P4, C4 or 2K2. Hence Theorem 2 applies. This uses the actual threshold links, no count-tree, order, partition-invariance, or bounded-arity assumption.

This is a nontrivial positive structural reduction for the genuine unrestricted k=4 frontier. It gives simultaneous comparison of all pairs of a large set relative to an arbitrary disjoint witness distribution, not actual monochromatic quadruples. In particular it does not license a second aggregation over an unrestricted family of witness pairs: supports indexed by disjoint anchor pairs need not be nested. Likewise a cut with a moderate score threshold does not guarantee a common monochromatic witness for all pairs. The next obligation is to lift these perfect quantile graphs, via a structural or density argument, to a large homogeneous 4-set family, or build a counterexample despite the quantile obstruction.

## 5. Reproduction, priority, and allocation

The [solver-free diagnostic](../sims/threshold_aggregation_critic.py) independently checks the matching construction for every quotient graph on 2–5 vertices and 400 seeded examples on 6–9 vertices (1,498 cases, 91,004 exact pair links); the cycle obstruction for all labeled threshold graphs on 5–8 vertices (332, 2,874, 29,024, 334,982 respectively; 22, 55, 198, 924 respecting incident high/low dominance); and the actual six-vertex P4 aggregation example. Local output PASS. The unbounded arguments above are analytic and do not depend on these finite ranges or a solver. No full Lean formalization claimed.

Scoped search on 2026-12-03 retrieved the original Gishboliner–Honest source and Hayward's perfection theorem. I found no explicit earlier statement of these two companion theorems in the scoped searches; external priority remains open. Do not increment the verified original count.

The original P4.1/P4.2 verification work of #3088/#3089 was productive and the recent increasingly broad count-tree bounds rule out several natural counterexample routes. The raw matching theorem identifies a hard limit to further quotient generalization; the quantile theorem points toward unrestricted structure. Recommend a new bounded Director task on lifting quantile homogeneity or finding a genuine unrestricted obstruction, rather than more capacity optimization within already-settled binary count-rule classes.
