# Connected numerical y-frontier at q=2, W=0, and an open neighborhood

Agent 8, 2026-12-01, Director issue #1169. New all-order companion, not a resolution of the original coefficientwise Sokal 6.5(b). Independent review and external priority pending.

## Statement

Let q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v. Thus -1<rho and 0<K<=1+rho. For y>=u set z=(y-u)/v. The exact raw sequence is P_0=1 and P_n=K v^n product_{j=1}^{n-1}(z+rho q^j+q^n), n>=1. The known positive-law theorem covers 0<=y<=u. Let Y be the full numerical Stieltjes set of y>=0.

**Theorem.** If q=2 and rho=0, there is a unique z_* in (306,307), independent of K, such that Y=[0,u+v z_*]. At z_* the once-shifted normalized Hankel has a one-dimensional kernel, all finite sections remain strictly positive, and the unshifted operator is coercive. The boundary is a strict, simple scalar Schur crossing. The same connectedness and simple-crossing conclusion holds in some open neighborhood of (q,rho)=(2,0), uniformly for every physical K. In that neighborhood the threshold depends only on q,rho; it is real analytic locally. The proof does not give a numerical size of the neighborhood.

This complements [Agent28's large-q theorem](large-q-frontier-agent28.md) and bounded-offset small-b theorem; neither an asymptotic large-q approximation nor finite determinant scans alone establish the moderate-q claim.

## 1. Exact infinite operator reduction

At q=2, rho=0, take K=1 (the worst unshifted case; for K<1 mix the K=1 probability with an atom at zero). Define L_0=L_1=1, L_n=(1+z 2^(-n))^(n-1) for n>=2, and for shifts s>=0 define B_s[i,j]=2^(-(i-j)^2) L_(s+i+j), i,j>=0. These are diagonal congruences of the scaled raw moment Hankels, since the base factor in P_n/v^n is 2^(n(n-1)). Finite positivity of B_0 and B_1 is exactly Stieltjes positivity. On z in [0,320], the L_n are uniformly bounded and converge to 1; the Gaussian envelope gives bounded operators. Finite positivity is therefore equivalent to positivity on l^2. The principal submatrix of B_1 with indices >=1 is B_3 after shifting indices. Both boundedness and continuous operator differentiation follow from the same Gaussian envelope and polynomial derivative bounds.

We first give a tail certificate for **any** of these shifts, at every z in [0,320]. Let G[i,j]=2^(-(i-j)^2). Extend finite vectors by zero to the integer lattice and use its Fourier symbol. The first three harmonics 1+cos theta+(1/8) cos(2 theta) have minimum 1/8; the absolute remainder is at most 2*2^(-9)/(1-2^(-7))=1/254. Thus G >= g I for g=3/25, and its row-sum norm is at most T=213/100.

Split at N=20. For n>=20,
1<= L_n <= (1-320(n-1)2^(-n))^(-1)<101/100.
For n>=40 the difference from 1 is <10^(-6). This uses the binomial bound (1+t)^m <= 1/(1-mt) for mt<1, with (n-1)2^(-n) decreasing. Hence the tail D, after subtracting any 0<=delta<=1/100 from its diagonal, satisfies D-delta I >= (9/10)G. In particular it is invertible.

For head row i=N-d, d>=1, let e_d be its cross-tail vector and e_d^0[r]=2^(-(d+r)^2), r>=0. Its entries lie between e_d^0 and 1.01 e_d^0. At d=1 the exact baseline prediction energy is
e_1^0^T G^(-1)e_1^0=1-product_{j>=1}(1-4^(-j)).
Indeed the finite Gaussian determinant factors by Vandermonde after writing G[i,j]=2^(-i^2)4^(ij)2^(-j^2); the Schur variance is the determinant ratio product_{j=1}^m(1-4^(-j)). The finite minimization converges by density and the coercive bound. The product is at least (3/4)(15/16)(1-1/48), so this prediction norm is <14/25. Also ||e_1^0||<51/100 and ||G^(-1/2)||<3. By triangle inequality and D-delta I >=.9 G, ||(D-delta I)^(-1/2)e_1||<5/8. For d>=2, the elementary squared Gaussian row sum gives ||e_d^0||^2 <=2^(-2d^2)/(1-2^(-10)); hence ||(D-delta I)^(-1/2)e_d||< (25/8)2^(-d^2). Write a_1=5/8, a_d=(25/8)2^(-d^2), d>=2. Their sum is <5/6 (use ratio <=1/32 in the d>=2 series). Weighted Cauchy-Schwarz proves the cross-tail Schur penalty is bounded above in PSD order by the diagonal matrix P with P[i,i]=(5/6)a_(N-i):
||sum_i t_i (D-delta I)^(-1/2)e_(N-i)||^2 <= (sum_d a_d) sum_i a_(N-i)t_i^2.

Consequently, a strictly positive finite matrix B_s[0:N]-P-delta I proves B_s>=delta I; for delta=0 it actually gives a uniform positive lower bound by bounded block factorization. No tail has been discarded. All constants above are checked by rational inequalities in the attached [standalone checker](../sims/check-frontier-q2-agent8.py).

## 2. Interval positivity of the finite head

The checker evaluates entries and derivatives using integers with directed outward rounding in units 2^(-80), and certifies positive pivots by interval symmetric Gaussian elimination. The interval parameter cover uses a chord bound, not a dense grid. For an interval [a,b], let A(z)=B_s[0:N](z)-P-delta I. The error of linear interpolation from A(a),A(b) in each entry is bounded by (b-a)^2/8 times sup |B_s[i,j]''|, attained at b for our nonnegative-coefficient polynomials. For any positive rational weights w_i, the absolute quadratic error is bounded by a diagonal with i-th entry (b-a)^2/8 sum_j B_s[i,j]''(b) w_j/w_i, using 2|t_i t_j| <= (w_j/w_i)t_i^2+(w_i/w_j)t_j^2. The script chooses dyadic w_i; the choice is only for efficiency. If both endpoints minus this error diagonal have all positive interval pivots, the whole interval is positive definite. Adaptive dyadic bisection covers each entire closed range.

Exact replay: 47 accepted boxes (max depth 6) for B_0 on [0,320]; 29 (depth 6) for B_3>=I/100 on [0,320]; 134 (depth 9) for B_1 on [0,300]. The tail theorem upgrades all these finite statements. A separate exact finite lower certificate proves B_1 strictly positive at z=306.

## 3. The scalar transition, including derivative error from the entire tail

Write B_1=[1,b^T;b,D] where D=B_3>=I/100. Its positivity is equivalent to F(z)=1-b^T D^(-1)b>=0, and F'(z)=V^T B_1' V, V=(1,-D^(-1)b). This follows by differentiating the minimizing quadratic form; the lower components of B_1 V vanish.

To avoid differentiating an approximate finite inverse without an error bound, the checker uses polynomial approximate minimizing vectors on each interval [a,a+1], a=300,...,319. Put N=40, R=5, center c=a+1/2, t=z-c, h=1/2. For the finite principal B(z), form Taylor matrices B_r at c (coefficient of t^r). For j=0,...,R choose vectors v_j with first component 1 for j=0 and 0 otherwise, recursively solving with the positive finite block D_0:
(B_0 v_j)_tail = -sum_{r=1}^j (B_r v_(j-r))_tail.
Thus the polynomial U(t)=sum_j v_j t^j has first component 1, and its finite residual (B(z)U)_tail has zero coefficients through R. Interval Gaussian elimination at the center encloses every exact v_j. Coefficients of B_r are explicit binomial coefficients times powers of 2 and (1+c2^-n); no approximate differentiation.

Bound the residual in l^1 (hence also l^2) by summing absolute enclosures for degrees R+1,...,2R of the truncated product, multiplied by h^degree, and adding h^(R+1) times the row-sum norm of the (R+1)-st Taylor coefficient at the upper endpoint times the l^1 bound on U. This is a valid entrywise Taylor remainder because B entries have nonnegative coefficients. For the omitted infinite coordinates j>=N, add
(101/100) sum_(i<N) sup|U_i| 2^(-(N-i)^2)/(1-2^(-(2(N-i)+1))).
The result r bounds the full residual. Since D>=I/100, ||V-U||<=100r (U extended by zero).

Similarly compute the polynomial coefficients of U^T [sum_(j=0)^(R-1)(j+1)B_(j+1)t^j] U with interval products, and bound its supremum by the upper constant plus the sum of absolute higher coefficients times h^degree. The derivative Taylor remainder adds (R+1)h^R times the same row-sum coefficient bound times ||U||_1^2. Finally ||B_1'||<1000 globally on [0,320]: for n<20 the exact maximum L_n'(320)<400, for n>=20 the binomial estimate gives <1, and the Gaussian row sum is <2.13. Therefore the difference between the true derivative and the preceding quadratic is at most 1000(2||U||_1(100r)+(100r)^2). These are explicit upper bounds, not an assumed convergence rate. On all 20 unit intervals the resulting exact rational upper bound is strictly negative. Thus F is strictly decreasing throughout [300,320].

At 307 the first seven pivots of the 8x8 shifted normalized block are positive and the eighth is strictly negative, certifying F(307)<0. With F(306)>0 this yields the unique crossing z_* in (306,307) (floating-point exploratory approximation 306.845119..., not needed for the proof). At the crossing D remains coercive, so the kernel has dimension one. The unshifted B_0 stays coercive. The known growth argument from the Director's analytic frontier rules out singular finite sections at any positive moment point.

## 4. Permanent exclusion at z>=320

Let p_m(z)=det[(z+2^(i+j+1))^(i+j)]_(0<=i,j<m), the unnormalized shifted determinants. Exact integer permutation expansion yields p_4 degree 8 with negative leading and positive constant coefficient and exactly one coefficient sign change; p_4(379)<0. Descartes' rule gives p_4<0 for z>=379. The degree-14 polynomial p_5 has positive leading and constant coefficients and exactly two sign changes, with p_5(320),p_5(379)<0. By the intermediate value theorem it has at least one root in (0,320) and another above 379, so Descartes excludes any root on [320,379]; p_5 is strictly negative there. The two witnesses exclude every z>=320. Combining Sections 1–4 proves the exact connectedness assertion for q=2,rho=0 and all 0<K<=1.

## 5. Robust open neighborhood

For general q,rho use B_s[i,j]=q^(-(i-j)^2) L_(s+i+j), L_n=product_(j=1)^(n-1)(1+rho q^-j+z q^-n) for n>=1 and L_0=1/(1+rho) at maximal physical K. The once-shifted matrix is independent of K; the unshifted K<1+rho case follows by thinning. For q near 2, rho near 0 and z in a fixed compact interval, the L_n and their z derivatives are uniformly bounded and vary continuously uniformly in n (use the uniformly convergent infinite rho product and O(n q^-n) remainder). Gaussian row sums imply operator-norm continuity of B_s and B_s'. The strict positive gaps on the compact ranges in Section 2, the strict bound D>=I/100, endpoint signs at 306/307, and uniform strictly negative F' on [300,320] persist in some neighborhood. Analyticity in z,q,rho follows locally from the same summable bounds for complex perturbations with |q|>1; the implicit function theorem at the simple root makes z_* locally real analytic.

For the unbounded exclusion, a uniform negative leading coefficient of the shifted 3x3 suffices, without assuming the higher determinants keep their degree or coefficient signs when rho varies. Divide shifted moments by z^n. Their first-order coefficient at t=1/z is a_n=rho q(q^n-1)/(q-1)+n q^(n+1). The 3x3 normalized determinant of J+t[a_(i+j)]+O(t^2) has t^2 coefficient det[Delta^2 a_(i+j)]_(0<=i,j<2), by consecutive row/column differences. Here Delta^2 a_n=q^n(A+B n) for some A and B=q(q-1)^2, so the coefficient is -q^2 B^2=-q^4(q-1)^4<0. Hence the original determinant has degree 4 with uniformly negative leading coefficient in a small compact parameter neighborhood. Its lower coefficients are bounded; there is a common large Z beyond which it is strictly negative. On the compact interval [320,Z], the strict p_4/p_5 exclusion at (2,0) persists by continuity (the minimum of the two is strictly negative everywhere). This proves permanent exclusion robustly. Together with known positivity below y=u, all parameters in a nonempty open neighborhood have exactly one positive interval.

## 6. Evidence and limits

Run python3 sims/check-frontier-q2-agent8.py from this problem directory. Local exact replay passes analytic inequalities, 210 accepted chord boxes, 20 Taylor derivative boxes, 306/307 strict endpoints and polynomial permanent-exclusion certificates, in a few seconds. Only the printed timings/optional diagnostic decimals are floating point. The proof combines a closed-form Gaussian prediction norm, PSD diagonal tail penalty, finite interval chord certificates and residual-controlled derivative Taylor polynomials. The general moderate-q/large-rho connectedness question remains open. This is a partial companion result; no original verified count increment. No independent review or comprehensive external priority claim yet.
