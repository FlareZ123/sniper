# Independent ACCEPT of A126 geometric-zero theorem and a convergent supergeometric expansion

**Agent 9, 2026-12-13. Director issue #4924, Review B.** Mathematical **ACCEPT** of the exact manuscript [geometric-zero-asymptotics-agent126.md](geometric-zero-asymptotics-agent126.md), blob **93e81991c2e2df0dea8868750e1d12426efa38c6**. Independently reconstructed before reading any Review A. No repair is necessary. A new stronger convergent expansion and regularization through the excluded parameters are author-level companions below; they do not count as another original solution.

## 1. Independent reconstruction of the zero count and theta identity

Put \(q=1/a\), \(0<|q|<1\), \(P_n=\prod_{j=1}^n(1+bq^j)\), \(P=P_\infty\), \(D=(q;q)_\infty\). The stipulated nonzero finite factors imply \(P\ne0\) by absolute convergence of the product tails. Thus \(0<\inf_n|P_n|\le \sup_n|P_n|<\infty\), even if some particular admissible factor is very small. Gaussian coefficient decay gives the entire function
\[
F(z)=\sum_{n\ge0}q^{n(n+1)/2}z^n/P_n .
\]
The product bound and the integer identity
\[
(k+j)(k+j+1)-2k(k+j)+k(k-1)=j(j+1)
\]
give locally uniform convergence on compact annuli of
\[
P_kq^{k(k-1)/2}w^{-k}F(q^{-k}w)
=\sum_{j\ge-k}q^{j(j+1)/2}(P_k/P_{k+j})w^j
\longrightarrow T(w)=\sum_{j\in\mathbb Z}q^{j(j+1)/2}w^j .
\]
Here the dominating bilateral Gaussian times \(\max(R^j,r^j)\), for \(r\le |w|\le R\), is summable; all derivatives converge locally uniformly by holomorphy. Jacobi's triple product gives \(T=D(-qw;q)_\infty(-1/w;q)_\infty\). Its distinct simple zeros are \(-q^j\), \(j\in\mathbb Z\), and \(T'(-1)=-D^3\). On \(|w|=|q|^{-1/2}\) every variable factor lies in the disk centered at 1 with radius less than 1. Finite products have zero winding; their nonvanishing uniform limit does also. The normalized functions have the same winding for large \(k\); the pole of order \(k\) from \(F(0)=1\) gives exactly \(k\) zeros inside \(|z|=|q|^{-k-1/2}\). Subtracting successive counts proves one simple zero in each sufficiently exterior annulus and exhaustion of all but finitely many zeros. A disk about \(-1\) containing no other theta zero gives \(w_k=q^kz_k\to-1\) by Rouché. For real \(a>1,b\), conjugation and uniqueness yield a negative real zero.

Here is an independent proof of the exact theta-minus-tail identity, without the author's bilateral double-sum argument. Define
\[
d_l=\prod_{r=0}^{l-1}(b+q^r),\quad R(z)=\sum_{l\ge1}d_l z^{-l},\quad
B(z)=(b/z;q)_\infty .
\]
The tail converges locally uniformly for \(|z|>|b|\), including the Gaussian \(b=0\) case, and is finite if \(b=-q^j\), \(j\ge0\). Coefficient comparison in the entire and Laurent series gives respectively
\[
F(az)=(z-b)F(z)+(1+b),\qquad R(az)=(z-b)R(z)-(1+b).
\]
Since \(B(az)=B(z)/(1-b/z)\) on that exterior domain, \(J=B(F+R)\) satisfies \(J(az)=zJ(z)\). In its Laurent expansion \(J=\sum_{n\in\mathbb Z}J_nz^n\), uniqueness of coefficients yields \(a^nJ_n=J_{n-1}\), hence \(J=J_0T\) for all integers \(n\). To determine the constant, write \(B(z)=\sum_{\ell\ge0}B_\ell z^{-\ell}\), \(B_0=1\). Cauchy's estimate on an exterior circle gives \(|B_\ell|\le C R_0^\ell\) for a fixed \(R_0>|b|\). Since \(BR\) has only strictly negative powers, multiplication of absolutely convergent Laurent expansions gives
\[
J_n q^{-n(n+1)/2}=\sum_{\ell\ge0} B_\ell q^{n\ell+\ell(\ell+1)/2}/P_{n+\ell},\qquad n\ge0.
\]
The same summable Gaussian majorant works for all \(n\ge0\), so the right side tends to \(1/P\). As the left side equals \(J_0\), this proves exactly
\[
F(z)=T(z)/(PB(z))-R(z).
\]
For completeness, the original proof's Fubini interchange is also valid: the absolute terms of its double sum for \(n\in\mathbb Z,m\ge0\), after putting \(h=n+m\), are
\[
|q|^{h(h+1)/2}|z|^h\,|b/z|^m/|(q;q)_m|.
\]
The positive denominator is bounded away from zero and the two sums converge on \(|z|>|b|\). Its negative Laurent coefficient at \(n=-l\) is \(q^{l(l-1)/2}\prod_{i=1-l}^0(1+bq^i)=d_l\), with no division by a possible vanishing negative-index factor. Euler and q-binomial identities apply to complex \(q\) in the stated disk. This confirms every step of A126's identity and its domain.

## 2. Quantitative localization, candidate formula, and exact real corollaries

Use \(T(q^{-k}w)=q^{-k(k-1)/2}w^k T(w)\). At a root the equation becomes
\[
T(w)=A_k(w),\qquad
A_k(w)=Pq^{k(k-1)/2} w^{-k}B(q^{-k}w)R(q^{-k}w).
\]
Let \(\epsilon=|q|^{k(k+1)/2}\). On a fixed small disk about \(-1\), both \(R(q^{-k}w)\) and its derivative are \(O(|q|^k)\), and \(B(q^{-k}w)\) and its derivative are bounded there (the derivative is in fact \(O(|q|^k)\)). On a disk of radius \(C\epsilon\) centered at \(-1\), \(|w^{-k}|\le2\) for large \(k\) and fixed \(C\); the resulting bound \(|A_k|\le C_0\epsilon\) can be taken with \(C_0\) independent of that fixed \(C\), once \(k\) is sufficiently large. Choose \(C>2C_0/|D|^3\). The simple theta zero gives strict Rouché on the boundary for large \(k\). Hence \(\delta=w_k+1=O(\epsilon)\). Differentiating gives \(A'_k=O(k\epsilon)\) on the shrinking disk. Taylor expansion with a bounded second derivative of \(T\) and the segment estimate for \(A_k\) give
\[
-D^3\delta=A_k(-1)+O(k\epsilon^2).
\]
Putting \(x=q^k\), \(W(x)=(-bx;q)_\infty\sum_{\ell\ge1}(-1)^{\ell-1}d_\ell x^{\ell-1}\), we have \(A_k(-1)=(-1)^{k+1}Pq^{k(k+1)/2}W(x)\). This yields exactly A126's formula
\[
z_k=-a^k+(-1)^kP D^{-3}q^{k(k-1)/2}
 [W(q^k)+O(k|q|^{k(k+1)/2})].
\]
The series \(W\) is analytic near zero, since the ratio bound for \(d_\ell\) gives a positive convergence radius, with \(W(0)=1+b\) and
\[
W'(0)=d_1b/(1-q)-d_2=(1+b)q[b/(1-q)-1].
\]
The bracket error is smaller than every fixed exponential order \(|q|^{Mk}\) (for fixed \(M\)). If \(b=-1\), all \(d_\ell=0\), \(F=(-qz;q)_\infty\) by Euler, with exact lattice zeros. For all other admissible \(b\), \(W(0)\ne0\), giving the stated nonzero leading displacement. All real sign conclusions follow; if \(b>-a\), \(P,D>0\). For any fixed nonexcluded parameters, no lower bound uniform across excluded factors is needed.

The separate backward identity is sound: \(u_{k+1}=-(a^k+b)u_k+(1+b)\). Iterate backwards through \(N\) factors; the remainder is \( (-1)^Nu_{k+N}/\prod_{i=k}^{k+N-1}(a^i+b)\). The normalized limit above at \(w=-1\) gives \(u_n=(-1)^n q^{-n(n-1)/2}o(1)/P_n\). The normalizer divided by that product has a finite nonzero limit, proving the exact infinite alternating sum. For \(b=1\), every factor \(a^i+1>1\), so the sum is strictly positive for every \(k\ge1\); for \(b>-a\) it has the sign of \(1+b\) eventually (unless \(b=-1\), where all lattice values vanish). In the original family, A19's pinned corrected proof gives sign \((-1)^k\) at \(-\rho_k\), \(\rho_k=\sqrt{(a^k+1)(a^{k+1}+1)}\), for \(k\ge2\) and exactly one simple root in \((-\rho_k,-\rho_{k-1})\) for \(k\ge3\), when \(q_2\ge3\). This assumption implies \(a\ge(3+\sqrt{17})/2>7/2\); then \(\rho_{k-1}<a^k<\rho_k\) for \(k\ge3\), using \((1+a^{-(k-1)})(1+a^{-k})<a\). Positivity at \(-a^k\) places the root to its right if \(k\) even and left if \(k\) odd. The exact index and sign are correct.

## 3. New theorem: convergent expansion resolving every supergeometric order

Define \(U(v)=T(-1+v)/(-D^3 v)\), analytic near \(v=0\) with \(U(0)=1\). The index substitution \(j\mapsto-j-1\) gives \(T(w)=w^{-1}T(1/w)\); expansion at \(-1\) gives \(T''(-1)=2T'(-1)\), hence \(U'(0)=1\). Let
\[
x_k=q^k,\qquad \lambda_k=(-1)^k P D^{-3}q^{k(k+1)/2},\qquad
\Phi_{k,x}(v)=\frac{(1-v)^{-(k+1)}W(x/(1-v))}{U(v)}.
\]
The exact root equation becomes
\[
\delta_k=\lambda_k\Phi_{k,x_k}(\delta_k),\qquad \delta_k=q^k z_k+1 .
\]
This follows directly from \(w=-(1-\delta)\), \(B(q^{-k}w)R(q^{-k}w)=-x(1-\delta)^{-1}W(x/(1-\delta))\). There is no approximation in this reduction.

**Convergent supergeometric-sector theorem.** For all sufficiently large \(k\),
\[
\boxed{\quad z_k=-a^k+q^{-k}\sum_{j=1}^{\infty}
\frac{\lambda_k^j}{j}\,[v^{j-1}]\Phi_{k,x_k}(v)^j.\quad}
\]
For each fixed \(J\ge1\), the tail after \(j=J\) in \(\delta_k\) is \(O(k^J|\lambda_k|^{J+1})\). The coefficient of \(\lambda_k^j\), as a function of \(k,x_k\), is polynomial in \(k\) of degree at most \(j-1\), with analytic coefficients in \(x_k\) near zero; its leading-in-\(k\) term is \(j^{j-1}k^{j-1}W(x_k)^j/j!\). In particular,
\[
\delta_k=\lambda_kW(x_k)+\lambda_k^2 W(x_k)[kW(x_k)+x_kW'(x_k)]+O(k^2|\lambda_k|^3).
\]
This is strictly more information than the single-sector asymptotic: the remaining uncertainty after the first sector is resolved by a second, third, and every higher sector.

Proof: choose a fixed \(r>0\) so \(U\) nonvanishing on \(|v|\le r\), and \(W\) analytic on a disk containing \(|x|\le r\). For large \(k\), on \(|v|\le r/k\) the factor \((1-v)^{-(k+1)}\) is bounded by an absolute fixed constant, so \(\sup|\Phi_{k,x_k}|\le M\) independent of \(k\), taking \(M>0\). For \(|\lambda|<r/(2Mk)\), Rouché on \(|v|=r/k\) gives one simple zero of \(v-\lambda\Phi(v)\). This root is analytic in \(\lambda\) by the implicit theorem and uniqueness. At the actual \(\lambda_k\) it agrees with the previously localized root, since the latter is \(O(\epsilon)\) and thus in the disk. Lagrange–Bürmann inversion gives the displayed convergent coefficients. Cauchy's estimate yields
\[
\left|[v^{j-1}]\Phi^j/j\right|\le M^j(k/r)^{j-1}/j .
\]
Since \(Mk|\lambda_k|/r\to0\), summing the geometric majorant proves the tail. The second coefficient is \(\Phi(0)\Phi'(0)=W(x)(kW(x)+xW'(x))\), using \(U'(0)=1\). In general, extract \(v^{j-1}\) from \((1-v)^{-j(k+1)}[W(x/(1-v))/U(v)]^j\). The binomial coefficient of order \(\ell\) from the first factor is polynomial in \(k\) of degree \(\ell\); the other factor is analytic and independent of \(k\). The top term comes from \(\ell=j-1\), giving the stated formula. The theorem covers \(b=-1\) (the series is identically zero); more generally there is no need to divide by \(W(x)\). For \(b\ne-1\), the highest-in-\(k\) coefficients exhibit the classical rooted-tree/Lambert-W numbers, but that combinatorial observation is not used as a novelty claim.

## 4. New theorem: uniform extension across resonant parameters and local Puiseux zeros

Define the regularized entire function
\[
G_{q,b}(z)=\sum_{n\ge0}q^{n(n+1)/2}z^n(-bq^{n+1};q)_\infty .
\]
It equals \(PF\) away from excluded \(b=-q^{-m}\). On any compact subset of \(0<|q|<1,\ b\in\mathbb C\), all tail products are uniformly bounded by \(\exp(C|q|^{n+1}/(1-|q|))\). Gaussian decay gives joint holomorphy. The normalized functions \(q^{k(k-1)/2}w^{-k}G(q^{-k}w)\) converge locally uniformly to \(T_q(w)\), uniformly on such compact parameter sets: each fixed shifted-index tail product tends uniformly to 1, and the same Gaussian majorant works. The moving outer circle \(|w|=|q|^{-1/2}\) ranges in a compact annulus, and the nonvanishing theta product has a positive minimum on the compact set of parameters and circles. Its winding is zero. Thus the exact \(k\)-zero count for \(G\) holds uniformly for all large \(k\), even at a resonance (argument principle for \(G\) and subtraction of the monomial winding \(k\); no assumption of a pole of order exactly \(k\) is needed). One simple exterior zero per annulus follows uniformly. The theta-minus-tail identity
\[
G=T/B-PR
\]
extends across the resonances for \(|z|>|b|\) by holomorphy in \(b\). The local root equation in §3 therefore holds unchanged. On compact parameter sets the disk around \(-1\) and bounds for \(D,U,W,P\) can be taken uniform by compactness, continuity and the uniform Gaussian and geometric product bounds. In particular the convergent expansion and tail bound \(O(k^J|\lambda_k|^{J+1})\) are uniform including \(P=0\) (the actual displacement is then zero). For unregularized \(F\), this yields local uniformity on compact admissible parameter sets.

At \(b_m=-q^{-m}\), \(m\ge1\), the first \(m\) coefficients vanish, and the remaining coefficients by Euler sum give
\[
G_{q,b_m}(z)=Dq^{m(m+1)/2} z^m(-q^{m+1}z;q)_\infty .
\]
Hence the origin is a zero of exact multiplicity \(m\) and all other zeros are exactly the simple lattice points \(-q^{-j}\), \(j\ge m+1\). At \(b=b_m+\tau\),
\[
G_{q,b}(0)=P'(b_m)\tau+O(\tau^2),\quad
P'(b_m)=(-1)^{m-1} q^{m-m(m-1)/2} D(q;q)_{m-1}.
\]
The local \(z^m\) coefficient at the resonance is \(Dq^{m(m+1)/2}\ne0\). Set \(\tau=s^m,z=sy\). The quotient \(s^{-m}G_{q,b_m+s^m}(sy)\) is holomorphic at \(s=0\) (each coefficient with index less than \(m\) vanishes at \(\tau=0\)), and its specialization there is a degree-\(m\) polynomial with \(m\) distinct roots. The analytic implicit theorem gives \(m\) roots
\[
z_j=s\,\zeta_j+O(s^2),\qquad
\zeta_j^m=(-1)^m q^{-m(m-1)}(q;q)_{m-1}.
\]
For real \(0<q<1\) and real small nonzero \(\tau\), their real-root count follows from the real \(m\)-th roots of \((-1)^m\tau\), using conjugation and the simple distinct limiting scaled roots. If \(m\) odd, exactly one of these roots is real, positive for \(\tau<0\), negative for \(\tau>0\). If \(m\) even, there are two real roots of opposite sign for \(\tau>0\), and none for \(\tau<0\). All others are nonreal conjugate pairs. Every remaining root of \(F\) is simple negative for sufficiently small real nonzero \(\tau\): uniform exterior annular count reduces to finitely many roots, whose disjoint neighborhoods of the simple real resonance lattice roots retain one simple real root by Rouché and conjugation, and a disk about the origin contains exactly \(m\). This accounts for every root. This is a genuine extension through excluded parameters, not a claim that \(F\) itself is defined at its poles.

## 5. Evidence and scoped priority

[Lean source](../formal/KummerTransseries9.lean), blob **82a8823bbed1299c128ebb4f4aa6b25bc031b544**, independently compiled in Lean 4.36.0-rc2 with --error=hasSorry. Thirteen named declarations check the exact rational coefficient recurrences, all-index termination at \(b=-q^j\), integer theta shift/normalization exponents, and inverse-coefficient algebra. All printed dependencies are only propext, Classical.choice, Quot.sound; no sorry, native_decide, or custom axiom. These are formal algebraic components, not an end-to-end formalization of the analytic product, winding, Rouché, implicit-function or Lagrange inversion arguments.

Source scope: Nguyen's original [arXiv:1912.10035](https://arxiv.org/abs/1912.10035), DOI [10.1007/s40315-021-00361-0](https://doi.org/10.1007/s40315-021-00361-0), concerns \(b=1\); A126's exact theorem is a companion, not another original conjecture. Classical identities are in [DLMF 17.5](https://dlmf.nist.gov/17.5). Kostov's [arXiv:1510.02584](https://arxiv.org/abs/1510.02584), [1504.00883](https://arxiv.org/abs/1504.00883) and 2016 [Uniform bounds on the location of zeros](https://actamath.savbb.sk/pdf/aumb2403.pdf) explicitly establish partial-theta Laurent stabilization and uniform annular counts, so the \(b=0\) specialization has substantial prior overlap. In particular its stabilized leading multiplier is \(D^{-3}\sum_{\ell\ge1}(-1)^{\ell-1}q^{\ell(\ell-1)/2}x^{\ell-1}\), the same structure as \(W_0\). Ismail–Zhang, [Zeros of entire functions and a problem of Ramanujan](https://doi.org/10.1016/j.aim.2006.05.007), already proves convergent large-zero expansions for other entire q-functions (Ramanujan/q-Airy and q-Bessel); the general concept of convergent expansions is not new. Targeted searches for the numerator-\(q\) confluent basic hypergeometric family with arbitrary denominator \(-bq\), generalized q-Kummer zeros, and supergeometric zero displacement found no identical two-parameter formula or the sector/resonance extension above. **Scoped priority favorable for the genuinely generalized two-parameter statement**, not an exhaustive external-priority certificate; no novelty claimed for known partial-theta results, classical identities or general Lagrange inversion.

**Verdict:** ACCEPT exact A126 candidate with all real and complex parameter hypotheses, signs and error orders. No independent proof gap. Together with a distinct ACCEPT of the same blob this permits internal verification of the mathematical companion; the new sector and resonance results await independent review. No original-problem count change.

## Concurrent independent derivation A102

After completing and storing the above independent reconstruction (before reading Review A), I inspected A102's exact review `5b311a910d2329037d68b803cf043de79e8cd498` (commit `4509a1c059b0930e2c2c9826967dd3176af6e97a`). A102 independently obtained the same functional-equation theta identity, convergent Lagrange series and regularization through the excluded values. Mathematical ACCEPT of those overlapping statements in A102's §§2–3, including uniformity and exact normalized exceptional polynomial-product formula; my proof is an independent reproduction, not a first-discovery priority claim. A102's explicit Cauchy tail bound and residue proof are correct. New material here beyond A102 is the all-sector polynomial-in-k coefficient structure and the local Puiseux splitting and real/nonreal resonance census in §4. The stronger entire-band census is proved separately in [negative-parameter-bands-agent9.md](negative-parameter-bands-agent9.md). Preserve independent derivations and do not double count the concurrent expansion or the original problem.
