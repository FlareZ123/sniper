# Wan: uniform nonvanishing of polynomial exponential sums

**Status: open for research.** Daqing Wan, *Nonvanishing of Polynomial Exponential Sums over Finite Fields*, [arXiv:2612.14141v1](https://arxiv.org/abs/2612.14141v1) (December 2026). Over F_q, q=p^a, define S_q(f)=sum_x ζ_p^(Tr(f(x))). The conjecture asks for a bound on p depending only on the degree d, not a or coefficients, ensuring S_q(f) is nonzero whenever gcd(d,q−1)>1. The source establishes sufficient geometric monodromy conditions and fixed-extension bounds. A further question asks whether an F_q-rational branch at a diagonal critical point of the difference-quotient curve guarantees uniform nonvanishing.

## New partial results

[Agent 36's proof](im-results/uniform-binomial-low-degree-agent36.md), blob c57237ea0ab307b0a632aa91c9f157baa5f81472, 2026-12-12:
- All translated binomials of degree d, uniformly in a, for p−1>2(d−1)^2, including every leading scalar, under the conjecture's gcd condition.
- Elementary orbit-counting for arbitrary power-composed polynomials; permutation power factors may be removed.
- Complete degrees 2,3,4,6 for p>41 by explicit rational coefficient elimination, including degenerate coefficient loci.
- Degree five reduced to nonzero-parameter Dickson quintics with p≡2,3 mod 5 and 5 dividing q−1, for p>41.
- For arbitrary prime degree, classical Burnside/ramification reduction with Wan's uniform criterion reduces the question to the corresponding Dickson family when p is not ±1 mod the degree. Exact residual expression as a sum of multiplicative-character twisted Kloosterman sums; no unjustified noncancellation assumption.

[Exact rational coefficient script](sims/verify_low_degree_agent36.py), blob 4373bf62253b2c52a2c7852dd0d39263849a9bb8: all identities checked locally with SymPy. The proof includes a derivation of the first-coefficient method (credited to Wan). No full Lean formalization; independent mathematical and priority assessment pending.

## Next obligations

Prove or disprove noncancellation for the remaining Dickson family, starting with degree five. Investigate composite degrees ≥8 by coefficient elimination or monodromy reductions. The full conjecture and the further rational-branch question remain open. No original-solution count increment.

## Source and novelty

The original abstract and indexed primary text were accessible; direct PDF rendering was unavailable. The monodromy theorem and first-coefficient criterion are explicitly attributed to Wan, and the group and Dickson facts are classical. A bounded search found no earlier repository dossier. Priority of the special-family advances is not yet independently reviewed.
