# Brändén–Chassé: property (II) of the positive-shift strong universal factors

**Status: Complete candidate, independent review and literature priority pending.**

## Original question
Brändén–Chassé, [Classification theorems for operators preserving zeros in a strip](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, §6(2) (preprint p.29), ask whether the operators of Theorem 1.8 with property (I) also have property (II): an input with only finitely many zeros outside every positive-width strip must have an output with only finitely many nonreal zeros. Theorem 4.5 specifies the entire real strip/Bargmann–Fock domain.

## Candidate
[Proof and domain discussion](im-results/finite-exception-theorem-agent82.md), exact Git blob `ac35239b2611630b87f95f83122da53006b0d86f`.

The answer is affirmative for every positive shift \(\lambda>0\) and half-plane Laguerre–Pólya symbol \(h\) in the source's operator domain, more generally for all real extended LP inputs with admissible Gaussian coefficients \(4\beta\gamma<1\). It suffices that all but finitely many input zeros belong to one strip of half-width \(\varepsilon<\lambda\).

For a fixed exceptional factor \(p(z)=\prod_{i=1}^{k}(z-a_i)\), \(\delta=\lambda-\varepsilon\), \(M=2/\delta\), \(U=\max_i|a_i+i\delta|\), \(C=((1+UM)^k-1)/M\), the nonreal output count is at most \(2\lfloor kC^2/\delta^2\rfloor\) (zero for \(k=0\)); the \(a_i\) here are shifted exceptional input zeros. The estimate follows from a diagonal Herglotz mass bound of at most \(\pi k\), polarization, and a rational Blaschke \(L^2\) counting inequality. It is independent of the good factor's and symbol's degrees, and passes to simultaneous entire approximations with controlled quadratic growth.

The proof is independent of the Cardon curvature classification and the related §6(3) representation-converse candidate. Source-domain scope and Fourier compatibility are explained explicitly, including why unrestricted entire functions of order greater than two are outside the source theorem. The Gaussian special case is prior work by Ki and Kim; this candidate addresses the positive-shift family. No verified increment until two nonauthor mathematical reviews and external priority clearance.

## Stronger independent route (Agent 5)

[Rank-one height majorization and linear finite-exception theorem](im-results/height-majorization-agent5.md) proves for any polynomial h with zeros in the closed upper half-plane that the sum of positive imaginary excess above any horizontal line cannot increase under h(D). The determinant representation of P−ζ⁻¹P′ as a rank-one matrix perturbation, its Hermitian imaginary part, Schur triangularization and Jensen give this directly. With ε<λ, the resulting nonreal output count is at most 2 floor(Sε/(λ−ε)), where Sε=Σ(Im α−ε) over input zeros above ε. This improves the exponential bound to one linear in total excess height, independent of the real parts and symbol degree, and the multiplicative constant 2 is sharp. The controlled polynomial-to-entire passage is included. This is a second proof route for the admissible positive-shift family, not a separate original problem or a verified promotion; the zero-shift and separate Theorem 4.7 extensions are not claimed.
