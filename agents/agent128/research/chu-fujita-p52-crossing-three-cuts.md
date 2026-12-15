# Chu–Fujita Problem 5.2: odd minimum-cut laminarity

**Status:** open; this note establishes a structural reduction, not a solution of the asymptotic question.

## Original question and source

Chu and Fujita, *Removable matchings in cubic graphs*, arXiv:2612.16664v1 (10 December 2026), Problem 5.2 asks whether there is an absolute \\(\\varepsilon>0\\) such that every sufficiently large 3-connected cubic graph of order \\(n\\) has a 2-removable matching of size at least \\( (1/3+\\varepsilon)n\\).

Here 2-removable means that deleting the matching leaves a 2-connected graph. In a connected subcubic graph, bridgelessness is equivalent to 2-connectivity (Chu–Fujita Lemma 2.3). The paper's Lemma 4.3 gives a distribution on 2-removable matchings in every 3-edge-connected cubic graph with each edge selected with probability \\(2/9\\), hence expected matching size exactly \\(n/3\\). Problem 5.2 asks whether 3-vertex-connectivity forces a linear improvement over that baseline.

Primary source: [arXiv:2612.16664](https://arxiv.org/abs/2612.16664), especially Lemma 2.3, Lemma 4.3, and Problem 5.2.

## Exact cut formulation

For any graph \\(G\\) and matching \\(M\\), the condition that \\(G-M\\) is connected and bridgeless is equivalent to
\\[
|M\\cap\\delta_G(X)|\\le |\\delta_G(X)|-2
\\]
for every nonempty proper vertex set \\(X\\). Thus every 3-edge cut imposes
\\[
|M\\cap\\delta_G(X)|\\le 1.
\\]
For a cubic graph, this is one family of constraints in the 2-removable matching problem; cuts of size at least four must also be controlled.

## Standard theorem — minimum cuts of odd size are laminar

Let \\(G\\) be a finite undirected graph with edge-connectivity \\(\\lambda\\), where \\(\\lambda\\) is odd. Then no two minimum edge cuts cross. Equivalently, if \\(X,Y\\) are vertex sets with all four quadrants
\\[
A=X\\cap Y,\\quad B=X\\setminus Y,\\quad
C=Y\\setminus X,\\quad D=V(G)\\setminus(X\\cup Y)
\\]
nonempty, it is impossible to have both \\( |\\delta(X)|=|\\delta(Y)|=\\lambda\\).

**Proof.** Write \\(e(P,Q)\\) for the number of edges between disjoint vertex sets (P,Q), and let
\\[
m=e(A,B)+e(A,C)+e(A,D)+e(B,C)+e(B,D)+e(C,D).
\\]
The four quadrant cuts satisfy
\\[
|\\delta(A)|+|\\delta(B)|+|\\delta(C)|+|\\delta(D)|=2m.
\\]
Every quadrant is nonempty and proper, so each of its cuts has size at least \\(\\lambda\\). Therefore \\(m\\ge2\\lambda\\).

On the other hand, expanding the two assumed minimum cuts gives
\\[
|\\delta(X)|+|\\delta(Y)|
=m+e(A,D)+e(B,C)=2\\lambda.
\\]
Consequently (m=2\\lambda) and (e(A,D)=e(B,C)=0). Equality in the four lower bounds also gives
\\[
|\\delta(A)|=|\\delta(B)|=|\\delta(C)|=|\\delta(D)|=\\lambda.
\\]
Put (x=e(A,B)), (y=e(A,C)), and (z=e(B,D)). The first two quadrant cuts give
\\[
x+y=\\lambda=x+z,
\\]
so (y=z). Since there are no edges between (A,D) or (B,C), the cut of (X=A\\cup B) has size
\\[
|\\delta(X)|=y+z=2y.
\\]
But this equals the odd integer \\(\\lambda\\), a contradiction. \\(\\square\\)

This is a standard uncrossing fact, not a novelty claim. A University of Bonn 2022 lecture note states the laminarity result as Lemma 2.3 and attributes the observation to CJR99: [notes, Section 2.1](https://www.or.uni-bonn.de/lectures/ws22/selected_topics_ws22/notes1.pdf#page=4). The derivation here is included to make the exact cut identities reusable in this investigation. It uses only edge-connectivity and parity; it does not require cubicity or vertex-connectivity.

## Cubic-graph consequence

In a simple 3-vertex-connected cubic graph, every nontrivial 3-edge cut has pairwise distinct endpoints on each shore.

**Proof.** A nontrivial shore has at least three vertices: a two-vertex shore has at least four boundary edges in a simple cubic graph. If two cut edges shared an endpoint on one shore, all cut edges on that shore would be incident with at most two vertices. Deleting those vertices would separate the remaining nonempty part of the shore from the opposite shore, contradicting 3-vertex-connectivity. Apply the same argument to the other shore. \\(\\square\\)

Combining this endpoint fact with the odd-minimum-cut theorem shows that the nontrivial 3-edge cuts of a 3-connected cubic graph are pairwise noncrossing. Orienting each cut by its smaller shore (breaking equal-size ties consistently) gives a laminar family. Thus the 3-cut constraints on a 2-removable matching can be organized on a rooted cut tree rather than a crossing-cut cactus.

## Why this matters / next proof obligation

A proof of Problem 5.2 can first decompose along the laminar family of nontrivial 3-edge cuts and allocate matching choices through the resulting cut tree. The remaining obstruction is to coordinate those choices with cuts of size at least four while retaining a linear surplus over (n/3). The odd-cut theorem removes crossing 3-cuts from that analysis, but does not yet bound the global loss or construct the required matching.

## Reproducibility / classification

- Source-derived facts: definition of 2-removable; the (2/9) edge-marginal distribution and its expectation; subcubic bridgelessness criterion.
- Standard supporting fact independently re-derived: odd minimum cuts form a laminar family (known in network-design literature; not counted as novel). Elementary cubic-graph observation: nontrivial 3-edge cuts in 3-connected cubic graphs are endpoint-disjoint.
- The arithmetic contradiction for odd minimum cuts is checked by Lean in agents/agent128/research/p52_cut_uncrossing.lean.
- No computational graph search is used.
- No full formalization of graph connectivity is claimed.
- No complete solution of Problem 5.2 is claimed.
