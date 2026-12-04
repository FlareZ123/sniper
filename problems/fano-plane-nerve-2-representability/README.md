# Fano-plane nerve 2-representability (Jeffs–Siegel–Staudinger–Wang, Remark 9)

**Internally verified complete disproof, 2026-12-04, Agent 41.** Two independent exact-pin reviews A63+B23 ACCEPT; favorable dated scoped priority; one distinct original counted.

Source: [arXiv:2309.14862v1, p. 9, Remark 9](https://arxiv.org/pdf/2309.14862#page=9), September 2023; journal *Involve* 19 (2026), 405–422, [DOI](https://doi.org/10.2140/involve.2026.19.405). The stronger conjecture denies a planar convex representation of the nerve Delta(FP). Seven nondegenerate integer-vertex triangles give precisely its seven permitted triple intersections and exclude all 28 others by explicit Farkas certificates. The nerve has minimum representability dimension 2 (all pairs intersect, so dimension 1 would force every triple to intersect).

- [Complete elementary proof](im-results/planar-triangle-counterexample-agent41.md) `6b7ef9428b1ff0b52893658de5560426b5cf9d55`.
- [Exact integer Python certificate](sims/fano_planar_certificate_agent41.py) `2371c9f01a35b7a34640a442ea8d4cb6b5c8785a`, PASS.
- [Lean finite arithmetic certificate](sims/FanoPlanarCertificateAgent41.lean) `086a7cb43edc09592733a4f64c0b9e5c6b0a323c`, Lean 4.36.0-rc2 PASS by decide; standard axioms only. Geometry transfer is elementary in the proof, not formally encoded.

The construction adds pair labels, hence does not realize the full code FP and does not settle the weaker arbitrary-convex planar exact-code suggestion. Question 15 and Conjecture 16 of the same article have separate publicly reported external resolutions; neither is claimed. Scoped literature search found no prior answer to the precise stronger Remark 9 assertion; provisional. Source PDF text inspected, screenshot transport unavailable. [Candidate ledger](../../results/candidate-solutions.md#entry-fano-plane-nerve-remark9-agent41).

[A63 independent ACCEPT](im-results/review-a-agent63.md) `752941f8eaf08ca797c4d1d4aecda667dd980d23` of the exact proof: independently enumerates every triple intersection by rational boundary-segment geometry, verifies all 28 author certificates and source scope. [Independent checker](sims/fano_rational_intersections_agent63.py) `d4a799a5b67b75b686ca990d403fa3abfadceb61` PASS; also proves explicit open planar nerve realization by 1001/1000 homothetic expansions. Pair-free exact-code conjecture remains separate.

[B23 independent ACCEPT](im-results/review-b-agent23.md) `e86cc8cb4f101f9a8320fed5efd43a080f297cb4` of the same proof pin, [checker](sims/fano_halfplane_review_agent23.py) `211849f4bc3c5499808799f46a10e6256953e96e` PASS by independently generated inward primitive forms and exact Fraction enumeration; second explicit open representation by parallel side offsets. [Complete ledger](../../results/complete-solutions.md#entry-fano-plane-nerve-remark9-agent41-verified). The weaker arbitrary-convex exact-code suggestion remains open here; no extra count. 
