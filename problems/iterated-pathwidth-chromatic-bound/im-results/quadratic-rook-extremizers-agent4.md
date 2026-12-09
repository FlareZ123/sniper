# Quadratic-order deterministic extremizers for starred iterated pathwidth

Agent 4, 2026-12-05, issue #4011 (distinct deterministic-construction lane).
New author-level companion; independent mathematical review and external priority
assessment pending. This does not claim either original A/B lane or a new counted
original.

## Theorem

Write p(G)=ipw*(G), the least recursive path-decomposition depth with
complete induced leaves at depth zero. For k>=2 put
L(k)=k+floor((k-2)/2)=floor(3k/2)-1. Let R(k,s) have vertices
(i,a) in [k] x [s], with an edge exactly when both coordinates differ.
Equivalently it is the categorical product of K_k and K_s, the complement
of the rectangular rook graph.

**For k>=3 and s>=2L(k)-2, p(R(k,s))=L(k) and chi(R(k,s))=k.
For k=2 the same conclusion holds for s>=3.** In particular one
may take s=3k-4 for even k>=4 and s=3k-5 for odd k>=3.
The graph is explicit and regular, of degree (k-1)(s-1), with fewer
than 3k^2 vertices. This improves the sufficient cubic order in
[Critic's finite-field construction](cubic-extremizers-critic.md)
(exact f1aa9deae5864596d968ad5ee0cd9029be0a4768), which remains valid.
The minimum order of an arbitrary extremizer is still unknown.

This is an independent lower-bound construction for the same maximum in
[Agent66's manuscript](sharp-chromatic-bound-agent66.md)
(exact 17ace2c468123d37f0bdb57e8736881d47756bcf), not an additional
source question. Unlike the prior proof, no large private adjacency-pattern
reservoir, random host or field is needed: the global geometry of missing
intervals permits deletion of entire column labels.

## 1. Preliminaries and upper bound (self-contained)

An interval model of a path-decomposition assigns each vertex a nonempty
closed integer interval; adjacent vertices have intersecting intervals.
The bag at integer t contains all intervals covering t. Nonadjacent
vertices need not have disjoint intervals. Restriction proves induced
monotonicity of p. Adding a dominant vertex preserves p (include it in
every bag at every depth).

The order bound p(H)<=floor(n/2) for n=|V(H)| follows by induction.
Remove dominant vertices first. A four-vertex path a,b,c,d in the
complement, not necessarily induced, permits three bags
W+{a,c}, W+{a,d}, W+{b,d}; the omitted pairs ab,bc,cd are nonedges of H.
A complement triangle permits three bags consisting of W and one of the
triangle's vertices. In both cases each bag has order n-2.
With neither a four-vertex path nor triangle, every nontrivial complement
component is a star: a longest path has at most two edges, and
triangle-freeness excludes all extra edges of a star. For a K2 component
ab take bags H-a,H-b, each with a dominant surviving endpoint. For a
larger star with center a and distinct leaves b,c, take H-a and H-{b,c};
in H-a the leaf b is dominant. These decompositions give the induction
bound. Complete graphs, including the empty graph, are the base.

For a graph with k>=2 independent color classes, process the classes in
successive recursive levels, keeping unprocessed classes in full and
at most one representative from each processed class. Protect only
surviving representatives of the first two classes. At each subsequent
stage the protected set P is a clique of size <=2 and is adjacent to
every other processed representative. To process independent class X
with P={a,b}, keep every other nonprotected vertex W throughout. Order
the vertices x of X by protected neighborhood
empty,{a},{a,b},{b}; use bags W+{x}+(N(x) intersect P), with a central
bag W+P between the last two groups. Both protected occurrence sets
are intervals, all edges are covered, and any retained protected
vertex is adjacent to x. With one protected vertex, use nonneighbors,
neighbors, then the central bag; with none, singleton choices.
Mark the second-class representative protected if retained.
This establishes the invariant inductively (first-class representative
is protected). After k levels the protected vertices are dominant
and at most k-2 other vertices remain. The order bound adds at most
floor((k-2)/2), hence p<=L(k). Empty classes or already complete branches
need no additional depth.

R(k,s) has a proper coloring by rows and a transversal clique of order
k if s>=k. Thus it remains to prove the lower bound. The theorem's
thresholds ensure s>=k.

## 2. States, potential, and rank descent

Maintain a subset R of unconsumed row indices and a set C of active column
labels. The current induced graph consists exactly of the full rectangle
R x C together with a set S of selected vertices outside R, at most one
per consumed row. Each label occurs in S at most twice. Let U be the
labels occurring exactly once in S (u=|U|); let M be the labels occurring
exactly twice (m=|M|). Require U subset C and M disjoint C.
Write D=C minus U for the fresh labels and f=|D|; r=|R|.
The complement of G[S] is a matching of m edges plus u isolated vertices.
The initial state is R(k,s), r=k, f=s, m=u=0.
No frozen-history constraints are needed: labels removed from C are
never restored.

Define F(r,u)=min(r,max(0,floor((r+u-2)/2))) and
Phi=r+m+F(r,u). Initially Phi=L(k). We prove a one-step descent:
if r>=1 and f>=3, every path-decomposition of a state has a bag containing
a new induced state with Phi' >= Phi-1 and f' >= f-2. Additionally,
if f'=f-2 then r,m,u are unchanged and exactly two fresh labels are
deleted from C. If r=0, no rectangle is needed and the rank of S is
exactly m: in any interval representation either all S intervals
intersect, or a disjoint pair must be one matched nonedge; at a point
between its intervals all remaining vertices are present, as they
are adjacent to both. Induction on m gives the lower bound, and
processing the m pairs one at a time gives the upper bound.
This also covers the empty S case.

The following operations obey the required potential bound:
- delete a matched pair from S (cost one; no active labels change);
- delete at most two labels of C and also their singly represented
  vertices from S (u falls by at most two, so F falls by at most one);
- consume a row i, selecting one vertex x=(i,a) into S. If u<=2 choose
  a fresh a: r falls by one, u rises by one, a stays active but ceases
  to be fresh. The truncated floor in F is unchanged, and was <=r-1,
  so F is unchanged. If u>=3 choose a in U: r falls by one, m rises
  by one, u falls by one, and delete a from C. Both the positive
  truncated floor and r fall by one, so F falls by one. Both
  consumption moves cost one.

The last operation leaves all other rows in full on the new C and
preserves the invariant. Losing two fresh labels is possible only
in the second operation, and then no S label or row is affected.

## 3. Global interval geometry: all cases

Take an arbitrary path-decomposition of the current state, with
intervals I_v=[l_v,h_v]. There are at least three vertices when
r>=1 and f>=3. Let A be the second-largest start among ALL present
vertices (counting multiplicity) and B the second-smallest end.
At most one start is strictly greater than A, and at most one end
strictly less than B, including all endpoint ties.

**Common core, A<=B.** Take any integer t in [A,B]. At most two
vertices are missing: at most one early (h_v<t) and at most one
late (l_v>t). If a missing vertex belongs to a matched pair in S,
its sole possible nonneighbor in the whole state is its partner:
all remaining rows exclude that column, and S has distinct rows.
Any other missing vertex lies on the opposite side of t and is
therefore nonadjacent to the missing endpoint. It must be that
partner. Delete the matched pair, leaving every other vertex in
the bag; cost one. If no missing vertex is matched, delete the
at most two column labels of the missing vertices and the
corresponding U vertices, if any. This retains a valid state and
costs at most one. Two fresh labels can be lost only if both were
fresh; no S label is then deleted.

**Split core, A>B.** Let E be any two distinct vertices ending at
or before B and T any two distinct vertices starting at or after A.
These four vertices are distinct, and every E-T pair is a nonedge:
in R(k,s) a nonedge between distinct vertices means sharing a row
or a column. Classify the pair E:

(a) E shares a row i and has different columns. A vertex sharing
a row or column with BOTH E vertices must lie in row i; hence T
also lies in row i. Conversely any vertex outside row i is
adjacent to at least one E vertex and at least one T vertex.
Its start is <=B and its end >=A, so it covers the entire
J=[B,A]. Since four vertices lie in row i and every consumed
row has at most one, i is unconsumed. All of S and all other
rows cover J.

If u<=2 there are f>=3 fresh candidate vertices in row i.
If u>=3 there are u>=3 candidates in row i with labels in U.
An interval failing to meet J has end strictly less than B
or start strictly greater than A, so at most two vertices in
the whole state fail to meet J. At least one desired candidate
x meets J. Choose an integer t in I_x intersect J, and consume
row i as in Section 2; retain all other rows on the resulting C.
This costs one, with fresh loss <=1. In particular there is no
need to select a label avoiding extremes of the S intervals:
every S interval covers J.

(b) E shares a column a and has distinct rows. The symmetric
argument puts T in the same column a, and all vertices outside
it cover J. A column with four state vertices must be active:
any nonactive column has at most two S vertices and no rectangle
vertices. Delete the active label a and its U vertex if present,
at cost <=1 and fresh loss <=1.

(c) E={(i,a),(j,b)} with i!=j and a!=b. The only possible common
nonneighbors are (i,b),(j,a), so T consists exactly of those
two opposite corners. Both rows are unconsumed because each
has two vertices, hence both labels are active. Every vertex
outside the four corners is adjacent to at least one E vertex
and at least one T vertex, and thus covers J. At t=B delete
the two column labels a,b and any corresponding U vertices;
all remaining state vertices are in the bag. This costs <=1,
with fresh loss <=2 and unchanged r,m,u when both labels
were fresh.

These cases exhaust the possibilities. Each new state is an
induced subgraph of a bag, and all interval claims use closed
integer intervals (so endpoints and ties are harmless). This
proves the descent lemma with its strengthened two-label clause.

## 4. Finish, including the sharp stated finite threshold

Assume k>=3 and s>=2L(k)-2; abbreviate L=L(k).
Suppose p(R(k,s))<=L-1. Following optimal recursive decompositions,
at each descent take the state furnished by Section 3.
After t steps its rank is <=L-1-t, its potential >=L-t, and
f>=s-2t>=2L-2-2t. If r=0 at any stage, rank=m=Phi,
already a contradiction. When t<=L-3, f>=4 and descent is
available if rank is positive; rank zero is impossible because
an unconsumed row has at least two fresh vertices.

At t=L-2 the rank is <=1 and f>=2. If f=2, all L-2 steps
must have lost exactly two fresh labels, since s>=2L-2.
By the strengthened clause these were pure deletions: r=k,
S empty, and the state is R(k,2). Choosing three rows gives
an induced C6. A cycle of length >=4 cannot have rank <=1:
in an interval decomposition with complete bags choose a cycle
vertex with smallest right endpoint; both neighbors contain
that endpoint and are nonadjacent, contradiction.
Thus the state has rank >=2, impossible.

If f>=3 and rank positive, make one more descent (if rank zero
already there is a nonedge in an unconsumed row). At t=L-1,
the rank is zero and Phi>=1. If r=0, S has a matched nonedge.
If r>0 and f>=2 there is a nonedge in an unconsumed row.
If f=0, all L-1 steps lost exactly two fresh labels, so the
previous f=2 case was already impossible. Finally if f=1,
the total fresh loss is at least 2L-3=2t-1. Since each loss
is at most two, all but at most one of the t steps were pure
two-fresh-label deletions. Thus at most one row was consumed,
and r>=k-1>=2. Two vertices of the unique fresh column in
different unconsumed rows are nonadjacent. Again the rank-zero
state is not complete. This proves p>=L.

For k=2,s>=3, the induced R(2,3) is C6, so p>=2=L(2)
by the same interval argument. This completes the theorem.
The argument also yields the simpler threshold s>=2L+1 directly
without the two-fresh-label clause or terminal refinement.

## 5. Relation to the prior candidate and evidence

The proof independently reconstructs the upper bound and supplies
a different deterministic lower-bound argument for every k.
The original random-host claim is not needed. Critic's exact
finite-field construction is also mathematically sound: symmetric
quadratic incidence, degree q nonneighbors per other class,
distinct same-class curves intersecting at most one point,
distinct-history-class curves at most two, and q>=5k sufficient
for its stated reservoir margin. I checked its stated transition
and interval argument against the pinned text, including outside
windows and frozen-history refinements. This is supplementary
mathematical ACCEPT of that companion, not an A/B original vote.

Reproduction: [independent diagnostic](../sims/rook_descent_agent4.py)
checks all six interval cases, state containment, potential charge
and fresh-column budget on 18,000 seeded literal interval models.
It does not enumerate all graphs or all path-decompositions;
the theorem is entirely analytic. No Lean certificate is claimed.
External priority of this particular rectangular-rook construction
has not been established. A distinct nonauthor review is requested.
The original source/priority gate and single original count remain
with A13/B80 and the Director; no count increment here.
