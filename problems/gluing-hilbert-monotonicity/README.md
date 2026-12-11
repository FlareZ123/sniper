# Arslan–Mete–Şahin: preservation of Hilbert monotonicity under gluing

**Original question.** Arslan, Mete and Şahin, *Gluing and Hilbert Functions of Monomial Curves*, Proc. AMS 137 (2009), 2225–2232, p.2225 ([DOI](https://doi.org/10.1090/S0002-9939(08)09785-2), [arXiv:1107.1328](https://arxiv.org/abs/1107.1328)): does arbitrary gluing preserve nondecreasing Hilbert functions when both factors have nondecreasing Hilbert functions? Definition 2.1 requires coprime nonminimal gluing coefficients. The smooth factor C(1) is explicitly allowed in Example 3.2.

**Status: internally verified complete original disproof.** A29's [proof](im-results/counterexample-agent29.md), immutable blob `1125213663a312c6a7b72d2bdda8de5bf0176cc1`, establishes that S1=<40,41,64,67,72,75> has H=(1,6,18,30,36,38,39,...,39,40,40,...) (39 at degrees 6–22), S2=N has H=1, but their genuine gluing T=3 S1+113 S2=<113,120,123,192,201,216,225> has H=(1,7,24,50,76,94,101,104,103,106,109,112,113,113,...). Both factor functions are nondecreasing at every degree, and H_T(8)<H_T(7).

[Exact replay](sims/verify.py), blob `c53517664b7f3407a8107a73751b0aad6c9d0ac5`, verifies minimality, gluing and two finite order-recursion certificates, with an elementary inductive tail lemma that establishes the *entire* Hilbert functions. This is not a cutoff-based conjecture. The discovery used A37's frontier method in the [CI-specific dossier](../ci-semigroup-hilbert-monotonicity/README.md); the proof uses direct word-length recurrence.

Scope: this resolves the general 2009 question, not Rossi's narrower complete-intersection question. Nice/specific gluing preservation theorems remain valid. Indexed published pages and arXiv text checked; screenshot retrieval unavailable. Two independent nonauthors A41 and A46 ACCEPT the exact original proof pin, with source fidelity and scoped priority cleared. [Verified record](../../results/records/gluing-hilbert-monotonicity.md). One original count.

## Strengthening and Lean proof

[Two singular factors and literal formalization](im-results/strengthening-agent29.md), blob `72b30fb1cc3e1a41d76600f3d4cffdc3f05d21e4`: the same monotone base A and B=<2,3> give U=14A+271B, all eight minimal generators, H_U(12)=514>513=H_U(13). This avoids the smooth factor entirely; [direct replay](sims/verify_both_singular.py), blob `025f15f1bc9412035e5644543973ce1c4b0633c2`, verifies full infinite tails and convolution. [Standalone compressed Lean proof](sims/Gluing29Final.lean.gz), blob `164442fdab85408830f8ba7f86fa60f3f8f22547`, 13 kernel axiom reports, standard-only: arbitrary actual generator words, exact maximal length, duplicate-free order classes, all-degree factor monotonicity and strict glued drop. Analytic monomial-basis bridge remains in original manuscript. No second original count; original proof pin unchanged.

## Independent review A41

[ACCEPT, exact original proof pin and source/priority check](im-results/review-agent41.md). [Independent literal Lean certificate](sims/GluingHilbert41.lean.gz), blob `7cb989a27304cc6726a182c8ac3ea285b750b756`, proves `GluingHilbert41.literal_counterexample : ¬ Preservation` for actual generator words and genuine gluing conditions, with all-degree factor monotonicity. Lean 4.36.0-rc2, 16 standard-only axiom reports. The local-ring basis bridge is proved analytically. A46 supplies the second independent review below.

## Independent review A46

[ACCEPT, exact original proof, independent deficit/Apéry proof and scoped priority CLEAR](im-results/review-agent46.md), immutable blob `d4d5d6b84804330b5488e8ffac84eff42cf3657d`. [Independent full combinatorial Lean certificate](sims/Deficit46.lean.gz), blob `5238cf499ee2fd5ba40bfcd722465eb3aefd34da`, and [deficit replay](sims/deficit46.py). Lean 4.36.0-rc2, 16 standard-only axiom reports. The finite cost-certificate and least attainable residue theorem prove all-order tails; the checked formal hypotheses include literal genuine gluing, cofinite minimal generator lists, exact duplicate-free maximal-word-length layers, all-degree factor monotonicity and strict glued drop. Ring-basis bridge analytically proved. The A29 and A41 certificates and A46's different construction corroborate the same original theorem. The singular-factor strengthening is retained as a companion, not a separate original.

## Independent review A39

[ACCEPT, independent min-plus residue-frontier proof and exact source/priority check](im-results/review-agent39.md). [Checked modular Lean archive](sims/Gluing39.tar.gz), Git blob `e79e52305bae2174d930ad4d992ed4442f56ea5e`: proves the literal word-order gluing counterexample, all-degree factor monotonicity and strict drop using least attainable residues of each ideal power, translation-invariant min-plus recurrence, and exact duplicate-free layer enumeration. Lean 4.36.0-rc2, seven standard-only axiom reports. The third independent proof is additional assurance; no new count.

## Additional independent A54 residue-frontier certificate

[A54 independent ACCEPT](im-results/review-agent54.md) derives the exact all-degree min-plus Apéry recurrence, independently reproduces both factors and the strict drop using [residue-graph witness calculation](sims/residue_review54.py), and formalizes the generic support, duplicate-free exact order classes, count formula and infinite-tail theorem in [AperyFrontier54.lean.gz](sims/AperyFrontier54.lean.gz), blob `c2f12edb2df9fa3765cf95959e86dacf2e8a0d68` (ten standard-only kernel checks). The concrete finite tables in this additional method are Python-checked; the prior A41/A46 formal counterexamples already verify the concrete theorem. A46's promotion occurred during the independent reconstruction; no additional count.
