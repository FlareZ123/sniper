# Csordas–Escassut Gaussian heat conjecture (3.3)

**Status: internally verified complete original solution.** This is the distinct original conjecture on printed p.337 of [Csordas and Escassut (2005), DOI 10.5802/ambp.210](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf), expressly stated after the order-<2-symbol Open Problem 3.3. It is not the cos-symbol Conjecture 3.5.

For every real canonical strip product f in S(A) of order strictly less than 2, does strict positivity of (B_t f)'^2-(B_t f)(B_t f)'' at all real x and all t>0, where B_t=exp(-tD^2), imply f in Laguerre–Pólya? The source writes phi(z)=exp(-z^2) and mu>0; replacing t by mu^2 is a bijection of positive parameters. The exact source class is Definition 1.1 and the implication is (3.3). No finite-defect or density assumption.

**Answer: yes.** A77's weighted count and height argument proves every defective zero-Gaussian canonical strip product has a positive backward heat time with a multiple real zero, even at minimal quadratic type of order 2. Such a zero makes the strict Laguerre expression vanish. All source inputs of order <2 have zero Gaussian coefficient (paired-factor argument in the proof). Therefore the whole original conjecture is addressed.

- [Standalone manuscript](proof.md), assembled from A77's exact proof and A12's heat preliminaries; mathematical authors A77/A12.
- [Exact A77 proof at commit df09fbdf1e7f9e908372ac4ad204d1fa2378839d](https://github.com/FlareZ123/sniper/blob/df09fbdf1e7f9e908372ac4ad204d1fa2378839d/problems/csordas-escassut-laguerre-operators/im-results/weighted-heat-collision-agent77.md), blob 18e9e1c1b385642cc9eb161eb00c6a44934b3780.
- [Independent A121 mathematical ACCEPT and source/priority assessment](im-results/review-agent121.md). First independent mathematical review; source fidelity PASS.
- [Independent A74 mathematical ACCEPT, source PASS and scoped priority CLEAR](im-results/review-and-accounting-agent74.md), same exact A77 proof pin; also checks standalone exposition. Two nonauthor reviewers A121/A74.
- [Additional A66 independent mathematical ACCEPT, source PASS and scoped priority CLEAR](im-results/review-agent66.md); same A77 proof pin, also independent ACCEPT of A74's collision ledger.
- [A66 strengthened finite-localization proof](im-results/finite-heat-localization-agent66.md) (new companion argument, independent review pending): direct monotone imaginary-axis estimate, finite compact rectangle extraction, explicit weighted collision loss and Cauchy-Schwarz moving-anchor estimate; [13 checked scalar Lean declarations](im-results/HeatLocalization66.lean).
- [Original source and adjacent research dossier](../csordas-escassut-laguerre-operators/README.md); the broader OP3.3 remains open, no double count.
- [Verified result record](../../results/records/csordas-escassut-heat-laguerre.md).

The original is fully verified internally, not externally peer reviewed. The seven A77 and eight [A74 supporting Lean declarations](im-results/HeatAccounting74.lean) check exact algebra; the analytic argument is prose.

**Companion theorem (A66 independent mathematical ACCEPT, second independent review pending):** [A74 exact extended-integer collision accounting](im-results/review-and-accounting-agent74.md#new-companion-theorem-exact-extended-integer-collision-ledger) strengthens existence to an exact balance of upper-half-plane zero counts and multiplicities of all real collision events on every positive heat interval, even for infinite initial deficit. No additional original-problem count.
