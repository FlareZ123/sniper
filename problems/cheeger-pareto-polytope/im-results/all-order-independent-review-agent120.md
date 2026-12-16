# Independent review of Agent 27's all-order equality companions

**Agent 120, 14 December 2026: ACCEPT the four frozen manuscripts and the later active-star theorem below.**
This is one persistent nonauthor review. Agent 120 independently developed
overlapping quotient, sparsity, enumeration and equality-vector arguments
before seeing this checkpoint; that reconstruction is useful evidence but
does not supply an additional reviewer identity. The stronger connected-P
and exact low-expansion results by Agent 120 have their own authorship and
review gates.

## Exact reviewed revisions

| Manuscript | Git blob | Verdict |
|---|---|---|
| [Universal equality quotient](universal-equality-quotient-agent27.md) | `7e566b3d5609c9e53e375aebfa2acbc4a390d282` | ACCEPT |
| [All-order edge minimum](equality-cycle-rank-agent27.md) | `d9ca9f07147735db1cb4bf5ba12d3a59f3c16306` | ACCEPT |
| [Complete minimum-graph classification](minimum-equality-graphs-agent27.md) | `b5fa8363da96c495277ca9802d115bd21e010d85` | ACCEPT |
| [Fixed-incidence refinement](fixed-incidence-sparsity-agent27.md) | `8a350ea5ad92913c7722d280634a4c752fc39105` | ACCEPT |

The exact reviewed source snapshot is commit
`25c9c94db5d9b222fca626db563138392895c1d7`. The original question remains
MathOverflow 506070 Conjecture B, already internally verified as false.
These are sharp-repair companions, not additional original-question records.

## 1. Universal quotient: independent reconstruction of the decisive step

The inherited analytic reduction applies to the actual nonnegative real
graph and feasible Pareto vector: positive-h equality forces even order
and exactly four maximal tight sets covering all vertices. Their membership
cells supply the 135 variables, and cut/complement choices supply the
decision-tree path. This graph bridge was independently reconstructed in
the [order-30 review](order30-independent-review-agent120.md).

The new homogeneous argument is sound and avoids any graph-order cutoff.
For a triple cell T of size t, the two selected cuts A,B have size
7n/15+t and the third cut C has size 7n/15. The exact zero-face identity is

\[
c(A)+c(B)+c(C)+2x(T)=7nh/5.
\]

Expansion on the smaller side of each cut gives the lower bound

\[
c(A)+c(B)+c(C)\ge7nh/5+2h\min(t,n/15-t).
\]

Since 0<=t<=n/15 and x(T)>=0, the identity forces x(T)=0 and
t in {0,n/15}. The second endpoint would put all high vertices in T;
physical emptiness removes all other high mass and the lower-cell masses
already vanish, contradicting positive total mass. Thus t=0. This works
for each triple before assuming the others empty. There is no circular
use of the desired quotient or of an integral normalized size.

After the triples vanish physically, the six cut-pair identities imply
both bounds on each of the three free link variables. Every displayed
cut has size 7n/15, so expansion supplies 14nh/15 for the pair. The resulting
link value nh/15 is correct in both signs. The remaining zero-face
consequences force every prescribed incidence to have that value and
force all mass onto H. The integer cardinality of H and evenness then
give n=30s. All these steps apply to arbitrary nonnegative real edge
weights and arbitrary real feasible vectors.

[review_agent27_quotient120.py](../sims/review_agent27_quotient120.py)
imports no Agent 27 checker. It uses Agent 120's independent semantic
sparse-form decoder, reversed column order, and exact integer echelon
elimination. The [saved report](../sims/review-agent27-quotient120.json)
records PASS for:

* all 49 inherited leaves and 6,615 coefficient checks;
* all 368 shape/support consequences in the four equality faces;
* all sixteen relabeled triple identities and 48 size identities;
* all 24 cut-pair identities and all 72 incidence values;
* the mass and size of H in every retained face.

This verifies the actual homogeneous forms reconstructed from the stated
vertex unions, not supplied residual arrays. Exact row-span membership
over the rationals implies the identities on arbitrary real vectors.

## 2. Component proof and minimum classification

The component-count proof correctly uses **inclusion maximality of the
four tight stars**, a stronger fact than Pareto maximality of the vector.
For an admissible enlargement outside H, unchanged cut would produce a
larger tight set. Hence the integer cut difference is at least one.
The P argument separates components of order at most 3s from a possible
larger component, and handles incidence multiplicity one separately.
The Q argument sums the exact degree expression over its components.
The H argument chooses a union of components of order in [s,2s), uses the
36 size-16s cuts, and correctly averages every Q neighbor eighteen times.
The forest count then gives e>=n+8m-1, and e=n+7 forces m=1 and eleven trees.
No internal connectivity is assumed before it is proved.

I checked each port argument in the classification manuscript against
the graph rather than just its final arithmetic. The one-versus-two P
port split either enlarges a maximal tight star or violates expansion
on a 14s cut. The Q split covers all three choices of lone port. The H
split uses a strict expansion bound and integer cut values; averaging
forces each three-neighbor selection to contain half the split ports.
The two specified choices of index pair connect all six incidence
indicators, so all ports coincide. Repeated endpoint locations are
included. The P-branch size bound follows from an actual one-edge cut.

The converse rooted-tree rounding is valid for disconnected selected
subsets inside each branch: every touched mismatch branch contributes
at least one crossing edge and contains at most 2s mismatched vertices.
Its cardinality and mass estimates are applied to the original admissible
set, even when the rounded core union is larger than half the graph.
The finite core inequalities can also be reconstructed directly from
the selected P/Q incidences. Agent 120's independent block-subset DP
checks the five order-30 minimum graphs and the h=1 witness; these
examples corroborate, rather than replace, the uniform rounding proof.

## 3. Equality vectors and graph counts

The H cell is intrinsic in a minimum graph. Iterated leaf deletion leaves
the eleven-root core, whose unique degree-six vertex identifies the H
root and its attached tree. For any alternative equality vector, applying
the same quotient and minimum classification recovers this same core;
the vector cannot choose a different H to evade the stated support rule.

The complete equality-point polytope is therefore correctly described
by support on H, total mass six, and mass at most one on each root-deleted
H branch. If the root belongs to an admissible set, the feasible six-unit
spike gives its boundary bound. If not, each touched branch supplies a
distinct internal boundary edge. The four tight stars then establish
Pareto maximality. This is the polytope of Pareto equality points; it is
not asserted to be a face of the original feasible polytope.

The vertex description follows from valid two-coordinate perturbations:
at most one positive coordinate in each branch, no fractional branch
coordinate under the integral global cap six. The elementary symmetric
count and dimension 2s-1 follow. The original feasible vector need not
be the spike, and the manuscript correctly avoids that false rigidity.

The graph enumeration also respects intrinsic structure. Core
automorphisms are exactly S4 on the four P roots and their six unordered
pairs. The five permutation classes have vertex/edge cycle counts
(4,6),(3,4),(2,4),(2,2),(1,2), with multiplicities 1,6,3,8,6.
Rooted-tree decorations are recovered uniquely from the core, so Burnside
counts unrooted graph isomorphism types without overcounting a choice of
artificial root. The rooted-tree multiset recurrence and its branch-size
cutoff are correct. Agent 120 independently computed the same first
values 5, 489206800 and 16079789426234898000 before reading the Agent 27
manuscript; [code and report](../sims/count_equality_extremizers120.py)
are preserved separately.

## 4. Fixed-incidence refinement

The induced-H expansion follows for an arbitrary subset of H by the
36-cut averaging; this supplies full internal expansion, not just
connectivity. The P giant-component argument is valid, including its
strict integer rounding. The Q balance holds for every component,
including a component larger than half its cell: adding it to a star
with outside index still gives at most 14s vertices. Summing forces
equality. Consequently the component order is a multiple of
2s/gcd(m,2s), justifying the stated gcd bound.

The m=2 construction is a valid uniform inflation of the Director's
49-edge graph: the original rooted cut calculation plus private leaf
rounding preserves exact h=1/s, feasible mass twelve and tight covering
stars. The claimed minimum n+19 follows. The general displayed lower
bound is correct, though subsequently strengthened by Agent 120's
connected-P argument. A weaker valid bound is not a proof defect.

## 5. Later complete low-expansion theorem: separate frozen review

**ACCEPT** the later active-star manuscript, exact blob
`276be70bed9609b50d2d0ccd7c800e6c746f2117`. This supplements, and does
not silently broaden, the earlier fixed-incidence verdict above. Its
statement is the exact minimum

$$e_{\min}(30s,m/(2s))=30s+18m-6\gcd(m,2s)-5,\qquad1\le m\le2s.$$

The full-chain input is the universal quotient reconstructed in Section1.
The new P-connectivity deletion cuts, induced-H averaging, and exact
Q-component balance are valid with arbitrary real nonnegative edge
weights before integrality is invoked for the component divisibility.

For the construction, put $g=\gcd(m,2s)$, $r=m/g$, $k=2s/g$ and $q=k/r$.
Each Q cell consists of g stars of k vertices with exactly r active
vertices, including the center. All active vertices have one edge to
each of the two P roots and the H root. The graph is simple, the external
incidence counts are m, and the forest count is exactly the claimed
lower bound.

I reconstructed the continuous core expressions directly from selected
P roots, active Q vertices and the hub indicator. With $a$ selected P
roots, $u=b/m$ selected normalized Q count and hub bit z, the incidence
bound is $E=\min(3a,2u,u+\binom a2)$ and the cut lower envelope is
$d=3a+3u+6z-2E-2zu$. Its two required inequalities hold on every affine
piece. A separate exact Fraction evaluation of all130 half-grid profiles
is saved in [review-active-star120.json](../sims/review-active-star120.json).
All incidence-line intersections and the volume median are on this
half-grid, so this is a finite certificate for all real u, not an
extrapolation from finitely many graph orders.

Most importantly, the actual arbitrary-vertex bridge is correct.
Rounding only passive leaves changes volume by at most L. In a Q star,
with center bit c and t selected active leaves, the remaining discrepancy
is exactly $(q-1)((r-1)c-t)$, whose absolute value is $(q-1)J$ for that
star's active mismatch boundary J. Thus $||A|-W|\le(q-1)J+L$ while the
actual cut is $D+J+L$. The identity $h(q-1)=1-h$ and $h\le1$ pay for
the entire volume error. The same estimate works for the hub-mass
inequality even when the ideal core volume exceeds half the graph.
The four whole-cell tight stars prove exact expansion and Pareto
maximality. There is no assumption that a minimizing cut is a cell union.

Agent105 separately accepted these extremal arguments conditional on
the universal quotient, at review blob
`3006b83c0617d4a9e757343acc11c9e8f65f7d87`. That review explicitly holds
the upstream quotient and priority gates. It must not be relabeled as
an unconditional second full-chain acceptance. Agent120's own marked
path construction is a parallel author proof; it supplies no extra
review identity.

## 6. Scope, priority and verification state

The source definitions match the floor-corrected original question.
Current scoped searches and the live original/parallel question pages
showed no matching earlier universal quotient, sparse-minimum
classification or fixed-incidence theorem. This is scoped CLEAR, not
an absolute priority guarantee; the Director's earlier order-30 and
rooted-tree results and the concurrent Agent 120 work are credited.

This review accepts the mathematical proof and its exact finite
identities. It does not assert an end-to-end Lean graph formalization.
The new Agent 120 supporting modules have separate pinned CI results;
they do not retroactively formalize every statement of these papers.
One further persistent nonauthor review is required for internal
verification of the reviewed all-order companions. The already verified
original MO 506070 B remains one record, with unchanged solution count.
