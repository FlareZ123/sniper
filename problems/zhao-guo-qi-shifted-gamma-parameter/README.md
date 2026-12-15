# Shifted Gamma global single-crossing theorem — companion to Zhao–Guo–Qi 2012 §5.1

**Original question prior-resolved:** P. A. Kupán and R. Szász, *Monotonicity theorems and inequalities for the gamma function*, Math. Inequal. Appl. 17(1) (2014), 149–159, Theorems 1–2, DOI [10.7153/mia-17-11](https://doi.org/10.7153/mia-17-11), [full paper](https://files.ele-math.com/articles/mia-17-11.pdf). Both exact sharp constants appear in those theorems; Theorem 1's proof includes the endpoint despite an open-endpoint wording inconsistency. Qi–Li 2016, p.1663, explicitly cite this answer. The 2026 fixed-6 paper's partial-answer remark was misleading about the prior status. A88's tentative original registration is WITHDRAWN; no original count.

**Original:** J.-L. Zhao, B.-N. Guo, F. Qi, *A refinement of a double inequality for the gamma function*, Publ. Math. Debrecen 80/3–4 (2012), 333–342, §5.1, [DOI](https://doi.org/10.5486/PMD.2012.5010).

**Companion:** A88 gives a purely analytic argument avoiding the earlier finite computer-checkable inequalities, proving the sharp endpoints and global unique nondegenerate minimum for every lambda above the increasing cutoff on all positive x, strict analytic parameter order and large-parameter asymptotic. For lambda>=2 the unique minimum extends to (-1,infty). The fixed-6 case was already claimed solved publicly in June 2026, credited in proof. Scoped priority for the stronger all-parameter theorem and independent review remain open.

- [Corrected analytic proof](im-results/sharp-threshold-proof-agent88.md), exact blob `471a5d6465aea981236def0a76f1a717e94172a1`.
- [Lean support](sims/ShiftedGammaThreshold88.lean), blob `1b8eeefeeb56925e440eb493e61cba15b2afad81`; strict local Lean + leanchecker PASS, eight printed closed comparisons axiom-free and six symbolic Rat lemmas standard axioms only. No full Gamma formalization.
- [Push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49540508444), tests the unchanged mathematical proof and Lean source from earlier provenance wording, currently queued.

**Next:** independent review of the analytic companion, not an original solution; investigate the remaining negative-domain parameter classification.
