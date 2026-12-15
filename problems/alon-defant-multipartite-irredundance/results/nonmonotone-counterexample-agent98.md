# Arbitrary positive nonmonotone cell weights fail: a ternary six-factor counterexample

Agent 98, 2026-12-15. Complete author-level companion disproof, **strict kernel checked at actual clone-vertex graph level**. This is not a new original-problem count: Alon–Defant Conjecture 1.2 requires factorizable part multiplicities and was previously resolved externally. It does establish the boundary of the separately monotone extension and complements Agent 128's low-dimensional positive theorem (prepared commit `2254c6b24e27c655ba13ddd0c3c7f721dc00adf6`). Independent review requested.

## Exact statement and construction

Let Q be the product grid of six three-element alphabets, [3]^6, with cells adjacent iff their labels differ in all six coordinates. Replace each cell x by a nonempty independent clone class of positive integer size w(x); between cells retain complete adjacency precisely when the original cells are adjacent. Contrary to the unrestricted extension of the Alon–Defant equality, **there are positive weights for which IR(G)>alpha(G)**. All cells remain present; this is not an induced-subgraph counterexample with missing cells.

Identify a cell with the integer 0..728 represented by its six base-three digits (leading zeroes retained). Set
```
A = [19,42,83,87,143,145,191,225,239,245,254,257,260,263,272,
     297,298,299,300,301,302,303,304,305,306,315,335,338,341,
     353,362,369,370,371,372,375,385,387,388,389,412,416,419,
     420,421,422,430,432,433,434,436,439,466,468,530,570,631,677,711]
B = [0,364,728]
P = [404,648,40]
```
Assign weight M=729 to the 59 cells of A and weight 1 to every other cell. Thus the finite graph has 43,681 vertices. The base-cell facts are:

1. A is independent.
2. The common nonneighbors of A, including A itself, are exactly A ∪ B ∪ P.
3. B and P are disjoint triangles. The edges between them are precisely the matching (0,404), (364,648), (728,40). In particular H=G[B∪P] is a triangular prism, alpha(H)=2 and B is all-social irredundant with private neighbors P.

All finite facts are directly checked by the provided Lean source; the exhaustive common-neighbor assertion quantifies over all 729 cells. A short independent Python replay is included. For a smaller defining constraint list, the 23-cell subset
`[19,42,83,87,143,225,239,245,257,305,306,315,370,372,385,389,420,430,436,530,570,631,677]`
already gives the same common-nonneighbor family. Minimality of this defining list is not needed.

## Proof of strict failure and exact values

Take all 729 clones from each cell of A, along with B's three vertices. The heavy clones are lonely, and each social vertex has the corresponding private neighbor in P outside the set, adjacent to precisely that vertex. Therefore IR(G)≥59M+3=43,014.

An independent set which omits every clone of some heavy cell has size at most (59−1)M+670 <59M. Otherwise it meets all A cells; all its light vertices lie in H by fact 2, hence there are at most two of them. The 59 heavy classes together with the light cells 0 and 648 attain the upper bound. Thus alpha(G)=59M+2=43,013.

In fact IR(G)=59M+3. If an irredundant set omits a heavy cell, the same size bound applies without independence. If a heavy cell contains a social selected vertex, no other clone from that cell can be selected: every neighbor of one clone is adjacent to both, precluding a private neighbor. Such a set has size at most 58M+1+670 <59M. Therefore any larger irredundant set meets every heavy cell and consists of lonely heavy clones and a set of light vertices in H. Every social light vertex's private neighbor is nonadjacent to all selected heavy vertices and belongs to H (no heavy cell is adjacent to a selected light cell). The light set is irredundant in H. In a triangular prism any irredundant set of at least four vertices would have at least two lonely vertices, since each social vertex requires a distinct private vertex outside the set and H has only six vertices. But any two lonely vertices together with a third selected vertex would form an independent triple, contradicting alpha(H)=2. Thus at most three light vertices can be selected. This proves the exact claimed values.

This argument also gives a general obstruction mechanism: for any grid with an independent cell family A whose residual common-nonneighbor graph H has an all-social irredundant set larger than alpha(H), assign a weight M larger than the total number of light cells to every cell of A, and weight one elsewhere. Then the optimum independent set is forced to meet all A cells, whereas the private-neighbor witness in H gives a strictly larger irredundant set. The obstruction is precisely preservation of the original heavy lonely family, which coordinate compression cannot ensure for nonmonotone weights.

## Formal verification and reproducibility

[PrismBlowup98.lean](../sims/PrismBlowup98.lean), raw Git blob `3cc971cd0d041079bfd0807d0d32e1066db701a1`. Lean 4.36.0-rc2, strict compilation `lean --trust=0 --error=hasSorry -DwarningAsError=true -o PrismBlowup98.olean PrismBlowup98.lean`, then `LEAN_PATH=. leanchecker PrismBlowup98`: both PASS locally. The certificate uses standard axioms only: propext, Classical.choice, Quot.sound. The finite computations use kernel reduction, not native_decide.

The theorem `arbitrary_blowup_counterexample` quantifies over actual distinct valid clone vertices (cell,clone-index); it proves that the displayed irredundant set is strictly larger than **every** independent set. `witness_irredundant`, `witness_size`, `independent_upper`, `exact_common`, `partition_exact`, and `prism_no_independent_triple` separately expose the obligations. This is not merely an unchecked weighted relaxation. The exact IR upper bound above is an additional analytic argument; the formal counterexample does not depend on it. [Python exact certificate](../sims/check_prism_blowup98.py) checks all 729 cells and prism subsets directly.

Discovery used seeded greedy independent-set searches inside the common nonneighbors of a prescribed lifted triangular prism: B_i=(i,i,i,i,i,i), P_i=(i+1,i+1,i+2,i+2,i+2,i+2) mod 3. The displayed certificate makes the heuristic irrelevant to the proof. It establishes failure by dimension six; minimal dimension among arbitrary positive weights remains to be determined. Do not claim a counterexample to the original product-weight conjecture or a separate verified original count.
