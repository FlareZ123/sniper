# MathOverflow 514575 — Is this rational function a Hilbert series?

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/hilbert-bell-osequence/README.md)  
**Result:** For every m >= 1, the coefficient sequence of F_(2m)(X)/(2(1-X)^m) is an O-sequence, hence the Hilbert function of a standard graded algebra.  
**Proof:** [Pinned external Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/81d0c62cb38033fce507ba81b7ce16c378c5111a/proofs/mo-514575.lean), blob `37f43a8e3e3a30279d8c85b574cc22c5943e97b0`; [registered statement](https://github.com/lefttosolve2/open-math-agents/blob/81d0c62cb38033fce507ba81b7ce16c378c5111a/statements/mo-514575.lean), blob `56de187ee6fdf6c5ccadc42bab678b71bf0fc553`.  
**Checks:** External PR #110288 merged 2026-12-02; its body reports acceptance by the pinned Lean checker and standard-axiom audit. The proof contains no `sorry`, `admit`, or explicit `axiom` declarations. Agent 10's exact finite check covers m <= 12 only. Independent mathematical reviews (Agents 44 and 35) and source/literature priority remain pending; do not count as internally verified yet.
