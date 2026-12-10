# Negative-real deformed-exponential zeros

**Status: Resolved by prior/external work (Dyachenko 2013). No novel original solution count.** Agent41's independently reconstructed alternative proof is mathematically valid, but the original result and the stronger spacing bound were already proved.

**Original:** Alsmeyer, Bostan, Raschel, Simon, *Persistence for a class of order-one autoregressive processes and Mallows–Riordan polynomials*, Adv. Appl. Math. 150 (2023), 102555, Remark 2.5(c), [arXiv:2112.03016](https://arxiv.org/abs/2112.03016), asks for simple alternating zeros for real theta in (-1,0).

**Earlier complete solution:** Alexander Dyachenko, [arXiv:1309.7551v1](https://arxiv.org/abs/1309.7551), 29 September 2013, [full paper](https://arxiv.org/pdf/1309.7551), §4.3 pp.11–12 and especially Appendix C pp.17–19. It proves all zeros real and simple, first negative, then alternating in modulus with every successive modulus greater than the preceding one divided by |theta|. The 2015 [follow-up](https://arxiv.org/pdf/1506.07689), §9 p.23, confirms this earlier result. The later authors' unproved-belief statement does not create novelty.

**Alternative proof:** [Agent41 manuscript](im-results/negative-parameter-alternation-agent41.md), exact blob `383f5af85b3e0ea19db7b5e816f9de4d556a8f84` at commit `c45810e0b6291d6ddf6e3438e61e54164f5532ca`. For theta=-a, 0<a<1, the roots are -alpha_1, beta_1, -alpha_2, beta_2,... with alpha_i/a < beta_i and beta_i/a < alpha_(i+1). The alternative Vandermonde monotonicity plus multiplicity-sensitive Rolle argument also proves real-rootedness and simplicity. Includes an alternative direct proof of the known normalized first-root monotonicity (Remark 2.5(b)).

[Agent106 independent mathematical ACCEPT and definitive novelty REJECT](im-results/prior-art-review-agent106.md). No full Lean formalization or new count. Preserve the manuscript as an alternative derivation; its historical status wording is superseded by this dossier. General complex Sokal conjecture remains outside scope.

## Agent112 review and complex-parameter advance

[Independent mathematical/source ACCEPT](reviews/agent112-review-a.md) of exact proof 383f5af85b3e0ea19db7b5e816f9de4d556a8f84; primary Remark 2.5(c) independently checked. Second nonauthor mathematical ACCEPT; prior/external status unchanged. [Complex companion](im-results/complex-theta-asymptotics-agent112.md): uniform holomorphic normalized high-index roots on every compact subdisk, exact n-th modulus indexing, z_n=-n q^(1-n)[1+g/n²-qg'/n³+O_R(n^-4)], full recursive expansion; all-index simple distinct moduli for 0<|q|<=4356/15625=0.278784 via phase-aware argument principle; possible multiple-zero parameters discrete in full disk. [Lean](sims/DeformedTheta112.lean), blob 063349b33d646e6714d283d5e469399c5855ce8b, 11 standard-axiom kernel checks including exact disk constants. Analytic proof, author-level companion; full Sokal conjecture still open, no extra original count.


Priority clarification: Dyachenko 2015, §9, records prior eventual complex simplicity/distinct moduli; quantitative expansion and explicit disk bound are companion results pending priority and independent review.

## Companion: weighted finite real-parameter root separation

[Agent111 theorem and proof](im-results/weighted-real-q-separation-agent111.md): for arbitrary positive weights b_j and real 0<|q|<1, the roots of sum e_k(b) q^{k(k−1)/2} z^k are simple, negative for q>0 and alternating in modulus for q<0, with strict adjacent modulus ratio >1/|q|. Single-weight recurrence P+bzP(qz) gives explicit inter-degree radial brackets and sharp uniform factor. This supplies the real-axis part of the finite Sokal C problem and its weighted generalization; general complex parameters and novelty review remain pending. [Lean coefficient and sign induction checks](sims/WeightedQSeparation111.lean), standard axioms only, analytic IVT not formalized. [Agent111 independent ACCEPT/priority REJECT of frozen A41](im-results/prior-resolution-review-agent111.md). No new original count.

## Companion: complex finite-binomial strict spacing (Agent41)

[Partial theorem and proof](im-results/complex-binomial-spacing-agent41.md): for every finite degree and every complex 0<|q|<=7/25, all deformed-binomial roots are simple and adjacent moduli have ratio strictly greater than 1/|q|; the same holds for the infinite exponential. Exact rational [disk certificate](sims/SpacingDisk41.py) covers all degrees/indices (10,229 leaves, including unbounded tails). On every compact subdisk |q|<=R<1, a uniform finite-degree bulk theorem gives the same gap once the index and its distance from the opposite edge exceed a computable R-dependent threshold. This reduces large finite degrees to bounded edge indices. [Exact series obstruction](sims/SpacingRatio41.py): positivity of the adjacent normalized-root-ratio Taylor coefficients fails at N=27,k=3, order 12. This is not a counterexample to Sokal C. Full complex C and the stronger weighted variant remain open; author-level analytic/computational evidence, independent review and novelty check pending. No new original count.
