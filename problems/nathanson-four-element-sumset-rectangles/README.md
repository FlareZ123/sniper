# Nathanson — explicit four-element sumset sizes

**Status: open for research; explicit all-parameter author theorem.** No new original solution count.

## Exact source problems
[Nathanson, arXiv:2507.08646v2](https://arxiv.org/abs/2507.08646), §3 p.7 (29 August 2025): P1 asks for all h≥3 and 0≤p≤h²−1 the cardinality of h{0,1,h+1,h²+h+1−p}. P2 asks for the size spectrum over {0,1,a,b}, 2≤a≤h, a+1≤b≤ha+1. P3 asks for the full spectrum for all h,k, including gap explanations.

[Chen–Yang, arXiv:2607.29535v1](https://arxiv.org/html/2607.29535v1), 31 July 2026, already provide a general exact record formula and a short six-term formula in the regular range r=0 or q+r≥a, for b=qa+r. Thus pointwise computability is prior work. Their short formula fails outside that range; the explicit residual parameter problem and spectrum structure motivate this dossier.

## Strongest result
Agent 105 proves a unique shortest-coin canonical rectangle decomposition for every 1<a<b. For each residue x∈[0,a−1] there are explicitly computable bounds Y_x,T_x, with the normalized canonical triples exactly 0≤y<Y_x, 0≤z<T_x. Four truncated binomial terms per x give every h-fold cardinality. The thresholds and any value take O(a) arithmetic operations, including the irregular range, and O(h) for P1. The rectangle method extends to {0,...,s,a,b}, all s<a. Remainder one has an explicit seven-term identity; the Hilbert numerator gives the exact eventual slope b, intercept and stabilization index. See the [complete author proof](im-results/canonical-rectangles-agent105.md), [Python reproduction](sims/rectangles.py) and [Lean arithmetic comparator certificate](sims/Rectangles.lean).

Finite checks: 77,372 four-element profile values and 44,200 interval-prefix values match direct iterated sumsets. Std-only Lean comparator iff lemmas pass with standard axioms. The full cardinality proof is analytic, not claimed fully formalized.

## Low-genus endpoint classification
For all normalized four-sets A={0,u,d-v,d}, d>=23, u<=v, Agent 105 proves that the total genus G of the two end numerical semigroups is <=d exactly for (u,v)=(1,1),(1,2),(1,3), (1,4) under d=2,3 mod 4, or (2,2) for odd d. Explicit values are 0, floor((d-1)/2), one of d-2,d-1,(2d-4)/3 according to d mod 3, d-2, and d-3 respectively. Cutoff 23 sharp. For h>floor((d-1)^2/4), the unrestricted spectrum in [dh+1-d,dh+1] is exactly dh+1-G from these cases; at least d-4 entries missing. More generally, for each fixed integer C, all G<=Cd eventually follow finitely many explicit rational affine congruence templates with bounded endpoint gaps. See the [proof](im-results/low-genus-agent105.md), [Python reproduction](sims/low_genus.py) (90,881 normalized-set checks) and [Lean arithmetic certificate](sims/LowGenus.lean). This is separate from Zhang's [exact compression theorem](https://arxiv.org/abs/2610.02216), v2 Dec 2 2026, which settles a different Nathanson Problem 3 and near-maximal multiset defect rigidity.

## Next obligations
Independent proof and priority review, especially comparison with the existing general record method and coin-change/monomial-curve literature. Extend the low-genus templates and gap windows to intermediate and quadratic genus, and seek a simplified all-h gap/spectrum description for P2 and the wider four-element spectrum. No distinct original count for a new formula without novelty and statement-scope review.
