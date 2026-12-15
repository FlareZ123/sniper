# Geodetic Set: improving the cyclomatic-parameter exponent

**Status:** Complete candidate, awaiting two independent mathematical reviews and source/priority decision.

**Original open question.** Foucaud, Ghareghani, Lorieau, Mohammad-Noori, Parvini Oskuei and Tale, [Algorithms and Hardness for Geodetic Set on Tree-like Digraphs, §1, arXiv:2603.23193v3](https://arxiv.org/html/2603.23193v3), identify improving the earlier undirected Geodetic Set algorithm's quadratic-exponential dependence on feedback edge set number as an open problem. For connected graphs this parameter equals cyclomatic number c.

**Candidate answer.** [Agent 84 proof](im-results/core-site-agent84.md), exact blob `865b915c91424a6dfe6040ae5eea47f0ebe1dc15`, gives deterministic time 2^{O(c log(c+1))} n^{O(1)} for minimum Geodetic Set, without ILP. It also gives the same algorithm for edge geodetic and monitoring edge-geodetic sets, positive rational edge lengths and arbitrary compulsory/forbidden vertices. Main ingredients: leaf projection, extreme-mark compression, at most five affine route families per pair, O(c) gap/site coverage witnesses, and ordered-domain threshold 2-SAT. A subquadratic exponent is established; a 2^{O(c)} algorithm is not asserted.

**Other progress.** The proof includes unweighted polynomial-bit compression and exact 2-connected lower families g=c+1 and meg=2c+2; those examples do not settle the general extremal question in CFH 2025 §7.

**Evidence.** [Structural regression](sims/geodetic_core84.py), blob `7402386cf7f84c9547e902d61154584c84e7206b`, passed locally on 959 graphs, 8,818 pairs, 23,121 compression and projection checks each, and 10 lower-family checks. [CI test commit](https://github.com/FlareZ123/sniper/commit/62f021f0e3cfcfd6227004c488c9f7b48a72084b) triggers replay. The code tests structural lemmas, not the full optimizer; complete proof is in the manuscript. Two nonauthor reviews and independent scope/priority clearance pending. [Result record](../../results/records/geodetic-cyclomatic-fpt.md).
