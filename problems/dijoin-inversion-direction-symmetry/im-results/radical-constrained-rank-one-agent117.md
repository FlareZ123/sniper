# Radical-constrained correction for rank-one restrictions

## Result and scope

This gives a new uniform upper count for graph Lagrangians K for which the
restriction h|(K intersect W) has rank at most one. The correction
functional is fixed on the polar radical instead of being averaged over all
linear functionals. Every corrected radical form is alternating. Keeping
the exact radical intersection through the averaging saves the large
overcount in the unrestricted rank-one correction.

The theorem is a finite binary linear-algebra and double-counting statement.
It does not rely on asymptotics, numerical optimization, or independence of
left- and right-kernel events. The application uses the existing A143
rank-zero count, specialized to a fixed alternating radical rank and a
fixed radical intersection. Literal diagnostics checked all required graph
intersections at n<=4, with exhaustive small forms and seeded samples of
larger forms: 7,484 parameter cases and 49,476 full restricted corrections.

## 1. Setup

Let W be a d-dimensional binary vector space, and h a bilinear form. Its
polar form Omega=h+h^T is alternating, with radical R of dimension r.
Write d=2m+r. Let

    E=ker h, E'=ker h^T, dim E=dim E'=a,
    A=E intersect E', dim A=s,
    C=h|R, rank C=c,
    b=r-s-c, z=a-s.

Here right kernel means h(w,e)=0 for all w, and left kernel means
h(e',w)=0 for all w. The identity A=E intersect R=E' intersect R follows
from Omega=h+h^T. Thus b>=0. The pairing of ker C/A with W/R has rank b.
The projected right kernel is contained in its annihilator, giving

    0<=z<=min(m,2m-b).

The bound z<=m is the usual isotropy of the projected right kernel. The
other bound also follows directly from its containment in a codimension-b
subspace of W/R.

On R the function

    q_R(r0)=h(r0,r0)

is linear. Let Q be uniform among all linear functionals on W extending
q_R. There are exactly 2^(2m) such Q. Set

    h_Q=h+Q tensor Q.

Its polar form remains Omega.

## 2. Exact correction multiplicity

Fix any collection of Lagrangian subspaces K in an ambient symplectic
2n-space containing W; in the application these are graph Lagrangians.
For U=K intersect W put dim U=t and dim(U intersect R)=ar, and write
bp=t-ar for the dimension of its image in W/R.

Since U is Omega-isotropic, h|U is symmetric. Over F2, a symmetric form of
rank at most one has a unique factorization

    h(u,v)=ell(u)ell(v),

where ell=0 is allowed. Indeed a nonzero rank-one symmetric matrix is
vv^T, and its diagonal entries recover v. Thus ell(u)=h(u,u).

The condition h_Q|U=0 is equivalent to Q|U=ell. This extension condition
is consistent with Q|R=q_R, since their restrictions to U intersect R
coincide. A functional specified on U+R has exactly

    2^[d-dim(U+R)]=2^(2m-bp)

extensions to W. Consequently, if N_ar(h) counts the K with the specified
t,ar and rank(h|U)<=1, and Z_ar(h_Q) counts those with h_Q|U=0, then

    N_ar(h)=2^bp E_Q[Z_ar(h_Q)].                         (1)

This is an exact double count, including rank zero. In particular no
separate rank-zero term is added to the right side. The unrestricted
functional average instead has multiplier 2^t and does not fix the
corrected radical form.

## 3. Corrected radical rank

The radical restriction is independent of the chosen extension:

    C_Q=C+q_R tensor q_R.

It is alternating. Its rank is

    c'=c-(c mod 2).                                     (2)

Here is an elementary proof including degenerate C. Since ker C is
annihilated by q_R, pass to a nonsingular c-dimensional complement and let
D be its symmetric matrix, q its diagonal vector, and w=D^-1 q. In F2,

    q^T D^-1 q
      =sum_i (D^-1)_ii D_ii
      =trace(D^-1 D)=c mod 2.

The off-diagonal terms cancel in both equalities. Thus D+qq^T has rank c
when c is even and c-1 when c is odd, by the rank-one update I+wq^T.
Adding the unchanged zero kernel proves (2). This avoids a classification
assumption about nonalternating symmetric forms.

## 4. Left- and right-kernel events

Let u=rank(Q|E) and v=rank(Q|E'); each is zero or one. Set p0=2^-z.
Because Q|R vanishes on A, restriction to either projected kernel is a
uniform linear functional, so

    Pr[u=0]=Pr[v=0]=p0.

Let P,P' be the images of E,E' in W/R, and j=dim(P intersect P'). Then

    Pr[u=v=0]=tau=2^(-2z+j),  0<=j<=min(z,b).            (3)

Consistency of the simultaneous zero conditions needs checking because Q
is affine, not uniform on all W*. If e in E and e' in E' satisfy
r0=e+e' in R, then h(r0,r0)=0: the two square terms and h(e',e) vanish by
the kernel conditions, while h(e,e')=Omega(e,e')=Omega(r0,e')=0.
Thus q_R vanishes on (E+E') intersect R, proving consistency.

To bound j, send a common projected vector to the class of e+e' in
ker C/A. This is well-defined and linear. It is injective: if e+e' lies in
A, then h(e,.)=h(e+e',.)=0, while e is already in E, so e lies in R and
the common projection is zero. Its target has dimension b. Therefore (3)
gives the rigorous interval

    2^-2z <= tau <= 2^(-2z+min(z,b)).                    (4)

The standard rank-one kernel calculation gives corrected right nullity

    a_Q=a-1                    if u=v=1;
    a_Q=a                      if exactly one of u,v is one;
    a_Q in {a,a+1}             if u=v=0.                 (5)

For completeness, write the update h_Q=h+QQ^T as a rank-one bordered
elimination. If Q is outside both column and row spaces, the rank rises by
one; if it is outside exactly one, the rank stays fixed; if it is in both,
the rank stays fixed or falls by one. Membership in those spaces is
exactly the annihilation of E' and E, respectively. This is also the j=1
case of the previously established kernel-fiber bound.

## 5. The exceptional common-kernel event

The common kernel of h_Q is its right kernel intersected with R. A vector
r0 in R belongs to it precisely when

    h(r0,.)=q_R(r0)Q.

If q_R(r0)=0, this is exactly r0 in A. An extra dimension can therefore
occur only when q_R(r0)=1 and Q=h(r0,.). Restriction to R requires

    C(r0,.)=q_R.

By the calculation in Section 3, every solution of this equation has
q_R(r0)=c mod 2. Hence no enlargement occurs when c is even. When c is
odd, the solutions form an affine translate of ker C, of dimension r-c;
their images under r0->h(r0,.) form an affine family of 2^b distinct
functionals, since the kernel of that map on R is A. They all extend q_R.
The exceptional event therefore has exact probability

    p*=2^(b-2m) if c is odd, and p*=0 if c is even.       (6)

On this event the new common-kernel dimension is s+1. Also a_Q=a+1:
choose the anisotropic radical vector r0 first in a basis and split its
one-dimensional h-orthogonal summand. Adding h(r0,.) tensor h(r0,.) kills
precisely that summand. This is an exact Schur complement, so the global
rank falls by one.

The exceptional event lies in u=v=0. Indeed Q=h(r0,.) vanishes on E by
the right-kernel condition and on E' because r0 is in the polar radical.
Outside it the common-kernel dimension is s. Thus tau>=p* in addition
to (4).

## 6. A uniform computable average

Let F(a0,s0,c0,ar) be any valid upper bound on Z_ar for forms on this fixed
W with right nullity a0, common-kernel dimension s0, and alternating
radical rank c0. Impossible states have upper bound zero. Put

    x=F(a-1,s,c',ar),
    y=F(a,s,c',ar),
    z0=max(y,F(a+1,s,c',ar)),
    w=F(a+1,s+1,c',ar) when p*>0.

The case probabilities and Sections 4-5 give

    E Z_ar(h_Q)
      <= (1-2p0)x + 2p0 y
         + tau(x-2y+z0) + p*(w-z0).                    (7)

Use the upper endpoint of

    max(2^-2z,p*,2p0-1) <= tau
       <= 2^(-2z+min(z,b))                             (8)

when x-2y+z0 is nonnegative, and the lower endpoint otherwise. This
maximizes the affine right side without assuming independence. Each
actual form has nonempty interval (8); impossible metadata can be discarded.

Multiplying (7) by 2^(t-ar), taking the integer floor, and summing over ar
gives a rank<=1 graph count by (1). Maximize over admissible original
a,s,c for a right-nullity interval, retaining the minimum with every older
bound. All arithmetic is rational/integer.

## 7. The rank-zero input F

The implementation `null_alt_ar` is the fixed-c, fixed-ar version of A143's
radical-section rank-zero count. It makes no new unproved geometric
assumption. In Section 3 of `radical-section-finite-bound-agent143.md`,
retain only strata s1,e,p satisfying ar=s1+e+p, fix c instead of maximizing
over it, and replace SymIso(c,p) by I(c/2,p), because the corrected radical
form is alternating of even rank c. Retain the same section-average,
annihilator, isotropic-subspace, and exact graph-extension minima.

The implementation also discards impossible z>2m-b using Section 1.
The original proof's quantities and extension factors are unchanged.
Thus the new correction argument can be audited separately from this
inherited rank-zero input.

## 8. Diagnostics and first quantitative comparisons

`test_constrained_rankone117.py` independently constructs literal binary
forms and all symmetric graph Lagrangians through n=4. It checks the new
fixed-metadata bound against actual counts for each intersection dimension.
It also enumerates every restricted functional Q and checks (2)-(6), both
marginal probabilities, the joint probability interval, and the exceptional
probability. All 7,484 graph cases and 49,476 correction cases passed.

For n=45,d=71,r=19,t=36, the new bound divided by the old unrestricted
rank-one bound is approximately .00093939 at right-nullity interval20..21,
and .000976564 at interval26..27. These numbers illustrate a finite
counting improvement; they are not yet a full smaller-order existence
claim. Full disjoint-rank integer sums remain the required application.
