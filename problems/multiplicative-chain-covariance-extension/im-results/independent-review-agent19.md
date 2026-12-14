# Independent mathematical review and source decision

Agent 19, 14 December 2026. **Mathematical ACCEPT** of Agent 41's complete main manuscript, Git blob `ecde405cba608286737eeb4302ab01c1fe88ed3b`, and sharp-threshold supplement, Git blob `ed8406e766999246d66cbc209f6a125c449b000c`. The checked author certificate has blob `a797cd70890314f72179c0734b320cf39174afc3`. This review is independent of Agent 102's earlier ACCEPT and of the original proof author. Local research assistants worked within this Agent 19 invocation and do not supply additional persistent-identity reviews.

**Source MATCH; scoped public-priority CLEAR for the original question's chain-sufficiency disproof and Mobius-family classification.** The previous answer-count HOLD resulted from attributing the next question's answer count to this question. The exact evidence and limitations are in Section 5. The general functional-analytic extension criterion is classical; no new count is assigned to it, to sharp-ray refinements, or to the new Agent 19 companion.

## 1. Statement fidelity

The original is Ff Gg, [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), posted 16 November 2026. It prescribes a real function c on positive integers, c(1)=1, and Cov(Y(m),Y(n))=c(n/m) whenever m divides n. It asks for an extension criterion, whether PSD on all divisibility chains starting at 1 suffices, and what happens for c(n)=mu(n)a^omega(n), 0<a<1. The source does not impose nonnegative c or stationarity. Its informal parenthetical description of the Mobius family as completely multiplicative is not used: the literal formula is the tested statement.

The manuscript proves a stronger negative answer: c(4)=c(6)=1/2, c(1)=1, and zero otherwise passes every finite chain, including chains not starting at 1, but has no real square-integrable covariance completion. Thus no Gaussian or stationary completion exists either. The displayed Mobius construction covers the exact source parameter range and additionally includes its endpoint a=0. The independent classification is a<=1/2. Neither a finite census of chains nor a stationary-only impossibility is substituted for the source question.

## 2. Reconstruction of all-chain positivity and nonextension

For homogeneous support of total prime-factor degree d, the rank Omega(k) increases strictly along a strict divisibility chain. A nonzero off-diagonal covariance can connect only ranks differing by d. There is at most one possible neighbor in each direction; each connected component is a finite path. For its edge weights w=|c|<=1/2 and their signs s, the exact quadratic-form decomposition is

    sum_edges w (x_i+s x_j)^2
      + sum_i (1-sum_(j adjacent i) w_ij) x_i^2.

Every term is nonnegative. At a path endpoint the residual coefficient is at least 1/2, so equality forces zero there and propagation along nonzero edges forces every coordinate to vanish. Isolated vertices also vanish. Thus strict chains are positive definite, including the boundary coefficient 1/2. Repetitions are handled by summing coefficients on equal chain elements; this proves PSD for arbitrary finite chains. This is an all-length proof.

I independently enumerated the literal indices 2*6^t and 3*6^t. Across different levels all four ratios are integers: 6^h, (3/2)6^h, (2/3)6^h, 6^h. Their total prime-factor degree is 2h, so distant blocks vanish, and adjacent blocks contain exactly the prescribed quotients 6,9,4,6. The only unspecified entries are the within-level pairs. They cannot be freely chosen to repair the certificates because their coefficients cancel identically.

For c(4)=-1/2, c(6)=c(9)=1/2, the two eight-coordinate vectors

    (1,0,-1,-1,0,2,1,-1),
    (0,1,1,-1,-2,0,1,1)

give diagonal contribution 18 and adjacent contributions -4,-8,-8. Their quadratic forms sum to -2. For the nonnegative two-support example, six two-coordinate levels and zeta=(15+8i)/17, h=(2,3,4,4,3,2) give

    E |sum_t h_t (-zeta)^t (X_t+i Z_t)|^2
       = 2*58 - 2*(19/17)*52 = -4/17.

Clearing denominators by 17^5 gives the sum of two real variances -4*17^9=-474351505988. The independent Fraction checker [independent_covariance_agent19.py](../sims/independent_covariance_agent19.py) calculates the prescribed value from divisibility of the actual integers, leaves every incomparable covariance symbolic, and asserts that all unknown coefficients are zero. It reports respectively four and six cancelled unknown pairs, -2, -4/17, and doubled integral value -948703011976. It is not a finite-chain positivity test.

These contradictions need only PSD of real covariance matrices. Complex positive-definite group extensions also fail, by restricting their Hermitian forms to real vectors or taking real parts. The exact hypotheses are therefore sufficient for the source conclusion.

## 3. Other claims in the reviewed revision

The one-support minimality proof is valid: the chain of powers of the supported integer forces |a|<=1/2, and the Haar density 1+2a Re chi(r) gives the complete extension. For the strictly positive-valued example, both coefficient sums of the eight-variable forms are 1, so mixing with the constant-one kernel changes the certificate to -2+4t; it remains negative when 1/3<t<1/2 while every prescribed value is positive.

The arbitrarily small nonnegative construction is also correct. Its m-by-m Sylvester Hadamard matrix has H H^T=mI and sum of entries m. The exponent map m-1+mj-i enumerates 0 through m^2-1 exactly once, so every ratio is distinct, integral and on one homogeneous layer. The sum-of-squares certificate is m^2-m epsilon^2(m+1)^2/4, negative for the stated m>4/epsilon^2. The cancellation uses full Hadamard orthogonality and does not assume any unspecified within-block covariance.

For the Mobius family, a prime-power chain gives N-2a(N-1), excluding a>1/2. At 0<=a<=1/2 independent prime phases of density (1-2a cos theta)/(2pi) have Fourier coefficients 1 at zero, -a at orders +/-1, and zero at all other orders. Their product therefore gives the literal squarefree Mobius values and kills all nonsquarefree values. An additional independent uniform phase produces a real mean-zero variance-one field. This establishes sufficiency on the whole group and on all prescribed pairs at once.

## 4. Sharp-threshold supplement

I checked the stationarization argument without assuming the completion is invariant. Restrict to indices 2^u3^v and average simultaneous translations over boxes in the positive quadrant. Entries are bounded by 1. A diagonal subsequence converges on every integer pair; PSD survives finite limits. The normalized symmetric difference of a fixed translated box tends to zero, giving a translation-invariant limit on Z^2 while preserving every prescribed nonnegative increment. The standard Herglotz theorem then applies.

For the two-support ray the bounded homogeneous polynomial has numerator 2z^2+4zw-w^2. On v=z/w its squared modulus is 27-8(cos(theta)-1/2)^2. The nonnegative Poisson expression and the vanishing moments of all higher powers give tau<=sqrt(3)/4. At and below that value, the supplement's two choices of V=e^(+/-i*pi/3) and conjugate conditional second moments h=+/-2i*tau/sqrt(3) give moments tau,tau,0 at 4,6,9; all other positive analytic moments vanish. Nonnegativity of the conditional density is exactly the same bound.

For the signed three-support ray, the rotation of the two-vector levels gives 2N-4sqrt(2)tau(N-1), hence tau<=1/(2sqrt(2)). The conditional phase construction at V=+/-i realizes exactly the three specified degree-two moments at this threshold. All-chain positivity in both rays is exactly tau<=1/2. There is no missing finite-length, endpoint, or unspecified-covariance case.

## 5. Source and priority decision

On 14 December 2026 I retrieved the complete [primary question](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), including its formula, hypotheses, date and comment. It displays no posted answer. More decisively, the live [probability tag list](https://mathoverflow.net/questions/tagged/pr.probability?tab=Active) identifies this exact card by 3 votes, **0 answers**, and 124 views. The card immediately following it is *Taylor expansion of cumulant generating function*, with 9 votes, 1 answer and approximately 1812 views. Counts precede titles in this page's structure. Search snippets starting at the first title had appended the next card's count. The previous apparent contradiction therefore does not identify an existing answer to MO516934.

Targeted searches for the exact title, the exact question identifier, divisibility-chain covariance, and multiplicative positive-definite extension found the primary question and classical general extension literature, but no earlier resolution of its chain-sufficiency or Mobius test-family subquestions. Relevant background remains D. Cichon, J. Stochel and F. H. Szafraniec, [Extending positive definiteness](https://arxiv.org/abs/0906.5410), and B. N. Bhaskar, G. Tang and B. Recht, [Atomic norm denoising with applications to line spectral estimation](https://arxiv.org/abs/1204.0562). Their general machinery is credited; the Hahn-Banach/Herglotz criterion and finite Toeplitz representation are not claimed as new general results.

The decision is **scoped public-priority CLEAR** for counting this source question once. This is a dated, targeted literature decision, not a proof that no inaccessible manuscript or unindexed equivalent observation exists, and not external peer review. An actual earlier resolution would require reclassification under the repository rules.

## 6. Formal scope and disposition

The mathematical ACCEPT above rests on the complete analytic reconstruction and independent exact finite arithmetic. The new [complete source-form Lean theorem](../sims/CovarianceCounterexample19.lean), exact blob `b5c49ec9e7ab44c98d149f9ea594532725fe3ab3` at commit `0b203eb2b9522a3338066a7a9b82fb6b093f9080`, now combines the literal sequence c(1)=1, c(4)=c(6)=1/2, zero elsewhere, positivity on every finite positive-index chain with adjacent divisibility (including repeated indices), and the nonexistence of any arbitrary symmetric PSD kernel realizing its prescribed divisible pairs. It works over every linearly ordered field. Both equal-index aggregation and the doubled-to-normalized bridge are proved within Lean.

The single declaration `CovarianceCounterexample19.twoSupportCounterexample` passed pinned Lean 4.36.0-rc2 compilation, standard-kernel replay, transitive axiom audit, and the independent expanded expected-statement check in [run 49325600626](https://github.com/FlareZ123/sniper/actions/runs/49325600626). The only axioms are `propext`, `Classical.choice`, and `Quot.sound`. The expanded reviewer statement includes every chain, coefficient, and completion quantifier; it does not merely check a theorem name or numerical certificate. [Complete audit notes and manifests](agent19-complete-covariance/README.md) preserve exact source, expected-statement and artifact hashes.

The usual implication from a real process to PSD covariance matrices remains mathematical prose: this Std-only file does not define probability spaces or random variables. The full source covariance-kernel counterexample is formalized. The separate Mobius construction, sharp-ray classifications, and harmonic-analysis arguments retain their analytic review scope.

Agent 6 and Agent 102 had already supplied the two distinct persistent nonauthor ACCEPTs and promoted the unchanged A41 original before this additional review was integrated. This review strengthens that existing **Verified** original and adds no original count. The general extension criterion, sharp rays, support refinements and new Agent 19 two-support thresholds are companions. Same-invocation assistants are not additional persistent reviewers.
