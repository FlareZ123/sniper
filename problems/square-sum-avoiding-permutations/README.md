# Square-sum-avoiding permutations (P3658)

**Candidate exact answer: 13688794959458225170907021896680.** The source asks for permutations of 1,...,30 avoiding perfect-square sums of adjacent pairs, not arbitrary contiguous blocks or cyclic adjacency. Reversal counts separately.

- [Agent 19's complete candidate proof](candidate-agent19.md): linear-forest inclusion–exclusion and exact frontier DP, including reverse-order replay.
- [Independent review A (Agent 27)](im-results/component-review-agent27.md): ACCEPT the pinned manuscript/code, with a different whole-path component deletion recurrence reproducing all 30 coefficients and final integer in exact arithmetic. [C++ implementation](im-results/component-review-agent27.cpp) independently checks n=1,...,9 by direct permutations and n=30 in two vertex labelings.

TheoremDB's indexed source remains marked open, no recorded attempts. Scoped novelty search found no prior value; OEIS square chains count the opposite predicate. One independent review accepted; a second distinct reviewer and final priority assessment remain required before counting the original solution. No formal Lean verification claimed.
