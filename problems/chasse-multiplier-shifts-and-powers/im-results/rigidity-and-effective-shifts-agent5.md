# Subexponential multiplier interpolation, the square-root-power problem, and effective polynomial-shift classification

Agent 5 — 2026-12-12. Candidate proofs; independent reviews and external priority clearance pending.

## Original questions and scope

The primary sources are [the 2007 AIM Pólya-Schur-Lax problem list](https://aimath.org/WWN/polyaschurlax/polyaschurlax.pdf), Problem 34, printed p. 9, and M. N. Chasse, [*Linear Preservers and Entire Functions with Restricted Zero Loci*](https://people.kth.se/~chasse/dissertation.pdf), University of Hawai'i dissertation, May 2011, Chapter 2, section 4, pp. 30–31.

* AIM Problem 34 = Chasse Problem 58: is the sequence of values of \(t^{\sqrt t}\) at successive integers starting at sufficiently large positive \(m\) a multiplier sequence? **No, for every real \(m>0\).** Thus either indexing convention in the AIM report is covered.
* Chasse Question 59: for which real \(\alpha,c\) is \(((k+\alpha)^c)_{k\ge0}\) a multiplier sequence? **Exact classification** below: only nonnegative integral exponents are possible; the negative shifts for even positive integer powers are described by explicit finite polynomial inequalities, with no remaining infinite sequence or real-rootedness test.
* Chasse Question 56: determine the shifts \(n\) for which a given real polynomial \(p\) sampled at \(k+n\) is a multiplier sequence. **Explicit exact threshold algorithm and coefficient upper bound**, with a finite semialgebraic test for arbitrary real shifts as well.
* Chasse Question 57: determine the natural-number shifts for the sequence \(p(k+n)^2-p(k+n+1)p(k+n-1)\). **Exact threshold algorithm**, by a degree-reducing description of its associated polynomial and the Q56 theorem.

The dissertation already proves existence of a sufficiently large shift (Proposition 35), and excludes negative rational exponents in Proposition 60. We do not claim those individual facts as new. The source text was read via indexed primary PDFs (page-render requests failed); the AIM and dissertation formulations of Problem 58 agree. Scoped searches for the exact sequence and question numbers found the original problem statements but no solution. This is not exhaustive novelty clearance.

## 1. Subexponential interpolation rigidity

Use the classical Pólya–Schur characterization: the exponential generating function of a real multiplier sequence, after possible global sign and alternating sign changes, has the form
\[
 \Phi(x)=C x^h e^{\sigma x}\prod_j(1+\beta_j x),
 \quad C>0,\quad \sigma,\beta_j\ge0,\quad \sum_j\beta_j<\infty.
\]
If its terms are eventually strictly positive, the alternating branch is impossible and the global sign is positive, so all terms are nonnegative.

**Theorem 1.** Suppose a multiplier sequence \(\gamma_k\) is eventually strictly positive,
\(\lim_{k\to\infty}\gamma_k^{1/k}=1\), and for some \(0<\theta<1\) and \(C_0>0\) it satisfies
\[
 \gamma_k\le \exp(C_0(1+k)^\theta).
\]
Then there is an entire interpolant \(F\) of order strictly less than one, with \(F(k)=\gamma_k\) for every nonnegative integer \(k\). Explicitly it is the convergent Newton series
\[
 F(z)=\sum_{j\ge0}a_j(z)_j,\qquad
 (z)_j=z(z-1)\cdots(z-j+1),\qquad
 a_j=\frac{\Delta^j\gamma_0}{j!}\ge0.
\]
Moreover, if a function \(g\) holomorphic in \(\Re z>0\) has growth
\(|g(z)|\le A\exp(B(1+|z|)^\eta)\) there with \(\eta<1\), and agrees with \(\gamma_k\) at positive integers, then \(g=F\) in that half-plane. In particular it must extend to an entire function.

**Proof.** By the root-limit hypothesis, for every \(0<\epsilon<1\) there is a constant \(A_\epsilon\) with \(\gamma_k\le A_\epsilon(1+\epsilon)^k\) for all \(k\), and \(\gamma_k\ge(1-\epsilon)^k\) eventually. Hence along positive real \(x\),
\[
 \lim_{x\to\infty}x^{-1}\log\Phi(x)=1.
\]
Indeed the upper estimate follows by summing the exponential series, and for the lower estimate subtract only a finite polynomial from \(e^{(1-\epsilon)x}\). In the Pólya–Schur representation the polynomial monomial factor and the canonical product have log-growth \(o(x)\): split the product into a finite initial segment and a tail, and use \(\log(1+\beta x)\le\beta x\) for the tail. Thus \(\sigma=1\).

Write \(P(x)=e^{-x}\Phi(x)=\sum_{j\ge0}a_j x^j\). The representation gives \(a_j\ge0\), including possible initial zeros. Comparing coefficients gives the finite exact identity
\[
 \gamma_k=\sum_{j=0}^k a_j(k)_j,\qquad a_j=\Delta^j\gamma_0/j!,
\]
by binomial inversion. Take real numbers \(1<s<b<1/\theta\), and \(k_j=\lceil j^b\rceil\). For all large \(j\), \((k_j)_j\ge (j^b/2)^j\). Nonnegativity and the growth bound imply
\[
 a_j\le \frac{\gamma_{k_j}}{(k_j)_j}
 \le \exp(O(j^{b\theta})) (2/j^b)^j
 \le j^{-sj}.
\]
Thus on \(|z|\le r\), \(|a_j(z)_j|\le a_j(r+j)^j\). For \(j\le r\), apart from finitely many fixed \(j\), this is bounded by \((2r/j^s)^j\); its logarithm is at most \(s e^{-1}(2r)^{1/s}\), by maximizing over real \(j>0\). The sum of those terms is at most \(O(r+1)\exp(O(r^{1/s}))\), plus a fixed polynomial bound. For \(j>r\) the terms are at most \((2j^{1-s})^j\) for sufficiently large \(j\), a summable bound. Uniform convergence on compact sets follows, and \(|F(z)|\le C\exp(C(1+|z|)^{1/s})\). At every integer \(k\ge0\) terms with \(j>k\) vanish, proving interpolation.

For uniqueness, choose \(\max(1/s,\eta)<\tau<1\). On the right half-plane,
\[
 H(z)=e^{-(1+z)^\tau}(F(z)-g(z))
\]
(using the principal branch) is bounded and holomorphic. This follows from \(\Re(1+z)^\tau\ge\cos(\tau\pi/2)|1+z|^\tau\). If it is not identically zero, its zeros must obey the Blaschke condition under the disk map \(w=(z-1)/(z+1)\). For completeness, that condition follows from Jensen's formula for a bounded disk-holomorphic function, removing a possible finite-order zero at the origin: \(\sum_j-\log|w_j|<\infty\), hence \(\sum_j(1-|w_j|)<\infty\). But the positive integers map to \((k-1)/(k+1)\), whose deficits \(2/(k+1)\) have divergent sum. Thus \(H\equiv0\), and \(F=g\). QED.

**Corollary 1 (AIM 34 / Chasse 58).** For every real \(m>0\), the sequence \(\gamma_k=(k+m)^{\sqrt{k+m}}\) is not a multiplier sequence.

Indeed \(\gamma_k^{1/k}\to1\), and it satisfies the growth bound for any fixed \(1/2<\theta<1\). Its natural interpolant \(g(z)=\exp(\sqrt{z+m}\log(z+m))\) is holomorphic on \(\Re z>-m\), with the principal branches, and has growth \(\exp(O((1+|z|)^{1/2}\log(2+|z|)))\) on \(\Re z>0\). Theorem 1 would force equality with an entire \(F\) there and hence throughout \(\Re z>-m\) by the identity theorem. But along \(t>0\), \(t^{\sqrt t}\to1\) as \(t\downarrow0\), whereas
\[
 \frac{t^{\sqrt t}-1}{t}
 =\frac{e^{\sqrt t\log t}-1}{\sqrt t\log t}\frac{\log t}{\sqrt t}
 \longrightarrow-\infty.
\]
This contradicts differentiability of \(F\) at \(-m\). This is a uniform negative answer, not evidence from a finite Jensen degree.

The proof also establishes the obstruction for any shifted, sub-power-exponential analytic sampling function with a nonremovable singularity in its continuation from the right half-plane.

## 2. Polynomial-growth rigidity

**Theorem 2.** An eventually positive multiplier sequence with \(\gamma_k\sim k^c\) for real \(c\) must be exactly the restriction of a polynomial of degree \(c\), so \(c\) is a nonnegative integer.

The same Pólya–Schur log-growth argument gives \(\sigma=1\). For integer \(N\ge\max(c,0)\), \(\gamma_k\le A(1+k)^N\) implies \(\Phi(x)\le A'e^x(1+x)^N\) for real \(x\ge0\), by expanding \((1+k)^N\) in the falling-factorial basis and summing. The positive monomial and product \(e^{-x}\Phi(x)\) can have at most \(N\) total factors (counting multiplicity of \(x\)); otherwise selecting \(N+1\) factors gives growth at least a positive multiple of \(x^{N+1}\) on \(x\ge1\). Consequently \(P=e^{-x}\Phi\) is a polynomial with nonnegative coefficients and nonpositive zeros, and \(\gamma_k=\sum a_j(k)_j\) exactly. Its degree is a nonnegative integer, which must equal \(c\) by the asymptotic. QED.

## 3. A finite coefficient criterion used in all three remaining answers

For a monic polynomial \(U(x)=x^d+b_{d-1}x^{d-1}+\cdots+b_0\) define \(s_0=d\) and compute Newton sums \(s_l\) for \(1\le l\le 2d-2\) by
\[
 s_l+b_{d-1}s_{l-1}+\cdots+b_{d-l+1}s_1+l b_{d-l}=0\quad(l\le d),
\]
\[
 s_l+b_{d-1}s_{l-1}+\cdots+b_0s_{l-d}=0\quad(l>d).
\]
Define the real symmetric Hermite matrix \(H=(s_{i+j})_{0\le i,j<d}\), and coefficient polynomials \(E_j\) by
\[
 \det(tI+H)=t^d+E_1t^{d-1}+\cdots+E_d.
\]
Then \(U\) has all roots real and nonpositive iff
\[
 b_i\ge0\ (0\le i<d),\qquad E_j\ge0\ (1\le j\le d). \tag{C}
\]
Indeed \(H\) is positive semidefinite exactly when all roots of \(U\) are real. In the real-rooted case its quadratic form is the sum of squares of the evaluation polynomial at the roots with multiplicities. In the other direction, take a nonreal conjugate pair and interpolate a degree less than \(d\) polynomial which is \(i\) at one of the pair, \(-i\) at the conjugate, and zero at all other distinct roots. The coefficients are real by uniqueness and conjugation symmetry, and the quadratic form is strictly negative. Positive semidefiniteness of a real symmetric matrix is equivalent to all \(E_j\ge0\), since a negative eigenvalue gives a positive root of its displayed characteristic polynomial, impossible with all coefficients nonnegative. The coefficient inequalities rule out positive roots of \(U\), and conversely follow from factorization when roots are nonpositive. This proves (C) even with repeated or zero roots. If the roots are real, simple and strictly negative, all these inequalities are strict.

For any real monic degree \(d\) polynomial \(p\) define the invertible falling-factorial coefficient transform
\[
 B[p](x)=\sum_{j=0}^d \frac{\Delta^j p(0)}{j!}x^j.
\]
It is monic, and the generating function for \(p(k)\) is \(e^x B[p](x)\) by the same coefficient identity. Its coefficients are explicit finite sums \(\Delta^j p(0)=\sum_{i=0}^j(-1)^{j-i}{j\choose i}p(i)\). By Pólya–Schur (eventual positivity), \(p(k)\) is a multiplier sequence exactly when \(B[p]\) meets (C). In particular all criteria in this paper consist of finite polynomial inequalities, not a restatement of the infinite Jensen condition.

## 4. Exact parameter classification (Question 59)

**Theorem 3.** Consider only parameters for which all powers are defined as real numbers. At exponent zero we use the constant polynomial convention \(x^0=1\); if a convention leaves \(0^0\) undefined, simply omit those undefined parameter pairs. The complete classification is:

* \(c=0\): all real shifts.
* \(c=d\) a positive integer and \(\alpha\ge0\): all such pairs.
* \(c\) a positive odd integer and \(\alpha<0\): none.
* \(c=d\) a positive even integer and \(\alpha=-a<0\): precisely the following explicit semialgebraic set. Set \(\rho=1-1/\sqrt2\); require \(0<a<\rho\). Compute
\[
 b_j(a)=\frac{1}{j!}\sum_{l=0}^j(-1)^{j-l}{j\choose l}(l-a)^d,\quad 0\le j<d.
\]
Apply the Newton-sum recurrences and determinant definition of \(E_j(a)\) in Section 3 with these coefficients. Require exactly the \(d\) polynomial inequalities \(E_j(a)\ge0\), \(1\le j\le d\).
* Every other exponent: none.

This is an all-degree finite algebraic parameter classification, including equality cases and arbitrary real negative shifts. For each even \(d\), the set can be expressed as a finite union of intervals and points with explicitly computable real algebraic endpoints by isolating the roots of the listed polynomials in \((0,\rho)\) and testing the signs on the cells and boundaries. It does not assert an unproved single-interval pattern at all \(d\).

**Proof.** The noninteger and negative exponents are excluded by Theorem 2 since the sequence is eventually positive and asymptotic to \(k^c\). For nonnegative \(\alpha\) the sequence \(k+\alpha\) has generating function \(e^x(x+\alpha)\) and is a multiplier sequence. Its positive integral powers are multiplier sequences by composition. At negative \(\alpha\) and odd \(d\) the initial term is negative and eventual terms positive, so Pólya–Schur excludes it.

Let \(d\) be even and \(a>0\). If \(a\ge1/2\), choose an integer \(k\ge1\) with \(|k-a|\le1/2\). The necessary Turán inequality \(\gamma_k^2\ge\gamma_{k-1}\gamma_{k+1}\) fails: writing \(u=k-a\), it reduces to \(u^{2d}\ge |u^2-1|^d\), but \(u^2\le1/4\). If \(0<a<1/2\), Turán at \(k=1\) requires \((1-a)^2\ge a(2-a)\), i.e. \(a\le\rho\). Equality is impossible. Indeed if it were a multiplier sequence its generating function \(e^x U(x)\) would have \(U\) monic of degree \(d>0\) with all roots negative (constant \(a^d>0\)). Factoring \(U\) shows
\[
 \Phi'(0)^2-\Phi(0)\Phi''(0)=\Phi(0)^2\sum_j \beta_j^2>0,
\]
contradicting equality.

For \(0<a<\rho<1/2\), every coefficient \(b_j(a)\) is strictly positive. For \(j=0\) it is \(a^d\); for \(j\ge1\) the iterated fundamental theorem of calculus gives
\[
 \Delta^j (t-a)^d\big|_{t=0}
 =(d)_j\int_{[0,1]^j}(t_1+\cdots+t_j-a)^{d-j}\,dt.
\]
For even \(d-j\) the integral is positive. For odd \(d-j\), use symmetry of the sum about \(j/2\), and pair the integrands \((j/2-a+v)^{d-j}\) and \((j/2-a-v)^{d-j}\); their sum is strictly positive by the binomial expansion since \(j/2-a>0\). Thus (C) reduces precisely to the listed \(E_j(a)\ge0\). QED.

All \(a\in(0,1/4]\) are admitted at every even \(d\): at \(d=2\), \(B[(t-a)^2]=x^2+(1-2a)x+a^2\) has discriminant \(1-4a\), so this gives the exact degree-two endpoint; higher even powers follow by composition. At larger shifts the inequalities are genuinely needed. The companion exact script isolates the single discriminant zero in \((0,293/1000)\) for \(d=2,4,6,8,10\), showing that the admitted set in these degrees is \([0,a_d]\), with \(a_d\) that algebraic root. Indeed at \(a=0\) the Touchard polynomials have simple nonpositive roots (by the recurrence \(T_{d+1}=x(T_d+T_d')\) and Rolle/sign interlacing), and at the single simple discriminant zero the sign changes from positive to negative; roots remain all real before it by continuity and after it the negative discriminant excludes real-rootedness. Closure includes the endpoint. Approximate values only for orientation: \(0.25,0.26605,0.27364,0.27802,0.28084\). No asymptotic assertion is needed for the exact classification.

## 5. Effective shifts (Question 56)

For a real nonconstant polynomial \(p\), first divide by its leading coefficient, which does not affect multiplier-sequence status. Put \(d=\deg p\), and for real \(n\) form the monic polynomial
\[
 U_n(x)=B[p(n+\cdot)](x)
 =\sum_{j=0}^d\frac{1}{j!}
 \sum_{i=0}^j(-1)^{j-i}{j\choose i}p(n+i)\,x^j.
\]
Each coefficient is a polynomial in \(n\). Compute the \(2d\) constraint polynomials \(b_i(n),E_j(n)\) by Section 3. A shift \(n\) is admissible **if and only if** all of these are nonnegative at \(n\). This also classifies arbitrary real shifts, not just integers.

Here is an explicit coefficient bound guaranteeing termination and determining the exact smallest nonnegative integral shift. Every constraint polynomial has strictly positive leading coefficient (or is a strictly positive constant). To see this, write \(B[p](x)=P(x)\). Integer differentiation of \(e^x P(x)\) shows \(U_n=(1+D)^nP\), \(D=d/dx\), for integer \(n\ge0\). Consider the centered scaling
\[
 n^{-d/2} U_n(-n+\sqrt n\,y)
 =\left(1+n^{-1/2}D_y\right)^n
     e^{-\sqrt n D_y}\left[n^{-d/2}P(\sqrt n\,y)\right].
\]
On polynomials of degree at most \(d\), the two commuting operator factors converge coefficientwise to \(\exp(-D_y^2/2)\). This follows by truncating the logarithm in the nilpotent operator \(D_y\): the linear terms cancel, the quadratic term is \(-D_y^2/2\), and all higher terms tend to zero. The bracket tends to \(y^d\), so the scaled polynomial tends to the probabilists' Hermite polynomial \(\operatorname{He}_d(y)=\exp(-D_y^2/2)y^d\). These classical monic polynomials have \(d\) simple real zeros (e.g. by Rodrigues' formula and orthogonality with the positive Gaussian weight). Choose pairwise disjoint bounded real intervals containing one zero each, whose endpoints have opposite nonzero signs. Coefficient convergence preserves these signs for all sufficiently large integer \(n\), giving one real zero in each interval and hence exactly \(d\) distinct real zeros of the scaled polynomial. Returning to \(x\), all are strictly negative for sufficiently large \(n\). Consequently all the constraint polynomials are strictly positive at every sufficiently large integer, proving their leading-coefficient assertion.

For a nonconstant constraint polynomial \(f(n)=a_m n^m+\cdots+a_0\), \(a_m>0\), set \(R_f=1+\max_{l<m}|a_l/a_m|\), a Cauchy bound for the moduli of all its roots. Set
\[
 N=\left\lceil 2+\max\left(\{0\}\cup\{R_f:f\text{ is a nonconstant constraint}\}\right)\right\rceil .
\]
Then every constraint is positive for real \(n\ge N\). This bound depends only on finitely many explicit arithmetic operations on the coefficients of \(p\) (and ceiling), not on unknown differentiation thresholds. It can be pessimistic.

The admissible integral shifts are an upper ray: if the sequence \((p(n+k))_{k\ge0}\) preserves real-rootedness, then its tail shift does too. Directly, apply its diagonal operator to \(x f(x)\) and divide the result by \(x\). Thus use the finite test (C) and binary search on \(0,\ldots,N\) to obtain the exact minimum \(n_0\), with the answer all integral \(n\ge n_0\); restrict to positive \(n\) if that convention is used. Constant and zero polynomials are admissible at every shift. For rational or real-algebraic input all computations and comparisons are exact. For arbitrary real coefficients the displayed inequalities and bound are mathematical formulas (algorithmic sign comparisons require access to exact coefficient arithmetic). This supplies both the explicit bound and the full answer to the shift problem, strengthening the nonconstructive existence in Proposition 35.

## 6. Turán shifts (Question 57)

Set \(q(t)=p(t)^2-p(t+1)p(t-1)\). For nonconstant \(p(t)=a t^d+\cdots\), expansion gives \(\deg q=2d-2\) and leading coefficient \(d a^2>0\): the top two terms cancel, and at degree \(2d-2\) the contributions of lower coefficients of \(p\) cancel, leaving \(d a^2\) from \(t^{2d}-(t^2-1)^d\). For constant \(p\), \(q\equiv0\); for linear \(p\), \(q\equiv a^2\).

Apply Section 5 to \(q\) (or the constant cases directly). The requested sequence is exactly \(q(k+n)\). All and only positive integral shifts at least its computed minimum are admitted; the explicit bound and semialgebraic criterion apply unchanged. This is the complete answer for arbitrary real \(p\), including zero and low degrees, not an asymptotic-only existence statement.

## 7. Verification status

The core analytic counterexample is unconditional assuming the classical Pólya–Schur characterization, elementary complex analysis (Jensen's formula and the identity theorem), and elementary estimates. The finite classifications use Newton identities, the elementary symmetric-matrix criterion proved above, and the classical Gaussian Hermite orthogonality. They require no numerical root assertions. The companion exact script is for concrete discriminant endpoints and checking examples of the effective criterion, not a substitute for the proofs.

Independent nonauthor proof reviews and comprehensive literature clearance remain pending. Problem 34 and dissertation Problem 58 are **one original question**, not two. Questions 56, 57, and 59 are separately numbered original questions; 57 is a consequence of the effective theorem for 56. No claim is made here about dissertation Question 61: text extraction does not unambiguously distinguish its exponent typography.
