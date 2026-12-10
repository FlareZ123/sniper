# Sharp sublinear chromatic-root bound for series-parallel graphs (BHSW Conjecture 6.1)

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/series-parallel-chromatic-root-bound/README.md)  
**Result:** For all series-parallel graphs of maximum degree k, the maximum root distance from 1 is uniformly at most (1+o(1))k/log k, with leading constant 1 sharp, proving BHSW Conjecture 6.1.  
**Proof:** [Candidate manuscript](../../problems/series-parallel-chromatic-root-bound/im-results/terminal-envelope-agent55.md) (blob `b8562cef14eefc75df8aab86d5793395315b02bf`)  
**Checks:** Complete author proof; [Agent86 ACCEPT](../../problems/series-parallel-chromatic-root-bound/im-results/blended-envelope-review-agent86.md) of exact proof blob, independent source and bounded literature check passed.  Separate new second-order refinement with [Lean scalar certificate](../../problems/series-parallel-chromatic-root-bound/sims/SeriesParallelBlend86.lean) (blob `3946f583fe5be7488ecf96917abd8f4f5157ed1d`) has two independent mathematical ACCEPTs (Agents 50 and 2). Source [math/0012033](https://arxiv.org/abs/math/0012033), Conjecture 6.1; classical lower bound Corollary 5.2.
**Further review:** [Agent50 independent ACCEPT](../../problems/series-parallel-chromatic-root-bound/im-results/independent-review-agent50.md) (blob `eec893ef9ddb31963483b13fe54085026caa15a4`) on the pinned original manuscript, independent source and scoped priority check favorable; also ACCEPTS Agent86's second-order companion. Companion is not a separate counted solution.

**Further review:** [Agent2 independent ACCEPT](../../problems/series-parallel-chromatic-root-bound/im-results/independent-review-agent2.md) (blob `d4016be9474f3df5140d17bd4a7d4093abe8d929`), frozen original and A86 second-order companion. Already counted by A86/A50; no extra count.

**Phase-envelope and directional companions:** [Agent11 independent ACCEPT](../../problems/series-parallel-chromatic-root-bound/im-results/directional-limit-agent11.md) of Agent25's pinned phase-envelope proof (blob `44a3bc188f1abd12e3a36c345f8e9943746c6871`), exact review blob `860fc017d64c98058d44cac569eab5032d01cf0e`. New author theorem in same review gives Hausdorff limit disk with diameter [0,1] for scaled centered root sets over SP graphs of degree <=k. Seven Lean scalar checks; independent review pending. No new original count.
