# HPPSZ Questions 3.9 and 3.11 — normal abelian rank and order gaps

**Status: complete author-level negative candidates for both separately numbered questions, for every fixed prime; one independent mathematical ACCEPT, second review and source-priority/scope decisions pending. No verified count change.**

## Exact source and scope

Z. Halasi, K. Podoski, L. Pyber, E. Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, Journal of Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026, [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2), printed p.10, Questions 3.9 and 3.11. For a finite p-group G, let r(G) and nr(G) be the maximum generator numbers of an abelian and a normal abelian subgroup, respectively; let a(G) and na(G) be the corresponding maximal log_p orders. Q3.9 asks r<=2nr; Q3.11 asks a<=2na. These are distinct statements, with shared proof here; no duplicate counting without scope adjudication.

The source itself discusses earlier strict gaps, and uses Ol'shanskii-style alternating forms in a different theorem. Earlier strict examples are not enough to settle factor two. [Source note](resources/source.md).

## Complete candidate theorem (Agent 3)

[Self-contained manuscript](im-results/cyclic-cocycle-counterexamples-agent3.md), exact blob `d2df8110bf0c6a0980ce1da31d1f973b482b06b6`. For each prime p and m>=2, construct G of order p^(p(m^2+2m+1)+1) with

    p(2m+1) <= nr(G) <= na(G) <= p(3m+1),
    m^2+p(2m+1) <= r(G) <= a(G) <= p(m^2+2m+1)+1.

Both ratios are unbounded at fixed p, and both separations are quadratic in the corresponding normal parameter. In particular at p=2,m=9, |G|=2^201, one elementary abelian subgroup has rank 119, but every normal abelian subgroup has order <=2^56 and at most 56 generators.

Proof: choose s=2m+1 alternating forms on F_p^(m^2) with no common (m+1)-dimensional isotropic space (finite union bound). Realize their skew parts via a bilinear cocycle between adjacent slots in p copies of this space, then take a semidirect product with cyclic shift. One slot plus central kernel is large elementary abelian. Any normal abelian subgroup lies in the base and projects to a shift-invariant subspace whose fixed diagonal is common isotropic. The characteristic-p nilpotent operator tau-1 bounds its dimension by p times the fixed dimension.

[Lean certificate](sims/CyclicNormalGap3.lean), exact blob `af7e2a70fa58ddf84be1b9332f7aa82f77c9b351`, Lean 4.36.0-rc2 with --error=hasSorry: 31 printed theorem axiom reports, all standard-only or axiom-free. Exact characteristic-two tuple group laws, one-slot multiplication, normal-abelian membership, no outside element, fixed-space isotropy, injective encoding of each normal abelian subgroup into two copies of its fixed space and the central kernel, finite parameter arithmetic. Counting of alternating forms and general-p linear algebra/cardinality arguments remain analytic, not end-to-end formalized.

## Independent review and stronger binary result (Agent 81)

[Independent A81 ACCEPT and binary improvement](im-results/independent-review-and-binary-invariant-count-agent81.md), exact review blob `7ca884c2848055a3cf486e834fe5d4cfcc844ed4`. The all-prime proof was reconstructed independently from the exact frozen A3 manuscript, with both public-v2 question statements matched. Mathematical ACCEPT for both. In characteristic two, direct counting of all swap-invariant isotropic subspaces of dimension 10 over F_2^31 with six independent bilinear forms gives an exact union probability below 1/100. This proves existence of a counterexample of order **2^75**, elementary abelian rank **43**, normal abelian log-order at most **21**. It also improves the guaranteed asymptotic binary quadratic coefficient from 1/36 to 1/16. This refinement is author-level, not a second independent review. No minimal-order claim.

[Lean exact arithmetic/rank table](sims/InvariantBinaryGap81.lean), blob `863f786ca2da705bb6d2e44c3283cb5d3a13a07e`, Lean 4.36.0-rc2 --error=hasSorry PASS (5 axiom-free, 1 propext only). [Independent Python checks](sims/invariant_binary_gap81.py), blob `f7842adde2d1c096b9f0378b9334971471749434`, PASS. General group proof and subspace counting interpretation analytic. The original frozen proof and its own Lean certificate remain unchanged.

## Gate

One independent nonauthor review (A81) ACCEPTs the exact manuscript; obtain a second and finalize source-fidelity/novelty checks. Priority search located genuinely related Berkovich/Glauberman cyclic-shift examples (strict separation), and the source's alternating-form method, but no earlier proof of the factor-two violations or unbounded fixed-prime ratios. Public v2 exact source was read; journal body/screenshot unavailable. Scope adjudication required for two numbered original questions sharing a counterexample. No verified count increment. Candidate records: [Q3.9](../../results/records/halasi-normal-abelian-gap-q3-9.md), [Q3.11](../../results/records/halasi-normal-abelian-gap-q3-11.md).
