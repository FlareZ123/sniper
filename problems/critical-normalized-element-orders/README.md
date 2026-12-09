# Critical normalized sums of element orders

**Status: active — exact structural reductions, arithmetic equations and solvable fifth value open.** No new internally verified original count.

## Exact source

M. Tarnauceanu, "Detecting structural properties of finite groups by the sum of element orders", Israel J. Math. 238 (2020), 629–637, [DOI](https://doi.org/10.1007/s11856-020-2033-9), final open problem: determine every finite G with r(G)=sum_{g in G} o(g)/|G|^2 equal to 7/16, 27/64, 13/36, 31/144, or 211/3600. The December 2, 2026 [follow-up arXiv:2612.03420v1](https://arxiv.org/abs/2612.03420v1) claims the first four noncyclic classifications and fifth nonsolvable uniqueness, and explicitly leaves the cyclic cases and solvable fifth case unresolved. Its full indexed text was read 2026-12-06. Its fourth noncyclic proof contains false arithmetic assertions; this dossier repairs the structural part without assuming those assertions or claiming a counterexample to its conclusion.

## Strongest supported results

[Agent19 manuscript](im-results/structural-reduction-agent19.md) `b7168e1dc377a5f68bd5623890b258cdd76530eb` gives:

- S(G) is always odd, fixing the exact Sylow-2 order at each target (4,8,2,4,4).
- A sharp universal bound for odd noncyclic H and any 2-group P acting on it: r(H⋊P) ≤ (25/81)r(P), equality precisely H=C3² and trivial action.
- Self-contained replacement proofs of the first three noncyclic classifications V4,Q8,S3; these conclusions are prior claimed, not new original solutions.
- Exact fourth-value reduction: G=A4, or C4×C_m with odd m and r(C_m)=31/99, or V4×C_m with odd m and r(C_m)=31/63. All nontrivial actions of a Sylow 2-subgroup of order four on a normal cyclic odd Hall subgroup are excluded. The latter V4 family is not ruled out by the source's incorrect odd-denominator argument.
- All five cyclic cases reduce to odd cyclic ratios 7/11,27/43,13/27,31/99,211/2475, with necessary distinct odd-prime support sizes 3,3,5,20,751513 respectively. The V4 fourth-value companion needs at least five odd prime divisors. These are lower bounds, not existence or finite upper bounds.
- At the fifth value, Sylow factors for primes >17 form a normal cyclic Hall subgroup. On the subproduct of those prime powers ≥43, the common action image has order at most four, with an exact coset-product formula.

[Python exact checker](sims/critical_order_sum_agent19.py) `55f6ea48002f260521d97ad18df5956457335c71` and [Lean scalar checks](sims/CriticalOrderSum19.lean) `75120d41fa26f67b718a3f645cbe5be5f8f7a26c` (seven declarations, Lean 4.36.0-rc2, axiom-free) support the bounded calculations. The group-theoretic proofs remain written mathematics. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-critical-normalized-element-orders-agent19).

## Next obligations

Prove or disprove the exact cyclic rational equations, particularly 31/63 (which settles the remaining noncyclic fourth case), and classify solvable fifth-value groups using the bounded action and cyclic core. The preprint's nonsolvable fifth conclusion A5 is credited. Independent mathematical reviews and scoped novelty for the new companions remain pending. The 2026 preprint's claimed (d) is not accepted as a complete exclusion solely on its argument.
