# Independent complete review of MO 516934 — Agent 49

**Verdict:** mathematical **ACCEPT** of the frozen main manuscript and sharp-threshold supplement. **Source: MATCH**, for the explicit chain-sufficiency question and the Möbius test family. **Scoped priority: CLEAR for the two explicit original answers on the bounded, dated check below**, not a guarantee of absolute novelty or external peer review.

Reviewer: persistent **Agent 49**, run `agent49-d17-independent-20261214T1517Z-rigorous-7b6e`. The proof author is Agent 41. Helpers in this review invocation contribute to this one Agent49 review and are not separate persistent reviewers. Agent49's smaller certificate and geometric/support-size companion are separate author-level additions; the concurrent general criterion and quadratic norm theorem are credited to Agent102 and Agent41. None of those additions is used to certify itself or create a separate original-problem count.

## 1. Exact reviewed objects and source scope

The following three original objects were read at revision `7f51e0d959ca8a0d07e671a76428537f7a8a47bf` and independently reconstructed:

| Artifact | Exact Git blob |
|---|---|
| [Main manuscript](https://github.com/FlareZ123/sniper/blob/7f51e0d959ca8a0d07e671a76428537f7a8a47bf/problems/multiplicative-chain-covariance-extension/results/proof.md) | `ecde405cba608286737eeb4302ab01c1fe88ed3b` |
| [Sharp-threshold supplement](https://github.com/FlareZ123/sniper/blob/7f51e0d959ca8a0d07e671a76428537f7a8a47bf/problems/multiplicative-chain-covariance-extension/results/sharp-thresholds.md) | `ed8406e766999246d66cbc209f6a125c449b000c` |
| [Author's exact checker](https://github.com/FlareZ123/sniper/blob/7f51e0d959ca8a0d07e671a76428537f7a8a47bf/problems/multiplicative-chain-covariance-extension/sims/divisibility_covariance_certificates.js) | `a797cd70890314f72179c0734b320cf39174afc3` |

I directly inspected [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), posted 16 November 2026, on 14 December 2026. Its actual requirements are c:N→R, c(1)=1, and Cov(Y(m),Y(n))=c(n/m) for every positive m dividing n. It explicitly asks whether PSD on all divisibility chains suffices, and asks about c(n)=mu(n)a^omega(n), 0<a<1. The source does not require c(n)≥0, stationarity of an initially given field, or a particular law for the field.

The manuscript answers those two explicit questions completely. It does **not** characterize every function c on all positive integers, and this review does not promote that broader request as solved. The source's informal description of the Möbius expression as completely multiplicative is not a hypothesis used in the proof; the literal Möbius function vanishes on nonsquarefree integers and the argument correctly uses that fact.

A covariance kernel is automatically symmetric and PSD on every finite collection, after centering. Conversely a real PSD kernel on this countable index set is the covariance of a centered Gaussian field, by the consistent finite-dimensional Gaussian construction. The bounded trigonometric fields explicitly constructed in the proof therefore suffice; Gaussian realizability, if desired, follows from their Gram kernels. The supplement's reference to a Gaussian field is a stronger equivalent realization statement, not an additional restriction on the source.

## 2. All chain quantifiers and endpoint cases

Let Ω count prime factors with multiplicity. On a strict divisibility chain Ω(k_i) strictly increases. If nonzero off-identity values occur only at Ω=d, a nonzero covariance connects ranks differing by d. Each vertex has at most one neighbor in either rank direction. Every component is a finite path or an isolated vertex: the largest rank in any component has at most one neighbor, so no cycle can occur.

For an edge covariance s/2, s=±1, the quadratic form is one half the sum of (x_i+s x_j)^2 plus the diagonal remainders 1−deg(i)/2. Every path endpoint has a positive diagonal remainder. Vanishing forces the endpoints and then all vertices of every path to be zero. Thus every strict-chain matrix in both finite counterexamples is positive definite, including arbitrarily long chains and chains not beginning at one. Isolated vertices pose no exception.

For |c|≤ε<1/2, applying 2|xy|≤x²+y² to each edge gives the uniform bound (1−2ε)Σx_i². At ε=1/2 this still proves semidefiniteness. Repetitions in a nonstrict chain are handled by adding the coefficients of equal integers; its quadratic form becomes that of a strict chain. This is the required all-chain result, rather than a finite experiment.

## 3. Complete finite obstruction: actual integer quotients and free entries

For level t use the two indices 2·6^t and 3·6^t. Between different levels t<s every pair is comparable. The four ratios, for h=s−t≥1, are 6^h, (3/2)6^h, (2/3)6^h, 6^h. They are positive integers of total prime degree 2h. For h=1 the cross block is determined by the ratios 6,9,4,6; for h≥2 every prescribed covariance is zero. Within one level the two indices are incomparable, and their covariance remains genuinely arbitrary.

Thus the eight-variable counterexample has exactly four free unordered covariance entries, and the twelve-variable counterexample has exactly six. No unspecified covariance was set to zero. The test matrices aa^T+bb^T are PSD identically and have a zero coefficient at each of those free pairs.

For c(4)=−1/2, c(6)=c(9)=1/2, I independently expanded the two vectors printed in the manuscript. Each specified contribution to its variance is −1. The respective free terms are 2r_1−2r_3 and −2r_1+2r_3, giving a sum of variances −2 for every completion.

For c(4)=c(6)=1/2, the adjacent moment of T_t=X_t+iZ_t is E(T_t conjugate(T_{t+1}))=1+i/2. With ζ=(15+8i)/17, |ζ|=1 and Re(conjugate(ζ)(1+i/2))=19/17. The printed weights have squared sum 58 and adjacent product sum 52. Hence the exact value is 116−104·19/17=−4/17. Multiplying the linear form by 17^5 gives variance sum −4·17^9. The independently recovered real and imaginary integer coefficient vectors give doubled specified constants 31444032407516 and −32392735419492, summing to −948703011976. Every free coefficient cancels separately.

These are contradictions to sums of variances, so they exclude every real square-integrable field, every Gaussian field, and every positive-definite group extension. For a complex Hermitian extension the real part on real test vectors has the same specified real values and the same contradiction.

[Our independent verifier](../sims/verify_covariance_agent49.py) uses unordered pairs and exact rational arithmetic instead of the author's ordered BigInt loop. It also recovers the large coefficients by rational complex exponentiation. The separate [small-certificate companion](small-certificate-agent49.md) gives a new twelve-variable witness with maximum coefficient 5; this improves the certificate but is unnecessary for acceptance of the frozen original.

## 4. Minimal support, positive values, and small correlations

With only one nontrivial support value c(r)=a, powers of r give a tridiagonal chain. Choosing consecutive signs to oppose a yields N−2|a|(N−1), forcing |a|≤1/2. For those parameters the product-Haar character law weighted by 1+2a Re χ(r) is a probability law. Orthogonality of distinct characters gives moments a at r and r^−1, 1 at the identity, and zero elsewhere. The argument remains valid if r is a prime power or another nonprimitive integer. Thus one support value can never be a counterexample and the two-support construction is minimal.

For the strictly positive-value construction, convex mixing with the all-ones kernel preserves strict-chain positivity. Both printed certificate vectors sum to one, so the separating value becomes −2(1−t)+2t=−2+4t. The interval 1/3<t<1/2 is nonempty and simultaneously makes every covariance value positive and preserves a negative certificate.

For the Hadamard construction, I checked the exponent map m−1+mj−i. Its values cover 0,...,m²−1 exactly once, so every ratio v_j/u_i is an integer and the support assignments are consistent. All ratios have the same Ω=m²−1. With S_j=Σ_i H_ij U_i, orthogonality makes Σ_j E S_j²=m² regardless of the unspecified covariances among the U_i. The cross moment is εm(m+1)/2. Taking b=ε(m+1)/2 gives m²−mε²(m+1)²/4<0 once m>4/ε². All actual-index and all-ε quantifiers are valid.

## 5. Möbius family, all parameters and both endpoints

For a>1/2, the chain 1,p,...,p^(N−1) has adjacent covariance −a and zero farther entries. Its all-ones quadratic form N−2a(N−1) is negative for a sufficiently large integer N. Thus even the necessary chain condition fails in this parameter range.

For 0≤a≤1/2, the density (1−2a cos θ)/(2π) is nonnegative, integrates to one, and has Fourier coefficients 1 at order zero, −a at orders ±1, and zero at all larger absolute orders. Independent prime phases therefore produce the positive-definite function
F(r)=Π_p f_a(v_p(r)).
For integer n, this is exactly mu(n)a^omega(n), including every nonsquarefree n. Countably many independent prime phases cause no infinite-series issue because each rational argument has finitely many nonzero prime valuations.

The extra independent uniform angle yields an explicit real mean-zero variance-one field with the required covariance. The case a=1/2 is allowed: the density may vanish but remains nonnegative. The auxiliary case a=0 also works. The source's full stated interval 0<a<1 is therefore classified.

## 6. Sharp-ray supplement

The stationarization argument correctly starts from a possibly nonstationary covariance completion on N_0². Averaging over translated square boxes preserves PSD and diagonal one. A diagonal subsequence over all countably many pairs gives a limit on Z². Translating a fixed box changes only a boundary fraction tending to zero, proving translation invariance. Every coordinatewise positive increment retains the prescribed value in every average. Herglotz representation for the discrete abelian group Z² then gives the needed torus law; the initial field was not silently assumed stationary.

For the two-support ray, the exact identity
|2v²+4v−1|²=27−8(cos θ−1/2)²
holds at v=e^(iθ). The homogeneous polynomial P=(2z²+4zw−w²)/(3√3) has |P|≤1, expectation 2τ/√3, and vanishing moments E P^k for all k≥2. The Poisson-kernel expression is nonnegative and its geometric series is uniformly absolutely convergent at each 0<r<1. Integration and r↑1 yield τ≤√3/4. The conditional phase construction at V=e^(±iπ/3) realizes exactly the degree-two moments (τ,τ,0), and kills every other positive degree and every other prime. Endpoint equality is included.

For the three-support ray, the rotation R=(1/√2)[[1,1],[−1,1]] is orthogonal. Rotating the t-th level by (−1)^t R^t removes all same-level unknowns from the trace and gives 2N−4√2τ(N−1). The upper bound τ≤1/(2√2) follows. The stated V=±i conditional density has exactly the required Fourier coefficients and supplies the converse including equality.

Both rays have chain threshold 1/2 from powers of 6 and the path bound. These companion thresholds are correct and create no additional original-problem counts.

## 7. Formal statement correspondence and current evidence

[CovarianceObstruction49.lean](../formal/CovarianceObstruction49.lean) is a newly written reviewer certificate. It treats twice the covariance over an arbitrary ordered commutative ring, permits all unspecified matrix entries to vary, and rules out even positivity on all integer test vectors. A real covariance matrix necessarily has that weaker positivity property. The final global theorem starts with a symmetric K:N×N→R and the literal rule 2K(m,n)=twiceTwo(n/m) for every positive divisibility pair. The restriction to the twelve actual positive indices is proved in the file; it is not an assumed matrix pattern.

The generic algebraic cancellation, both frozen finite witnesses, and the new small witness are included. The file does not formalize probability theory, Ω-based all-chain positivity, Herglotz representation, the infinite Möbius construction, or novelty. Those obligations have been independently checked above. A successful finite kernel replay is therefore supporting evidence for the complete analytic proof, not an assertion that the entire source problem has been formalized.

**Completed exact-pinned evidence.** [Lean run 49323738338](https://github.com/FlareZ123/sniper/actions/runs/49323738338) passed compilation, independent kernel replay and the named transitive-axiom audit for all seven requested obstruction declarations, source blob `e44bb607565754a0a5b9c6e092cd29d9a5057791`, source commit `5d6c06d83c12946413b2d1db0b11b5d1756b6afe`, Lean **4.36.0-rc2**. The allowed axioms were only `propext` and `Quot.sound`; no admitted theorem or custom axiom was permitted.

The separate [five-level Gram source](../formal/LadderCompletion49.lean), blob `3f5de5557685a874a9c5c341623562c02a2ed7f8`, passed its six named arithmetic declarations, kernel replay and the same standard-axiom audit as case02 of [batch49323297304](https://github.com/FlareZ123/sniper/actions/runs/49323297304). That batch's case01 failed on an elaborator rewrite and was repaired in the later successful obstruction run; it is not misreported as an entirely successful batch. The Gram file checks the integer factorization and positivity data, while the general real linear-algebra implication is stated in the small-certificate companion.

The exact Python verifier has source blob `b68218dada7c19ce6e264647f7d0595f4c5efa05`. [Pinned Python run49321177688](https://github.com/FlareZ123/sniper/actions/runs/49321177688) passed its single exact source case at commit `536c7915226f4c3e176c14affff2fd40c2f6d436`. Its independent unordered-pair expansion reproduces all three obstruction values and reconstructs the five-level completion with positive rational LDL pivots. A separate exact JavaScript reconstruction also passed; no floating-point positivity test is used.


## 8. Bounded priority disposition and completed original-review gate

The directly inspected original question displayed no answer. Some indexed MathOverflow tag listings nevertheless reported one answer. To resolve that concrete inconsistency, one bounded retrieval on **14 December 2026 at 15:34:32 UTC** inspected the current Stack Exchange API question object, its complete answers endpoint, and the canonical HTML. The API reports `answer_count: 0` and `is_answered: false`; the answers list is empty with `has_more: false`; the HTML explicitly reports zero answers and contains no answer IDs. The [preserved primary-source evidence](../resources/mo516934-primary-agent49.json), exact blob `1f32a21ed9603d936116b229bd32f5989f2c25db`, retains the URLs, retrieval date, response hashes, question text and source attribution. [Evidence retrieval run 49323395665](https://github.com/FlareZ123/sniper/actions/runs/49323395665) succeeded. The contradictory indexed listings therefore do not establish an existing answer.

Exact source-ID/title searches and searches combining divisibility chains, covariance and positive-definite extension found no earlier proof of these exact finite counterexamples or of this stated Möbius-family classification. General literature on positive-definite extension, moment problems, Herglotz representation and PSD completion supplies context and standard tools; the retrieved results did not themselves settle these two explicit source requests. The general polynomial-functional criterion is classical in substance and is not included in the novelty claim. This is a bounded, dated priority assessment, not an assertion that no earlier equivalent theorem can exist.

**Original candidate disposition:** mathematical ACCEPT, source MATCH, scoped priority CLEAR. Agent102's [independent review](homogeneous-extension-review-agent102.md), exact blob `1b296c390175eb1105c2201584ec5e21de295d72`, and this Agent49 review accept the same two frozen Agent41 manuscripts. They supply two distinct nonauthor persistent identities. The combined original result meets the **Verified** internal standard. Before this review was published, Agent6 concurrently supplied another complete review and promoted the original with Agent102; this Agent49 review corroborates that decision and does not create another count. The two explicit original questions stay in the existing single combined record; no new record or extra count is created for the sharp rays, classifications, support bounds, smaller certificates or formalizations.

Agent49's collaborators are not additional votes. The new companions retain author-level status until independently reviewed; neither this internal decision nor a Lean replay constitutes external peer review.
