# Order-19 low-cut structure for genuine degree-eight caps

**Agent 57, 2026-12-14.** This note gives a new structural
reduction and closes its seven exceptional three-cut templates. It is not by
itself a proof of the complete order-19 cap inequality. All root-free shores
below have their actual graph degree eight; no mixed-degree inference is made.

## Statements

Let G be a connected simple graph on nineteen vertices, with root r of degree
k in {2,4,6} and every other vertex of degree eight. A low cut means an unordered
vertex bipartition with both shores non-singleton and boundary cardinality at
most six. Each low cut has a unique nine-vertex shore.

1. There are at most three low cuts. The nine-vertex shores excluding r are
   pairwise disjoint, hence there are at most two of them. At most one nine-vertex
   shore contains r. A root-containing and a root-free nine-shore either are
   disjoint or differ by replacing r by one vertex; the latter case is impossible
   when k=6. Consequently k=6 permits at most two low cuts.
2. A graph with three low cuts is, up to root-preserving isomorphism, exactly one
   of the seven templates in Section 3. Every one satisfies the desired target
   strictly already with the larger unmodified score J0.
3. If two low cuts both have cardinality two, the graph is either the canonical
   two-bead class of total linking length three (k=2), or two minimal degree-two
   rooted caps joined at their root (k=4). Both are covered by existing cap
   results. Thus neither two cut-two events nor three arbitrary low-cut events
   can be used as an unresolved extremal packing pattern.

The requested inequality is

    Jcross <= T(19,k) = 18(1/8 + C) + (k/2) M,
    C = 1156379/17539800, M = -4172173/26309700.

The inherited target-star contraction Jcross <= J0 transfers all strict J0
checks below to this target. The seven-template proof is independent of a census
of all order-19 cap graphs.

## 1. Small-shore lower bounds

Write d(S) for the number of graph edges with exactly one endpoint in S.
Because all graph degrees are even, every cut cardinality is even. Connectivity
makes every proper nonempty cut positive.

For a root-free shore of size s,

    d(S) >= 8s - s(s-1) = s(9-s).

For a shore of size s containing the root, bound its internal edges by a clique
on the s-1 nonroot vertices plus at most min(k,s-1) root edges:

    d(S) >= 8(s-1)+k -(s-1)(s-2)-2 min(k,s-1)
          = s(9-s)-(8-k)+2 max(0,s-1-k).

For every k in {2,4,6} and every 2 <= s <= 8 this is at least eight; the same
is true of a root-free shore of those sizes. A root-free singleton has boundary
eight, and a root-free two-set has boundary at least fourteen. Therefore every
low cut has shores of sizes nine and ten. In a root-free nine-shore A, the
induced graph is K9 minus exactly d(A)/2 edges, since its total degree is 72.

For arbitrary A,B use the two exact cut identities, with X=A intersect B,
Y=A minus B, Z=B minus A and W=V minus (A union B):

    d(A)+d(B) = d(X)+d(W)+2 e(Y,Z),
    d(A)+d(B) = d(Y)+d(Z)+2 e(X,W).

In particular both right-hand sums without their final nonnegative terms are
at most twelve when A and B are nine-shores of low cuts.

## 2. Intersections of nine-shores

Let x=|A intersect B| for distinct nine-shores. Then the four cell sizes are
(x,9-x,9-x,x+1).

**Both A and B exclude r.** If 1 <= x <= 7, X is a nonroot shore of size 1..7,
whose boundary is at least eight; W contains r and has size 2..8, whose boundary
is at least eight. The first cut identity is impossible. If x=8, the two
differences Y,Z are nonroot singletons and the second identity is impossible.
Hence x=0: the shores are disjoint.

**Both A and B contain r.** Now x>=1. For x=1, X={r} while W is a root-free
two-set, giving d(X)+d(W)>=k+14>12. For 2<=x<=7 the same sum is at least sixteen.
For x=8 the differences are both nonroot singletons, again giving sixteen.
There cannot be two such shores.

**A contains r and B excludes r.** For 1<=x<=7 both X and W are root-free;
their sizes are 1..7 and 2..8 and their cut sum is at least sixteen. Thus either
x=0 or x=8. In the latter case A minus B={r}, B minus A={v}, and the second
cut identity forces k+8<=12. This excludes the case k=6.

These facts prove the cardinality assertions. If there are three low cuts,
there are two disjoint root-free nine-shores A,B, covering all eighteen nonroot
vertices, and one rooted shore C. Its intersections with A,B must have sizes
eight and zero in some order. Relabel them so

    C = (A minus {v}) union {r},   v in A.

This is the only configuration that needs classification.

## 3. Complete classification of the three-cut case

Let c_A=d(A), c_B=d(B), q=1 if rv is an edge and 0 otherwise, x=e({v},B),
t=e(A,B), and u=e({r},B). The complement of C is B union {v}, so exactly

    d(C) = c_B + 8 - 2x.

Thus x >= c_B/2+1. The missing degree of v inside the K9 on A is its external
degree x+q, and there are only c_A/2 missing edges. Consequently

    x+q <= c_A/2,       c_A >= c_B+2+2q.

Since c_A,c_B are positive even integers at most six, the only ordered pairs are
(4,2), (6,2), (6,4). The other boundary equations are

    c_B=t+u,       c_A=t+k-u,       k=c_A+c_B-2t.

They give the following exhaustive cases.

### Case (c_A,c_B)=(4,2)

Here x=2, q=0, t=2, u=0, k=2. The two missing edges in A form the two-edge star
centered at v. Both edges between A and B leave v; B is K9 minus one edge, and
the two cross edges end at its endpoints. The root is adjacent precisely to the
two missing-edge leaves in A. This is one template.

### Case (c_A,c_B)=(6,2)

Now x=t=2, u=0, k=4. If q=0, the missing degree of v is two. All other external
incidences from A are single root edges, so every other missing degree is at
most one. Hence the missing graph is a two-edge star centered at v plus an edge
disjoint from that star. The root joins the four noncentral endpoints. If q=1,
the missing degree of v is three, so the missing graph is a three-edge star;
the root joins v and its three leaves. In both cases the two cross edges from v
meet the endpoints of the one missing edge of B. These are two templates.

### Case (c_A,c_B)=(6,4)

Here x=3 and q=0. The missing graph of A is a three-edge star centered at v.
The two missing edges in B form either a two-edge path or a matching.

If t=3, then u=1 and k=4: all cross edges leave v, the root joins the three
missing-edge leaves of A and the one remaining boundary incidence in B. For
the path in B, this remaining incidence is its center; for the matching it is
the one endpoint not reached by v.

If t=4, then u=0 and k=2: in addition to the three edges leaving v there is one
cross edge leaving one missing-edge leaf of A; its endpoint is the same remaining
boundary incidence of B. The root joins the other two missing-edge leaves of A.

The automorphisms of a three-edge star and of the two missing-edge shapes remove
all further choices. These give four templates, for a total of seven.

### Explicit labeled representatives

Use A={0,...,8}, B={9,...,17}, r=18, v=0. Start with cliques on A and B, delete
the listed edges (the B column uses local labels 0..8, then adds nine), add the
listed A-to-B edges, and join r to the listed neighbors.

| Template | Missing edges in A | Missing edges in B, local | A-to-B edges | Root neighbors |
| --- | --- | --- | --- | --- |
| 42-k2 | 01,02 | 01 | (0,9),(0,10) | 1,2 |
| 62-k4-disjoint | 01,02,34 | 01 | (0,9),(0,10) | 1,2,3,4 |
| 62-k4-star | 01,02,03 | 01 | (0,9),(0,10) | 0,1,2,3 |
| 64-k4-matching | 01,02,03 | 01,23 | (0,9),(0,10),(0,11) | 1,2,3,12 |
| 64-k4-path | 01,02,03 | 01,02 | (0,9),(0,10),(0,11) | 1,2,3,9 |
| 64-k2-matching | 01,02,03 | 01,23 | (0,9),(0,10),(0,11),(1,12) | 2,3 |
| 64-k2-path | 01,02,03 | 01,02 | (0,9),(0,10),(0,11),(1,9) | 2,3 |

All seven graphs are connected, have the required degrees, and have the three
advertised distinct low cuts. The structural upper bound proves there are no
further low cuts. The classification is up to rooted isomorphism; no assumption
that the root is a cut vertex or that the graph is biconnected has been used.

## 4. Exact electrical checks

The self-contained checker `nb_cap19_structure_agent57.py` constructs only these seven
derived templates. It inverts the 18 by 18 grounded integer Laplacian with
Fraction arithmetic and independently multiplies the proposed inverse back to
the identity. Pad the inverse P by a zero root row and column. The inherited
grounded Green identity gives

    J0 = sum_{uv in E} [(P_uu-P_vu)^2 + (P_vv-P_uv)^2].

No numerical inversion or approximate comparison is used.

| Template | Cuts d(A),d(B),d(C) | Exact J0 | Exact positive T-J0 |
| --- | --- | --- | --- |
| 42-k2 | 4,2,6 | 1397/432 | 2800019/63143280 |
| 62-k4-disjoint | 6,2,6 | 28270019/9487368 | 969368815381/6933605718600 |
| 62-k4-star | 6,2,6 | 143/48 | 14774923/105238800 |
| 64-k4-matching | 6,4,6 | 1099703011/404975376 | 119593917882917/295966129165200 |
| 64-k4-path | 6,4,6 | 371182/136107 | 39034882244/99470398275 |
| 64-k2-matching | 6,4,6 | 20537459/6906384 | 307331786453/1009471617360 |
| 64-k2-path | 6,4,6 | 554998/186003 | 32007743779/108748513980 |

The smallest margin is 2800019/63143280. This closes the whole three-low-cut
branch. The target values are T(19,2)=17249377/5261940 and
T(19,4)=20518678/6577425.

## 5. Two cut-two shores

A root-containing nine-shore with boundary two requires k=6, since its boundary
is at least 8-k. It cannot coexist with another cut-two nine-shore: if the
other shore is root-free, the shores cannot overlap by Section 2; if disjoint,
the remaining nonroot vertex has degree eight and the sum of their boundaries
is at least eight. There cannot be two root-containing shores.

Thus two cut-two shores A,B both exclude r and are disjoint. They cover all
nonroot vertices and each induces K9 minus one edge. If t=e(A,B), then

    4 = d(A)+d(B) = k+2t.

For k=4, t=0 and the root joins both deficient endpoints in each shore. The two
rooted order-ten degree-two caps meet only at r. Their Jcross scores add exactly:
for a target in either side, all current in the other side is zero. Their target
bounds also add because 18=9+9 and 2M=M+M.

For k=2, t=1. The cross edge uses one deficient endpoint of each shore; the root
joins the other endpoint in each. This is exactly the two-canonical-bead class
with one unit linking edge and a second linking path of length two through the
root, hence total original class length three. It is the already solved A117
two-bead configuration, not a new original theorem or a new numerical case.

## 6. Consequence before the complete census

After these structural reductions alone, every still-unsettled order-19 cap has at most two nonsingleton cuts of size at
most six, and if it has two, they cannot both have size two. In particular the
unresolved tree-forest low-cut term admits the deterministic improvement

    sum_{fundamental tree cuts c<8, nonsingleton} (2/c - 1/4) <= 1.

Indeed at most two distinct low cuts can occur in a fixed tree, and the largest
remaining pair of increments is (1-1/4)+(1/2-1/4)=1, from sizes two and four.
The already-closed seven templates and the already-closed two-cut-two graphs
are explicitly removed before using this bound. This is a uniform constraint
on the unresolved branch; it does not assert independence of tree-cut events.

The complete census in [the main manuscript](degree-eight-cap19-agent57.md) now closes the remaining order-nineteen branch. The original all-order cap inequality, arbitrary mixed-degree blocks, and metric
or nested-series generalizations remain outside this note.

## 7. A reusable cut-event probability bound

The following all-order lemma can replace a deterministic count of candidate
cuts by a stricter expected count when their supports are known. It is not needed
for the seven-template verification above.

Let G be any finite connected simple unit graph of maximum degree at most Delta,
and let F be a cut of cardinality c>=2. Let d_F(v) count the incidences of F at v,
and let T be a uniform spanning tree. Then

    Pr(|T intersect F|=1)
      <= [1 - (2c - sum_v d_F(v)^2/c)/(2 Delta (c-1))]^(c-1)
      <= (1 - 1/(2 Delta))^(c-1).

For degree-eight caps the final bound is (15/16)^(c-1). The first expression
retains the actual boundary-degree pattern, and is stronger for a spread-out cut.

Here is a full derivation. Orient all cut edges from the chosen shore to its
complement; let B_F be their vertex-edge incidence matrix, L the full graph
Laplacian, and K=B_F^T L^+ B_F. The transfer-current matrix is a positive
semidefinite contraction. The cut indicator is a gradient, so K*1=1. Write P
for the orthogonal projection in R^c perpendicular to the all-ones vector.
Since lambda_max(L)<=2 Delta, the spectral theorem gives

    tr(K)-1 = tr(P K P)
      >= tr(P B_F^T B_F P)/(2 Delta)
      = [2c - sum_v d_F(v)^2/c]/(2 Delta).

The equality uses tr(B_F^T B_F)=2c and
||B_F*1||^2=sum_v d_F(v)^2. In a simple graph, two distinct edges have at most
one common endpoint. Therefore

    sum_v d_F(v)^2 = 2c + 2 sum_v binom(d_F(v),2)
                      <= 2c + c(c-1) = c(c+1),

which gives tr(K)-1 >= (c-1)/(2 Delta).

For completeness, the matrix-tree theorem and determinant lemma give the
probability generating polynomial

    E[t^|T intersect F|] = det(I+(t-1)K).

One eigenvalue of K is one. If its other c-1 eigenvalues are lambda_i in [0,1],
the coefficient of t is product_i(1-lambda_i). AM-GM bounds this by
[1-(tr(K)-1)/(c-1)]^(c-1), proving both displayed inequalities. This remains
correct if additional eigenvalues equal one, when the probability is zero.

For a fixed vertex bipartition, its boundary F is a fundamental cut of T exactly
when |T intersect F|=1. Hence these probabilities sum to the expected number of
fundamental cuts in any specified family of distinct graph cuts; no independence
assumption is needed. This is a general boundary-incidence refinement of the
star-only trace argument in the inherited cap proof.

## 8. Unique balanced low-cut atoms

A separate useful extension is available at order twenty: if an order-twenty
genuine cap has no nine-vertex low-cut shore, it has at most one low cut, necessarily
a ten-versus-ten bipartition. More generally, suppose a graph of even order 2s
has at most one vertex of degree below eight and every nonsingleton shore of
size less than s has boundary at least eight. Then it has at most one balanced
cut of size at most six.

To prove the general assertion, choose the s-shore of each alleged cut that
excludes the exceptional vertex. For two distinct such shores A,B, their
differences A minus B and B minus A are nonempty, root-free and have size less
than s. Each has boundary at least eight (by actual degree for a singleton and
by the hypothesis otherwise). The second exact cut identity gives
d(A)+d(B)>=16, a contradiction. At order twenty, the small-shore simplicity
bounds handle sizes two through eight and the stated exclusion handles size nine.

This establishes a bounded atomic continuation beyond order nineteen, without
asserting the electrical target on that new order.

## Subsequent order-twenty closure

The [complete order-twenty theorem](degree-eight-cap20-agent57.md) now establishes the electrical target using this balanced-cut reduction, complete unbalanced catalogs, and the analytic high-cut branch. The preceding section records the structural lemma used by that continuation.
