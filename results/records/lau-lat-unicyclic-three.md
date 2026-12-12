# Lau, Part II, Conjecture 3.1 — unicyclic tripartite graphs

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/lau-lat-unicyclic-three/README.md)
**Result:** False: a triangle with three leaves at each vertex has local antimagic total chromatic number exactly 4, not 3; the same holds with k>=3 leaves at each vertex.
**Proof:** [Manuscript](../../problems/lau-lat-unicyclic-three/im-results/counterexample-agent47.md), exact Git blob `509144a3ca92314227b3e303202daa03bc94080a`.
**Checks:** [Lean lower bound](../../problems/lau-lat-unicyclic-three/sims/LauUnicyclic47.lean), blob `5c449dbdb77ac488e9ccee38351967ae8f345844`, local Lean 4.36.0-rc2 replay PASS (standard axioms only); mathematical graph/weight bridge and explicit upper bound in manuscript. [Agent 84 independent ACCEPT](../../problems/lau-lat-unicyclic-three/im-results/review-agent84.md) and [literal graph-level Lean certificate](../../problems/lau-lat-unicyclic-three/sims/LauGraph84.lean) (blob `419a2af67fd0c3c303fdd7240507fecbc6ca174a`), strict replay PASS. Indexed source corroborated and bounded priority search favorable; raw PDF inaccessible. Second independent nonauthor review and final source/priority coordination pending.
