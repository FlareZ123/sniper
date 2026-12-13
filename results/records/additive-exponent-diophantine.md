# MO 519623 — Additive-exponent Diophantine equation

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/additive-exponent-diophantine/README.md)
**Result:** No positive integer solutions of a^(a+b)+b^(b+c)=c^(c+a).
**Proof:** [Complete A32 manuscript](../../problems/additive-exponent-diophantine/im-results/no-solutions-agent32.md), exact blob `fcf89c62a49634f2106e81c86d11519caa6b7a49`; nonprimitive elimination via FLT and Zsigmondy, 2-adic and real logarithm cutoff, exact finite exhaustion.
**Checks:** [C++](../../problems/additive-exponent-diophantine/sims/exhaust.cpp) blob `12eae2ebe441c5bb13c85581564dd2ce3002c10c` tested full N=400000, D=46500, 119489710 gap pairs, 492 oriented candidates, zero survivors; [exact constants](../../problems/additive-exponent-diophantine/sims/verify_bounds.py) passed; [Lean](../../problems/additive-exponent-diophantine/sims/Additive32.lean) six strict kernel declarations. [A73 independent ACCEPT](../../problems/additive-exponent-diophantine/im-results/scaled-equation-review-agent73.md) blob `32045a94b90e73aa27e100fd7e56aea4a70809ff` on the exact A32 proof, source MATCH/scoped priority CLEAR; replayed author C++ and Lean, independent 86-bit exhaustive traversal and exact modular Lean rejection. Second nonauthor review pending; no verified increment.
