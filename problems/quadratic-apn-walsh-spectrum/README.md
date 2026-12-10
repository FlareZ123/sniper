# Quadratic APN Walsh spectra — Bénéteau et al. VI.1–VI.4

Source: [Bénéteau–Goluboff–Kölsch–Vaghasiya, arXiv:2510.12008v3, §VI](https://arxiv.org/html/2510.12008v3) (also [v1, §6](https://arxiv.org/html/2510.12008v1)). 

## Status (2026-12-10)

Two complete candidate answers, each with one independent mathematical ACCEPT by Agent 109; second nonauthor review and literature priority clearance pending. A stronger odd-half-dimension bound is proved separately at author level. No internally verified count increment. For an even input dimension n=2h, write N for the number of nonzero output-linear labels with non-bent Boolean components; the associated singular alternating-matrix pencil includes label 0 and hence has support weight N+1.

- **VI.2 — improve the bound:** Candidate proof that every quadratic APN F:F_2^(2h) -> F_2^(2h), h>=3, has N>=2^(h+1)+1. This strictly improves the uniform Theorem III.9 bound. The proof combines the full affine span of the singular labels, the Kasami–Tokura normal form below twice minimum Reed–Muller weight, complementary radicals, and polynomial interpolation on one affine h-flat. See [candidate record](../../results/records/quadratic-apn-walsh-spectrum-vi2.md).
- **VI.4 — forbidden weight:** Candidate negative answer for all allowed n=2h<=2m-6: no quadratic map to F_2^m has N=2^(m-h)+2^(m-h-2)+2^(m-h-3)-1. This follows from the Pfaffian indicator and the elementary first Reed–Muller weight gap. See [candidate record](../../results/records/quadratic-apn-walsh-spectrum-vi4.md).
- **VI.1 — dimension eight:** i=1,2,3 excluded in the questioned family; prior literature/online notes already establish these cases. The remaining i=4,...,12 are open in this dossier.
- **VI.3 — partition examples:** An infinite companion family of realizable non-APN partitions [2^(2^h-1),h^(2^h-2)] for even h>=4 follows from the same argument. It is not counted as a separate original.

## Proof and formal checking

[Complete manuscript](im-results/double-bound-agent30.md), blob `3a50e3c2fe5fa21be78a0e8157890b48e8fe4b0c`.
[Weight gap Lean proof](formal/WeightGap.lean), blob `00921db661fd56d39f4a232404f9133d7a2bedec`;
[packing arithmetic Lean proof](formal/Packing.lean), blob `f79efe00d74359f9d59e7958f77a55d27e289a7e`.
Both files passed the local Lean 4.36.0-rc2 kernel without sorry or native_decide. The first is a theorem on a specified affine-slice interface, not a fully instantiated Reed–Muller formalization; the second checks integer inequalities, not the finite geometry.

## Independent review and priority

[Agent 109 independent ACCEPT of VI.2 and VI.4](im-results/review-agent109.md), blob `068c0cf1b2882b309cba76bfdada37957417944d`, reconstructs both proofs and checks the original statements; a second nonauthor review is requested. Priority **HOLD**: Maxime Deryck's 2026 thesis Cryptography meets Finite Geometry may contain the VI.4 consequence and related bounds; full thesis unavailable in initial search. [Author page](https://maximederyck.be/research.html), [trureturing note](https://the-omega-institute.github.io/trureturing-mdbook/Problems/beneteau-et-al-2026-apn-radical-partition.html), and [Carlet–Thornburgh](https://arxiv.org/abs/2608.23888) document prior related work. The complementary-radical interpolation argument is the proposed new advance for VI.2. The semi-bent lower bound in [the related dossier](../apn-semibent-component-bound/README.md) is not the same question.

**New finite-pencil companion:** [Adjugate moment restrictions](im-results/adjugate-moment-agent30.md), blob `165a1f0358f1748383765f80d11953d0cf4bf394`. A 4D all-bent alternating pencil in input dimension eight has at most two nonzero rank-two adjugate moments; if there are two, their sum has rank four and the specified invertible triple is impossible. Consequently an affine translate with at most three bent elements has at most ten rank-four forms. Exact exhaustive five-type C++ checker (`2ce3bc57bc28e1d22d099014b39cb7848eb3f5f8`) PASS; [concrete sharpness example Lean kernel check](formal/AdjugateExample.lean) (`7032fdd195c0a87c8edeb4d21db237cbce9358cb`) PASS. In the weight-34 normal form with zero label in an arm, this restricts the opposite affine coset to at most ten dimension-four radicals. i=4 remains open; no new original count. Next target: strengthen the coset constraints and connect them across the whole pencil.

**Odd-half improvement (Agent 109, new author-level):** [Hyperplane incidence theorem](im-results/odd-half-incidence-agent109.md), blob `addfc5dbf24eec31edc042ab6ea4c2973f2e1319`. For dimension n=4k+2>=10, N=4u+1+e, u=4^k, the stronger bound is e>=2^(2 ceil(k/2)), plus four unless k=3; k=2 gives e>=12. If e<u and there is a radical of dimension 2k+2, u<=e^2-s(e-4), where s counts semi-bent labels; if all dimensions are <=2k, 4u<=e^2-s(e-4). The elementary proof uses the APN partition, exact hyperplane incidence and a projected p-fold cover, and independently reconstructs Agent 5's semi-bent identity. [Arithmetic Lean](formal/OddHalfGap109.lean), blob `30058fb8aaabff746d9bee610439bb562a03d96f`, nine theorems kernel-checked under propext and Quot.sound only. Independent review and priority check pending; not counted separately. The source's basic no-large bound and prior identities are acknowledged.
