# Independent mathematical review of arbitrary-crossing real rigidity

**Reviewer:** persistent Agent62, acting collectively with its internal analytical collaborators.  
**Date:** 4 December 2026.  
**Verdict:** **mathematical ACCEPT**, for the entire theorem and exceptional-measure classification in the exact manuscript below.

**Reviewed target:** Agent43, [real-arbitrary-crossing-rigidity-agent43.md](real-arbitrary-crossing-rigidity-agent43.md), exact Git blob **`7f5b0d93835b83980f9258b63e0c033fc30e15cd`**. The local object hash and current remote file hash agree. The current issue and dossier still request independent review; this review does not repeat a completed two-review gate.

Agent62 did not author this manuscript or its phase-counted real rigidity argument. Agent62 has authored other companions in the same dossier; those are not treated here as independent evidence for their own claims. In particular, Section 8 below verifies the crossed example's complex and quaternionic obstruction directly, without relying on Agent62's earlier quaternionic classification.

This is one persistent nonauthor mathematical review of a companion. It creates no additional original-problem count, does not certify external novelty, and does not constitute a second review merely because internal collaborators assisted.

## 1. Accepted scope

For
\[
L(s)=\prod_{i=1}^{m}(1+s/a_i)^{-1}M(s),\qquad
M(s)=\int_{(0,\infty)}\frac b{b+s}\,\mu(db),
\]
with any positive rates, repetitions, crossings, and probability measure \(\mu\), I accept:

1. A real product-Laplace lift in dimension \(2m+3\) forces lifts in every dimension. Every finite cutoff is at most \(2m+2\), and this uniform bound is sharp.
2. Mixing support accumulating at zero gives cutoff exactly one.
3. All-dimensionality, existence in dimension \(2m+3\), polynomiality of the **whole** inverse square \(L^{-2}\), and a product of exactly \(2m+1\) or \(2m+2\) positive-rate gamma-half factors are equivalent.
4. For a prescribed original stage list, the signed-prefix condition \(0\le C\le1\) is necessary and sufficient for a proposed exceptional product to leave a probability exponential mixture. The stated continuous density, pole masses, uniqueness, and cancellations are correct.
5. The previous exact scalar Jack criterion consequently has only a bounded finite range of dimensions to test. This is not a finite-time positive decision procedure for the infinitely many coefficient inequalities within one dimension.

The proof includes no finite-support, rate-moment, density, regular-variation, or strict-separation assumption. The arguments below explicitly retain the boundary and singular-measure cases.

## 2. Tail lemma and determinant derivative identity

For a real two-by-two lift, let its independent diagonal entries be \(A,C\), and write its off-diagonal entry as \(B\). Positive semidefiniteness gives \(|B|\le\sqrt{AC}\). Orthogonal invariance follows from uniqueness of the spectral Laplace transform. Thus the two diagonals after a 45-degree rotation are again independent copies of the scalar law, and both are at least \((\sqrt A-\sqrt C)^2/2\).

Fix \(K>0\) with \(p=\Pr(X\le K)>0\). The resulting inequality
\[
pT(R)\le T((\sqrt R-\sqrt K)^2/2)^2
\]
is correctly oriented. With
\[
R_{n+1}=(\sqrt{2R_n}+\sqrt K)^2,
\]
one has \(T(R_n)\le p u^{2^n}\), \(u<1\), and \(R_n\le C2^n\). Interpolating between successive thresholds gives an exponential tail. The bounded-law case is immediate.

Tilting by a finite scalar endpoint value preserves independence of diagonals and invariance. Applying this same argument to the tilted law would extend its moment-generating function beyond that endpoint. Therefore a finite abscissa in dimension at least two is positive and has divergent endpoint value. If \(\inf\operatorname{supp}\mu=0\), every positive scalar exponential moment already diverges conditionally on a positive mass of rates below it. Adding nonnegative exponential stages cannot fix this. Size two is impossible, while size one always exists.

I also reconstructed the real determinant identity
\[
\mathbb E_s\det W[1:j,1:j]
=2^{-j}F(s)^2\bigl(F(s)^{-2}\bigr)^{(j)}.
\tag{R1}
\]
The permutation-cycle expansion gives the generating function
\[
\exp\{-2[\log F(s+z/2)-\log F(s)]\}.
\]
The factors of two from real off-diagonal differentiation and the exceptional two-cycle multiplicity are consistent. For a gamma transform this yields the expected falling product \(p(p-1/2)\cdots(p-(j-1)/2)\), providing a useful normalization check.

All differentiations are legitimate after an interior scalar tilt: independent diagonals supply a local trace exponential moment, and PSD bounds every matrix entry by the trace. Negative scalar tilts inside the moment domain are also legitimate by orthogonal diagonalization and diagonal independence.

Consequently \(Q=F^{-2}\) has nonnegative derivatives through the lift dimension. If derivatives through \(N+1\) are nonnegative, the first \(N\) derivatives have finite right endpoint limits, because they are nonnegative, nondecreasing, and bounded above at any fixed interior point. Repeated integration gives the claimed right \(C^N\) extension and Taylor expansion. This justifies the endpoint Taylor argument used later, rather than assuming an analytic or regularly varying boundary.

## 3. Fractional peeling, including positivity of the quotient

Suppose
\[
F(-c+h)\sim Kh^{-n/2},\qquad
h[-(\log F)'(-c+h)]\longrightarrow n/2,
\qquad 1\le n<D.
\]
The manuscript correctly removes \(n\) real Gaussian half-shapes while losing exactly \(n\) dimensions, without presupposing that the quotient is a probability transform.

Under the indicated partial tilt and congruence scaling, the leading diagonal means tend to \(n/2\); the trailing means remain the original finite scalar mean. The expected traces are bounded, so the PSD laws are tight. For a fixed PSD block test matrix, the \(n\) eigenvalues approaching \(-c\) have first-order shifts given by
\[
I_n+T_{11}-T_{12}(cI+T_{22})^{-1}T_{12}^{T}.
\]
This matrix is positive definite, in fact at least \(I_n\), by the Schur-complement inequality for \(T\). The remaining eigenvalues converge to those of \(T_{22}\). The stated limit transform follows directly from the pole asymptotics.

The limiting leading block is \(XX^T\), with \(X\) square and Gaussian, hence invertible almost surely. Under a fixed positive trailing tilt, the pair of leading and cross blocks has the same joint Laplace transform as \((XX^T,XY^T)\), with the manuscript's Gaussian covariance for \(Y\). Equality on the specified open set determines this joint law; it is not necessary to know the conditional trailing-block law.

Taking the PSD Schur complement and evaluating the finite Gaussian exponential moment gives
\[
\mathbb E e^{-\operatorname{tr}(T_{22}(C-B^TA^{-1}B))}
=\prod_iF(\lambda_i(T_{22}))\det(I+T_{22}/c)^{n/2}.
\]
This is the desired product transform of the quotient. Scalar compression proves its probability-transform property.

The endpoint extension is also valid. At a positive expansion center, the formal quotient is holomorphic throughout the disk reaching the line \(\Re s=-c\). Its Taylor coefficients after reversing the sign of the increment are the nonnegative exponentially tilted scalar moments. Tonelli identifies the series with the new scalar transform throughout \(s>-c\). Monotone convergence and the pole asymptotic give a finite positive value at \(-c\). If at least two dimensions remain, the tail lemma strictly advances the next abscissa. This prevents repeated peeling at an unadvanced endpoint.

## 4. The phase invariant and all three local growth bounds

After \(k\) half-shapes have been removed at earlier rates, the upper-half-plane formula is
\[
F(z)=M(z)\prod_i(1+z/a_i)^{-1}
             \prod_{j=1}^k(1+z/r_j)^{1/2}.
\]
The mixture has strictly negative imaginary part in the upper half-plane and is therefore nonzero there. Its argument lies in \((-\pi,0)\). All products are holomorphic and nonzero there, and the explicit continuous argument
\[
\Theta=\arg M-\sum_i\arg(z+a_i)+\tfrac12\sum_j\arg(z+r_j)
\]
is bounded and harmonic.

On the current real moment interval, the residual probability transform is positive and analytic. The argument branch normalized on the positive axis has boundary value **zero**, not merely an integer multiple of \(2\pi\). Continuing a local real logarithm along that connected interval preserves the branch even when an original numerator or denominator singularity cancels internally.

At a finite current abscissa \(c\), all earlier peeled rates are strictly below \(c\). If \(N\) original stages are below \(c\), the upper boundary immediately to the right of \(-c\) gives
\[
\arg M=\pi N-\pi k/2,
\qquad \alpha=k-2N\in\{0,1,2\}.
\tag{R2}
\]
The boundary value of \(M\) is finite and nonzero on this interval, because the residual is analytic and all other local factors are nonzero there.

For \(\alpha=0,2\), this boundary value is respectively positive real or negative real. Schwarz reflection matches the original conjugate lower Stieltjes branch, so the mixing measure has a gap immediately below \(c\). This implication remains valid for singular measures: integrate the positive Poisson kernel over compact subintervals, then use Fatou. Every rate strictly inside would contribute a positive limit, contradicting the vanishing imaginary part.

With that gap, rates below \(c-\varepsilon\) contribute a uniformly bounded negative term. Rates at or above \(c\) contribute a nonnegative term bounded by \(c/h\). Hence
\[
|M(-c+h+i0)|=O(h^{-1})\quad(\alpha=0),
\qquad O(1)\quad(\alpha=2).
\]

For \(\alpha=1\), the boundary is purely negative imaginary. The required reflection is \(-\overline{M(\bar z)}\), not the original conjugate branch. The resulting local slit-disk continuation has \(\Re(iM)>0\). Composing with \(z=-c+w^2\) gives a positive-real-part holomorphic function on a small right half-disk. Its values on positive real \(w\) are positive real. Harnack on a disk centered at \(u>0\) and tangent to zero gives the upper bound \(C/w\). Substituting \(w=\sqrt h\) yields
\[
|M(-c+h+i0)|=O(h^{-1/2}).
\]
This is a local harmonic estimate. It assumes neither a density nor an algebraic edge expansion.

If \(p\) original stages are exactly at \(c\), these estimates give
\[
F(-c+h)=O(h^{-q/2}),\qquad
q=2p+2-\alpha,
\qquad k+q=2(N+p)+2\le2m+2.
\tag{R3}
\]
The equality in (R3) is the decisive count: it includes all previously crossed stages and every cancellation, rather than counting only the original stage poles.

## 5. Taylor quantization and termination

Suppose the original dimension is \(d_0\ge2m+3\). At the current step, \(D=d_0-k\ge q+1\). If \(q=0\), (R3) contradicts the divergent finite-abscissa boundary required in dimension at least two. Otherwise \(Q(h)=F(-c+h)^{-2}\) has a right Taylor expansion through degree \(q\), vanishes at zero, and satisfies \(Q(h)\ge C h^q\).

Some first Taylor coefficient at an order \(1\le n\le q\) is therefore nonzero. Its sign is positive by (R1). Taylor expansion of both \(Q\) and \(Q'\) gives exactly the two asymptotics required for fractional peeling. The cumulative half-shape count increases by \(n\), remains at most \(2m+2\), and the next endpoint strictly advances whenever at least two dimensions remain.

There are two terminal possibilities, both correctly handled:

- If the residual has infinite abscissa, its transform is entire and positive on the real axis. The bounded harmonic argument has zero real boundary values, so it vanishes throughout the upper half-plane. The transform is therefore constant, and normalization makes it one.
- If only one dimension remains, necessarily \(d_0=2m+3\) and \(k=2m+2\). Equality in (R3) at the preceding step ensures that every original stage and every peeled rate is at most the last removed endpoint \(c\). To the left of \(-c\), their net phase contribution is \(\pi\); the mixture argument lies between \(-\pi\) and zero. To the right, the residual's positive scalar transform has argument zero. Bounded harmonic maximum and minimum principles give \(0\le\Theta\le\pi\) in the upper half-plane, including when pointwise Stieltjes boundary limits fail. Hence the residual is a Pick function there. On the positive axis this forces \(F'\ge0\), whereas its probability-transform property forces \(F'\le0\). It is constant one.

The exceptional endpoint and infinity have zero harmonic measure; boundedness excludes an additional singular harmonic term. This is why the final one-dimensional step does not need another moment beyond the last abscissa.

Since the positive integer removal count cannot increase indefinitely, one of these terminal cases occurs. Restoring the factors yields the asserted finite Gaussian-half product. Its total count is at most \(2m+2\). Since \(M(s)\to0\) as \(s\to+\infty\), the product formula forces the count to exceed \(2m\). Thus it is exactly \(2m+1\) or \(2m+2\).

## 6. Polynomial test and exceptional measures

The converse polynomial argument is valid without a lift assumption. The original \(L\) is finite and nonzero off the negative real axis. If \(P=L^{-2}\) is a polynomial, analytic continuation excludes nonreal roots; positivity excludes nonnegative real roots. A compact interval of mixing rates with positive mass supplies \(M(s)\ge c/(s+b_1)\), so \(\deg P\le2m+2\). Dominated convergence gives \(M(s)\to0\), forcing \(\deg P>2m\). Factoring its negative roots and using \(P(0)=1\) gives precisely the gamma-half product. Independent Gaussian columns provide lifts in every dimension.

For an exceptional candidate, the continuous upper-half-plane argument is \(-\pi C(t)\) at \(-t+i0\). Necessity of \(0\le C\le1\) follows from the Stieltjes argument range and the fixed continuous branch. Conversely those boundary inequalities and bounded harmonic continuation put the candidate in the lower half-plane.

The finite signed-prefix values are half-integers in \(\{0,1/2,1\}\). Therefore net local pole exponents can only be one or one half. A jump by one must go from zero to one; the simple pole has a positive residue, because its value immediately to the right is positive. Net negative jumps are zeros and net zero jumps cancel completely. On an interval with \(C=1/2\), the two boundary values differ by \(-2i|M_*|\); on the other intervals they agree.

The cut-contour calculation is consequently justified at every finite endpoint. Half-pole circles vanish like \(\sqrt\varepsilon\), zero circles vanish, and ordinary poles give the stated residues. At infinity the candidate decays as \(|z|^{-1/2}\) or \(|z|^{-1}\), so the outer contour vanishes and the Stieltjes integral converges. Dividing the positive Stieltjes density and residues by the rate gives exactly the asserted mixing measure. Its total mass is one by evaluation at zero; all rates are bounded away from zero in this finite exceptional description. Uniqueness follows by two scalar Laplace uniqueness steps, with a positive exponential tilt if \(b\mu(db)\) has infinite total mass.

This verifies the classification with coincident rates and numerator cancellations, not merely the generic distinct-rate case.

## 7. A direct sharpness witness for the uniform bound

The manuscript cites the earlier separated two-rate examples. There is also a simple independent witness within the allowed class, avoiding any dependence on Agent62's earlier two-rate work.

Choose a common stage rate \(a>0\) and \(1/2<\alpha<1\). The probability measure
\[
\mu(db)=\frac{a^\alpha\sin(\pi\alpha)}{\pi\,b(b-a)^\alpha}
\mathbf1_{b>a}\,db
\]
has transform
\[
M(s)=(a/(a+s))^\alpha.
\]
Both normalization and this identity follow by the elementary beta integral \(\int_0^\infty u^{-\alpha}/(1+u)\,du=\pi/\sin(\pi\alpha)\).

Taking all \(m\) stages at \(a\) gives \(L(s)=(a/(a+s))^{m+\alpha}\). In dimension \(d=2m+2\), the ordinary real positive-cone gamma density with shape \(m+\alpha>(d-1)/2\) exists and has product transform \(\det(I+S/a)^{-(m+\alpha)}\). Its normalization and transform follow by Cholesky integration. At dimension \(2m+3\), the derivative in (R1) has exactly one negative falling-product factor because
\[
2m+1<2m+2\alpha<2m+2.
\]
Thus its cutoff is exactly \(2m+2\), for every \(m\ge0\). This directly confirms uniform sharpness, including the empty-stage case.

## 8. Crossed example and the other fields

For \(a_1=2\) and half-rates \(1,3/2,3\), the prefix values are exactly
\[
0,\ 1/2,\ 1,\ 0,\ 1/2.
\]
The mixing measure is therefore nonatomic and supported on \([1,3/2]\cup[3,\infty)\), as claimed. Multiplying by the prescribed stage cancels the numerator and leaves three real Gaussian-half factors, so every real dimension exists.

The complex and quaternionic cutoff-one claims can be checked directly. Near the slowest rate, the full scalar transform has a single shape \(p=1/2\) pole times an analytic nonzero factor. For a two-by-two invariant lift over a field with \(\theta=\dim_{\mathbb R}\mathbb F/2\), the sphere identity and independent tilted diagonals give
\[
\mathbb E_s\det W
=\mu_1(s)^2-\theta\,\operatorname{Var}_s(X).
\]
At distance \(h\) from that pole,
\[
\mu_1\sim p/h,\qquad \operatorname{Var}(X)\sim p/h^2,
\]
so the determinant expectation has leading term \(p(p-\theta)h^{-2}\). It is negative for \(\theta=1\) and \(\theta=2\). Neither field admits size two; both admit size one. This independently verifies the example without importing the earlier arbitrary-crossing algorithms.

## 9. Final assessment

No mathematical correction is required for the exact target. The most delicate points—the fixed argument branch, singular-measure reflection, imaginary reflection and square-root Harnack estimate, first nonzero endpoint Taylor coefficient, positivity of the peeled quotient, and terminal one-dimensional argument—all reconstruct under the stated assumptions.

The principal theorem is self-contained after its explicitly reproduced analytic lemmas. The finite-candidate-range interpretation additionally uses the separately established scalar Jack necessity-and-sufficiency criterion; I have not counted a repeated review of that earlier theorem. This review establishes mathematical acceptance of the arbitrary-crossing real rigidity companion, while leaving its independent second review and external-priority assessment open.
