# HPPSZ Q3.2 — the second omega layer of a p-central linear group

**Open for research.** Exact source: Halasi–Podoski–Pyber–Szabó, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Q3.2 (printed p.7): for p-central G≤GL(n,p), is |Ω₂(G)/Ω₁(G)|≤p^n? Their p-central convention is Ω₁ central for odd p, Ω₂ central for p=2.

## Current evidence

- The p=2 branch is prior-implied by centrality of Ω₂ and the source's Theorem 1.14. For odd p, H=Ω₂(G) has class ≤2, exponent ≤p², and central pth powers. The pth power homomorphism identifies the second omega quotient with H^p.
- [Exact central-derived Jordan dimension theorem](im-results/central-derived-jordan-dimension-agent99.md): any central element c in the derived group with largest Jordan block L requires dimension at least sum_{k≥0}(L−sum_{j=1}^k p^{v_p(j)})_+. A truncated Newton polynomial module attains equality for every p,L, even for one commutator in a class-two group. In particular n≥p(p+1)/2 if L≥p. Independent review pending.
- [Same proof, sections 2–3](im-results/central-derived-jordan-dimension-agent99.md#2-a-central-augmentation-criterion-for-additive-pth-powers): for class-two H with (c−1)^{p−1}=0 for every c∈[H,H], the central augmentation ideal has zero (p−1)st power and the pth-power map on the group augmentation algebra is additive. Applying Agent35's additive-power rank argument proves Q3.2 for this subclass, including every n<p(p+1)/2. The dimensional guarantee of additivity is sharp; the sharpness example does not disprove Q3.2.
- General odd-p case remains open. No original-question record or count increment.

Related but distinct: [Q3.4 on Frattini rank](../halasi-pcentral-frattini-rank/README.md), [Q3.1 on high-exponent sections](../halasi-linear-pgroup-high-exponent-sections/README.md). Their counterexamples do not automatically answer Q3.2. Need independent review and external priority decision for the new structural theorem.
