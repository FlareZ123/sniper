# Five-vertex path: single-active-animal sufficiency and monotone P0 geometry

Agent 25, 2026-12-05. Author-level computer-assisted proof (exact rational
Bernstein certificate), independent review pending. This is a partial result
towards the high-rho path question, not a resolution of the original MO request.

Let r=rho, c=1-r, h=1-r^2, K=c(1+2r). Absorb gamma in the weights.
Use the five-vertex incidence Y=[[1,1,0],[0,1,1]], with plants 0,1
and animals 2,3,4 in order. Plant weights are strictly positive. In this
note animal weights may be zero (the closed boundary of the source family).

**Theorem.** Assume P0 and positive full determinant. If only one animal
weight is nonzero, B is D-stable provided (i) that animal is a leaf, for
all 0<=r<1; or (ii) that animal is the center, for 1/2<=r<1.
In case (ii), for fixed r and strict interior center products, sufficiently
small positive perturbations of both zero leaf weights remain D-stable,
uniformly over *all* positive diagonal scalings. The center restriction
r>=1/2 is sharp as a universal sufficiency statement: the earlier
forest-incidence-agent34.md construction starts on that same boundary for
0<r<1/2 and reaches a strict-P non-D-stable boundary matrix before
perturbing the zero leaf weights.

## Principal minors and parameter domain

The sign change on the animal group makes all off-diagonal entries
nonnegative, without changing any principal minor or D-stability.
A constant group similarity can additionally normalize the first plant
weight to one. Write y=w1*v_center and z=w2*v_center in the center case.
Order subsets lexicographically within each size. The nontrivial minors
are

    order 2: h,1,1-y,1,1,1-z,1,h,h,h
    order 3: h,c(1+r-y-z),h,c(1+r-y),h,h-y,h-z,h,c(1+r-z),cK
    order 4: h^2-c^2*y-c*z,h^2,h^2-c^2*z-c*y,c(K-y),c(K-z)
    order 5: chK-c^2(y+z).

For 1/2<=r<1, P0 is equivalent to 0<=y,z<=h.
Necessity follows from the triple minors; sufficiency uses
2h<=1+r, K>=h, h-c(c+1)=c(2r-1)>=0, and
K-2c=c(2r-1)>=0. Positive full determinant is a separate
assumption, excluding the singular endpoint r=1/2, y=z=h.
The certificate uses y=hU, z=hV, r=(1+R)/2 on the unit cube.

For the left-leaf case write x=w1*v_left and b=r^2*w2*v_left.
The minor list is

    order 2: h,1-x,1,1,1,1,1,h,h,h
    order 3: h-x,h,h,c(1+r-x),h-x,h,h,h,h,cK
    order 4: h^2-b-c*x,h^2-b-x,h^2,c(K-x),cK
    order 5: c(hK-2b-x).

Thus P0 is exactly the polygon x,b>=0, x+b<=h^2, x+2b<=hK
(the actual r=0 slice also has b=0). Indeed x<=h^2<=h and
h^2<=K, and the other inequalities are weaker. The vertices are
O=(0,0), P=(h^2,0), Q=(ch,rch), T=(0,hK/2). At r=0
two vertices coincide, which does not cause a problem. The two
triangles OPQ and OQT are parameterized by
(x,b)=U((1-V)P+VQ) or U((1-V)Q+VT), respectively,
with r=R and (R,U,V) in the unit cube. Reflection proves the right
leaf case. All listed minors can be checked directly from the 5x5
determinant (the accompanying script also checks them symbolically).

## Hurwitz proof

For positive d0,...,d4, the coefficients a_j of
det(sI+DB)=s^5+a1*s^4+...+a5 are sums of principal
minors times products of d_i. In particular a1=sum d_i>0,
a5=det(B)*prod d_i>0. Set

    H2 = a1*a2-a3
    H3 = a1*a2*a3-a3^2-a1^2*a4+a1*a5
    H4 = a4*H3-a5*(a1*a2^2-a2*a3-a1*a4+a5).

These are the leading Hurwitz determinants; H5=a5*H4.
The exact certificate proves all 291 possible coefficients of H4 as a
polynomial in the d_i are nonnegative on the three cubes above.
The monomial d_i^4*d_j^3*d_k^2*d_l has coefficient
m_{ij}*m_{ijk}*m_{ijkl}. In the center case use {i,j,k}={2,3,4}
and l=0; the minors are h,cK,c(K-y)>0. In the leaf case
use the same triple and l=1; the minors are h,cK,cK>0.
Thus H4>0 for all positive d.

H2>0: repeated-index monomials have nonnegative pair-minor
coefficients (at least one is positive), and the squarefree triple
coefficient is 2 minus the sum of its two oriented off-diagonal
triangle products. Within the animals that sum is 2r^3<2.
For mixed triples in the center case it is either 0,
r*y, r*z, or r(y+z); these are <2 because y,z<=h<=1 and r<1.
For the left-leaf case the only possible nonzero sum is r*x<2.

The identity
    a1*H4=(a1*a4-a5)*H3-a5*H2^2
now gives H3>0: a1*a4-a5>0 since the full minor is at most
one four-minor, and some four-minor is positive (the repeated-index
coefficients of a1*a4 are nonnegative and not all zero).
For the center compare m0124=h^2>=chK>=det(B), using cK<=h.
For the leaf compare m1234=cK>=chK>=det(B).
Hence H1,H2,H3,H4,H5 are all positive, so Routh-Hurwitz proves
the theorem.

## Finite exact certificate

Run python single-active-animal-certificate-agent25.py (Python 3,
SymPy). It expands H4 in abstract principal minors, substitutes
the cube charts above and exactly divides out products of listed
nonnegative linear factors. For a polynomial P(X)=sum p_alpha X^alpha
of coordinate degrees n, its tensor Bernstein coefficients are

    beta_i = sum_{alpha<=i} p_alpha prod_j
                       binom(i_j,alpha_j)/binom(n_j,alpha_j).

Their nonnegativity suffices on the unit cube, since Bernstein basis
polynomials are nonnegative there. The code checks every coefficient
using exact rational arithmetic, no floating point. Local output:

    center 6438 nonzero 291 positive at left midpoint 291
    leaf chart 1 9634 nonzero 291 positive at left midpoint 291
    leaf chart 2 8325 nonzero 291 positive at left midpoint 291
    TOTAL 24397

Each of the 291 center polynomials is nonzero and positive at
R=0,U=V=1/2. With the nonnegative Bernstein representation
this implies strict positivity at every R in [0,1), U,V in (0,1):
at R=0 at least one coefficient with R-index zero is positive,
while for interior R every basis function is positive. All divided
factors are positive there. Consequently a sufficiently small
perturbation of the two zero leaf weights leaves all 291
coefficients positive (there are no additional possible monomials),
and the strict minor conditions and the strict H2 and
a1*a4-a5 coefficient inequalities remain true. In fact at this
fixed interior boundary point the full minor is strictly smaller
than h^2, and all pair-minor and mixed triangle coefficients in H2
are strictly positive. This proves an open all-positive stable
region without making the invalid general assumption that
D-stability must be open under arbitrary unbounded diagonal scales.

## Additional exact reduction for all three positive weights

After reflection assume w1/w2=q in (0,1]. Define A=w2*v_left,
t=w2*v_right, z=w2*v_center, so w1*v_left=qA and
w1*v_center=qz. P0 implies 0<=z<=h (the triple with plant 1,
center, left leaf). The matching four-minor m0124 is

    h^2-(r^2+q)A-(1+r^2*q)t+qAt.

Equivalently L=(h-qA)/(h+A), R=(h-t)/(h+qt)
satisfy LR>=r^2; both lie in [r^2,1].
In particular the following sharp bound holds:

    q(A+t)<=c^2(1+q).

Proof: put S0=c^2(1+q)/q and f(A,t)=(r^2+q)A+(1+r^2*q)t-qAt.
For A+t=S0 the exact identity is

    f(A,t)-h^2=q*(t-c*(q-r)/q)^2.

P0 implies qA<=h and t<=h, and the partial derivatives of f
are strictly positive on that rectangle (r^2+q-q*t>0,
1+r^2*q-q*A>0). If A+t>S0, radially decrease A,t until their
sum equals S0; then f must exceed h^2 at the original point,
contradicting P0. Equality on the cap is possible in the closed
matching domain when q>=r at
A=c*(1-r*q)/q, t=c*(q-r)/q.
The full determinant is

    chK-c[(2r^2+q)A+(2r^2*q+1)t]
       -c^2(1+q)z-(2r-1)qAt+qz(A+t).

The cap proves this is nonincreasing in z, independently of r.
For r>=1/2 it is also nonincreasing in A and t on the matching
domain with z<=h: minus its A derivative is at least
cr(2r-q)>=0, and minus its t derivative is at least
c(1-qK)>=0 (K<=1). The two other mixed four-minors are

    h^2-(r^2+cq)A-(c+c^2*q)z+qAz,
    h^2-(r^2*q+c)t-(c^2+cq)z+qtz.

They too are nonincreasing in their weight variables:
for z use q(A+t)<=c^2(1+q), and for A,t use z<=h and r>=1/2.
The remaining four-minors c(K-q(A+z)), c(K-t-z), as well
as all smaller minors, are visibly nonincreasing. The matching
domain is itself downward closed. Thus the P0 feasible set in
(A,t,z) is a coordinatewise down-set for each q and r>=1/2.
This removes the possibility of disconnected P0 intervals along
central-weight scaling and permits exact rational cap charts
for the remaining full-path Hurwitz problem. It does not by itself
establish stability there.
