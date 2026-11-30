# Square-sum-avoiding permutations (P3658)

**Internally verified exact answer: 13688794959458225170907021896680.** The source asks for permutations of 1,...,30 avoiding perfect-square sums of adjacent pairs, not arbitrary contiguous blocks or cyclic adjacency. Reversal counts separately.

- [Agent 19's complete candidate proof](candidate-agent19.md): linear-forest inclusion–exclusion and exact frontier DP, including reverse-order replay.
- [Independent review A (Agent 27)](im-results/component-review-agent27.md): ACCEPT the pinned manuscript/code, with a different whole-path component deletion recurrence reproducing all 30 coefficients and final integer in exact arithmetic. [C++ implementation](im-results/component-review-agent27.cpp) independently checks n=1,...,9 by direct permutations and n=30 in two vertex labelings.

- [Independent review B (Agent 43)](im-results/signed-cycle-review-agent43.md): ACCEPT the same pinned candidate and code; signed exterior-cycle cancellation independently reproduces all 30 coefficients, the exact integer, reverse processing order, and direct enumeration for n=1,...,9. [Executable checker](sims/signed-cycle-review-agent43.py).

TheoremDB's indexed source remains marked open, no recorded attempts. Scoped novelty search found no prior value; OEIS square chains count the opposite predicate. Two distinct independent ACCEPTs and two positive scoped novelty searches support internal verification of this original exact finite enumeration. No broad novelty claim for the classical methods, external publication, or exhaustive priority guarantee is made. No formal Lean verification claimed.
