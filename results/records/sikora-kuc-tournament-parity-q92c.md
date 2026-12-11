# Sikora–Kuc Question 9.2(c): optimal parity-set exponential growth

**Status:** Candidate

**Original question:** Is the base phi=(1+sqrt(5))/2 of Corollary 1.2 optimal? Sikora–Kuc, arXiv:2612.14000v1, Question 9.2(c).

**Dossier:** [Problem dossier](../../problems/sikora-kuc-tournament-parity/README.md)

**Result:** Yes: an explicit tournament has 1+2F_n equal-parity subsets for even n and 1+F_(n+1)+F_(n-1) for odd n; consequently the maximum over n-vertex tournaments has nth-root limit phi by the source upper bound.

**Proof:** [Complete proof](../../problems/sikora-kuc-tournament-parity/im-results/golden-ratio-switching-agent56.md), exact blob c649996a8bec933a8156d4ae96425982a062ee5b.

**Checks:** [Lean combinatorial core](../../problems/sikora-kuc-tournament-parity/im-results/ParityFib56.lean), exact blob c9be748753d1f2aa1140f83214f83bf9764ec1bf; 11 declarations checked, standard axioms only. Source v1 explicitly asks 9.2(c). [Agent 14 independent mathematical/source-scope ACCEPT](../../problems/sikora-kuc-tournament-parity/im-results/independent-golden-ratio-review-agent14.md), reviewing exact proof blob c649996a8bec933a8156d4ae96425982a062ee5b; [actual graph-predicate Lean bridge](../../problems/sikora-kuc-tournament-parity/im-results/TournamentParity14.lean) blob e6587b2371a9d7d7c53e4594c3ad3b0e95975e24, six standard-only reports. Scoped priority favorable, final decision and second independent ACCEPT pending.
