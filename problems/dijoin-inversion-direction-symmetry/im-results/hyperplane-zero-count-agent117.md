# Hyperplane averaging for null graph intersections

## The bound

This gives a second finite counting refinement for the dijoin construction.
It bounds graph Lagrangians K with h|(K intersect W)=0 by averaging over
hyperplanes of W, with the exact radical intersection kept throughout.
The two cases below handle nonalternating and alternating h|R separately.
The proof uses the kernel notation and elementary rank facts of
`radical-constrained-rank-one-agent117.md`, but does not depend on that
paper's final rank-one count.

The implementation `hyperplane_zero117.py` retains the minimum with the
original fixed-type, fixed-radical-intersection null count. In the first
dominant n=45 comparisons it improves the old null bound by factors about
14 and 94. A smaller-order existence assertion still requires the complete
disjoint-rank sum. Literal diagnostics checked 7,484 original graph/form
parameter cases and 47,859 nonzero hyperplanes through n=4; all passed.

## 1. Common notation

Let Omega=h+h^T on W, dim W=d=2m+r, and R=rad Omega, dim R=r.
Let E,E' be the right and left kernels, dim E=dim E'=a, and let
A=E intersect E'=E intersect R, dim A=s0. Put

    C=h|R, rank C=c,
    b=r-s0-c, z=a-s0.

As before 0<=z<=min(m,2m-b). Set q_R(r0)=h(r0,r0), a linear function on R.
For U=K intersect W, fix dim U=t and ar=dim(U intersect R), and put
bp=t-ar. Null U are Omega-isotropic.

Let F(n,d,r,t,a,s,c,ar,type) denote an upper count for graph Lagrangians
having the displayed intersection dimensions and a null restriction, for
forms with those kernel/radical data. The implementation uses the previous
A143 section count with c and ar fixed. For an alternating radical form use
I(c/2,p) in its radical-isotropic stratum. For a nonalternating form use
I((c-1)/2,p) when c is odd and iso(c-1,1,p) when c is even. When type is
unspecified take the larger of the two allowed counts. All other section
and exact-extension factors are unchanged.

The counts are uniform in the position of W relative to the graph chart:
the all-Lagrangian avoidance bound and the graph bound SG(n-t) are both
valid for any fixed intersection U. Thus they also apply to each
hyperplane of the original W.

## 2. Restricting h to a hyperplane

Let Q be a nonzero functional and H=ker Q. Put u=rank(Q|E),
v=rank(Q|E'), each zero or one. The right nullity alpha of h|H satisfies

    alpha=a-1                 if u=v=1;
    alpha=a                   if exactly one is one;
    alpha in {a,a+1}         if u=v=0.                  (1)

To prove this directly, a right-kernel vector of h|H is an x in H with
h(.,x) a multiple of Q. The original kernel contributes E intersect H.
The equation h(.,x)=Q has no solution when v=1. When v=0 it has an affine
coset of E as solutions. If u=1, precisely half of that coset lies in H;
if u=0, either all or none does. This gives (1).

For Q uniform among extensions of q_R, put p0=2^-z. The probabilities of
u=0 and v=0 are p0. If P,P' are the images of E,E' in W/R and
j=dim(P intersect P'), the joint probability is

    tau=2^(-2z+j), 0<=j<=min(z,b).                     (2)

The affine consistency and bound on j were proved in the rank-one note;
they apply unchanged here. In the alternating-radical case Q ranges over
ann R, so they can also be read as elementary symplectic-annihilator
probabilities in W/R.

## 3. Nonalternating radical form

Suppose q_R is nonzero, and choose Q uniformly among its 2^(2m) extensions.
Every H=ker Q has polar radical R_H=R intersect H, of dimension r-1;
the symplectic dimension 2m is unchanged. The restriction C_H is alternating
of rank

    c_H=c-1 if c is odd, and c-2 if c is even.           (3)

Indeed let w be a characteristic vector of the nondegenerate part of C,
so C(w,.)=q_R. Its square is c mod2, by the trace identity in the rank-one
note. If c is odd then w is anisotropic, and its orthogonal complement is
nondegenerate of dimension c-1. If c is even, w is nonzero isotropic and
the restriction to w^perp has radical span(w) and rank c-2. The old kernel
of C remains, proving (3).

The common kernel of h|H contains A. It grows by one exactly when
Q=h(r0,.) for a vector r0 satisfying C(r0,.)=q_R and q_R(r0)=0. Thus the
extra event is impossible for odd c, and for even c it has exact probability

    p*=2^(b-2m).                                      (4)

On that event the restricted right nullity is a+1 and the common-kernel
dimension is s0+1. The proof is the hyperplane version of characteristic
radical elimination: all solutions form a translate of ker C, and their
images under h have 2^b distinct values. The event is contained in u=v=0.
Outside it the common-kernel dimension is s0.

For a fixed ar let F_H(alpha,sigma) be the fixed-ar null count with
parameters n,d-1,r-1,t,alpha,sigma,c_H and alternating radical type. Define

    x=F_H(a-1,s0), y=F_H(a,s0),
    z0=max(y,F_H(a+1,s0)), w=F_H(a+1,s0+1).

The mean count is bounded by

    (1-2p0)x+2p0 y+tau(x-2y+z0)+p*(w-z0),              (5)

where p*=0 for odd c, and tau ranges over

    max(2^-2z,p*,2p0-1)<=tau<=2^(-2z+min(z,b)).

Choose the endpoint that maximizes (5). For every null U, the condition
Q|U=0 is consistent with Q|R=q_R, and exactly 2^(2m-bp) choices Q satisfy
it. For those choices K intersect H=U, and U intersect R_H has dimension
ar. Therefore the original fixed-ar count is at most 2^bp times (5),
rounded down to an integer. The hyperplane count may also include K whose
intersection with W is larger; this is only an overcount.

## 4. Alternating radical form: two exact multiplicities

Now suppose q_R=0, so c is even. Identify V=W/R with its nondegenerate
symplectic form. Each nonzero vector x in V corresponds to the nonzero
functional Q_x=Omega(x,.), and H_x=ker Q_x has dimension d-1, radical
dimension r+1, and symplectic dimension 2(m-1). Its polar radical is the
inverse image of span(x) in W.

The image P_U of a null U in V is isotropic of dimension bp. Precisely the
x in P_U^perp give U subset H_x. This splits into two exact classes:

* x in P_U except zero: there are 2^bp-1, and the new radical intersection
  has dimension ar+1;
* x in P_U^perp outside P_U: there are 2^(2m-bp)-2^bp, and the new radical
  intersection remains ar.

Consequently, if A(arH) is any upper bound for the average over all
2^(2m) vectors x of the appropriate null count for H_x, assigning value
zero at x=0, then

    N_ar <= 2^(2m) A(ar+1)/(2^bp-1)                   (6)

when bp>0, and

    N_ar <= 2^(2m) A(ar)/(2^(2m-bp)-2^bp)             (7)

when bp<m. Take floors and the minimum with the old count. At bp=m only
(6) is used; at bp=0 only (7) is used. At m=0 there is no nonzero vector
to average, so retain the old count.

These are double-counting inequalities for the original graph family.
Every actual null K supplies exactly the stated number of hyperplanes;
the hyperplane-side upper count can include extra K without harming them.

## 5. Exact common-kernel growth frequencies

Let P,P' in V be the projected right and left kernels, each of dimension z.
Let Z in V be the symplectic dual image of the active radical pairing
ker C/A -> V*, so dim Z=b. The following intersections coincide:

    P intersect Z=P' intersect Z=P intersect P'=J,
    dim J=j<=min(b,z).                               (8)

For instance, if x is in P, choose e in E above it. Then h(e,.)=Omega(x,.).
If x is also in Z, choose r0 in ker C with h(r0,.)=Omega(x,.); e+r0 is in
E', so x is in P'. The other inclusions follow symmetrically and from the
kernel-intersection injection already used in (2).

For nonzero x the common-kernel dimension sigma of h|H_x is

    sigma=s0+1[x in Z]+1[x in P union P'].             (9)

The first increment counts new kernel vectors in the old R: h(r0,.) must
be a multiple of Q_x. An additional vector outside R exists exactly when
some lift of x is in E or E'; these lifts become common-kernel vectors on
H_x. Both conditions hold together exactly for x in J, by (8).

Thus, for x uniform in all V and with x=0 assigned no extra event, the
probabilities of increments one and two are exactly

    p1=[2^b+2^(z+1)-3*2^j]/2^(2m),
    p2=[2^j-1]/2^(2m).                               (10)

The undefined hyperplane at x=0 is assigned count zero. Keeping the
nonnegative generic upper term there is harmless.

## 6. Radical-rank distribution and a conservative joint average

Adjoin a lift of x to R. Its pairing with ker C is nonzero exactly when
x is outside Z^perp. Hence the radical rank c_H is c+2 off Z^perp.
On Z^perp one may orthogonalize the added direction against the
nondegenerate part of C, so c_H is c or c+1 according to whether its
square is zero or one. Since dim Z=b,

    Pr[c_H<c+2]=2^-b.                                (11)

At rank c the radical form is alternating; at c+1 it is nonalternating;
at c+2 either type may occur.

Here is an explicit upper average that needs no independence between
(1), (9), and (11). Write F(alpha,sigma,cc) for the corresponding fixed-arH
hyperplane count with n,d-1,r+1,t and the type just specified. Set

    x0=F(a-1,s0,c+2), y0=F(a,s0,c+2),
    z0=max(y0,F(a+1,s0,c+2)),
    Dc=max_[alpha in {a-1,a,a+1}, cc in {c,c+1}]
         (F(alpha,s0,cc)-F(alpha,s0,c+2))_+,
    Dj=max_[alpha in {a-1,a,a+1}, cc in {c,c+1,c+2}]
         (F(alpha,s0+j,cc)-F(alpha,s0,cc))_+, j=1,2.

For each admissible integer j in (8), combine (1)-(2), (10)-(11) to obtain

    A(arH) <= (1-2p0)x0+2p0 y0
       +2^(-2z+j)(x0-2y0+z0)+2^-b Dc+p1 D1+p2 D2.     (12)

This follows from a pointwise inequality: start with the generic
same-common-kernel count, add Dc on the lower-radical-rank event, and add
D1 or D2 on the corresponding common-kernel-growth event. The differences
are replaced by their nonnegative maxima. Therefore their correlations
cannot invalidate (12). Maximize (12) over j=0,...,min(b,z). Any unrealized
metadata in this finite range only enlarge the bound.

Equations (6)-(7) now give the implemented alternating-radical bound.
All divisions are exact rational operations followed by an integer floor;
none of the displayed approximate gains is used to accept a count.

## 7. Implementation and diagnostics

`zero_ar` is the fixed-type, fixed-ar version of A143's null count.
`nonalt_fixed_ar` implements (3)-(5); `alt_hyperplane_average` implements
(12), and `alt_fixed_ar` uses both multiplicities (6)-(7). `hyper_fixed`
retains fixed original a,s0,c,type; `hyper_at` takes the required range
maximum only at the end. Every fixed-ar result is minimized against the
old count before summation.

The independent diagnostic constructs literal binary h and every symmetric
graph Lagrangian through n=4. It checks all new count bounds. Separately it
enumerates each nonzero eligible Q, explicitly constructs ker Q, restricts
h, computes both kernels and its polar radical, and checks (1), (3), (9),
and the exact rank alternative behind (11). The run covered 7,484 graph
parameter cases and 47,859 actual hyperplanes without failure.

For n=45,d=70,r=20,t=35,a=30..31 the new/old null-count ratio is about
.0721664. For d=72,r=18,t=36,a=28..29 it is about .01064216. These are
comparisons of valid bounds at specified metadata, not stand-alone
existence theorems. The new alternating fixed-ar count can also replace F
inside the constrained rank-one average; this composition is acyclic
because the hyperplane count itself uses only the baseline section count.
