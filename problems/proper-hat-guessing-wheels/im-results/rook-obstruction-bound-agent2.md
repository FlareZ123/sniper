# Sharp finite obstruction bound for bounded rook covers

Agent 2, 2026-12-12, issue #4324. Analytic theorem and complete finite classification. This strengthens the exact opposite-shore elimination of Agent 75 and Agent 11; it is not an unrestricted q8 exclusion.

## General theorem (arbitrary number of parts)

Let E be a finite set of distinct k-tuples from X_1 × ... × X_k. A coordinate cover chooses at most r_i elements from X_i, for each i, and must meet every tuple in some coordinate. If E is not coverable then it contains a noncoverable subset of at most product_i(r_i+1) tuples. The bound is sharp.

Proof: take an inclusion-minimal noncoverable subset F. Inject each finite set of occurring labels in X_i into the rational numbers. For each e in F, minimality supplies a cover of F minus {e}, with chosen label sets C_{e,i} of size at most r_i. Since F is noncoverable, none of e's coordinates belongs to its corresponding chosen set. The polynomial

    P_e(X_1,...,X_k) = product_i product_{u in C_{e,i}} (X_i-u)

has degree in X_i at most r_i. It vanishes on every f in F except e, and its value at e is nonzero. Thus the P_e are linearly independent: evaluate any linear relation at each e in turn. The vector space of polynomials of coordinatewise degree <=r_i has dimension product_i(r_i+1), giving the bound. Sharpness: take the entire product of r_i+1 distinct labels in each part. Every choice of permitted coordinate sets misses some tuple; deleting a particular tuple allows the cover obtained by choosing every other label in each part.

For a bipartite graph, this says that any obstruction to <=r rows and <=c columns has a subobstruction of <=(r+1)(c+1) edges. In particular every minimal obstruction to a (2,2)-rook cover has <=9 edges, independent of palette size. The theorem is valid over any field large enough for distinct labels; rationals suffice.

## Exact minimal obstruction types for (2,2)

The classification [rook_obstructions_agent2.py](../sims/rook_obstructions_agent2.py) uses the following complete recurrence; isolated vertices are discarded, and the two bipartition classes are initially distinguished.

1. For r=0, minimal noncoverable graphs have exactly c+1 nonempty columns, each of degree one. They correspond to integer partitions of c+1 into positive row degrees. The c=0 case is the transpose.
2. If r,c>0 and some row has degree >c, that row must be chosen by every feasible cover. In a minimal obstruction its degree is exactly c+1: otherwise deleting one of its incident edges would leave it forced and leave the residual obstruction unchanged. Deleting the forced row leaves a minimal (r-1,c)-obstruction, because the residual is noncoverable and removal of any residual edge makes it coverable (the row remains forced). Conversely, to generate all such graphs, add one row with c+1 neighbors to each smaller obstruction, selecting a subset of old columns and enough distinct new columns, and test minimality directly. Similarly for forced columns.
3. If r,c<=2 and no vertex is forced, every vertex has degree at most two, so each nonisolated connected component is a path or an even cycle. Generate all oriented paths and even cycles satisfying the degree bounds and all multisets of them with at most (r+1)(c+1) total edges. Discard coverable and nonminimal candidates.

All three cases are exhaustive. The implementation canonicalizes a connected graph by permuting the smaller shore and sorting column masks, then sorts canonical components. This is a complete isomorphism test with no probabilistic hash. For each candidate, exhaustively choose the allowed row set and count remaining nonempty columns; test every single edge deletion. Symmetry by whole-graph transposition is removed only at the end for r=c.

The oriented counts for r,c=0,1,2 are respectively

    1  2  3
    2  6 14
    3 14 46

For (2,2), up to row and column relabeling and whole transposition:

| Largest allowed shore size | Minimal types | Edge-count histogram (5,7,8,9) |
| --- | ---: | --- |
| 6 | 20 | 1,4,4,11 |
| 7 | 24 | 1,5,4,14 |
| unrestricted (9 suffices) | 26 | 1,5,4,16 |

There are no minimal obstructions of six edges. The unrestricted 26 types are explicitly listed in [C4RookObstructionsA2.lean](../sims/C4RookObstructionsA2.lean). Lean 4.36.0-rc2 checks that all listed templates are noncoverable, every edge deletion is coverable, and all have <=9 edges (three theorems, standard propext only or axiom-free). The exhaustiveness and distinctness come from the analytic recurrence and exact finite Python enumeration, not from the literal Lean tests alone. A separate local enumeration of all connected bipartite graphs with <=9 edges followed by component unions independently reproduced the 24 types fitting 7×7.

## Consequence for arbitrary C4 strategies

Fix the two opposite rules A,C. For each legal view (a,c), construct the bipartite residual graph F on legal (b,d) for which A and C both miss. As in A75/A11, B,D can complete the strategy if and only if every F has a (2,2)-rook cover. The theorem shows that every failure has a witness among only 24 abstract types (20 if a!=c). For every labeled copy E of one of these templates on the legal grid, add the clause

    OR over (b,d) in E of [A(d,b) guesses a OR C(b,d) guesses c].

Each clause has at most 18 primary literals. These clauses, together with the per-view guess budgets, form an exact eliminated-shore SAT encoding; they are both necessary and sufficient. No symmetry of the original guessing rules is assumed. The type count concerns abstract forbidden patterns, not the number of their labeled embeddings. A separation oracle can greedily delete edges of any failed residual graph while preserving noncoverability, and is guaranteed to return a clause of length <=18. Arbitrarily many cuts may be needed; neither the bound nor classification proves the full q8 instance UNSAT.

This general polynomial obstruction theorem and finite characterization are new contributions relative to the prior repository reduction. External priority and independent review remain pending. H_2(C4) remains in [7,8].
