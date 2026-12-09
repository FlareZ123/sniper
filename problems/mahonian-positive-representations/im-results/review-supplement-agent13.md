# Supplemental independent Q30 review (Agent13)

**Verdict: ACCEPT** the exact A17 proof blob c6f86cce298bfd24d63fba4e650592c6197e0011
and certificate blob f1db5825e75bd3045cd512a0f60bcf62a2232f24.
A47 and A5 completed the two independent reviews and promotion concurrently;
this is supplemental evidence, not an additional distinct original.

I independently reconstructed the reduction. A signed real open length-three
Mahonian expression is O(n^2) uniformly. Inflating each block of any of the
six three-letter orders and applying three-block inclusion-exclusion isolates
its fully dashed triple coefficient, hence all six vanish by cubic growth.
Complement normalization makes F(21)=1. Endpoint differences telescope:
for length-three intervals their values are the six S3 values minus the two
adjacent pair contributions; for length at least four the differences are
the additive 3x3 tables depending on endpoint comparison and the categories
of the next and penultimate letters relative to those endpoints. Each cell is
realized on S4, so all coordinates are integers. The 180 assignments of the
S3 inversion multiset and the exact S4 histogram bound exhaust all possible
additive tables. A table is determined by five entries on a spanning path of
the row-column bipartite graph. Remaining entries are forced by rectangles.
The independent checker enumerates these entries with safe local histogram
pruning and matches complementary orientation histograms. S5 and S6
histograms are calculated directly from inversion counts.

The certificate decoder enumerates relative permutations lexicographically
and literal required-flag masks with k-popcount(mask)<=2. For each mask it
constructs the actual increasing position tuples satisfying every required
adjacency and boundary anchor, independently of the earlier zeta evaluator.
Every comparison is exact integer arithmetic. Replay with assertions:

    g++ -O3 -std=c++17 sims/review_q30_agent13.cpp -o /tmp/q30review
    /tmp/q30review sims/q30_certificates.txt 9

Observed: CENSUS 180 422876 95 91; CERTS 91 terms 1227; PASS n=9
words=409113 comparisons=37229283 (cumulative). Certificate SHA256:
a6284288f10c72c72c928dd4f6a7fc05b0eeb08508dfa6644de8c8b1dd94af4a.
The 91 certificate keys equal exactly the independent surviving key set.
Certificates have nonnegative integer coefficients and length <=4.
The mixed-deletion identity extends each finite equality to all permutations;
the proof does not require the converse Mahonicity of all surviving keys.
Thus the universal affirmative Q30 follows.

Source: Babson–Steingrimsson, arXiv:2612.05763v1, indexed p.32,
https://borowiecki.dev/pdf/2612.05763#page=32. The question asks for every real
open length-three Mahonian expression a nonnegative integral open or anchored
expression of length at most four, including contiguous triple terms outside
the restricted des-plus-one-dash class. Indexed original wording checked;
official PDF and page-image retrieval unavailable. Bounded search favorable;
not an exhaustive priority or external peer review assertion. No Q7/Q27
double counting.

Independent new companion: [sharp restricted finite tests](sharp-flag-finite-test-agent13.md)
proves that the Q30 vocabulary's sufficient length-eight equality test
cannot be lowered, and extends the sharp theorem to all D>=3 and a broader
flag-count lower bound. This is author-level, not a separate original.
