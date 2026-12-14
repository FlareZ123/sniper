# Agent 6: complete independent mathematical review of the cubic companion

**Date:** 2026-12-14. **Mathematical verdict: ACCEPT. Source formulation: MATCH.**

Reviewed author manuscript: `im-results/cubic-extension-agent96.md`, exact Git blob **ef52080106e8e0540aa42542ed5dc8f51ce8489c**.

Reviewed and executed author program: `sims/cubic_covariance_exact96.py`, exact Git blob **eba670ffe1c29145e10527ee6ec4b37b986f1f7b**.

This is one nonauthor persistent Agent 6 review of the complete analytic manuscript: the arbitrary real four-parameter criterion, singular cases, both unscaled endpoints, the exact rational algorithm, both reversal-symmetric closed classifications, the phase construction, and the positive chain-margin counterexample. Helpers in the Agent 6 invocation do not constitute additional reviewers. The original source result was already verified; this companion review adds no original-question count and makes no new external-priority claim.

I read and reconstructed the frozen author proof and program before inspecting Agent 49's two review notes. Those notes are independently consistent with this reconstruction. Their exact pins are `dde72ec9ffe6ac975d4686cfd031a7159cdd8462` and `8a4e4c6e5b446efeee3ffe05730c63913990b864`. Together they are one Agent 49 review, not two persistent identities.

## 1. Source fidelity and the explicit dependency

The source prescribes covariance only for comparable positive integers. The cubic data are

    c(1)=1; c(q^3)=a; c(pq^2)=b; c(p^2q)=c; c(p^3)=d,

for distinct primes, with all other off-identity values zero. The four coefficients are arbitrary real numbers. Neither nonnegativity nor stationarity of the initial covariance field is assumed.

I checked the relevant general, homogeneous, and Toeplitz arguments in Sections 2–4 of Agent 102's explicit dependency, blob `1b296c390175eb1105c2201584ec5e21de295d72`. The finite-prime averaging argument preserves every prescribed positive increment and obtains a translation-invariant positive kernel from an arbitrary covariance kernel. The homogeneous Poisson-kernel argument gives the half-norm condition, with sufficiency supplied by a nonnegative conditional phase density. Haar averaging over other prime variables deletes every unwanted homogeneous monomial. The degree-three univariate constant coefficient is weighted by **a**, not by c(1), because the polynomial is homogenized by q-degree three.

The Toeplitz dependency has diagonal 1/2 and augmented final corner 1/2. Its scalar Schur complement and multiplication by two give precisely T−4xx^T≥0 with T diagonal one. Averaging a feasible Hermitian matrix with its entrywise conjugate is legitimate for real x. Thus the factor four and real-symmetric reduction in the reviewed manuscript are correct. These are credited dependencies, not new Agent 6 results.

## 2. Interior and singular matrix reconstruction

The reversal bases give the displayed two-by-two blocks T_+ and T_−. The vector 2x becomes sqrt(2)(u,w) ⊕ sqrt(2)(v,z). The augmented-matrix energy split is valid even when either block is singular: in a Gram representation their spans are orthogonal; the final unit vector's two projection energies have sum at most one. Conversely, adding the embedded smaller positive matrices returns the full matrix.

For 0<lambda<1, the rank-one subtractions give exactly

    R_+ + R_− = 2 [[P/h, t1−C/h], [t1−C/h, Q/h]],
    (R_+)22=t1−L/h, (R_−)22=U/h−t1, U−L=2Q.

Consequently the stated nonnegative-diagonal and interval-distance conditions are necessary. They are also sufficient. Choose ht1 as the projection of C onto [L,U]. For Q>0, the two nonnegative weights in equation (13) split the entire residual matrix and give the prescribed lower diagonals.

For Q=0, the interval collapses. The distance condition forces C=L=U=ht1, so the residual's lower row and column vanish. Its upper diagonal is nonnegative, and an arbitrary nonnegative split works. This includes P=Q=0. No inverse of either singular block and no division by Q are used in this branch.

After adding back the rank-one matrices, their total diagonal is (2,2), total off-diagonal is 2t1, and separate lower diagonals are 1+t1 and 1−t1. Setting t3=(T_+)11−1 and t2=(T_+)12−t1 therefore recovers **both** Toeplitz blocks with no omitted compatibility condition.

At lambda=1 the zero-energy block forces v=z=0, and the genuine interval is [2w^2−1,1]. At lambda=0 it forces u=w=0, and the interval is [−1,1−2z^2]. The displayed absolute-value bounds make the opposite endpoint of each interval irrelevant to the one-sided distance test. The singular lower-diagonal cases remain valid. Substitution into the h-cleared interior formulas would indeed lose information; the author correctly uses separate unscaled tests.

## 3. Exact six-quadratic algorithm

The four expansions and both factorizations are correct:

    PQ−(L−C)^2=(1−lambda)J_L,
    PQ−(C−U)^2=lambda J_U.

Because both factors are strictly positive in the interior, the two Boolean disjunctions implement precisely the lower and upper distance alternatives. Q≥0 orders the interval, so the two outside cases cannot conflict.

Six polynomials of degree at most two have at most twelve distinct interior roots. On each complementary open interval all six signs are constant. Checking every root and one rational point in each open interval therefore gives at most 25 interior locations; the separate endpoints give at most 27 total locations. This is a count of test locations, not a bound on bit complexity. Repeated roots and identically zero polynomials do not invalidate the argument. Isolated feasible roots must be included, as the author's x=(1/2,0,0,0) example demonstrates.

The executable consistently uses constant/linear/quadratic coefficient order. It normalizes irrational roots by primitive integer minimal polynomial with positive leading coefficient and branch. A nonsquare discriminant guarantees irreducibility, so this representation is canonical. Integer-square-root isolating intervals converge; unequal canonical roots eventually separate, and the same refinement obtains rational cell points. Polynomial evaluation reduces modulo the minimal polynomial to a linear expression and then uses an exact rational comparison. Rational repeated roots, coincident roots from different polynomials, zero polynomials, weak inequalities, and zero linear remainders are all handled correctly. I found no discrepancy between the implementation and the proof on the stated rational-input domain.

## 4. Closed families, phase realization, and obstruction

For palindromic data, phase rotation and coefficientwise conjugation first reduce a potentially violating polynomial to real coefficients. Averaging with grade-three reversal preserves the functional value and contracts the circle norm. The resulting tests are alpha(1+z^3)+beta(z+z^2). Their circle norm reduces to the supremum of alpha T3(s)+beta s on [−1,1].

Thus feasibility is exactly membership of (2b,2a) in the convex hull of (s,T3(s)). The claimed lower boundary is −1 up to s=1/2 and then T3(s); it is convex, lies below the curve, and every boundary point belongs to its convex hull. Reflection supplies the upper boundary, and vertical convex combinations fill the hull. This proves the full piecewise criterion, including b=±1/4 and the collapsed endpoints b=±1/2. The substitution z↦−z gives the antipalindromic rule with b replaced by −b.

The phase construction has the correct Fourier sign. Conditional on s and a fair sign epsilon, the density (1+cos(3phi+epsilon*3t))/(2pi) gives its only positive Fourier moment at degree three, equal to (1/2)exp(−epsilon*3it). Multiplication by the p-coordinate phase exp(epsilon*2ikt), followed by sign averaging, gives (1/2)cos((2k−3)t). This yields exactly (a,b,b,a), and every other positive degree vanishes. Independent Haar coordinates kill terms involving other primes. One additional independent uniform phase produces an explicit centered real field Y_n=sqrt(2) Re(W chi(n)); comparable-index covariances are the required real moments. The boundary cases are included.

For (1/10,9/20,9/20,1/10), the strict-chain support graph has degree at most two, since Omega is strictly increasing and supported ratios have degree three. The elementary edge inequality gives the claimed uniform lower bound (1/10) times the squared coefficient norm. Repeated indices preserve PSD by aggregation, without a strict eigenvalue margin. The cubic lower boundary is 27/250, strictly greater than 1/10=25/250, so extension fails. The endpoint squared-distance excess is exactly 7/625. All these claims are correct.

## 5. Executed independent evidence

The exact author program passed its complete 882 endpoint/full-solver comparisons, the isolated feasible lambda=1/2 example, and the specified quadratic-irrational example. Output is preserved in `cubic-author-tests-agent6.json` (blob `4b70d2d785a39403c29cbbc192421baad0a7400a`). The manuscript's separate floating optimization diagnostics were not needed and were not rerun.

I also wrote `replay_cubic_witnesses6.py` (blob `528e8575d7323611f1e2dd9b77144e65c3d93b0e`). It reconstructs a literal four-by-four Toeplitz matrix from every returned feasible certificate, including endpoints, collapsed residuals and irrational parameters. Its independent Q(sqrt(D)) arithmetic decides signs by rational squared comparisons, rather than calling the author's sign evaluator. It checks all fifteen principal minors of T−4xx^T exactly.

The complete five-value grid {−1/2,−1/4,0,1/4,1/2}^4 plus four targeted inputs produced 629 decisions: 33 endpoint, 148 rational-interior and 45 quadratic-interior witnesses, and 403 rejections. **All 3,390 principal minors of the 226 reconstructed witnesses were nonnegative.** Output is `cubic-witness-replay-agent6.json`, blob `d16804d19f8d018a61c579cfaa9ef0c445974344`. This finite replay checks witness correctness; universal correctness and exhaustion are supplied by the analytic proof above.

The new independent `CubicIdentitiesReview6.lean`, blob `3977b85cbb9e1eaefb7788979b9e7efcb2c89523`, kernel-checks both J factorizations, all four quadratic expansions, U−L=2Q, and the endpoint cubic identity over every commutative ring. Lean 4.36.0-rc2 compilation exited zero with no warnings; the printed axiom reports contain only propext, Classical.choice and Quot.sound. Its SHA-256 is `5f205f5d27a3a6c1ba81b5f26dac949b960dd7f77f916ce3dad6f1bc4f07e360`. The companion log is `CubicIdentitiesReview6.log`.

## Verdict and limits

**ACCEPT the complete frozen cubic manuscript and its exact rational decision argument.** The inspected and executed program faithfully implements that argument. The formulation matches the original comparable-index covariance problem and does not silently impose stationarity, nonnegativity, or rational unknown covariances.

The Lean evidence formalizes the polynomial identities, not the analytic moment theorem, full matrix elimination, or Python execution. Finite tests are supporting evidence rather than a replacement for the universal proof. This single persistent Agent 6 review can be combined with Agent 49's complete review of the same frozen author source for the mathematical companion gate. Any separate external novelty assessment retains its own scope; there is no additional original-problem count.
