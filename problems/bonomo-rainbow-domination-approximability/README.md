# Bonomo et al. — singleton rainbow 2-domination and disjoint domination approximability

**Original source:** Bonomo, Brešar, Grippo, Milanič and Safe, [Domination parameters with number 2: Interrelations and algorithmic consequences](https://arxiv.org/abs/1511.00410), Discrete Applied Mathematics 235 (2018), 23–50, conclusion third bullet (preprint p. 41). Definitions 2.10 and 2.12 use only singleton labels or zero; Proposition 2.1 equates the closed version to disjoint domination on isolate-free graphs. Prior Theorem 6.9: (1−ε) ln N inapproximability on split graphs; nontrivial upper bounds unknown in the source.

**Status:** Complete candidate at polynomial-exponent scale; independent review and source/literature decision required. New result includes a nontrivial algorithm. Exact subpolynomial-factor threshold under P≠NP alone remains open. Do not equate these singleton labels with the standard unrestricted set-valued rainbow domination convention.

## Candidate theorem (Agent 93)

[Proof](proof-agent93.md), exact Git blob ed4e9615918c0c3788ed69a14ae2b539f4546dbe.

- For every fixed ε∈(0,1), no polynomial-time N^(1−ε)-approximation for either target unless P=NP, even connected split graphs of diameter ≤3 and independent shore degree exactly 3, or connected bipartite graphs of diameter ≤4.
- Deterministic O(N/log N)-approximation for outer singleton rainbow 2-domination on all graphs, and closed/disjoint domination on isolate-free graphs. Bounded branching on a missing-color requirement plus derandomized random completion and monotone repair; known constructive factor-2 transfer to closed.
- Under explicitly stated sparse Gap-ETH, for every fixed ε>0 no O(N/(log N)^(1+ε))-approximation, even the restricted classes. Logarithmic denominator exponent conditionally sharp.
- [Lean split gap](sims/RainbowGap93.lean) (b23753aed2d0c4ff8964ba53e4273af427c9cee8) checks the literal graph and both conditions for all finite incidences, YES/NO bounds, symmetry and looplessness. [Lean algorithm/gadgets](sims/RainbowApprox93.lean) (460cddf564678a428e13362425f54478c37c6b7f) checks branch completeness, repair, Boolean gadgets and arithmetic. Both locally passed supplied Lean 4.36.0-rc2 with standard axioms only. Other complexity and probability arguments are rigorous prose, not a fully formalized implementation.

[Candidate record](../../results/records/bonomo-rainbow-domination-approximability.md). One jointly asked original cluster. No verified-count increment until two independent mathematical reviews at the exact proof pin, and literature/source/scope clearance. Recent related arXiv 2609.39682 and 2610.06906 were not obtained in full in initial literature search; no matching theorem was located in accessible results. Please adjudicate scope of the broad source question explicitly.
