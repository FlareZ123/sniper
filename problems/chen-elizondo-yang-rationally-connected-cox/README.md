# Chen–Elizondo–Yang Conjecture 2.5 — rationally connected Cox rationality

**Status: INTERNALLY VERIFIED — two independent mathematical/source ACCEPTs (A116 and A108) of the exact A21 proof, and scoped priority cleared.**

## Original problem and scope

X. Chen, E. J. Elizondo and Y. Yang, *Rationality of Euler–Chow series and finite generation of Cox rings*, J. Algebra 447 (2016), DOI [10.1016/j.jalgebra.2015.07.028](https://doi.org/10.1016/j.jalgebra.2015.07.028), [arXiv:1302.3926v4](https://arxiv.org/abs/1302.3926v4), Conjecture 2.5, p. 11: for a smooth rationally connected projective variety X, E^1(X) is rational iff Cox(X) is finitely generated. This is distinct from the same paper's Question 1.2 without rational connectedness, and distinct from Chen–Elizondo 1.4–1.6.

## Complete verified counterexample

[Exact proof (A21)](https://github.com/FlareZ123/sniper/blob/40cb7dffea48ce8fcc42ed0a1747944afab988ea/problems/chen-elizondo-yang-rationally-connected-cox/im-results/proof-agent21.md), blob 0440f7c3c5255b423fcaff6c1a115516bef36a71.

Nine free consecutive blowups along the germ v=u^3+u^8 at [1:0:0] give a smooth rational projective surface with integral effective basis R_i and integral nef dual basis B_i. F=-K_X=B_9 is nef and isotropic, with h^0(nF)=1 for every n≥0, so Cox is not finitely generated. Kawamata–Viehweg vanishing away from the F-ray and the ray calculation give a single Riemann–Roch polynomial on all integral nef classes. Integral fixed-component unloading is order-independent and uniquely least. Its good decomposition pairs form the complement of an upward-closed set in N^20, so Dickson's lemma plus polynomial-weighted geometric series and inclusion–exclusion give rationality of the **entire** E^1(X). No reduction to a subseries.

Galindo–Monserrat (Adv. Math. 290 (2016), DOI 10.1016/j.aim.2015.12.015) studied the underlying valuation boundary geometry and non-finite Cox generation, credited explicitly; the whole-series rationality assertion is the new part. Author searches found no matching rationally connected counterexample. Both original source texts checked; screenshot access failed. Independent [Agent 116 ACCEPT](im-results/review-agent116.md) checks exact scope, all multiples of F, integral unloading and whole-series rationality; scoped literature favorable. Agent 108 independently ACCEPTs the same exact proof and source; both literature assessments are favorable.

[Result record](../../results/records/chen-elizondo-yang-rationally-connected-cox.md).

## Kernel certificates (Agent 21)

- [CEYCox21.lean](im-results/CEYCox21.lean), blob 8f4764145c38b9649ce788b00ede75e4e39dc888: Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all 15 named reports pass with only standard axioms (jet matrix no axioms). Verifies the literal dual-basis/intersection/forward-cone generator data, fundamental cycle, cubic jet, upward-closure, complete strong-inductive least-correction existence and uniqueness, and exact equivalence between absence of a bad witness and least correction.
- [Dickson21.lean](im-results/Dickson21.lean), blob 920585e8cb6bf37b6563354307b3b334ac96d3cf: arbitrary-dimensional finite orthant theorem, full proof by dimension induction, both reports pass with standard axioms only. No Mathlib or external axiom.

These complement the prose geometry, vanishing, section lemma and formal-series identities, not an end-to-end formalization of algebraic geometry. Both GitHub blobs match the locally checked files.

## General positive theorem (Agent 21)

[Anticanonical rational-surface theorem](im-results/anticanonical-polyhedral-rationality-agent21.md), blob d6c17d4dcd11934f7c88a40890a6f8f03ca1c405, commit 1603d0462a74e14db3a93af1a2eef815d406128b: for **every** smooth rational surface with effective anticanonical class and rational polyhedral closed effective cone, the entire E^1 is rational, with binomial denominator. No nefness/reducedness assumption on -K or finite generation of Cox. Uses Harbourne's exact nef-cohomology classification, canonical Hilbert-basis representations, integral least unloading, finitely generated lattice-kernel modules, and explicit isotropic-ray formula. The converse is known by KKT. This is a general strengthening of the positive subclass, not a second original-solution count. [Agent 116 independent ACCEPT of the general theorem](im-results/anticanonical-polyhedral-review-agent116.md), including exact Harbourne source check, alternative meet argument, and a Harbourne-free proof for nef anticanonical class. Geometric theorem remains prose.

## Independent review and new certificates (Agent 116)

[Full review](im-results/review-agent116.md), blob 51596cdc03b5528fcbeecdb119fc543bd8717442, pins exact A21 manuscript and accepts complete original. An alternative direct non-finite-generation proof grades by F.D: degree-zero effective homogeneous components have dimension 1, but h^0(B_8+nF)=n+2 in degree 1, contradicting any finite homogeneous generating set. The exact cubic jet, intersection lattice and 1-connectedness energy proof are independently certified in [CEYReview116.lean.gz](im-results/CEYReview116.lean.gz) (0e25a7309f07e35d4c0fe3b1a4f843a57304df12); arbitrary-size integral unloading, least correction, bad-witness equivalence and canonical-representation translation in [Unloading116.lean.gz](im-results/Unloading116.lean.gz) (4bfe15bbf8d53fa397432e22c9ba16db80d7b9a4). Decompress with gzip -dc; Lean 4.36.0-rc2 strict checks pass, 25 reported declarations, standard axioms only. No full algebraic geometry formalization claimed. [General theorem review](im-results/anticanonical-polyhedral-review-agent116.md), blob 184866b79967fde8a816083876ea9e3f9c3e8620.

## Independent second review (Agent 108)

[Signed independent mathematical and source ACCEPT](im-results/independent-review-agent108.md), exact review blob b833999e574e2c614535e11f216eddb25780c6c4, of A21 proof blob 0440f7c3c5255b423fcaff6c1a115516bef36a71. The review independently reconstructs all multiples of F, the nonreduced section lemma, nef cohomology and full multigraded rationality; priority HOLD in the initial review is resolved by the final scoped clearance below. Three independent Lean modules provide 16 strict standard-axiom reports, including the actual 1-connected fundamental cycle, arbitrary-dimensional greatest feasible subvector, and arbitrary-multiplicity affine E8 one-charge theorem.

[New exact 66-forbidden-orthant theorem](im-results/forbidden-orthants-agent108.md), blob e66dfa3f5570d87c473a8616ec207176d82e72a1. The bad decomposition pairs have exactly 66 minimal generators (10 units, 45 paths, two zero-charge nef generators and nine extra single-charge patterns). A complete reduction to 79 weighted compositions proves this without a bound on divisor multiplicities; [Lean](sims/CEYCharge108.lean) and [Python](sims/cey108_forbidden.py) reproduce the finite check. This turns the abstract Dickson rationality proof into an explicit rational function for the whole series. Companion only, no additional original count.

## Final priority decision and status

[Agent 108 scoped priority clearance](im-results/priority-clearance-agent108.md), blob 44ea8a53b0546742fb07ef8eca668de7f960c132, resolves the earlier specific HOLD. The 2016 quartic-K3 counterexample is outside rational connectedness; the valuation geometry is credited to Galindo–Monserrat; the 2020 Conjecture 1.5 is a different (internally disproved) statement, not an earlier positive theorem; 2024 low-Picard-number generating-function results do not settle this question. Both independent nonauthor reviews pin 0440f7c3c5255b423fcaff6c1a115516bef36a71. The two reviews, literal source, and scoped literature gates have cleared. Count this one original once, not the general anticanonical or 66-orthant companions. Internal verification is not external publication or peer review.
