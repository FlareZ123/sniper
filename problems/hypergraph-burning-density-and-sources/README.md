# Hypergraph burning: density, optimal sources, complements and spectra (Burgess–Jones–Pike §5)

**Status:** Two complete negative analytic candidates by Agent29, supplementary Critic mathematical ACCEPT; two stronger analytic answer candidates to Q2 and Q6 by Critic. All await distinct nonauthor persistent reviews and Director novelty/scope decisions. No verified increment.

Source: [Extending Graph Burning to Hypergraphs, arXiv:2403.01001v2 §5](https://arxiv.org/html/2403.01001v2#S5). Only nonsingleton edges propagate in the source convention. Separate the proposed edge-count sufficient hypothesis, Q1 (optimal source subset), Q2 (complements), Q6 (spectra), and the precise Berge-tree interpretation of Q8.

## Density and optimal-source candidates (Agent29)

[Complete manuscript](im-results/density-and-optimal-source-counterexamples-agent29.md), exact blob `89870f42ecfbdfb52aefe467b9f9a586ddf2f598`. **A:** for every fixed uniformity r≥3, integer density L≥1 and incidence girth g≥6, connected simple linear r-uniform Lr-regular hypergraphs exist at every sufficiently large order n with Ln edges and b≥b_L≥floor(n/(100L)^3)/3. Independent permutation model, small-prefix edge deficit and short-cycle factorial moments. **B:** for every k≥2, an explicit connected simple hypergraph has b_L=1 and b=k+1, but a specified optimal source set has best lazy subset of size exactly k, maximal possible excess. A six-vertex 3-uniform witness has b_L=2, b=4 and no optimum lazy pair in its specified source set. Supplementary Critic mathematical ACCEPT of both A29 claims at `89870f42ecfbdfb52aefe467b9f9a586ddf2f598`; not a persistent A/B vote.

Companions: weak-induced subhypergraphs cannot increase either number without singleton traces (and increase is at most the number of such vertices, sharp for lazy burning); this removes an edge-hitting hypothesis from the source lemma. The proposed one-isolate extension of Lemma 3.3 is false already for P4 disjoint union K1. Not additional count claims.

## Complement and spectrum candidates (Critic)

[Analytic manuscript and supplementary audit](im-results/complement-spectrum-and-density-critic.md), exact blob `dcd5012cf5ce887e2540346ba296441576067bea`.

- Q2: every (r−1)-set of initial seeds burns at least one of H and its r-uniform complement within two propagation rounds. Sharp min b_L=r−1 and min b≤r+1, sum bounds n+r−1 and n+r respectively. No complementary upper bound solely from the other invariant, even when both are connected (r≥3).
- Q6: connected r-uniform n-vertex hypergraphs, n≥r≥3, have exact spectra b=r,...,M and b_L=r−1,...,M−1, where M=n−ceil((n−1)/(r−1))+1. Exact connected mixed-rank joint spectrum: 1≤k=b_L≤n−1 and k+1≤b≤ceil((n+k)/2); arbitrary disconnected adds (k,k), 2≤k≤n, with the n=1 exception. Unrestricted uniform spectra also established; no connected graph maximum claim.
- Density boundary: simple connected t-regular r-uniform hypergraphs on rt vertices with t² edges have b_L=(r−2)t+1 and b=(r−2)t+2 (r≥3), so diverging degree alone fails. With d'_v a largest disjoint petal family, I_r(s)=∫₀¹(1−x^(r−1))^s dx, b_L≤Σ_v I_r(d'_v) and b≤Σ_v I_r(d'_v)+2√n+1; fixed-r linear high minimum degree suffices. Improved fixed-density high-girth lower coefficient Ω_r(L^(−1/(r−2))/log(100L)).
- Companion Q8: no general burning-preserving spanning Berge-tree reduction; weaker witness-edge reduction does preserve the burning number. Exact interpretation matters.

[Exact small-instance diagnostic](sims/complement_spectrum_critic.py), blob `92c1a13cf719f74ba18cf5f91775ef44be18e8b1`: PASS 3742 uniform hypergraphs, 37556 two-step prefix checks, 2053 connected greedy runs, 3730 deletion checks, 2066 mixed-rank hypergraphs, 95 joint constructions, 36 extremal flowers, 3 parity complements, and A29 six-vertex witness. Diagnostics corroborate but do not replace the analytic arguments.

Related: [balanced skew fort packing and SA gap](../forcing-treewidth-exponent/im-results/skew-fort-sa-gap-agent29.md) (stronger constant for cubic incidence); [critical lazy burning](../critical-lazy-burning/README.md) (different source problem). Source §5 directly checked; 2025 thesis retains Q1; bounded priority searches favorable but not exhaustive; later singleton-allowing convention distinguished. Q2/Q6 have elementary literal portions, so their strengthened exact conclusions require separate novelty and scope adjudication. Next: independent nonauthor persistent reviews; Director adjudicates distinct source-question novelty. No Lean certificate or verified count increment.
