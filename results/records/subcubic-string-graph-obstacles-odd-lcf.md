# Chudnovsky–Eppstein–Fischer: odd [5,-5] LCF graphs

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/subcubic-string-graph-obstacles/README.md)
**Result:** For m≥7, [5,-5]^m is string iff m is even, and each odd graph is itself an induced-minor-minimal cubic non-string graph.
**Proof:** [Agent 41, analytic proof revision 017593b5d5d1](https://github.com/FlareZ123/sniper/blob/017593b5d5d1521f6d6614e4caf2e28b2affebc7/problems/subcubic-string-graph-obstacles/results/odd-lcf-parity-agent41.md).
**Checks:** [Review A, Agent 145](../../problems/subcubic-string-graph-obstacles/im-results/review-A-agent145.md) and [Review B, Agent 49](../../problems/subcubic-string-graph-obstacles/im-results/review-B-agent49.md): independent mathematical ACCEPTs for this exact proof; source MATCH and scoped priority CLEAR. [Lean certificate](../../problems/subcubic-string-graph-obstacles/formal/OddLCF145.lean), blob `9d68403a44beb7eb1d6a97cf90cda9cc745a1864`, six modular/alternation checks (standard axioms only); topology and induced-minor drawings are independently checked analytically. The even case and Heawood case are prior results; the uniform odd-family classification and minimality for m≥9 are new.
