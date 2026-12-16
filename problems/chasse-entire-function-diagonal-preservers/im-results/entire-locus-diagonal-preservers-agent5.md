# Diagonal preservers of arbitrary transcendental entire zero loci

Agent 5 — 2026-12-12. Candidate solutions of Craven–Csordas Problem 1.2 (= Chasse Problem 18) and Chasse Problem 20. Source: T. Craven and G. Csordas, *The Fox–Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109–125, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), [author PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), printed p.110; M. N. Chasse, [*Linear Preservers and Entire Functions with Restricted Zero Loci*](https://people.kth.se/~chasse/dissertation.pdf), University of Hawai'i dissertation (May 2011), Chapter 2, Problems 18 and 20, printed pp.14–15. The primary indexed text was read; screenshot rendering failed. Scoped searches for the original problem numbers and arbitrary entire-function diagonal preservers did not locate the classifications below. Priority and interpretation require independent review.

## 1. Exact interpretation

For a sequence \(\gamma=(\gamma_k)_{k\ge0}\) define the diagonal transformation
\[
 T_\gamma\!\left[\sum_{k\ge0}a_k z^k/k!\right]
       =\sum_{k\ge0}\gamma_k a_k z^k/k!.
\]
For a meromorphic function \(Y\) the sampled sequence is \(\gamma_k=Y(k)\), all samples finite (removable singularities understood).

The published Problems 1.2/18 and 20 literally require a *transcendental entire* output whenever the input is an *entire* function with the prescribed zero locus. If polynomial inputs are included, there are no such \(Y\): the input \(1\), which has no zeros, yields only a constant or zero. We solve the natural nonvacuous interpretation in which the inputs too are transcendental entire functions, with no bound on their order. This does not assume that they belong to the Laguerre–Pólya class. The distinction matters: for the smaller LP class the classical multiplier-sequence operators are much less restricted. All results below require a transcendental (therefore nonzero) output for each admissible transcendental input.

**Theorem A (real-zero problem, including the real-coefficient restriction).** Suppose every real transcendental entire function with only real zeros is mapped to a transcendental entire function with only real zeros. If the samples are real, this holds exactly when
\[
 \gamma_k=C\lambda^k\quad(k\ge0),\qquad C,\lambda\in\mathbb R\setminus\{0\}.
\]
Even allowing complex samples and complex scalar multiples of real-rooted outputs changes only \(C\in\mathbb C\setminus\{0\}\); \(\lambda\) must remain real nonzero. The same classification holds if all complex-coefficient transcendental entire functions having only real zeros are permitted as inputs. For the strict-left-half-plane output alternative in Problems 1.2/18 (still real-zero inputs), the class is empty.

**Theorem B (arbitrary zero locus).** Let \(\Omega\subset\mathbb C\) be any set, no topological or geometric assumptions. Require \(T_\gamma\) to map every complex-coefficient transcendental entire function with zeros only in \(\Omega\) to a transcendental entire function with zeros only in \(\Omega\).
* If \(\mathbb C\setminus\Omega\) contains a nonzero point, precisely the samples \(\gamma_k=C\lambda^k\), \(C,\lambda\in\mathbb C\setminus\{0\}\), with \(\lambda^{-1}\Omega\subseteq\Omega\), qualify.
* If \(\Omega=\mathbb C\), the exact conditions are \(\sup_{k\ge1}|\gamma_k|^{1/k}<\infty\) and \(\gamma_k\ne0\) for all sufficiently large \(k\).
* If \(\Omega=\mathbb C\setminus\{0\}\), the same conditions hold, with the additional condition \(\gamma_0\ne0\).

This covers Problem 20 as stated for arbitrary complex zero loci and entire functions. If real samples are required, restrict the displayed samples to real (in the first case this forces \(C,\lambda\) real). A different variant imposing real coefficients on all inputs for arbitrary nonsymmetric \(\Omega\) is not asserted here. For the real-zero locus the real-coefficient variant is independently proved by Theorem A.

## 2. A necessary growth bound from zero-free entire inputs

In either theorem the domain contains all \(e^h\) with \(h\) a nonconstant real entire function; these are transcendental and zero-free. We claim the hypothesis of entire output implies the exponential bound
\[
 |\gamma_k|\le A B^k\qquad(k\ge0) \tag{1}
\]
for some \(A,B>0\). If the root growth were unbounded, take strictly increasing positive integers \(k_j\) with \(|\gamma_{k_j}|^{1/k_j}\ge j^2\), \(j\ge2\), and set
\[
 h(z)=\sum_{j\ge2}|\gamma_{k_j}|^{-1/2}z^{k_j}.
\]
This series is entire by the root test and has real nonnegative coefficients. It is nonconstant, \(h(0)=0\), and the coefficients of \(e^h\) are nonnegative, with its coefficient of \(z^{k_j}\) at least \(|\gamma_{k_j}|^{-1/2}\) (the term \(h\) in the exponential series already supplies it). The corresponding coefficient of \(T_\gamma[e^h]\) has absolute value at least \(|\gamma_{k_j}|^{1/2}\), whose \(k_j\)-th root is at least \(j\). The output series cannot be entire. This proves (1).

Conversely (1) makes \(T_\gamma\) a continuous linear map on the space of all entire functions with its compact-open topology. For \(f(z)=\sum c_kz^k\), Cauchy's estimate on the circle of radius \(2B R+1\) bounds the sum \(\sum|\gamma_k c_k|R^k\) by a constant times \(\max_{|z|=2BR+1}|f(z)|\); apply the same bound to differences. In particular every output is entire and limits on compacts commute with \(T_\gamma\).

## 3. Proof of Theorem A (real input)

For any nonzero real polynomial \(p\) having only real zeros, \(p(z)e^{\epsilon z}\) with \(\epsilon>0\) is an admissible transcendental input. As \(\epsilon\downarrow0\), these converge to \(p\) locally uniformly. By continuity (1) and Hurwitz's theorem on the two open nonreal half-planes, \(T_\gamma[p]\) has only real zeros or is identically zero. Thus when samples are real, \(\gamma\) is a classical Pólya–Schur multiplier sequence.

If samples are complex instead, apply the same argument to \((1+z)^n\) for all \(n\). Each nonzero output polynomial has real zeros only, hence all of its coefficients have one common complex phase up to real signs (factor it into real monic linear factors). For every pair of nonzero samples choose \(n\) containing both indices; their ratio is therefore real. A single global nonzero complex factor makes all samples real, so the real multiplier-sequence theorem applies after this normalization. This operation does not affect zeros or transcendence. We may assume real samples in the following.

The output \(T_\gamma[e^z]\) must be transcendental, so infinitely many \(\gamma_k\) are nonzero. The classical Pólya–Schur product characterization of its EGF (after possible global sign and alternating sign changes) is
\[
 C_0 z^r e^{\sigma z}\prod_i(1+\alpha_i z),\quad
 \sigma,\alpha_i\ge0,\quad\sum_i\alpha_i<\infty.
\]
It follows that there is an index \(r_0\ge0\) with \(\gamma_k=0\) for \(k<r_0\) and \(\gamma_k\ne0\) for every \(k\ge r_0\). In fact a transcendental such product has either \(\sigma>0\) or infinitely many positive factors; in either case all Taylor coefficients beyond the initial monomial are strictly positive. Undoing signs does not change support.

For every \(r\ge r_0\) and integer \(m\ge3\), apply the hypothesis to
\[
 f(z)=z^r e^{z^m}.
\]
Its only possible zero is at zero and it is transcendental. The output is
\[
 T_\gamma[f](z)=z^r H_{r,m}(z^m),\qquad
 H_{r,m}(w)=\sum_{j\ge0}\gamma_{r+mj}w^j/j!.
\]
By (1), \(H_{r,m}\) is entire of exponential type, with nonzero constant coefficient, and it is transcendental (all displayed coefficients are nonzero). If it has a nonzero root, the \(m\)-th roots of that root give at least one nonreal zero of \(T_\gamma[f]\), since \(m\ge3\). Consequently \(H_{r,m}\) is zero-free. Hadamard factorization of a zero-free entire function of order at most one yields
\[
 H_{r,m}(w)=\gamma_r e^{d_{r,m} w}
\]
for nonzero real \(d_{r,m}\), realness following from its real coefficients and nonzero constant coefficient. Comparing coefficients gives
\[
 \gamma_{r+2m}\gamma_r=\gamma_{r+m}^2\qquad(r\ge r_0,\ m\ge3). \tag{2}
\]

We use only \(m=3,4\). Let \(E\) denote forward shift on sequences on \(r\ge r_0\), and \(u_r=\log|\gamma_r|\). Equation (2) means \((E^3-1)^2u=(E^4-1)^2u=0\). The greatest common divisor of the polynomials \((t^3-1)^2\) and \((t^4-1)^2\) is \((t-1)^2\). The Euclidean algorithm provides polynomial Bézout coefficients (no negative powers), so \((E-1)^2u=0\) on this same tail. Hence \(u_r\) is affine in \(r\).

For signs \(s_r=\operatorname{sgn}\gamma_r\), (2) gives \(s_{r+6}=s_r=s_{r+8}\); using \(s_{r+8}=s_{r+2}\) gives period two. Thus \(\gamma_r=C\lambda^r\) on \(r\ge r_0\), for some real nonzero \(C,\lambda\).

If \(r_0>0\), now use \(r=r_0-1\) and \(m=3\). The transformed \(z^r e^{z^3}\) is
\[
 C\lambda^r z^r\big(e^{\lambda^3 z^3}-1\big).
\]
It has nonreal nonzero zeros, contradiction. Therefore \(r_0=0\), proving necessity. Sufficiency is immediate from \(T_\gamma[f](z)=C f(\lambda z)\), which preserves transcendence and reality of every zero for real nonzero \(\lambda\). This also works for complex-coefficient inputs with real zeros, while necessity already follows from the real subclass.

For the other requested alternative, all output zeros strictly in \(\Re z<0\), take the real-zero input \(z e^z\). The output has constant coefficient zero and is required to be transcendental, so it has a zero at zero. This contradicts strict left-half-plane location, regardless of \(\gamma\). Thus the strict alternative is empty as stated. If instead both input and output are required to have zeros in the same open left half-plane, Theorem B treats that different version.

## 4. Proof of Theorem B (arbitrary complex zero loci)

Suppose there is a nonzero \(w\notin\Omega\). Write \(U(z)=T_\gamma[e^z](z)\). By (1), \(U\) is of exponential type, and by hypothesis transcendental. It cannot have any nonzero zero \(\zeta\): the zero-free admissible input \(e^{(\zeta/w)z}\) would have output \(U((\zeta/w)z)\) with forbidden zero at \(w\).

Thus Hadamard factorization gives \(U(z)=C z^r e^{\lambda z}\), \(r\ge0,\ C,\lambda\ne0\) complex (if \(\lambda=0\) this would be a polynomial). Comparing exponential-generating coefficients yields \(\gamma_k=C(k)_{\underline r}\lambda^{k-r}\) for \(k\ge r\), zero for \(k<r\). Equivalently on every entire \(f\),
\[
 T_\gamma[f](z)=C z^r f^{(r)}(\lambda z).
\]
If \(r\ge1\), take the zero-free transcendental input \(f(z)=\exp((z-\lambda w)^{r+1})\). Its \(r\)-th derivative vanishes at \(\lambda w\) because its Taylor expansion there has constant term one and no terms of degrees \(1,\ldots,r\). Therefore the output has the forbidden nonzero zero \(w\), contradiction. It follows that \(r=0\) and \(\gamma_k=C\lambda^k\).

For any \(\zeta\in\Omega\), the input \((z-\zeta)e^z\) is admissible and has its unique zero at \(\zeta\), hence its output has zero at \(\zeta/\lambda\). Necessarily \(\lambda^{-1}\Omega\subseteq\Omega\). Conversely that condition and \(T[f](z)=C f(\lambda z)\) imply exactly the required zero-locus property and preserve transcendence. The argument includes empty \(\Omega\), where the inclusion is automatic.

If there is no nonzero forbidden point, either \(\Omega=\mathbb C\) or \(\Omega=\mathbb C\setminus\{0\}\). Necessity of (1) was proved in Section 2. Necessity of eventual nonzero samples follows as follows: if \(\gamma_k=0\) for infinitely many positive indices \(k_j\), take
\[
 f(z)=1+\sum_{j}2^{-k_j^2}z^{k_j}.
\]
It is entire and transcendental, has no zero at zero, and hence is admissible for either locus. Its output is the constant \(\gamma_0\), contradiction. In the punctured-plane case \(\gamma_0\ne0\) is necessary by taking \(e^z\), since a transcendental output with vanishing constant coefficient would have a forbidden zero at zero.

Conversely, (1) gives entire output; eventual nonzero samples mean that infinitely many nonzero input coefficients survive, so any transcendental input has transcendental output. If the locus excludes zero and the input is nonzero at zero, \(\gamma_0\ne0\) ensures the same for the output. There are no other forbidden points. This proves the claimed classification for every \(\Omega\).

## 5. Exact meromorphic-function descriptions, not just sequences

For an exponential sample sequence \(C\lambda^k\), choose any complex logarithm \(L\) of \(\lambda\). All meromorphic interpolants finite at the nonnegative integers are exactly
\[
 Y(z)=C e^{Lz}+\sin(\pi z)M(z), \tag{3}
\]
where \(M\) is arbitrary meromorphic on \(\mathbb C\) and holomorphic at the nonnegative integers. The forward implication uses the simple zeros of \(\sin\pi z\) there; conversely dividing the difference of any interpolant and the exponential by \(\sin\pi z\) has removable singularities there. If a real entire baseline is desired for negative real \(\lambda\), replace \(C e^{Lz}\) by \(C|\lambda|^z\cos(\pi z)\).

More generally for any exponentially bounded sample sequence \(\gamma\), an explicit entire interpolant is
\[
 I_\gamma(z)=\sum_{k=0}^\infty \gamma_k\,
     \frac{(-1)^k\sin(\pi z)}{\pi(z-k)}\,e^{-(z-k)^2}. \tag{4}
\]
Each summand's singularity at \(z=k\) is removable. The series converges locally uniformly by Gaussian decay in \(k\) on compact \(z\)-sets, despite the allowed exponential growth of \(\gamma_k\), and \(I_\gamma(k)=\gamma_k\) by cardinal interpolation. Thus all the meromorphic functions in the two exceptional loci of Theorem B are precisely \(I_\gamma+\sin(\pi z)M\) with the explicit sample conditions and arbitrary \(M\) as in (3).

Formula (4) also clarifies the general polynomial problem 1.1 / Chasse 17: one can give an exact formal parametrization by taking \(\gamma\) from the classical Pólya–Schur canonical EGF products and arbitrary \(M\). Those samples are exponentially bounded, since the nonnegative coefficients of the product \(z^r e^{\sigma z}\prod(1+\alpha_i z)\) are coefficientwise bounded by \(z^r e^{(\sigma+\sum_i\alpha_i)z}\), hence their exponential-generating coefficients grow at most polynomial times exponential; absorb the polynomial into an exponential bound. No global condition on the poles or growth of \(Y\) away from the sample points is necessary absent extra hypotheses. This is a formal consequence of the classical characterization, not claimed as a new independent solution count for Problem 1.1/17.

## 6. Status and review

The nonvacuous results in Theorems A and B use only growth bounds from zero-free entire test inputs, classical Pólya–Schur for real polynomials, Hadamard factorization, and elementary shift algebra. They address the unrestricted entire-function formulation, not the LP-only or finite-order-only variants. The literal polynomial-input wording is addressed separately rather than silently changed. The two questions are separately posed in the original literature, with Problem 20 the arbitrary-complex-locus extension; the restatement of Problem 1.2 as Problem 18 is one problem. Two nonauthor reviews and source/priority/interpretation decisions remain pending.
