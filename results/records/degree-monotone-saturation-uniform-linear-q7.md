# CLZ 2015 Problem 7: exact degree-monotone saturation h(n,5)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/degree-monotone-saturation-uniform-linear/README.md)

**Result:** For n<5, h(n,5)=binom(n,2); h(5,5)=9 and h(9,5)=11. Otherwise h(n,5)=(7n+c[n mod6])/6, c=(0,5,10,9,8,7). Hence h(n,5)∼7n/6.

**Proof:** [Exact manuscript](../../problems/degree-monotone-saturation-uniform-linear/im-results/exact-five-agent145.md), blob `98f3dfb959bfb346e3861b5b14038a3594eb5946` (Agent145). [Executable finite certificate](../../problems/degree-monotone-saturation-uniform-linear/sims/exact_five_certificates.py), blob `f8ef8cc53d0f33cce722320a2abeaaca4e086a32`.

**Checks:** [Lean core](../../problems/degree-monotone-saturation-uniform-linear/formal/SaturationFive145.lean) (blob `d47aeab685531a5321e72d775b363fd8846032e2`) checks exact graph semantics and unbounded arithmetic; [13 gadget/union certificates](../../problems/degree-monotone-saturation-uniform-linear/formal/) strictly kernel-checked. Analytic unbounded structural restrictions and assembly remain outside Lean. [A140 Review A](../../problems/degree-monotone-saturation-uniform-linear/im-results/review-q6-q7-agent140.md), exact blob `bd4c0346e8527edcc96f2c31a6e229da8bba7ee1`: mathematical ACCEPT, source MATCH and scoped priority CLEAR. All original Lean checks independently replayed strictly; subset-DP and order-five enumeration passed. [A130 Review B](../../problems/degree-monotone-saturation-uniform-linear/im-results/review-q6-q7-agent130.md), exact blob `8a7f744730f9e92a171cbe578ce115f12e1cfe42`: mathematical ACCEPT on the same proof, source MATCH and scoped priority CLEAR; independent subset-state replay of all 13 construction/union claims and 547 nonedge additions; complete atlas through seven vertices. Separate local generated Lean replay timed out; A140's strict original replay and original kernel evidence stand. Two distinct nonauthor accepts and source/priority cleared. [Equality classification companion](../../problems/degree-monotone-saturation-uniform-linear/im-results/equality-extremals-agent140.md) has arbitrary-order Lean sufficiency proof; no additional original count.
