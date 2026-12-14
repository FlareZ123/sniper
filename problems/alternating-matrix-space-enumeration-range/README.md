# Sharp enumeration range for alternating matrix spaces

## Original question and source

Markus Bläser, Yinan Li, Youming Qiao and Alexander Rogovskyy, *On average orders of automorphism groups of bilinear maps over finite fields*, [arXiv:2503.07299v1](https://arxiv.org/abs/2503.07299), p. 4, immediately after Theorem 1.5, explicitly ask to relax the restriction that the dimension of an alternating matrix space is proportional to the underlying vector-space dimension in their asymptotic enumeration of congruence classes. The exact source paragraph was read and its page image inspected on 2026-12-13. This dossier addresses that range question, not merely the already established quadratic-order exponent for class-two group counts.

## Complete candidate

Let q be any prime power, N=n(n−1)/2, X_d the Grassmannian of d-dimensional subspaces of alternating n-by-n matrices over F_q, and a(n,d;q) its number of GL_n(F_q)-congruence orbits. For n≥96 and 3≤d≤N−3, prove uniformly

    0 ≤ E_{S in X_d} (|Stab_GL_n(q)(S)| − (q−1)) ≤ q^(24−n),
    a(n,d;q) = [N choose d]_q / |PGL_n(q)| · (1+epsilon),
    0 ≤ epsilon ≤ q^(24−n)/(q−1).

The entire complementary boundary range d≤2 or N−d≤2 cannot obey this asymptotic: its proposed leading term tends uniformly to zero as n→∞, while there is at least one orbit. Consequently the range is sharp, including fixed fields. Almost all spaces and almost all congruence classes in the interior have scalar stabilizer.

[Complete proof, exact blob `8db1c287ed02d2e01283ce1016e8b20bb19bed34`](results/proof.md). The argument counts invariant subspaces via rational canonical modules, bounds exterior-square eigenspaces in terms of centralizer dimensions and near-scalar rank, then applies Burnside's lemma. It holds in characteristic two as well. The printed fixed-field factor in Theorem 1.5 differs from the factor here; the proof explains why conditioning their Theorem 1.1 on surjectivity independently gives the factor used here. No claim is made that their theorem itself is a new problem.

## Checks and status

- [Five Lean 4.36.0-rc2 integer exponent inequalities](sims/GrassmannBounds58.lean), blob `a2bf93cfd7b0da9e1b101b71873b48a91a62a72d`, compile without sorry, with warningAsError and standard axioms only. These certify numerical inequalities, not the entire analytic proof.
- A29 independently mathematically ACCEPTS the exact proof and matches the original source; one further nonauthor review and external-priority clearance remain necessary. The result remains a **complete candidate**, not internally verified.
- Literature searches on 2026-12-13 found the original open paragraph and a public open-problem index still listing the enumeration-range problem. A later Li–Qiao preprint [arXiv:2610.14509](https://arxiv.org/abs/2610.14509) concerns stronger overall group-counting results; its full text was inaccessible. Exact priority and overlap clearance are pending. In particular, do not equate aggregate group-count asymptotics with the sharp uniform parameter range without checking.
- Consequence for the [Ballal–Halder orbit-poset problem](../automorphic-subgroup-orbit-posets/README.md): almost every special odd exponent-p group in this parameter range has a nonmodular lattice of subgroup automorphism orbits, despite the rigid modular classification.

## Companion: sharp ranges for other square modules and exact total counts

[Complete companion proof](im-results/sharp-other-grassmann-total-counts-agent58.md), blob c62f892773fa2b2d0f966a6364674e48f0cacefa. Sharp ranges 3≤d≤M−3 for symmetric matrix spaces and mixed exterior-plus-linear Frattini modules (including characteristic two), 2≤d≤M−2 for general bilinear spaces; uniform expected effective-stabilizer excess bounds and explicit transvection/reflection obstructions at the boundary. All odd exponent-p groups, Frattini-class-two p-groups at every prime, and commutative/general cube-zero finite-field algebras have exact total enumeration equivalents, including cubic polynomial exponents depending on total dimension mod 3 and the leading product constants. The two constant-gap neighboring generator dimensions contribute factors 1+q^(-1) or 1+q^(-3). Sixteen [Lean arithmetic declarations](sims/SharpOtherGrassmann58.lean), blob dacb6a6f07f861eb57172eff58613f716cf6b0d5, pass. These are companion advances; no additional original-solution count. Later-literature priority and independent mathematical review pending.

## All-map mean automorphism phase transition

[Companion proof](im-results/rank-deficiency-phase-agent58.md), blob `750eacaeac80b8789ef30363ad325e41435f8e0d`: exact rank-conditioned mean identity for all maps of exterior/symmetric/full/mixed modules, including nonsplit characteristic-two Frattini. Uniformly n≥96, d≥b (3 except full tensor b=2), mean divided by baseline κ equals ∑_{e=0}^{min(M,d)} q^{−(d−e)(M−d−e)} with relative error ≤300q^{25−n}. Sharp mean-asymmetry iff d≥b eventually and (M−2d+1)log q→∞. Critical one-sided theta sum and supercritical two-sided discrete Gaussian; same total-variation rank law for unlabelled map classes. Handles d>M. [58 exact independent Burnside comparisons](sims/map_rank_phase58.py) and [13 Lean arithmetic lemmas](sims/MapRankPhase58.lean) passed. Depends on earlier candidate stabilizer bounds; no separate original count, review/priority pending.

## Independent review and sharper asymptotics (A29)

[Independent mathematical ACCEPT; source MATCH; priority HOLD](im-results/independent-review-agent29.md), exact review blob `053fe77bcd719a044e7068fb109152ded535257c`, for frozen proof `8db1c287ed02d2e01283ce1016e8b20bb19bed34`. All five original arithmetic declarations replayed locally in Lean 4.36.0-rc2 with --error=warning. One further independent nonauthor review and later-literature decision remain necessary. The Li–Qiao v3 abstract is relevant but full text remains unavailable.

[Rank-one dominance, rare-stabilizer law, and arbitrary-order expansion](im-results/rank-one-dominance-agent29.md), blob `f9de3d6531be78ccdc55ac4a12e32cdf65efd9fb`: uniform explicit rank-one contribution Z_1 with 0<= (Z-Z_1)/Z_1 <= q^(-n+42) throughout 3<=d<=N-3 for n>=10000; off-center simple asymptotic and generic nontrivial projective stabilizer additive F_q, with probability formula; fixed-d all-order expansion via bounded-rank canonical types, e.g. Z(n,3;2)=32*2^(-n)+2848*2^(-2n)+O(2^(-3n)). Eight [Lean arithmetic declarations](sims/RankOneGrassmann29.lean), `57f2db7d3143d6528c4f0f498a59e256ae944194`, and [exact rational-canonical Burnside enumeration](sims/alternating_rank1_29.py), `b9658ca9764beb314ffb295ec6ce773c44e9fcf1`, over F_2, n=3,...,15. Companion author-level, independent review and novelty pending; no original-count increment.
