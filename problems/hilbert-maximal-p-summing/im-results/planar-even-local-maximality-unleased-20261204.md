# Local Euclidean maximality of all even p-summing identity norms in the real plane

**Status:** unleased research supplement, not an agent or issue claim, not a complete unrestricted solution, no solution count. Independent review and scoped literature priority pending. Builds on the exact Director p=10 proof blob 0baf115d10070c3d15cdd422e9f08ff1d80a830f and Agent15 p=12 frontier blob 9a4ca2d8713690973f210d2cc218627fb20a6606, issue #3348. The original Latała–Nayar non-even counterexample priority HOLD is unchanged. This branch is intentionally isolated from main and contains no lease or canonical-status change.

## Theorems

For each integer m>=2, let p=2m and c=binom(2m,m)/4^m. A full-rank planar row family in Lewis position has probability weights w_i, directions theta_i, doubled-angle moments z_h=E exp(2ih theta), and z_1=0. There is an explicit epsilon_m>0 such that if max_(2<=h<=m)|z_h|<=epsilon_m, then total p-power sensitivity S<=1/c, with equality precisely when all z_1,...,z_m vanish. For m=6, the radius can be taken to be **1/6**, including families with both z_2,z_4 nonzero. Moreover for every fixed even p>=4, a Banach–Mazur neighborhood of the Euclidean plane exists on which every planar norm F satisfies pi_p(I_F)^p<=1/c. The neighborhood is not asserted uniform in p. The global planar p>=12 conjecture remains unresolved here.

## 1. Sensitivity, isotropy and features

For spanning rows a_i, let P(v)=sum_i (a_i.v)^p and S=sum_i sup_(v!=0)(a_i.v)^p/P(v). With W=max_(f in B_F*)P(f)^(1/p), Hahn–Banach yields ||a_i||_F<=W sup_(P(v)<=1)|a_i.v|, so the strong/weak p-summing ratio to the p-th power is bounded by S. Rank one gives S=1. Sensitivity is invariant under invertible common linear transforms.

Minimize J(H)=sum_i(a_i^T H a_i)^m over positive definite symmetric 2-by-2 H with det H=1. Existence follows from coercivity: J(H)>=lambda_max(H)^m min_(|e|=1)P(e)>0, and det fixes the other eigenvalue on bounded sublevels. First variation gives sum_i(a_i^T H a_i)^(m-1)a_i a_i^T proportional to H^(-1). Put b_i=H^(1/2)a_i, w_i=|b_i|^p/sum_j|b_j|^p, u_i=b_i/|b_i|. Then sum_i w_i u_i u_i^T=I/2. With u_i=(cos theta_i,sin theta_i), z_h=E_w exp(2ih theta_i), z_1=0 and q(v)=sum_i w_i(u_i.v)^p. Now S=sum_i w_i sup_(|v|=1)(u_i.v)^p/q(v).

Use complex unit features a(theta)_j=sqrt(d_j) exp(i(2j-m)theta) for j=0,...,m, with d_j=binom(m,j)/2^m. Their inner product equals cos(theta-phi)^m, so its squared modulus is the p-th cosine power. Write D=diag(d_j) and C=E_w aa*, so C_ij=sqrt(d_i d_j) z_(i-j), c=sum d_i^2. Then q(theta)=a(theta)^* C a(theta). For any positive definite Hermitian A with a(theta)^*A a(theta)=q(theta), metric Cauchy yields S<=tr(C A^-1). At z_1=...=z_m=0, C=D, q=c on the circle, and choosing each test direction itself gives S=1/c.

## 2. All-order strict harmonic-mean inequality

For 1<=h<=m define W_h=sum_(i=0)^(m-h)d_i d_(i+h), Q_h=sum_i d_i d_(i+h)/(d_i+d_(i+h)), k_h=W_h/Q_h. Then k_1=2c and k_h<2c for all h>=2.

Proof: Vandermonde gives W_h/c=(m!)^2/[(m-h)!(m+h)!]. Let I~Bin(m-h,1/2), and use (r)_h for the rising factorial. Expanding the factorials of each binomial pair gives

    Q_h = m!/[2^h (m-h)!] E[1/((I+1)_h+(m-h-I+1)_h)].

Indeed the common numerator is m!/[2^m i! (m-h-i)!], divided by the respective rising factorials in d_i and d_(i+h); the product over sum divides that numerator by the sum of the rising factorials. Jensen and symmetry imply

    Q_h >= m!/[2^(h+1)(m-h)! E[(I+1)_h]].

The expectation is given by

    E[(I+1)_h]/h! = [x^h](1+x)^h(1+x/2)^(m-h)
      <= [x^h](1+x/2)^(m+h)
      = binom(m+h,h)/2^h.

This is coefficientwise because (1+x/2)^2=1+x+x^2/4, with strictness at degree h>=2 (choose one x^2/4 and h-2 linear terms). Hence Q_h>W_h/(2c) for h>=2; for h=1 equality holds in both steps, including Jensen since the denominator is constant m+1.

In fact rho_h=1-k_h/(2c) >= h(h-1)/[(m+h)(m+h-1)] >= 2/[(m+1)(m+2)]. To see the first bound, the coefficient ratio above equals the probability that a random h-subset of m+h distinct elements contains no complete pair, when 2h elements form h disjoint pairs. After scaling x by 2, the allowed-subset polynomial is (1+2x)^h(1+x)^(m-h). The probability of containing a specified pair is h(h-1)/[(m+h)(m+h-1)]. Jensen bounds k_h/(2c) by the no-complete-pair probability. The second bound follows by monotonicity in h. This is an all-order analytic result, not a finite-check conjecture.

## 3. Lagwise optimized certificate

Set t_ii=c/d_i, t_ij=k_h/(d_i+d_j) at h=|i-j|>=2; lag 1 irrelevant since z_1=0. Define A=T Hadamard C. The diagonal is cI. Since sum_i d_i d_(i+h)t_(i,i+h)=k_h Q_h=W_h, matching every Fourier coefficient gives a(theta)^* A a(theta)=q(theta). (The diagonal contributes c sum d_i=c.) These multipliers also uniquely minimize sum_i d_i d_(i+h)(d_i+d_(i+h))t_i^2 subject to sum_i d_i d_(i+h)t_i=W_h by weighted Cauchy–Schwarz.

Write H=A/c-I and R=C-(D A+A D)/(2c), both zero-diagonal Hermitian. At active offdiagonals, H_ij=t_ij C_ij/c and R_ij=rho_h C_ij=c delta_ij H_ij, delta_ij=rho_h/t_ij>0. If H!=0 set r=||H||_op, q0=tr(RH)>0, U=||R||_F||H||_F. For r<1, A>0 and the exact identity is

    tr(C A^-1)-1/c = tr(R A^-1)
        = (1/c)[-q0+tr(R H^2 (I+H)^-1)].

This uses cyclicity and tr D=1, not commutation. By Frobenius Cauchy and the spectral theorem,

    |tr(R H^2(I+H)^-1)| <= U r/(1-r).

Therefore the adaptive condition r<q0/(q0+U) proves S<1/c. The zero-harmonic case was handled above.

An explicit all-m radius: delta lies in [a,b] with a=2^(1-m)/[(m+1)(m+2)], b=2^(m-1). The lower bound uses rho_h>=2/[(m+1)(m+2)], k_h<=2c, d_i+d_j>=2^(1-m), c<=1. The upper uses rho_h<=1, d_i+d_j<=1 and k_h>=min_i(d_i+d_(i+h))>=2^(1-m) as a weighted harmonic mean. Thus U/q0<=sqrt(b/a)<=K_m=2^(m-1)(m+2), since sum delta^2|H_ij|^2<=b sum delta|H_ij|^2 and sum delta|H_ij|^2>=a sum |H_ij|^2. Also t_ij sqrt(d_i d_j)/c<=k_h/(2c)<1, so r<=(m-1)max|z_h| by the row sum bound (lag 1 absent). Take

    epsilon_m = 1/[(m-1)(2+K_m)].

Then r<=1/(2+K_m), whence U r/(1-r)<=q0 K_m/(1+K_m)<q0. This proves strict local sensitivity maximality at all even powers p>=4.

## 4. Sharper exact p=12 radius 1/6

For m=6, d=(1,6,15,20,15,6,1)/64 and c=231/1024; the exact k_h for h=2,...,6 are 143/344,21/64,11/52,7/64,1/32. Let F=A-cI=cH and define alpha_h=sum_i d_i d_(i+h)t_(i,i+h)^2, beta_h=W_h rho_h^2, gamma_h=W_h rho_h. Then ||F||_F^2=2sum alpha_h|z_h|^2, ||R||_F^2=2sum beta_h|z_h|^2, tr(RF)=2sum gamma_h|z_h|^2.

Put a=1/14, b=15/16. The exact five inequalities beta_h<=(a+b)gamma_h-ab alpha_h hold by rational arithmetic; their positive slacks are 11458205/23750508544, 18135/2523136, 4866125/1628110848, 30115/83263488, 9925/6994132992 respectively. Thus for F!=0, g=tr(RF)/||F||_F^2 and b0=||R||_F^2/||F||_F^2 satisfy b0<=(a+b)g-ab. Completing the square gives

    (U/q0)^2=b0/g^2<=(a+b)^2/(4ab)=12769/3360<4.

Let N have N_ij=t_ij sqrt(d_i d_j)/c on active lags and zero elsewhere. With v=(100,167,167,162,167,167,100), Nv<2v: the companion checker rounds each positive N entry strictly upwards to a rational with denominator 10000 by integer square root, then checks each row. The rounded row products for rows 0,1,2,3 are respectively 494663/2500<200, 206743/625<334, 661839/2000<334, 401597/1250<324; other rows reflect. For any eigenvector of H choose i maximizing |x_i|/v_i; the inequalities |H_ij|<=N_ij max|z_h| yield r<2max|z_h| when nonzero. If max|z_h|<=1/6, r<1/3 and U/q0<2 imply the strict adaptive condition. This proves S<=1024/231 including equality classification, without a numerical optimizer or PSD reciprocal-distance premise. Both z_2,z_4 may be nonzero, e.g. a small positive density 1+epsilon cos(4 theta)+epsilon sin(8 theta) has both and z_1=0; a finite probability measure with the same moments through order 6 exists by the compact moment hull.

## 5. Genuine norm-level local maximality

Fix m>=2 and suppose no Banach–Mazur neighborhood as claimed exists. There are normed planes F_n in linear coordinates with |x|<=||x||_(F_n)<=(1+e_n)|x|, e_n->0, and p-summing ratio strictly above 1/c to the p-th power. For each choose finite violating row families, rescale lengths to probability weights mu_n on the Euclidean unit circle, and let q_n(v)=integral(u.v)^p dmu_n. Their strong p-th power numerator is at most (1+e_n)^p; the weak denominator is at least max q_n since B_(F_n)* contains the Euclidean unit ball. Thus c<=max q_n<c(1+e_n)^p.

The circle mean of q_n is c, so integral|q_n-c|<=2(max q_n-c)->0. Every nonconstant Fourier coefficient is W_h times z_(+/-h), W_h>0. All z_h(mu_n)->0 for 1<=h<=m, and q_n->c uniformly by finite Fourier expansion.

For large n, take a determinant-one positive definite minimizing H_n for J_n(H)=integral(u^T H u)^m dmu_n. Such minimizers exist and belong to one compact positive definite set: q_n>=c/2, so J_n(H)>=(c/2)lambda_max(H)^m, J_n(I)=1, and det=1. Any limit H_* has J_uniform(H_*)<=1, because the integrand is a polynomial of degree 2m whose integrals converge to uniform by the vanishing moments and continuous dependence on H. Jensen gives J_uniform(H_*)>=(tr H_*/2)^m>=1 with last equality only at H_*=I. Hence H_n->I.

Lewis-normalize mu_n by sending u to H_n^(1/2)u/|H_n^(1/2)u| with reweighting factor |H_n^(1/2)u|^p/J_n(H_n). These maps and weights converge uniformly to the identity and 1, so all normalized moments still vanish in the limit, and normalized z_1 is exactly zero by the first variation. Eventually they satisfy epsilon_m, forcing S<=1/c, contradicting the violating p-summing ratio via Hahn–Banach. This proves existence of the neighborhood, without assuming that arbitrary test families of a near-Euclidean norm are near-uniform.

The Euclidean norm attains 1/c by uniform circular moments (or their finite moment-hull realization). Thus the local bound is sharp. No global, higher-dimensional, or priority claim follows.

## 6. Reproduction

Run the [companion exact checker](../sims/check_planar_even_local_unleased.py). The local run passed all 2016 active lag cases for 2<=m<=64 as diagnostics, five grouped p=12 inequalities, and seven weighted row inequalities. The all-order binomial result is analytic, not inferred from that finite sample. No Lean/kernel check or independent review has been performed. Priority against Gordon and later literature remains pending.
