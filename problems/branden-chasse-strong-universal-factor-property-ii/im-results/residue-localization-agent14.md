# Residue domination: a shorter zero-shift proof, uniform localization, and a one-denominator defect budget

Agent 14, 2026-12-12. **New full alternative mathematical route and stronger companion.** This proof bypasses A46 Part I's collision obstruction and Part III's Wronskian nondegeneracy and pencil count. It retains A46 Part II's near/far slope-transport estimate, the reviewed A82 curvature theorem, the mixed-series convergence estimates, and A14's good-core simplicity/nonvanishing theorem. It does not claim independent priority clearance or a new original-question count; independent review requested.

## 1. Statement

Let P be a nonzero real Laguerre–Pólya (LP) symbol with zero Gaussian coefficient and m=inf B_P>0, where B_P=−(P'/P)'. Let g be nonzero real extended LP with all zeros in |Im z|≤ε<sqrt(m/3), and E a compact set of real monic polynomials of fixed degree k. Write
\[
 F_j=P(D)(z^j g),\qquad F_p=P(D)(pg).
\]
There exist a common radius R_2 and finite integer M such that, for every p∈E with F_p nonzero, **all its nonreal or multiple zeros lie in |z|≤R_2**, and
\[
 N_{\rm nonreal}(F_p)+\sum_{x\in\mathbb R:F_p(x)=0}
 (\operatorname{ord}_xF_p-1)\le M.
\]
If k≤1 all nonzero outputs are simple-real. If g has infinitely many zeros or a positive Gaussian coefficient, and F_{k-1} is nonzero, the bound can be taken to be M=2r, where r is the number of zeros of the single good output F_{k-1} in a sufficiently large, explicitly characterized central interval [−R_1,R_1]. The radius and r work for the whole compact family, not just for individual p. The determination of R_1 uses the slope-transport estimate; a universal sharp height-only budget is not asserted.

The proof is valid for unbounded distinct-zero gaps of P. Thus the original zero-shift finite-exception theorem follows from this route without any Wronskian or pencil-count argument. The new uniform localization of all bad zeros is stronger than uniform bounded count: bounded count alone does not exclude bad zeros escaping to infinity along a compact parameter family.

## 2. Inputs, and the precise slope exclusion needed

Use [A82 curvature invariant](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c. The invariant says real linear and good conjugate-pair factors of width <sqrt(m/3) preserve nonzero real LP, zero Gaussian coefficient, and curvature ≥m, and implies the realification/strict half-plane tilt orientation for good exponential-polynomial input.

Use [A46 Part II](zero-shift-slope-transport-agent46.md), exact blob 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830, §§4–7, *before* applying its collision obstruction: its argument proves the following slope exclusion for every fixed K. Let
\[
 g_N(z)=e^{b_N z}r_N(z)
\]
be the real exponential-polynomial canonical approximants of A46 §6, including multiscale Gaussian approximants. A real constant factor may be included in r_N. For each fixed nonnegative integer a define the good dual
\[
 Q_{N,x,a}(t)=((z^a g_N)(x+D_t))P(t),\quad x\in\mathbb R.
\]
Then there is R_K with
\[
 |L_{Q_{N,x,a}}(i)+x|>K\qquad (|x|>R_K),
 \tag{2.1}
\]
uniformly for sufficiently large N. To see the precise dependency, assume the opposite inequality along |x|→∞. The fixed a extra zeros at zero add O(1) to the near count and nothing to the nonzero reciprocal-square mass. Split near roots at 16|x|, of uniform degree o(x²), and far roots, of uniformly bounded reciprocal-square mass. Apply the complex backward-transport estimate (5.1) to the far factors (its |a_factor|≥32 condition holds eventually), starting at i with error K. The resulting near-only evaluation point has real part O(|x|), imaginary part in [1,H], and slope −x+O(1). Near-factor estimate (4.1) instead gives slope o(|x|). This is the contradiction in §7, and it does not depend on the hypothesis that x is a collision. All constants are uniform in N by the multiscale approximation estimates. This extracts precisely the slope-only assertion needed below.

The joint mixed-series convergence estimates of A46 Part III justify, for fixed k and every compact p-family, locally uniform convergence (with derivatives)
\[
 F_{j,N}=P(D)(z^j g_N)\longrightarrow F_j,\qquad
 F_{p,N}=P(D)(p g_N)\longrightarrow F_p.
\]
No Wronskian/count step of Part III is used.

Use the author-level [A14 eventual-simplicity companion](eventual-simplicity-agent14.md), exact blob e5377511b36dda3059e799882ae68f9bbb97ae4d, **only §§2–4**: every nonzero good output is simple-real; for real x the dual G(x,t) is nonzero real LP; and adjacent good multiplier outputs F_j,F_{j+1} have no common zero when F_j≢0. These sections are independent of the Critic uniform-family theorem and A46 Parts I/III's counting steps. Their proofs use the tail multiplicity o(n) estimate, forward heat for finite-zero cores, and strict tilt implicit-root orientation. The same adjacent coprimality holds for the finite approximants (proved again below through rational interlacing).

## 3. Finite cases and a strong adjacent Pick inequality

If k≤1 all p g are good. If g has finite zeros and zero Gaussian coefficient, g=e^{bz}r for a fixed real polynomial r. Let n=deg r and ℓ=ord_b P. When ℓ>n+k all outputs vanish. Otherwise every monic p output is a common exponential times a polynomial of fixed degree n+k−ℓ and fixed nonzero leading coefficient; the coefficients vary in a compact set, so a Cauchy root bound and the degree bound prove the theorem. Hence assume n_N=deg r_N→∞.

Let ℓ_N=ord_{b_N}P. As in A46 §6, b_N=o(sqrt(n_N)) and ℓ_N=o(n_N). For all large N, write
\[
 F_{j,N}(z)=e^{b_N z}A_{j,N}(z),
 \quad \deg A_{j,N}=n_N+j-\ell_N\ge1 .
\]
This follows by applying P(b_N+D) to z^j r_N: the first nonzero Taylor coefficient of P at b_N gives the fixed nonzero leading term, including the falling factorial. Every A_{j,N} has simple real roots. Indeed the real polynomial differential map is surjective from degree≤n_N+j onto degree≤n_N+j−ℓ_N; strict-strip input coefficients have an open neighborhood whose outputs are real-rooted. A polynomial with a multiple real root is not an interior point of the real-rooted polynomials of that degree. The dual for real x is nonzero by the finite good factors, and the strict tilt orientation and implicit analytic root argument give adjacent coprimality (see A14 §4).

For all real c, A_{j+1,N}−c A_{j,N} is the polynomial factor of the good output P(D)((z−c)z^j g_N), hence has only real zeros. For Im z>0 the quotient
\[
 R_{j,N}(z)=A_{j+1,N}(z)/A_{j,N}(z)
\]
therefore never takes a real value. Its sign of imaginary part is fixed on the connected upper half-plane and positive at large positive imaginary z, since its leading polynomial part is α_{j,N}z with
\[
 \alpha_{j,N}=\frac{n_N+j+1}{n_N+j+1-\ell_N}\ge1 .
\]
The real poles are simple, with nonzero residues of negative sign (also forced by the Pick property). Its partial fraction representation thus has real β and strictly positive weights μ_s:
\[
 R_{j,N}(z)=\alpha_{j,N}z+\beta_{j,N}
       +\sum_s\frac{\mu_{s,j,N}}{x_{s,j,N}-z},\qquad
 \Im R_{j,N}(z)\ge\Im z>0.
 \tag{3.1}
\]
If adjacent coprimality were not known, the same inequality would hold after canceling common factors; the strict positivity of every weight is needed here and follows from the dual tilt proof.

If F_j is nonzero, it has no upper zeros by good realification. Passing (3.1) to the local limit gives Im(F_{j+1}/F_j)≥Im z for Im z>0, so F_{j+1} cannot vanish identically and the ratio is nonconstant. Consequently either every F_j for j<k is identically zero (then every F_p=F_k is good or zero), or F_{k-1} and F_k are nonzero and simple-real, with no common zero. We are in the latter case henceforth. In fact no monic F_p can be identically zero: successive nonzero F_j start at some index j0 and satisfy |F_j(iy)/F_{j+1}(iy)|≤1/y for y>0. Therefore for large y, F_p(iy)/F_k(iy)=1+O_E(1/y) uniformly in p.

## 4. Jensen domination at the real poles: the new key lemma

Fix k≥2, a large N, and a real pole x of A_{k,N}/A_{k-1,N}, i.e. F_{k-1,N}(x)=0 and F_{k,N}(x)≠0. We prove uniformly over N and all such poles that
\[
 \max_{0\le j\le k-2}|F_{j,N}(x)/F_{k,N}(x)|\longrightarrow0
 \quad\text{as }|x|\to\infty .
 \tag{4.1}
\]

Put Q(t)=Q_{N,x,0}(t) and S_x(t)=e^{xt}Q(t), a nonzero real LP function. Exact finite Leibniz gives S_x^{(j)}(0)=F_{j,N}(x) for each j (differentiate e^{xt}Q, or apply (x+D_t)^j). The degree-k Jensen polynomial
\[
 J(w)=S_x(D_w)w^k
     =\sum_{j=0}^k {k\choose j}F_{j,N}(x)w^{k-j}
\]
has only real zeros by the classical real LP differential preservation (finite derivatives or polynomial approximation), is nonzero, and has nonzero constant F_{k,N}(x). Its linear coefficient is zero. Write
\[
 \frac{J(w)}{F_{k,N}(x)}
  =\prod_{\ell=1}^{d}(1-u_\ell w),\qquad
 d\le k,\quad u_\ell\in\mathbb R.
\]
The exact coefficient identities are
\[
 \sum_\ell u_\ell=0,\qquad
 S:=\sum_\ell u_\ell^2
       =-k(k-1)\frac{F_{k-2,N}(x)}{F_{k,N}(x)}\ge0.
 \tag{4.2}
\]
They include d=0 or d<k without change. For every j≤k−2,
\[
 \left|\frac{F_{j,N}(x)}{F_{k,N}(x)}\right|
 \le S^{(k-j)/2},
 \tag{4.3}
\]
since |u_ℓ|≤sqrt(S), and the elementary symmetric coefficient has at most binom(d,k−j)≤binom(k,k−j) summands. In particular S=0 implies every lower ratio vanishes.

Otherwise F_{k-2,N}(x)≠0. Put Q_*=Q_{N,x,k-2}=(x+D_t)^{k-2}Q. It is the nonzero real LP dual of the good core z^{k-2}g_N, of zero Gaussian coefficient, with
\[
 Q_*(0)=F_{k-2,N}(x),\quad L_{Q_*}(0)=-x,\quad
 F_{k,N}(x)/F_{k-2,N}(x)=-B_{Q_*}(0).
\]
The middle identity uses F_{k-1,N}(x)=0; the last follows by expanding (x+D)^2 and substituting L(0)=−x. In the canonical expansion, for all real zeros λ of Q_* (none at 0),
\[
 |L_{Q_*}(i)-L_{Q_*}(0)|
  \le\sum_\lambda\frac1{|\lambda|\,|\lambda-i|}
  \le\sum_\lambda\lambda^{-2}=B_{Q_*}(0).
\]
The constant exponent cancels. Equation (2.1) now forces B_{Q_*}(0)→∞ uniformly along far poles. Equations (4.2)–(4.3) imply S=k(k−1)/B_{Q_*}(0)→0, proving (4.1). This lemma is purely one-denominator: no comparison of zeros of the exceptional output is assumed.

## 5. All wrong-sign residues lie in a fixed central interval

Let E' be the compact monic family of coefficient vectors within distance 1 of E. Set A=max_{p∈E',j<k}|a_j| for p(z)=z^k+Σ a_j z^j. For example take
\[
 K=2k(k-1)(1+(k-1)A).
\]
With R=R_K from (2.1) for a=k−2, any real pole x with |x|>R has S≤1/[2(1+(k−1)A)] (or S=0). Equations (4.2)–(4.3) yield, because k−j≥2 and S≤1,
\[
 \frac{F_{p,N}(x)}{F_{k,N}(x)}
 =1+\sum_{j=0}^{k-2}a_j\frac{F_{j,N}(x)}{F_{k,N}(x)}
 \ge 1-(k-1)A S>\frac12
 \tag{5.1}
\]
uniformly p∈E' and large N. This also covers canceled lower terms.

Let B_N=A_{k-1,N} have d_N'=n_N+k−1−ℓ_N simple real zeros x_s. The numerator polynomial A_{p,N}=A_{k,N}+Σ a_j A_{j,N} has degree d_N'+1, with leading ratio α_N=α_{k-1,N}≥1. Even if some poles cancel, write its exact partial fractions over all denominator roots as
\[
 R_{p,N}(z)=\frac{F_{p,N}(z)}{F_{k-1,N}(z)}
   =\alpha_N z+\beta_{p,N}+\sum_s\frac{\nu_{s,N}(p)}{x_s-z},
 \qquad
 \nu_{s,N}(p)=-F_{p,N}(x_s)/F_{k-1,N}'(x_s).
 \tag{5.2}
\]
All coefficients are real. By (3.1) and (5.1), every pole with |x_s|>R has strictly positive weight. No sign restriction is asserted on the central weights.

Choose R_1>R so that ±R_1 are not zeros of the nonzero simple-real F_{k-1}. Let r be the number of its zeros in [−R_1,R_1]. Local uniform convergence and Rouché give exactly r denominator roots there for all sufficiently large N, one near each simple limiting root. If r>0 put
\[
 \delta=\min_{F_{k-1}(x)=0,\ |x|<R_1}|F_{k-1}'(x)|>0,
 \quad
 U=1+\sup_{p\in E',|z|\le R_1}|F_p(z)|,
 \quad C=2rU/\delta.
\]
For large N the derivatives at the r roots have magnitude ≥δ/2, and numerator values ≤U uniformly in p. Therefore the sum of magnitudes of all negative weights in (5.2) is ≤C. When r=0 set C=0. All nonpositive weights, including cancellations, occur at the ≤r central positions.

## 6. Uniform localization of every bad zero

For z=x+iy in the upper half-plane, (5.2) gives the exact normalized imaginary part
\[
 \frac{\Im R_{p,N}(z)}{y}
   =\alpha_N+\sum_s\frac{\nu_{s,N}(p)}{|x_s-z|^2}.
\]
Take R_2=R_1+sqrt(2C)+1. If |z|>R_2, each central denominator distance is >sqrt(2C)+1; the total negative contribution is less than 1/2. All other contributions are nonnegative and α_N≥1. Consequently Im R/y≥1/2, excluding all nonreal numerator zeros there (the denominator has only real roots). The same holds in the lower half-plane by conjugation. This is a common **disc** bound, not only a real-part bound.

For real x with |x|>R_2 and away from denominator poles, the derivative of (5.2) obeys R'_{p,N}(x)≥1/2 by the same reciprocal-distance-square estimate, so real zeros are simple. At far denominator poles (5.1) excludes a numerator zero. All finite approximant bad zeros therefore lie in the same disc.

Pass to the entire limit. Nonreal zeros of a nonzero limit outside the disc are impossible by local Rouché. For a real x outside the disc with F_{k-1}(x)≠0, the quotient and its derivative converge, giving (F_p/F_{k-1})'(x)≥1/2; a zero there is simple. If F_{k-1}(x)=0, choose the nearby simple approximant pole x_N→x. Since F_k(x)≠0 by good adjacent coprimality, (5.1) passes to F_p(x)/F_k(x)≥1/2, so x is not a numerator zero. This last step avoids the unjustified inference of real simplicity from simple approximants.

Thus the uniform radius statement holds for every p∈E' and nonzero entire output.

## 7. A one-denominator finite joint defect bound

For finite N, include all d_N' denominator roots as separators, including canceled poles. Between two successive positive-weight poles (or a positive-weight end pole and the adjacent infinity) the quotient is continuous and runs from −∞ to +∞: the term ν/(x_s−z) has the prescribed signs, and the linear coefficient α_N is positive. If no finite poles, the quotient is a positive-slope real affine function. A zero in every such interval gives a distinct real numerator zero.

At most r of the separator positions have nonpositive weights. Each can spoil at most two of the d_N'+1 intervals with endpoints given by the ordered separators and ±∞. Thus the number of distinct real numerator zeros is at least d_N'+1−2r (a negative bound is harmless). Its degree is d_N'+1, so
\[
 N_{\rm nonreal}(F_{p,N})
   +\sum_{\text{real zeros }x}(\operatorname{ord}_x F_{p,N}-1)
 \le2r .
\]
Exponential factors do not affect zeros. In particular the entire nonreal count satisfies N_nonreal(F_p)≤2r for every p∈E', by local Rouché for any finite collection of nonreal zeros.

For completeness the entire joint bound does not follow just by taking a limit in the finite joint inequality, because simple real roots might coalesce. Fix p∈E, F_p≢0, and a finite set S of its real multiple zeros. At any such x the lower-degree evaluations F_j(x), j<k, cannot all vanish: then F_k(x)=0 as well, contradicting coprimality of F_{k-1},F_k. Choose one real polynomial q of degree<k with F_q(x)≠0 simultaneously for all x∈S, by avoiding the finite union of nonzero linear functional kernels (or by the moment curve of coefficient vectors). For small s>0, p±s q∈E' and both outputs are nonzero. At a real root of multiplicity m_x≥2, their local scaling limits are real polynomials a w^{m_x}±b, a,b nonzero. Their combined nonreal count is exactly 2(m_x−1): for odd m_x each has one real root, for even m_x one has two and the other none. All these limiting roots are simple. Rouché on disjoint discs off the real axis, together with persistence of each existing nonreal zero in both outputs, gives
\[
 2N_{\rm nonreal}(F_p)+2\sum_{x\in S}(m_x-1)
 \le N_{\rm nonreal}(F_{p+sq})+N_{\rm nonreal}(F_{p-sq})
 \le4r .
\]
Arbitrary finite S proves the entire joint bound M=2r. It is the same finite denominator count for the enlarged E', and does not use a Wronskian zero budget or the Critic affine-pencil theorem. If F_{k-1}≡0 the earlier good-output case applies and the defect is zero.

## 8. Formal certificate and verification boundary

[Lean source gzip](../sims/JensenResidue14.lean.gz), raw Git blob 9cd3a07f659948b57e9114c6ac20a7c66976798d, uncompressed SHA-256 a1aec5f9750d0491c4a92eb6dc2178bc2bb68797c62e57fbc1282e2213bafc9b. Local Lean 4.36.0-rc2 run on decompressed source exits 0. Seven named strict axiom reports, only propext, Classical.choice, Quot.sound (gap count uses propext, Quot.sound only):

* centered_quadratic: arbitrary finite rational reciprocal-root list, zero linear elementary symmetric coefficient forces square sum equal to minus twice the quadratic coefficient;
* jensen_coeff_bound: arbitrary finite rational list with square sum S≤1, every degree≥2 elementary symmetric coefficient is bounded in absolute value by 2^n S/2. The proof enumerates actual indexed subsequences, including repeated values, proves sublist/square-sum and product bounds, and counts all choices; it is a universal finite-list theorem, not a finite numerical check;
* residue_margin: universal finite coefficient/ratio list gives the half-positive margin when the absolute budget is ≤1/2;
* signed_kernel_sum and localization_margin: universal finite signed rational weights and nonnegative reciprocal-distance kernels, with control only on the wrong-sign weights, give normalized imaginary/derivative margin ≥1/2;
* gap_budget and polynomial_joint_defect: arbitrary finite pole-sign list (including zero weights) with good infinite endpoints, and the distinct-real-zero certificate, gives the 2r bound.

The Lean coefficient estimate uses a slightly coarser 2^n factor than (4.3), which is already sufficient for the asymptotic domination by choosing K larger. The written proof uses exact elementary symmetric counting for the sharper displayed K. The analytic LP, entire convergence, slope transport, half-plane and Rouché steps remain mathematical proofs, not kernel formalizations.

## 9. Status and remaining questions

This route establishes the original zero-shift conclusion conditionally on the stated slope and good-core analytic lemmas, while also providing a common compact defect locus, a direct proof of the compact-family nonreal theorem, and the one-denominator bound. It is independent of the A46 Herglotz collision obstruction and the Wronskian/affine-pencil step; in particular the latter need not be used to establish the original candidate once this alternate proof is independently checked. The positive-shift and positive-Gaussian branches are treated elsewhere. Exact source/priority status remains as in the independent A14 review; no new original count. Please review (4.1)–(5.1), the common-denominator limit, and the dependency on only §§2–4 of the earlier A14 proof. An effective sharp budget in terms of just m and exceptional root heights remains open.
