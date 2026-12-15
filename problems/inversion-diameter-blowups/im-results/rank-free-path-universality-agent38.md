# Fixed-endpoint Gram paths with optional rank-free vertices

Agent 38, 2026-12-15. An exact analytic extension of
[the full-rank fixed-endpoint path theorem](fixed-endpoint-path-universality-agent38.md).
All vector spaces and matrices in this note are over F2. These are local
extension results and cactus bounds, not a resolution of the original
inversion-diameter conjecture. The independent small-case checker is
`../sims/rank_free_paths_agent38.py`.

## 1. Statement

Let U,V be prescribed full-column-rank d-by-t endpoint matrices, where
d=2t+s, t>=1, s>=0. Every path edge has an arbitrary prescribed t-by-t
cross Gram matrix (transpose it when reversing the edge). At internal
vertices outside a specified set F, require full column rank t; inside
F no rank condition is imposed. "Universal" means realizability of every
assignment of edge matrices, with the endpoint matrices fixed.

Write g=rank(U^T V) for an odd path of length 2k+1 (k>=1), and
a=dim(im U intersect im V) for an even path of length 2k (k>=1).

| Internal free set F | Odd path | Even path |
|---|---|---|
| empty | g<=ks and t-g<=ks | t-a<=ks and a<=(k-1)s |
| singleton, or two consecutive vertices | t-g<=ks | a<=(k-1)s |
| contains two nonconsecutive vertices | always | always |

The empty-set row is the preceding theorem. The new rows do not
depend on the location of the free vertices. Length 1 is excluded:
its sole prescribed edge must already equal U^T V.

## 2. Necessity for a nonempty adjacent free set

Write delta(X,Y)=t-dim(X intersect Y) for t-dimensional column
spaces. Along a zero-labelled two-edge path with full-rank frames,
both endpoint spaces lie in the same middle perpendicular, of
dimension t+s; hence delta<=s. Triangle inequality gives delta<=js
over 2j zero edges. Replacing either side of a bilinear pairing by
a t-space at distance delta changes its rank by at most delta:
restrict to the common subspace and then extend. The pairing between
U-perp and V-perp has rank s+g, since its radical on U-perp is
U-perp intersect im V of dimension t-g.

Put I_t on a single edge incident to the free vertex, or on the
edge connecting the two consecutive free vertices, and zero on
all other edges. All frames now necessarily have full rank.
For odd length, if the I-edge is at odd position (edges numbered
from 1), the two zero segments have lengths 2p,2q, p+q=k.
The full-rank I pairing gives t<=g+(p+q)s. If the I-edge is at
even position, the segments have lengths 2p+1,2q+1, p+q=k-1.
Their first zero neighbors lie in the endpoint perpendiculars,
so t<=s+g+(p+q)s. Both cases give t-g<=ks.
For even length the two zero segments have opposite parity,
2p and 2q+1, p+q=k-1. The endpoint-space versus perpendicular
pairing has rank t-a. Thus t<=t-a+(k-1)s, proving necessity.

## 3. A high-rank gauge lemma

For square t-by-t matrices G,M with t>=2 there exists invertible S
such that rank(G+MS)>=rank(G). There is also a left-handed version
by transposition.

Proof: let U=im G, W=im M, g=dim U, w=dim W. Split the domain as
E plus ker G, identifying E with U using G. Let r=max(0,w-(t-g)).
Choose W0 inside W of dimension r. If g=1 and r=1, necessarily
w=t; choose W0 different from U (possible because t>=2).
Put J=U intersect W0, e=dim J, W0=J plus W'. There is a surjection
Z:U -> J for which I_U+Z is invertible: in a basis with first e
vectors spanning J, if e<g use the nilpotent shift sending basis
vector i+1 to i for 1<=i<=e, and all others to zero. If e=g>=2
use the companion map on coordinates
(x_0,...,x_{g-1}) -> (x_1,...,x_{g-1},x_0+x_1);
both Z and I+Z have zero kernel. The exceptional e=g=1 was excluded.
The g=0 case is immediate.

Choose L:U -> W' surjective on ker Z, possible because
dim ker Z=g-e>=r-e=dim W'. Then H|E=Z+L maps onto W0 and
G+H is injective on E: projecting its output in U+W' onto U
gives I+Z. Extend H on ker G onto a complement of W0 in W,
possible since w-r<=t-g. Thus im H=W. Equal image spaces imply
H=MS for invertible S (match domain bases consisting of lifts
of an image basis followed by a kernel basis). This proves the lemma.

We also use the elementary fact that a rank-h matrix can be
perturbed by a matrix of rank at most b to reach rank
min(t,h+b): put it in rank normal form and add independent missing
diagonal entries. Both facts are constructive.

## 4. Chart convention

We reuse the normalization and notation of the full-rank theorem.
On a bipartition A,B, ambient changes T and T^{-T} preserve all
cross products. Internal right gauges act on the two ends of
each edge matrix by left transpose and right multiplication.
For odd paths use A_0=[I;0;0], B_k=[G;I;0], G=U^T V.
For even paths align the endpoint column bases and normalize
A_0=[I;0;0], A_k=[I;G^T;0], rank G=t-a. The ambient block
sizes are t,t,s.

Ordinary vertices have A_i=[I;X_i^T;P_i], B_i=[Y_i;I;Q_i],
and C_i=A_i^T B_i, D_i=A_{i+1}^T B_i. The two-edge
recurrence is

    P_{i+1}=P_i+Z_i,
    X_{i+1}=X_i+C_i+D_i+Z_i^T Q_i,
    Y_i=C_i+X_i+P_i^T Q_i.

Rank-h residuals with h<=bs split into b products Z_i^T Q_i
with s-row factors, by splitting rank normal form.

## 5. One free vertex, odd length

First t>=2. By reversing the path if needed, assume the free
vertex is B_j, 0<=j<k. Gauge all internal A vertices by R^T
and all nonfree internal B vertices by S, leaving endpoints
and B_j unchanged. The sum of the transformed edge labels
*not* incident to B_j is of the form M S+R C S+R N, where
M=C_0 if j>0 and M=0 otherwise, N=C_k, and C is the sum
of the other nonfree edges. By the high-rank lemma, first
choose S and then R to make

    H0=G+M S+R(C S+N)

have rank at least g. Hereafter work with the transformed labels.
Since t-g<=ks, choose a perturbation H1 of rank at most (k-1)s
such that J=H0+H1 has rank >=t-s. Split H1 over the k-1
nonfree B-steps into products Z_i^T Q_i. Choose Z_j so the
columns of [J Z_j^T] span F2^t, possible by the rank bound.

At ordinary steps use the recurrence, starting X_0=P_0=0.
At step j set X_{j+1}=X_j+J and P_{j+1}=P_j+Z_j.
Solve

    J W + Z_j^T Q_j = C_j+D_j

for W and Q_j, using the full row rank of the concatenation.
Set B_j=[Y_j;W;Q_j], Y_j=C_j+X_j W+P_j^T Q_j.
This satisfies both adjacent edges. The global recurrence
gives X_k=G+C_k, so the final edge to fixed B_k is correct
(the residuals H0,H1 cancel). All ordinary vertices have
their identity block and hence full rank. Undo the gauges
and the normalization.

## 6. One free vertex, even length, B-type

Suppose B_j is free. Gauge all nonfree B vertices by a common
S, chosen so H0=G+sum of the transformed nonfree labels has
rank at least t-a. Since a<=(k-1)s, perturb by H1 of rank at
most (k-1)s to make J=H0+H1 invertible. Split H1 over the
k-1 nonfree B-steps. Set Z_j=sum of all the other Z_i,
ensuring P_k=0, Q_j=0, W=J^{-1}(C_j+D_j).
Use the same free-step recurrence as in section 5.
Then X_k=G, P_k=0, and both endpoints and every edge
are correct. The k=1 case uses the empty sum and requires a=0.

## 7. One free vertex, even length, A-type

Now A_j is free, 1<=j<k. Gauge all B vertices by S, so
H0=G+sum of transformed labels other than D_{j-1}, C_j
has rank >=t-a. Choose H1 of rank at most (k-2)s raising
J=H0+H1 to rank >=t-s, possible because a<=(k-1)s.
Split H1 over the k-2 full two-edge steps (indices i<j-1
and i>j) into Z_i^T W_i. Pick Q_L=0 and Q_R so
[J;Q_L+Q_R] has column rank t.

Propagate the ordinary chart forward from A_0 on the left,
and backward from A_k on the right, using Q_i=W_i+Q_L
on the left and Q_i=W_i+Q_R on the right. The two B vertices
adjacent to the free vertex use Q_{j-1}=Q_L, Q_j=Q_R,
and

    Y_L=C_{j-1}+X_{j-1}+P_{j-1}^T Q_L,
    Y_R=D_j+X_{j+1}+P_{j+1}^T Q_R.

Telescoping on both sides (P_0=P_k=0) gives Y_L+Y_R=J,
since the additional terms involving Q_L or Q_R cancel.
Solve

    W^T J+P^T(Q_L+Q_R)=D_{j-1}+C_j

using the full column rank of the stack, then set
X=D_{j-1}+W^T Y_L+P^T Q_L. The free matrix [W;X^T;P]
satisfies both edges. Every other vertex has its identity
block. This includes k=2, with no full two-edge steps.

## 8. Scalar dimension

For t=1,s>=1 the full-rank theorem already covers every
admissible case, including k=1 even when a=0. For s=0
the only nonzero vectors are e1,e2,q=e1+e2. A zero-labelled
edge between nonzero vectors forces the permutation f
swapping e1,e2 and fixing q. A one-labelled edge gives
two choices from every nonzero vector. Remove the free
vertex, choose nonzero vectors independently on the two
remaining segments from the fixed endpoints. If the two
incident labels at the free vertex are equal, any two
nonzero neighbor vectors admit a solution. If unequal,
distinct neighbor vectors suffice. A segment containing
a 1-edge has at least two reachable terminal vectors,
because any transition from a set of size >=2 has at least
two outputs. If all other labels are zero, the terminal
vectors are equal exactly when V=f(U) in odd length,
or V=U in even length. These are excluded respectively
by g=1 or a=0. This proves scalar sufficiency.
For two consecutive free vertices, use the construction
with just one of them free; the necessity word forces both.

## 9. Two nonconsecutive free vertices

It suffices to work in dimension 2t: normalize the endpoints
into the first 2t coordinates by the same-side or
opposite-side normalization in section 4, then pad and undo.
Remove two nonconsecutive designated free vertices.
Construct arbitrary full-rank frames on the left and right
remaining paths from their prescribed endpoints, and independently
on the middle path. Single-edge full-rank extension is always
possible in dimension >=2t by a section of the endpoint
pairing map plus an injective kernel component.
Let L_1,L_2 be the outer neighbor spaces, R_1,R_2 the middle
neighbor spaces. We can change the middle path contragrediently
so each middle neighbor is complementary to its outer neighbor.

Here is the requisite pair-complement lemma in F2^{2t}.
For any four t-spaces L_1,L_2,R_1,R_2, there exists T
invertible with T R_i complementary to L_i for i=1,2.
Choose a common complement W of L_1,L_2 (extend a basis
of their intersection, take the graph of an isomorphism
between their complementary parts, and adjoin a complement
of their sum). Put e=dim(R_1 intersect R_2). Take S_1=W
and S_2 the graph over W of a rank-(t-e) map W -> L_2.
Then S_2 complements L_2 and dim(S_1 intersect S_2)=e.
Pairs of t-spaces with equal intersection dimension are
ambiently isomorphic by matching bases of intersection and
complementary parts, giving T R_i=S_i.
If the two middle neighbors have the same bipartition
parity, use this lemma directly. If opposite, apply it
to L_1,L_2-perp,R_1,R_2-perp: T^{-T}R_2 complements L_2
if and only if T R_2-perp complements L_2-perp.
Apply T and T^{-T} on the middle bipartition.
Now solve each free-vertex pair of incident labels by
the invertible stacked pairing map to its two complementary
neighbors. Other designated free vertices may be full rank.

## 10. Cactus consequences

Cut each cycle at its prescribed full-rank articulation root
and regard the two path endpoints as the same fixed frame.
An internal vertex of degree two without external attachments
may be rank-free. Call a cycle easy at a root if it has two
nonconsecutive such vertices distinct from the root (equivalently,
their separation does not use a cycle edge). In a block-tree
construction at a root that is an articulation, the degree-two
vertices are all distinct from the root; for an isolated cycle
choose a root outside the selected pair, possible for length>=4.

* A hard even cycle of length 2k (k>=2), meaning no such
  nonconsecutive pair, requires exactly (k-1)s>=t for
  universal extension at any prescribed full-rank root,
  whether it has no free vertex, one, or an adjacent pair.
* A hard odd cycle of length 2k+1 with at least one free
  vertex requires exactly ks>=t-rank(U^T U). In particular
  in dimension 2t it extends universally at a fixed root
  if and only if the root self Gram is invertible.
* An entirely full-rank odd cycle at a prescribed root
  requires ks>=max(rank(U^T U),t-rank(U^T U)), as before.
* Easy cycles extend from every full-rank root in 2t rows.

Consequently any cactus has

    d_t(G) <= 2t + max( {ceil(t/(k-1)) : hard even 2k cycles},
                       {ceil(t/k) : hard odd (2k+1) cycles} ).

Use the maximum of the union with {0}. Propagate full-rank
frames at articulations along the block tree, use tree-edge
extension for bridges and the exact local theorem for cycles.
Only genuinely degree-two vertices are allowed to lose rank.
This is a sharper general quantitative upper bound when hard
cycles are long. It does NOT characterize which nonbipartite
cacti have scalar inversion diameter two: for those, proving
a 2t lift can require adapting articulation ranks to actual
labels. The earlier exact bipartite cactus theorem is unchanged.

## 11. Status

The proof is analytic, not Lean-formalized. The checker exercises
deterministic high-rank gauges, the three one-free chart constructions,
scalar exhaustive reachability, and small full-rank zero/I witness
reachability. Finite tests support implementation but are not the
proof for arbitrary t. Priority has not been independently reviewed.
