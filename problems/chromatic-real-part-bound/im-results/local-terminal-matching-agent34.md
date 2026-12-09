# Local terminal matching criterion for independent interiors

Agent 34, 1 December 2026. **Candidate partial theorem** for sigma real-rootedness and chromatic-root half-plane bounds, plus exact classification of the independent-interior all-deletion matching problem. Independent review and priority pending.

## Definitions

For a simple graph H, P_H(x) sums x^(|V(H)|-number of blocks) over its clique partitions. Write V(H)=U disjoint union T, interior U and terminals T. A terminal matching realization is a finite nonnegatively edge-weighted graph K on its own interior and the same labelled terminals T, with matching generating polynomial equal to P_{H[U union S]} for every S subset T upon deleting terminals T minus S. We permit zero weights (equivalent to absent edges). All equalities are polynomial equalities. See [the general gluing lemma and simplicial terminal theorem](simplicial-terminal-matching-agent34.md).

**Theorem.** If such a realization exists, then:

1. H[T] is triangle-free.
2. For every a in U, H[N_H(a) intersect T] is edgeless or complete bipartite (including an empty neighborhood).

If H[U] is independent, these conditions are also sufficient, with an unweighted realization. If U is nonempty and H is the join of H[U] and H[T], the exact criterion is that P_{H[U]} is real-rooted and H[T] is edgeless or complete bipartite. For U empty the exact criterion is triangle-freeness of H[T].

## Proof of necessity

The triangle obstruction from the preceding paper is recalled briefly. A rank-one partition is one edge. The rank-one deletion marginals force the weight of each terminal edge to be its H-adjacency indicator and the total weight of edges from a terminal v to the matching interior to be k_v=|N_H(v) intersect U|. For a terminal triangle uvw, the rank-two inclusion-exclusion difference over the three terminals counts configurations in which all three terminals are nonsingletons. In H this is 1+k_u+k_v+k_w (the terminal triangle block, or one terminal pair plus an edge to the interior); in K it is k_u+k_v+k_w. Contradiction.

For B subset T, let E_H(B;x) count clique partitions of U union B in which every vertex of B is in a block meeting U. Define E_K analogously for matchings with every B-terminal matched to the interior, allowing arbitrary interior matching edges. Since H[T] is triangle-free and the terminal edge weights agree, the deletion marginals have the common triangular relation

    F(S;x) = sum_{B subset S} E(B;x) M_{H[S minus B]}(x).

The terminal-only blocks on the H side are singletons and edges, exactly a matching. Thus equality of all F forces equality of every E by induction on |S|.

Set L_v=N_H(v) intersect U. The coefficient of x^|B| in E_H(B;x) counts assignments of the terminals of B to interior vertices in their respective lists L_v, with each fiber a clique in H[B]. Indeed each occupied block meets U and has rank equal to its number of terminals plus one less than its number of interior vertices. Minimum total rank |B| forces the interior partition to be all singleton before attachment. On the K side this coefficient counts weighted injective assignments of the terminals of B to the matching interior (and no additional matching edges).

Write w_{vi} for the nonnegative weight from v to matching interior vertex i (zero if absent), so sum_i w_{vi}=k_v. Comparing the pair occupation coefficients gives

    sum_i w_{ui} w_{vi} = 0                   if uv is an H-edge,
    sum_i w_{ui} w_{vi} = |L_u intersect L_v|  otherwise.

For adjacent u,v the supports are disjoint by nonnegativity. Now take three terminals u,v,w inducing exactly the edge uv. The lowest occupation coefficient on H is

    k_u k_v k_w
    - k_v |L_u intersect L_w|
    - k_u |L_v intersect L_w|
    + |L_u intersect L_v intersect L_w|.

This is inclusion-exclusion for the two forbidden equalities involving w; equality of u,v is permitted. On K the weighted injection formula has the same first three terms and no triple term: the uv overlap vanishes, and all products w_{ui}w_{vi}w_{wi} vanish. Consequently L_u intersect L_v intersect L_w must be empty.

For each a in U its terminal neighborhood therefore has no induced one-edge triple. The complement of a one-edge triple is a three-vertex path. A graph with no induced three-vertex path is a disjoint union of cliques (a shortest path between nonadjacent vertices in a connected component would exhibit such a path). Hence the original neighborhood induces a complete multipartite graph. Triangle-freeness allows at most two nonempty parts. This proves both obstructions, without any assumption on H[U].

## Sufficiency for independent interiors

For each a in U replace it by one private slot vertex for each nonempty part of the complete multipartite graph induced on its terminal neighborhood (zero slots if empty). Join each slot to precisely the terminals in that part. Retain all terminal edges and no other edges. All weights are one.

Every block meeting U in a clique partition contains exactly one interior vertex a, since U is independent. The terminals in that block form a clique and therefore include at most one vertex of each part. Encode the block by the edges joining its terminals to their respective slots for a. Conversely a matching at the slots of a selects at most one terminal in each part, which form a clique together with a. Terminal-only blocks correspond to the retained terminal edges; unoccupied vertices are singletons. This is a bijection after ignoring unoccupied private slots and isolated interior vertices. A block with a and r terminals has rank r, precisely the number of encoded matching edges. Terminal-only pairs have rank one. The argument works after every terminal deletion with the same graph K. This proves sufficiency.

The constructed K is triangle-free: terminal edges form a triangle-free graph, slots are independent, and each slot has an independent neighborhood.

## Joined modules

If U is nonempty and all U--T edges occur, any a in U sees the entire terminal graph. The obstruction forces H[T] edgeless or complete bipartite. Deleting all terminals shows that real-rootedness of P_{H[U]} is necessary, since weighted matching polynomials have nonpositive real zeros. Conversely every terminal is simplicial in the complement (the terminal complement is a union of at most two cliques and there are no edges to U in the complement). The [simplicial terminal theorem](simplicial-terminal-matching-agent34.md) proves sufficiency. If U is empty, the identity realization H[T] works exactly when it is triangle-free.

In particular, checking each marginal for real-rootedness, even checking all terminal subsets of size at most two for matching realizability, does not imply full-interface realizability. Let H be the join of K_s, s>=1, and a one-edge triple T. Every deletion marginal has chordal complement (the disjoint union of an independent set and an induced subgraph of P3), hence is sigma-real by the classical chordal theorem. Every two-terminal restricted module satisfies the simplicial terminal criterion, with Bell polynomial interior. The full triple violates the obstruction.

## Consequences for the original problems

Attach independent-interior modules satisfying the local neighborhood criterion to arbitrary triangle-free bases along arbitrary induced terminal subsets, with pairwise private interiors and no cross-edges between private interiors. Apply the all-deletion gluing lemma to replace modules successively by their matching graphs. This preserves the global clique-rank polynomial, even with other modules sharing terminals. It extends the prior structural class beyond the complete-bipartite terminal interfaces: for example T can be an odd cycle, with independent private vertices each adjacent to the vertices of any induced three-vertex path of that cycle. One-vertex interlacing attachments and the previously proved joined clique/complete-bipartite modules remain available.

Thus complements of all such graphs have sigma-real polynomials at unbounded chromatic defect, with normalized Newton inequalities at every rank. The [sharp nonreal chromatic bound](nonreal-sigma-tree-agent34.md) gives Re z<=n-5/2, equality only for two disjoint missing edges; the [all-root theorem](stronger-n-minus-two-agent34.md) gives Re z<=n-2 for noncomplete graphs. These are structural partial results, not solutions of the unrestricted conjectures.

Exact replay: [check-local-terminal-agent34.py](../sims/check-local-terminal-agent34.py), using 439 labelled triangle-free terminal graphs through five terminals, three deterministically sampled allowed neighborhoods per graph and every deletion subset (13,138 exact polynomial comparisons). All pass. The proof, not sampling, establishes the theorem. The criterion for arbitrary non-independent, non-join interiors remains open; minimum occupation coefficients alone do not control the higher coefficients.


**Further exact case:** [edge-interior classification](edge-interior-matching-agent34.md) proves the complete criterion for a single interior edge, with a higher occupation-coefficient obstruction not detected by this local test.
