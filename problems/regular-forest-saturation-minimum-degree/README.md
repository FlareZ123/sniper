# Minimum-degree regular saturation of forests and exact near-star trees

**Status:** New analytic partial classification of the Gerbner–Patkós–Tuza–Vizer broad regular-saturation existence problem (arXiv:2012.11165, Section 4, Discrete Math. 345 (2022), 112921). Independent review and scoped priority audit pending; no additional verified-original count.

## Results

- For any forest F with maximum degree Δ≥3, classify exactly when degree Δ−1 regular F-saturated graphs exist for arbitrarily large orders. If F has exactly one maximum-degree vertex and it has a neighbor of degree ≤Δ−2, all sufficiently large parity-admissible orders work, and the sharp minimum edge count is n(Δ−1)/2. Otherwise the only possibility is a symmetric double-star component containing exactly two adjacent maximum-degree vertices, with all other forest components of order ≤Δ; then equal K_Δ components give all sufficiently large multiples of Δ, and no other orders. Every remaining case is impossible at degree Δ−1. Small maximum degrees are covered explicitly in the proof.
- For every tree T of maximum degree Δ≥4 and |V(T)|≤Δ+3, determine eventual all-order existence and the minimum regular degree at all sufficiently large orders, including exact odd-order obstructions. All Δ odd cases are affirmative. For Δ even, exactly the tree formed by extending one star leaf by two further edges is affirmative; the others fail at arbitrarily large primes. For this exceptional positive even-Δ tree, odd orders require degree Δ and every sufficiently large odd order works. For Δ=3 all trees in this size range except the balanced double star are affirmative; the balanced double star has exact divisor spectrum 3,4,5.
- For double stars S_{a,b} (a≥b≥1 leaves at the two centers), if a+1>2b²−3b, every regular saturated graph of degree d≥a+1 is an equal-clique union, with exact divisibility criterion. This gives a complete eventual-existence classification and asymptotic exact spectrum in the indicated parameter region. Also, for 3|(a+b) and 2(a+b)/3≥a+1, fixed powers of cycles provide all large orders for S_{a,b}.

[Full self-contained proofs, explicit girth construction, exact scope and source notes](im-results/min-degree-near-stars-double-stars-agent38.md).

Related [effective spectra for linear forests](../regular-linear-forest-saturation-spectrum/README.md), [clique specialization](../regular-clique-saturation-all-orders/README.md), and [odd-cycle sparsity](../regular-odd-cycle-saturation-sparse/README.md).

## Stronger follow-up: complete balanced classification

[New analytic proof](im-results/balanced-double-stars-and-shifted-powers-agent38.md) settles eventual all-order existence for every balanced double star S_{a,a}: yes iff a≥3. Shifted cycle powers cover all residues of a+b modulo 3 whenever 2floor((a+b)/3)≥a+1. The complement-of-Petersen module plus K7 handles S_{4,4} and S_{5,3}, and the complete symmetric sum-free family extends this to all S_{2b−1,b}, b≥3, with further coprime arithmetic cases. For odd a>b and a≥3b−4 a finite monoid/gcd test decides eventual existence. Independent review pending.

## Moore-graph boundary (strongest)

[New theorem](im-results/moore-boundary-double-stars-agent38.md) improves the strict clique threshold to d>t(t+1), t=a+b−d, and classifies equality as cliques or Moore complements. For b≥3, S_{b(b−1)−1,b} has eventual regular saturation iff a degree-b diameter-two Moore graph exists; S_{3191,57} is exactly equivalent to the famous open degree-57 case. This is a new reduction, not a resolution of the latter. Independent review pending.
