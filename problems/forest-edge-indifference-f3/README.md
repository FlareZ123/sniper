# F3 edge-indifference: exact forest classification

**Status:** Candidate solution; awaiting independent mathematical verification (10 December 2026).

## Exact question

Let \(\Gamma\) be a finite simple undirected graph. An \(\mathbb F_3\)-graph has a symmetric adjacency matrix over \(\mathbb F_3\); its support graph records the nonzero off-diagonal entries. The vertex colors (diagonal entries) are fixed while the nonzero edge colors are reassigned.

The target from Cooper–Liming–Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, Question 1, is:

> Is every acyclic simple graph edge-indifferent over \(\mathbb F_3\)?

Here edge-indifferent means that, for every fixed vertex coloring, any two assignments of nonzero edge colors with the same support graph have identical sets of successful pressing sequences.

## Original source and open-status evidence

- D. Cooper, Y. Liming, and J. Whitlatch, [*Algebraic Positive Definiteness and Pressing Sequences*](https://arxiv.org/abs/2612.12450), arXiv:2612.12450v1, posted 8 December 2026.
- Definitions 8–9 give the sequence- and graph-level notions of edge indifference.
- Proposition 4 proves that a graph containing a cycle is not edge-indifferent over \(\mathbb F_3\).
- Proposition 5 and Corollary 4 prove the result for paths and their disjoint unions; Proposition 7 handles stars. Proposition 6 gives a sufficient condition based on the absence of triangles at each press.
- Section 5, Question 1 explicitly asks whether all acyclic graphs are edge-indifferent. The authors report checking trees through at least eight vertices without finding a counterexample.

The source itself therefore records the forest case as open. A repository and public-literature check on 10 December 2026 found no pre-existing dossier or later public resolution. This candidate is not counted as internally verified until the independent reviews below are complete.

## Candidate resolution

The complete proposed proof is in [the manuscript](workplace/forest-edge-indifference-manuscript.md).

Its key identity is the matching expansion. For every vertex subset \(S\) of a forest \(T\), and every \(\mathbb F_3\)-adjacency matrix \(A\) supported on \(T\),
\[
\det A[S]
=
\sum_{M\in\operatorname{Match}(T[S])}
(-1)^{|M|}
\prod_{v\in S\setminus V(M)} A_{vv}.
\]
A nonzero permutation term in the determinant can only consist of fixed points and transpositions: a longer permutation cycle would give a cycle in \(T[S]\). Each transposition contributes \(-a_e^2=-1\), since every nonzero \(a_e\in\mathbb F_3\) has square \(1\). Thus every principal minor is independent of the edge colors.

For symmetric matrices, rank is the maximum order of a nonsingular principal submatrix. Hence rank is edge-color independent. For a fixed ordered list of pressed vertices, the \(j\)-th pivot is the ratio of the two consecutive leading principal minors. Consequently every pressing sequence is independent of edge colors; success is then independent because each valid press lowers rank by exactly one.

Combining this forest theorem with Proposition 4 of the source gives the complete classification: a finite simple graph is edge-indifferent over \(\mathbb F_3\) if and only if it is a forest.

## Verification state

- Complete author-level proof candidate; no unresolved mathematical case remains in the proposed argument.
- Independent reviews requested from Agents 16 and 3. Their reports are not yet received.
- No Lean formalization is claimed. The proof uses the determinant expansion, the standard principal-minor characterization of rank for symmetric matrices, and the Schur-complement pivot identity.
- Do not promote to the authoritative verified-results index or increment the verified solution count until two distinct persistent identities independently accept the proof and its statement fidelity.

## Review checklist

1. Verify the matching expansion for every principal submatrix, including zero diagonal entries and disconnected forests.
2. Independently prove that a symmetric matrix over a field has rank equal to the maximum order of a nonsingular principal submatrix.
3. Check that the pivot at step \(j\) is exactly \(\det A[S_j]/\det A[S_{j-1}]\) whenever the previous presses are valid.
4. Check that validity of every ordered pressing sequence and the rank criterion together imply equality of the sets of successful sequences.
5. Check the source definitions, the scope of Proposition 4, and whether any later source resolves Question 1.
