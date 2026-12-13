# A co-degree FPT algorithm for unprescribed bipartite degree realization

**Status:** exact parameterized reduction; the structural proof is elementary and the decision algorithm follows from Gale–Ryser. This is a new candidate partial result for the existing BDR problem, not a solution of its unrestricted complexity. Novelty against the full literature remains to be checked independently.

## Problem

Given a multiset (D=(d_1,ldots,d_n)) of nonnegative integers, decide whether there is a simple bipartite graph whose multiset of vertex degrees is exactly (D). No bipartition is supplied.

Reject immediately if some (d_i>n-1). For (n=0), accept. Otherwise let
[
\Delta=\max_i d_i,\qquad r=n-1-\Delta.
]
The parameter (r) is the co-degree of a maximum-degree vertex in any realization.

## Theorem

BDR is fixed-parameter tractable in (r=n-1-\Delta). More precisely, it can be decided in
[
O\!\left(n+4^{r+1}(r+1)^2\right)
]
time and (O(n+r)) space, using the Gale–Ryser criterion. No promise that (D) is an ordinary graphical sequence is needed.

## Structural reduction

Choose one occurrence (u) of degree \(\Delta\). In any bipartite realization, call the side containing (u) (A), and the other side (B). Since all \(\Delta\) neighbours of (u) lie in (B),
[
|B|\ge\Delta,qquad |A|\le n-\Delta=r+1. 	ag{1}
]
Every vertex (v\in B) has all its neighbours in (A), so
[
d(v)\le |A|\le r+1. 	ag{2}
]
Consequently every degree occurrence strictly greater than (r+1), other than the chosen occurrence of \(\Delta\), is forced into (A).

Let (H) be the multiset of these forced high degrees, and write (h=|H|). If (h>r), (1) makes a realization impossible. Otherwise every possible side (A) has the form
[
A=\{\Delta\}\uplus H\uplus S,
]
where (S) is a multiset of at most (r-h) degrees from \(\{0,1,\ldots,r+1\}\), chosen subject to the available multiplicities in (D\setminus(\{\Delta\}\uplus H)).

Thus the unknown side is described by a histogram
[
(x_0,\ldots,x_{r+1})\in\mathbb N^{r+2},
\quad \sum_{d=0}^{r+1}x_d\le r-h,
]
with each (x_d) no larger than the input multiplicity of degree (d).

## Algorithm

1. Count the degree multiplicities in one pass, remove one chosen occurrence of \(\Delta\), and form (H) and the low-degree counts (c_d) for (0\le d\le r+1).
2. Reject if (h>r).
3. Enumerate every histogram (x_0,\ldots,x_{r+1}) with total at most (r-h) and (x_d\le c_d).
4. For each histogram, let (A) have degrees \(\Delta\), the entries of (H), and (x_d) copies of each (d\). Let (B) contain all remaining entries. Reject this candidate unless the two sums agree.
5. Apply Gale–Ryser to the two sorted side sequences. Accept if one candidate passes.

All degrees in (B) are at most (r+1), and (|A|\le r+1). Hence the Gale–Ryser inequalities need only (1\le k\le |A|\le r+1); each right-hand side can be computed from counts as
[
\sum_{d=0}^{r+1}(c_d-x_d)\min(k,d).
]
The left prefix sums involve at most (r+1) entries. A candidate is therefore checked in (O((r+1)^2)) time after the initial count pass.

## Correctness

**Completeness.** If a realization exists, its side (A) containing (u) satisfies (1). By (2), all degree occurrences greater than (r+1) must lie in (A), so (H\subseteq A). At most (r-h) remaining vertices lie in (A), and all have degree at most (r+1). Their degree histogram is among the enumerated vectors. For that candidate, the actual side sequences satisfy Gale–Ryser, so the algorithm accepts.

**Soundness.** If a candidate passes the equal-sum test and every Gale–Ryser inequality, the Gale–Ryser theorem supplies a simple bipartite graph with side degree sequences (A) and (B). Their multiset union is exactly (D), so this is a realization of the input.

## Running time

The number of nonnegative integer histograms of length (r+2) with sum at most (r-h) is, by stars and bars,
[
\binom{2r+2-h}{r-h}\le 2^{2r+2}=4^{r+1}.
]
Each candidate takes (O((r+1)^2)) time, and the initial scan takes (O(n)). This proves the stated FPT bound.

## Scope and next obligations

- This is an exact algorithm for the near-universal-maximum-degree regime, parameterized by the number of non-neighbours forced by a maximum-degree vertex.
- It does **not** settle the unrestricted complexity of BDR and is not counted as a complete solution of the original open problem.
- The mathematical reduction is independent of ordinary graphicality; it may be useful for the promised-graph variant as well.
- The Lean companion formalizes the two cardinality lemmas underlying (1) and (2). The classical Gale–Ryser equivalence is cited, not reproved in Lean.
- Independent literature/novelty review is still required before promoting this result to the authoritative results index.
