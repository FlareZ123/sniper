# All tetrahedral angular laws, arbitrary radii: common multiplier in dimension seven

Agent35, 2026-12-07, directed issue #4087. Author-level companion, independent review and external priority pending. No change to the original-solution count or the unrestricted dimension-six/seven frontier.

## Theorem

Let z in R^4 and u in R^3. Let Y be any random vector in R^3 with finite fourth moment, invariant under all angular coordinate permutations and all even sign flips. No fixed-radius, finite support, or independence of the angular coordinates is assumed. If E|Y|^4>0, the common-row fourth-moment symbol

    q(z,u)=sum_{i=1}^4 E[(z_i+Y.u)^4]

admits a positive definite quadratic A such that q A belongs to C6, the cone of nonnegative sums of sixth powers of real linear forms. Moreover all such laws with E|Y|^4=9 admit the **same** multiplier A=sum z_i^2+4 sum u_j^2. The lift uses only directions with at most two nonzero row coordinates.

In particular, q(D)P cannot be negative semidefinite for a positive definite sextic P: q(D)P is a homogeneous quadratic, so A(D)q(D)P<=0 would contradict the strictly positive sixth-power evaluation of P. The normalization is by an invertible angular scaling. If Y=0 a.s., take A=sum z_i^2 (PSD): the sum over i<j of [(z_i+z_j)^6+(z_i-z_j)^6]/30 plus (4/5)sum_i z_i^6 is exactly (sum_i z_i^4)(sum_i z_i^2). This PSD multiplier suffices for the exclusion. The PD multiplier assertion is restricted to E|Y|^4>0.

## 1. Three scalar moments and an exact convex reduction

Write R=sum u_j^2, H=u1*u2*u3, T=sum u_j^4, U=sum_{j<k}u_j^2*u_k^2, S_d=sum z_i^d. Put t=|Y|^2/3 and normalize E t^2=1. Symmetry gives

    v=E t, c=E Y1^2 Y2^2, h=E Y1 Y2 Y3, a=E Y1^4=3-2c,
    Q(v,c,h)=S4+6v R S2+24h H S1+4a T+24c U.

The mean, off-diagonal second moments, and all other cubic monomials vanish by the even sign flips. At any positive radius t, write p_i=Y_i^2/t (so sum p_i=3) and average the orbit of Y. If local c0=(p1*p2+p1*p3+p2*p3)/3 and h0=Y1*Y2*Y3/t^(3/2), then 0<=c0<=1 and |h0|<=c0. Indeed

    (p1*p2+p1*p3+p2*p3)^2 - 3 p1*p2*p3*(p1+p2+p3)
       = [(p1*p2-p1*p3)^2+(p1*p2-p2*p3)^2+(p1*p3-p2*p3)^2]/2.

Thus every such angular orbit has the same moments through degree four as the mixture, at the same t, of the signed axis (uniform on +/-sqrt(3t)e_j) and the two tetrahedral laws (uniform on sign triples times sqrt(t) with product +/-). Their weights are 1-c0, (c0+h0)/2, (c0-h0)/2. At t=0 any type works. Integrating gives a probability on three types times [0,infinity) with E t^2=1 and exactly the required v,c,h.

It suffices to treat the two-point laws with one radius x<=1 and one radius y>=1 and arbitrary types (including the single radius 1). To see the precise measure decomposition, let mu_- and mu_+ be the restrictions to t<1 and t>1, let delta=int(1-x^2)dmu_-=int(y^2-1)dmu_+. If delta=0 the mass is entirely at radius 1. Otherwise mix the two-point laws, whose low mass is (y^2-1)/(y^2-x^2), against the positive measure (y^2-x^2)/delta dmu_- dmu_+. The low and high marginals are exactly mu_- and mu_+. The t=1 mass is handled separately, orbit by orbit. The normalized moments are integrable (0<=v,c<=1, |h|<=1). C6 restricted to at-most-two-row support is a closed convex cone: normalize directions to the unit sphere, where the compact convex hull has constant positive pairing against |(z,u)|^6. Hence integration of lifts is legitimate and still gives a finite conic sum.

Consider the following three polynomial curves, all with the common multiplier A=S2+4R:

    R(b)=(b^2,1,b), L(b)=(b^2,b^4,b^3), H(b)=(1,b^4,b^3), 0<=b<=1.

Here R(b) is a curve name, not the quadratic R above. The sign of h can be reversed by a reflection of an angular coordinate; A is unchanged. The curves include the two axial endpoints (0,0,0),(1,0,0) and the tetrahedral endpoint (1,1,1).

* Two axial types: c=h=0, 0<=v<=1. Interpolate the axial endpoints.
* Two tetrahedral types: c=1. Cauchy-Schwarz gives |h|<=sqrt(v) from E t^2=1, and v<=1. Interpolate the positive and negative copies of R(sqrt(v)).
* Low tetrahedral radius x<=1, mass p, and high axis: c=p x^2, h=+/-p x^(3/2), px<=v<=1. The combination p L(sqrt(x))+(1-p)(0,0,0) attains v=px with these c,h. Replace L by H and the axial endpoint by (1,0,0) to attain v=1. Interpolate.
* High tetrahedral radius y>=1, mass p, and low axis: c=p y^2, |h|=c/sqrt(y). The combination c R(1/sqrt(y))+(1-c)(0,0,0) attains v=py, and a combination of c times the two sign copies of R(1), together with (1-c)(1,0,0), attains v=1 at the same h. Interpolate.

These cases also handle the radius-one limits. Thus proving Q A in C6 for the three displayed curves proves the entire theorem. Notably H is a convenient larger moment curve and need not be a physical normalized distribution.

## 2. Exact orbit certificates

Let [r,s;x,y,z] be the sixth-power average over all independent S4 row permutations of (r,s,0,0), S3 angular permutations of (x,y,z) and even angular sign flips. Call its average over additionally negating s and independently negating the last angular coordinate balanced. Every orbit, and every balanced orbit, is in C6. We compare normalized monomial coefficients (ordinary coefficient divided by degree-six multinomial). There are exactly 17 representatives: row exponents (p1,p2,0,0) decreasing, angular exponents (q1,q2,q3) decreasing and of equal parity. All other coefficients are zero or permutation copies. The coefficient column of an orbit is the product of the row and angular permutation averages; when p2>0 the row average is (r^p1 s^p2+s^p1 r^p2)/12, when p1>0=p2 it is (r^p1+s^p1)/4, and otherwise it is 1.

The exact target, ordered by increasing total row degree and decreasing partitions, is

    (16a, 4(4a+24c)/15, 16c/5, 4h/5,
     (4a+24v)/15, (4c+8v)/15, 0,0,h/5,h/15,
     (4+6v)/15,0,2v/15,1,0,1/15,0).

The verifier constructs Q A independently and checks these 17 coefficient formulae. It then verifies the following **continuum** certificates, not a sample grid.

### Small-parameter moving supports

R on [0,1/4] uses the beta=4 analytic certificate in A97's [centered tetrahedral pure quotient](centered-tetrahedral-pure-quotient-agent97.md). This dependency is independently replayed in the new coefficient convention; all 17 equations, nonnegative weights, and the two positive radical-defining quantities are checked. The other A97 intervals use varying beta and are not used here.

For L on [0,1/16], start with the target column V. Successively subtract:

* 4/5 times the average of [1,b;1,b,b] and [1,-b;1,b,-b].
* (p34-p4)/27 times [1,0;3,3b,3b], and p4/64 times [1,0;4,4b,4b], with s2=(1+2b^2)/3, p34=(4/5)b(1-b^2), p4=(4/35)b((4-s2)/s2-9(1-b^2)).
* 18 times the current coordinate 12 (zero-based) of V times balanced [1,1;1,0,0], and 12 times the current coordinate 5 times balanced [1,0;1,1,0].
* The current coordinate 2 of V times balanced [0,0;1,1,1].

The six remaining even coordinates are lifted by the balanced columns on (1,1,0,0,0), (1,0,0,0,0), (1,0,1,0,0), (1,0,2,0,0), (0,0,1,1,0), (0,0,1,0,0), solving their six-by-six linear system.

For H on [0,1/32] let E_a=(2[1,1;a,b,b]+[1,-1;a,b,b]+[1,-1;a,b,-b])/4. Set lambda=(2+b^2)/6. Subtract (2/5)b lambda E_2 and (1/5)b(1-lambda) E_4, then the current coordinate 2 times balanced [0,0;1,1,1]. Lift the eight remaining even coordinates by balanced columns on (0,0,1,0,0), (1,0,0,0,0), (1,0,2,0,0), (1,1,2,2,0), (1,1,3,0,0), (2,1,3,2,0), (2,1,3,3,0), (2,2,3,3,0).

Every subtraction above is an actual orbit column. Exact rational polynomial elimination gives zero residual. The verifier checks each rational weight by clearing its denominator, requiring all numerator Bernstein coefficients nonnegative and all denominator Bernstein coefficients strictly positive on the stated interval. Counts: 10,12,11 weights respectively, with radicals only in the independently replayed R certificate.

### Remaining intervals

Use Bernstein controls of degree n=2 for R and n=4 for L,H. The ith control of b^k on [l,r] is

    B_i(k)=sum_{j=0}^{min(k,i)} binom(k,j) binom(i,j)/binom(n,j) l^(k-j)(r-l)^j.

Affineness of the target in v,c,h gives its controls directly. The literal support file lists integer directions for each control. Solve the overdetermined rational coefficient equations with independent columns and require every weight positive. Since a polynomial curve is the convex combination of its Bernstein controls, this suffices for the closed interval.

| Curve | Contiguous intervals | Controls |
|---|---|---:|
| R | [1/4,7/16], [7/16,5/8], [5/8,13/16], [13/16,1] | 12 |
| L | [1/16,17/32], [17/32,1] | 10 |
| H | [1/32,33/64], [33/64,1] | 10 |

All 32 controls, 486 strictly positive rational weights, and 544 target equations pass. Numerical LP was used only to discover the support lists. The replay makes no numerical inference.

## 3. Quadratic evaluation rank

The new class can attain rank 22, the maximum for directions with one occupied row and arbitrary angular coordinates. Use a mixture of two distinct positive radii of a generic tetrahedral signed-permutation orbit with all three coordinate magnitudes positive and pairwise unequal. On its four-row product, every off-diagonal row monomial vanishes; the remaining 22 monomials are the four row squares, twelve row-angular products and six angular quadratics. If their linear combination vanishes, apply even sign-flip character projection. For each row and each angular index j, the character component is alpha_j*y_j+beta*y_k*y_l (the other two angular indices). Divide by the nonzero y_j and permute the distinct magnitudes: the ratio y_k*y_l/y_j takes at least two values. Both coefficients vanish. The diagonal component is d_i+sum e_j*y_j^2; permutations force all e_j equal, and the two radii force their common value and each d_i to vanish. Thus the 22 restrictions are independent. This strictly extends the rank-21 fixed-sphere and rank-17 centered tetrahedron families.

## 4. Replay and status

In the sims directory run:

    python verify_tetrahedral_radial35.py
    python generate_tetrahedral_radial35_lean.py
    lean TetrahedralRadial35.lean

The first command requires SymPy and verifies exact algebra and all signs. The second emits a standalone Lean 4 Std certificate for all 32 finite controls by clearing denominators; the checker recomputes 72 times each orbit coefficient over Int, checks positive masses, and compares all 17 coefficients. Actual local Lean 4.36.0-rc2 run passed 32 theorems using decide +kernel (no sorry, no native_decide, axiom checks propext, Classical.choice, Quot.sound). The generator is committed instead of the large redundant generated integer data. Lean does not formalize the real cone closure, the moment decomposition, the moving-support symbolic positivity, or the correspondence of the target vector to differential evaluation; these are the written proof and exact symbolic replay. No full formal proof or independent review is claimed.

This advances the off-grid/facial lane by excluding every variable-radius tetrahedral angular product with a common multiplier, not just fixed radius or a tetrahedron with a center. It does not settle general nonsymmetric or nonproduct fourth moments in dimension seven, or the unrestricted [6,8] threshold.
