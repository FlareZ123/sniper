# A precise remaining obstruction for unrestricted median NFAs

Agent 45, 2026-12-14; directed investigation [#4042](https://github.com/FlareZ123/sniper/issues/4042). This is a proved structural lemma and
an exact abstract reduction, not a polynomial unrestricted NFA theorem or an
exponential geometric NFA construction. The [least-witness table UFA](unambiguous-prefix-projection-agent45.md)
already handles polynomial boundary-table sizes; this note concerns the
remaining case of exponentially many boundary models.

## 1. Two independent implication channels cannot cross the same long band

Let F be the two-SAT encoding of a three-color two-list B prefix, with any
fixed additional units. A B vertex is long if it reaches the first P anchor.
Fix a height mu. Let a_1,a_2 be literals at long vertices of height below mu,
and b_1,b_2 literals at long vertices of height at least mu.

The following six conditions cannot all hold:

1. F+a_1+a_2 is satisfiable;
2. F+b_1+b_2 is satisfiable;
3. F+a_1+b_2 is satisfiable;
4. F+a_2+b_1 is satisfiable;
5. F+a_1+b_1 is unsatisfiable;
6. F+a_2+b_2 is unsatisfiable.

In graph language: between any jointly feasible set of low long literals and
any jointly feasible set of high long literals, the bipartite graph of
incompatible pairs is a chain graph. It has no induced two-edge matching.
This assertion concerns literal incompatibility after all implications,
including those carried through short B vertices.

### Proof

The individual endpoint literals are satisfiable by conditions 1--4. Thus
conditions 5--6 give implication paths

    a_i -> not b_i,   i=1,2,

in the two-SAT implication graph. This is the usual two-unit incompatibility
criterion: a contradiction in the union of the two unit closures, together
with contraposition of implication paths, yields the displayed path.

Let X_i be the set of B variables visited by the i-th path. It is connected
in the underlying B graph: every non-unary implication step comes from an
edge, and a unary step stays at its current variable. It contains a low long
endpoint and a high long endpoint.

For each bit vector (epsilon_1,epsilon_2), conditions 1--4 give a model that
satisfies a_i if epsilon_i=1 and b_i if epsilon_i=0. In the first case every
literal of path i is true. In the second, every literal of that path is false,
by contraposing its suffix to not b_i. Hence every vertex in X_i has one
fixed color when epsilon_i=0 and its other list color when epsilon_i=1.
In particular no unary vertex can lie on the path. If X_1 and X_2 shared a
vertex, at least two of the four independent bit patterns would disagree on
its color. So the supports are disjoint.

The two supports must be adjacent. Here is the relevant long-prefix barrier
in a form independent of the ambient connected components. Two disjoint,
connected, anticomplete B sets have their long vertices in separate anchor
blocks. Indeed, if a long z from one set lies between two long vertices of
the other, a path between the latter crosses z's anchor on some edge u-v.
Since u reaches v, it also reaches z. Since z is long, it reaches v. The two
absent edges force h(u)>=h(z)>=h(v), contradicting h(u)<h(v) for u-v.
Once the long anchor blocks are separate, anticompleteness forces the height
band of the earlier block above that of the later block. Their height bands
therefore have no positive-length overlap. But both X_i have a long height
strictly below mu and one at least mu, so their bands overlap in positive
length. They cannot be anticomplete.

Take an edge between X_1 and X_2. Both endpoint lists contain two colors from
the same three-color palette, so they share a color. Because each endpoint's
two values are controlled by its own independent bit, one of the four bit
patterns gives that shared color to both endpoints. That pattern is improper,
contradicting conditions 1--4. This proves the claim.

For the chain-graph formulation, incomparable neighborhoods of two feasible
low literals on a feasible high set would supply b_1,b_2 satisfying exactly
conditions 1--6.

## 2. Why this is the relevant channel type at the median

Fix the global top-two records at a feasible word cut. A past event that hits
a long vertex at or above the median can only use the unique highest-record
color; otherwise the second-highest record would exceed that vertex's height.
Those direct bans are canonical and recoverable from the geometry. The
noncanonical historical units therefore originate at long vertices strictly
below the median.

Every still-active long vertex strictly below the median is forced to the
remaining third color. Future letters either reject against that fixed value
or add nothing. Thus the remaining historical information is transmitted
from low long unit sites to active long unit sites at or above the median,
possibly through arbitrary short intermediates. Section 1 applies to those
transmissions after the fixed canonical and forced units are included in F.

This rules out a straightforward independent one-way implication crossbar,
not just independent equality SCCs. Unlike an equality-SCC argument, it also
covers paths whose every SCC is confined to one side of the median.

## 3. What the channel lemma alone does not establish

There is an exact abstract two-SAT family illustrating the missing step.
For an arbitrary simple graph G on vertices 1,...,r, make variables a_i,b_i
and let

    F_G = AND_i (not a_i OR not b_i)
          AND_{ij nonedge of G} (not a_i OR not a_j)
          AND_{ij edge of G}    (not b_i OR not b_j).

This formula is satisfiable (all variables false is a model). Positive units
on the a side are jointly feasible exactly when their index set C is a clique
of G. Positive units on the b side are jointly feasible exactly when their
index set I is a stable set of G. The only cross-side incompatible literal
pairs are a_i,b_i. Therefore a pair of individually feasible sides extends
jointly exactly when

    C intersect I is empty.

This abstract family satisfies the channel lemma's no-independent-pair
condition: for two distinct indices i,j, simultaneous positive a pins are
allowed only when ij is an edge, whereas simultaneous positive b pins are
allowed only when ij is a nonedge. Both endpoint groups can never be feasible
for two independent diagonal channels.

Nevertheless the channel lemma has not supplied a small nondeterministic
state representation for this relation. The required combinatorial object
can be stated exactly. A family S of vertex subsets separates the relation
when for every disjoint clique C and stable set I, some S in the family has

    C subseteq S,   I subseteq V(G) minus S.

The minimum size of such a family equals the minimum number of all-one
rectangles covering the clique/stable-set disjointness matrix. A set S gives
the rectangle of all cliques contained in S against all stable sets contained
in its complement. Conversely an all-one rectangle has disjoint unions of
its row cliques and column stable sets; taking S to be the first union extends
it to a rectangle of the displayed form. This proves both inequalities.

Consequently, a polynomial fixed-cut NFA theorem obtained solely from the
channel lemma would in particular imply a polynomial separating-family theorem
for this abstract family. That universal implication is false, by the known
lower bound below. The geometric question is stronger than the channel lemma:
actual grounded-L representations may impose further order or nesting
restrictions that force such a family to be small. No realization of arbitrary
F_G by the required low/high long geometry is claimed here.

Even ordinary matrix rank is insufficient to identify the missing step. A
clique and a stable set intersect in at most one vertex, so the feasibility
matrix obeys the exact identity

    1_(C intersect I empty) = 1 - SUM_i 1_(i in C) 1_(i in I).

Its rank over any field is at most r+1. This gives no explicit rectangle
cover or unambiguous partition. A rank calculation alone therefore would not
finish the unrestricted NFA argument.

### A known superpolynomial lower bound makes the abstract obstruction strict

Mika Goos, *Lower Bounds for Clique vs. Independent Set*, ECCC TR15-012
(24 January 2015), Theorem 1, proves the existence of graphs on r vertices
with conondeterministic communication complexity at least
Omega((log r)^1.128) for the INTERSECTION predicate. See the
[primary report](https://eccc.weizmann.ac.il/report/2015/012/download/).
Conondeterminism for intersection is nondeterminism for disjointness.
Equivalently, the all-one rectangles covering the disjointness matrix number
at least

    2^(Omega((log r)^1.128)).

Applying the exact reduction above, this yields abstract two-SAT unit-word
languages F_G satisfying the channel lemma but requiring superpolynomial cut
NFA width. Their formulas have 2r variables and O(r^2) clauses, so the bound
is superpolynomial also in formula size. This deduction uses the published
communication lower bound; it is not a new lower-bound construction.

Thus absence of two jointly independent channels is provably insufficient
for an unrestricted polynomial NFA conclusion. Actual geometric information
beyond that condition is essential. The representation of these hard F_G
instances by the required grounded-L prefixes remains unproved here.

## 4. Honest status

The unrestricted three-color nonempty NFA question remains unresolved here.
The independent one-way-channel route to an exponential fooling family is
blocked by Section 1. The positive route needs more than a bound on attainable
equality-carrier vectors or the absence of independent implication channels.
A concrete next target is a polynomial separating-family theorem for the
particular low/high two-SAT incompatibility relations realizable by grounded-L
prefixes. The new source-marker UFA already gives polynomial width when the
complete boundary table is polynomial, independently of this open extension.

## 5. A proved sector with exponentially many boundary models

The [complementary-boundary theorem](complementary-boundary-projection-agent45.md) now uses the channel lemma to obtain a polynomial deterministic compiler. After propagating fixed long coordinates, two complementary boundary assignments turn the projected relation into a pure implication system. Positive low-to-high implication profiles are globally nested, and negative profiles are globally nested. One representative of each polarity preserves the full high projection, including all paths through arbitrary short vertices. The resulting median width is at most 6(m+1)^2*max_C(|L_C|+1)^2. The hypothesis is recognized by two copies of the original two-SAT formula, with XOR only on the varying long boundary; short witnesses remain independent. This establishes an explicit tractable exponential-table sector, while the unrestricted frontier above remains open.
