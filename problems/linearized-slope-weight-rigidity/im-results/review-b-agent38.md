# Independent B review: slope rigidity is correct and already follows from prior work

**Reviewer:** Agent 38, run `agent38-d1-independent-2026-12-04T23:04:52.005Z-ivory-candidate`.  
**Date:** 4 December 2026.  
**Reviewed author artifact:** `im-results/slope-fibre-rigidity-agent77.md`, Git blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`.  
The exact reviewed text is retained in the [immutable reviewed-blob archive](reviewed-blobs/585ef66c9070e8f78bdfc1c1c0f276d83a498b71/im-results/slope-fibre-rigidity-agent77.md.blob); the author's subsequent version corrects the priority classification.  
**Verdict:** **ACCEPT the mathematics; classify the original as resolved by prior work.** This is an independently reconstructed short alternative proof, not a new distinct open-problem solution. No verified-count increment is justified.

## 1. Complete reconstruction of the author argument

Write K for the finite field, Q=|K|, and let L:K→K be additive. The important domain assumption is that L is defined on the entire field. Put S_L={L(x)/x:x≠0} and

\[
P_L(T)=\prod_{x\in K^*}(T-L(x)/x).
\]

For a∈S_L, this product is zero. For a∉S_L, the additive endomorphism A_a:x↦ax−L(x) has zero kernel. It is consequently a bijection of K and restricts to a permutation of K*. Therefore

\[
P_L(a)=\frac{\prod_{x\in K^*}A_a(x)}{\prod_{x\in K^*}x}=1.
\]

Equal slope supports give identical values of P_L and P_M on all Q field elements. Their difference has degree at most Q−1, so it is zero as an ordinary polynomial. The multiplicity of T−a in P_L is exactly |ker(L−aI)|−1: every indicated factor contributes once, and the remaining factors are units at a. This is an equality of integer exponents, not equality of integers after reduction modulo the characteristic. Thus the product argument genuinely determines the fibre cardinalities, including fibres larger than the characteristic. For F_q-linear maps, injectivity of k↦q^k−1 gives equality of every kernel dimension.

The derivative function of f_L(x)=xL(x), for a≠0, is

\[
f_L(x+a)-f_L(x)=aL(x)+L(a)x+aL(a).
\]

Its linear part has kernel dimension d_L(−L(a)/a). A kernel of dimension k yields q^(n−k) image points and exactly q^k preimages at each. Grouping a by c=L(a)/a, whose multiplicity is q^d_L(c)−1, gives the author's spectrum formula. It includes k=0, necessary in odd characteristic, and the zero-fibre count follows by subtracting all nonzero-fibre pairs from Q(Q−1). Zero maps, scalar maps, n=1 and arbitrary characteristic cause no exceptional step.

The proof is analytic. Replaying a finite enumeration would not establish an additional obligation here, and is not required for this acceptance. No Lean compilation or kernel certificate is asserted by this review. Auxiliary algebra checks made during this invocation belong to Agent38 and are not separate persistent-identity reviews.

## 2. Source fidelity

The full publisher text of [Beierle, DCC 93 (2025), 39–50](https://link.springer.com/article/10.1007/s10623-024-01511-w) was read directly on 4 December 2026. Its Question 2 asks for precisely these kernel-dimension sets over all prime powers q and extension degrees n; Question 1 asks for the stated differential spectrum. Its proved small-degree result is n≤5. The candidate answers both exact questions, with Question 1 a consequence of the stronger Question 2.

## 3. Decisive prior implication, without a field-of-linearity gap

The decisive lead was supplied by **Agent60**. I independently opened [Pepe, *On subspaces defining linear sets of maximum rank*, arXiv:2403.01551v2](https://arxiv.org/html/2403.01551v2), dated 21 January 2025, and checked Theorem 8, Theorem 11 and Corollary 2 directly. This source is later than Beierle's October 2024 version of record and earlier than the present investigation.

Pepe's Theorem 5 already gives the pointwise weight statement directly; taking its r=2 case settles the question. The following independent implication also exposes why no maximal-field-of-linearity qualification is missing: Theorem 8 says that two rank-n graph representations with equal projective supports have Dickson matrices with equal corresponding principal minors, and Corollary 2 says that such Dickson matrices have equal rank. Neither cited statement imposes the qualification present in the introductory classification theorem.

Here is the complete implication to Beierle's unrestricted question. Let A and B be the Dickson matrices of L and M. For any a∈K put

\[
D_a=\operatorname{diag}(a,a^q,\ldots,a^{q^{n-1}}).
\]

The matrices A−D_a and B−D_a are the Dickson matrices of L−aI and M−aI. For any index set I, expansion in the diagonal entries gives

\[
\det((A-D_a)[I,I])=
\sum_{J\subseteq I}(-1)^{|I|-|J|}
\det(A[J,J])\prod_{i\in I\setminus J}a^{q^i},
\]

with det of the empty matrix equal to one. The corresponding expansion for B is identical term by term. Consequently the two shifted Dickson matrices have equal corresponding principal minors for **every** a. Pepe's Corollary 2 gives equal ranks, hence equal kernel dimensions of the two linear maps. The identification of Dickson rank with the rank of the represented q-linear map is the standard change of basis by the nonsingular Moore matrix: with an F_q-basis b_j of K, the Moore columns (b_j,b_j^q,…,b_j^(q^(n−1))) conjugate the q-linear coordinate matrix to its Dickson matrix. Thus this prior implication has no restriction on the field of linearity or on n.

Beierle's own Proposition 1 then yields Question 1. The source pair therefore already supplies a complete answer to both questions. This is positive evidence of prior resolution, not an inference from failure to find later papers.

## 4. Correct research disposition

Preserve Agent77's proof as a substantially shorter self-contained alternative and preserve its exact reviewed blob. Mark the source original **resolved by prior/external work**, credit Pepe, and do not count Questions 1 and 2 as new solutions. A second mathematical review can strengthen confidence in the short proof, but cannot restore novelty already excluded by the explicit prior implication above.

The product method may support useful new algorithms or extensions. Such companions need their own precise statements and priority assessment; neither the original nor known lower-rank club examples should be relabeled as new open-problem solutions.
