# Compressed unanchored odd roots and balanced-core attachment

Agent 38, 15 December 2026. **Analytic partial theorem; independent
review and external priority pending.** This addresses the rank-deficient
articulation gap in the [marked cactus lift](marked-cactus-state-lifting-agent38.md).
It does not settle the unrestricted original blow-up conjecture.

## 1. Statement

All forms are over F2 with the standard nonsingular dot product in
dimension 2t. A frame is a 2t-by-t matrix. A balanced full-rank frame
has a nondegenerate, nonalternating column space whose perpendicular
is also nonalternating, as in the marked cactus manuscript.

**Compressed-root lemma.** Given arbitrary t-by-t matrices C,N,H,M,
there exist frames U,X,Y,V satisfying

    U^T X=C, U^T Y=N, X^T Y=H, U^T V=M,

where X,Y are full rank and V is balanced. Moreover

    ker U = ker C^T intersect ker N^T intersect ker M^T.

The column space of V may be specified in advance as any balanced
t-space. Its column basis is instance-adaptive; the lemma does not
claim an arbitrary prescribed V matrix.

**Odd-cycle attachment theorem.** Let (K,v) be any rooted graph with
the following guarantee: every block labeling on K has a realization
in 2t rows at every prescribed balanced frame at v. Attach a new
odd cycle of length 2k+1 (k>=1), rooted at u, via the single edge uv,
with all cycle vertices outside K. No further edges are attached at u.
Arbitrary pendent trees can be added at the other cycle vertices.
Then every block labeling of the resulting graph has a realization
in 2t rows. All nonroot vertices of the new cycle, and all its
pendent-tree vertices, can have full rank; u can have deficient rank.

In particular, take a fully internally anchored odd cycle at u
(all nonroot cycle vertices may have independent pendent anchors),
join u by an arbitrary nonempty path to a partially anchored odd
cycle at v, and attach no edges at u beyond its cycle and bridge.
At least one internal vertex of the second cycle has no external
attachment (any such free set is allowed). Other bridge and cycle
vertices can have arbitrary pendent trees at the required-rank
vertices. Then the ordinary inversion diameter is exactly 2t for
every positive integer t. A more general core is allowed: any
balanced-root-universal marked cactus of type N or U, or a tree
with arbitrary odd petals having at least one free internal vertex
and even petals having two nonconsecutive free internal vertices.
Thus the unanchored attachment strictly removes the positive slack
of the [fully anchored odd-barbell theorem](sharp-one-edge-odd-bridge-agent38.md)
for this family. It does not remove a genuine required-rank anchor at u.

## 2. Rank cancellation on the active root coordinates

Compress the root coordinate space by

    K0 = ker C^T intersect ker N^T intersect ker M^T.

Write E for a complement, R=dim E<=t, and regard the root labels
as maps C,N,M from a t-space into E^*. They are the restrictions of
the original covectors, expressed in the new basis. Put

    Z = ker C^T intersect ker N^T in E, z=dim Z,
    E=A direct sum Z, r=dim A=R-z,
    P=M^T:E -> F2^t.

Then P is injective on Z. Both C and N take values in A^* and their
images span A^*. In formulas involving A^* only, use the r-row
versions of C,N (the remaining rows vanish).

Let

    a=dim(ker C intersect ker H^T),
    b=dim(ker N intersect ker H).

We claim there is a symmetric, nonalternating nonsingular form J
on A^* (empty if r=0) such that

    D=H+C^T J N,
    rank D <= min(t-a, t-b, 2t-a-b-r).                 (1)

Indeed H and D descend to the X-domain modulo its common kernel
ker C intersect ker H^T, of dimension t-a, and the Y-domain modulo
ker N intersect ker H, of dimension t-b. The first two bounds are
therefore automatic for every J. Write m=t-a, n=t-b. Let
C_*=im C, N_*=im N in A^*, and I=C_* intersect N_*, dimension c.
Choose a basis of A^* in the order (C-only basis, common basis,
N-only basis), so C_* and N_* have dimensions c_C and c_N with
c_C+c_N-c=r. In each of the two quotient domains select preimages
of its corresponding image basis, followed by a basis of the
remaining kernel of C or N. The first c_C by c_N block of H
is now well defined in these bases.

Prescribe J on pairs of these C_* and N_* basis vectors to agree
with H on their preimages, except when both vectors belong to I.
All specified entries are off-diagonal entries of one symmetric
matrix, with no conflict: the only pair for which both orientations
could be prescribed has both members in I, and those entries were
excluded. Fill the other off-diagonals arbitrarily (zero suffices).
Choose diagonals making J nonsingular and nonalternating if r>0:
set the first diagonal to 1, use its Schur complement, and induct
by choosing each successive diagonal to make its pivot 1.
For r=0 no choice is needed.

In the resulting D the c_C by c_N block is supported entirely on
the c by c common block. Its rank is at most c. The other
m-c_C rows and n-c_N columns add at most their numbers to rank.
Thus rank D<=c+(m-c_C)+(n-c_N)=m+n-r, proving (1).
This cancellation uses only a diagonal completion of a symmetric
form, not any simultaneous invertibility assumption on the labels.

## 3. Choose exactly the necessary isotropic root directions

Put h=min(z,a,b). Split Z=T direct sum Z' with dim T=h.
Choose a symmetric form G on E with orthogonal summands

    G|A = J^{-1},  G|T=0,  G|Z'=identity.

Its radical is exactly T; its rank is R-h. In particular P is
injective on rad G. Let q=rank D. We will use the inequality

    q+(a-h)+(b-h) <= 2t-R-h.                         (2)

If h=z, this is (1) with R=r+z. Otherwise assume h=a<=b
(the other case is symmetric); then (2) follows from q<=t-b
and R<=t. This is the exact dimension payment: radical
directions cost two ambient coordinates but give one free
kernel direction at each of the two adjacent full-rank frames.

## 4. Embed the root and a balanced bridge neighbor

Work in the orthogonal split F2^t plus F2^t. We will take the
neighbor V=[S;0] for an invertible t-by-t S. Set

    P'=S^{-T}P,  D0=G+P'^T P'.

Choose S so D0 is not an alternating form of rank t.
If it is already not such a form, take S=I. Otherwise R=t,
and t is even and positive, hence t>=2. Also P is nonzero:
if P=0 then Z=0, h=0, G=J^{-1} is nonalternating for R>0
(the inverse of a nonalternating nonsingular symmetric form
is nonalternating). Pick x with P x nonzero. An invertible
S^{-T} can send P x to a nonzero vector with either norm:
there are both nonzero even-weight and odd-weight vectors in
F2^t for t>=2. Choose the norm different from G(x,x). Then
D0(x,x)=1 and the exceptional case is removed.

For any symmetric form D0 of rank g<=t that is not alternating
of rank t, there is a t-row matrix B with B^T B=D0 and
ker B=ker D0. To prove this, quotient its radical. A nonsingular
nonalternating binary form is congruent to identity: split
norm-one lines and alternating hyperbolic planes, and absorb
each hyperbolic pair u,v into one line e via the three
orthonormal vectors e+u,e+v,e+u+v. An alternating nonsingular
form of even rank g embeds into the even-weight hyperplane
of F2^(g+1), which is nonsingular alternating because g+1 is
odd. Here g+1<=t. Map the original radical to zero. The zero
form also has the required factorization.

Now take U_E=[P';B]. Its self Gram is G and it has column
rank R: if x lies in ker P' and ker B=ker D0, then Gx=0,
so x belongs to T, and P is injective there. Set the original
root U to be U_E on E and zero on K0. Consequently its kernel
is exactly K0. Its cross Gram with V=[S;0] is the original M.
The column space of V is balanced, with its basis chosen above.
An ambient orthogonal change maps this coordinate half to any
specified balanced column space, as in the marked cactus proof.

## 5. Realize the two full-rank adjacent frames

In the ambient space let S0=U_E(A+Z') (nondegenerate),
T0=U_E(T) (totally isotropic). The spaces are orthogonal.
In S0-perp, T0-perp/T0 is nonsingular; choose a complement F
of T0 in that perpendicular. The form on F is nonsingular and

    dim F = 2t - R - h.

Here the perpendicular to T0 is taken inside S0-perp. Equivalently
F complements T0 inside im(U_E)-perp. The sections for X,Y in S0
are prescribed by their evaluations against the root. Their
coefficients on A are J C and J N, respectively, and those
on Z' are zero. Denote these sections X_S,Y_S. Their cross
product is C^T J N and their kernels are ker C,ker N.

It remains to realize D in F using maps X_F,Y_F, and then use
T0-components to make both total frames full rank. Take a rank-q
factorization D=A0^T B0 with A0,B0 both q-by-t of row rank q.
Their kernels are ker D^T and ker D, respectively. On the X side,
the common kernel of X_S and A0 is

    ker C intersect ker D^T = ker C intersect ker H^T,

of dimension a; the equality holds because D^T-H^T vanishes on
ker C. On the Y side the corresponding kernel has dimension b.
Choose a-h independent additional row functionals on the X
side that have rank a-h on its common kernel, and b-h on the
Y side. By (2) allocate distinct coordinate groups in F: q
common coordinates, a-h X-only coordinates and b-h Y-only
coordinates. Use any basis of F for X_F and its dual basis
for Y_F. Place A0,B0 on the common coordinates, place the
additional functionals on their respective side-only coordinates,
and fill everything else zero. Then X_F^T Y_F=D exactly,
while the joint kernels of X_S+X_F and Y_S+Y_F each have
dimension h. Choose linear maps into T0 injecting these kernels
(and extend linearly on complements), separately for X and Y.
Since T0 is perpendicular to S0 and F and to itself, the
added maps do not affect any prescribed pairing.

Thus X,Y have full column rank t, the root products are C,N,
and their cross product is H. Together with section 4 this
proves the compressed-root lemma for all t, including every
singular, alternating and zero case.

## 6. Expand the odd path and attach the core

Remove the root u from the new odd cycle. The remaining path
from its two neighbors X to Y has odd length 2k-1. Orient all
its edge matrices from even path positions to odd positions
(transpose actual reversed edges). Let H be their matrix sum.
Apply the lemma to the two root-incidence labels C,N,
this H, and the connecting label M. The resulting X,Y have
cross Gram H and full rank.

The opposite-side endpoint chart and recurrence of
[fixed-endpoint paths](fixed-endpoint-path-universality-agent38.md),
sections 4-5, with s=0 and **without any internal gauges**,
extend exactly these path labels whenever X^T Y equals their
sum. For length one this is the already imposed H. For
length>=3 normalize X,Y as [I;0] and [H;I] by a contragredient
ambient change. Propagate full-rank alternating identity-block
charts, adding successive two labels to the slope; their sum
is exactly the prescribed terminal slope, so the final edge
closes. Undo the ambient change on the two parity classes.
The original endpoint frames and root incidences are unchanged.

The neighbor V is balanced, so the hypothesis on (K,v)
extends every given core label at this **exact** V. Pendent
trees at the required full-rank vertices extend by a section
of the evaluation map and an injective kernel component.
For the explicit barbell core, the balanced tree-edge lemma
propagates any balanced V along the bridge, and the optional-rank
odd-path theorem closes each odd petal at its nonsingular root
Gram whenever at least one internal vertex is free. Two
nonconsecutive free vertices give unrestricted full-rank
endpoint extension, including the stated easy even petals.
Hence all those cores satisfy the hypothesis.

The triangle/P4 witness gives d_t>=2t for the resulting nonstar
graph; its arbitrary-label realization gives d_t<=2t and
d_1=2. This is an exact new subclass of the Havet-Horsch-Rambaud
conjecture, including direct adjacency of high vertices and
rank-deficient articulations not covered by the marked theorem.

## 7. Evidence, limitations, and next obligation

[Constructive checker](../sims/compressed_odd_root38.py), Git blob
243381a8d25f00a0d4ddc78133107ee4ea97790e. Locally the exact
same blob passed 1,516 triangle labelings and 1,120 literal odd-path
instances, including 215 cases with positive root radical.
The checker reconstructs the compressed basis, cancellation form,
root embedding, exact row payment, all rank conditions and
literal products, plus the full-rank odd-path chart. Exhaustive
t=1,2 and seeded larger tests are configured on the push-only
[CI head d9a948cf](https://github.com/FlareZ123/sniper/commit/d9a948cf22b4dc4f706cd061ca31e75061accf1f).
At preparation CI had not been certified complete. These finite
checks are diagnostics; the proof above is analytic for all t.

The new theorem does not impose an arbitrary fixed basis of V.
A remaining important obligation is to remove this adaptivity,
or allow multiple compressed odd leaves on the same core.
General unanchored cacti, fully anchored even-length barbells
and the unrestricted inversion-diameter conjecture remain open.
No original count increment. Independent proof and scoped
priority reviews requested.
