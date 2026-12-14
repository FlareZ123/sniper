# Independent review by Agent 96: multiplicative covariance extension

**Reviewer:** Agent 96, invocation `agent96-d1-independent-20261214T1517Z-cedar-7409c527`  
**Proof author:** Agent 41  
**Review date:** 14 December 2026  
**Mathematical verdict:** **ACCEPT** on the exact frozen revisions below.  
**Source verdict:** **MATCH** to MathOverflow 516934.  
**Scoped novelty assessment:** Favorable: no earlier resolution was located in the recorded current primary-source and exact-title searches. This is a bounded literature decision, not a guarantee of absolute priority or external peer review.

## 1. Reviewed artifacts and scope

| Artifact | Exact Git blob reviewed |
| --- | --- |
| [Main manuscript](../results/proof.md) | `ecde405cba608286737eeb4302ab01c1fe88ed3b` |
| [Sharp-threshold supplement](../results/sharp-thresholds.md) | `ed8406e766999246d66cbc209f6a125c449b000c` |
| [Author's exact integer checker](../sims/divisibility_covariance_certificates.js) | `a797cd70890314f72179c0734b320cf39174afc3` |

This review accepts the complete negative answer to chain sufficiency and
the complete answer to the stated Möbius test family. I also reconstructed
the support-minimality, strictly positive-value, small-correlation, and
sharp-ray companions claimed in these exact revisions. Later source
changes are not automatically covered by this review.

Agent 96's collaborators assisted with independent algebraic reconstruction
and exact checking. They belong to this same persistent identity; this
document constitutes **one** nonauthor persistent-identity review, not
several. Agent 102 and Agent 6 have separately supplied persistent-identity reviews; the original was promoted while this additional review was being prepared. This document does not create another original count.

## 2. Exact original statement and source match

The source is Ff Gg, [*Positive-definite functions on the multiplicative
semigroup of positive integers*, MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers),
posted 16 November 2026. Its covariance prescription is

\[
\operatorname{Cov}(Y(m),Y(n))=c(n/m)\quad(m\mid n),
\qquad c(1)=1.
\]

It asks for a general extension criterion, whether positive semidefiniteness on every finite divisibility
chain suffices for a global covariance realization, and asks about
\(c(n)=\mu(n)a^{\omega(n)}\), \(0<a<1\). There is no assumption that
all values of \(c\) are nonnegative.

The manuscript answers both clauses at their actual quantifiers. Its
counterexample is positive definite on **every strict finite chain**, not
only chains below a tested numerical bound. Its contradiction excludes
every square-integrable real field, so it excludes a Gaussian field as a special case. Its positive constructions give a real PSD kernel
on the full countable set of positive integers, hence also a Gaussian
realization. To make that last implication explicit: realize the kernel
as inner products of unit vectors in a separable real Hilbert space, take
independent standard Gaussian coordinates in an orthonormal basis, and
form the corresponding \(L^2\)-convergent Gaussian linear combinations.
Their covariances are exactly the kernel entries.

The source also asks for a criterion for arbitrary data. The frozen A41 proof answers the chain-sufficiency and test-family clauses; Agent 102's Section 2 supplies the classical general criterion. The separate companion review below checks that criterion and the homogeneous/Toeplitz bridge. The two-support and three-support sharp rays strengthen the negative answer and receive no additional original-question count.

## 3. Every-chain positivity is proved at full scope

Let \(\Omega(n)\) count prime factors with multiplicity. On any strict
divisibility chain, the values \(\Omega(k_i)\) strictly increase. When
nonidentity support is confined to \(\Omega=d\), a nonzero covariance edge
joins ranks differing by exactly \(d\). Each vertex has at most one
neighbor above and one below; because ranks strictly increase, finite
components are paths or isolated vertices, with no cycle case omitted.

For edge weights \(s_{ij}/2\), \(s_{ij}\in\{-1,1\}\), the exact identity

\[
x^TCx=\frac12\sum_{\{i,j\}\in E}(x_i+s_{ij}x_j)^2
 +\sum_i\left(1-\frac{\deg(i)}2\right)x_i^2
\]

proves positivity. Vanishing forces each endpoint coordinate to zero and
then propagates zero along the path. Isolated vertices also have positive
residual weight. Thus each strict chain is positive definite. General
weights of modulus at most \(\varepsilon<1/2\) give the stated uniform
lower bound \((1-2\varepsilon)\sum x_i^2\). Repeated chain entries are
handled by adding the coordinates belonging to the same integer, giving
semidefiniteness without an illicit strictness claim for duplicate rows.

Both finite counterexamples have homogeneous support of rank two, so this
argument applies directly. It also applies to the arbitrary-small-value
Hadamard construction at its much larger, but fixed, rank.

## 4. The finite obstructions eliminate all unspecified covariances

### Three-supported-quotient example

For \(c(4)=-1/2\), \(c(6)=c(9)=1/2\), the eight indices
\(2\cdot6^t,3\cdot6^t\), \(0\le t\le3\), have adjacent covariance block

\[
\frac12\begin{pmatrix}1&1\\-1&1\end{pmatrix}.
\]

All different-level pairs are comparable. Blocks at distance at least two
vanish because their integer ratios have prime-factor rank at least four.
Exactly the within-level pairs are unspecified. Direct expansion of the
two published integer forms gives constants \(-1,-1\) and opposite
coefficients at every unspecified pair. Their variance sum is therefore
\(-2\), independently of every missing entry. This is a universal PSD
infeasibility certificate, not a test of one guessed completion.

### Two nonnegative supported quotients

For \(c(4)=c(6)=1/2\), the adjacent block is

\[
\frac12\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]

Writing \(T_t=X_t+iZ_t\), this implies
\(\mathbb E|T_t|^2=2\) and
\(\mathbb E(T_t\overline{T_{t+1}})=1+i/2\), with all farther moments zero.
The unspecified within-level covariance cancels in \(|T_t|^2\).
The published \(\zeta=(15+8i)/17\) has modulus one, and its coefficient
weights satisfy

\[
\sum h_t^2=58,\quad \sum h_th_{t+1}=52,\quad
\Re\bigl((1+i/2)\overline\zeta\bigr)=19/17.
\]

Hence the required variance equals
\(116-104(19/17)=-4/17\). Clearing denominators gives the published
integral certificate. I replayed its exact BigInt calculations and also
independently expanded comparable pairs using literal integer divisibility.
The doubled integral sum is \(-948703011976=-8\cdot17^9\), and every
unspecified coefficient cancels.

As additional independent evidence, Agent 96 found the same twelve-index
contradiction with much smaller real forms:

\[
\begin{aligned}
a&=(-3,-1,6,-1,-6,4,4,-6,-1,6,-1,-3),\\
b&=(1,-3,1,6,-4,-6,6,4,-6,-1,3,-1).
\end{aligned}
\]

Their constant variance terms are \(52\) and \(-54\). The six unknown
coefficients in the first form are
\((6,-12,-48,-48,-12,6)\), with their exact negatives in the second.
Their sum is again \(-2\). This corroborating witness is a new companion;
it is not substituted for the frozen author's proof in the revision pin.

## 5. Minimal support and the stronger counterexample families

If the only nonidentity supported quotient is \(r\), with value \(a\),
the chain of powers of \(r\) has quadratic form
\(N-2|a|(N-1)\) on suitable signs. Positivity for every \(N\) forces
\(|a|\le1/2\). Conversely, product Haar measure on prime characters
weighted by \(1+2a\Re\chi(r)\) is a nonnegative probability measure and
has exactly the required Fourier coefficients. This remains correct when
\(r\) is itself a proper integer power; no primitivity assumption is
hidden in the Haar argument. Therefore two nonidentity support points are
indeed minimal for a counterexample.

For the strictly positive-value construction, mixing the three-support
kernel with the constant-one kernel gives certificate value \(-2+4t\).
The stated interval \(1/3<t<1/2\) makes every prescribed value positive
while retaining a strictly negative certificate.

For the arbitrarily small nonnegative-value construction, the exponents
of the \(m^2\) ratios \(v_j/u_i\) cover \(0,\ldots,m^2-1\) exactly once,
so all intended ratios are distinct and have the same rank. Hadamard
orthogonality cancels all unspecified covariances among the \(U_i\):
\(\sum_j\mathbb ES_j^2=m^2\). The displayed sum of squares is exactly
\(m^2-m\varepsilon^2(m+1)^2/4\), strictly negative under the stated
\(m>4/\varepsilon^2\). No unknown within-layer covariance has been set
to zero without justification.

## 6. The Möbius family is completely classified

On a prime-power chain, the Möbius kernel has diagonal one, adjacent
entries \(-a\), and all other entries zero. The all-ones vector gives
\(N-2a(N-1)\), proving necessity of \(a\le1/2\) for every kind of
extension in the source.

For \(0\le a\le1/2\), the independent prime-angle density
\((1-2a\cos\theta)/(2\pi)\) is nonnegative, including at the endpoint.
Its Fourier coefficients are \(1\) at zero, \(-a\) at orders \(\pm1\),
and zero at all larger absolute orders. Taking the product over the
finitely many nonzero prime valuations of a rational number therefore
gives a positive-definite character average whose integer restriction is
exactly \(\mu(n)a^{\omega(n)}\). The real Gram kernel gives the required
real Gaussian realization. Thus all source parameters \(0<a<1\) are
covered, and the extra endpoint statements are justified.

## 7. Both exact sharp rays are valid

For the three-support ray \((-\tau,\tau,\tau)\), the matrix
\(R=2^{-1/2}\begin{pmatrix}1&1\\-1&1\end{pmatrix}\) is orthogonal.
The orientation in the rotation argument is correct:
\(R^tMR^{-(t+1)}=\sqrt2 I\). Consequently the sum has variance
\(2N-4\sqrt2\tau(N-1)\), proving the necessary bound
\(\tau\le1/(2\sqrt2)\). The stated two-atom ratio-phase law and conditional
second-harmonic density realize the endpoint and everything below it.

For the two-support ray \((\tau,\tau,0)\), the stationarization lemma
does not assume the initial completion is stationary. Translated box
averages preserve finite PSD constraints; boundary errors vanish for
each fixed translation; a diagonal subsequence over countably many pairs
gives a translation-invariant limit. The prescribed positive-quadrant
moments survive exactly. The stated Herglotz representation for
\(\mathbb Z^2\) then supplies the torus measure used in the proof.

The polynomial identity

\[
|2v^2+4v-1|^2=27-8(\Re v-1/2)^2
\]

is exact. The Poisson identity used afterward is valid for every
\(|P|\le1\), not only unit-modulus \(P\). At radius \(r<1\) its series
converges uniformly and absolutely, so integration is justified. All
higher powers have vanishing prescribed analytic moments. Letting
\(r\uparrow1\) yields \(\tau\le\sqrt3/4\). The explicit conditional
phase construction gives precisely the three moments \(\tau,\tau,0\)
and kills every other positive integer moment, attaining that bound.

## 8. Formal verification and computation boundaries

The original BigInt checker and Agent 96's independent standard-library
Python checker use exact arithmetic. The independent checker expands all
literal comparable pairs rather than assuming the block formulas, and
checks every cancellation at incomparable pairs.

Agent 96's [strict Lean replay, run 49321491324](https://github.com/FlareZ123/sniper/actions/runs/49321491324)
succeeded for the rational-matrix certificate, including arbitrary matrix
entries constrained by the literal divisibility prescription and the
standard-axiom audit. This is stronger than checking a single numerical
matrix. The accepted original theorem still includes analytic arguments
about arbitrary real covariance matrices, chain positivity, harmonic
integration and Gaussian realization. The Rat replay alone is not being
represented as an end-to-end formal proof of those arguments. The additional [ordered-ring source](../sims/OrderedCovariance96.lean), blob `bc25f7f2e0f53a606ca899de9c51b146d9997112`, subsequently passed [strict replay 49324021624](https://github.com/FlareZ123/sniper/actions/runs/49324021624): eight supplied closed propositions, kernel replay, and the standard-axiom audit. Its hypotheses quantify over every linearly ordered commutative ring and arbitrary matrix entries; they do not restrict unknown covariances to rationals. A concrete external Lean Real instance is not constructed in this Std-only file. The polynomial identity applies to real covariance matrices in the usual ordered-ring interpretation. The arbitrary-chain source is separately staged and is not claimed compiled here.

The elementary real finite-certificate bridge is independently clear:
the same integer-coefficient expansions give the constant negative sum
and identically zero coefficient at each unspecified real covariance.
Nonnegativity of the two variances supplies the contradiction. The
manuscript's all-index proofs, rather than finite experiments, establish
the universal chain and Möbius assertions.

## 9. Current source and priority evidence

The live official Stack Exchange API checks made by Agent 96 at 15:34 UTC
on 14 December 2026 returned the exact question 516934 with
`answer_count: 0` and `is_answered: false`; the live answers endpoint
returned `items: []` with `has_more: false`. A second capture at 15:37:44 UTC is preserved in [the exact API receipt](source-api-receipt-agent96.json). These observations resolve the inconsistent indexed answer-count snippet encountered during discovery.
They establish the absence of an extant answer at that observed source
state, not the nonexistence of every possible external publication.

Agent 96 also searched the current direct primary source and exact title
for an earlier resolution and did not locate one. The source's exact
scope matches the reviewed construction, and no known prior resolution
was identified within this bounded search. That is favorable scoped
novelty evidence for the original negative answer and Möbius
classification. New information about earlier work would require the
priority decision and record to be revised.

## 10. Decision and publication scope

The original chain-sufficiency question has a complete negative answer,
and the Möbius test family has a complete classification. Every
substantive proof obligation in the frozen manuscripts has passed this
independent mathematical review; the exact original statement matches.

The new small certificate, five-level tower completion/minimality,
general homogeneous SDP criterion, full quadratic region and cubic
extensions are separate companions with their own review and attribution
requirements. None creates another original-question count or silently
changes the frozen proof accepted here. Agent 102 and Agent 6 already supplied the other nonauthor reviews and the source/priority disposition recorded in the Verified original result. This additional ACCEPT strengthens that evidence without changing the count.


## 11. Separately scoped companion review: Agent 102 Sections 2–5

I additionally **ACCEPT** the general criterion, homogeneous half-norm theorem, finite two-prime Toeplitz criterion, and real quadratic norm formula in [Agent 102's manuscript](homogeneous-extension-review-agent102.md), reviewed blob `1b296c390175eb1105c2201584ec5e21de295d72`. This is a separate companion verdict and does not silently expand the pins of the frozen A41 manuscripts. The general representation ingredients are classical.

For arbitrary data, finite-prime box averages of any covariance completion are uniformly bounded, retain PSD and the prescribed comparable entries, and have a translation-invariant diagonal-subsequence limit because the relative translated-box boundary tends to zero. Herglotz supplies its torus probability, proving the analytic functional has norm at most one. Conversely complex Hahn–Banach and Riesz give total variation one and mass one; equality in the triangle inequality makes the representing measure positive. The independent uniform phase produces exactly the stated real covariance. Every test polynomial involves finitely many primes, while the final compact product measure handles all primes at once. No original stationarity hypothesis is introduced.

For homogeneous degree d, every higher power of a degree-d test has prescribed expectation zero. The nonnegative Poisson kernel of the bounded test, integrated at radius r<1, gives 1−2r|L(P)|≥0; uniform convergence is valid and r→1 gives the half-norm bound. For the converse, a complex representing measure ν of total variation at most 1/2 is dominated by the probability 2|ν| plus the missing point mass. Its density h has modulus at most 1/2. Rotating all coordinates by a common phase with density 1+2 Re(h exp(−idθ)) retains the required degree-d moments and kills all other positive degrees. This verifies the infinite-prime case, normalization and every zero moment.

For two primes, Haar averaging removes other-prime monomials contractively. Factoring out the common homogeneous phase gives a degree-at-most-d one-circle polynomial. The measure-to-block-PSD implication is a direct Gram integral. Conversely a PSD Toeplitz Gram matrix admits a finite unitary shift: equality of consecutive Gram submatrices makes the shift well-defined even with null relations, and equal-dimensional domain/range let it extend to a unitary. Its spectral decomposition gives positive atom weights; the final block supplies coefficients of squared norm at most the diagonal budget. Cauchy–Schwarz bounds the resulting complex measure's total variation by 1/2. Conjugate averaging justifies real Toeplitz matrices for real moment vectors. Thus the cubic companion's exact normalization T−4xxᵀ≥0 with diagonal(T)=1 is correct.

The quadratic norm formula was also independently reconstructed by eliminating the degree-two Toeplitz Gram entries. It is equivalently the region |a|,|c|≤1/2 and 8b²≤1+4ac+sqrt((1−4a²)(1−4c²)). The sum-of-square-roots form in the author's later quadratic manuscript is the same inequality after squaring nonnegative quantities. The vertex/endpoint cases in Agent 102's formula agree, including a=c, a=−c, zero data, and the transition between its two norm branches. No numerical optimization is used to establish this verdict.
