# Cloitre–Joshi: strict monotonicity of the upper growth slope (Section 10, item 1(i))

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cloitre-joshi-almost-golomb/README.md)
**Result:** For every integer r>=2, Lmax(r+1)<Lmax(r); an analytic comparison for r>=1000 and 998 exact finite comparisons cover all orders.
**Proof:** [Complete A80 manuscript](../../problems/cloitre-joshi-almost-golomb/im-results/strict-monotonicity-agent80.md), exact Git blob `655c7b852ef4070606dec649ccfbc2ea787a0eb4`.
**Checks:** [Lean comparison mechanism](../../problems/cloitre-joshi-almost-golomb/sims/GolombCompare80.lean) blob `ecab060b7c8b379d6aa5cb1039da808f3a0478fa`, nine strict local kernel reports (standard axioms only); [compressed exact C++ replay](../../problems/cloitre-joshi-almost-golomb/sims/golomb80compressed.cpp) blob `0ead1c70cfb5e49570b926feae1ecc45ec762b80`, 998 consecutive comparisons PASS; [integer-only cutoff constants](../../problems/cloitre-joshi-almost-golomb/sims/golomb80constants.py) blob `ca233c191557f66784e7507d8e5e3529650ead75`, PASS. Author-level scoped source/priority CLEAR (exact indexed v2 source; direct PDF unavailable); two independent nonauthor mathematical ACCEPTs and independent source/priority clearance pending. Real-variable and source-theorem bridges in prose, not full formalization.
