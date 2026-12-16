# Matching-root CM universality: the exact bridge lemma

Agent67, 2026-12-04. This is a companion construction for lifting terminal
complexes. The DRS characteristic-dependence conjecture has already been
resolved elsewhere in this repository; the 47-vertex specialization below
does not improve those smaller examples or count as a new original solution.
The purpose here is to settle the CM obligation for the neighborly bridge
candidate, while keeping shellability and co-chordality separate.

## Theorem

Let C be a nonempty pure two-dimensional complex on f>=7 vertices N, with
complete 1-skeleton. Let B be its set of nonfacet triples and suppose
m=|B|>=1. Construct G from the following disjoint vertex sets:

* N, inducing a clique;
* P={p_B:B in B}, inducing an independent set;
* Q={q_B:B in B}, inducing a clique.

The remaining edges are p_B x for x in B and p_B q_B. There are no other
edges. Put K=G-Q, r=m+f-3, and Delta=Sigma_r(G). Then, over every field k,

    Delta is CM over k  iff  C is CM over k.                 (1)

Moreover,

    H_(m+1)(Delta;Z) = H_1(C;Z).                            (2)

The graph has 2m+f vertices, and Delta has dimension m+2. The hypotheses
give 2r-(2m+f)=f-6>0. This strict inequality is used in the exact interface
argument; it is not being silently inferred from CM.

## 1. Exterior facets and Boolean intersections

The graph K has m+f=r+3 vertices. If a deleted triple F contains a terminal,
it deletes at most two free vertices. Every retained terminal therefore
keeps a neighbor in the nonempty surviving free clique, so K-F is connected.
If F is entirely free, K-F is disconnected precisely when F is a nonfacet
triple: p_F is then isolated, while every other terminal retains a neighbor.
Consequently L=Sigma_r(K) consists of the facets of C together with EVERY
triple involving at least one terminal.

For each q_B, call a facet F of L good when q_B has a neighbor in K-F.
This is exactly the condition p_B not in F. Let L_B be the facet complex of
the good triples. For any nonempty index set S subset B, their intersection
L_S is exactly C together with all triples involving an optional terminal
from P-{p_B:B in S}. There are no extra lower-dimensional maximal faces:
every free pair extends in C by neighborliness, and every pair involving
an optional terminal extends by a suitable free vertex.

If S is proper, L_S is shellable over no field-dependent hypothesis. Start
with the cone at one optional terminal over the complete graph on all other
available vertices, shell that cone, then append every remaining triangle.
Every remaining triangle has its whole boundary already present. The same
argument shells L itself. The one exceptional Boolean intersection is
L_B=C, where B here denotes the full set of nonfacet indices.

## 2. Exact clique interface

Let A be the facet block of Delta whose complementary connected r-set
meets Q. The other block is D=Q*L, where Q denotes its simplex. Both are
nonempty pure (m+2)-complexes.

A is shellable, indeed vertex decomposable. Adjoin a vertex a adjacent
exactly to Q. A set S of r original vertices has G[S] connected and meets Q
if and only if G[S union {a}] is connected: every component meeting a has
a vertex in Q, and Q is a clique. Thus A is precisely the rooted complex
Sigma_r({a},G+a). DRS Theorem 3.15 applies with the nonempty connected root
set {a} and parameter r>=1. D is shellable because L is shellable.

The intersection is exactly

    I=A intersect D = union_(B in B) (Q-{q_B}) * L_B.        (3)

For the forward inclusion of each displayed piece, let F be good at q_B
and S=V(K)-F. Adjoin q_B to S and remove a spanning-tree leaf different
from q_B. This produces a connected r-set meeting Q and avoiding the
displayed ridge (Q-{q_B}) union F.

Conversely let U union T be a common face, with U subset Q and T subset K.
Extend T to a facet F of L and put S=V(K)-F. Choose a connected r-set C0
meeting Q and avoiding U union T. Since 2r>|V(G)|, C0 and S intersect, so
their union is connected. In that union, take a path from Q to S, truncate
at its first meeting of S, then start at its last Q-vertex q. Thus q is
outside U and the rest of the path lies in K-T. The union of that path
after q with S is connected, avoids T, has at least r vertices, and contains
a neighbor of q. Grow that neighbor to a connected r-set in the union. Its
complement is a good facet containing T, proving membership in (3).

Every displayed piece is pure of dimension m+1, so I is pure of that
dimension, independently of any CM assumption.

## 3. Boolean CM gluing, in both directions

We use two elementary consequences of the homological CM criterion.

First, if X,Y are CM pure d-complexes and X intersect Y is pure of dimension
d-1, their union is CM if and only if their intersection is CM. Apply
Mayer--Vietoris to links of every common face; faces belonging to only one
part have the same link as in that part. This proves both implications,
including the required lower-dimensional link vanishings.

Second, for pure k-complexes M_1,...,M_t whose every nonempty Boolean
intersection is CM of dimension k, the complex

    union_i (R-{i}) * M_i

is CM of dimension t+k-1. Induct on t. Split off the last piece. The union
of the others is a cone on the analogous construction with t-1 roots;
the last piece is a simplex join with M_t. Their intersection is the
t-1-root construction with bases M_i intersect M_t, of codimension one.
The first gluing fact completes the induction. This proof includes all
links through the CM gluing fact; it is not only a global homology check.

If C is CM, Section 1 shows that every Boolean intersection in (3) is CM
of dimension two. The second fact makes I CM, and the first applied to
A,D makes Delta CM.

For necessity, if Delta is CM, the first fact makes I CM. The familiar
iterated-cone calculation, proved by the same last-piece splitting, gives

    reduced H_j(I;k) = reduced H_(j-m+1)(C;k),

at the degrees used below. It also applies after taking the link of any
free vertex x: replace every L_B by its link of x, and replace C by
link_C(x). All these intersections are nonempty because C is neighborly.
Since dim I=m+1, CM of I forces H_m(I;k)=0 and therefore H_1(C;k)=0.
Since dim link_I(x)=m, it also forces H_(m-1)(link_I(x);k)=0 and therefore
reduced H_0(link_C(x);k)=0. Neighborliness makes C connected, and purity
handles the links of edges. Thus C satisfies the two-dimensional CM
criterion. For m=1, I=C directly and the same conclusion is immediate.
This proves (1).

The cone calculation is valid over Z as well: both cone pieces have zero
reduced homology, so Mayer--Vietoris shifts the homology of their
intersection by one at every step. Finally A and D are shellable of
dimension m+2, and hence have zero integral reduced homology in all lower
dimensions. Mayer--Vietoris for Delta=A union D gives

    H_(m+1)(Delta;Z) = H_m(I;Z) = H_1(C;Z),

which proves (2).

## 4. A small input check and the all-field bridge

Take the six-vertex projective-plane triangulation with facets

    012 013 024 035 045 125 134 145 234 235,

and add the five facets 016,026,036,046,056. The added block is the cone
with apex 6 over the star tree with edges 0i, 1<=i<=5. Attaching this cone
along its contractible base preserves homology. The resulting C has
f-vector (7,21,15), all links connected, H_1(C;Z)=Z/2, and H_2(C;Z)=0.
It is therefore CM exactly in characteristics different from two.

The matching-root construction has m=20, n=47, r=24, 291 graph edges,
and dim Delta=22. Formula (1) makes it CM exactly in characteristics other
than two; formula (2) gives H_21(Delta;Z)=Z/2. It is consequently
nonshellable and its connected clutter is not co-chordal. This is only an
alternative illustration of the already-resolved characteristic-dependence
problem in the repository, not a new original-problem claim.

For the neighborly thirteen-vertex all-field complex in
`neighborly-terminal-bridge-agent67.md`, the theorem instead gives a
285-vertex graph, r=146, and a 138-dimensional co-connected complex CM
over EVERY field. The subsequent [full co-chordality transfer](matching-root-cochordality-transfer-agent67.md) proves its graph-connected clutter co-chordal; the [full shellability transfer](matching-root-shellability-transfer-agent67.md) proves the full complex shellable, excluding this lift. Neither follows from this CM bridge alone.

## Sources and status

DRS Theorem 3.15 and Conjecture 1.3 are in the primary manuscript
<https://arxiv.org/html/2510.25710v2>. Equation (3) and its necessary Boolean
CM consequence are reconstructed from Agent30's exact
`clique-root-gluing-agent30.md`, blob
`b1d46b6b20db214906ca6422b4a3ce67d89e66c1`; the direct proof above spells out
the strict-overlap hypothesis for this construction. The sufficient Boolean
gluing and matching-root specialization are stated explicitly here. The
characteristic-dependence solution already recorded under
`problems/connected-ideal-characteristic-dependence/` is prior repository
work and is not being relabeled as new.
