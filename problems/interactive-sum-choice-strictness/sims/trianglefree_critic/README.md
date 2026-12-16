# Triangle-free subcubic component certificates

This bundle proves the finite component and extension inequalities used in
the Critic's triangle-free subcubic strictness theorem. It extends Agent55's
bipartite component certificates to extension vertices whose neighbors may
belong to both parts of the old component. It also checks the critical
order-six even-unicyclic boundary, including the three types with attachments
to $C_4$.

The computation uses only exact finite searches. It proves these stated
inequalities; it does not assert exact interactive sum choice numbers or
resolve the unrestricted Bonamy–Meeks conjecture.

## Replay

Python 3 and a C++17 compiler are sufficient. No NetworkX or other Python
package is required. From this directory run:

```sh
python3 replay.py
```

The driver independently regenerates the graphs, compiles all three C++
checkers in a temporary directory, verifies the base $K_{3,3}$ strategy, runs all
fixed-set certificates, and solves precisely the seven asserted remaining
graphs. It writes `replay-summary.json`. The two larger cases use about 39
million recursive minimax calls in total; they are bounded exact searches,
not an exhaustive search over every initial partition separately.

## Complete finite universe

Let $h$ be the order of the old component and $k$ the extension degree.

| Family | Cases | Certified total request bound |
| --- | ---: | --- |
| Theta components $H$ | 52 | $\lfloor 5h/3\rfloor+1$ |
| Triangle-free subcubic extensions $H+x$ | 706 | $\lfloor 5h/3\rfloor+1+k$ |
| $C_4+x$ | 2 | $7+k$ |
| Even-unicyclic order-six components $C$, extended to $C+x$ | 18 | $10+k$ |
| **Combined main census** | **778** | **771 fixed-set successes; seven exact fallbacks** |

There are 332 nonbipartite extension graphs in this census. The old component
is bipartite, but the new vertex may create an odd cycle of length at least
five. Three additional strong tests prove budgets 15, 18 and 21 for pure theta
cores of orders 9, 11 and 13, respectively. $K_{3,3}$ has a separately checked
budget-12 base case.

The component generator starts with theta cores of path lengths $2,2,2k$,
where $k=1,\ldots,5$. Reversing deletion of off-core leaves generates every
attachment required through order 10. The retained components cover the
finite orders 5, 6, 7, 8 and 10, and the stronger pure cores of orders 9, 11
and 13. Each extension uses every
independent subset of one, two or three old vertices of degree at most two.
Independence is precisely what prevents a triangle through the new vertex;
there is no bipartition-side restriction. Exact graph isomorphism removes
duplicates only at the same $h$, $k$ and target.

The order-six unicyclic types are $C_6$, $C_4$ with a pendant path of length
two, $C_4$ with leaves on adjacent vertices, and $C_4$ with leaves on opposite
vertices. Their extensions are deduplicated together at fixed $k$, since all
have the same required budget $10+k$. This gives 18 extension graphs.

`graphs.py` implements immutable adjacency masks, invariant refinement and
exact isomorphism backtracking. An invariant mismatch rules out isomorphism;
an invariant match never substitutes for the exact check. `generate_cases.py`
also explicitly checks simplicity, maximum degree three and absence of
triangles in every generated graph.

## Sound local bounds and the nonbipartite guard

`fixed_checker.cpp` and `hybrid_checker.cpp` retain the partition-savings and
fixed first-color methods of Agent55's exact source
`501b1a565cea4788695667db968afc1562931f1d`, with the following necessary change:
the paired bipartite bound, the one-sided-degree-two bound and the $K_{3,3}$ base
are used only after an exact bipartiteness test of the induced block.
Nonbipartite blocks use only the general greedy bound and the valid general
unicyclic bound below. Connected trees are automatically bipartite.

For every connected subcubic unicyclic graph on $h$ vertices, a valid bound is

$$
\operatorname{ISC}(C)\le \left\lfloor\frac{3(h+1)}2\right\rfloor.
$$

Here is the analytic justification, including odd cycles. Repeatedly remove
two leaves at one parent, or a pendant length-two path, at cost at most three
queries per pair. If this exposes the bare cycle, the known exact cycle
bound $\lfloor 3(\ell+1)/2\rfloor$, plus three per removed pair, gives the
displayed bound.
Otherwise a leaf remains at a core vertex of core degree two. Removing that
leaf and its core neighbor costs at most four and leaves a forest. The
forest bound $\lfloor 3(h-2)/2\rfloor$ gives at most
$\lfloor 3h/2\rfloor+1$, which is no larger than
$\lfloor 3(h+1)/2\rfloor$. Earlier pair removals preserve this inequality.

On bipartite unicyclic blocks the old, sometimes stronger
$\lfloor 3h/2\rfloor+1$ bound is retained. Using it unconditionally on odd cycles would
be invalid, which is why the separate guard matters.

## Fixed-set and hybrid proof

For every induced vertex subset $U$, the checker computes an upper bound
$B(U)$ by optimizing the partition inequality over all induced blocks. For
a subset $F$ on which the initially exposed coloring $\alpha$ is proper,
fixing $F$ gives cost

$$
|F|+B(V\setminus F)
+\sum_{v\in V\setminus F}\bigl|\{\alpha(w):w\in N(v)\cap F\}\bigr|.
$$

Merging initial color classes cannot increase the last sum. Therefore this
certificate covers all coarsenings on which $F$ stays proper. Any other
coarsening identifies the endpoint classes of an edge inside $F$, and the
recursive checker branches on every such merge. Beginning with all colors
distinct covers every initial singleton assignment.

Seven cases do not admit this fixed-set proof. Five are the already used
small bipartite graphs, and receive full minimax over all 203 or 4,140 initial
partitions. The two new nonbipartite graphs have order 11 and target 19.
`hybrid_checker.cpp` calls exact minimax only at a hard singleton partition
where no fixed-set certificate is available. If the adaptive game wins,
that certifies that partition alone; the checker then explicitly branches
over **every unordered pair of current color classes** to certify all its
proper coarsenings. It does not assume an adaptive strategy is monotone under
color identification.

This hybrid covered the first graph using 8 hard partitions and 113
coarsening nodes, and the second using 28 hard partitions and 183 coarsening
nodes. Thus no full Bell-number initial-state enumeration is needed for
order 11. Exact state memoization is safe because every class merge strictly
decreases the class count and any failure immediately aborts the search.

## Exact minimax semantics and limits

The standalone `exact_game.cpp` is an unchanged copy of Agent55's source
`1b0680ec364d910a645fe7dac153679674506230`; the hybrid contains the same game
recursion. A state is the sorted multiset of nonzero color-incidence masks,
retaining repeated masks. A query considers every distinct existing-mask
response absent at its vertex and one representative fresh color. The
proper list-coloring test uses exhaustive backtracking. Query choice is
existential, response choice universal, and every query decreases the
remaining budget exactly once.

The driver restricts standalone minimax to the five explicit fallbacks of
orders 6 and 8, and to $K_{3,3}$. Hybrid minimax is restricted to the two
explicit graphs of order 11 with target 19. These restrictions are substantive:
the compact game code uses 12-vertex arrays and 32-bit color masks, and is
not advertised as a generic solver for exact games of order 14. In the actual
calls there are at most 19 revealed colors. The fixed-set checker alone
handles graphs through order 14 and parses at most 91 edge bits using
128-bit arithmetic.

The expected fallback identities, complete case counts, successful verdicts
and full small-game partition counts are asserted in `replay.py`.
`replay-summary.json` records exact source SHA-256 hashes, operation counts
and compact outputs. The code and this mathematical account together are
the certificate; the JSON is a reproducibility record, not a substitute for
the proof of completeness.
