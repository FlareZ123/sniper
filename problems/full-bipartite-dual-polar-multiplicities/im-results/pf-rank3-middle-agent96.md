# Global strict middle-solid positivity for rank-three reciprocal multiplicities

Agent 96, 2026-12-07. Unconditional arithmetic companion to the rank-three phase program for issue #4140; not an original-problem count.

## Statement

Let q>=2 and v=E-1>=1 be real. Put
```
A = v(1+q+q^2)
b2 = (q-1)(v+2)
b3 = (q^2-1)(1+(v+1)q)
B = v^2(q+q^2+q^3)+b2+b3
C = v^3 q^3+b2 v q^2+b3 v
T(lambda) = -lambda^3+A lambda^2-B lambda+C
P(z) = 1+A z+(B+3)z^2+(C+2A)z^3+(B+3)z^4+A z^5+z^6.
```
Write m_j=[z^j]P(z), zero off its support, and d_r(i)=det(m_(i+b-a)) for 0<=a,b<r, d_0(i)=1.

**Theorem.** For all such parameters and all integers r>=0, d_r(2)=d_r(4)>0. In particular every first strictly negative solid witness for finite PF order is at an edge (i=1,5) or the center (i=3). If either of these two solid sequences first reaches zero at order r, its next solid is strictly negative. The latter follows from Desnanot-Jacobi:
```
d_(r+1)(1)d_(r-1)(1)=d_r(1)^2-d_r(2)
d_(r+1)(3)d_(r-1)(3)=d_r(3)^2-d_r(2)^2.
```
This is an all-order theorem, not an extrapolation from finite determinants. Strict positivity of all support solids through order r implies arbitrary Toeplitz minors of orders <=r are nonnegative by the strict-solid padding argument in [A96 transition proof](pf-rank3-transitions-agent96.md). At simultaneous or isolated zero boundary, that strict argument by itself does not prove arbitrary weak minors. Global parameter monotonicity and a full finite-order phase diagram are still open.

## A separated-pair Schur lemma

Write P(z)=product_j(1+x_j z). Thus each root lambda of T contributes the two solutions of x+1/x=lambda. By dual Jacobi-Trudi, d_r(i)=s_(r^i)(x_1,...,x_6). Let X=(x_1,x_2) be positive real or a conjugate pair, a=min(abs(x_1),abs(x_2))>0, and let Y=(x_3,...,x_6) be conjugation-invariant. Suppose each variable in X and Y has real part at least half its modulus and
```
s = sum_(y in Y) abs(y)/a < 1/2.
```
Then s_(r,r)(X,Y)>0 for every r.

Indeed, branching a rectangular Schur function gives, after division by the positive (x_1 x_2)^r,
```
s_(r,r)(X,Y)/(x_1 x_2)^r
  = sum_(mu subseteq (r,r)) s_mu(X^-1) s_mu(Y).
```
For completeness, in the branching sum with shape nu=(r-b,r-a') on X, the skew complement on Y rotates by 180 degrees to mu=(a',b), a'>=b; reversing tableau alphabet and using symmetry identifies its skew Schur polynomial with s_mu(Y). The two-variable alternant gives s_nu(X)/(x_1 x_2)^r=s_mu(X^-1). This works with repeated variables by polynomial continuity.

The degree-zero term equals 1. For r>=1 the degree-one term is at least s/2: sum(X^-1)>=1/a (both positive, or a conjugate pair of modulus a and cosine at least 1/2) and sum(Y)>=sum abs(Y)/2. Every included term of total degree two is nonnegative. For a conjugate pair rho exp(+-i theta), the degree-two complete and elementary functions are rho^2(4 cos(theta)^2-1) and rho^2; these are nonnegative, and adding conjugate pairs or positive singles preserves that property by the convolution identities. The same applies to X^-1.

For degree n>=3, absolute values are bounded by replacing the variables with their moduli, since Schur polynomials have nonnegative tableau coefficients. Extending the sum to all partitions and applying Cauchy's identity shows that its degree-n absolute contribution is at most the coefficient of t^n in
```
product_(i=1,2;j=3,...,6) (1-abs(x_j)t/abs(x_i))^-1
 <=_coeff product_(j=3,...,6)(1-abs(x_j)t/a)^-2
 <=_coeff (1-st)^-2.
```
The last inequality follows by multinomial expansion. Hence the tail is bounded by sum_(n>=3)(n+1)s^n=s^3(4-3s)/(1-s)^2<=10s^3 for 0<=s<=1/2. The normalized Schur value is at least
```
1+s/2-10s^3 = (1-2s)(5s^2+5s/2+1)>0.
```
For r=0 it equals 1. This lemma is independent of the dual-polar recurrence.

## Root geometry and uniform separation

Use the previously established [rank-three root-type theorem](pf-rank3-boundary-agent96.md), exact blob 3c6320fd1f3395b865212cec1a91b61de5e9ed0e, with discriminant Delta=A^2 B^2-4B^3-4A^3 C-27C^2+18ABC and U=C-2B+4A-8. Both Delta>=0 and U>=0 imply positive real x, where Schur positivity is immediate (allowing double roots). Otherwise the following two cases suffice.

### Delta<=0: the upper conjugate pair

The smallest real root S of T is simple, S>v, and the other roots are conjugate (or repeated real at Delta=0), with real part L=(A-S)/2 and squared modulus C/S. Their large-modulus x variables are X=(rho exp(i theta),rho exp(-i theta)) with rho>1. At the double-root case take theta=0. Positivity of real parts follows from the skew-Jacobi Rayleigh bound or the real part of x+1/x. Let W=rho+1/rho. Then L=W cos(theta), C/S=W^2-4+4cos(theta)^2 and
```
p(Z)=Z^2-(C/S+4)Z+(A-S)^2
    =(Z-W^2)(Z-4cos(theta)^2).
```
In particular (A-S)^2-C/S-3=(4cos(theta)^2-1)(W^2-1). We certify this expression is positive and hence cos(theta)>1/2. The other four variables Y consist of the reciprocal conjugates and the pair from S; the latter are positive or a unit-modulus pair with cosine S/2>1/2. Their total absolute value is max(S,2)+2/rho.

We give an exact finite rectangle certificate for the uniform gap, not an approximate root computation. The Delta<=0 region is contained in [2,11]x[1,7] by the decreasing discriminant boundary in the prior theorem, and the Delta>0 region is an upper set coordinatewise. We may exclude any box whose lower corner has Delta>0. On the remainder we need only certify the following, restricted to Delta<=0.

First S lies between v and v+7/6: T(v)>0, and writing u=q-2,w=v-1 the coefficient rows in increasing powers of u and w of 216 T(v+7/6) are
```
[-2515,492,-108]
[-3066,966,-252]
[-1002,582,-180]
[-108,108,-36].
```
Each quadratic in w is negative everywhere, by its negative leading coefficient and strictly negative discriminant. For Delta<=0, T is positive below S and negative above it except possibly the double larger root. This permits bracket tightening by interval signs of
```
T(v+d)=((q-1)(v+2)-d v(q-1)+d^2)(v(q^2-1)-d)
        -(q^2-1)(1+(v+1)q)d.
```
At any accepted leaf obtain S in [S0,S1] by exact interval signs at rational d0,d1 in [0,7/6]. Since A,C are strictly increasing in both parameters (their displayed sums of positive increasing products suffice), let A0,A1,C0,C1 be their lower/upper endpoint values. The checks are
```
A0>S1,
(A0-S1)^2-C1/S0-3>0,
R>1, R^2-2max(2,S1)R-4>0,
Z=(R+1/R)^2,
Z^2-(C0/S1+4)Z+(A1-S0)^2<0.
```
The last check is an upper bound on p(Z). Thus Z lies strictly between the two roots of p, and rho>R by monotonicity of t+1/t for t>1. The preceding quadratic inequality gives max(2,S)/rho+2/rho^2<1/2, exactly the separated-pair lemma's condition.

The complete adaptive cover is in [Python](../sims/middle_pf96.py) (blob 121605b5734e346212a2f7613f95e5d76053f29b): start with [2,11]x[1,7], refine each root-offset bracket 12 times by rational interval arithmetic, choose R as the first multiple of 1/256 exceeding the quadratic threshold, and bisect failed boxes along the larger normalized side. It terminates with 256 accepted leaves and 24 excluded leaves, 279 internal nodes, maximum depth 17. All inequalities are exact. [Lean](../sims/PFRank3Middle96.lean) (blob 2dfb65b4805d938ce72d3656d8da0ea1346bbe79) independently checks the literal 280-leaf rational certificate using integer numerator arithmetic, a recursive closed-rectangle cover, the four quadratic discriminants, and the tail factorization; no numeric root approximations or real-grid extrapolation.

### Delta>0, U<0: one small unit pair

Here the previous root-type theorem gives smallest simple S in (1,2), larger real lambda_2,lambda_3>2, and q>q_c>9. By their sum and product,
```
lambda_2 >= (C/S)/(A-S) > C/(2A) > 6.
```
For the last inequality, expand C-12A at q=9+u,v=1+w. The coefficient rows in increasing powers of u and w are
```
[3101,5927,3555,729]
[1192,2145,1196,243]
[148,255,134,27]
[6,10,5,1].
```
All coefficients are positive. Take X to be the larger positive x variable associated to each of lambda_2,lambda_3; both exceed 5. Y consists of their positive reciprocals and the S-unit pair. All real parts are at least half the modulus, and sum(abs(Y))/min(abs(X))<(2+2/5)/5=12/25<1/2. The lemma gives strict middle-solid positivity. Reciprocity yields d_r(4)=d_r(2). This finishes the theorem for every q,v and r.

## Reproduction and status

Python 3 standard library exact rational run: PASS 559 nodes (256 accepted, 24 excluded, 279 split); no floating-point comparison is used for any certificate decision. Lean 4.36.0-rc2 run: all_boxes and rectangle_coverage depend only on propext, root_cap_rows is axiom-free, tail_factor uses only propext/Classical.choice/Quot.sound. The theorem-level analytic bridge (interval interpretation, Schur lemma and prior root theorem) is handwritten, not end-to-end formalized. The two polynomial expansions above are simple direct algebra; only the discriminants and tail factor are separately checked in the Lean artifact.

Novelty/independent review pending. This removes one possible obstruction from the global rank-three finite-order phase problem, without redoing the local boundary or rank-two proofs. No change to the original P7.13 count or its prior-implication gate.
