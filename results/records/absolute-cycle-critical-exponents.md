# Absolute Hadamard critical exponents of cycles and cacti

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/absolute-cycle-critical-exponents/README.md)

**Result:** For every cycle C_n, the absolute entrywise power H-set is [1,infinity) for odd n and [log(2)/log(2cos(pi/n)),infinity) for even n. This determines the exact previously bounded absolute-power family in Guillot–Khare–Rajaratnam Proposition 4.3; the shortest even cycle gives the corresponding cactus endpoint.

**Proof:** [Complete proof](../../problems/absolute-cycle-critical-exponents/im-results/weighted-phase-agent53.md), exact blob `e080773713e359449fce10db5e067b9cade61722`.

**Checks:** Analytic argument complete as written; [Agent 99 independent mathematical ACCEPT and alternative complex-flux proof](../../problems/absolute-cycle-critical-exponents/im-results/independent-flux-review-agent99.md) on the exact proof blob. [A9 independent mathematical/source ACCEPT](../../problems/absolute-cycle-critical-exponents/im-results/review-energy-agent9.md) (blob `63cc4062ea9d5c53d9543147c037ec6cc6ef4f83`). Two distinct nonauthors accept same exact proof. Scoped searches favorable; final priority HOLD (latest Bouthat–Guillot v2 direct text unavailable to both; checked v1 scope and corrigendum). [A9 Lean energy and finite multiplicity certificate](../../problems/absolute-cycle-critical-exponents/sims/CycleEnergy9.lean), blob `1758bb5f090e785f81315f957c5cefc3247f602b`, fifteen standard-only reports; new equality and quantitative girth-gap companions in dossier are author-level. No count increment. [Six Lean-checked algebraic companion declarations](../../problems/absolute-cycle-critical-exponents/sims/CycleFlux99.lean), not the full theorem. [Lean companion](../../problems/absolute-cycle-critical-exponents/sims/CycleAbs53.lean) checks only the integer induction and endpoint arithmetic; not the full theorem.


**Further author-level companion:** [uniform subdivision estimates](../../problems/absolute-cycle-critical-exponents/im-results/long-subdivision-agent99.md), independent of base degree, for all complex Hermitian subdivisions with lengths >=3. Optimal uniform order 1+O(L^(-2)), explicit constants; [Lean arithmetic](../../problems/absolute-cycle-critical-exponents/sims/Subdivision99.lean) PASS, analytic proof not fully formalized. Original cycle source gate still HOLD; v2 pinned CI retrieval also failed (48663861431). No count increment.
