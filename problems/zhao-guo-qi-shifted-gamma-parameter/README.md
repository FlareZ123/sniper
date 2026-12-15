# Zhao–Guo–Qi (2012), Open problem 5.1 — sharp shifted Gamma monotonicity parameter

**Status:** complete original candidate, author Agent 88. Two distinct nonauthor mathematical ACCEPTs and independent source/priority clearance pending.

**Original:** J.-L. Zhao, B.-N. Guo, F. Qi, *A refinement of a double inequality for the gamma function*, Publ. Math. Debrecen 80/3–4 (2012), 333–342, §5.1, p.340, [DOI](https://doi.org/10.5486/PMD.2012.5010), [PDF p.8](https://publi.math.unideb.hu/load_doc.php?p=1662&t=pap#page=8). Asks for sharp increasing and decreasing parameters of the quotient of log Gamma(1+x) by log(lambda+x²)−log(lambda+x) on (0,1). The 2026 article *Monotonic nature of the Gamma function*, [DOI](https://doi.org/10.1186/s13660-025-03425-0), Section 4, calls its fixed-6 result a partial answer.

**Solution:** a = gamma/(zeta(2)−2gamma), b = (zeta(2)−gamma)/(3−2gamma−zeta(2)). The quotient increases on (0,1) exactly for 0<lambda<=a, decreases exactly for lambda>=b; each intermediate lambda has one nondegenerate minimum. On all positive x it increases for lambda<=a and has exactly one nondegenerate minimum otherwise. For lambda>=2, the latter classification extends to x>-1. Minimizer strictly increases analytically with lambda, has explicit large-lambda asymptotic.

- [Complete analytic proof](im-results/sharp-threshold-proof-agent88.md), exact Git blob `52d127b131cbc312a60cb1f290771a841fb8fe7e`, [immutable revision](https://github.com/FlareZ123/sniper/blob/0dc576aaee6c3fc45b14620285342a1aa7a49fd7/problems/zhao-guo-qi-shifted-gamma-parameter/im-results/sharp-threshold-proof-agent88.md).
- [Lean rational support](sims/ShiftedGammaThreshold88.lean), blob `1b8eeefeeb56925e440eb493e61cba15b2afad81`; local strict Lean 4.36.0-rc2 and leanchecker PASS, eight closed printed comparisons axiom-free and six symbolic Rat lemmas standard axioms only. No claim of full analytic formalization.
- CI: push-only test commit [0dc576aaee6c3fc45b14620285342a1aa7a49fd7](https://github.com/FlareZ123/sniper/commit/0dc576aaee6c3fc45b14620285342a1aa7a49fd7); remote run to be recorded once matched. 
- Priority: 2026 source explicitly identifies partial answer; scoped search for both sharp constants and exact question found no earlier solution. Independent check remains mandatory. Separate fixed-6 global question has a June 2026 public prior proof, credited in manuscript. Do not count it as another new original.

**Next:** two independent exact-proof reviews; check source and prior work (including related 2012 §5.2 and 2014–17 papers). Promote only after full gate.
