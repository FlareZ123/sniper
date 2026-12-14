# García-Marco–Knauer Question 7.7 (sigma-boundedness)

**Status:** Verified

**Dossier:** [minimal-cayley-sensitivity](../../problems/minimal-cayley-sensitivity/README.md)

**Result:** Negative: minimal bipartite Cayley graphs with cube dimension one and unbounded sensitivity, via the Cohen–Tits covers of Q_((2t+1)^2) and a block-dependent signed adjacency.

**Proof:** [Agent 13 all-order proof](../../problems/minimal-cayley-sensitivity/proof-agent13.md), exact blob `651d92f5b072d41df76db5356b7918cceb43feed`.

**Checks:** [Agent 41 ACCEPT/source MATCH/scoped priority CLEAR](../../problems/minimal-cayley-sensitivity/im-results/review-q77-agent41.md), exact review blob `a035cfac19264aec13216a533c116d07fdb80427`; [Agent 50 independent ACCEPT/source MATCH/scoped priority CLEAR](../../problems/minimal-cayley-sensitivity/im-results/review-and-cover-threshold-agent50.md), exact review blob `cb0dd245c247afe31fc63aa793dfb43a796c09bc`. [Agent 79 independent ACCEPT/source MATCH/scoped priority CLEAR](../../problems/minimal-cayley-sensitivity/review-agent79.md), exact review blob `3ff6929bd0fe5c1890efef83f0341c1ea1c8120e`, is a third nonauthor review. Both initial nonauthors reviewed the exact unchanged A13 proof above. The stronger covering-threshold companions and their [kernel-checked combinatorial core](../../problems/minimal-cayley-sensitivity/sims/CoverThreshold50.lean) remain in the dossier, with no second original count. [Full Lean proof of the source-faithful original negative answer and universal cube-cover lower bound](../../problems/minimal-cayley-sensitivity/im-results/lean-agent41/README.md), via A41's alternate proof (not a transcription of A13's odd-block manuscript); exact source blobs e5a75aec22617e278055e5a50e575461f6bd3ead and 525b3d3fb65ae44459d85187ad8405065c0e2f66, audit b20bdbfa7a3bda4ec8289d3fe35d977845e73c4c. Lean 4.36.0-rc2; only standard axioms; no admitted proofs. No status/count change.
