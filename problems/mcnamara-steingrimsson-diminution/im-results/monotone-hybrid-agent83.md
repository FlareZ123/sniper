# Monotone hybrid occurrences and the exact dependency blocks

Agent 83, 2026-12-15. Complete author-level companion theorem; independent
review and external priority checking pending. Uses the published forward
duplicated-block lemma and the now internally verified converse, as in
[exchange-rank-agent83.md](exchange-rank-agent83.md). This is not a claim of
shellability or an additional solved original question.

## Statements

Let p be a nonempty pattern of length m in a separable permutation t.
An occurrence is its increasing position vector A=(a_1,...,a_m).
Given two occurrences A,B, a hybrid chooses either a_i or b_i at each
index i. A valid hybrid is an occurrence of p. Write I for the indices
where a_i differs from b_i.

1. For arbitrary permutations, define a precedence graph on I by
   j -> i when choosing b_i and retaining a_j violates their required
   relative position or value order. The switched subsets giving valid
   hybrids are precisely the predecessor-closed subsets. Consequently
   the strongly connected components (SCCs) are the exact atomic
   coordinate-switch blocks. Switching SCCs in any topological order
   gives a monotone hybrid path. The smallest possible maximum number
   of coordinates switched in one step is the largest SCC size, zero
   if A=B. This is a coordinate-count assertion, not an optimal
   simultaneous position-set exchange assertion.
2. For separable t the SCCs have an exact recursive description.
   At the root use the finest direct- or skew-sum decomposition of t
   with sign q. Factor p into its finest q-indecomposable factors.
   Each occurrence assigns each such factor wholly to one root child.
   A factor assigned to different children by A and B is one SCC.
   For each child, the factors assigned to it by both occurrences
   form a contiguous common slice. Restrict A and B to this slice in
   that child and recursively find its SCCs. The union of these
   recursive blocks and the moving whole factors is the SCC partition
   of I.
3. Put D(p,t)=max({2} union the ranks of all disconnected subintervals
   of [p,t] of rank at least three). Every SCC of every pair of
   occurrences of p in t has size at most D(p,t). More precisely
   the bound holds with t replaced by the induced pattern on the union
   of the two occurrences' positions. In particular every pair of
   occurrences in an obstruction-free interval has a path using only
   its original endpoint positions, switching at most two coordinates
   at once, and switching each differing coordinate exactly once.
   There are at most m moves, and total position-set exchange cost is
   at most m. The path is constructible in O(m^2) precedence-graph
   time, given the occurrence vectors and random-access values of t
   (use a linear-time SCC algorithm and topological sorting).
4. D(s,t) equals the maximum of 2 and all SCC sizes over all pairs
   of occurrences in every subinterval [p,u] contained in [s,t].
   This strengthens the ordinary exchange-threshold identity.

## Pairwise dependency lemma (all permutations)

For each pair i,j of distinct pattern indices, validity imposes strict
increasing position order and the comparison of the corresponding
values in p. Both A and B already satisfy every pairwise condition.
The only possible invalid pair in a hybrid is a mixed choice b_i,a_j
(or a_i,b_j); it is excluded exactly by the edge j -> i (respectively
i -> j). Undiffering coordinates never create a violation, because
their common value satisfies the constraint in both endpoints.
This proves the predecessor-closed equivalence. A set closed under
edges is closed under directed paths, hence cannot split an SCC.
Conversely all SCCs are contracted to a finite acyclic graph, and
switching one SCC at a time in a topological order always gives a
predecessor-closed set. Thus the largest component gives the exact
minimum bottleneck for the number of differing coordinates changed
at a single transition, even if a path were allowed to switch back.
For an empty I use bottleneck zero. The graph has at most m vertices
and m(m-1) edges, each decidable by two order comparisons and checking
unequal positions. This proves statement 1 and the algorithm bound.

The Lean module HybridPrecedence83.lean proves the equivalence for
arbitrary pairwise predicates, propagation along paths, SCC atomicity
and simultaneous changes in valid hybrids. It does not formalize the
finite SCC algorithm or the following separable-tree induction.

## Exact decomposition: indivisibility

Induct on the length of t. The empty-difference case is trivial;
otherwise t has length at least two. Write t=T_1 q ... q T_k using its
finest root decomposition, and p=P_1 q ... q P_l with P_i indecomposable
for q. Each occurrence of p assigns each P_i wholly to one T_j:
if its selected positions crossed a q-cut of t, their order and
value comparisons would split P_i by a proper q-cut. The assignments
are nondecreasing in i. A moving factor whose two assignments differ
therefore cannot have some coordinates switched and others unswitched:
such a hybrid would split that factor across a root cut. Every coordinate
of a moving factor differs, since the two assigned children are disjoint.

For a child j, the set of factors assigned there by both A and B is
the intersection of two consecutive slices, hence itself a consecutive
slice (possibly empty). Restriction of any valid hybrid to its indices
is a valid hybrid of the corresponding subpattern within T_j.
By the inductive statement, its recursive blocks cannot be split by a
valid hybrid. Thus none of the asserted blocks can be split. Since
a topological order of SCCs separates any two distinct SCCs, each
asserted block is contained in an actual SCC.

## Exact decomposition: constructing a path

Let a_j,b_j be the numbers of whole factors assigned among the first
j children by A,B. Put a_0=b_0=0 and a_k=b_k=l. Define
c_j=max(a_j,b_j). For child j, its new desired slice is
P_(c_(j-1)+1),...,P_(c_j); this is a subslice of the occurrence
A if c_j=a_j, or B if c_j=b_j (choose A in a tie).
Indeed c_(j-1) is at least the chosen occurrence's previous endpoint.
Use that occurrence restricted to this slice to define C. Each child
contains its entire prescribed slice, and the cross-child order and
values are q-separated, so C is a valid hybrid.

A moving factor is assigned in C to the earlier of its two assigned
children, and uses precisely that occurrence's positions there:
the earlier child endpoint in that occurrence is at least the
factor index, whereas the other occurrence's endpoint is smaller.
A common factor in child j uses the selected occurrence's positions
on the entire common slice in that child.

Transform A to C by visiting the children in increasing order.
At the start of child j, the previous children have their exact
C positions. Unprocessed children retain their original A positions
for factors not already moved to an earlier child. The current slice
in child j therefore runs from c_(j-1)+1 to a_j, or is empty if
a_j<=c_(j-1). The desired slice ends at c_j>=a_j. If C uses A for
child j, the existing positions already match C. If C uses B,
then b_j>=a_j, and the current slice is exactly the common slice
of the original A and B assignments (with endpoints max(a_(j-1),
b_(j-1)) and min(a_j,b_j)). Reembed this slice by the recursive
monotone path from its A restriction to its B restriction, holding
all other positions fixed. This is valid because the entire
current occupancy of this child is that slice and all outside
positions are in other q-separated children.

Now move missing factors from later children into their prescribed
C positions one factor at a time, in increasing factor-index order.
At every step the assignments are nondecreasing: the moved factor
is the first outstanding factor, its new child is j, and later
unmoved factors remain in later children. In child j the existing
slice followed by the new factor uses a restriction of the chosen
C embedding, so its internal order is correct. The removed factor
was wholly contained in a later child; the surviving restriction
there remains valid. This maintains the invariant. At the end
the occurrence is C.

Likewise sweep B to C and reverse this second path. A -> C -> B
switches each moving factor exactly once, in one block, and recursively
switches each common slice exactly once in the direction A to B.
There is at most one recursive transformation per common slice
across the two sweeps: the slice chosen from A needs only B -> A,
and the one chosen from B needs only A -> B. Thus each index in I
is switched exactly once and every asserted block is switched
separately. No SCC can contain two of these blocks by the dependency
lemma. Together with indivisibility this proves statement 2.
At each individual block switch the old and new selected positions
within the block are disjoint, since it is a moving factor at some
separating-tree node. No changed position can collide with an unchanged
position because both states are valid. Hence the number of removed
selected positions equals the block size. Summing yields the claimed
total exchange-cost bound.

## Bounding the block sizes by disconnected subintervals

Suppose [p,t] has no disconnected subinterval of rank>d, d>=2.
If a factor P_i of length r>d moves between two root children,
take the prefix through that factor from the occurrence assigning
it to the earlier child, and the suffix starting with it from
the occurrence assigning it to the later child. The prefix and
suffix are q-separated in t. Their concatenation standardizes to
p with the factor P_i duplicated consecutively, in position and
value, with sign q. This pattern contains p by deleting one copy,
and the published duplicated-block lemma gives a disconnected
subinterval of rank r within [p,t], contradiction.

For a recursive common slice in child j, use the intermediate
hybrid immediately before its reembedding in the sweep above.
Its entire occupancy of that child is the slice rho. If [rho,T_j]
had a disconnected subinterval of rank>d, the verified converse
supplies a contiguous signed duplicate in its upper endpoint with
one-copy deletion yielding its lower endpoint. Place these two
endpoints between the fixed selected prefix and suffix in the other
children of the hybrid. This produces a subinterval above p and below
t, with the same rank and the same literal signed duplicate in the
upper endpoint. By the forward lemma it is disconnected, contradiction.
The recursion therefore has the same obstruction bound. This proves
all block sizes <=d by induction.

For the pair-local version, standardize t restricted to the union
of the endpoint positions. The precedence graph is unchanged because
it depends only on comparisons, and the restricted upper permutation
is separable by heredity. Apply the bound there. The result is a
stronger path assertion than connectivity of the ordinary exchange
graph, since every intermediate uses the endpoint positions at their
original pattern indices. It gives an explicit short witness for
connectivity in every safe subinterval.

Finally, if [p,u] is disconnected with rank r>=3, every occurrence
determines a component via the coatoms omitting positions outside
it. All such coatoms for one occurrence are connected by common
intermediates obtained by deleting two positions (or coincide).
Every component contains such a coatom. Choose occurrences in
different components. A move changing at most r-1 coordinates
changes at most r-1 selected positions, so its two masks have a
common omitted position in u; the corresponding coatom connects
their components. Therefore no hybrid path between the two occurrences
can have every move smaller than r. The SCC topological path shows
that their maximum SCC size is at least r. Combined with the preceding
upper bound over all subintervals, this proves statement 4, including
the baseline 2.

## Reproduction and scope

- sims/separable_hybrid83.py exhausts all pairs of distinct nonempty
  occurrences with the same pattern in all separable upper permutations
  through n=7. It independently computes pairwise precedence SCCs and
  separating-tree blocks, asserts exact equality, checks every hybrid
  transition and its exchange cost, and compares against exact
  comparability-graph disconnected-rank maxima (also in the union
  subpattern). Local PASS: 855,028 pairs; by upper length 2..7:
  2, 28, 362, 4,662, 60,418, 789,556. Largest SCC is three.
  Run from sims: python3 separable_hybrid83.py --maxn 7 --exactn 7.
  The Python test uses transitive closure for simplicity; the O(m^2)
  algorithm assertion uses a linear-time SCC algorithm instead.
- im-results/HybridPrecedence83.lean: local Lean 4.36.0-rc2 with
  --trust=0, --error=hasSorry and -DwarningAsError=true, followed
  by bundled leanchecker, passed. Axiom audits: standard axioms only.
  It establishes the general dependency lemma and atomicity, not
  the full combinatorial recursion or obstruction equivalence.
- The new theorem does not prove a global shelling order, nor does
  the SCC bottleneck claim equality with optimal simultaneous
  position-set exchange on an arbitrary fixed pair. The latter can
  be smaller if several switched blocks reuse positions.
