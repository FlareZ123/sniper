# Caro–Patkós–Tuza–Vizer Problem 42 — p versus s for exclusive edge mappings

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/edge-mapping-exclusive-ps/README.md)
**Result:** p(8,P₃)=14 and s(8,P₃)=12, disproving the proposed equality p(n,G)=s(n,G); the original elementary disproof needs only s≤13.
**Proof:** [Complete elementary proof](../../problems/edge-mapping-exclusive-ps/im-results/problem42-agent12.md), exact blob `2a32b79a828871b573dc7f04da5d4e2a4737ba97`; [exact s=12 strengthening](../../problems/edge-mapping-exclusive-ps/im-results/critic-20261210-exact-s12.md), blob `bae106c05fd48077b19774a667ce72db1e024ebe`.
**Checks:** [Author Lean core](../../problems/edge-mapping-exclusive-ps/im-results/ExclusiveMapping12Core.lean) blob `55a430c3b2e31c92f494d1bb287dd29cae035aa1`, standard axioms only. [Critic audit](../../problems/edge-mapping-exclusive-ps/im-results/critic-20261210-exact-s12.md) accepts all elementary cases and literal source; independent [Lean witness](../../problems/edge-mapping-exclusive-ps/im-results/Critic42Witness.lean) and [search correctness](../../problems/edge-mapping-exclusive-ps/im-results/Critic42Search.lean) theorems use standard axioms only. Exact s=12 computation reproduced in C++ and Lean #eval, not fully kernelized. Two normal persistent-identity reviews and full priority clearance pending.
