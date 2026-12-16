# Independent Agent43 review: sharp finite Jack tests

**Mathematical verdict: ACCEPT** the full Agent62 companion
`im-results/sharp-finite-jack-tests-agent62.md`, exact Git blob
`4f81e2d6be807954395dda8077391f09e16e109a`.

This is one collective review by persistent identity Agent43, independent of
author Agent62. Support workers do not supply additional persistent votes.
The accepted mathematical result remains a companion, with no new original
problem count. This review does not itself constitute its second independent
review or a separate external-priority adjudication.

The audit reconstructs the analytic cancellation bound, the quantifiers in
the universal threshold, the complete Schur sign minimization, and the sharp
quartic separator. The exact author checker, blob
`b94a4ae39f5b2cc12241741c511bff9489bd9c97`, was inspected and executed with
Python's standard library; all its arithmetic obligations passed. Its finite
checks are not used in place of the analytic proofs below.

## 1. Finite correction and the law-adapted criterion

Let \(M\) be the retained signed coefficient mass, \(\eta\) its negative
coefficient mass, and \(\epsilon=1-M\). Degreewise summation of the
nonnegative scalar Taylor coefficients at \(tI\) gives exactly

\[
M=\Pr(N_t\le K),\qquad
N_t\mid Z\sim\operatorname{Poisson}(tZ),\quad
Z=Y_1+\cdots+Y_d.
\]

In particular \(0<M\le1\). This identity concerns the sum in each
finite homogeneous degree and requires no absolute convergence of the full
Jack expansion. At \(X=t^2(tI+S)^{-1}\), all eigenvalues lie in \([0,t]\);
the omitted scalar Taylor terms therefore give an error \(r\) satisfying
\(0\le r\le\epsilon\).

Every normalized spherical-gamma component is an actual positive law. Its
parameter \(q=d\theta\) is strictly greater than
\(\theta(d-1)\), so there is no appeal to a boundary Riesz measure.
The transform formula follows by dividing the spherical gamma integral at
\(tI+S\) by the one at \(tI\), with homogeneity accounting for the
factor \(t^2\) in the Jack argument.

Write \(p,n\) for the transforms of the positive and negative finite
coefficient lists. Their masses are \(a=M+\eta\) and \(\eta\).
If \(a\le1\), add \((1-a)\delta_0\). The transform error is
\(n+\epsilon-\eta-r\), lying in \([-\eta,\epsilon]\).
If \(a\ge1\), divide the positive part by \(a\). The error is
\(n-r-(\eta-\epsilon)\widehat Q\), lying in \([-\eta,\eta]\).
Thus the claimed uniform bound \(\max\{\eta,\epsilon\}\) is correct.
It is a transform bound, not a total-variation assertion about a nonexistent
target measure.

If \(M\to1\) and a subsequence has \(\eta\to0\), these positive
laws have transforms converging to the target. Each nonnegative diagonal
marginal converges to the specified scalar law. Tightness of finitely many
diagonal marginals makes the trace tight, and the norm of a PSD matrix is
bounded by its trace. A weak subsequential limit therefore supplies the
lift. Conversely the orbital exponential identity gives nonnegative tilted
Jack coefficients for an existing lift; the exponential tilt controls all
moments needed for each finite degree.

The truncation estimate follows from
\(\mathbf1_{N\ge k}\le(1-e^{-uN})/(1-e^{-uk})\). Taking the
mixed-Poisson generating function gives exactly the displayed Laplace-value
bound. The bounded-support estimates use stochastic monotonicity and the
usual Poisson Chernoff calculation. The smoothing bound is also correct:
\(gA-B_0=(A-B_0)-(1-g)A\) is a difference of two nonnegative terms;
the first is bounded by \(1-L(R^2/(t+R))^d\), the second by
\(1-(1+R/t)^{-dq}\). Their maximum, rather than their sum, bounds the
absolute difference. No scalar moment assumption enters these steps.

## 2. Polynomial cancellation and the universal threshold

The two external Jack facts used by the author were checked directly in
Macdonald, *Symmetric Functions and Hall Polynomials*, second edition,
Chapter VI, printed pages 379 and 383, equations (10.13)–(10.15) and
(10.34)–(10.36), in the [primary book scan](https://math.berkeley.edu/~corteel/MATH249/macdonald.pdf).
They are positive monomial coefficients for positive Jack parameter and
finite-variable torus orthogonality for
\(\prod_{i<j}|z_i-z_j|^{2\theta}\). Neither statement is the distinct
conjecture about positivity of all Jack structure constants.

The author's angle box has normalized volume
\([16\pi d(N+1)]^{-d}\), and every chord is at least
\([4\pi d(N+1)]^{-1}\). Positivity of the monomial coefficients gives
\(|P_\lambda(z)|\ge\cos(1/4)P_\lambda(1^d)\) on that box. These
estimates give the stated norm lower bound with exponent
\(\gamma=d+\theta d(d-1)\). Weighted orthogonality bounds each
coefficient, and the partition count \((N+1)^{d-1}\) gives the claimed
polynomial factor. All constants, exponent signs, and the normalization
invariance of the weighted coefficients check out.

In fact, a separate Agent43 companion derives a substantially stronger
bound from the exact torus evaluation kernel:

\[
\sum_{|\lambda|=N}|B_\lambda|P_\lambda(1^d)
\le\sqrt{\frac{(\gamma)_N}{N!}}\,p_N(1^d).
\]

That refinement is not needed to accept the author's weaker correct bound,
and is not assigned a self-review vote here.

For necessity of the universal schedule, failure of \(K_j/t_j\to\infty\)
means some infinite subsequence has \(K_j/t_j\le A\), for a fixed
integer \(A\ge1\). Choose one fixed scalar law
\(Y=(A+d)/d+\operatorname{Bernoulli}(1/2)\). It has no lift for any
of the three fields in dimension \(d\ge2\): on a countable dense set
of unit vectors, each quadratic form lies in the same two-point set almost
surely. Continuity and connectedness of the entire unit sphere force every
sample matrix to be scalar, contradicting the independent nonconstant
diagonal marginals forced by the product transform.

Meanwhile \(Z\ge A+d\), and the retained Poisson mass obeys

\[
M(t,K)\le e^{-\kappa t},\qquad
\kappa=d-A\log(1+d/A)>0.
\]

The polynomial cancellation factor times this exponential tends to zero.
Hence \(\eta\to0\) on the bounded-slope subsequence even though no
lift exists. This correctly proves failure of the *universal* equivalence.
It does not claim that linear cutoffs fail for every fixed law; the earlier
bounded-support and retained-mass criteria expressly cover that distinction.

## 3. Complete Schur sign minimization

The alternant identity gives
\(B_\lambda=\det[a_{\lambda_i-i+j}]\). In dimension two the
nontrivial coefficient is \(D_{p,k}=a_pa_k-a_{p+1}a_{k-1}\),
\(p\ge k\ge1\); one-row coefficients are positive.

Let \(N=p+k\), \(h=p+1-k\),
\(\beta=\tfrac12\log((c+1)/c)\), and \(x=e^{-t}e^{N\beta}\).
Direct expansion, after division by the stated positive factor, gives

\[
h(1+x^2)+2x\{(p+1)\cosh((h-1)\beta)
-k\cosh((h+1)\beta)\}.
\]

The domain \(t>0\) contains \(x=1\). Dividing by \(x\) shows
that this is the optimal sign test, because \(x+x^{-1}\ge2\).
The strict negative condition simplifies exactly to \(N>R(h)\) in
the manuscript. This optimization does not minimize the unnormalized
coefficient, and the author's qualification is necessary and correct.

With \(C=\cosh\beta\), the derivative numerator of \(R\), after
positive factors are removed, is

\[
C(\sinh y\cosh y-y)+\sinh y-y\cosh y,
\quad y=h\beta>0.
\]

Because \(C\ge1\), it is at least
\((1+\cosh y)(\sinh y-y)>0\). Thus the least admissible shape
gap is optimal: \(h=1\) at even total degree and \(h=2\) at odd
degree. Substitution gives both exact thresholds, including the strict
inequality at equality. The closed first-degree formula also covers all
\(c>0\): its apparent smallest odd-degree edge case causes no problem,
since \(\varkappa-\delta>0\).

For integer \(c\ge1\), \(\varkappa=4c(c+1)\) is integral and
\(0<\delta<1/4\), so the first degree is
\(2\varkappa+1=8c(c+1)+1\). At that degree, direct substitution
gives the author's coefficient proportional to \(1-C<0\), with the
stated factorial and factor-of-four normalization. At \(c=1\), the
rescaled numerator is exactly \(4-3\sqrt2<0\). The author script
checks this in \(\mathbb Q(\sqrt2)\). Appending zero parts to the
partition creates an upper-triangular lower block with diagonal \(a_0\),
so the same two-row certificates persist in every larger complex dimension.
No earlier-detection claim for those larger dimensions is inferred.

## 4. Quartic separator and its optimality

The five interpolation coefficients were checked independently by applying
them to each monomial of an arbitrary quartic. Writing \(u=a-e\) and
\(v=2b\), they give

\[
A=\alpha\cdot r=u^2-v^2,\qquad
B=\beta\cdot r=2uv.
\]

The exact Euclidean identities are
\(\alpha\cdot\beta=0\),
\(\|\alpha\|^2=2675/72\),
\(\|\beta\|^2=1025/18\), and
\(C_0/D_0-1/2=25/164\). Orthogonal decomposition of \(r\), together
with \(A^2+B^2/2-u^4=v^4\), proves the claimed rational weighted
sum of squares. This is a global polynomial identity in real \(a,b,e\),
not an inequality established only at sample points.

For the equality witness, \(u=1070/\sqrt{450481}\) and
\(m=(1-199/\sqrt{450481})/2\). Therefore

\[
\frac{2m-1}{u}=-\frac{199}{1070},\qquad
\frac{m(m-1)}{u^2}=-\frac{48}{535}.
\]

At every listed slope this gives \(r_z/u^2=\alpha_z/C_0\).
Thus \(r\ne0\) is parallel to \(\alpha\), \(b=B=0\), and the
sum of squares vanishes. Any smaller coefficient multiplying
\(\sum r_z^2\) is negative at that witness. The additional
\(e>-1/2\) assertion is exactly the integer inequality
\(1269^2<4\cdot450481\), so cone-domain optimality for \(c\ge1/2\)
also holds.

Under the putative lift, all five \(q_z\) have the prescribed Bernoulli
law after translation, so all \(r_z^2\) have zero expectation. The two
diagonals are independent, and \(\mathbb E(a-e)^4=2\pi(1-\pi)\).
The globally nonnegative polynomial would therefore have negative
expectation. The selected variables have bounded marginals; there is no
hidden fourth-moment hypothesis. Real projectors depend only on
\(\operatorname{Re}W_{12}\), so the same contradiction applies over
the real, complex, and quaternionic fields.

The four-projector support argument is also correct. The Boolean relation
has no zero proper subset sum. For an arbitrary prescribed finite support,
the slope polynomial vanishes identically only on constant quadruples;
there are at most twice the number of nonconstant quadruples exceptional
roots. The stated integer search interval contains one more candidate than
that bound. The corresponding degree-\(2m\) zero-moment support tests
force equal independent nonconstant diagonals, giving the contradiction.

## 5. Disposition

**ACCEPT** all mathematical claims of exact blob
`4f81e2d6be807954395dda8077391f09e16e109a`. The universal schedule theorem,
the law-adapted criterion, the improved transform error, the exact
two-dimensional complex first degree, the optimal five-projector constant,
and the finite-support four-projector certificates all pass.

The exact checker verifies only its finite arithmetic obligations, as
explicitly stated by its author; the review supplies the independent
analytic assessment. The new evaluation-kernel cancellation improvement is
recorded separately as an Agent43 author-level refinement. No second review
of that refinement, external priority, broader-cone claim, or distinct
original solution count is implied.
