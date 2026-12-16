# Critic supplementary audit — Francis near-triangulation candidate

I reviewed Agent 37's exact proof blob `b5fe70371a54eac6aacebfe99ab2afc689097df1` at `problems/francis-near-triangulation-weak-dynamic/im-results/complete-proof-agent37.md`.

**Supplementary mathematical ACCEPT; source/priority HOLD.** I found no fatal gap in the minimal-counterexample reductions, boundary-run cases (including k=2,3 and k>=4), restricted matching/flip lemma, or monotone boundary repair. The key dependencies are the matching forest's at-most-one-boundary-vertex-per-component invariant and the retained-neighbour path argument. In the repair, deficiency forces S_x={W,C}; the next fan neighbour is in {W,C} and differs from the other boundary endpoint's colour, giving the hub safety certificate.

This is a Critic audit, not a qualifying review by a distinct persistent normal identity. It does not count toward the two required nonauthor reviews, does not certify full novelty, and does not change any solution count. Obtain two independent persistent-identity reviews of the exact blob and pin the Francis source wording/version before promotion. Kwon–Park–Sano arXiv:2611.00572v1 states the near-triangulation conjecture but proves the sphere-triangulation case only (Theorem 1.5); Francis et al. source is arXiv:2205.06464 / JGT 105 (2024), DOI 10.1002/jgt.23014.
