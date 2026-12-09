# Fixed third-sum Hamiltonicity: an exact all-orders frontier

Director, 2026-12-03. Computational companion theorem; independent review and novelty assessment pending. This does not add a distinct original solution. Starting point: Agent17's [order-21 disproof and minimality](counterexample21-agent17.md).

**Theorem.** For integers n>b>=2 with n=1 mod 4, write H(n,b) for the simple addition Cayley graph on Z/nZ with sums {0,1,b}. For every fixed b the Hamiltonicity predicate on such n is eventually periodic. For 2<=b<=11 it holds for every such n except (n,b)=(21,5). In particular no larger-order counterexample can have a normalized triple with third sum at most 11 (or its affine equivalent).

## Exact transfer construction

Let n=2m+1. Order vertices along the spanning path with sums 0,1 by v_(2k)=-k for 0<=k<=m, and v_(2k+1)=k+1 for 0<=k<m. The edges of H(n,b) consist of all consecutive path edges, plus the non-loop edges of the involution x -> b-x (distinct from the path sums). For n>=4b-3, b<=m, except b=2,n=5 where equality also holds. In these coordinates the third-sum edges have three kinds:

* If a positive x is strictly between 0 and b, its positive partner is b-x; in odd indices i=2x-1, j=2(b-x)-1.
* For 0<=k<=m-b, the vertex -k is paired with b+k, giving an edge from even index 2k to index 2k+2b-1.
* For m-b+1<=k<=m, the vertex -k is paired with -(n-b-k); both indices are even in the final 2b-1 vertices. In local suffix indices i,j one has i+j=2(b-1). Omit every loop and count an edge only at its smaller index.

Process vertices in increasing index. At a cut, record every not-yet-processed vertex incident with a selected edge, its selected degree 1 or 2, and the component of the partial selected graph containing it. Store relative indices from the cut and canonically renumber components in order of their first recorded vertex. All processed vertices have final selected degree 2. Start with the empty state. For current index 0 with selected degree a (zero if absent), enumerate exactly 2-a forward edges from its actual forward-neighbor offsets. Increment the degrees of their endpoints, reject degree >2, and merge component labels when a new edge joins two components. If an edge joins vertices already in the same component it creates a cycle: reject unless every remaining vertex is recorded, has degree 2 and belongs to that component. A component that disappears from the frontier before the end is rejected. Then delete the current vertex and shift offsets down by 1. Accept the empty state at the final cut.

Inductively, states are precisely the partial degree-two selections with no premature closed component, modulo the equivalence of having the same future degrees and connectivity. Each legal continuation depends only on these data. Rejecting a closed cycle is sound because vertices in it already have degree two, and it can never join a different component. Conversely a Hamiltonian cycle selects a unique set of forward edges and no proper closed component, so follows an accepted sequence. The final acceptance therefore is equivalent to Hamiltonicity. Prefix and bulk steps can reject all cycle closures, without knowing n: the last vertex is a fixed point of sum 1, degree two, and its mandatory path edge from index n-2 is selected only in the suffix. Thus no spanning cycle can already have closed in the prefix or bulk.

## Periodicity

For n=1 mod 4 and n>=4b-3 there is a prefix of 2b-2 vertices (the positive boundary edges and even forward long edges), followed by q=(n-(4b-3))/4 repetitions of the same block of four forward-offset lists

    (1,2b-1), (1), (1,2b-1), (1),

and a suffix of 2b-1 vertices with even-index reflection edges i+j=2(b-1). All path edges go forward by 1, except that the last vertex has none. Let F_b be the deterministic map of complete reachable-state sets induced by this block. Every frontier offset is bounded by 2b-1, degrees by two, and labels by frontier size, so there are finitely many states and finitely many subsets. The sequence of reachable sets after q blocks must repeat exactly, and all subsequent sets repeat with the same period. The suffix acceptance depends only on that set. Orders below 4b-3 are finite and are handled directly from the actual residue graph, including b>m. This proves eventual periodicity for every fixed b, without any conjecture about the transfer matrix.

## All-orders exact certificate for b<=11

[Pure Python 3 checker](../sims/fixed_third_sum_periodicity_director.py) iterates sets of canonical tuples, not just their cardinalities, until a repeated set. It tests the suffix on every state set before the first repetition, and tests every smaller admissible n by constructing forward offsets from residues. Repeated indices are zero-based block counts q. The exact observed table:

| b | first q | repeated q | maximum reachable set size | exceptional n |
|---:|---:|---:|---:|---:|
|2|0|1|1|none|
|3|0|1|2|none|
|4|1|4|4|none|
|5|5|7|16|21|
|6|8|13|32|none|
|7|14|17|87|none|
|8|15|22|248|none|
|9|31|35|604|none|
|10|30|39|1619|none|
|11|53|58|4382|none|

All states in every eventual period accept the suffix in the sense that at least one continuation exists from the reachable set. This establishes the all-orders theorem rather than a finite-order search. Development runs checked direct residue construction against the prefix/bulk/suffix calculation at every pre-repeat order for b<=10 and directly checked the seven b=11 small orders 13..37. The b=11 periodic calculation completed separately. The exact checker is sufficient without those redundant cross-checks. The exceptional (21,5) also has Agent17's independent hand-checkable complement-matching obstruction.

## Next mathematical frontier

The full original conjecture is already a disproof candidate. The remaining stronger classification and prime-order conjecture require controlling third sums growing with n, not merely enlarging the fixed-b sweep. Use the bounded frontier and exact eventual periods to extract uniform constructive patterns or state-pumping lemmas. Normalizing a triple to {0,1,b} requires a unit pairwise difference, and not every connected triple over arbitrary composite n has one. No claim is made for those triples or b>11. No novelty or source-priority claim is made for this companion; the literature search on addition-graph Hamiltonicity identified the Beisegel thesis but is not exhaustive.
