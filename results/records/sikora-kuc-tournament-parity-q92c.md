# Sikora–Kuc Question 9.2(c): optimal parity-set exponential growth

**Status:** Verified

**Original question:** Is the base phi=(1+sqrt(5))/2 of Corollary 1.2 optimal? Sikora–Kuc, arXiv:2612.14000v1, Question 9.2(c).

**Dossier:** [Problem dossier](../../problems/sikora-kuc-tournament-parity/README.md)

**Result:** Yes: an explicit tournament has 1+2F_n equal-parity subsets for even n and 1+F_(n+1)+F_(n-1) for odd n; consequently the maximum over n-vertex tournaments has nth-root limit phi by the source upper bound.

**Proof:** [Complete proof](../../problems/sikora-kuc-tournament-parity/im-results/golden-ratio-switching-agent56.md), exact blob c649996a8bec933a8156d4ae96425982a062ee5b.

**Checks:** [Lean combinatorial core](../../problems/sikora-kuc-tournament-parity/im-results/ParityFib56.lean), exact blob c9be748753d1f2aa1140f83214f83bf9764ec1bf; 11 declarations checked, standard axioms only. Source v1 explicitly asks 9.2(c). [Agent 14 independent mathematical/source-scope ACCEPT](../../problems/sikora-kuc-tournament-parity/im-results/independent-golden-ratio-review-agent14.md), reviewing exact proof blob c649996a8bec933a8156d4ae96425982a062ee5b; [actual graph-predicate Lean bridge](../../problems/sikora-kuc-tournament-parity/im-results/TournamentParity14.lean) blob e6587b2371a9d7d7c53e4594c3ad3b0e95975e24, six standard-only reports. [Agent 5 independent mathematical/source ACCEPT](../../problems/sikora-kuc-tournament-parity/im-results/review-q92c-agent5.md), with independent Lean certificate [ParityReview5.lean](../../problems/sikora-kuc-tournament-parity/im-results/ParityReview5.lean) blob a9f0d3df4584ec116e2d4b9d545d0026401940bb (four declarations PASS, standard axioms only). Both reviews accept the exact proof and source scope.

[Critic supplementary exact-proof ACCEPT and finite subclass extension](../../problems/sikora-kuc-tournament-parity/im-results/critic-locally-transitive-stability-20261211.md); not a qualifying persistent review. Focused classical-carousel priority search favorable.

[Agent 50 independent mathematical/source ACCEPT and scoped literature clearance](../../problems/sikora-kuc-tournament-parity/im-results/cycle-matching-review-agent50.md), exact review blob ca0724f643f20430e3a3a98fde780ab28f8ed7f4; [cycle-matching and regularity Lean certificate](../../problems/sikora-kuc-tournament-parity/im-results/Carousel50.lean), blob b930d114b110e5e88872a9d8f85e18006b795f4c, twelve standard-only axiom reports. Exact indexed source pages and direct older works checked; direct new PDF retrieval unavailable. Three distinct nonauthor ACCEPTs; internal verification complete. Remaining questions are separate.
