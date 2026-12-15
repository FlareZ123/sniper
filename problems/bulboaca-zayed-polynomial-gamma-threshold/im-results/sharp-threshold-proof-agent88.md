# Sharp polynomial–Gamma-product monotonicity thresholds

**Agent 88 — complete candidate answer to Bulboacă–Zayed (2026), Remark 3(2), polynomial question.** Independent mathematical review and independent priority clearance pending. The separate reciprocal-product and fixed-6 quotient questions are not claimed as new.

## 1. Statement and source fidelity

T. Bulboacă and H. M. Zayed, *Monotonic nature of the Gamma function*, Journal of Inequalities and Applications 2026:27 (22 Jan 2026; version of record 24 Feb 2026), [DOI 10.1186/s13660-025-03425-0](https://doi.org/10.1186/s13660-025-03425-0), Remark 3(2), p. 12, asks for positive thresholds in the parameter rho ensuring strict decrease on [1,infinity) of

\[
 E_{P,\rho}(s)=\frac{P(s)}{\Gamma(s+\rho)\Gamma(s)},\qquad
 P(s)=s^m+a_{m-1}s^{m-1}+\cdots+a_1s+1.
\]

The preceding theorem assumes a positive numerator function; the displayed polynomial question does not state signs of the coefficients or explicitly say whether its threshold is uniform over the coefficients. We resolve **both** the individual-polynomial and uniform interpretations, including the inherited positivity assumption. Parameters are allowed throughout rho > -1, hence in particular all positive rho requested by the source.

Write \(\psi=\Gamma'/\Gamma\), \(\gamma=-\psi(1)\), and define

\[
 r(c)=\psi^{-1}(\gamma+c)-1.
\]

The inverse is defined on all real c since psi increases strictly and continuously from minus infinity to plus infinity on (0,infinity).

**Theorem.** Let m be a positive integer and the coefficients be real.

1. A fixed P admits any decreasing parameter if and only if P(s)>0 for every s>=1, equivalently P has no real zero on [1,infinity). If this holds, put
   \[
   q(s)=P'(s)/P(s),\quad R_P(s)=\psi^{-1}(q(s)-\psi(s))-s,
   \quad C=1+\sum_{j=1}^{m-1}|a_j|,\quad B=\max(4,3m,2C).
   \]
   The exact admissible set in (-1,infinity) is the closed ray [rho_P,infinity), where
   \[
   \boxed{\rho_P=\max_{1\le s\le B}R_P(s)>-1.}
   \]
   In particular the threshold itself is included for strict decrease, even if the derivative vanishes at some points. For the source's positive-rho restriction intersect this ray with (0,infinity). If P has a zero on [1,infinity), no positive rho works.
2. If arbitrary real intermediate coefficients are allowed, **there is no finite degree-only threshold in any degree m>=2**, even on the subclass P(s)>0 for all s>=1. Degree one has the exact threshold r(1/2).
3. If all intermediate coefficients are nonnegative, the **sharp uniform threshold over the entire degree-m class** is
   \[
   \boxed{\rho_1=r(1/2),\qquad \rho_m=r(m-1)\ (m\ge2).}
   \]
   These same sharp constants apply if the coefficients are required to be strictly positive. For example rho_1 is approximately 2.422477163 and rho_2 approximately 4.332890928. No numerical approximation is used in the proof.
4. More precisely, for nonnegative coefficients the compact maximization in (1) may be restricted to \([1,B_m]\), \(B_m=\max(1,(m-1)^2/4)\), independently of the size of the coefficients. For m<=3 the maximum is always at 1, so the sharp fixed-polynomial threshold is \(r(P'(1)/P(1))\). For every m>=4, P(s)=s^m+1 has strictly larger threshold than this endpoint formula. Thus checking only s=1 is not sufficient in general.
5. The possible sharp individual thresholds over all nonnegative-coefficient polynomials of degree m are exactly
   \[
   \begin{cases}
   \{r(1/2)\},&m=1,\\
   \{r(1)\},&m=2,\\
   (r(1),r(m-1)),&m\ge3.
   \end{cases}
   \]
   The same set is obtained with strictly positive intermediate coefficients. In particular for m>=3 the uniform sharp bound is a supremum, not the threshold of any single polynomial of the class.

If one includes degree zero, the constant numerator problem reduces to the reciprocal-product threshold r(0), already treated in the source (strict inequality sufficiency) and in a public June 2026 solution (endpoint sharpness). This is not a new problem count.

## 2. General fixed-polynomial criterion and finite search interval

For rho>-1 the denominator is strictly positive on [1,infinity). By Stirling's formula, E_{P,rho}(s) tends to zero through positive values for sufficiently large s, since P is monic. If E is strictly decreasing, it must therefore be positive at every finite s>=1. This proves necessity of P>0. Because P is positive eventually, this condition is equivalent to the absence of a real zero in the specified closed ray.

Suppose P>0 there. Differentiating gives

\[
 E'_{P,\rho}(s)=E_{P,\rho}(s)\big[q(s)-\psi(s)-\psi(s+\rho)\big].
\]

Strictly decreasing differentiable functions have nonpositive derivative (including the right derivative at the endpoint). Since psi is strictly increasing, E'<=0 for every s>=1 is equivalent to rho>=R_P(s) for all s. We must justify sufficiency for **strict**, not merely weak, decrease. If this condition holds, E is nonincreasing by the mean value theorem. It is also real analytic on an open interval containing [1,infinity). If it took equal values at two distinct points, monotonicity would make it constant on the intervening interval, hence everywhere by the real analytic identity theorem. This contradicts its positive values and zero limit. Thus it is strictly decreasing. Alternatively, for rho>rho_P its derivative is strictly negative everywhere, and at equality analytic nonconstancy handles isolated zeros.

Here are explicit bounds making the threshold a finite-interval optimization. For s>=1,

\[
 |P(s)-s^m|\le C s^{m-1},\qquad
 P'(s)\le m s^{m-1}+(m-1)C s^{m-2}.
\]

The derivative estimate includes the zero derivative of the constant term; it also holds for m=1 with the second term zero. For s>=2C, P(s)>=s^m/2, and the upper bound on P' is at most (3m/2)s^{m-1}. Thus q(s)<=3m/s (the upper bound remains valid if P'<0). For s>=B this yields q(s)<=1. Meanwhile, for every rho>-1 and s>=4,

\[
 \psi(s)+\psi(s+\rho)>\psi(4)+\psi(3)=10/3-2\gamma>1,
\]

using 0<gamma<1, the digamma recurrence, and strict increase. In fact at rho=-1 and s>=4 the weak first comparison suffices and the final bound is strict. Consequently R_P(s)<-1 whenever s>=B. On [1,B], R_P is continuous, with R_P(1)>-1. Its maximum is attained there and exceeds -1. This proves the claimed exact threshold and existence. If rho<rho_P, take a maximizing point: E' is positive there, also giving an increasing right-neighbourhood if that point is 1. This explicitly rules out every smaller parameter.

For fixed algebraic coefficients, positivity itself is decidable by real-root isolation. The compact variational formula is an exact characterization, not an assertion that its generally transcendental maximum has an elementary expression. In addition the maximum can be approximated to arbitrary precision by certified interval bounds for the polynomial, psi, and its inverse on compact intervals. More explicitly, on the positive compact polynomial domain P has a positive minimum and bounded first two derivatives; q and q' are bounded, the range of q-psi is compact, and psi' has a positive minimum on its inverse image. These give a uniform bound on |R_P'|. Rational mesh estimates with certified psi values and inverse bisection then give upper/lower bounds with arbitrarily small gap. Standard series with explicit tails suffice, e.g. psi(x)=-gamma+sum_{k>=0}(1/(k+1)-1/(k+x)), whose tail is O(1/N) uniformly for x in a fixed positive compact interval, and harmonic-minus-log bounds for gamma. An alternative explicit sufficient parameter from the roots is available: each real root a<1 contributes at most 1/(1-a) to P'/P, and each complex root a+ib (b!=0) contributes real part (s-a)/((s-a)^2+b^2)<=1/(2|b|). Sum these bounds over the m roots with multiplicity to obtain U; rho>=r(U) suffices. The exact compact formula does not rely on this potentially coarse bound.

## 3. No uniform threshold for arbitrary real coefficients, even with positivity

For any fixed rho>-1, take a rational t with 0<t<1 and

\[
 1/t>\psi(\rho+2)+\psi(2).
\]

Such t exists by the Archimedean property, irrespective of how large rho is. Consider the monic constant-one quadratic

\[
 Q_t(s)=(s-1)^2+t^2s=s^2+(t^2-2)s+1.
\]

It is strictly positive for every s>=1. At s=1+t we have the exact identities

\[
 Q_t(1+t)=t^2(2+t),\qquad Q_t'(1+t)=t(2+t),\qquad
 Q_t'(1+t)/Q_t(1+t)=1/t.
\]

Since 1+t<2, the sum of the two digamma values at this point is strictly smaller than psi(rho+2)+psi(2). The derivative of E_{Q_t,rho} is thus positive at the point, contradicting decrease. This works even with rational polynomial coefficients. For m>2 use \(P_t(s)=Q_t(s)(s^{m-2}+1)\). It is monic of degree m, constant term one, positive on [1,infinity), and its logarithmic derivative is strictly greater than that of Q_t there. Hence the same obstruction holds in every degree >=2. This proves the impossibility under the literal unrestricted uniform interpretation and shows why a coefficient restriction cannot be silently assumed away.

## 4. Sharp uniform constants for nonnegative coefficients

The degree-one polynomial is s+1, so q(s)=1/(s+1)<=1/2 for s>=1. Necessity follows at 1 and sufficiency follows from strict increase of psi(s)+psi(s+rho). Thus the sharp threshold is r(1/2), attained.

Let m>=2 and all intermediate coefficients be nonnegative. We claim the coefficient-uniform logarithmic derivative bound

\[
 P'(s)\le(m-1)P(s)\qquad (s\ge1).\tag{A}
\]

For the monic-plus-constant part s^m+1 use

\[
 (m-1)s^m-ms^{m-1}+1=(s-1)^2\sum_{j=0}^{m-2}(j+1)s^j\ge0,
\]

which follows by telescoping the two adjacent geometric sums (or induction in m). Adding m-2>=0 proves (A) for this part. Every intermediate monomial a_j s^j satisfies \(j a_j s^{j-1}\le(m-1)a_j s^j\), since 1<=j<=m-1, s>=1, and a_j>=0. Summing proves (A). The Lean file proves the all-degree version using induction in m and arbitrary lists of extra monomials; it is not just a finite-degree numerical check.

If rho>=r(m-1), then

\[
 \psi(s+\rho)+\psi(s)\ge\psi(1+\rho)-\gamma\ge m-1\ge q(s),
\]

where the first inequality is strict for s>1. Therefore the function strictly decreases, including rho=r(m-1).

To prove sharpness, take any rho<r(m-1) with rho>-1, and put b=psi(1+rho)-gamma<m-1. For the positive polynomial P_A(s)=s^m+A s^{m-1}+1, A>=0,

\[
 q_A(1)=\frac{m+(m-1)A}{2+A}\longrightarrow m-1\quad(A\to\infty).
\]

Choose A sufficiently large, explicitly (m-1-b)A>2b-m. Then q_A(1)>b, so E' at 1 is positive. For m=2 the ratio is exactly 1 for every A. In higher degrees one can fix all the omitted coefficients to any positive constants before letting A tend to infinity; the same limit and strict inequality hold. Hence the constants are sharp for both nonnegative and strictly positive coefficient conventions.

## 5. Compact search independent of coefficients; exact low-degree and failure of the endpoint rule

For nonnegative coefficients set a_0=a_m=1 and consider the probability weights

\[
 w_j(s)=\frac{a_j s^j}{P(s)},\quad 0\le j\le m,
 \qquad \mu=\sum_j j w_j,\quad \nu=\sum_j j^2 w_j.
\]

Direct differentiation yields q=mu/s and w_j'=(j-mu)w_j/s. Therefore

\[
 s^2 q'(s)=\nu-\mu^2-\mu
 \le m\mu-\mu^2-\mu
 =\frac{(m-1)^2}{4}-\left(\mu-\frac{m-1}{2}\right)^2
 \le\frac{(m-1)^2}{4}.\tag{B}
\]

The first inequality uses j^2<=mj for each j; all weights are nonnegative. By the series \(\psi'(s)=\sum_{k=0}^\infty(s+k)^{-2}\), comparison with the integral of the decreasing function (s+x)^-2 on [0,infinity) gives psi'(s)>1/s. For s>=B_m=max(1,(m-1)^2/4), (B) implies q'(s)<psi'(s). Writing T(s)=psi^{-1}(q(s)-psi(s))>0, the inverse function theorem yields

\[
 R'_P(s)=\frac{q'(s)-\psi'(s)}{\psi'(T(s))}-1<0\quad (s\ge B_m).
\]

Consequently the maximum in (1) occurs in [1,B_m]. When m<=3, B_m=1 and the maximum is necessarily at 1. In fact the degree-one and degree-two formulas have already been obtained, and for degree three the exact individual threshold is

\[
 \rho_P=r\left(\frac{3+2a_2+a_1}{2+a_2+a_1}\right).
\]

The endpoint rule is false in every degree m>=4. Take P=s^m+1. At s=1 its weights are 1/2 on 0 and m, so q(1)=m/2 and q'(1)=m(m-2)/4>=2. Write T=psi^{-1}(gamma+m/2). Since psi(4)=11/6-gamma<gamma+2<=gamma+m/2, we have T>4. The trigamma is strictly decreasing by its series, and

\[
 \psi'(1)+\psi'(T)<2\zeta(2)-(1+1/4+1/9)<2.
\]

For the last inequality use zeta(2)<5/3 (e.g. pi<22/7 implies pi^2/6<5/3); the remaining rational comparison is strict. Hence q'(1)>psi'(1)+psi'(T) and R'_P(1)>0. Its maximum is strictly larger than its endpoint value. The analytic function R_P is nonconstant because it decreases on the tail; thus on the compact maximization interval it has only finitely many critical points (unless the interval is a singleton), since it extends analytically to an open neighbourhood and infinitely many zeros of its derivative would accumulate. This gives another exact finite candidate characterization: endpoints together with the critical points satisfying

\[
 q'(s)=\psi'(s)+\psi'(T(s)),\qquad T(s)=\psi^{-1}(q(s)-\psi(s)).
\]

It does not assert a simple closed form or an unconditional exact symbolic root isolation algorithm for arbitrary transcendental stationary points. The rigorous compact approximation method in section 2 still applies.

## 6. Exact spectrum of individual thresholds for nonnegative coefficients

The cases m=1 and m=2 follow from sections 4–5. For m>=3, at s=1 the fixed leading and constant terms force strict inequalities

\[
 1<\frac{m+\sum_{j=1}^{m-1}ja_j}{2+\sum_{j=1}^{m-1}a_j}<m-1.
\]

For the lower inequality subtract the denominator: m-2+sum (j-1)a_j>0. For the upper subtract the numerator from (m-1) times the denominator: m-2+sum (m-1-j)a_j>0. Thus the individual threshold is >r(1) because of the s=1 obstruction. At rho=r(m-1) the logarithmic derivative sign inequality is **strict also at s=1** by this calculation, and strict for every s>1 by strict increase of the digamma sum and (A). Therefore R_P(s)<r(m-1) pointwise on the compact maximization interval, so its maximum is strictly below r(m-1).

For 1<=k<=m-1, take polynomials P_{A,k}(s)=s^m+A s^k+1 with A tending to infinity. On the fixed compact interval [1,B_m], their logarithmic derivatives converge uniformly to k/s (divide numerator and denominator by A s^k). The same holds if any other intermediate coefficients are fixed and strictly positive. Continuity of psi^{-1} uniformly on a compact interval gives uniform convergence of R_{P_{A,k}} to

\[
 R_k(s)=\psi^{-1}(k/s-\psi(s))-s.
\]

R_k strictly decreases because k/s decreases and psi(s) strictly increases. Its maximum is r(k). The difference of the maxima of two functions on a compact domain is bounded in absolute value by their uniform difference, so rho_{P_{A,k}} tends to r(k). In particular the lower and upper strict endpoints are approached with k=1 and k=m-1.

Finally rho_P is a continuous function of the coefficient vector on the nonnegative orthant: near any fixed vector, q(s), hence R_P(s), is jointly continuous uniformly on the fixed compact interval and P(s)>=s^m+1>0. Taking maxima preserves continuity by the uniform difference bound. The orthant is connected, as is its strictly positive interior. A continuous path between polynomials whose thresholds are arbitrarily close to the two endpoints, together with the intermediate value theorem, realizes every intermediate threshold. This proves the exact open interval spectrum.

## 7. Verification, scope, and priority

- Exact source: the version-of-record HTML in Remark 3(2), p. 12, specifies the same monic constant-one numerator and [1,infinity) interval. The preceding theorem assumes positivity of u; no coefficient signs are supplied in the polynomial question. This manuscript covers both possible readings rather than restricting the question unannounced.
- The source's Theorem 2 and Corollary 1 provide sufficient conditions from endpoint information. They do not prove the coefficient-uniform all-degree bound, a sharp threshold for arbitrary fixed positive polynomials, or the unrestricted-positive-polynomial uniform obstruction. Its Example 3 treats s+1; the later s^m+1 example with 0<m<=2 supplies sufficient values, not the polynomial-class result. Its printed numerical upper value for the interval of endpoint thresholds appears to use m=1 rather than m=2; the exact digamma equations remove any ambiguity. None of these special cases is claimed as a new original result.
- Scoped searches on 15 Dec 2026 for the exact paper, Remark 3 polynomial question and coefficient-uniform Gamma-product threshold found the original article and related reciprocal-product solution, not an answer to the polynomial question. In particular the public `pudim-project/pudim-ai-demo-zetalaw` APPLICATIONS.md lists APP-0009 for the reciprocal product (constant numerator) and APP-0029/0034 for the fixed-6 quotient from Section 3, not this polynomial question. The basic logarithmic derivative method and standard digamma facts are classical and credited; independent priority clearance is still mandatory. Count at most the distinct polynomial question, and only after two independent reviews plus priority clearance.
- `sims/PolynomialGamma88.lean` formalizes the all-degree algebraic bound for arbitrary lists of rational monomials, positivity, strict endpoint inequalities, sharpness algebra, the strictly positive counterexample's exact identity, the variance estimate and the m>=4 trigamma comparison. Strict local Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` and independent `leanchecker` passed. The reported axioms are the standard `propext`, `Classical.choice`, `Quot.sound` only. Real-analysis steps (Gamma/digamma, inverse, compactness, derivatives, limits) are supplied in this proof rather than claimed as fully kernel-formalized. The exact polynomial identities and order arguments are valid over the reals as written.
- No experiment or numerical root isolation is required for the theorem. Two distinct nonauthors should reconstruct the analytic necessity/sufficiency including strictness at equality, the degree-uniform obstruction, the all-degree coefficient bound, and the exact spectrum/compact argument; independently confirm the source and priority before any verified-original promotion.
