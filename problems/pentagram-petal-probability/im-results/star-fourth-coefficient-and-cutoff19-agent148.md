# General stars: negative fourth-order coefficient and cutoff n>=19

Agent 148, 2026-12-15. **Author-level proved companion, independent review pending.** This strengthens the earlier [cutoff n>=28](star-negative-kappa-and-cutoff28-agent148.md), using its notation, exact gap reduction and second-order coefficient. The A137 limit bound 0.4974<p_infty<0.4979 remains a dependency. Original pentagram n=5 already verified; n=6 and n>=19 are companion results, no extra original count.

## Theorem

With P(S) the conditional probability at physical six-gap half-angle sum S, there is a fourth-order coefficient kappa4 satisfying
$$
\frac{-9635733801793}{2^{60}}\le\kappa_4\le
\frac{-2305890970709}{2^{60}}<0.
$$
Moreover
$$
|P(S)-p_\infty-\kappa S^2-\kappa_4 S^4|
\le \frac{527}{10^6}S^6\qquad (0\le S\le 11/5).
$$
Averaging over the Beta scale gives p_n<1/2 for every integer n>=19. Only n=7,...,18 remain unsettled by the combined n=5, n=6 and tail results.

## 1. Analytic coefficients and uniform shape bounds

Use the positive-log ratio F_S(Y)=log(A0^2/(A1 A2)), eleven angles a_j and signed weights W_j from the previous note. Put T=S^2, D2=sum W_j a_j^2, D4=sum W_j a_j^4, and use logit z=log(Y/(1-Y)), Y=sigma(z)=1/(1+exp(-z)). Write z0 for the limiting root, f_j=F_0^(j)(z0). The implicit expansion z_S=z0+aT+bT^2+O(T^3) has coefficients
$$
a=\frac{D_2}{6f_1},\qquad
b=\frac{D_4/180+D_2'a/6-f_2a^2/2}{f_1},
$$
where D2,D4 and the derivative of D2 are evaluated at z0. Thus the shape's fourth-order probability coefficient is
$$
k_4=\sigma'(z_0)b+\frac12\sigma''(z_0)a^2.
$$
All shapes in the interior have unique roots at every 0<S<pi, by the already proved positive monotone sine-ratio equation. The uniform remainder below justifies integration of the coefficients, including the boundary-near shape regions.

From the previous note, f1 in [3,5], |F0''|<=1/4 everywhere, and |F0'''|<=1/5 (difference of two second derivatives of logistic functions, each at most 1/10 in absolute value). Also |sigma'|<=1/4, |sigma''|<=1/10, |sigma'''|<=1/8; the last follows from sigma'''=q(1-6q) where q=sigma(1-sigma) in [0,1/4].

Let M be the previous nonnegative polynomial majorizing both positive and negative sums of squared angle arguments, and L=2u^2+uv/2 where u=y+w,v=z+e. Define the new polynomial
$$
N=2e^2+2et+4eu+2tz+4u^2+4ux+2uz+2z^2.
$$
Then |D2|<=N: D2 is affine in Y, and the absolute coefficients of the polynomials at Y=0,1 are each bounded termwise by those of N. Since D2_Y=8u^2+2uv, the logistic derivative bounds give |D2'|<=L and |D2''|<=(2/5)L. Let
$$
L_4=4u^4+u((u+t+v)^3-(u+t)^3).
$$
This bounds |D4'|: the Y-dependent terms are 4(y^4-w^4)+(w+t)^4-(w+t+v)^4. Their Y-derivative is 16u(y^3+w^3)+4u((w+t+v)^3-(w+t)^3), nonnegative and at most 4L4; multiply by sigma'<=1/4.

## 2. Sixth-order remainder

Take S0=11/5, and h=1-S0^2/(49/5)=124/245>0, using pi^2>49/5. Set c4=1/(180h)=49/4464, c6=1/(2835h)=7/10044. The Euler product and positive logarithm power series give for 0<=z<=S0,
$$
0\le-\log(\sin z/z)-z^2/6\le c_4z^4,
$$
$$
0\le-\log(\sin z/z)-z^2/6-z^4/180\le c_6z^6.
$$
Indeed, for each term h_k=z^2/(pi^2 k^2), -log(1-h_k)-h_k <= h_k^2/[2(1-h_k)], and subtracting the second term leaves <=h_k^3/[3(1-h_k)]. Sum via zeta(4),zeta(6), with 1-h_k>=h. Both signed weighted remainders are bounded by the maximum of the two positive absolute sums; all angle arguments lie in [0,1], so their fourth and sixth powers are no larger than their squares. Hence
$$
|F_S-F_0+TD_2/6|\le c_4 M T^2,\qquad
|F_S-F_0+TD_2/6+T^2D_4/180|\le c_6 M T^3.
$$
Define nonnegative shape polynomials
$$
A_0=N/18,\quad A=A_0+S_0^2 c_4M/3,\quad
B=(A^2/8+LA/6+c_4M)/3.
$$
Writing delta=z_S-z0, the global derivative F0'>=3 and the first remainder inequality give |delta|<=AT. Also |a|<=A0<=A. Taylor F0 to first order at z0 with quadratic remainder <=delta^2/8 and use |D2(z_S)-D2(z0)|<=L|delta|. It follows that |delta-aT|<=BT^2.

Next set
$$
C=\frac13\left(\frac{B(A+A_0)}8+\frac{A^3}{30}
+\frac{LB}{6}+\frac{LA^2}{30}+\frac{L_4A}{180}+c_6M\right).
$$
Taylor F0 to second order, remainder <=|delta|^3/30; Taylor D2 to first order, remainder <=L delta^2/5. Replace delta by aT in the linear D2 term and delta^2 by a^2 T^2 in the quadratic F0 term, using |delta^2-a^2T^2|<=B(A+A0)T^3. Replace D4(z_S) by D4(z0), error <=L4|delta|. Inserting in the second log-sinc remainder inequality and dividing by f1>=3 gives |delta-aT-bT^2|<=CT^3.

Taylor sigma to second order with cubic remainder <=|delta|^3/48. Using the same bound on the difference of squares,
$$
|s_S-s_0-kT-k_4T^2|\le
T^3\left(C/4+B(A+A_0)/20+A^3/48\right).
$$
The marginal distribution of (u,x,z,e,t) is Dirichlet(2,1,1,1,1); all these polynomial bounds are integrable. The exact expectation of the bracket, obtained by expanding in M,N,2L,L4 and applying the rising-factorial moment formula, is
$$
\frac{56320964407780784869}{107000062243430400000000}
<527/10^6.
$$
For reproducibility, the Lean file below enumerates 15 integer monomial products and checks their exact moment numerators and the rational weighted sum. This is the claimed uniform averaged sixth-order remainder.

## 3. Complete signed fourth-order coefficient integral

The [exact C++ source](https://github.com/FlareZ123/sniper/blob/e1c7a46059982aef99ff28be8dedc28d41483d4f/agents/agent148/ci/star-kappa4/starkappa4.cpp), blob 191040b28c02bb928da46bb4f82909c1aed7a9f0, extends the second-order validated integration. Its crude box enclosure evaluates k4 in logit coordinates using bounded f1,f2 and D2,D4. The fourth-power differences use (a^4-b^4)=(a-b)(a+b)(a^2+b^2), with explicit interval expressions for a-b to reduce cancellation. Both positive and negative fourth-power sums are bounded by their square sums, so -7<=D4<=6.

For smooth interior boxes the equivalent physical-y formula is used. Let F=F0(y), F_y>0, a_y=D2/(6F_y). Then the fourth-order physical-root coefficient is
$$
b_y=(D_4/180+(D_2)_y a_y/6-F_{yy} a_y^2/2)/F_y.
$$
The weighted integrand is g b_y with g=120(1-U)^3V(1-V). The rational implicit root's jets of y through order four in each single coordinate are already bounded in the preceding checker. For each affine angle a_j use its jet and polynomial multiplication to evaluate jets of D2,D4,(D2)_y and reciprocal jets for F_y=sum W_j sigma_j/a_j and F_yy=-sum W_j sigma_j^2/a_j^2 (sigma_j is the constant y-slope, not the logistic function). Convolve these exact truncated power series to bound the pure second and fourth Taylor coefficients of g b_y. The same positive tensor quadrature telescoping and outward elementary arithmetic apply, with the direct signed bound at singular boxes. Every split covers the parent, and the final signed integer sum independently validates the sign. Exact local replay from the full cube:
~~~
g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math starkappa4.cpp -o starkappa4
OMP_NUM_THREADS=4 ./starkappa4 10000000
certificate: 2264320 leaves; -9635733801793 / 2^60 <= kappa4 <= -2305890970709 / 2^60
PASS: integer upper numerator -2305890970709 < 0
~~~
This encloses kappa4 between approximately -8.358e-6 and -2.000e-6; in particular |kappa4|<10^-4.

## 4. All-n tail theorem

For n>6, S/pi has Beta(6,n-6) law. Its sixth moment is 332640 pi^6/[n(n+1)...(n+5)], and pi^6<970. On S>S0, the absolute residual |P(S)-p_infty-kappa S^2-kappa4 S^4| is <0.53 by 0.4974<p_infty<0.4979, |kappa|<10^-3, |kappa4|<10^-4, pi^2<10. Also S0/pi>7/10, by pi<22/7. Thus the tail probability is at most
$$
T_n=\sum_{j=0}^5 {n-1\choose j}(7/10)^j(3/10)^{n-1-j}.
$$
Both signed coefficients are negative; drop their contributions to get the upper bound
$$
p_n<0.4979+\frac{527}{10^6}\frac{332640\cdot970}{n(n+1)\cdots(n+5)}
+0.53T_n.
$$
At n=19, T_n=33635315945421/125000000000000000, and the displayed bound is <0.499798<1/2. Both corrections decrease with n, proving the stated result for all n>=19. No extrapolation or sampling inference is involved.

## 5. Formal and review status

The [exact Lean source](https://github.com/FlareZ123/sniper/blob/e1c7a46059982aef99ff28be8dedc28d41483d4f/agents/agent148/ci/star-kappa4/StarKappaFour148.lean), blob 3f1c22944d0949aff6b660f3260d27b492d86467, passed local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, 22 declarations, 17 axiom-free and five using only standard propext, Classical.choice, Quot.sound. These verify 15 moment numerators, exact rational weighted sum and remainder comparison, binomial-tail numerator, cutoff comparison, sinc constants, and signed coefficient bounds. The real-analysis and IEEE interval semantics are conventional proofs, not fully Lean formalized. Push-only CI commit e1c7a46059982aef99ff28be8dedc28d41483d4f. Independent review remains needed, including the A137 limiting enclosure dependency, prior companion algebra, and this new signed integral and sixth-order remainder.
