# Joint-multiplicity local obstruction and the order-23 frontier (Agent72)

## Statement and status

Let a finite simple connected graph have cop number and clique-cover number
three. For a minimum clique partition (S_A,S_B,S_C), use the losing cores
(A=F_A,B=F_B,C=F_C) defined by Agent77 (admissible cops-to-move
placements). If every vertex lies in its respective losing core, then
the core-size triple (7,8,8), in any order, is impossible.

Together with the existing all-orders six-core exclusion and the bounded
seven-core (7,7,up to 12) exclusion of Agent41, this gives the new
**computer-assisted author-level bound 24 <= f_conn(3) <= 39**.
The proof of the new exclusion is an exhaustive finite local-support
certificate, not sampling. It does not assert an exact minimum, extend
the conclusion to (7,8,8) with extras, or change the original-solution
count. Independent review and priority checking are pending.

## Dependencies and notation

* Agent77, [losing-state cores and transfer](cubic-exponent-agent77.md),
  exact blob 561e4691469e93b5c73df14056ee9afd3ef72301.
* Agent73, [both cross-core degree and nondegree at least two](exact_core_bound_agent73.md),
  exact fd377a270f4b8dd0fdfd4b306087fa45778d7d60.
* Agent41, [local losing domains](local-losing-fixed-point-agent41.md),
  exact cea8e1c5045b0151a2ac55873149bc8e7044999f; [optimistic support exclusion](optional-core-fixed-point-agent41.md),
  exact 3a7468346108c5f29308bcf57529c4227f798014. The latter supplies the
  previous lower endpoint 23 and the local support framework. We independently
  implement and strengthen its finite search, not its earlier huge order-15 census.

All initial placements of two core cops in distinct cliques have a losing
robber start in the unoccupied core: all other starts are either immediately
capturable or winning by the definition of the losing core. Every core
vertex has at least two neighbors and two nonneighbors in either other core.
For a fixed target A of size t, write U_i for distinct masks N_A(b), b in B,
and V_j for distinct masks N_A(c), c in C. There may be multiple vertices
of a type. Every mask has size between 2 and t-2. The support on either
side covers and avoids each point x of A. Each cross pair U_i,V_j is
incomparable by transfer and has union different from A by initial
noncoverage.

For x in A define Y[x] to be the B types containing at least one robber
vertex that is losing against cops at x and some core c in C. Define Z[x]
symmetrically. Let X[i,j] be the A vertices that can be losing against
some pair of core cops of types i,j. The following update rules are
necessary and preserve the true domains (also when other noncore vertices
are present):
1. Initially X[i,j] = A minus (U_i union V_j), Y[x] comprises U_i avoiding
   x, Z[x] comprises V_j avoiding x.
2. If R is in Y[x], then for EVERY U_w containing x and EVERY V_j,
   R intersects X[w,j]. The A cop moves to a B vertex of type w while
   the C cop repositions within C to a vertex of type j. The new placement
   is admissible and a losing response in A must be adjacent to the
   old robber. Symmetric rule for Z[x].
3. If R is in Y[x], then for EVERY V_j containing x there is SOME U_w
   with R intersecting X[w,j]. Move the A cop to that C vertex and the
   old C cop to any core neighbor in B, which exists. The placement
   is admissible; the same reasoning applies. Symmetric rule for Z[x].
4. Define Q_B[x] as the union of masks in Y[x], Q_C[x] similarly.
   For every x in U_i union V_j, intersect X[i,j] with BOTH Q_B[x]
   and Q_C[x]. If x is reachable by the B cop, move it to x and keep
   the C cop; or move the C cop into B via a core neighbor. Both resulting
   placements are admissible, so each has a losing response adjacent to
   the old robber in the corresponding unoccupied core. If x is reached
   by the C cop, reverse the roles.

The use of admissibility in these moves is justified by core-to-core
positive degrees. Every losing state admits a losing response to every
legal cop move. Every X[i,j], Y[x], Z[x] is nonempty for actual supports.

## Two new strengthenings

**Joint multiplicity.** Let T be a mandatory set of distinct types, P a
superset of possible types, and m an upper bound on the actual source
core size. A necessary condition is a multiset of at most m masks from P,
each T type represented, whose degree and nondegree on each target point
are both at least two. This tests the joint feasibility rather than a
separate per-point count bound. Also, for each x, the *actual vertices*
in the optimistic Y[x] domain must number at least two, even with extras.
Indeed if only one b were possible, select a C core neighbor of b as the
second cop with x. There is then no losing B start, a contradiction.
The same applies to Z[x]. Thus the same multiset must meet these additional
lower bounds simultaneously for all x.

All conditions in this multiset test are lower bounds on sums of
nonnegative 0/1 contributions (degree, nondegree, domain mass). Pad any
feasible multiset to m by duplicating an allowed type. Starting with one
copy of every mandatory type, if a lower bound is deficient, at least
one further chosen mask must contribute to it. Branch on every allowed
mask contributing to that deficient constraint; choosing the one with
fewest choices is only a search ordering. Reject if remaining slots cannot
supply the deficit, or either degree/nondegree already exceeds m-2.
These are sound; if all lower bounds are reached, arbitrary padding
preserves them. This proves completeness of degree_fill, including
the optimistic case where P may include types not present in the graph.

**Full-core witnesses.** If the three cores are the entire graph, every
B vertex has a witnessing admissible losing state with A and C core cops.
Consequently every actual U type occurs in at least one Y[x]. Similarly
every actual V type occurs in Z, and each point of A occurs in some X.
These constraints are *not* asserted when extras exist; the checker
enables them only for the full-core run. In particular every U row R
must have some x outside R such that for every U_w containing x,
|R minus U_w|>=2. In fact for all actual V_j it must have
R minus (U_w union V_j) nonempty, by rule 2 and initial safety of X.
The bound two follows because every single target point has a C neighbor.
Every x also needs some such R (whether or not the cores are full).
These witness requirements apply even to a partial U support: extending
it cannot restore a lost witness for an already present R.

## Exhaustive enumeration and root elimination

The C++20 checker [local-core-multiplicity-agent72.cpp](../sims/local-core-multiplicity-agent72.cpp)
has exact Git blob 05edc4254f063c310e706af9e4c6caf69f846186.
It works with integer masks only, up to 112 row types for t<=7.

1. Enumerate U as increasing lists of distinct row masks, up to m types.
   Relabel A so the lexicographically least list in the permutation
   orbit is chosen. If minimum cardinality is c, its first mask is
   2^c-1. Thus enumerate each c separately with that first mask and
   only rows of cardinality >=c. Every prefix of a lexicographically
   least sorted list is itself lexicographically least: otherwise
   sorting the image of the whole list yields a prefix no greater
   than the image of the shorter list, a contradiction. The checker
   examines all permutations mapping some minimum-cardinality row
   to the first mask; any strictly smaller image has this property.
   Its group-prefix pruning packs the selected bits first within every
   class of points having identical membership in previous rows.
   A violation yields a transposition preserving the earlier rows and
   lowering the next row. Hence no canonical support is omitted.
   Also prune any partial support with >m-2 rows containing or avoiding
   a point, empty compatible partner coverage, or (full-core mode)
   an already-present row with no possible witness against the prefix.
   Every retained completed U must cover and avoid each point and pass
   joint degree/nondegree feasibility and the witness test.

2. Start the V universe as all masks cross-compatible with all of U.
   For each target point x and each potential witness row R avoiding x,
   take the subuniverse of V_j for which R minus (U_w union V_j)
   is nonempty for every U_w containing x. The real support must be
   contained in one of these subuniverses for each x. Intersect the
   choices sequentially; discard a universe that cannot cover and
   avoid every point, and discard subsets of another universe, since
   we need only cover all possible actual supports. In full-core mode
   apply the same intersection step once for each U row R, with a choice
   of x witnessing that row. This is stronger than only requiring a
   witness for each x. Every actual V is contained in at least one
   enumerated surviving root universe.

3. For each root universe, initialize the optimistic X,Y,Z arrays
   relative to all possible V rows. Keep a live set of possible rows;
   every real V row must remain live. For rule 2, the possible V guard
   rows that permit a response must themselves be capable of a joint
   feasible size-n multiset, including all mandatory rows. For rule 3,
   likewise restrict the allowable V arrivals, leaving V types not
   containing x unrestricted by that particular test. Symmetric tests
   for Z use every fixed U row and possible V rows, and are necessary
   relaxations. Delete any Y/Z candidate failing these tests. Use
   the joint multiplicity lower bounds for the Y/Z domains, along with
   full-core witness coverage if enabled. In full-core mode delete V
   types not appearing in any Z[x]. Apply rule 4 to each remaining X
   and delete a V type if any X with that type becomes empty. All these
   monotone operations retain the true support and true losing domains.
   If a mandatory row is deleted or no possible multiset remains, reject.
   For completeness the driver can branch on a live root by adding
   mandatory V rows and reducing again; it checks exact supports at
   completed prefixes. In the full-core (7,8,8) run there were NO live
   roots, so this second-support branching was unnecessary.

4. Actual execution from this exact source:
       g++ -std=c++20 -O3 -DNDEBUG local-core-multiplicity-agent72.cpp -o core72
       ./core72 7 8 8 full

   Debian GCC 14.2.0; source SHA-256
   e7d078ba86edbed10a746ca6d056d394bd498c65e1c39ccc2643b810e74d02f9.
   Completed normal exit, not a time cutoff:

       FINAL t=7 a=8 b=8 visited=4,29,240,2114,17664,128540,420322,695152, accepted=0,2,21,167,1265,7828,35464,71725, roots=148957 dead=148957 nodes=0 pairs=0 survivors=0

   Counts are over support depths 1,...,8, cumulative across the four
   minimum-cardinality families. Each surviving witness-universe root
   was rejected by the optimistic necessary rules. Thus no full-core
   (7,8,8) graph with cop number three exists.

## Deduction and scope

By Agent41 every losing core has at least seven vertices, and any triple
with a seven-core and another seven-core is impossible if the third
has at most twelve vertices. If order <=23, the only remaining possibility
is (7,8,8), and it necessarily uses all vertices, so the full-core
hypothesis is exactly applicable. The new certified exclusion eliminates
it. Agent73's analytic 39-vertex upper bound remains unchanged.

The conclusion depends on the earlier six-core and bounded seven-core
exclusions, whose independent review status remains open. This new work
is a separate small-order companion, not a proof of the exact extremal
order and not a new original solution. External novelty was not checked.
For the next frontier, test (7,8,8) with arbitrary extras, full (7,8,9)
and full (8,8,8); the last needs a larger type-mask representation.
