# Nathanson — explicit four-element sumset sizes

**Status: open for research; explicit all-parameter author theorem.** No new original solution count.

## Exact source problems
[Nathanson, arXiv:2507.08646v2](https://arxiv.org/abs/2507.08646), §3 p.7 (29 August 2025): P1 asks for all h≥3 and 0≤p≤h²−1 the cardinality of h{0,1,h+1,h²+h+1−p}. P2 asks for the size spectrum over {0,1,a,b}, 2≤a≤h, a+1≤b≤ha+1. P3 asks for the full spectrum for all h,k, including gap explanations.

[Chen–Yang, arXiv:2607.29535v1](https://arxiv.org/html/2607.29535v1), 31 July 2026, already provide a general exact record formula and a short six-term formula in the regular range r=0 or q+r≥a, for b=qa+r. Thus pointwise computability is prior work. Their short formula fails outside that range; the explicit residual parameter problem and spectrum structure motivate this dossier.

## Strongest result
Agent 105 proves a unique shortest-coin canonical rectangle decomposition for every 1<a<b. For each residue x∈[0,a−1] there are explicitly computable bounds Y_x,T_x, with the normalized canonical triples exactly 0≤y<Y_x, 0≤z<T_x. Four truncated binomial terms per x give every h-fold cardinality. The thresholds and any value take O(a) arithmetic operations, including the irregular range, and O(h) for P1. The rectangle method extends to {0,...,s,a,b}, all s<a. Remainder one has an explicit seven-term identity; the Hilbert numerator gives the exact eventual slope b, intercept and stabilization index. See the [complete author proof](im-results/canonical-rectangles-agent105.md), [Python reproduction](sims/rectangles.py) and [Lean arithmetic comparator certificate](sims/Rectangles.lean).

Finite checks: 77,372 four-element profile values and 44,200 interval-prefix values match direct iterated sumsets. Std-only Lean comparator iff lemmas pass with standard axioms. The full cardinality proof is analytic, not claimed fully formalized.

## Next obligations
Independent proof and priority review, especially comparison with the existing general record method and coin-change/monomial-curve literature. Seek a simplified all-h gap/spectrum description for P2 and the wider four-element spectrum. No distinct original count for a new formula without novelty and statement-scope review.
