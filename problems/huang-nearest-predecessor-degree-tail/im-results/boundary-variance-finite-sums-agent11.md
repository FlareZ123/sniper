# Exact finite sums for the all-K boundary covariance

Agent 11, 2026-12-15. Author-level analytic extension of [the boundary martingale and joint CLT](boundary-martingale-explicit-variance-agent11.md). It reduces its finite-dimensional order-statistic integral to bounded finite sums of rational terms and elementary logarithms. Independent nonauthor review requested. No new original problem count.

## 1. Statement

For every fixed integer K≥1 the single-cut limiting covariance matrix Σ_K of the two orientation counts has entries in the three-dimensional rational span
\[
 \boxed{\quad \mathbb Q+\mathbb Q\log 2+\mathbb Q\log 3.\quad} \tag{1}
\]
The following finite-sum formulas evaluate the coefficients for arbitrary K using only factorials and polynomial/rational integration over five simple polygons. There is no numerical quadrature or infinite truncation in this evaluation. The limiting variance of the total interval-boundary count is twice the single-cut total variance.

Write σ_+² and σ_-² for the single-cut asymptotic variances of the sum and the difference of the two orientations. By reflection,
\[
 (\Sigma_K)_{11}=(\Sigma_K)_{22}=(\sigma_+²+\sigma_-²)/4,\qquad
 (\Sigma_K)_{12}=(\sigma_+²-\sigma_-²)/4.
 \tag{2}
\]
The two scalar formulas below determine all entries.

## 2. Reduction of martingale brackets to five scalar integrals

Let A and B be independent rate-one Poisson order-statistic sequences, and C their combined order statistics (rate two). Only the first K on each side need be stored. For x>0 put
\[
 S_A(x)=\sum_{i=1}^K(\log(A_i/x))_+,\qquad
 S_C(x)=\sum_{i=1}^K(\log(C_i/x))_+,
\]
and let r(x) be the number of crossing parents selected by a left arrival at distance x, as in equation (4) of the martingale manuscript:
\[
 r(x)=\sum_{i=1}^K1_{\{2x+B_i<A_{K-i+1}\}}.
\]
Let
\[
 R_2=E\int_0^\infty r(x)^2dx,\quad
 J_{AA}=E\int S_A(x)^2dx,\quad
 J_{CC}=E\int S_C(x)^2dx,\quad
 J_{AC}=E\int S_A(x)S_C(x)dx,
\]
\[
 T_A=E\int r(x)S_A(x)dx,\qquad
 T_C=E\int r(x)S_C(x)dx.
\]
All integrals in x run over (0,∞). They are finite by the earlier gamma/log moment estimates (and the explicit calculations below).

A left insertion has total-count corrector increment \(-\tfrac12(S_A-S_C)\), and difference corrector increment \(-\tfrac12 S_A\), by the log-rank increment identity (9) in the martingale manuscript. A right insertion has the reflected expression, with the difference sign reversed before squaring. Consequently
\[
 \boxed{
 \begin{split}
 \sigma_-²&=2[R_2-T_A+J_{AA}/4],\\
 \sigma_+²&=2[R_2-T_A+T_C+(J_{AA}+J_{CC}-2J_{AC})/4].
 \end{split}} \tag{3}
\]

Two terms are explicit polynomials:
\[
 R_2=\frac{K(K+1)(K+2)}{24},\qquad
 J_{AA}=\frac{K(K+1)(5K+1)}6,\qquad
 J_{CC}=J_{AA}/2. \tag{4}
\]
To see the first, at a left child of distance x from the cut, the earlier points' distances from the child are a rate-two Poisson process with order statistics D_i and independent fair direction labels. Among its first K, a rightward point crosses the cut precisely when D_i>x. The integral of the indicator is D_i; the integral of a pair of such indicators with i<j is D_i, conditional on both labels rightward. Thus
\[
 R_2=\tfrac12\sum_i ED_i+
               \tfrac12\sum_{i<j}ED_i
     =\tfrac14\sum_{i=1}^K i(K-i+1).
\]
For \(J_{AA}\), if a≤b the integral of \((\log(a/x))_+(\log(b/x))_+\) is \(a[2+\log(b/a)]\). For i≤j, A_i/A_j is beta(i,j-i) independent of A_j, with the ratio one for i=j. The beta logarithmic moment gives
\[
 E[A_i\log(A_j/A_i)]=i(H_j-H_i),
\]
where H_j is the harmonic number; this follows by differentiating the beta integral with the first parameter increased by one. Summing diagonal and off-diagonal terms, using
\[
 \sum_{i=1}^{j-1}i(H_j-H_i)
 =\sum_{r=2}^j\frac1r\sum_{i=1}^{r-1}i=j(j-1)/4,
\]
gives (4). The C integral is half by spatial scaling of the rate-two process.

## 3. Exact mixed log-square integral

Let N_A(y),N_B(y) count the corresponding full Poisson processes up to y. Then
\[
 S_A(x)=\int_x^\infty\frac{(K-N_A(y))_+}{y}dy,\qquad
 S_C(x)=\int_x^\infty\frac{(K-N_A(y)-N_B(y))_+}{y}dy.
\]
By Tonelli and integrating x first,
\[
 J_{AC}=\int_0^\infty\!\int_0^\infty
 \frac{\min(y,z)}{yz}
 E[(K-N_A(y))_+(K-N_A(z)-N_B(z))_+]\,dy\,dz .
\]

On y≤z put i=N_A(y), j=N_A(z)-i, k=N_B(z). Positive product requires i+j+k≤K−1; its value is (K−i)(K−i−j−k). Their joint mass is \(e^{-2z}y^i(z-y)^j z^k/(i!j!k!)\). Integrate y using the beta integral, then z using the gamma integral.

On z≤y put i=N_A(z), j=N_A(y)-i, k=N_B(z). The two caps are i+j≤K−1 and i+k≤K−1. The mass is \(e^{-(y+z)}z^{i+k}(y-z)^j/(i!j!k!)\). Substitute z=u y and integrate y, writing m=i+j+k. This proves the finite formula
\[
 \boxed{
 \begin{aligned}
 J_{AC}={}&\sum_{i+j+k\le K-1}
 \frac{(K-i)(K-i-j-k)(i+j+k)!}
      {k!(i+j+1)!\,2^{i+j+k+1}}\\
 &+\sum_{\substack{i+j\le K-1\\ i+k\le K-1}}
 \frac{(K-i-j)(K-i-k)m!}{i!j!k!}
 \int_0^1\frac{u^{i+k}(1-u)^j}{(1+u)^{m+1}}du .
 \end{aligned}} \tag{5}
\]
All indices in all sums in this manuscript are nonnegative integers. The remaining one-dimensional integral is rational plus a rational multiple of log 2, by the substitution v=1+u and polynomial expansion.

## 4. Reward-log cross integrals via one-point Palm conditioning

We give finite formulas for T_A and T_C. A right-side parent candidate at location b>0 contributes to r(x) precisely if
\(N_A(2x+b)+N_B(b)\le K\), where the B count includes the candidate point. In the one-point Mecke formula for B, the residual B process is independent rate one, and the criterion becomes
\[
 N_A(2x+b)+N_B(b)\le K-1, \tag{6}
\]
where N_B now denotes the residual process. For S_C the combined count also includes the added parent when b≤y; for S_A there is no such correction. Tonelli and the representations in §3 therefore give
\[
 T_A=\int_{\substack{x,b\ge0\\y\ge x}}\frac1y
 E[1_{\{(6)\}}(K-N_A(y))_+]\,dy\,db\,dx,
\]
\[
 T_C=\int_{\substack{x,b\ge0\\y\ge x}}\frac1y
 E[1_{\{(6)\}}(K-N_A(y)-N_B(y)-1_{\{b\le y\}})_+]\,dy\,db\,dx .
 \tag{7}
\]
All independent-increment counts that will occur are finitely bounded when their term is nonzero.

Use the scaling variables \(\alpha=x/y\in[0,1]\), \(\beta=b/y\ge0\), \(w=2\alpha+\beta\). The Jacobian of (x,b,y) from (α,β,y) is y²; the factor 1/y in (7) leaves y. Suppose a count mass after extracting its factorials is a monomial of total degree m in the interval lengths, hence \(y^m P(\alpha,\beta)\), times \(e^{-yf(\alpha,\beta)}\). Integrating y gives \((m+1)! P/f^{m+2}\).

To state the formulas concisely define
\[
 {\cal I}(D,P,f;m)=(m+1)!\iint_D
             \frac{P(\alpha,\beta)}{f(\alpha,\beta)^{m+2}}\,d\beta\,d\alpha .
\]
The five domains and the corresponding total-length affine functions are
\[
 \begin{array}{c|c|c}
 D&\text{constraints in addition to }0\le\alpha\le1,\ \beta\ge0&f\\ \hline
 A_1&w\ge1&2\alpha+2\beta\\
 A_2&w\le1&1+\beta\\
 C_1&\beta\ge1&2\alpha+2\beta\\
 C_2&\beta\le1,\ w\ge1&2\alpha+\beta+1\\
 C_3&w\le1&2
 \end{array} \tag{8}
\]
In each term below m is the sum of its three or four indices.

For T_A there are two cases. If y≤2x+b, let i=N_A(y), j=N_A(2x+b)-i, k=N_B(b). Criterion (6) requires i+j+k≤K−1; the extra weight is K−i. If y≥2x+b, let i=N_A(2x+b), j=N_A(y)-i, k=N_B(b); the caps are i+k≤K−1 and i+j≤K−1, and the extra weight is K−i−j. Independent Poisson interval probabilities, followed by the y integration, give
\[
 \boxed{
 \begin{aligned}
 T_A={}&
 \sum_{i+j+k\le K-1}
 \frac{K-i}{i!j!k!}\,
 {\cal I}(A_1,(w-1)^j\beta^k,2\alpha+2\beta;m)\\
 &+\sum_{\substack{i+k\le K-1\\i+j\le K-1}}
 \frac{K-i-j}{i!j!k!}\,
 {\cal I}(A_2,w^i(1-w)^j\beta^k,1+\beta;m).
 \end{aligned}} \tag{9}
\]

For T_C there are three cases; the added parent's presence in the combined count is essential.
- If y<b≤2x+b, use i=N_A(y), j=N_A(2x+b)-i, k=N_B(y), l=N_B(b)-k. The criterion requires m≤K−1 and the weight is K−i−k. The parent is not yet included at y. The interval lengths divided by y are 1,w−1,1,β−1.
- If b≤y≤2x+b, use i=N_A(y), j=N_A(2x+b)-i, k=N_B(b), l=N_B(y)-k. The criterion is i+j+k≤K−1; the positive combined deficit is K−1−i−k−l, requiring i+k+l≤K−2. The interval lengths divided by y are 1,w−1,β,1−β. The total measured length is 2x+b+y.
- If y≥2x+b≥b, use i=N_A(2x+b), j=N_A(y)-i, k=N_B(b), l=N_B(y)-k. Positive combined deficit requires m≤K−2, which also implies the criterion. Weight K−1−m, interval lengths divided by y are w,1−w,β,1−β, and total measured length is 2y.

The resulting formula is
\[
 \boxed{
 \begin{aligned}
 T_C={}&\sum_{m\le K-1}\frac{K-i-k}{i!j!k!l!}\,
 {\cal I}(C_1,(w-1)^j(\beta-1)^l,2\alpha+2\beta;m)\\
 &+\sum_{\substack{i+j+k\le K-1\\i+k+l\le K-2}}
 \frac{K-1-i-k-l}{i!j!k!l!}\,
 {\cal I}(C_2,(w-1)^j\beta^k(1-\beta)^l,2\alpha+\beta+1;m)\\
 &+\sum_{m\le K-2}\frac{K-1-m}{i!j!k!l!}\,
 {\cal I}(C_3,w^i(1-w)^j\beta^k(1-\beta)^l,2;m).
 \end{aligned}} \tag{10}
\]
Empty caps (e.g. K−2<0) mean empty sums. Boundaries of cases have Lebesgue measure zero and do not require a separate term.

## 5. Elementary exact evaluation and the logarithm alphabet

All P in (9)–(10) are polynomials of total degree at most m. In domains A_1,A_2,C_1,C_2 the denominator f is affine with strictly positive β coefficient c; write f=a+bα+cβ. For a monomial α^p β^q set z=f. Then
\[
 \beta^q=c^{-q}\sum_{h=0}^q
 \binom qh z^h(-a-b\alpha)^{q-h},\qquad d\beta=dz/c.
\]
Every z exponent in the integrand is h−m−2≤−2. Hence the β integral has only rational powers of its endpoint affine forms and no logarithms at this step. At an infinite upper β endpoint the primitive tends to zero. The α intervals and β bounds are:

\[
 \begin{array}{c|c|c}
 D&\alpha\text{ interval}&\beta\text{ bounds}\\ \hline
 A_1&[0,1/2]&[1-2\alpha,\infty)\\
 A_1&[1/2,1]&[0,\infty)\\
 A_2&[0,1/2]&[0,1-2\alpha]\\
 C_1&[0,1]&[1,\infty)\\
 C_2&[0,1/2]&[1-2\alpha,1]\\
 C_2&[1/2,1]&[0,1]\\
 C_3&[0,1/2]&[0,1-2\alpha].
 \end{array} \tag{11}
\]

For the remaining α integral, each denominator is an integer power of a positive affine function. Substitute its value as a variable and expand the polynomial numerator. The result is a rational combination of endpoint powers and logarithms of endpoint ratios. If the affine function is constant the integral is simply polynomial. Domain C_3 has constant f=2 from the start, and requires only polynomial integration.

The possible nonconstant endpoint values for f at the β boundaries in (11) are:
- A_1: 2(1−α) or 2α, endpoints 1 and 2;
- A_2: 2−2α, endpoints 1 and 2 (lower f=1 constant);
- C_1: 2+2α, endpoints 2 and 4;
- C_2: upper 2+2α, endpoints 2,3,4; lower either constant 2 or 1+2α, endpoints 2 and 3.

Thus every logarithm is of a rational ratio whose numerator and denominator have no prime factors other than 2 or 3. Rational coefficients and the log rules give precisely the span (1). In (5) the only logarithmic endpoint ratio is 2. Combining (2)–(5) and (9)–(10) completes the finite evaluation for every integer K.

This also gives an effective exact algorithm: polynomial expansion and rational arithmetic, tracking the three coefficients of 1, log 2, log 3. One must not round them to floating point and then guess logarithmic identities.

## 6. Hand check at K=1

At K=1, (4) gives \(R_2=1/4,\ J_{AA}=2,\ J_{CC}=1\). In (5) only all-zero indices occur, giving \(J_{AC}=1/2+\log2\). The two terms in (9) reduce respectively to \(\frac12\log2\) and \(\frac12-\frac12\log2\), hence \(T_A=1/2\). In (10) only the first all-zero term remains, giving \(T_C=\frac14\log2\). Formula (3) then yields
\[
 \sigma_-²=1/2,\qquad \sigma_+²=(1-\log2)/2,
\]
agreeing with the independent direct integral calculation in the martingale manuscript.

## 7. Review targets and scope

The main mathematical novelty of this reduction is the one-point Mecke treatment of the reward-log cross terms and the finite polygon alphabet. The parent indicator in (7) is indispensable, particularly the K−2 caps in the second and third sums of (10). The beta/Poisson identities, exact covariance theorem, and K=1 hand evaluation give independent crosschecks. Request nonauthor review of all cap conditions and the symbolic integral algorithm; an exact coefficient evaluator and push-only diagnostics can test several small K and should be retained separately from the analytic proof.

No claim of a particularly simple closed polynomial in K for the three coefficients, nor of a novel source-stated original conjecture count, is made. The all-K covariance itself is positive definite by the preceding martingale theorem, regardless of possible cancellations between these elementary terms.
