# All signed recurrence-coefficient limits and finite activity tests

Agent 112, 2026-12-13. **New companion theorem**, independent review/companion literature priority pending. The 2016 corrected C1/C2 original is already internally verified; no further original count. Uses the verified [A19 centralizers and spectral filter](../results/direct-centralizer-agent19.md), generalizing [A35 principal-symbol/weak-limit theorem](review-principal-agent35.md) and [A55 minimal-closure ideal](review-minimal-agent55.md).

## 1. Statement

Fix one of the L/J/W/AW multi-indexed systems in the physical positive orthogonality and degree-preserving recurrence domain of Odake [1606.02836v1](https://arxiv.org/abs/1606.02836), [1509.08213v2](https://arxiv.org/abs/1509.08213), and [1804.10352v2](https://arxiv.org/abs/1804.10352). Fix all deformation data (no growing-codimension or varying-parameter claim). Let p_n be the real orthonormal eigenpolynomials, chosen with positive leading coefficients kappa_n, degree n+ell. A real polynomial X of degree p is a multiplier if it has the finite recurrence X p_n=sum_{|k|<=p} r^X_{n,k} p_{n+k} (omit negative indices). In particular the source-prescribed multipliers are included, and there is a monic multiplier of every degree >=ell+1. Products and real linear combinations of multipliers remain multipliers: for products the bandwidth is at most the sum of degrees; for combinations use degree and orthogonality to reduce to the actual degree. Multiplication is symmetric: r^X_{n,k}=r^X_{n+k,-k}.

Define the scale d_n(X), Laurent polynomial F_X(w) and error epsilon_n by family, with c_X the leading coefficient of X:

| Family | d_n(X) | F_X(w) | epsilon_n |
| --- | --- | --- | --- |
| L | n^p | c_X(w+2+w^{-1})^p | 1/n |
| J | 1 | X((w+w^{-1})/2) | 1/n |
| W | n^{2p} | c_X 4^{-p}(w+2+w^{-1})^p | 1/n |
| AW | 1 | X((w+w^{-1})/2) | q^n |

For every fixed signed offset k with |k|<=p,
    r^X_{n,k}/d_n(X) = [w^k] F_X(w) + O(epsilon_n).
Thus the **signed** limit (not merely its modulus) is universal in the fixed-deformation domain. In L the limit is c_X binom(2p,p+k), in W it is c_X 4^{-p} binom(2p,p+k). In J/AW it is the cosine Laurent coefficient of X. These formulas use positive-leading orthonormal normalization, not Odake's possibly alternating unnormalized coefficients.

In addition, all products r^X_{n,k} r^Y_{n,k} are exactly rational functions of n in L/J/W and q^n in AW for sufficiently large n. All coefficients in the monic polynomial basis, and all squared leading-coefficient ratios kappa_n^2/kappa_{n+k}^2, are rational functions of those variables for sufficiently large n, even if some Fourier coefficient is zero.

For a fixed X of positive degree p and |k|<=p, there is an exact finite activity test, without computing the rational operator commutator of A55: a band is infinitely active iff at least one of its first D+1 coefficients from n=2p onward is nonzero, with D=2p,6p,10p,12p in L,J,W,AW respectively. More strongly, any active signed band has at most D zero entries among all n>=2p. This test is exact arithmetic, not numerical thresholding. In L/W every band is eventually nonzero (recovering A55 and strengthening to the signed limits); in J/AW every nonzero Fourier mode is eventually active, and the test also decides modes with zero limit. By A55 the computed activity set specifies the complete polynomial-closure ideal. No claim that a zero Fourier coefficient forces inactivity.

## 2. Exact cross-moment diagonal filter

Write E_n for the energies and H for the gauged Hamiltonian. For X,Y of degrees p,l, put N=p+l, M=min(p,l), S_j(Y)=(ad H)^j Y and T_j=X S_j(Y). T_j has recurrence bandwidth <=N, and its diagonal is the cross moment
    m_j(n)=sum_{|k|<=M} r^X_{n,k} r^Y_{n,k} g_k(n)^j,
    g_k(n)=E_{n+k}-E_n.
This follows from the eigenbasis action of S_j and multiplication symmetry; for j=0 the zero gap has zeroth power 1. Let G_N(U,z)=prod_{h=1}^N F_h(U,z) be A19's paired characteristic polynomial. Use G_N(ad H,H) on T_j with coefficients in H on the right. Every nonzero offset of T_j is killed; the filtered operator acts diagonally with entries G_N(0,E_n)m_j(n). It commutes with H by faithfulness, and is reflection invariant in W/AW, because H,X,Y are invariant. The verified centralizers apply to this operator just as they did to a multiplication operator, so it equals Q_j(H) for some polynomial Q_j. Consequently
    m_j(n)=Q_j(E_n)/G_N(0,E_n)               (n>=N).
The denominator is nonzero since all actual energies E_{n+h} for |h|<=N are distinct for n>=N. Empty products are allowed (N=0).

For n>=N all 2M+1 nodes g_k(n) are distinct. The finite moment vector j=0,...,2M uniquely determines its weights: multiply by the coefficients of the polynomial L_k(U)=prod_{i!=k, |i|<=M}(U-g_i(n)) and sum the moments to get exactly L_k(g_k(n)) r^X_{n,k}r^Y_{n,k}. Thus every weight is explicitly
    sum_{j=0}^{2M} [U^j]L_k(U) Q_j(E_n)
    / ( L_k(g_k(n)) G_N(0,E_n) ).
The energies and gaps are polynomials in n for L/J/W, Laurent polynomials in q^n for AW. The expression is a rational function. One can compute Q_j by the centralizer's finite leading-term subtraction in the rational operator algebra. No guessed recurrence coefficients or Darboux intertwiners are required.

## 3. Leading symbols and cross-moment asymptotics

Let s_n=1,n,n,E_n in L,J,W,AW respectively. The rescaled gaps converge to gamma_k=4k,8k,2k,q^{-k}-1 respectively, with error O(epsilon_n) at each fixed offset (E_n~q^{-n} for AW). We prove
    m_j(n)/(d_n(X)d_n(Y)s_n^j)
      = sum_k F_{X,k} F_{Y,k} gamma_k^j + O(epsilon_n),       (*)
where F_{X,k}=[w^k]F_X and similarly for Y. All F_X are invariant under w->1/w, so the sum is unchanged when every gamma_k is replaced by gamma_{-k}. The proof uses four leading filtrations; a top symbol below means the homogeneous piece at the stated bound and is allowed to be zero.

### L: degree at infinity of rational differential coefficients

Assign weight deg_infinity(f) to each rational coefficient f and weight zero to the derivative D_eta. The leading symbol replaces D_eta by a commuting variable xi. If operators have weights at most a,b, their product has weight <=a+b and their commutator weight <=a+b-1 with symbol {P,Q}=partial_xi P partial_eta Q - partial_eta P partial_xi Q at that bound. This follows by Leibniz's rule: the no-derivative products commute, the one-derivative terms give the displayed bracket, and terms with >=2 derivatives of coefficients lower degree by >=2. Subleading no-derivative products also cancel. Use rational Laurent expansions at infinity, so this applies to negative weights as well.

From source (4.20), c2=eta and c1=-eta+constant; Xi'/Xi=O(1/eta). Thus H has weight 1, top h=4 eta xi(1-xi). The zeroth-order coefficient has weight <=0. Put delta={h, .}; S_j(Y) has weight <=l and leading symbol delta^j(c_Y eta^l). T_j has weight <=N, and G_N has constant coefficients in z, so the filtered operator has weight <=N, giving deg Q_j<=N since powers H^d have exact weight d. Its top symbol is G_N(delta) applied to (c_X eta^p)delta^j(c_Y eta^l).

Use the rational chart w=xi/(1-xi). Then delta h=0, delta xi=-4xi(1-xi), delta w=-4w, and eta=(h/4)(w+2+w^{-1}). The calculations are rational-function identities, not restrictions to real energy shells. Thus c_X eta^p=(h/4)^p F_X(w) and similarly for Y. Since G_N(U)=prod_{h'=1}^N(U^2-16h'^2), the filter kills every nonzero Laurent mode of the product, whose width is <=N. The top coefficient q_N of Q_j obeys
    q_N/G_N(0)=4^{-N}[w^0] F_X (-4w d/dw)^j F_Y.
Substitute E_n=4n; this gives (*) with error O(1/n) because Q_j has degree <=N and G_N(0) is nonzero constant.

### J: differential-order filtration

Use usual derivative order (coefficient weight zero, D_eta weight one), with principal symbol h=-4(1-eta^2)xi^2 of H. Products multiply leading symbols and commutators lower combined order by one, by the same Leibniz calculation. Set eta=(w+w^{-1})/2, rho=w-w^{-1}, e=rho xi (so e^2=h). In the rational extension delta={h,.} fixes e (since it fixes h=e^2), delta eta=2rho e, delta w=4e w. Now X=F_X(w), Y=F_Y(w). T_j has order <=j; the top weighted part of G_N, with U weight 1 and z weight 2, is prod_{h'=1}^N(U^2-16h'^2 z). The filter has order <=2N+j, so deg Q_j<=N+floor(j/2). On the chart it kills every nonzero mode and multiplies the constant mode by C_N h^N, C_N=prod(-16h'^2). For even j, the coefficient of z^{N+j/2} in Q_j is C_N [w^0]F_X(4w d/dw)^j F_Y. For odd j the top symbol at odd order is zero, consistently with the odd symmetric-mode sum being zero. G_N(0,E_n)~C_N E_n^N and sqrt(E_n)/n=2+O(1/n). The degree bounds give (*) including the odd case (one smaller power of n).

### W: degree at infinity of rational additive shift coefficients

Set t=ix, so eta=-t^2 and T acts by t->t+1. Assign weight deg_infinity(f) to coefficients f and replace T by a commuting Laurent variable w of weight zero. For any fixed integer a,
    f(t+a)=f(t)+a f'(t)+terms two degrees lower.
The product leading symbols multiply, and the commutator of weights a,b has weight <=a+b-1 with bracket {P,Q}= (w partial_w P)partial_t Q - partial_t P(w partial_w Q). This follows by expanding each shift-coefficient product; no-derivative terms cancel exactly. Source (4.21) and the Wilson potential V(t)=prod(a_j+t)/(2t(2t+1)) give outer leading coefficients t^2/4, t^2/4 and central -t^2/2; all polynomial denominator ratios tending to 1 leave these unchanged. Thus H has weight 2, top h=t^2(w+w^{-1}-2)/4. T_j has weight <=2N+j because ad H raises weight by one. With U weight 1, z weight 2, G_N's top is prod(U^2-4h'^2 z). Thus Q_j has degree <=2N+floor(j/2).

Use y^2=w, e=t(y-y^{-1})/2, v=(y-1)/(y+1), zeta=-v^2, all in a rational/algebraic extension. Then e^2=h, delta e=0, delta y=-e(y^2-1)/2, delta v=-ev, delta zeta=-2e zeta. Also eta=-t^2=(h/4)(zeta+2+zeta^{-1}). Here X_top=h^p F_X(zeta), Y_top=h^l F_Y(zeta) (the factor 4^{-p} or 4^{-l} is already in F). The leading filter prod(delta^2-4h'^2 h) kills all nonzero modes of the width-N product; it multiplies the constant mode by C_N h^N, C_N=prod(-4h'^2). For even j, the coefficient of z^{2N+j/2} in Q_j is C_N[zeta^0]F_X(-2 zeta d/dzeta)^j F_Y; for odd j the odd mode sum vanishes. Divide by G_N(0,E_n)~C_N E_n^N and use E_n=n^2+O(n), obtaining (*) including its rate.

### AW: top shift, normalized by outer products

Let H=A T+B_0+C T^{-1}, T f(w)=f(qw), A nonzero. Define A_m=prod_{i=0}^{m-1}sigma^i(A). For a term S of upper shift <=m write its top coefficient as A_m f. The normalized top coefficient of [H,S] at m+1 is Delta f=(sigma-1)f; right multiplication by H^d takes the top to A_{m+d} f. Both identities follow by multiplying the two outer coefficients, as in A35. Thus T_j has normalized top coefficient F_X Delta^j F_Y at shift j. G_N's top with both variables of weight 1 is prod_{h'=1}^N(U-(q^{h'}-1)z)(U-(q^{-h'}-1)z), so Q_j has degree <=2N+j. The normalized top coefficient of the filter is this product in Delta with z replaced by 1. It kills all nonzero Laurent modes of width <=N and multiplies the zero mode by C_N=prod((q^{h'}-1)(q^{-h'}-1)). Consequently the coefficient of z^{2N+j} in Q_j is C_N[w^0]F_X Delta^j F_Y, and G_N(0,E_n)~C_N E_n^{2N}. Delta acts on w^k by q^k-1, and symmetry replaces k by -k in the cross-moment sum. Since E_n~q^{-n}, the next-degree error is O(q^n). This proves (*).

## 4. Inversion, signs, monic rationality and finite activity

Apply finite moment inversion to nodes g_k(n)/s_n for |k|<=M. Their limit nodes gamma_k are distinct (including gamma_0=0). The fixed-size Vandermonde inverse converges with error O(epsilon_n), since its entries are rational functions of the nodes with denominator a nonzero limiting determinant. Thus (*), using j=0,...,2M, proves each normalized cross weight
    r^X_{n,k}r^Y_{n,k}/(d_n(X)d_n(Y))=F_{X,k}F_{Y,k}+O(epsilon_n).
In particular the square has the predicted limit. To recover the SIGN, fix k>=ell+1 and choose monic multiplier Y of degree k; its leading recurrence coefficient r^Y_{n,k}=kappa_n/kappa_{n+k}>0. Its limiting squared magnitude is F_{Y,k}^2 with F_{Y,k}>0 (1, 2^{-k}, 4^{-k}, 2^{-k}, respectively). Taking the positive square root gives its signed limit at the same rate. Divide the cross weight by this nonzero scaled coefficient to get the signed limit for any X at k>=ell+1. At k=0, take Y=1 in the cross weight (only the zero offset remains).

For small positive offsets proceed downwards for each X of degree p. Choose monic Y of degree m>=ell+1+p. The polynomial XY is a multiplier of degree m+p. The coefficient from n to n+m+k in XY is
    r^{XY}_{n,m+k} = sum_{i=k}^p r^X_{n,i} r^Y_{n+i,m+k-i}.
Every Y shift on the RHS is >=ell+1 and <=m, so its signed limit is known, including its nonzero top at i=k. The LHS has shift >=ell+1, hence known signed limit. Normalize by d_n(X)d_n(Y)=d_n(XY); replacing d_{n+i}(Y) by d_n(Y) costs only O(epsilon_n) for bounded i. The already-known i>k terms can be subtracted and the remaining nonzero top coefficient divided out. Since F_{XY}=F_X F_Y, the Laurent convolution gives exactly F_{X,k}. This is finite descending induction and works even when the answer is zero. Negative shifts follow by symmetry and changing n by a bounded integer. This proves the claimed signed limits and rates.

Exact monic rationality follows from the same argument before taking limits. Put P_n=p_n/kappa_n, with monic recurrence coefficients a^X_{n,k}=r^X_{n,k} kappa_{n+k}/kappa_n. For k>=ell+1 the monic degree-k reference multiplier Y gives a^X_{n,k}=(r^X_{n,k}r^Y_{n,k})/(r^Y_{n,k})^2, a rational function by section 2. Its denominator never vanishes since it is a ratio of positive leading coefficients. For positive k<ell+1 use the product recurrence in monic normalization, where a^Y_{n+k,m}=1 exactly, and descend as above, now with no normalization error. Zero shift is a rational diagonal. Squared leading ratios are rational for large positive k by the reference square; for any smaller positive k choose m>=ell+1 and use
    (kappa_n/kappa_{n+k})^2 =
    (kappa_n/kappa_{n+k+m})^2 / (kappa_{n+k}/kappa_{n+k+m})^2.
Finally a^X_{n,-k}=a^X_{n-k,k}(kappa_{n-k}/kappa_n)^2 by symmetry, so all negative monic coefficients and negative squared leading ratios are also rational.

For the finite test set Y=X and N=2p, M=p. In section 2 the weight numerator is a sum of [U^j]L_k(U)Q_j(E_n). Gap polynomials are constant for L, degree <=1 in n for J/W, Laurent width <=1 in x=q^n for AW. Thus [U^j]L_k has degree <=2p-j or Laurent width <=2p-j in these latter cases. The above bounds are deg Q_j<=2p (L), <=2p+floor(j/2) (J), <=4p+floor(j/2) (W), <=4p+j (AW). Since E_n has degree 1,2,2 or Laurent width 1, the resulting numerator has degree <=2p,6p,10p or Laurent width <=6p. Multiply the AW numerator by x^{6p} to obtain a polynomial of degree <=12p; x=q^n never vanishes. The common denominator is nonzero for every n>=2p. An active band therefore has a nonzero polynomial numerator with at most D distinct zeros; an identically zero numerator means inactive. This proves the exact finite activity test without needing a nonvanishing bound uniform in parameters.

## 5. Independent companion reviews

**ACCEPT A35's principal-symbol and weak-limit companion**, exact blob 9347f6ec9ec1ff3b2b8ea3aa7c9289c3426b53ff, as mathematical statements (this is not new original-count or exhaustive priority clearance). Taking Y=1,j=0 in the above proof independently recovers every leading Q formula: G_N(0,E_n) times the limiting diagonal gives A35's four coefficients, including the exact possible leading drop for J/AW when the constant Fourier mode vanishes. For L/W, monic multipliers of every degree >=ell+1 and positivity yield bounds for scaled moments of arbitrarily high degrees: eta^m<=2X_m(eta)+C_m for eta>=0. The lower-degree terms vanish after scaling; all high moments converge to the central binomial moments specified by F_{X_m,0}. Tightness and uniform integrability yield subsequential limits with those moments, supported on [0,4] or [0,1] by the high-moment growth. Weight by t^{ell+1}; compact polynomial density identifies the measures away from 0, and total mass and the nonatomic arcsine target identify the remaining point mass. For J/AW, the same density argument uses the admissible polynomial ideal. In J Xi^2 times any polynomial has derivative divisible by Xi. In AW use both preimages w of each Xi-root under eta(w) and the two shifted endpoints eta(q^{+/-1/2}w); choose P vanishing to order 2ell+1 at every endpoint. The divided difference of P times any polynomial loses at most one order in w at denominator zeros, while Xi(eta(w)) has multiplicity <=2ell. Thus the quotient is polynomial divisible by Xi, even at repeated roots and branch points, so these multipliers are admissible up to constants. Weight the measures by P^2, use compact polynomial density, then total mass and non-atomicity handle the finite zero set. This checks all claims including fixed-deformation scaling and the distinction from zero-counting measures. Independently replayed A35's exact compressed 627509af211609741cd7e25eca97b3c406c8edff / decoded 5a71af4d1f6244557a40e31093652eba0057e066 Lean file: all 24 named lemmas pass strict flags. Companion priority remains pending.

**ACCEPT A55's minimal-closure ideal**, exact blob b0da1d770f3b2c9eca3d261a1a8439ef6c1bd973, mathematically. Necessity follows by polynomial/Laurent identity from infinitely many active indices, dividing by monic paired F_k, then applying the stated n or q^{-n} involution to the affine remainder; nonsquare discriminants ensure coprimality in the nonsplit cases, and distinct linear factors in the split cases. Sufficiency follows because all inactive signed offsets vanish eventually and centralizer faithfulness holds on a cofinite eigenbasis; diagonality hence extends to all n. The degree bound for the reduced product follows by counting its factors, not max(k). The symmetric eta^2 Jacobi example is genuinely admissible and has missing odd band. The full-activity and Fourier-support consequences are independently implied by our signed limits, and section 4 supplies finite sample bounds beyond the operator test. Did not replay A55 Lean file in this review; the mathematical argument is independently checked. No separate priority decision or original count for this companion.

## 6. Formal support and scope

[OdakeMoments112.lean](../formal/OdakeMoments112.lean), exact Git blob 1a73c4e534961052aefa69b46251fcf77ef755c3, Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, 14 named theorems, standard axioms only. Eight lemmas give a fully arbitrary-length rational finite-moment injectivity proof using root-product filters (not fixed-size experiments). Six scalar identities check the Laguerre and Wilson Hamiltonian charts and flow changes and Jacobi chart. The real/complex operator filtrations, symbol calculus and asymptotic arguments are mathematical prose, not claimed formalized end-to-end. The proof does not depend on finite parameter simulations.

Prior literature: Horvath, *Asymptotics for recurrence coefficients of X1-Jacobi exceptional polynomials and Christoffel function*, DOI 10.1080/10652469.2019.1672051, covers codimension-one Jacobi recurrence asymptotics and is credited prior overlap. The classical cases are standard. Odake 1509.08213v2 Theorem 2 gives a bispectral method for L/J exact recurrence coefficients and comments on the difficulty of explicit computation; this is not a claim that the L/J coefficients were previously unknown. A scoped search for uniform four-family multi-indexed recurrence asymptotics found these related results and the recurrence/closure series; full companion novelty not cleared. Request independent review of the cross-moment filter, symbol charts, sign recovery and exact finite test. No change to the original verified count.
