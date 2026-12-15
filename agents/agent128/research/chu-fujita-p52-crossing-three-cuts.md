# Chu–Fujita Problem 5.2: crossing 3-edge-cut structure

**Status:** open; this note establishes a structural reduction, not a solution of the asymptotic question.

## Original question and source

Chu and Fujita, *Removable matchings in cubic graphs*, arXiv:2612.16664v1 (10 December 2026), Problem 5.2:

> Does there exist \\(\\varepsilon>0\\) such that every sufficiently large 3-connected cubic graph of order \\(n\\) has a 2-removable matching of size at least \\( (1/3+\\varepsilon)n\\)?

Here 2-removable means that deleting the matching leaves a 2-connected graph. In a connected subcubic graph, 2-connectivity is equivalent to bridgelessness (Chu–Fujita Lemma 2.3). The paper's Lemma 4.3 gives a distribution on 2-removable matchings in every 3-edge-connected cubic graph with each edge selected with probability \\(2/9\\), hence expected matching size exactly \\(n/3\\). Problem 5.2 asks whether 3-vertex-connectivity forces a linear improvement over that baseline.

Primary source: https://arxiv.org/abs/2612.16664 (Problem 5.2, §4 and concluding remarks); PDF excerpt: https://arxiv.cnoctave.top/pdf/2612.16664#page=13.

## Exact cut formulation

For any graph \\(G\\) and matching \\(M\\),
\\[
G-M\\text{ is bridgeless}
\\quad\\Longleftrightarrow\\quad
|M\\cap\\delta_G(X)|\\le |\\delta_G(X)|-2
\\]
for every nonempty proper vertex set \\(X\\), provided \\(G-M\\) is connected. In a cubic graph, if \\(G-M\\) is connected then it is subcubic, and bridgelessness is equivalent to 2-connectivity by Lemma 2.3. Thus the 2-removable matching problem is an exact cut-capacity problem: every cut must retain at least two edges.

In particular, every 3-edge cut imposes the constraint
\\[
|M\\cap\\delta_G(X)|\\le 1. \\
]
This constraint is not restricted to nontrivial cuts, but the next endpoint observation is.

## Lemma 1 — nontrivial 3-edge cuts are endpoint-disjoint

Let \\(G\\) be a simple 3-vertex-connected cubic graph. If \\(X\\subset V(G)\\) satisfies \\( |X|,|V(G)\\setminus X|\\ge 3\\) and \\( |\\delta_G(X)|=3\\), then the three cut edges have pairwise distinct endpoints on each shore.

**Proof.** Suppose two cut edges share an endpoint on the (X)-side. Since there are only three cut edges, their endpoints on that side form a set (S) of at most two vertices. Every edge from (X\\setminus S) to (V(G)\\setminus X) would be a cut edge incident with a vertex of (X\\setminus S), contrary to the definition of (S). Hence deleting (S) separates the nonempty set (X\\setminus S) from the nonempty opposite shore, contradicting 3-vertex-connectivity. The other shore is symmetric. \\(\\square\\)

The size assumption is automatic for a nontrivial 3-edge cut in a simple cubic graph: a two-vertex shore has at least four boundary edges, while a one-vertex shore is the trivial star cut.

## Lemma 2 — crossing minimum cuts form a four-cycle of shores

Let (G) be 3-edge-connected, and let (X,Ysubset V(G)) be crossing sets: all four sets
\\[
A=X\\cap Y,\\quad B=X\\setminus Y,\\quad
C=Y\\setminus X,\\quad D=V(G)\\setminus(X\\cup Y)
\\]
are nonempty. Suppose \\( |\\delta(X)|=|\\delta(Y)|=3\\). Then
\\[
|\\delta(A)|=|\\delta(B)|=|\\delta(C)|=|\\delta(D)|=3,
\\]
and there are no edges between (A,D) or between (B,C).

**Proof.** Write (e(P,Q)) for the number of edges between disjoint vertex sets (P,Q). The cut identities are
\\[
|\\delta(X)|+|\\delta(Y)|
=e(A,C)+e(A,D)+e(B,C)+e(B,D)
+e(A,B)+e(C,D)+e(A,D)+e(B,C),
\\]
whereas
\\[
|\\delta(A)|+|\\delta(B)|+|\\delta(C)|+|\\delta(D)|
=2m,
\\]
with (m=e(A,B)+e(A,C)+e(A,D)+e(B,C)+e(B,D)+e(C,D)).
Every nonempty proper cut has size at least three, so the second display is at least 12 and (m\ge6). The first display is (6=m+e(A,D)+e(B,C)), hence (m\le6). Therefore (m=6), (e(A,D)=e(B,C)=0), and equality holds in all four lower bounds, proving the claim. \\(\\square\\)

For a 3-connected cubic graph, each of these four cuts is either a trivial singleton cut or a nontrivial endpoint-disjoint 3-cut by Lemma 1. When all four shores have size at least three, the four bundles of edges between (A,B,C,D) form a cycle (A-B-D-C-A), each bundle has size three, and every vertex is incident with at most one edge in each boundary bundle.

## Corollary — a joint matching-capacity constraint

Under Lemma 2, any 2-removable matching (M) satisfies
\\[
|M\\cap(E(A,B)\\cup E(A,C)\\cup E(B,D)\\cup E(C,D))|\\le2.
\\]
Indeed, each of the four 3-edge cuts around the quadrants contains at most one edge of (M), and each inter-quadrant edge is counted in exactly two of those four cut constraints. Summing the four inequalities gives twice the displayed cardinality at most four.

This is stronger than treating the two original crossing cuts independently: it couples the four surrounding 3-cuts and limits the total number of deleted edges in their four boundary bundles to two.

## Why this matters / next proof obligation

The usual minimum-cut family is not automatically laminar. Lemma 2 identifies the exact geometry of a crossing pair at value three: the four quadrants form a cycle, with opposite bundles absent. A decomposition or charging argument for Problem 5.2 should therefore handle both nested 3-cuts and these four-shore crossing configurations, rather than assuming a laminar 3-cut tree.

The corollary is only a local capacity constraint. It does not yet bound the number or total size of such configurations, does not control cuts of size at least four, and does not produce a matching of size \\( (1/3+\\varepsilon)n\\). No improvement to the paper's (n/3) bound is claimed.

## Reproducibility / classification

- Source-derived facts: definition of 2-removable; the (2/9) edge-marginal distribution and its expectation; subcubic bridgelessness criterion.
- New elementary deductions in this note: endpoint-disjointness of nontrivial 3-cuts in 3-connected cubic graphs; four-quadrant uncrossing identity; joint matching-capacity corollary.
- No computational evidence is used.
- No Lean formalization is claimed for the graph-theoretic lemmas.
- No complete solution or new verified original-problem count is claimed.
