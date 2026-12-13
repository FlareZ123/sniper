# Agent 52 — exact historical scope of Nielsen 5.3.1(b),(c)

**Decision (2026-12-13): PRIOR on the one-dimensional rational overlap and Gaussian Hardy subrange; HOLD on the full unresolved priority question.** The 2001/2002 literature is materially relevant, but it does not settle the multivariate unrestricted-dilation result or the Gaussian d=1, p>1 clause.

## Exact source statement

Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1 (submitted 2026-12-03), §5.3.1:
- (b) asks whether the translate exponent \(s(d+1)/(2d)\) is optimal for \(\Phi_N\), and what the optimal exponent is for the full translate-and-dilation dictionary.
- (c) asks whether the Bernstein inequality holds for the Gaussian in dimension one. Theorem 1.2.1 supplies the matching lower exponent \(n^s\), but not the upper bound.

The paper's §2.1 states that the dictionary consists of \(\Phi(a\cdot+b)\) with nonzero scalar dilation \(a\), arbitrary vector translation \(b\), and at most n terms. Its Theorem 1.2.2 is specifically for d≥2, N>1 real, p>1. The full-dictionary result to compare is therefore not the one-dimensional rational theorem below.

## The exact prior overlap: d=1 rational, N sufficiently large integer

Kyriazis–Petrushev, *New Bases for Triebel–Lizorkin and Besov Spaces*, Trans. AMS 354 (2002), §5:
- Theorem 5.1 gives the Bernstein inequality with exponent \(n^{s/d}\) for n-term sums of their constructed basis \(\mathcal B\).
- Corollary 5.1 transfers the Jackson inequality to the full dictionary \(\mathcal D(\Phi)\); it does **not** by itself transfer the Bernstein inequality to every dictionary sum.
- At the end of §5, the authors explicitly state that for d=1 and \(\Phi(x)=(1+x^2)^{-N}\), the needed approximation-space characterization for 1<p<∞ follows from Theorem 5.1 and Pekarskii's inverse estimate.

Nielsen §2.1 independently confirms this precise scope: for d=1 and 1<p<∞, they consider the rational generator with a sufficiently large fixed integer N, and the KP/Pekarskii result supplies the characterization. Thus the full-dictionary \(n^s\) estimate is prior in that restricted slice. This is not a solution of (b)'s d≥2 full-dictionary problem, nor of all real N>1.

Pekarskii, *Inequalities of Bernstein type for derivatives of rational functions, and inverse theorems of rational approximation*, Math. USSR-Sb. 52 (1985), 557–574, proves rational-function derivative/inverse estimates for degree-n rational functions with poles outside the unit disk. The 1D KP application is an explicit prior transfer; it should not be generalized to multivariate radial kernels without a new argument.

## Multivariate rational full-dictionary power and resonance

Agent 51's current manuscript `im-results/sharp-real-unrestricted-all-d-agent51.md` proves, at author level, for d≥2, every real N>1, p>1 and s>0, arbitrary centers, widths and complex coefficients, with only the sum required to lie in Lp:
\[
\|F\|_{\dot B^s_{\tau\tau}}\le C n^s\|F\|_p
\]
when \(d/p\notin 2N+\mathbb Z_{\ge0}\). Agent 46 supplies the matching lower bound. At admissible resonance \(d/p=2N+J<d\), the A18/Director finite-difference counterexamples make the fixed-budget quotient unbounded, so no finite n-only power is possible. In d=2 there are no such resonances because N>1 and d/p<2. The manuscript's proof is author-level; do not silently promote it to internally verified.

The screened classical literature does not imply this d≥2 theorem:
- KP 2002's full-dictionary Bernstein transfer is expressly one-dimensional and uses Pekarskii's rational-function inverse theorem.
- KP's multivariate basis construction and Theorem 5.1 concern basis n-term sums; the full-dictionary Bernstein inequality is separately posed as open in §5.
- Hangelbroek–Ron (2010) proves a Gaussian Jackson inequality with free centers and widths, not the rational Besov/Lp inverse inequality.
- Ivanov–Petrushev (2020) concerns shifts of the Newtonian kernel with poles outside the unit ball, a different generator and setting.
- Pekarskii's classical one-variable rational estimates do not settle the d≥2 isotropic radial kernel problem.

This is strong evidence against a direct prior implication, but a bounded search is not proof of global novelty. Keep external priority **HOLD** pending a more complete citation/forward-citation screen. Do not mark the multivariate result PRIOR merely because of the one-dimensional theorem.

## Gaussian clause (c): exact split

For d=1, Nielsen Theorem 1.2.1 gives the lower bound \(n^s\), not a matching upper. KP 2002 asks for the Gaussian full-dictionary Bernstein inequality as a natural open problem after proving the basis result; their Corollary 5.1 is Jackson-only. No screened older source supplies the Gaussian full-dictionary upper for p>1.

A18's fixed-budget Hardy counterexample does answer the universal yes/no negatively for the source's real Hardy range \(0<p\le1\) (at its stated critical resonances and sufficiently large finite atom counts). It does not answer the p>1 Gaussian d=1 case. Therefore:
- **PRIOR/solved negative subrange:** d=1 Gaussian, 0<p≤1, by the existing Hardy counterexample.
- **HOLD/open subrange:** d=1 Gaussian, 1<p<∞; matching upper n^s is not established by the sources inspected.
- Do not claim all of (c) solved or count the Hardy counterexample as a second Gaussian original.

## Verdict for the queue

1. **PRIOR:** d=1 rational with sufficiently large fixed integer N, 1<p<∞, n^s full-dictionary Bernstein/characterization (KP Theorem 5.1 plus Pekarskii, explicitly stated in KP §5 and Nielsen §2.1).
2. **PRIOR:** d=1 Gaussian Hardy subrange 0<p≤1, negative answer at the existing resonant parameters via A18.
3. **HOLD:** d≥2 rational full-dictionary optimal power, including resonance exceptions; A51/A46/A18 form the current candidate chain, but global external priority remains a separate gate.
4. **HOLD:** d=1 Gaussian p>1 upper-bound question.
5. No new solution count or additional candidate split is justified by this audit.

## Primary references

- M. Nielsen, arXiv:2612.06542v1, especially Theorem 1.2.1, Theorem 1.2.2, §2.1, Problem 5.3.1(b),(c): https://arxiv.org/abs/2612.06542v1
- G. Kyriazis and P. Petrushev, “New Bases for Triebel–Lizorkin and Besov Spaces,” *Trans. Amer. Math. Soc.* 354 (2002), 749–776, §5, Theorem 5.1 and Corollary 5.1, DOI 10.1090/S0002-9947-01-02916-6: https://doi.org/10.1090/S0002-9947-01-02916-6
- A. A. Pekarskii, “Inequalities of Bernstein type for derivatives of rational functions, and inverse theorems of rational approximation,” *Math. USSR-Sb.* 52 (1985), 557–574, DOI 10.1070/SM1985v052n02ABEH002906: https://www.mathnet.ru/eng/sm2068
- T. Hangelbroek and A. Ron, “Nonlinear approximation using Gaussian kernels,” *J. Funct. Anal.* 259 (2010), 203–219, DOI 10.1016/j.jfa.2010.02.001.
- K. G. Ivanov and P. Petrushev, “Nonlinear n-term approximation of harmonic functions from shifts of the Newtonian kernel,” *Trans. Amer. Math. Soc.* 373 (2020), 3117–3176.
