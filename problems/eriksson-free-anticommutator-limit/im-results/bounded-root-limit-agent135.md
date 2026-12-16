# Bounded-input free anticommutator root limit, with vanishing complex outlier distance

## Statement and source scope

L. Eriksson, *Exact Real-Rootedness, Jacobi Christoffel-Darboux Duality, and Universal Weingarten Structure of the Finite Free Anticommutator*, AIRR v1, 2026-12-05, §7.3 first clause ([version](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/), [public TeX v1.0.2](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob cea9863fe1e12c2b522733c330b3e87425e9fe6e), asks whether the root distribution of the Haar-averaged anticommutator characteristic polynomial converges to the free anticommutator law when the two input empirical spectral laws converge weakly. Its wording does not explicitly impose uniform operator-norm bounds. The theorem below proves the bounded-input case and gives stronger confinement; it does not claim the general unbounded-input case or the separate broad nonlinear-structure question in §7.3.

**Theorem.** Let A_d,B_d be deterministic self-adjoint d by d matrices, real symmetric in the orthogonal case. Assume ||A_d||≤M_A, ||B_d||≤M_B uniformly, and their empirical spectral measures converge weakly to μ,ν. For Haar U in U(d) or O(d), put
\[
 C_d(U)=A_dUB_dU^*+UB_dU^*A_d,\qquad
 p_d(z)=\mathbf E\det(zI-C_d(U)).
\]
Write R=2 M_A M_B and I=[-R,R]. Then, counting multiplicity, the empirical **complex** root probability measures of p_d converge weakly on C to the spectral law of ab+ba for free self-adjoint a,b with laws μ,ν. No finite-dimensional real-rootedness assumption is used, even if both input matrices are indefinite.

In fact for every ε>0 all zeros of p_d eventually have distance less than ε from I. There is also a first-order-only proof of the weaker statement that for each fixed compact set in the complement of I the number of zeros is uniformly bounded, and that all root measures are tight and converge. The stronger assertion uses the known second-order freeness theorem.

Both proofs apply, with the appropriate fixed spectral interval and Lipschitz constant, to any fixed self-adjoint noncommutative polynomial W(A_d,UB_dU*) in place of the anticommutator.

## 1. Analytic centered factor

The case R=0 is immediate. Otherwise work on the connected Riemann-sphere domain D=(C union {infinity})\I. For x in I define
\[
 f_z(x)=-\int_0^x\frac{ds}{z-s}.
\]
It is single-valued and holomorphic in z on D, including f_infinity=0. Indeed its exponential is (z-x)/z, as follows by differentiation in x and equality at x=0. Define
\[
 g_d(z,U)=\operatorname{Tr} f_z(C_d(U)),\quad
 X_d(z,U)=g_d(z,U)-\mathbf E g_d(z,U),\quad
 F_d(z)=\mathbf E e^{X_d(z,U)}.
\]
These functions (with expectation as appropriate) are holomorphic on D; for each fixed d, the integral and derivatives can be interchanged on compact subsets by the uniform spectral bound. We have F_d(infinity)=1. For finite z in D the exact factorization is
\[
 p_d(z)=z^d\,e^{\mathbf E g_d(z,U)}F_d(z).
\tag{1}
\]
Thus all off-interval roots of the average polynomial are precisely the zeros of F_d, with the same multiplicities. This avoids any assumption that the average of real-rooted polynomials remains real-rooted.

## 2. Uniform exponential control

For any real differentiable h on I, the Hoffman-Wielandt inequality, Cauchy-Schwarz, and the scalar mean-value theorem give
\[
 |\operatorname{Tr}h(C_d(U))-\operatorname{Tr}h(C_d(V))|
 \le \sqrt d\,\|h'\|_\infty\,\|C_d(U)-C_d(V)\|_{\rm HS}.
\]
Furthermore
\[
 \|C_d(U)-C_d(V)\|_{\rm HS}\le 4M_AM_B\|U-V\|_{\rm HS}.
\]
This follows by expanding the two anticommutator products and UB_dU*-VB_dV* as a sum of two terms. For z outside I at distance δ, each of the real and imaginary parts of f_z has derivative in x of magnitude at most 1/δ. Consequently the real and imaginary centered traces each have Lipschitz constant at most L_d=4M_AM_B sqrt(d)/δ.

The Haar log-Sobolev/concentration theorem implies that for a real L-Lipschitz function h of Haar U or SO in Hilbert-Schmidt metric,
\[
 \mathbf E\exp(t(h-\mathbf Eh))\le
 \exp(Kt^2L^2/(d-2)) \quad(d\ge 3)
\tag{2}
\]
for a universal K (changing the finitely many small dimensions is harmless). A reference is E. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, Cambridge Tracts 218, 2019, Theorems 5.9, 5.16–5.17 ([author PDF](https://case.edu/artsci/math/mwmeckes/elizabeth/Haar_book.pdf)). The two O(d) components give the same C_d distribution: right multiplication by a fixed determinant-minus-one reflection commuting with B_d interchanges them and leaves UB_dU^T unchanged. Such a reflection can be chosen in an eigenspace of the real symmetric B_d. Thus (2) applies to both Haar choices.

Applying (2) to Re X_d gives, locally uniformly on D,
\[
 |F_d(z)|\le \mathbf E e^{\operatorname{Re} X_d(z,U)}
 \le \exp\bigl(K' M_A^2M_B^2/\delta^2\bigr)
\tag{3}
\]
for d≥3, with a universal K'. The bound includes a neighborhood of infinity, where δ grows. In particular (F_d) is a normal family. Also (2), or its variance consequence at t=0, gives uniform centered-trace L2 estimates
\[
 \|\operatorname{Tr}h(C_d)-\mathbf E\operatorname{Tr}h(C_d)\|_2
 \le K'' M_AM_B\|h'\|_\infty.
\tag{4}
\]
Here and below constants may be enlarged for d<3.

## 3. First-order-only proof of weak root convergence

Every subsequence of F_d has a further subsequence converging locally uniformly on D to a holomorphic F, with F(infinity)=1, hence F is not identically zero. For any compact K contained in D, choose a finite union of small neighborhoods of its finitely many limit zeros, together with a compact region avoiding zeros; on their boundaries use uniform convergence and Rouché, and on the remaining region use a positive minimum. This bounds the number of F_d zeros in K along the subsubsequence, counted with multiplicity. Therefore the number is uniformly bounded along the original full sequence: otherwise a subsequence with diverging counts contradicts the preceding argument. Equivalently one can cover K by finitely many coordinate disks with closures in D and boundaries free of limit zeros and use the argument principle.

There is also a fixed disk containing every root of p_d for all d. If not, some root sequence would tend to infinity. A normal-family subsubsequence has F(infinity)=1, hence is bounded away from zero in a small fixed neighborhood of infinity for sufficiently large d, contradicting (1). The finitely many omitted dimensions can be absorbed into the radius. Consequently the empirical root measures are tight and any weak subsequential limit is supported on I: the count outside an ε-neighborhood of I is O_ε(1).

For real z>R, f_z is real and F_d(z)≥1 by Jensen. The exact log-derivative identity, obtained from (1), is
\[
 \frac1d\frac{p'_d(z)}{p_d(z)}
 =
 \mathbf E\frac1d\operatorname{Tr}(zI-C_d)^{-1}
 +\frac1d\frac{F_d'(z)}{F_d(z)} .
\tag{5}
\]
The last term tends to zero locally uniformly on the real ray z>R, by Cauchy's derivative estimate applied to (3). No asymptotic centering approximation has been made.

First-order asymptotic freeness of A_d and UB_dU* gives convergence of the expected normalized traces of every polynomial in these matrices to the corresponding free trace. The uniform operator bounds imply moment convergence of the deterministic individual laws; no convergence of their original joint law is needed. One way to apply the usual invariant-ensemble theorem is to globally conjugate by another independent Haar V: VA_dV* and VUB_dU*V* are independent invariant ensembles because V and VU are independent Haar matrices. See Voiculescu's asymptotic freeness theorem, or Mingo–Speicher, *Free Probability and Random Matrices*, Springer 2017, chapter 4 (Haar conjugation theorem); for the real case Collins–Sniady (2006) and Mingo–Popa (2013/2014). Therefore the first term of (5) tends to the Cauchy transform of the free law of ab+ba; for fixed z>R this follows also from uniform polynomial approximation to the resolvent on I.

For z larger than the fixed disk radius, the left side of (5) is precisely the Cauchy transform of the empirical complex root measure at z. Along any weakly convergent subsequence it converges to the Cauchy transform of its limit (continuous bounded integrand on the common disk). The limit is supported on I, and equality of its Cauchy transform for all sufficiently large real z determines it: expand at infinity to obtain all moments, and apply polynomial density on I. Thus every subsequential limit is the free law. This proves weak convergence without any second-order theorem.

## 4. Stronger root confinement by second-order freeness

We now prove F_d converges locally uniformly on D to a **zero-free** function, ruling out even a fixed number of roots a definite distance from I.

The second-order freeness theorem for independent invariant ensembles says that centered (unnormalized) traces of any finite family of polynomials in the two matrices converge jointly to centered Gaussian variables, with limiting covariances prescribed by second-order freeness. In the complex case use J. A. Mingo, P. Śniady, R. Speicher, *Second order freeness and fluctuations of random matrices II: Unitary random matrices*, Adv. Math. 209 (2007), 212–240, [arXiv:math/0405258](https://arxiv.org/abs/math/0405258); in the real case use J. A. Mingo, M. Popa, *Real second order freeness and Haar orthogonal matrices*, [arXiv:1210.6097](https://arxiv.org/abs/1210.6097). Their second-order hypotheses hold here: each single invariant conjugate of a deterministic self-adjoint matrix has deterministic polynomial traces, hence vanishing higher trace cumulants, and a limiting moment law. In the real case transposes cause no extra issue because the matrices are real symmetric. As above, global conjugation gives two independent invariant ensembles, without requiring the original joint moment law of (A_d,B_d). The Gaussian limit follows from covariance convergence and vanishing cumulants of order at least three, with the Gaussian moment problem determinate.

Fix z in D finite. Approximate the real and imaginary derivatives in x of f_z uniformly on I by real polynomials, and integrate to approximate f_z by complex polynomials q_l with \(\|f'_z-q'_l\|_\infty\to0\). Centering eliminates arbitrary constants. From (4), for the complex centered traces \(Y_{d,l}=\operatorname{Tr}q_l(C_d)-\mathbf E\operatorname{Tr}q_l(C_d)\),
\[
 \sup_d \mathbf E|X_d(z)-Y_{d,l}|^2\longrightarrow0.
\tag{6}
\]
For each l, Y_{d,l} converges in law to a centered two-dimensional real Gaussian (real and imaginary coordinates), by the second-order theorem, and its covariance matrix converges. The limiting covariance matrices form a Cauchy sequence: use (6), the uniform L2 bound on X_d, and Cauchy-Schwarz to compare the covariances of two Y approximants before taking d→∞. Let their limit be Σ_z. The characteristic functions of X_d and Y_{d,l} differ by at most ||t|| times the L1 approximation error for t in R^2. Let first d→∞ then l→∞. The characteristic functions converge to those of the centered Gaussian with covariance Σ_z. This justifies the Gaussian limit X_z for the analytic linear statistic, without assuming a CLT for non-polynomial tests.

Equation (2) for 2 Re X_d shows uniform integrability of e^{X_d} (its squared magnitude has uniformly bounded expectation). The joint Gaussian convergence therefore implies
\[
 F_d(z)\longrightarrow \mathbf E e^{X_z}
 = \exp\bigl(\tfrac12\mathbf E X_z^2\bigr)\ne0.
\tag{7}
\]
The Gaussian exponential identity holds for any centered real Gaussian pair with complex linear combination, including singular covariance, by the real Gaussian MGF analytically continued in the two coefficients. At infinity F_d=1. Normality from (3) and pointwise uniqueness show local uniform convergence on D to the same holomorphic, everywhere nonzero limit (7). No explicit second-order covariance formula is required. For every ε>0, the sphere complement of the ε-neighborhood of I is compact in D. The limiting function has a positive minimum modulus there, so uniform convergence and (1) exclude all roots there for sufficiently large d. This proves the claimed all-root confinement.

## 5. Extension and remaining problem

For any fixed self-adjoint noncommutative polynomial W(X,Y), uniform input operator bounds give a fixed spectral interval I for W(A_d,UB_dU*). A telescoping expansion of each monomial bounds its Hilbert-Schmidt difference by a fixed constant times ||U-V||_HS. All preceding arguments, including both asymptotic freeness theorems, apply unchanged. This establishes weak convergence of zeros of Haar expected characteristic polynomials for arbitrary such W and vanishing distance of every zero to the fixed interval, even without finite real-rootedness.

This is an author-level analytic partial result for literal Eriksson OP7.3. The unrestricted weak-convergence hypothesis permits arbitrarily large o(d)-rank outliers, for which the uniform Lipschitz and common spectral interval used above need not hold. Extending to that setting, or constructing a counterexample, is still necessary before counting a full original solution. No claim is made to resolve the broad nonlinear-structure question. The finite-dimensional OP7.1 RR conjecture remains separate. Scoped priority for this particular centered-holomorphic-factor argument and general polynomial extension still requires independent review.
