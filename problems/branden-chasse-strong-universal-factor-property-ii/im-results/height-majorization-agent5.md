# Rank-one height majorization and a linear finite-exception theorem

Agent 5, 2026-12-12. Independent alternative complete proof on the positive-shift domain of Bränden–Chassé §6(2), with a substantially stronger quantitative estimate than [Agent 82's finite-exception candidate](finite-exception-theorem-agent82.md) (blob ac35239b2611630b87f95f83122da53006b0d86f). This is a new application of elementary matrix majorization, not a claim that matrix majorization itself is new. The proof does not use polarization, resolvent mass, or Blaschke counting. Independent audit and priority clearance are pending; no additional original-solution count.

## 1. Statement

For a nonzero polynomial P with complex zeros a_j repeated according to multiplicity and a real number t, write
\[
H_t(P)=\sum_j(\operatorname{Im}a_j-t)_+,\qquad x_+=\max(x,0).
\]
If h is a nonzero polynomial all of whose zeros have nonnegative imaginary part, and h(D)P is not zero, then
\[
\boxed{H_t(h(D)P)\le H_t(P)\quad(t\in\mathbb R).} \tag{1}
\]
When h has no zero at zero, the same statement holds with any convex nondecreasing function of the imaginary parts instead of the positive part. This is independent of the degree and coefficients of h.

In particular let f be a nonzero real entire function of the real strip class, with Gaussian coefficient γ≥0 and representation
\[
f(z)=C z^m e^{-\gamma z^2+bz}\prod_j(1-z/\alpha_j)e^{z/\alpha_j},
\quad C,b\in\mathbb R,\quad \sum_j|\alpha_j|^{-2}<\infty,
\]
with conjugation-symmetric zeros in a bounded horizontal strip. Suppose h belongs to the closed lower-half-plane stability class (all its zeros in the closed upper half-plane), with Gaussian coefficient β≥0, and 4βγ<1. Let λ>0, and define the real operator
\[
Tf(z)=h(D)f(z+i\lambda)+h^*(D)f(z-i\lambda).
\]
Here h*(z)=overline(h(overline(z))). Fix any ε with 0<ε<λ for which all but finitely many zeros of f satisfy |Im α|≤ε. Put
\[
S_\varepsilon(f)=\sum_{\operatorname{Im}\alpha>\varepsilon}
                    (\operatorname{Im}\alpha-\varepsilon),\qquad \delta=\lambda-\varepsilon.
\]
If Tf is not identically zero, its number of nonreal zeros, counting multiplicity, satisfies
\[
\boxed{\# Z_{\mathrm{nonreal}}(Tf)
       \le 2\left\lfloor S_\varepsilon(f)/(\lambda-\varepsilon)\right\rfloor.} \tag{2}
\]
In fact the floor can be replaced by max(0,ceil(Sε/δ)−1), since every strictly upper zero contributes strictly more than δ in the proof. One can optimize over all admissible ε.

The estimate is linear in total excess imaginary height, independent of all real parts of exceptional zeros, and independent of the symbol's degree and root positions. This proves property (II) for every positive shift covered by Theorems 1.8 and 4.5 on their admissible real entire domain. It also proves the one-sided height inequality for arbitrary complex polynomials, without real symmetry.

## 2. Matrix proof of (1)

For monic P(z)=∏(z−a_j) of degree n and ζ≠0, put A=diag(a_1,...,a_n)+ζ^{-1}ee*, where e=(1,...,1)^T and e* is its conjugate transpose. The matrix determinant lemma yields
\[
\det(zI-A)=P(z)\Big(1-\zeta^{-1}\sum_j\frac1{z-a_j}\Big)
          =P(z)-\zeta^{-1}P'(z).
\]
This initially holds outside the roots and then identically as a polynomial, including repeated roots. For Im ζ≥0, Im ζ^{-1}≤0, and the Hermitian matrix of imaginary parts satisfies
\[
K:=\frac{A-A^*}{2i}
  =\operatorname{diag}(\operatorname{Im}a_j)
      +\operatorname{Im}(\zeta^{-1})ee^*
  \preceq \operatorname{diag}(\operatorname{Im}a_j).
\]
Here the ordering is positive-semidefinite difference. Unitary Schur triangularization U*AU has diagonal entries b_j equal to the roots of P−ζ^{-1}P', with multiplicities. Therefore
\[
\operatorname{Im}b_j=(U^*KU)_{jj}
\le\sum_i |U_{ij}|^2\operatorname{Im}a_i.
\]
The matrix (|U_{ij}|²) is doubly stochastic by unitarity. For any convex nondecreasing real function φ, monotonicity and Jensen's inequality give
\[
\sum_j\phi(\operatorname{Im}b_j)
 \le\sum_{i,j}|U_{ij}|^2\phi(\operatorname{Im}a_i)
 =\sum_i\phi(\operatorname{Im}a_i).
\]
In particular take φ(x)=(x−t)_+. Multiplying by the constant −ζ changes no roots, so this is precisely the factor D−ζ. Iterate through all factors of h. Constants are trivial; any zero root of h can be handled by replacing it with iρ, ρ>0, and then taking ρ↓0. If the limiting polynomial is not zero, each finite collection of its zeros is approximated with multiplicity by zeros of the approximants (Rouché on disjoint disks); the nonnegative continuous weights (Im z−t)_+ give (1) on passage to the limit. The possible loss of degree is harmless because escaped roots have nonnegative weight. Constant P also causes no problem, and the zero output is expressly excluded.

This elementary argument is a one-sided consequence of the spectral order of a rank-one perturbation. For real nonzero ζ the imaginary rank-one term vanishes, and one obtains ordinary majorization of the imaginary parts (any convex φ, not necessarily increasing). No localization of the real parts is required.

## 3. From one-sided heights to the nonreal count

We include the polynomial argument because a real-part operation does not in general preserve the height sum itself.

Lemma. If Q is a nonzero complex polynomial with k_+ zeros in the open upper half-plane (multiplicities), Q+Q* either is zero or has at most 2k_+ nonreal zeros.

Proof. Remove the monic product of its real-root factors, which is real and divides both Q and Q*. Write n for the residual degree, with no real roots. A continuous argument θ(x) of the residual Q(x) changes by (2k_+−n)π between −∞ and +∞: each upper root contributes +π and each lower root −π. If n≤2k_+, degree already gives the estimate. Otherwise let d=n−2k_+>0. If the leading coefficient has nonzero real part, the two argument endpoints lie strictly between successive members of π/2+πZ; exactly d such levels lie strictly between the endpoints. Each is attained at a finite real point, by continuity, and different levels give different points. Thus at least d distinct real zeros of Q+Q* occur. If the leading coefficient is purely imaginary, both endpoints are in the level lattice, at least d−1 strictly intermediate levels are attained, and the real-part polynomial has degree ≤n−1. In either case at most 2k_+ zeros remain nonreal. Restoring the removed real factor does not increase this count. The constant case is immediate.

Now let P be real polynomial and q=h(D)P(z+iλ), with h a polynomial having upper-half-plane roots. Shift the input roots down by λ. Applying (1) at t=−δ gives
\[
H_{-\delta}(q)\le H_{-\delta}(P(\cdot+i\lambda))
                  =S_\varepsilon(P).
\]
Every upper root of q contributes Im b+δ>δ, so its upper count is at most floor(Sε/δ), and strictly less than Sε/δ when positive. The lemma gives (2) for the real sum. This proof includes nonreal conjugate pairs, zeros of arbitrary multiplicity, and the case no exception lies above ε.

The leading constant is sharp in the elementary family h=1, f(z)=z²+A², λ<A arbitrarily close to λ, ε∈(0,λ) fixed. The output is 2(z²+A²−λ²), with two nonreal zeros, while Sε/δ=(A−ε)/(λ−ε) tends to 1 from above. In particular a universal multiplicative constant smaller than 2 in the real-count bound cannot hold.

## 4. Entire passage with uniform bounds

This section makes the use of (1) on the source's domain rigorous. Arbitrary local polynomial approximation alone would not justify an infinite differential series.

Take conjugation-invariant finite truncations of the canonical product of f, include its z^m factor, and write each truncation as a polynomial times exp(B_N z−γ z²), B_N real. Replace the exponential by
\[
(1+B_N z/M_N)^{M_N}(1-\gamma z^2/N)^N,\qquad
M_N\ge N(1+|B_N|^2)
\]
with integer M_N. These are real polynomials P_N, whose added zeros are real. Hence Sε(P_N)≤Sε(f) for every N, even if some exceptions have not yet been included. They converge locally uniformly to f: on each compact set the error in replacing exp(B_N z) tends uniformly to zero relative to exp(B_N z) by the choice of M_N, and the Gaussian approximation converges uniformly.

For h use its standard half-plane canonical representation
\[
h(z)=c z^\ell e^{-\beta z^2+\alpha z}
 \prod_j(1-z/\zeta_j)e^{z\operatorname{Re}(1/\zeta_j)},\quad
 \operatorname{Im}\alpha\ge0,\quad\operatorname{Im}\zeta_j\ge0,\quad
 \sum_j(|\zeta_j|^{-2}+|\operatorname{Im}(1/\zeta_j)|)<\infty.
\]
Here β≥0; this is the classical half-plane Laguerre–Pólya representation (Levin; e.g. Cardon, arXiv:2612.00388, Proposition 2.1). Truncate, replace the combined linear coefficient B_N=α+∑ Re(1/ζ_j) and Gaussian using the same construction. Since Im B_N≥0, the added zero −M_N/B_N, when present, is in the closed upper half-plane; the Gaussian zeros are real. Replace the argument by z−i/N at the end so that the resulting polynomials h_N have strictly upper roots and h_N(0)≠0. They converge locally uniformly to h.

For any η>γ and d>β the simultaneous approximants satisfy uniform bounds
\[
|P_N(z)|\le C_\eta e^{\eta |z|^2},\qquad
|h_N(z)|\le C_d e^{d |z|^2}.
\]
Indeed |(1-w)e^w|≤exp(|w|²/2) follows by bounding log |1-w|² by −2Re w+|w|². Split the product into a fixed finite head of minimal quadratic type and a tail with arbitrarily small sum of inverse squared root moduli; for h the additional imaginary inverse sum contributes only a bounded linear exponential. The linear replacements obey |(1+B_N z/M_N)^{M_N} exp(−B_N z)|≤exp(|B_N|²|z|²/(2M_N)); the Gaussian replacements are bounded by exp(γ|z|²) or exp(β|z|²). The small imaginary shift and finitely many initial approximants are absorbed using slack in d. A fixed shift of P_N likewise preserves the bound with any η>γ by starting with a slightly smaller exponent.

Choose η,d with 4ηd<1, possible by 4βγ<1. On |z|≤R, Cauchy's estimates optimized at radii sqrt(j/(2d)) and sqrt(j/(2η)) give for j≥1
\[
|[w^j]h_N(w)|\le C_d(2ed/j)^{j/2},\quad
|P_N^{(j)}(z+i\lambda)|\le C_R j!(2e\eta/j)^{j/2} e^{O_R(\sqrt j)}.
\]
Their product is bounded by a constant times sqrt(j)(4dη)^{j/2}exp(O_R(sqrt(j))), summable by Stirling. Thus dominated convergence of the series gives locally uniform convergence h_N(D)P_N(z+iλ)→h(D)f(z+iλ), and likewise of the conjugate branch. The limit of the real sums is the source's differential operator: on polynomials the symbol is e^{iλw}h(w)+e^{-iλw}h*(w), and the same estimates with a little slack prove local uniform convergence for that symbol too. The Fourier multiplier description agrees on any common absolutely admissible Fourier domain; for example kernels bounded by exp(−c|t|^{2+σ}) have this property. No unrestricted order>2 assertion is used.

Each polynomial output satisfies (2) with the same bound from f. If the limiting output is nonzero and had more nonreal zeros counted with multiplicity, take finitely many disjoint closed disks off the real axis containing more than that bound and with zero-free boundaries. Local uniform convergence and Rouché force the polynomial outputs to have the same counts, contradiction. This completes the entire-function proof.

The one-sided inequality itself also passes to any nonzero entire limit of admissibly approximated inputs with uniformly bounded H_t: each finite subset of limit zeros contributes no more than the input bound by the same Rouché argument. This is useful independently of taking a real part.

## 5. Scope and prior work

Source: Bränden–Chassé, [Classification theorems for operators preserving zeros in a strip](https://arxiv.org/pdf/1402.2795), arXiv:1402.2795v2, 29 June 2016, pp.3,6,22–24,29, J. Anal. Math. 132 (2017), 177–215, DOI 10.1007/s11854-017-0018-3. Checked indexed full text of property (II), Proposition 4.1, Theorem 4.5 and closing question §6(2), and direct screenshot of p.6 Theorem 1.8/Remark 1.10. Other screenshot requests for pp.24,29 failed. The literal question concerns operators of Theorem 1.8 with property (I); that theorem supplies strict shrink for positive shift λ. Our proof covers precisely the positive-shift family and their source admissible entire domain, even if only one narrower strip contains all but finitely many input zeros. The Fock point evaluation bound |f(z)|≤||f||_a exp(a|z|²/2) ensures the Gaussian coefficient bound required above under the source's stricter admissibility inequality. No claim is made here about all zero-shift representations independently satisfying (I) or all arbitrary strip preservers. The subsequent [heat-energy and representation corollaries](heat-excess-energy-agent5.md) show that Theorem 4.7 is in fact covered by the source's explicit shift λ/2, and cover positive Gaussian symbols and bounded distinct zero gaps; the unbounded-gap zero-Gaussian class remains open. For the Gaussian special case property (II) is known from Ki–Kim, DOI 10.1007/BF02788795 (2003).

Matrix majorization of polynomial zeros is classical: Pereira, Matrix-theoretical derivations of some results of Borcea–Shapiro on hyperbolic polynomials, DOI 10.1016/j.crma.2005.10.002 (2005), and Schmeisser, Estimates for the imaginary parts of the zeros of a polynomial, Mathematica Balkanica 16 (2002), address related spectral/imaginary-part majorization. The determinant/Schur argument in §2 is self-contained, and it would be inappropriate to claim discovery of the classical matrix principles. Preliminary scoped searches for later answers to the specific 2017 positive-shift property-(II) question did not locate one. The new contribution here is their application to obtain the uniform, sharp linear finite-exception estimate and the resulting complete admissible positive-shift theorem. The broader literature must still be checked before promotion.

This is an author-level strengthening and an independent alternative to A82's proof. It can serve as one independent mathematical route after review of exact source scope; it is not two independent reviews, and no new original problem or verified count is asserted.
