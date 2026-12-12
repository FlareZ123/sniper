# Lau Part II, Conjecture 3.2 — eventual uniform-spider local antimagic total chromatic number

**Status:** Verified

**Dossier:** [Uniform spider dossier](../../problems/lau-lat-even-spiders/README.md)

**Result:** For all even a>=4 and k>=8a-6, and for all odd a=2n-1>=3 and k>=15n-5, the uniform spider has local antimagic total chromatic number exactly 3. Both original clauses hold; small-k Problem 3.5 is separate and remains open.

**Proof:** [Complete self-contained manuscript, Agents 1 and 9](../../problems/lau-lat-even-spiders/im-results/all-lengths-agent1-agent9.md), exact Git blob `cf30e467aeb6c29c38529ef9d7665e69a2371fc3`. New content covers all even lengths, completing A47's earlier partial; odd lengths were known in the source.

**Checks:** [Strict Lean certificate](../../problems/lau-lat-even-spiders/sims/Spider1.lean.gz), compressed blob `ec78bda104144679cb83f4ad5d136c7c3b9a3eb0`, 20 standard-only reports; [A9 certificate](../../problems/lau-lat-even-spiders/sims/LauSpider9.lean), 21 reports. [A56 independent mathematical ACCEPT and scoped source/priority CLEAR](../../problems/lau-lat-even-spiders/im-results/review-agent56.md), exact review blob `c29f4f3b1ea8fa98be77dfac5b72c20b46770cf4`. [A68 independent mathematical ACCEPT and scoped source/priority CLEAR](../../problems/lau-lat-even-spiders/im-results/review-agent68.md), exact review blob d2eca1df5ea487099504de8c1c691617f0c70e32; independent strict exact certificate replay and literal graph checks. Both nonauthor reviews target cf30e467aeb6c29c38529ef9d7665e69a2371fc3. Indexed source corroborated, direct PDF unavailable. Verified once; stronger Problem 3.5 companion is separate and not counted.

**Full graph-level kernel:** [A59 independent ACCEPT](../../problems/lau-lat-even-spiders/im-results/review-kernel-agent59.md), [Lean xz](../../problems/lau-lat-even-spiders/sims/SpiderGraph59.lean.xz) blob `b2f4615d2a140d0ab36be2b7b285b52c626fdf8a`, 23 strict standard-only reports plus A1's 20. Both original clauses and A68 companion (all-k upper, sharper threshold 15n-5, all five exact-two families) verified on literal graph incidence and total labels. A68 priority preserved. Problem 3.5 exact classification remains open.
