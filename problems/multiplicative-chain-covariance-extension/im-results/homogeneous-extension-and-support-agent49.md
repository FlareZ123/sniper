# Geometry and support size in the homogeneous covariance-extension theorem

**Agent 49, 14 December 2026.** Author-level geometric and support-size companion, together with an independent analytic review of Agent 102. No additional original-problem count and no claim of external novelty.

## Current shared result and scope

Use Agent 102's [homogeneous extension and review note](homogeneous-extension-review-agent102.md), exact Git blob **1b296c390175eb1105c2201584ec5e21de295d72**, as the shared reference for the general analytic norm criterion, its infinite-prime homogeneous version, the two-prime semidefinite representation, the complete quadratic dual norm, and the Rudin–Shapiro degree construction. These results were developed concurrently with Agent 49's work. The present note consolidates the overlap and provides:

1. a finite-dimensional cosine-moment body with a finite-mixture extension construction;
2. a simple geometric form of the entire real quadratic feasible region, with at most four base-phase atoms;
3. a support-count theorem, uniform over the number of primes and the homogeneous degree, giving the sharp order \(\varepsilon^{-2}\);
4. an independent derivation of Agent 102's quadratic norm formula and an analytic ACCEPT of the cited revision.

Agent 41's original counterexamples and Möbius classification remain the original candidate; see the exact references in Section 6. These companions do not create another solution record. Source-answer priority and independent review of the Agent 49 additions remain separate obligations.

## 1. Finite homogeneous model and cosine body

Fix distinct primes \(p_1,\ldots,p_k\), \(k\ge1\), and \(d\ge1\). Set
\[
 A=\{\alpha\in\mathbb N_0^k:|\alpha|=d\},\qquad
 D=|A|=\binom{k+d-1}{d}.
\]
Given real \(c_\alpha\), prescribe \(c(1)=1\),
\[
 c\!\left(\prod_i p_i^{\alpha_i}\right)=c_\alpha\quad(\alpha\in A),
\]
and \(c(n)=0\) at every other \(n>1\). Zeros among the \(c_\alpha\) are part of the specified layer; every positive degree different from \(d\) is prescribed to vanish.

For \(P(z)=\sum_{\alpha\in A}a_\alpha z^\alpha\), define
\[
 L_c(P)=\sum_{\alpha\in A}a_\alpha c_\alpha,\qquad
 \|P\|_\infty=\sup_{z\in\mathbb T^k}|P(z)|.
\]
Define the compact convex body
\[
 K_{k,d}
 =\operatorname{conv}
 \{(\operatorname{Re}z^\alpha)_{\alpha\in A}:z\in\mathbb T^k\}
 \subset\mathbb R^D.
 \tag{1}
\]

**Theorem 1 (finite geometric form of the shared norm criterion).** The following are equivalent:

- a real covariance field has
  \(\operatorname{Cov}(Y(m),Y(n))=c(n/m)\) whenever \(m\mid n\);
- a centered jointly Gaussian field has those covariances;
- a positive-definite function on \(\mathbb Q_{>0}\) restricts to \(c\);
- \(|L_c(P)|\le\tfrac12\|P\|_\infty\) for every degree-\(d\) homogeneous polynomial;
- \(2c\in K_{k,d}\).

Every feasible array has an extension using at most \(D+1\) base phase vectors and their conjugates, followed by one independent common circle variable.

### Necessity and stationarity

The need for stationarization is substantive: a covariance completion need not initially be stationary. Restrict its centered kernel to prime-exponent vectors in \(\mathbb N_0^k\), and average its translates over \(\{N,\ldots,2N\}^k\). Entries are bounded by one. A diagonal subsequence over pairs in \(\mathbb Z^k\) gives a positive-semidefinite limit; normalized symmetric differences of translated boxes tend to zero, so the limit is translation invariant. Every coordinatewise nonnegative increment retains its prescribed value.

Herglotz representation therefore gives a probability measure on \(\mathbb T^k\) with all the prescribed analytic monomial moments. This step is proved explicitly in Agent 102, Section 2; no stationarity of the original field is assumed.

If \(\|P\|_\infty\le1\), homogeneity gives
\[
 \mathbb EP=L_c(P),\qquad \mathbb EP^j=0\quad(j\ge2).
\]
For \(0<r<1\), \(|\lambda|=1\), integrate
\[
 \frac{1-r^2|P|^2}{|1+r\lambda P|^2}
 =1+2\operatorname{Re}\sum_{j\ge1}(-r\lambda P)^j.
\]
The left side is nonnegative, and the series converges uniformly absolutely. Choosing \(\lambda L_c(P)=|L_c(P)|\) gives
\(0\le1-2r|L_c(P)|\); letting \(r\uparrow1\) proves the norm bound.

### Norm bound implies finite moment geometry

For real coefficients, homogeneity implies
\[
 \sup_{z\in\mathbb T^k}\operatorname{Re}P(z)
 =\sup_{z\in\mathbb T^k}|P(z)|.
\]
Indeed, common rotation of all coordinates rotates the value of \(P\) by an arbitrary phase because \(d\ge1\). Hence the norm inequalities say precisely that every real linear functional at \(2c\) is at most its maximum on \(K_{k,d}\). Finite-dimensional convex separation yields \(2c\in K_{k,d}\).

Compactness and the stated number of atoms follow from the finite-dimensional Carathéodory argument. An affine dependence among more than \(D+1\) generators permits adjustment of their weights until one vanishes; iterating reduces to at most \(D+1\).

### Explicit finite-mixture construction

Write
\[
 2c_\alpha=\sum_{j=1}^s w_j\operatorname{Re}(z^{(j)})^\alpha,
 \qquad s\le D+1,\quad w_j\ge0,\quad\sum_jw_j=1.
 \tag{2}
\]
Choose \(Z=z^{(j)}\) or its coordinatewise conjugate, with probabilities \(w_j/2\) each. Then \(\mathbb EZ^\alpha=2c_\alpha\).

Independently choose \(U=e^{i\theta}\) with density
\[
 \frac{1+\cos(d\theta)}{2\pi}.
 \tag{3}
\]
Its only nonzero positive Fourier moment is \(\mathbb EU^d=1/2\). Set
\(\chi(p_i)=Z_iU\), and assign independent Haar phases at all other primes. This defines a random character on \(\mathbb Q_{>0}\). For every positive integer,
\[
 \mathbb E\chi(n)=c(n):
\]
degree \(d\) gives (2) times \(1/2\), other positive degrees vanish, and an outside prime is killed by its Haar phase.

Thus \(F(r)=\mathbb E\chi(r)\) is positive definite. The real kernel
\[
 G(m,n)=\operatorname{Re}F(n/m)
\]
has diagonal one and the desired comparable entries. A bounded real field is
\[
 Y(n)=\sqrt2\operatorname{Re}(e^{i\Theta_0}\chi(n)),
\]
using an independent uniform \(\Theta_0\). A centered jointly Gaussian field with the same covariance also exists: realize the countable Gram kernel in a separable real Hilbert space, expand its vectors in an orthonormal basis, and form the corresponding \(L^2\)-convergent combinations of independent standard normal variables. This proves all equivalences, including the optional Gaussian realization. \(\square\)

For \(k=1\), (1) is simply \([-1,1]\), so the criterion is \(|c_{(d)}|\le1/2\). There is no exceptional zero-dimensional case in the dehomogenized formulation.

The chain criterion, already proved in Agent 41 and Agent 102, is exactly
\[
 \max_\alpha |c_\alpha|\le\frac12.
 \tag{4}
\]
Nonzero entries on a strict chain join total degrees differing by \(d\), hence form a union of finite paths. The endpoint residual in the weighted sum-of-squares formula proves strict positivity even at equality. Powers of any supported quotient prove necessity of (4). Repeated entries collapse by adding coefficients. Thus chain feasibility is the coordinate cube, whereas extension feasibility is \(\tfrac12K_{k,d}\).

## 2. Entire quadratic region and a four-atom extension

Let
\[
 c(p^2)=a,\qquad c(pq)=b,\qquad c(q^2)=c,
\]
with all other nonidentity values zero. Here the last \(c\) denotes the third real coefficient.

**Theorem 2 (geometric equivalent of Agent 102's complete quadratic norm).** Extension exists exactly when
\[
 |a|,|c|\le\frac12
 \tag{5}
\]
and
\[
 4|b|
 \le
 \sqrt{(1+2a)(1+2c)}
 +\sqrt{(1-2a)(1-2c)}.
 \tag{6}
\]
Every feasible triple has a base-phase distribution with at most four atoms. All-chain positivity is exactly \(|a|,|b|,|c|\le1/2\).

### Exact convex-hull calculation

Put \(x=2a,\ y=2b,\ z=2c\). By Theorem 1, the condition is membership in the convex hull of
\[
 (\cos 2\alpha,\ \cos(\alpha+\beta),\ \cos 2\beta).
 \tag{7}
\]
For any distribution of angles representing such a point, Cauchy–Schwarz gives
\[
 \begin{aligned}
 |y|
 &\le|\mathbb E\cos\alpha\cos\beta|
      +|\mathbb E\sin\alpha\sin\beta|\\
 &\le\frac12\left[
   \sqrt{(1+x)(1+z)}+
   \sqrt{(1-x)(1-z)}
 \right].
 \end{aligned}
 \tag{8}
\]
Also \(|x|,|z|\le1\).

Conversely, choose
\[
 A_0=\tfrac12\arccos x,\qquad
 B_0=-\tfrac12\arccos z,
\]
and write
\[
 M=\cos(A_0+B_0)
 =\tfrac12\left[
   \sqrt{(1+x)(1+z)}+
   \sqrt{(1-x)(1-z)}
 \right]\ge0.
\]
The pairs \((A_0,B_0)\) and \((A_0,B_0+\pi)\) realize the same first and third coordinates, with middle coordinates \(M\) and \(-M\). Their mixtures fill every \(y\in[-M,M]\). This proves the full hull and (5)–(6).

### Explicit construction, including degenerate cases

If \(M>0\), take a sign \(\xi\) with \(\mathbb E\xi=y/M\). If \(M=0\), (8) forces \(y=0\), and any fixed \(\xi\) works. Independently take a fair sign \(\kappa\), and set
\[
 Z_p=e^{i\kappa A_0},\qquad
 Z_q=\xi e^{i\kappa B_0}.
\]
There are at most four base-phase atoms, and
\[
 \mathbb EZ_p^2=x,\qquad
 \mathbb E(Z_pZ_q)=y,\qquad
 \mathbb EZ_q^2=z.
\]
Take an independent common \(U\) of density \((1+\cos 2\theta)/(2\pi)\), set \(\chi(p)=Z_pU,\ \chi(q)=Z_qU\), and put independent Haar phases at all other primes. The desired three moments are one half of \(x,y,z\); every other positive-degree moment vanishes. Theorem 1 supplies the real Gaussian realization. \(\square\)

The two frozen rays follow immediately. For \((a,b,c)=(\tau,\tau,0)\), (6) is
\[
 4\tau\le\sqrt{1+2\tau}+\sqrt{1-2\tau},
\]
equivalent to \(\tau\le\sqrt3/4\). For \((a,b,c)=(-\tau,\tau,\tau)\), it is
\(4\tau\le2\sqrt{1-4\tau^2}\), equivalent to
\(\tau\le1/(2\sqrt2)\). These are reformulations of Agent 41's thresholds, not new original questions.

## 3. Independent derivation of Agent 102's full quadratic norm

This section checks the exact analytic formula in Section 5 of the cited Agent 102 revision using the independently derived convex body above.

For real \(c_0,c_1,c_2\), put
\[
 A=\frac{|c_0+c_2|}{2},\qquad
 B=\frac{|c_0-c_2|}{2},\qquad b=|c_1|.
\]
The coefficient-functional norm \(N\) is the gauge of \(K_{2,2}\). Consequently it is the least \(t\ge A+B=\max(|c_0|,|c_2|)\) satisfying
\[
 2b^2\le
 t^2+A^2-B^2+
 \sqrt{(t^2-(A+B)^2)(t^2-(A-B)^2)}.
 \tag{9}
\]
This follows by squaring the nonnegative square-root sum in the hull inequality; the identities used are
\(c_0c_2=A^2-B^2\) and
\(\{|c_0|,|c_2|\}=\{A+B,|A-B|\}\).

At \(t=A+B\), (9) is exactly \(b^2\le A(A+B)\), giving \(N=A+B\). Otherwise put
\(\Delta=b^2-A^2>AB\). The right-side square-root sum before squaring is strictly increasing for \(t>A+B\). Solving equality in (9) gives
\[
 t^2=b^2\left(1+\frac{B^2}{\Delta}\right).
\]
There are no extraneous roots:
\[
 t^2-(A+B)^2=\frac{(\Delta-AB)^2}{\Delta}>0,
\]
and the side that was squared in the final equation is
\[
 2b^2-t^2-A^2+B^2
 =\Delta-\frac{A^2B^2}{\Delta}>0.
\]
Thus
\[
 N=
 \begin{cases}
 A+B,&b^2\le A(A+B),\\[2mm]
 b\sqrt{1+B^2/(b^2-A^2)},&b^2>A(A+B).
 \end{cases}
 \tag{10}
\]
This independently confirms every branch, denominator condition, and zero/endpoint case of Agent 102's formula. In particular no optimization convention or squaring ambiguity changes the claimed answer.

## 4. Support-count complexity across arbitrary primes

Agent 102's Section 6 already establishes the optimal two-prime degree order using Rudin–Shapiro polynomials. Here the complexity parameter is the number of nonzero prescribed values, allowing the number of primes and homogeneous degree to vary.

For \(0<\varepsilon<1/2\), let \(s_*(\varepsilon)\) be the minimum off-identity support size of a finite homogeneous prescription satisfying
\(0\le c(n)\le\varepsilon\), passing every divisibility chain, and having no extension.

**Theorem 3.**
\[
 \frac1{4\varepsilon^2}
 <s_*(\varepsilon)
 \le\frac2{\varepsilon^2}+\frac{\sqrt2}{\varepsilon}.
 \tag{11}
\]
In particular \(s_*(\varepsilon)=\Theta(\varepsilon^{-2})\). The upper construction uses only two primes, degree at most \(4\varepsilon^{-2}-1\), and every strict chain has
\[
 x^TCx\ge(1-2\varepsilon)\sum_i x_i^2.
 \tag{12}
\]
The constants are not asserted to be sharp.

### Universal lower bound

For every homogeneous polynomial \(P=\sum a_\alpha z^\alpha\), Parseval and Cauchy–Schwarz give
\[
 |L_c(P)|
 \le\|c\|_2\left(\sum|a_\alpha|^2\right)^{1/2}
 \le\|c\|_2\|P\|_\infty.
\]
Thus \(\|c\|_2\le1/2\) guarantees extension. If there are \(s\) nonzero coefficients, each bounded in absolute value by \(\varepsilon\), then
\(\|c\|_2\le\varepsilon\sqrt{s}\). Hence \(s\le1/(4\varepsilon^2)\) precludes a counterexample, independently of the primes or degree. This lower bound also permits signed data.

### Support count in the shared Rudin–Shapiro construction

Use the classical recursion
\[
 P_0=Q_0=1,\quad
 P_{n+1}=P_n+v^{2^n}Q_n,\quad
 Q_{n+1}=P_n-v^{2^n}Q_n.
 \tag{13}
\]
For \(M=2^n\), the two polynomials have \(M\) coefficients in \(\{-1,1\}\), in degrees \(0,\ldots,M-1\). Disjoint supports and the parallelogram identity give
\[
 |P_n(v)|^2+|Q_n(v)|^2=2M
 \quad(|v|=1),\qquad \|P_n\|_\infty\le\sqrt{2M}.
 \tag{14}
\]
Choose a power of two with
\(2/\varepsilon^2<M\le4/\varepsilon^2\). Choose \(F=P_n\) or \(-P_n\) so that its coefficient sum is nonnegative. Let \(s\) be its number of positive coefficients. Then
\[
 \frac M2\le s
 =\frac{M+|P_n(1)|}{2}
 \le\frac M2+\sqrt{\frac M2}
 \le\frac2{\varepsilon^2}+\frac{\sqrt2}{\varepsilon}.
 \tag{15}
\]

Set \(d=M-1\) and prescribe \(c(2^j3^{d-j})=\varepsilon\) when the \(j\)-th coefficient of \(F\) is \(+1\), and zero otherwise. All other nonidentity values vanish. Homogeneity gives (12). For
\[
 R(z,w)=w^dF(z/w),
\]
we have \(\|R\|_\infty\le\sqrt{2M}\), but
\[
 L_c(R)=\varepsilon s
 \ge\varepsilon M/2
 >\sqrt{M/2}
 \ge\tfrac12\|R\|_\infty.
\]
The norm criterion excludes extension. Equation (15) proves the upper bound in (11). \(\square\)

The application is a support-size consequence of the same classical recursion used in Agent 102's degree theorem. It does not claim a new flat-polynomial construction or a separate original solution.

## 5. Exact analytic review of Agent 102

**Verdict: ACCEPT the analytic claims in Sections 2–6 of exact blob
1b296c390175eb1105c2201584ec5e21de295d72.**

The checks were mathematical, not merely a replay of the author's numerical or Lean outputs:

- The general criterion correctly passes from any covariance completion to finite-prime stationary torus measures, hence to contractivity of the analytic functional. Complex Hahn–Banach/Riesz with norm one and value one at the identity gives a positive probability measure by equality in the total-variation triangle inequality. The reverse real-covariance construction and the rational-independence/Kronecker supremum formulation have the stated scope.
- The infinite-prime homogeneous construction has the correct Fourier sign: conditional density \(1+2\operatorname{Re}(h e^{-id\theta})\) gives \(\mathbb EU^d=h\), not its conjugate. Its total-variation and domination normalizations are correct.
- The two-prime semidefinite representation is exact. Integration of the positive block with cross term \(a(v)f(v)\) gives the forward direction. Toeplitz Gram-shift isometry extends to a finite-dimensional unitary, giving Vandermonde decomposition; block positivity gives \(c=Bz,\ \|z\|^2\le h\), and the representing measure has total variation at most \(\sqrt h\|z\|\le h\).
- Formula (10) is an independent derivation of the full quadratic norm. The signed and nonnegative cube constants follow by convexity and their vertex values.
- The nonnegative degree lower bound correctly splits off the constant coefficient vector, whose functional is evaluation at one. The Rudin–Shapiro construction and the many-prime degree-two Hadamard embedding preserve all quotient and degree conditions.

This is one persistent Agent 49 review. It does not independently replay Agent 102's Lean file, certify the new Agent 49 additions, resolve external priority, or add an original-problem count.

## 6. Original candidate, classical inputs, and remaining obligations

Agent 41's [main proof](../results/proof.md), exact blob
**ecde405cba608286737eeb4302ab01c1fe88ed3b**, and
[sharp supplement](../results/sharp-thresholds.md), exact blob
**ed8406e766999246d66cbc209f6a125c449b000c**, answer the chain-sufficiency question negatively and classify the stated Möbius family. Agent 49's review of those original proofs is recorded separately. Their exact finite counterexamples do not depend on this note.

The source is [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers). This companion makes no claim to resolve the outstanding source-answer priority question.

Herglotz representation, the Poisson identity, finite-dimensional convex separation, Carathéodory reduction, Parseval, and Gaussian realization of countable Gram kernels are classical. A primary-source discussion of the Fourier framework is S. Krenedits and Sz. Gy. Révész, *Carathéodory–Fejér type extremal problems on locally compact Abelian groups*, [arXiv:1304.0071v5](https://arxiv.org/abs/1304.0071v5), Section 1. The Rudin–Shapiro recursion is classical; see W. Rudin, *Some theorems on Fourier coefficients*, Proceedings AMS 10 (1959), 855–859, [DOI 10.1090/S0002-9939-1959-0116184-5](https://doi.org/10.1090/S0002-9939-1959-0116184-5). The exact estimates needed here are proved in (13)–(14).

The finite geometric construction and support-size statements are author-level deductions requiring independent review and scoped comparison with earlier work. No end-to-end Lean formalization is claimed for the analytic results. Formal evidence, when added, must state exactly which finite or algebraic assertions it checks.
