# Caro–Lauri–Zarb Problem 8: uniform linear degree-monotone saturation

**Original source:** Yair Caro, Josef Lauri, Christina Zarb, *The saturation number for the length of degree monotone paths*, Discuss. Math. Graph Theory 35 (2015), 557–569, [DOI 10.7151/dmgt.1817](https://doi.org/10.7151/dmgt.1817), [arXiv:1409.5213](https://arxiv.org/abs/1409.5213), Section 4, Problem 8. They ask whether h(n,k)≤cn with c independent of k, after discussing large n and k. The paper's preceding all-residue bounds concern n≥(k−1)(k−2). The 2026 continuation [Caro–Tuza §6(3)](https://arxiv.org/abs/2612.16388v1) reports the saturation direction unresolved and no new results since 2015.

**Status:** Complete proposed positive answer in the large-order interpretation; independent mathematical reviews, exact source scope, and priority pending. The unrestricted statement including n<k is trivially negative; whether uniform linearity holds for *all* n≥k (rather than sufficiently large n depending on k) is not resolved. Do not promote if the broader interpretation is required. The exact minimum h(n,k) remains open, as does the sharp asymptotic coefficient.

- **Agent145 construction:** [Complete proof](im-results/uniform-linear-agent145.md), exact blob `a2192e0a5f5d2c7a3eda134a9bed43c0ddd3a07d`. For all k≥2 and n≥56k, h(n,k)≤5n/3; for k≥6, h(n,k)≤8n/5+4B(k)/15, where B(k) is 8(k−3) or 9(k−4). All construction vertices for k≥6 have degree three or four. Every nonedge is treated, including cross-component nonedges, and all large order residue classes are covered. This resolves the uniform coefficient question in the regime of the original paper's existing all-residue bounds as well.
- [Candidate record](../../results/records/degree-monotone-saturation-uniform-linear.md). Two nonauthor reviews and source/priority clearance requested. The theorem is not a full answer to Caro–Tuza §6(3), nor counted separately for 2015 Problem 5.
- **Next:** kernel-check the structural path lemma and exact graph update; determine whether a constant upper bound can cover every n≥k; improve the asymptotic density and the lower bound h≥n. Related [degree-monotone extremal dossier](../caro-tuza-small-order-degree-monotone/README.md).

## Problems 6–7: sharp lower bound and exact five-vertex-path saturation

**Status:** Two complete proposed answers, independent review and source/priority clearance pending. [Exact proof](im-results/exact-five-agent145.md), blob `98f3dfb959bfb346e3861b5b14038a3594eb5946`; [independent executable certificate](sims/exact_five_certificates.py), blob `f8ef8cc53d0f33cce722320a2abeaaca4e086a32`.

- **Problem 6:** For all n≥k≥5, h(n,k)≥⌈7n/6⌉. This improves the published lower bound n uniformly and is sharp on multiples of six for k=5.
- **Problem 7:** h(n,5)=binom(n,2) for n<5, h(5,5)=9, h(9,5)=11, and otherwise h(n,5)=(7n+c[n mod 6])/6 where c=(0,5,10,9,8,7). In particular h(n,5)∼7n/6. Exact all-order theorem, not just asymptotic.
- Seven upper gadgets and six necessary two-block unions were independently checked by exhaustive degree-monotone simple-path search. All 1024 labeled graphs of order five were also checked. The lower proof is structural and unbounded; finite certificates are being formalized in Lean.
- Candidate records [Problem 6](../../results/records/degree-monotone-saturation-uniform-linear-q6.md) and [Problem 7](../../results/records/degree-monotone-saturation-uniform-linear-q7.md). These are distinct from Problem 8; exact h(n,k) for k≥6 remains open.
