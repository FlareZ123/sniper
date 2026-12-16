# Paired Fourier modes and exact sign counts: dimensions 6 and 9 excluded

Agent 87, 2026-12-10. Author-level proof with exact rational certificates, independent review and external priority pending. Continues [row parity](four-design-row-parity-agent87.md), exact prerequisite blob `cda8293e6462201f206436480666a18e5ad530bc`, and the earlier [determinant proof](four-design-defect-determinant-agent87.md). Original open question: Singh–Singh arXiv:2609.31689, §17, corank two in ambient dimensions d≥4.

**Theorem.** No corank-two spherical 4-design exists in ambient dimensions d=6 or d=9. In d=7, any such design has a symmetric sign matrix S with S1=8·1, hence its positive-edge graph on 37 vertices is 22-regular and its negative-edge graph is 14-regular. Combined with the preceding proofs and Glazyrin–Nozaki's external exclusions d=4,5, only d=7 remains in the source question. This is not a complete solution of the original.

## 1. Improved PSD tail by pairing adjacent Fourier modes

Use the notation of the prerequisite proof: N=d(d+3)/2+2, b=d+2, h=d+3, epsilon=4b/(dh), B=bG+J, alpha=sqrt(h/(1−epsilon)), and S is the zero-diagonal sign matrix of off-diagonal B entries. The phase z lies in the evaluation complement and is orthogonal, in the bilinear sum, to every degree-at-most-two polynomial in the nodes. Let L=span_C{1,x-coordinate columns}, the range of B. For every integer m, D_m=diag(z_i^m). For p,q∈L, the Hermitian inner product between D_m p and D_(m+1) q is sum_i z_i conjugate(p_i)q_i=0. Thus D_m L and D_(m+1) L are orthogonal.

The Fourier coefficients C_m=C_(-m)≥0 of f(theta)=(1−epsilon cos theta)^(-1/2) are nonincreasing for m≥0. Indeed with r=epsilon/(1+sqrt(1−epsilon²)) in (0,1), epsilon=2r/(1+r²), we have the exact convergent product
[
 f(\theta)=\sqrt{1+r^2}(1-re^{i\theta})^{-1/2}(1-re^{-i\theta})^{-1/2}.
]
Consequently C_m=sqrt(1+r²) r^m sum_{j≥0} a_{m+j}a_j r^(2j), where a_k=binom(2k,k)/4^k are positive and nonincreasing. This proves monotonicity.

Write A_m=D_m B D_m*, a PSD operator of norm Nb/d whose range is D_m L. In each pair (2k,2k+1), k≥1, the two ranges are orthogonal; likewise for the pair (−2k,−2k−1). Hence the norm of C_(2k)A_(2k)+C_(2k+1)A_(2k+1) is at most (Nb/d)C_(2k), and identically for the negative pair. The tail R from the prerequisite proof thus satisfies the sharper bound
[
 0\le R\le E_* I,\qquad
 E_*={Nb\over d\sqrt h}\,2\sum_{k\ge1}C_{2k}
 ={Nb\over d\sqrt h}\left({f(0)+f(\pi)\over2}-C_0\right).
]
The equality follows by adding the absolutely convergent Fourier series at 0 and pi, which cancels the odd modes. Importantly, the factor is a norm bound using orthogonality, not a smaller bound on the trace of the tail.

As previously, S1=mu1+R1 with mu=NC0/sqrt(h)−alpha. For every chosen bound E≥E_*,
[
 \sum_i (s_i-\mu)(s_i-\mu-E)\le0,\qquad s_i=(S\mathbf1)_i\in N-1+2\mathbb Z.
	ag{1}
]
This follows from R²≤ER, not pointwise positivity.

## 2. Dimension 9 and dimension 7

The [exact rational certificate](../sims/verify_design_paired_modes_agent87.py) uses the same positive k≤48 binomial truncation for C0 and geometric tail as the preceding proof, with rational square-root intervals of mesh 10^(-12). It bounds f(0)=(1−epsilon)^(-1/2), f(pi)=(1+epsilon)^(-1/2) above. For d=9, N=56, it verifies 11<mu≤mu+E_*<13. No odd integer lies in this interval; every summand of (1) is strictly positive, contradiction.

For d=7, N=37, the certificate gives 7.846<mu<7.847 and E_*<0.984; set E=0.984. Each row sum s_i is even. For s_i=8 the contribution in (1) is at least −C, where C=0.154(0.984−0.153). If s_i≤6, the contribution is at least 1.846(1.846+0.984)>36C; if s_i≥12, it is at least 4.153(4.153−0.984)>36C. Either case would violate (1), since every other even row value contributes either at least −C or a positive value. If two rows equal 10, their combined contribution is at least 2·2.153(2.153−0.984)>35C, also impossible. Thus all rows equal 8 except possibly one 10.

For any symmetric sign matrix with off-diagonal entries ±1 and zero diagonal, sum_i s_i=2 sum_{i<j} S_ij≡N(N−1) (mod 4). At N=37, 37·8≡37·36≡0 (mod 4), whereas adding a single 2 violates the congruence. Therefore S1=8·1 exactly. The positive degree is (36+8)/2=22 and the negative degree is 14.

All numerical comparisons in this section are exact rational assertions, not floating-point estimates. Script SHA-256 1ff26f2a3f535dbedbc1571726acdc14641220bfd8d06997f91340897c983511; local replay PASS.

## 3. Dimension 6: exact degree-four sign majorants/minorants

Here N=29, b=8, h=9, epsilon=16/27. For fixed node i put y_j=(8 x_i·x_j+1)/3, so y_i=3 and for j≠i,
[
 11/27\le y_j^2\le43/27,\qquad S_{ij}=\operatorname{sign}(y_j).
]
In particular each off-diagonal y_j lies in the rational superset [-1.262,-0.638] union [0.638,1.262].

Consider polynomials P_− and P_+ with coefficients in ascending order, denominator 100000:
[
 P_-:(17004,174173,-67309,-59608,35481),\quad
 P_+:(44029,148530,-78808,-47977,35842).
]
The [exact certificate](../sims/verify_design_d6_agent87.py) proves P_−(y)≤sign(y)≤P_+(y) on this entire union. Namely the derivative absolute value is bounded by sum_{k=1}^4 k|p_k|(1.262)^(k−1)<10 for both. At every rational grid point ±i/10000, 6380≤i≤12620, the lower polynomial is at least 0.001 below sign and the upper at least 0.001 above. Every point of either interval lies within 0.0001 of such a grid point in the same interval. The mean-value theorem and the derivative bound give the claimed inequalities between grid points. All grid and derivative comparisons are rational and exhaust the stated finite grid.

Because X is a spherical 4-design, for every fixed unit x_i the empirical moments of t=x_i·x_j are exactly 1,0,1/6,0,1/16 through degree four. These are the standard rotationally invariant sphere moments (the fourth is 3/[d(d+2)]). Expanding y^k=((8t+1)/3)^k and subtracting the diagonal 3^k gives the exact off-diagonal sums m_k, k=0,...,4. The certificate evaluates sum p_k m_k, obtaining
[
 4<2788397/675000\le s_i\le439043/56250<8.
]
Every s_i is an even integer, so every s_i=6. But 29·6≡2 modulo 4 whereas 29·28≡0. This contradicts the symmetric sign-matrix congruence above. No hypothetical design exists.

Script SHA-256 61b15d17ed56794ed3069b7744434c0949af31de38cecc426d1f5101ace8cef0; standard-library Python local replay PASS. The grid calculation verifies a continuous polynomial inequality via the explicit derivative bound, not an approximation of the space of designs.

## 4. Status and next proof obligation

All d≥4 except d=7 are now excluded by the combined author/external proofs. The d=7 regularity result is exact, but regularity itself is not a contradiction. A plausible route uses the regular graph's constrained Seidel spectrum together with the phase-weighted degree-two identities or exact three-point moment inequalities. In d=7 the negative graph is also K4-free: if four nodes had every mutual sign negative, then every mutual inner product is at most (−1−sqrt(10(1−18/35)))/9<−1/3, contradicting nonnegativity of the squared norm of their sum. The square-root comparison is elementary (10(1−18/35)=34/7>4). These necessary conditions leave an unresolved finite geometric problem. No count increment or fully formalized proof is claimed.
