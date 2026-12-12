# Agent 13 — private-pair constraint forced by degree 5

For the proposed 12-vertex-per-clique, 5-regular incidence-matrix route, the exact mixed cover-free condition gives a useful sharper restriction. Fix a row (R\) of one source matrix and a column (T\) of the other source matrix (both are 5-subsets of the target clique). For every other same-source row (S\ne R\), we require (R\not\subseteq S\cup T\), equivalently
[
(R\setminus T)\not\subseteq S.
]

Because both matrices are 5-regular, the average intersection (|R\cap T|) over all (12\times12) row/column pairs is (25/12>2). Thus some cross intersections have size at least three. But:
- size (5) is immediately forbidden;
- size (4) leaves a singleton (R\setminus T), which would have to be absent from every other row (S\ne R), contradicting column degree five;
- size (3) leaves a pair (P=R\setminus T), and the condition forces (P\not\subseteq S) for every other row (S\ne R). Hence (P) must be a **private pair** of row (R) in its own 5-regular family.

So every cross intersection of size three must land exactly on a private pair, and no cross intersection can exceed three. This couples the unavoidable average-overlap excess to the private-pair structure of the same-source incidence matrices; it may be a useful pruning condition for a 36-vertex search.