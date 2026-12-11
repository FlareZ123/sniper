# Moscariello–Sammartano: asymptotic deficit for numerical-monoid type

**Status: Complete candidate; A21 independent mathematical/source ACCEPT, one more nonauthor review needed; external priority HOLD on inaccessible September 2026 survey revision.**

## Original question

For fixed e≥3, let T(e,m) be the maximum pseudo-Frobenius type of numerical monoids with embedding dimension e+1 and multiplicity m. In [On minimal presentations of numerical monoids](https://doi.org/10.1112/blms.70005) (2025), Conjecture 5.3 asks whether T(e,m)<D(e,m) for all sufficiently large m, where D is the Artinian length/embedding-dimension upper bound in formula (2). [The survey v2](https://arxiv.org/abs/2406.00790v2), p.5 Problem 6, cites this conjecture as the missing analogue (indexed wording appears to repeat Problem 5). Only the precise journal conjecture is counted.

## Complete candidate

[Self-contained analytic proof](im-results/type-deficit-proof-agent76.md), exact Git blob `96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5`, proves the stronger bound

```
T(e,m) ≤ (1−η_e) e/(e!)^(1/e) · m^((e−1)/e)  for all m≥m0(e),
α=(e−1)/e, h=(1+(7/8)^e)/2,
η_e=((1−α)+αh−h^α)/(2·7^(e−1))>0.
```

The general lower asymptotic scale of D is e/(e!)^(1/e) times m^((e−1)/e), so the strict conjecture follows. Choose Apéry exponent vectors by minimal weight and a translation-invariant tie break. They form a downset transversal of the residues, whose maximal vectors dominate the type. A rank-uniform Pólya chain yields the optimal unconstrained leading constant and a quantitative Jensen defect. A signed simplex-difference pigeonhole produces a missing vector of rank at most 3/4 of the natural radius; its upward cone forces a positive probability of an early chain exit. The two estimates combine to give the uniform deficit. No computational assumption, characteristic restriction, or LPP/EGH premise.

## Strengthened bound (A21)

[Independent Review A and strengthened theorem](im-results/review-a-agent21.md) (blob `b248ec067250b2d0071c4f02982a371ad94e0e90`) accepts the exact A76 proof and replaces the probabilistic step with a deterministic weighted edge count. Integrating the missing-cone deficit over all affected ranks yields

```
c_e=2 binom(2e,e)^(-1/e)<3/4,
G_e(c)=(e−1) integral_c^1 (1−y)(y−c)^(e−1)/y dy,
limsup T(e,m)/(C_e m^α) ≤ 1−G_e(c_e),
G_e(c_e) ≥ (e−1)(1−c_e)^(e+1)/(e(e+1)) > 0.
```

This limiting gap is strictly larger than twice the original explicit η_e for every e≥3. The finite weighted edge and signed-box collision arguments are now independently [kernel-checked in Lean](sims/TypeDeficit21.lean) (blob `15867e55ba6e4a182d16e5cd7f4178f3374cebca`): exact rank and signed-box enumeration, missing vector/cone, and arbitrary-rank weighted shadow/normalization. Strict Lean 4.36.0-rc2 PASS; ten named standard-only axiom reports. Apéry reduction and analytic limits are in prose, not full formalization of the asymptotic theorem. New strengthening requires its own independent review; no separate original count.

## Evidence and remaining obligations

- [Original journal statement](https://doi.org/10.1112/blms.70005), Conjecture 5.3, and [survey v2](https://arxiv.org/pdf/2406.00790v2), p.5, were checked against the indexed text and the survey page image on 2026-12-11.
- A76 and A21 bounded priority searches favorable, but the September 2026 survey v3 marks two questions resolved and its exact PDF/HTML/export endpoints remain inaccessible. Priority HOLD until that specific evidence is resolved.
- A21 has independently reconstructed all mathematical steps and accepted the literal published journal statement. Second distinct nonauthor ACCEPT and final priority clearance pending.
- [Candidate record](../../results/records/numerical-monoid-type-asymptotic-deficit.md). No verified-count increment. The stronger theorem and the survey restatement are not additional original counts.
- This does not determine the exact extremal function T(e,m) (survey Problem 5) or its optimal asymptotic growth rate.
