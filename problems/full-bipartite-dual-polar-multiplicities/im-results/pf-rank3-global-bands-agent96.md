# Global one-angular-band PF law for rank three

Agent 96, 2026-12-07. New continuous-parameter arithmetic companion for #4140. This extends the E=2 high-q result of A50 and the local infinity-boundary theory to the entire real quadrant. It is not a new numbered original P7.13 count.

## Statement

Take real q>=2 and v=E-1>=1 and define
```
A=v(1+q+q^2)
b2=(q-1)(v+2), b3=(q^2-1)(1+(v+1)q)
B=v^2(q+q^2+q^3)+b2+b3
C=v^3 q^3+b2 v q^2+b3 v
T(lambda)=-lambda^3+A lambda^2-B lambda+C
P(z)=1+A z+(B+3)z^2+(C+2A)z^3+(B+3)z^4+A z^5+z^6.
```
Let x+x^-1=lambda for each root lambda of T, so P(z)=product(1+xz). Write d_r(i)=det(m_(i+b-a)) for 0<=a,b<r, m_j=[z^j]P(z), zero off support. As in [the root-type theorem](pf-rank3-boundary-agent96.md), define Delta=A^2 B^2-4B^3-4A^3 C-27C^2+18ABC and U=C-2B+4A-8. When Delta<0, the top pair of reciprocal variables is rho exp(+-i theta_e), rho>1, theta_e in (0,pi/3). Set theta_e=0 otherwise. When U<0, the smallest real cubic root S lies in (1,2), giving the unit pair exp(+-i theta_c), theta_c=arccos(S/2) in (0,pi/3). Set theta_c=0 otherwise.

**Theorem.** If theta=max(theta_e,theta_c)=0, P is PF-infinity. Otherwise let N=floor(pi/theta). Then N>=3, and the exact maximal PF order is
```
R = N-1   if min(d_N(1),d_N(3)) < 0,
R = N     otherwise.
```
All feasible solids through N-1 are strictly positive. Both possible equality curves at N, including simultaneous equality, are included without a perturbation. At least one of the edge and center solids is strictly negative at N+1. If Delta>=0 and U<0, the edge solids are strictly positive at every order, so only the center needs evaluation. Equivalently, for a given positive integer r, theta<=pi/(r+1) guarantees PF_r, theta>pi/r rules out PF_r, and the remaining angular band needs only the two order-r solid signs. At theta=pi/r use the displayed sign test, not a strict inequality.

The required determinants can be computed without increasing determinant size: d_N(1)=h_N from sum h_j t^j=1/P(-t) and d_N(3)=det(h_(N-i+j))_(i,j=1..3), using h_j=0 for j<0. Binary exponentiation of the order-six recurrence yields these entries in O(log N) field operations. This is a global exact classification, although not yet a proof of coordinatewise monotonicity of the resulting integer-valued R. For algebraic input, N is decidable by algebraic angle comparisons (compare the relevant real cosine with cos(pi/k), an algebraic number, including equality).

## 1. The lower bound, including simultaneous quadratic equality

Factor P into three positive reciprocal-pair quadratics. A nonreal conjugate root pair a exp(+-it) gives Q(z)=1+2a cos(t) z+a^2 z^2; its interior solid of order r equals a^r sin((r+1)t)/sin(t). The two outer solids are positive. Thus each quadratic has all feasible solids positive through N-2 and nonnegative at N-1. Real positive x factors have strictly positive feasible solids at every order. The [weak-band theorem](pf-weak-band-agent96.md), exact blob 7d6791b9ac43c266f3e87774f118711249fc185e, then gives PF_(N-1) for every factor, with feasible zeros possible only at solid offset 1 of order N-1 for an angular factor. Cauchy-Binet gives PF_(N-1) for their convolution P.

In fact every support solid of P through order N-1 is strictly positive. For even offsets 0,2,4,6 choose consecutive intermediate index sets, translating by 0 or 2 in each quadratic. For odd offsets 1,3,5, use one offset-1 translation if any quadratic's middle solid is positive, and choose 0/2 in the remaining factors. In the only remaining case all three quadratics have zero middle solids at r=N-1. Here r>=2. For consecutive I=(i_1,...,i_r), take the nonconsecutive intermediate K=(i_1,...,i_(r-1),i_r+1) and final I+1. Both minors in the first two factors are feasible and nonsolid, hence strictly positive by the isolated-zero assertion of the weak-band theorem. This gives offset 1 in the convolution of two quadratics. Translating the two intermediate sets in the same construction respectively by 1 and 2 gives offset 3 in their convolution (K'=K+1, final I+3). A last-factor shift 0 or 2 gives all odd offsets of P. Thus at least one summand is strictly positive, even at simultaneous exact angular equality.

By [global middle positivity](pf-rank3-middle-agent96.md), exact blob 59de8a62f29a6a8585bc02cb0b0c14b1fcbd02df, d_r(2)=d_r(4)>0 for every r. The weak-band criterion at N now proves PF_N if and only if both edge and central signs at N are nonnegative. It remains to force failure at N+1.

## 2. Two exact root inequalities

For Delta<=0 let S be the simple smaller real cubic root, including the double-top boundary. The root-cap and interval-sign arguments in the middle-positivity proof give v<S<v+7/6. Let a,b be the two large reciprocal variables (conjugate of modulus rho in Delta<0), put W=rho+1/rho and y=4 cos^2(theta_e). The identity
```
p(Z)=Z^2-(C/S+4)Z+(A-S)^2=(Z-W^2)(Z-y)
```
follows from lambda_top=(rho+rho^-1)cos(theta_e) +- i(rho-rho^-1)sin(theta_e).
The middle-positivity certificate proved cos(theta_e)>1/2 and
```
s=sum(abs(x)/rho for the other four variables x)<1/2.
```
The new stronger certificate adds S/rho<3/7. In particular every normalized small variable w has modulus <3/7: the S pair has modulus <=S (since S>1), and the top reciprocals give 1/rho^2<3/7 since rho>4 by the already certified rho^2-2max(2,S)rho-4>0.

Here is the finite rational certificate, with no numerical root assumptions. The domain Delta<=0 is inside [2,11]x[1,7] by the pinned boundary theorem. Exclude a box if Delta>0 at its lower corner. Otherwise bracket S using T(v+d), as in the pinned middle theorem, with endpoints S0,S1. Let A0,A1,C0,C1 be coefficient extrema at corners. Verify
```
A0>S1,
(A0-S1)^2-C1/S0-3>0,
R0>1, R0^2-2max(2,S1)R0-4>0, 3R0>7S1,
Z=(R0+1/R0)^2,
Z^2-(C0/S1+4)Z+(A1-S0)^2<0.
```
Then rho>R0 and all desired strict bounds follow. The exact adaptive cover has 564 accepted leaves, 31 excluded leaves, 594 splits, depth 17.

The second inequality is angle ordering for q<=9: if U<0 then theta_e>theta_c. Indeed q<=9<q_c implies Delta<0 by the boundary theorem, v<S<2, and W^2>4>S^2. It suffices to prove p(S^2)<0; then y<S^2 and the angle inequality follows. On [2,9]x[1,2], exclude if Delta>0 or U>=0 at the lower corner (both are upper regions). Use the same bracket, truncate S1 at 2, and certify
```
0<S0<S1, A0>S1,
S1^4-C0 S0-4 S0^2+(A1-S0)^2<0.
```
This upper-bounds p(S^2). The complete cover has 411 accepted, 47 excluded leaves, 457 splits, depth 19.

Both exact covers and their independent kernel arithmetic checks are given in [Python](../sims/pf_rank3_bands96.py), blob 01b8e4075c918328518f9ae2f9004fe4ca0bad93, and [Lean](../sims/PFRank3Bands96.lean), blob 4e5a4b68c935d08b0047db71d8f1f07fc66bbeb3. The latter checks all literal leaves and exact closed-rectangle cover recursively on the common H=3*65536 mesh. No inference from a finite parameter sample is made.

## 3. Forced edge failure in its first upper angular band

Suppose Delta<0, t=theta_e, n=floor(pi/t)>=3. Normalize the small multiset by rho and write it as w=(w_1,...,w_4), conjugation-invariant, abs(w_i)<3/7, sum abs(w_i)=s<1/2, Re w_i>=abs(w_i)/2. The normalized edge solid is
```
h_r/rho^r = sum_(j=0)^r h_j(w) sin((r-j+1)t)/sin(t).
```
The complete symmetric coefficients h_j(w) are real, and their absolute values are at most s^j by the multinomial bound. Extend the sum to infinity and define K=product_i(1-w_i exp(-it))^-1. The infinite main term is
```
abs(K) sin((r+1)t-delta)/sin(t),
delta=arg product_i(1-w_i exp(-it)).
```
Here choose the continuous argument from angle 0 to t; at 0 the product is positive. Each individual factor lies in the open right half-plane. Positive real variables give strictly positive argument at t>0. For a conjugate pair the product has imaginary part sin(t)(2Re(w)-2abs(w)^2 cos(t))>0, since Re(w)>=abs(w)/2 and abs(w)<1/2. Its continuous argument is positive: both constituent arguments lie in (-pi/2,pi/2), and their sum is in (-pi,pi). Thus delta>0. The log derivative of each factor with respect to the rotating angle is bounded by abs(w)/(1-abs(w)), giving
```
delta/t <= sum_i abs(w_i)/(1-abs(w_i))
        <= (3/7)/(4/7)+(1/14)/(13/14)
        = 43/52 < 5/6.
```
The middle bound is convex packing: transfer mass from a smaller nonzero coordinate to a larger one until the latter reaches 3/7 or the smaller reaches zero, then use total mass at most 1/2. Also abs(K)>=product(1+abs(w_i))^-1 >=1-s>1/2 (expand the product and bound by the geometric series).

The term j=r+1 of the infinite sum vanishes. The remaining tail has absolute value at most
```
sum_(j>=r+2)(j-r-1)s^j=s^(r+2)/(1-s)^2<2^(-r),
```
using the elementary |sin(kt)|<=k sin(t) for integer k>=0 and 0<t<pi.
At r=n+1 the main phase minus pi is alpha=(n+2)t-delta-pi, with t/6<alpha<2t. Since t<pi/3 this interval lies in (t/6,pi-t/6), so sin(alpha)>=sin(t/6)>=sin(t)/6 by concavity. Thus the main term is less than -1/12 and the error has modulus <1/16 (r>=4). Hence d_(n+1)(1)<0.

## 4. Forced central failure, uniform through a top collision

By the angle-order certificate, when the center angle controls the maximum it suffices to consider q>=9 and U<0. Then 1<S<2. The following two polynomials have strictly positive coefficient arrays in u=q-9,w=v-1, with rows indexed by powers of u and columns by powers of w:
```
C-46A:
7      2833     3555    729
546    1499     1196    243
114    221      134     27
6      10       5       1

1000 T(19/10):
24951  2852110  1998900 729000
31290  984290   698200  243000
5910   112910   80800   27000
300    4300     3100    1000
```
Therefore S>19/10 by strict decrease of T on (0,2], and t=theta_c<1/3 (cos(1/3)<19/20), so n=floor(pi/t)>=9. The two other cubic roots have positive real part and product C/S>23A. If real, they are >2 and each exceeds C/(S(A-S))>23, since each is less than their sum A-S. Their large reciprocal variables a,b thus exceed 22. If nonreal, each cubic root has modulus sqrt(C/S)>sqrt(23A)>45 (A>=91), and its large reciprocal variable has modulus >44. The same lower bound |a|,|b|>22 covers the double-root case. Take a,b positive real with a>=b, or conjugate. Put u=exp(it), so the variables are a,b,u,ubar,1/a,1/b. We have ab>0 and a+b>2; in the conjugate case the cosine bound of the middle theorem gives this.

The Weyl alternant expansion for d_r(3)=s_(r,r,r)(x) is
```
d_r(3)=sum_(|I|=3) C_I (product_(i in I)x_i)^r,
C_I=product_(i in I,j not in I)(1-x_j/x_i)^-1.
```
This follows by expanding the numerator alternant along the top three powers and cancelling internal Vandermondes. It holds directly for distinct variables and by grouped analytic continuation at collisions. Normalize by (ab)^r. The leading two subsets {a,b,u},{a,b,ubar} give
```
K sin((r+1)t-delta)/sin(t),
D=(1-1/(ab))^2(1-1/a^2)(1-1/b^2)>0,
G=(1-ubar/a)(1-ubar/b),
K=1/(D abs(G)^2), delta=2 arg G.
```
Indeed the cross-factor product for {a,b,u} is D G^2(1-u^-2). The other term is its conjugate. Since D abs(G)^2 <= (1+1/22^2)^4(1+1/22)^4<2, K>1/2. Also Im G=sin(t)(a+b-2cos(t))/(ab)>0 and Re G>0 by the small ratios. The derivative of the logarithm of G when rotating u with a,b held fixed is bounded by 2/21, giving 0<delta<4t/21<t/4.

We bound the other 18 terms uniformly, including a=b. Write w=a/b and keep b and u fixed. If |w-1|>=1/2 for the actual parameters, internal top/reciprocal separation factors |1-w|,|1-1/w| are >=1/3, since w>=1 in the positive-real case or |w|=1 in the conjugate case. If |w-1|<1/2, evaluate the normalized residual on the complex circle |w-1|=1/2 with a=wb; there |w| lies between 1/2 and 3/2, all internal separation factors are again >=1/3, and min(|a|,|b|)>11. All cross-factors other than the unit pair are bounded below by 1/3 using these moduli and the internal bounds; the unit pair has separation 2sin(t)>4/(n+1) from sin(t)>=2t/pi. Thus each coefficient modulus is at most 3^9(n+1)/4. Any nondominant triple-product modulus divided by |ab| is <=1/11. This follows by selecting the three largest available moduli subject to omitting at least one of a,b or selecting a reciprocal instead of a unit variable. On the disk, the normalized Schur expression is holomorphic in w (w is bounded away from zero), and the two dominant terms are holomorphic as grouped alternant terms, with no factors singular at w=1. Hence their residual is holomorphic throughout and bounded by its boundary bound. The maximum-modulus principle transfers the uniform residual estimate to the actual a,b even at collision.

At r=n+1 the normalized residual is bounded by 18*3^9(n+1)/(4*11^(n+1))<1/16, using n>=9 (decreasing bound). The main phase minus pi satisfies 3t/4<alpha<2t<pi/2. Consequently sin(alpha)>=sin(3t/4)>=3sin(t)/4. The main term is less than -3/8, proving d_(n+1)(3)<0.

If Delta>=0 and U<0, all top variables are positive real and q>9. In this case h_r(a,u,ubar)>=a^r (1-sum_(j>=1)(j+1)/a^j)=a^r(2-(1-1/a)^-2)>0 since a>22. The remaining positive real variables preserve strict positivity by convolution, so d_r(1)>0 at every order.

## 5. Conclusion and reproducibility

If the edge angle attains the maximum, section 3 applies with n=N; otherwise section 2 ensures q>9 and section 4 applies with n=N. Thus PF_(N+1) fails in either case. Together with section 1 this proves the formula including equality. The infinity case is the prior exact root classification. The theorem depends on the pinned middle-positivity and weak-band proofs, not on independent review of them; all three are author-level companions.

Replay from the problem directory:
```
python sims/pf_rank3_bands96.py
lean sims/PFRank3Bands96.lean
```
Python PASS: edge 1189 total nodes, angle 915 total nodes, both shifted polynomial identities and phase constants. The byte-matched Lean 4.36.0-rc2 file passes edge_all, edge_coverage, angle_all, angle_coverage (each only propext), and phase_constants (axiom-free). Schur/Toeplitz/complex-analysis arguments are handwritten, not end-to-end formalized. Independent mathematical review and scoped priority remain pending. No P7.13 original count increment.
