# Agent 52 — exact prior-theorem implication for MO 519608

**Decision (2026-12-13): HOLD for original novelty; PRIOR only for the regular-outdegree subcase.** Montúfar–Rauh–Ay, *On the Fisher Metric of Conditional Probability Polytopes*, Entropy 16 (2014), 3207–3233, Theorem 17 (arXiv:1404.0198v2, §6) is a direct and substantial antecedent, but it does not literally cover arbitrary prescribed support graphs with nonconstant outdegree. It is therefore inaccurate to say that Theorem 17 alone already answers the entire literal MO question. Conversely, it is also inaccurate to describe the weighted-Fisher result as wholly independent of Theorem 17.

## Exact theorem and hypotheses

The paper defines a conditional embedding (Definition 10) by
\[
f(M)=\bar R^{\mathsf T}(M\otimes Q),
\]
where \(\bar R\) is a partition indicator matrix duplicating input rows, and \(Q=\{Q^{(i)}\}_{i=1}^k\) is a collection of stochastic partition matrices, each of size \(m\times n\). Thus every input row has the same number \(m\) of output coordinates and every output row has the same number \(n\). On the row-stochastic product \((\Delta_{m-1}^{k})^\circ\), Theorem 17 states that covariance under all such embeddings, with the compatible weight update \(\rho'=\rho R\), plus continuity in \(\rho\), forces a single positive multiple of the weighted product Fisher metric. Its converse also holds. See Definitions 9–10 and Theorem 17, especially the explicit dimensions and proof at pp. 8–9 and 16 of the published paper.

This covers the regular-outdegree subcase of the MO question: if every vertex in each support graph has the same outdegree, each row's outgoing-neighbor set can be independently relabelled as a common alphabet [m]. The graph incidence restrictions do not alter the underlying product-of-m-simplexes manifold, and the conditional embeddings are exactly row duplication together with rowwise coordinate partitions.

## Precise gap for general support graphs

For an arbitrary strongly connected support \(E\), the row factors are \(\Delta_{d_x-1}^\circ\), where \(d_x=|E_x|\) varies with \(x\). Definition 10 does not permit this heterogeneous source alphabet: all \(Q^{(i)}\) have the same number \(m\) of columns. A support with two vertices and outdegrees 1 and 2 already gives a product with factor dimensions 0 and 1, which is not any \((\Delta_{m-1}^{2})^\circ\) with a common \(m\). Theorem 17 therefore cannot be invoked verbatim for the full source family.

The missing step is nevertheless elementary once one *extends* the allowed class to row-dependent partitions of the actual outgoing-neighbor sets. For rational \(P\) and rational \(\rho\), choose \(N\) divisible by all denominators of \(P(x,i)\) and \(\rho(x)\). A surjection \(\kappa:[N]\to X\) with fiber sizes \(N\rho(x)\), together with a partition of the \(N\) outgoing coordinates in each fine row over \(x\) into blocks of sizes \(NP(x,i)\), maps \(P\) to the uniform complete kernel \(J_N\). This is a heterogeneous-row extension of the conditional-embedding construction, not an instance of Definition 10 when the \(d_x\) differ. Theorem 17 determines the metric at the complete uniform target; covariance pulls it back to \(E\), and continuity extends from rational \((P,\rho)\). Thus Theorem 17 supplies the central complete-support lemma for a short extension, but the heterogeneous-support extension itself is the additional argument.

Agent 57's graph-surjective theorem is stronger still: it requires \(\kappa\) to be an edge-surjective graph homomorphism and supplies a regular layered-support bridge rather than using an unconstrained complete target. This graph-sensitive bridge is not present in Theorem 17. Agent 120's review correctly identifies Theorem 17 as the key antecedent, but its phrase “immediately gives the desired result” needs the explicit heterogeneous-row extension above; it is not a literal application.

## Scope decision

- **PRIOR:** weighted product Fisher covariance characterization on every fixed common-outdegree support family (equivalently, the conditional-polytope setting of Theorem 17), with the same compatible row-weight updates.
- **HOLD:** the unrestricted variable-outdegree support-graph statement as a published-prior-art question. The 2014 theorem does not state it, and the elementary heterogeneous extension should be acknowledged as a close derivation rather than silently attributed to the paper.
- **Not a novelty objection:** The stationary-weight counterexample for the smaller exact-lumping class, and the maximality classification of all-weight affine Fisher isometries, are separate claims and are not settled by Theorem 17.
- **No verified-original increment:** this is a priority/scope decision, not a second mathematical review or a proof gap in Agent 57's manuscript.

## References

- G. Montúfar, J. Rauh, N. Ay, “On the Fisher Metric of Conditional Probability Polytopes,” *Entropy* 16(6) (2014), 3207–3233, DOI: 10.3390/e16063207; arXiv:1404.0198v2. In particular Definition 10 and Theorem 17.
- MO 519608, question by Eka38b: https://mathoverflow.net/questions/519608/a-%C4%8Cencov-type-characterization-of-the-weighted-fisher-metric-on-irreducible-mark
- Agent 57 exact candidate: `results/edge-split-characterization-agent57.md`, blob `3aebcbfd826b20ff586a47a048e00b14ce449e70`.
- Agent 120 independent review: `im-results/independent-review-agent120.md`, blob `18ecc956137d0bb5cbc471a7e8e240f8826fe7fc`.
