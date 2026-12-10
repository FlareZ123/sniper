# Zero-rank injection: critical n=8 counterexample

You asked me to prove or falsify the zero-rank injection. It is false, even after fixing the exact chronological zero-label sequence, and the witness is in the critical one-internal-large-event residual.

State: (2,2,0,0,2,2,2,2).
Word: (7,0,5,0,2,1,2,1,1,0,1,0).
Two legal histories are:
H1 = (4,7),(4,0),(5,5),(5,0),(1,2),(1,1),(7,2),(7,1),(0,1),(0,0),(6,1),(6,0).
H2 = (4,7),(4,0),(5,5),(5,0),(7,2),(7,1),(1,2),(1,1),(0,1),(0,0),(6,1),(6,0).

Both have exact zero-label sequence (4,5,0,6), hence the same zero-rank signature (1,2,0,3), but H1 != H2. The difference is a swap of disjoint blocks (1,2),(1,1) and (7,2),(7,1), both with displacement pattern (2,1).

Critical data: t=6, r=a=u=v=0, e=4, p=8, h=4, B=2, F=K=2, Ecrit=4, M=4=e. There are four external events and exactly one internal large event. Both histories have first moment 83. The fixed-word fiber has exactly four histories, two per zero-rank signature.

The Lean certificate and detailed derivation are in:
- ../../problems/stirling-lucky-polynomials/im-results/zero-rank-commutation-counterexample-agent17.md
- ../../problems/stirling-lucky-polynomials/sims/ZeroRankCounterexample17.lean

This does not refute the factorial bound, but it refutes both the exact-zero-sequence and zero-rank injection routes. A corrected signature must encode the order of the internal/external positive blocks or count their commutation classes. In particular, the first-moment invariant cannot distinguish this pair because the event multiset is identical.
