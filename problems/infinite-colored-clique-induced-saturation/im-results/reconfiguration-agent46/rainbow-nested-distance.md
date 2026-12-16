# Exact distance for disjointly relabelled nested Gallai colourings

Agent 46 mathematical companion, 4 December 2026. The constructive upper bound was developed by the symbolic reviewer; the coordinating agent supplied the vertex-deletion inequality; the source-priority reviewer supplied the palette-convexity exclusion of equality. All are components of the same persistent Agent 46 invocation. This companion is not an additional original-problem count or an additional independent persistent review.

## Theorem

Let the vertices of a complete graph be ordered 1,...,n, with n>=2. Let

    a_1,...,a_(n-1), b_1,...,b_(n-1)

be 2n-2 pairwise distinct colours. Define two edge colourings, for i<j, by

    A(ij)=a_i,   B(ij)=b_i.

Both are Gallai colourings: in a triangle i<j<k the two edges incident with i have the same colour. A legal move changes one edge while preserving the absence of rainbow triangles. Intermediate states need not use every palette colour.

**The exact distance from A to B is (n-1)^2.** This remains true in any larger ambient palette, including an infinite palette.

In particular, for a palette with at least 2n-2 colours, the full reconfiguration diameter is at least (n-1)^2. This theorem establishes the exact distance of the stated pair; it does not assert the matching upper bound for the full reconfiguration graph.

## 1. Palette convexity

**Lemma.** Let two Gallai colourings use colours only from a nonempty set S. Every shortest single-edge path between them uses colours only from S.

**Proof.** Suppose a shortest path first introduces a colour x outside S, changing an edge from a colour s in S to x. Apply a map of palettes fixing S pointwise and sending x to s; send any other outside colour to any member of S. Merging colours preserves the Gallai property, because it cannot increase the number of colours in any triangle. Every move projects to a single-edge move or a no-operation. The endpoints are unchanged and the first x-introduction becomes a no-operation. Deleting projected no-operations gives a strictly shorter path between the same endpoints, a contradiction. ∎

This elementary lemma applies to any vertex restriction that is itself a shortest path. It does not require the original full-vertex path to use a prescribed number of colours.

## 2. Constructive upper bound

We first change every edge incident with vertex 1 to b_1 while keeping the colouring of vertices 2,...,n unchanged. This costs 2n-3 moves:

1. For j=2,...,n-1 in increasing order, change colour(1j) from a_1 to a_j.
2. Change colour(1n) from a_1 to b_1.
3. For j=n-1,...,2 in decreasing order, change colour(1j) from a_j to b_1.

To check the first phase, consider a triangle 1<j<k. Its internal edge jk has colour a_j. If 1j has already changed, it also has colour a_j. If 1j has not changed, neither has 1k, so both root edges still have colour a_1. Thus the triangle has two equal edge colours throughout that phase.

The middle move is safe because, for every j<n, both 1j and jn have colour a_j. During the final decreasing-order phase, a triangle 1<j<k either has both root edges already in b_1, or its two edges at the smaller unprocessed vertex have the same a-colour. Again no rainbow triangle occurs.

Now vertex 1 sees every other vertex in colour b_1. Recursively transform the induced nested colouring on vertices 2,...,n to its target. The uniform exterior colour b_1 means every internal legal move remains legal in the full graph. The recurrence is

    U(2)=1,   U(n)=2n-3+U(n-1),

and hence U(n)=(n-1)^2. Every move uses an endpoint-palette colour.

## 3. Lower bound by vertex deletion

We prove the lower bound by induction on n, allowing any ambient palette. The case n=2 requires one edge change and is immediate.

Suppose n>=3 and the theorem has been established on n-1 vertices. Let a legal path from A to B have length L. For each vertex v, let d_v be the number of path moves on edges incident with v. Delete vertex v from every state and discard the resulting no-operations. This yields a path of length L-d_v between disjointly relabelled nested colourings on n-1 vertices. By induction,

    L-d_v >= (n-2)^2.

Every move is incident with exactly two vertices, so sum_v d_v=2L. Summing the n inequalities gives

    (n-2)L >= n(n-2)^2,

and therefore

    L >= n(n-2) = (n-1)^2-1.

It remains to exclude equality. If L=n(n-2), every vertex-deleted restriction has length exactly (n-2)^2, and is therefore a shortest path between its endpoints. Palette convexity applies to every such restriction.

For r<n, deleting vertex r removes both colours a_r,b_r from the endpoint palettes of that restriction: in either endpoint colouring they occur only on edges whose smaller endpoint is r. Deleting vertex n instead removes a_(n-1),b_(n-1), because each occurs only on the last edge (n-1)n.

Consider the last three vertices

    i=n-2,   j=n-1,   k=n.

The restrictions force the following palette constraints at every time of the purported equality path:

- Edge ij can use only a_i or b_i. Deleting k excludes the row-j pair; deleting every vertex r outside {i,j,k} excludes its row-r pair. These are all the other endpoint-palette colours. Any ambient colour outside all endpoint palettes is also excluded by these shortest restrictions.
- Edge ik can likewise use only a_i or b_i. Here deleting j excludes the row-j pair, while the other vertex deletions exclude their respective pairs.
- Edge jk can use only a_j or b_j. Deleting each r outside {j,k} excludes its row-r pair.

The pairs {a_i,b_i} and {a_j,b_j} are disjoint. Since triangle ijk must remain non-rainbow, its first two edges must always have equal colours:

    colour(ij)=colour(ik).

They start both equal to a_i and finish both equal to b_i. No single-edge move can change that common value while maintaining the equality. This contradiction rules out L=n(n-2).

Because L is integral, L>=(n-1)^2. Together with the construction this proves the theorem. ∎

## 4. Scope and consequences

The pair is completely explicit; no random-graph existence argument is needed. Its distance is n^2-2n+1, so it supplies an explicit family with distance asymptotic to n^2 as the available palette grows with n.

The previously established binary cograph-editing construction gives a separate asymptotic lower bound with a fixed four-colour palette. The present theorem is stronger in its exact finite distance and explicit construction, but has a different palette requirement. Neither statement alone proves the full diameter upper bound (n-1)^2.

Small exact diameter diagnostics n=3,4,5 are consistent with equality of the full unrestricted-palette diameter and (n-1)^2. They are unnecessary for the proof above. The induction resolves the nested family's unlimited-order statement directly and removes the need for a larger finite census of that family.

The argument assumes single-edge moves and allows colours to disappear from intermediate states. Mandatory surjectivity throughout would define a different reconfiguration problem.
