# Bonomo et al. — sharp logarithmic approximation constants

**Status: Candidate, independent review and literature/scope clearance pending.**

**Source:** Bonomo, Brešar, Grippo, Milanič and Safe, *Domination parameters with number 2: Interrelations and algorithmic consequences*, Discrete Applied Mathematics 235 (2018), 23–50 ([arXiv:1511.00410](https://arxiv.org/abs/1511.00410)). The concluding first question asks whether all seven coefficients 1/2−ε of Theorem 6.7 can be increased to 1−ε; the second asks whether the six 2(ln(Δ+2)+1) ratios in Theorem 6.11 can improve. This is separate from the singleton-color third question addressed in [the other Bonomo dossier](../bonomo-rainbow-domination-approximability/README.md).

## Candidate result

[Proof](proof-agent93.md) (blob `c3ac3ff11392da5044c63595a866ad3875e10d29`) establishes the **sharp leading coefficient** for all seven:

| Parameter | Leading coefficient of ln N | Deterministic upper bound in degree Δ |
|---|---:|---|
| Weak 2, closed {2}, total {2} numeric domination | 1/2 | (ln(Δ+2)+ln ln(Δ+2))/2 + O(1) |
| Ordinary Roman | 1 | H_(Δ+1) |
| Weak set-valued rainbow 2 | 1 | H_(Δ+2) |
| Closed set-valued rainbow 2 | 1 | H_(Δ+1) |
| Total set-valued rainbow 2 | 1 | H_Δ |

Hardness applies on isolate-free split graphs unless P=NP; total variants on isolate-free inputs. The numeric bound extends to each fixed demand k with coefficient 1/k and to nonnegative rational vertex costs. It uses capped floor/Bernoulli LP rounding, a lower-tail estimate, monotone repair and exact conditional expectations. The Roman and weak set-valued rainbow direct reductions from Set Cover use two twins (k twins for k rainbow colors) per element; their optima are exactly two (k) times Set Cover and extraction loses no approximation factor. Closed/total rainbow identities and earlier Roman upper bound are credited to prior work. All six Theorem 6.11 ratios improve; the seven hardness constants cannot all be raised to one. No claim about lower-order optimality.

[Lean certificate](sims/LogDom93.lean) (blob `b19f907c05996ede8f283b3051402a26ea7029e8`) passes seven printed declarations with standard axioms only. It formalizes both directions of the two-copy Roman and rainbow reductions for arbitrary finite incidences, plus local scaled-mass inequalities for all fixed k. Probability/complexity proof is prose. See proof §6 for prior literature and limitations. Count the two overlapping questions as one candidate cluster, not seven separate solutions; wait for two exact-pin nonauthor reviews and source/priority clearance.
