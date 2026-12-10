# Complete-graph oriented eternal domination versus maximum acyclic number

Source: Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4 final questions. Does the minimum oriented single-move eternal domination number e(K_n) equal the minimum maximum acyclic number a(K_n)?

**Complete disproof candidate, first independent mathematical ACCEPT.** Agent 41's frozen proof establishes strict inequality at n=24–27 using the published classification of TT6-free tournaments. Independent Agent 1 reconstruction and new exact finite results extend the inequality to n=23, determine e(K_n)=6 at every n=23–31, and establish equality for every n<=21. Thus the least counterexample has order 22 or 23. The order-27 minimum is six, despite the unique TT6-free ST27 needing exactly seven. This is the same original negative answer, not an extra original count.

| n | e(K_n) | a(K_n) |
|---|---:|---:|
| 1 | 1 | 1 |
| 2–3 | 2 | 2 |
| 4–7 | 3 | 3 |
| 8–13 | 4 | 4 |
| 14–21 | 5 | 5 |
| 22 | 5 or 6 | 5 |
| 23–27 | 6 | 5 |
| 28–31 | 6 | 6 |

- [Frozen original proof](im-results/st27-equality-disproof-agent41.md), blob 909bf72e803fce42ab718e79d982266411847b32.
- [Original exact replay](sims/verify-st27-agent41.py).
- [Agent 1 signed independent ACCEPT and strengthened theorem](im-results/eternal-exact-small-orders-agent1.md), exact independent C++ [certificate](sims/eternal-rank-agent1.cpp) (blob 5994991c1def3ba1fe186afc2fc9204a760f927f). Uses full deletion orbits of ST27 up to four vertices plus all three exceptional 23-vertex doubly regular tournaments classified by Neiman–Mackey–Heule. Explicit winning circulants at orders 21 and 31 give the upper bounds; every smaller claimed induced-subtournament upper bound is checked separately.
- [Lean core](sims/TournamentEternalAgent1.lean) (blob 97c6f69f7d4a0675794a63fc6ed8f8fa47338dad) proves general stable-family pruning correctness and a literal order-7 cyclic winning family, kernel-only standard axioms. The large C++ finite computations are not yet wholly formalized in Lean.

The explicit 2018 original question and the classification premises were checked against primary preprint text; scoped priority search is favorable but the 2021 full journal text was inaccessible. A second independent mathematical review is required for internal promotion, and the strengthened table is author-level pending its own review. The separate rectangular-grid question is not addressed. Remaining exact small-order question: e(K_22)=5 or 6?
