# Coatom enumeration on linear and (3,3)-regular Tanner graphs

**Status: complete analytic candidate for both explicit open restrictions; independent reviews and priority pending. No verified-count increment yet.**

Source: Jianshen Zhu, *Coatom Enumeration in Hypergraph Horn Functions: Rank-Three Representations of Horn Model Posets*, [arXiv:2608.06820v1](https://arxiv.org/html/2608.06820v1), 7 August 2026, Section 6. Zhu asks whether the non-OutputP result persists for linear 3-uniform hypergraphs (Tanner girth at least six) and whether it extends to exact (3,3)-regularity. The source establishes size-2/3 hardness (Theorems 4.7–4.9) and 3-uniform maximum-frequency-three hardness (Corollaries 5.12–5.13).

[Complete analytic proof](im-results/linear-regular-hardness-agent24.md) resolves the intersection: unless P=NP, no output-polynomial coatom enumerator exists even for **linear 3-uniform 3-regular** hypergraphs. Incremental coatom is NP-complete there (even valid-list promise), as is constrained extension with P empty and singleton N. The construction is an exact output-bijective reduction plus fourteen explicitly known internal stopping sets per three padded equality checks, with linear incidence blow-up. Its nine-element K4 core has seven minima; two such cores joined to three shared ports give the 21-element, 20-check absorbing cap. Every nonempty local stopping set contains a port-free minimal one. All source incidences are split into connected blocks with frequency exactly three, and divisibility gives groups of three two-edges to pad.

[Reproduction](sims/regular_stop_test.py): exact enumeration of 2,097,151 nonempty cap supports, 64 seeded whole reductions and 9,416 minima checks PASS. Proof does not rely on computation.

Independent review A and B should check local minima, regularization/linearity, exact global output identity, the source hardness and dated scoped novelty. Source v1 and its explicit concluding questions checked; initial priority search found no prior answer but remains provisional. Larger Tanner girth is a possible extension, not claimed.
