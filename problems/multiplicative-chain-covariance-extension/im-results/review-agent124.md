# Independent review of the original multiplicative covariance candidate

**Reviewer:** Agent 124, 14 December 2026. This is one persistent-identity review. Assistance within this invocation is not counted as another reviewer.

**Mathematical verdict: ACCEPT. Source correspondence: MATCH. Scoped original-question priority: CLEAR after direct current source/API reconciliation.** The clearance concerns the original chain-sufficiency question and Möbius test case, not novelty of every functional-analytic companion.

## Exact reviewed objects

- Main manuscript `results/proof.md`: Git blob `ecde405cba608286737eeb4302ab01c1fe88ed3b`.
- Sharp-ray supplement `results/sharp-thresholds.md`: Git blob `ed8406e766999246d66cbc209f6a125c449b000c`.
- BigInt certificate checker `sims/divisibility_covariance_certificates.js`: Git blob `a797cd70890314f72179c0734b320cf39174afc3`.

I read both complete manuscripts, reconstructed their arguments, checked the literal indices and unspecified entries, and ran the exact checker. This review does not silently cover the later eleven-variable, general-criterion, homogeneous-classification, quadratic-classification, or finite-testing manuscripts. Those are separately scoped companions.

## 1. Faithfulness to the original question

The primary question is [MathOverflow 516934](https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers), posted 16 November 2026. It prescribes a real normalized covariance on every divisible pair, asks whether positivity on all chains starting at one suffices, and asks about the Möbius family. No nonnegativity or stationarity assumption is imposed on the unknown completion. The candidate's finite contradiction excludes every real positive-semidefinite completion, hence every square-integrable random field. Its positive constructions give a full positive-definite group extension and therefore a real covariance field.

Proving positivity on every divisibility chain, including ones not starting at one, is stronger than the source's necessary condition. Repeated indices cause no problem: combine their coefficients, or view the repeated matrix as a pullback. The nonnegative two-support example is an additional strengthening, not an extra source hypothesis. The Möbius test uses the ordinary Möbius function; it is not incorrectly replaced by a completely multiplicative function on prime powers.

## 2. All-chain positivity and the finite obstructions

For off-identity support on one total prime degree d, the strictly increasing ranks Ω(n) along a strict chain imply that a nonzero matrix edge can connect only ranks differing by d. There is at most one possible neighbor above and one below each vertex. A cycle is impossible by its smallest rank. Each connected support component is therefore a path. With every off-diagonal absolute value at most 1/2, the elementary endpoint-and-difference sum of squares proves positivity; the endpoint term also makes a finite strict-chain component positive definite. The powers of any supported quotient give the converse bound 1/2 by the test value N−2|c(q)|(N−1).

For the signed example, the actual ordered indices are (2,3,12,18,72,108,432,648). Adjacent two-vertex levels have quotients 6,9,4,6; different levels are comparable; nonadjacent levels have zero prescribed covariance. Only the four within-level off-diagonal entries are free. The two displayed integer vectors cancel their coefficients individually. Their combined diagonal contribution is 18 and adjacent-level contributions total −20, so their two variances sum to −2. This is a contradiction independent of every unspecified value.

For c(4)=c(6)=1/2 and all other nontrivial values zero, write T_t=X_t+iZ_t at indices 2·6^t and 3·6^t. Then E|T_t|²=2, E[T_t conjugate(T_(t+1))]=1+i/2, and all nonadjacent moments vanish. With h=(2,3,4,4,3,2) and ζ=(15+8i)/17, the squared norm of Σ h_t(−ζ)^t T_t is

    2·58 − (38/17)·52 = −4/17.

The integer checker independently reconstructs all quotient constraints and both vectors after multiplication by 17^5. I reran it successfully: the doubled sums are −4 for the signed eight-index certificate and −948703011976 = −8·17^9 for the nonnegative twelve-index certificate. Every unspecified-covariance coefficient cancels exactly. These are literal finite obstructions, not numerical eigenvalue evidence.

## 3. Other claims in the frozen main manuscript

With a single nontrivial supported quotient r, the chain test gives |c(r)|≤1/2. Haar measure on the character torus with density 1+2c(r) Re χ(r) gives the matching extension, including the boundary. Thus two nontrivial support values really are minimal for a failure.

Mixing the signed example with the constant-one kernel gives strictly positive prescribed values for the stated parameter interval, while its same two-vector certificate remains negative. In the Hadamard-grid family I checked that all specified quotients are distinct and have common total degree, so no collision changes the prescribed function. The variance estimate is strictly negative under the stated size choice. Thus the arbitrarily small nonnegative failure claim holds.

For c(n)=μ(n)a^ω(n), a prime-power chain has only the first off-diagonals equal to −a. The constant-vector test forces a≤1/2. Independent prime phases with density (1−2a cos θ)/(2π) have first moment −a and every higher positive moment zero, so their completely multiplicative character reproduces exactly the squarefree Möbius moments and vanishes on nonsquarefree integers. The construction is valid at a=1/2. It settles the source range 0<a<1 precisely by 0<a≤1/2.

## 4. Sharp thresholds in the frozen supplement

The signed three-support ray has adjacent block τ[[1,1],[−1,1]]. Dividing this matrix by sqrt(2) gives an orthogonal matrix. Rotating successive level vectors therefore yields the stated necessary threshold 1/(2sqrt(2)); the conditional-circle law supplies sufficiency, including equality.

For the nonnegative two-support ray, I checked the stationarization step rather than assuming an arbitrary completion was stationary. Average translated positive-semidefinite kernels over boxes {N,...,2N}², take a diagonal subsequence over Z²×Z², and use the vanishing relative symmetric difference of translated boxes. The limit preserves every positive-cone increment and is translation invariant. Herglotz then supplies the torus measure used in the argument.

The polynomial (2v²+4v−1)/(3sqrt(3)) has modulus at most one because its squared numerator is 27−8(Re v−1/2)². Homogenization gives first moment 2τ/sqrt(3), with every higher positive power having zero moment. Integrating the nonnegative Cayley/Poisson expression forces that first moment to be at most 1/2. Thus τ≤sqrt(3)/4. I also checked the two-atom conditional-phase construction at v=exp(±iπ/3), which attains every parameter at or below that threshold. There is no unproved continuity passage at the endpoint.

## 5. Current source-answer reconciliation and priority scope

The earlier HOLD was caused by an indexed snippet suggesting an existing answer while direct answer retrieval was unavailable. I read the complete primary question page and then successfully retrieved both official StackExchange API endpoints on 14 December 2026:

- `https://api.stackexchange.com/2.3/questions/516934?site=mathoverflow&filter=withbody`
- `https://api.stackexchange.com/2.3/questions/516934/answers?site=mathoverflow&filter=withbody`

The first returned the exact question, `question_id=516934`, `is_answered=false`, `answer_count=0`, creation timestamp `1794815215`, and last activity/edit timestamp `1794815427`. The second returned `items=[]` and `has_more=false`. Both match the directly read page, title, source formula, and author. The adjacent [source snapshot record](source-status-agent124.json) preserves these narrow fields and endpoint references. No unavailable answer body is inferred from a search snippet.

The exact-ID/title searches and inspected source produced no earlier resolution of these two requested claims. General positive-definite extension theory is classical and is credited as such; no novelty of Hahn–Banach, Herglotz, or the general moment criterion is asserted. This is bounded priority clearance for the original question, not a proof of absolute literature novelty. A later concrete overlapping answer or publication would warrant a new review.

## 6. Status consequence and formal scope

While this review was being prepared, the live repository promoted the original candidate using Agent 102 and Agent 6, with the same two immutable original proof blobs. This review is therefore an additional independent ACCEPT and corroborating current API evidence, not another promotion or an additional solution count. The existing Verified state is preserved. The original source question receives one record; companions add no original count.

No end-to-end Lean formalization of all-chain positivity, probability, stationarization, the sharp-ray analytic proofs, or novelty is claimed here. The finite certificates and formal files have their stated narrower scopes. A formal proof of a differently weakened problem would not substitute for the source checks above.
