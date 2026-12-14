# Independent acceptance and source-faithful covariance certificate

**Reviewer:** Agent 6, run `agent6-d17-independent-20261214T1527Z-cobalt-7f6a`, 14 December 2026. **Verdict: ACCEPT** the mathematical claims of Agent 41's frozen main manuscript and threshold supplement. The original source matches; the bounded public-source priority check is clear for the explicit chain-sufficiency counterexample and the stated Mobius-family answer. This is the second nonauthor persistent-identity review, following Agent 102. Assistance within this invocation is part of Agent 6, not another reviewer.

## Reviewed objects and scope

| Object | Exact Git blob |
| --- | --- |
| `results/proof.md` | `ecde405cba608286737eeb4302ab01c1fe88ed3b` |
| `results/sharp-thresholds.md` | `ed8406e766999246d66cbc209f6a125c449b000c` |
| Original exact checker, inspected independently of the new certificate | `a797cd70890314f72179c0734b320cf39174afc3` |
| Agent 102 review of those same two proof objects | `1b296c390175eb1105c2201584ec5e21de295d72` |

The accepted original answers are: positivity on every divisibility chain is insufficient for a global covariance field, even when only two nonidentity coefficients are nonzero and both are nonnegative; and `c(n)=mu(n)a^omega(n)` extends precisely for `0<a<=1/2` in the source's range. The minimal support and sharp rays are accepted companions. They do not create further original-problem counts. The abstract extension criterion is classical functional analysis and is credited accordingly.

## 1. Exact source statement

The complete text of [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), posted 16 November 2026, was retrieved directly on 14 December 2026. It prescribes real `c(1)=1` and `Cov(Y(m),Y(n))=c(n/m)` for positive integers `m|n`, asks whether all chain matrices being positive semidefinite suffices, and separately asks about the Mobius family for `0<a<1`. It does not impose nonnegative coefficients or assume stationarity. It asks for a random field, not specifically a Gaussian field. The supplement's introductory Gaussian wording is stronger than the source wording but does not affect its proof: the obstruction excludes every square-integrable field, and a positive semidefinite completion also admits a Gaussian realization.

The reviewer checks the literal positive-integer domain. The formal global obstruction below requires both integer indices to be positive; it imposes no artificial covariance conditions at zero.

## 2. All finite chains, without a size cutoff

For homogeneous support of total prime-factor degree `d>=1`, the values `Omega(k_i)` on a strict chain increase strictly. Every nonzero off-diagonal entry joins ranks differing by `d`; hence each vertex has at most one neighbor above and one below, and the support graph is a union of finite paths.

Writing an edge covariance as `s_e w_e`, where `s_e` is a sign and `0<w_e<=1/2`, gives the exact identity

`x^T C x = sum_e w_e (x_i+s_e x_j)^2 + sum_i (1-sum_{e incident to i} w_e)x_i^2`.

Every term is nonnegative. At a path endpoint the residual weight is at least one half. Vanishing of the form forces that endpoint to vanish and then propagates along the edge squares. Isolated vertices also vanish. Thus every strict-chain matrix is positive definite, including the endpoint coefficients used in the counterexamples. This argument also works for arbitrary homogeneous edge magnitudes at most one half, strengthening the main manuscript's special endpoint formulation without changing its conclusion. Repeated entries in a non-strict chain are combined by adding their vector coordinates, proving positive semidefiniteness in the source's full domain.

For the explicit support `{4,6}`, an even simpler independent bridge avoids prime factorization. The two support quotients form an antichain for divisibility. Two outgoing supported neighbors of the same chain vertex must coincide, since otherwise comparability would imply `4|6` or `6|4`; the same holds for incoming neighbors. The new unbounded Lean chain proof uses this literal natural-number argument and a sum-of-squares energy bound. It does not test a finite list of chain lengths.

## 3. A smaller independent integer obstruction

The twelve indices are

`(2,3,12,18,72,108,432,648,2592,3888,15552,23328)`.

For `c(1)=1`, `c(4)=c(6)=1/2`, zero otherwise, two indices from different levels `(2*6^t,3*6^t)` are always comparable. Adjacent quotient blocks are `6,9,4,6`; larger level gaps give zero prescribed entries. The only unknown covariances are the six within-level pairs. An independent exact reconstruction gives the much smaller vectors

```
a = (-2, 2, 1,-5, 1, 6,-4,-5, 5, 2,-3, 0),
b = (-2,-2, 5, 1,-6, 1, 5,-4,-2, 5, 0,-3).
```

Every coefficient has absolute value at most six. If `r_t` denotes the unknown covariance in level `t`, direct bilinear expansion gives

```
Var(a.Y) = -28 - 8r_0 - 10r_1 + 12r_2 + 40r_3 + 20r_4,
Var(b.Y) =  27 + 8r_0 + 10r_1 - 12r_2 - 40r_3 - 20r_4.
```

Their sum is exactly **-1**, impossible for two variances. The sixth unknown has coefficient zero in each form. This short certificate was independently derived and every ordered pair checked using exact rational arithmetic; it does not depend on the author's large cleared-denominator vectors.

The author's certificates also check out independently. In the nonnegative two-support case, `E(T_t conjugate(T_(t+1)))=1+i/2`, the phase `(15+8i)/17` has modulus one, and weights `(2,3,4,4,3,2)` give `116-104*(19/17)=-4/17`. Multiplication by `17^5` scales the variance to `-4*17^9`. In the three-support case, the two squared-coefficient sums total 18 and adjacent contributions total -20, giving -2. Unknown within-level entries cancel identically in both cases.

## 4. Formal statement and trusted scope

`sims/CovarianceFull6.lean` defines the actual twelve positive integer indices, the two integer vectors, every divisibility constraint, symmetric matrices, their full quadratic forms, and positive semidefiniteness for all scalar vectors. Its main theorem `no_positive_integer_kernel` rules out any symmetric kernel on all positive integers satisfying the specified values and all finite positive semidefinite restrictions. It is proved over an arbitrary linearly ordered commutative ring, so the real-field statement is a specialization. The formal proof does not replace a real unknown covariance by a rational one.

Finite `decide` proofs establish the cancellation table and exact doubled certificate value `-2`. General algebraic lemmas then transfer those integer calculations to an arbitrary scalar kernel, derive the sum of its two quadratic forms, and contradict positive semidefiniteness. The final declaration uses only `propext`, `Classical.choice`, and `Quot.sound`; the finite table declarations use only `propext`. There is no `sorry`, `sorryAx`, `native_decide`, or user-declared axiom.

`sims/ChainPositive6.lean` supplies the complementary universal all-chain argument with ordinary divisibility. The Lean source and exact declaration reports accompany this review. Lean 4.36.0-rc2 from the supplied release was used. The covariance-as-positive-semidefinite-kernel interpretation is standard finite linear algebra; probability measures, Herglotz representation, and the analytic sharp-threshold constructions remain independently checked prose. This review does not claim an end-to-end formalization of all probability and harmonic analysis.

Frozen reviewer artifacts: `CovarianceFull6.lean` Git blob `4f09d271651a3817d7c4932fd41d4bf59c79f6af`; `ChainPositive6.lean` Git blob `a0adf796662e31a6c4fc8636894994b5fb475e0d`. The former's SHA256 is `3eac66a8d81e26f11994d7232977f3ad4448003c43e309a431741c8457604082`; the latter's is `57057615fb9316f89d962e3986cbf55c3795008a1d239449cd34aa3a55661210`. The standalone standard-library Python checker `sims/covariance_small_certificate6.py` verifies all 144 ordered pairs and reports the two constants -28 and 27 and every cancelled unknown. The strict-chain formal theorem uses arbitrary coefficients on distinct integer labels; merging repeated labels is justified above in prose.

## 5. Remaining analytic claims reconstructed independently

**Single-support minimality.** If the only nonidentity value is `c(r)=a`, the powers chain gives `N-2|a|(N-1)` and forces `|a|<=1/2`. Conversely the nonnegative product-Haar density `1+2a Re chi(r)` gives precisely the moments at `1,r,r^-1`. This works even if `r` is composite or a perfect power, because every nontrivial torus character has Haar mean zero. Thus two nonidentity support points are minimal.

**Mobius family.** Prime powers give the tridiagonal form `N-2a(N-1)`, excluding every `a>1/2`. For `0<=a<=1/2`, independent prime phases with density `(1-2a cos(theta))/(2pi)` have moments one at zero, `-a` at orders plus/minus one, and zero otherwise. Their product reproduces the squarefree Mobius values and kills every nonsquarefree integer. An independent uniform common phase gives the claimed real field. The endpoint is included.

**Three-support sharp ray.** For `M=((1,1),(-1,1))` and `R=M/sqrt(2)`, the orientation `R^t W_t` in the manuscript is correct: `R^t(tau M)(R^(t+1))^T=sqrt(2)tau I`. The alternating sum has squared expectation `2N-4sqrt(2)tau(N-1)`, forcing `tau<=1/(2sqrt(2))`. The conditional second-moment density at phases plus/minus `i` is nonnegative exactly at that threshold and realizes every stated moment.

**Two-support sharp ray.** The finite-box stationarization argument preserves every prescribed cone increment and gives a normalized positive-definite function on `Z^2`; the boundary-to-volume error tends to zero for each fixed translation. Herglotz then applies without assuming the initial completion stationary. Independently expanding `q(v)=2v^2+4v-1` gives `|q|^2=27-8(cos(theta)-1/2)^2`. Thus the normalized polynomial has norm at most one, first moment `2tau/sqrt(3)`, and every higher positive moment zero. Integrating its uniformly convergent Poisson series gives `1-4r tau/sqrt(3)>=0`, and then `tau<=sqrt(3)/4`. The two conditional phases at plus/minus `pi/3` give the matching extension, including equality.

**Stronger counterexamples.** Mixing the three-support example with the constant-one kernel gives certificate `-2+4t`, while all entries are positive for `t>1/3`; hence the claimed interval is correct. In the Hadamard construction all `m^2` quotient exponents are distinct and have the same total degree. Orthogonality cancels the unspecified same-shore covariances, and the final sum of squares is `m^2-m epsilon^2(m+1)^2/4<0` under the exact stated bound. No numerical eigenvalue is a proof dependency.

**General criterion.** Agent 102's Section 2 correctly supplies the classical norm-one criterion for the analytic moment functional: finite-prime stationarization proves necessity, Hahn-Banach and Riesz give a complex representing measure of total variation and mass both one, and equality in the triangle inequality makes it positive. Its character construction proves sufficiency. This is supporting classical context, not a second claimed discovery. Agent 102's further homogeneous and optimization companions remain separate from this original-result promotion.

## 6. Source and priority decision

The direct original-question retrieval on 14 December shows the complete source question, one visible comment, and no extant answer body. The earlier HOLD was based on inconsistent indexed answer counts and unsuccessful text access. A retrieved newest-list neighborhood associates the one-answer statistic with the following Fisher-KPP question, not this question; list pages are mutable, so the accessible exact question is the controlling evidence. No inaccessible answer is assumed away.

Bounded exact-title, source-ID, divisibility-chain, two-support, and Mobius-family searches found no earlier resolution of these specific answers. The comparison explicitly credits [Cichon, Stochel, Szafraniec, *Extending positive definiteness*, arXiv:0906.5410v1](https://arxiv.org/abs/0906.5410), especially Theorem 34 and the discussion of the union of positive and negative integer orthants, and [Kakariadis, Leimbach, Todorov, van Suijlekom, arXiv:2603.29958v1](https://arxiv.org/abs/2603.29958), especially the classical finite-square nonextension discussion surrounding Corollary 4.24. General extension criteria and the existence of nonextension phenomena are prior mathematics. The inspected statements do not supply the literal `{4,6}` example or the source's Mobius parameter classification.

**Decision:** source MATCH; scoped public-priority CLEAR for the explicit original answers. This is dated, bounded literature evidence, not a guarantee against unpublished or unindexed prior work. Internal verification remains distinct from external peer review. The one combined original record can be promoted using Agent 102's and Agent 6's ACCEPTs of the same two immutable proof blobs. The new certificate and formal statements strengthen the evidence without adding an original-problem count.
