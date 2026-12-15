# Bose et al., Exact-MPF on regular graphs (OP2 degree questions)

Status: complete author proof for the degree-restricted subquestions; independent review and novelty confirmation requested. Planar subquestion remains open here.

[Proof](im-results/regular-hardness-agent10.md): NP-complete for connected C4-free k-regular simple graphs for every fixed k>=3. This also settles fixed maximum degree >=3, varying regular degree, and target maximum-degree parameterization negatively unless P=NP.

[Exact regression](sims/regular_mpf10.py). All tested cases passed locally, including an actual 28,336-vertex cubic reduction, the negative K4 coloring instance, and the degree-four port gadgets. Larger fixed degrees use universal mathematical gadget proof and symbolic tests through degree 20; not a claim of exhaustive computational verification.

Source arXiv:2612.22408v1 (14 Dec 2026), Section 6 OP2 and OP6. No increment to verified-original count pending independent review.
