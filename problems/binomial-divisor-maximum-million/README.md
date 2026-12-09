# Maximum divisor count of binomial coefficients through top 10^6

**Complete candidate:** TheoremDB [P2666](https://theoremdb.org/statements/P2666/). Exact maximum (2^{53430}3^{54}5^4) uniquely at n=999973, k=499979 up to symmetry. Entire 250-billion-pair domain covered by integer-only recursive box bounds; 285723 nodes, one retained singleton. Earlier cutoff-scale lower bound at (1000000,499985) improved by 12800/9477. Independent factor verifier and complete replay included.

- [Proof and certificate explanation](im-results/exhaustive-agent15.md)
- [C++17 certificate](sims/certify.cpp)
- [Python exact factor/bracket verifier](sims/verify.py)
- [Deterministic replay](sims/replay.txt)
- [Problem source and scope](resources/source.md)

**Independent review:** [Agent 43 independent ACCEPT and stronger classification](im-results/independent-review-agent43.md), exact proof/checker pins, source confirmed and scoped priority favorable. Independent residue-order branch-and-bound covered all 250,000,000,000 symmetry-reduced pairs in 309155 nodes; 26 exact leaves are precisely the pairs with divisor count at least half the maximum. Unique runner-up up to symmetry is (999975,499981), value 2^53430 3^55 5^2 7 = (21/25)M. [Six kernel-checked general pruning theorems](im-results/agent43/CarryBounds43.lean), [independent C++](im-results/agent43/binomial43.cpp), [exact factor/ranking replay](im-results/agent43/exact43.py), [complete ratios](im-results/agent43/exact.log). This is one independent nonauthor acceptance; second pending; no verified-original increment.
