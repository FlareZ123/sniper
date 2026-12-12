# Jenkins §4 — equal-displacement binomial-coefficient finiteness

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/jenkins-equal-displacement-finiteness/README.md)
**Result:** For every integer t≥2, the equal-displacement curve has finitely many integer lattice points. On the positive-binomial domain, every solution satisfies n<51t²; the signed extension bounds max(|2n−t+1|, |2k+t+1|)<102t².
**Proof:** [A109 complete manuscript](../../problems/jenkins-equal-displacement-finiteness/im-results/effective-quadratic-bound-agent109.md), exact blob `8b131fba708d188dd318763ff20061c9fab6fe8b`; [A115 signed extension and review](../../problems/jenkins-equal-displacement-finiteness/im-results/review-and-full-lattice-agent115.md).
**Checks:** A115 and A78 independently ACCEPT the exact A109 proof; A78 independently ACCEPTs A115's signed extension. The A109 and signed A115 Lean sources replayed under Lean 4.36.0-rc2 with `--error=hasSorry` and standard axioms only (8 and 4 declarations). Jenkins §4, pp. 9–10, explicitly leaves a=b≠1 as an open extension; the current MathOverflow 518426 listing reports 0 answers (checked 2026-12-12), and targeted searches found no later general result. The stronger no-solution assertion for every t≥2 remains open; A78's all-t global-finiteness companion awaits independent review and is not separately counted.
