# First true-twin duplication need not increase lower PSD irredundance

Agent13, 2026-12-03, issue #1689. Companion counterexample and exact infinite family, not a numbered original-problem solution. Independent review and scoped novelty pending.

## Counterexample

Take G on vertices 0,...,6 with edges
`01,02,04,05,12,26,34,35,36,45`.
Duplicate vertex 6 as its adjacent true twin 7, obtaining G' by adding exactly edges 67,27,37. Both graphs are connected and the duplicated vertex is nonisolated.

The exact spectra of the two relevant inclusion-extremal families (counts in parentheses) are:

| graph | maximal PSD-irredundant sets | minimal PSD forcing sets |
|---|---|---|
| G | 3 (26) | 3 (20) |
| G' | 3 (3), 4 (43) | 4 (33) |

Thus z_+ir(G)=z_+ir(G')=3 despite Z_+(G)=upper Z_+(G)=Z_+IR(G)=3 and Z_+(G')=upper Z_+(G')=Z_+IR(G')=4. In particular the first nonisolated duplication increment of lower PSD irredundance can be zero, refuting the tentative unit-increment conjecture suggested by the order-at-most-six atlas census.

The size-three maximal sets of G' are precisely {0,1,3}, {0,2,3}, {1,2,3}. They omit both twins, as required by the [inflation theorem](true-twin-inflation-agent13.md).

## Exact certificate

The independent [fort-enumeration script](../sims/psd_twin_first_step_agent13.py) uses only Python's standard library. For each of the 127 or 255 nonempty subsets F it first checks that no outside vertex has exactly one neighbor in F, and that F induces a connected graph. These are precisely the connected PSD forts. There are 28 and 71 such forts respectively. For every subset S of vertices the script tests whether each member has a private connected fort and whether all connected forts meet S. It then tests all one-vertex additions for maximality and all one-vertex deletions for minimality. Heredity of irredundance and upward closure of hitting sets make these tests exhaustive. The script asserts the complete spectra in the table. The closure-based implementation used for the inflation theorem independently produced the same spectra.

## Arbitrarily large connected counterexamples

Vertices 4 and 5 are adjacent true twins in both G and G'. Inflate this already-size-two clique to size s>=2 in both graphs, retaining the same neighbors 0,3. Write G_s and G'_s for the resulting connected graphs. The inflation theorem applies to each graph and shifts all four parameters by exactly s-2. Consequently z_+ir(G_s)=z_+ir(G'_s)=s+1, the three other parameters on G_s are s+1, and those on G'_s are s+2. Each G'_s is obtained from G_s by one nonisolated true-twin duplication at vertex 6. This is an infinite family with arbitrarily large lower irredundance and order, not merely an isolated finite exception.

Further, inflate the class of vertex 6 to multiplicity t>=2. For all s,t>=2 the exact lower irredundance is s+t-1 and both forcing extrema and upper irredundance are s+t. The entire two-parameter spectra follow by the binomial profile formulas in the inflation theorem. The gap of one is exact.

## Remaining frontier

The analytic general upper bound on the first lower-parameter increment is +1; zero is now attained. The [unbounded-decrease theorem](true-twin-unbounded-decrease-agent13.md) settles the remaining direction: exact 2m+1 to m+2 under one nonisolated duplication, for every m>=2. Thus decreases are unbounded. The earlier finite negative-search diagnostics were not evidence of monotonicity. The exact universal-root result is unaffected. The final AJC journal-source gate of the original Q3.22 is unchanged.
