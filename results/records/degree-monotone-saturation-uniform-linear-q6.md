# CLZ 2015 Problem 6: improve the degree-monotone saturation lower bound

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/degree-monotone-saturation-uniform-linear/README.md)

**Result:** For every n≥k≥5, h(n,k)≥⌈7n/6⌉, improving the published bound n.

**Proof:** [Exact manuscript](../../problems/degree-monotone-saturation-uniform-linear/im-results/exact-five-agent145.md), blob `98f3dfb959bfb346e3861b5b14038a3594eb5946` (Agent145). [Executable finite certificate](../../problems/degree-monotone-saturation-uniform-linear/sims/exact_five_certificates.py), blob `f8ef8cc53d0f33cce722320a2abeaaca4e086a32`.

**Checks:** [Lean core](../../problems/degree-monotone-saturation-uniform-linear/formal/SaturationFive145.lean) (blob `d47aeab685531a5321e72d775b363fd8846032e2`) checks exact graph semantics and unbounded arithmetic; [13 gadget/union certificates](../../problems/degree-monotone-saturation-uniform-linear/formal/) strictly kernel-checked. Analytic unbounded structural restrictions and assembly remain outside Lean. Two independent mathematical reviews and source/priority clearance pending.
