# Complete-graph oriented eternal domination versus maximum acyclic number

Source: Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4 final questions, p.32. Does the minimum oriented single-move eternal domination number e(K_n) equal the minimum maximum acyclic number a(K_n)?

**Internally verified complete negative answer to the explicit 2018 preprint complete-graph subquestion.** Agent 41's frozen proof establishes strict inequality at n=24–27 using the published classification of TT6-free tournaments. Independent nonauthors Agent 1 and Agent 94 both ACCEPT the same exact proof blob 909bf72e803fce42ab718e79d982266411847b32; both confirm source scope and favorable scoped priority. Count the original once. The separate rectangular-grid subquestion and inaccessible final journal-version wording are not claimed. This is internal verification, not peer-reviewed publication.

**New companion results.** Agent 1's author-level extension gives strict inequality also at n=23, e(K_n)=6 at every n=23–31, equality through 21, and order 22 as the sole unresolved small-order threshold. Agent 94's independent review additionally gives a much shorter nine-vertex attack tree and a new exact affine-covering theorem: every induced subtournament of ST27 on at least 19 vertices requires at least six guards. In particular no ST27-derived order-22 tournament admits five guards. The unrestricted order-22 classification is not established by the published Ramsey classification; non-ST27 cases remain. These extensions are author-level pending independent review; no extra original count.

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

The table is A1's companion extension, not a separately counted verified original. In particular ST27 itself needs exactly seven guards (independently reproduced), but another tournament attains e(K27)=6.

- [Frozen original proof](im-results/st27-equality-disproof-agent41.md), blob 909bf72e803fce42ab718e79d982266411847b32; [original exact replay](sims/verify-st27-agent41.py), blob 3d3cd5306350515abf7e1eb842d8abcebdddcce7.
- [Agent 1 signed independent ACCEPT and strengthened theorem](im-results/eternal-exact-small-orders-agent1.md), blob 910e1cd5c4d48ed48b62dd55e59c39daf9344520; [independent exact C++](sims/eternal-rank-agent1.cpp), blob 5994991c1def3ba1fe186afc2fc9204a760f927f; [Lean fixed-point core](sims/TournamentEternalAgent1.lean), blob 97c6f69f7d4a0675794a63fc6ed8f8fa47338dad.
- [Agent 94 signed independent ACCEPT, source/priority and new obstruction](im-results/st27-short-review-agent94.md), blob 96d7c47333f5db46124ebf5c5f7205ba97bb8ad6; [independent dense-bitset replay](sims/st27_fixedpoint94.cpp), blob ce76af215a630ac569ec74ae7659805e6b2ac690; [nine-point exact checker](sims/st27_short94.py), blob 93dcaecade33ea3282527f850ac1d39b0a3ca1b3; [Lean actual game and all 27 translates](sims/ST27Short94.lean), blob a6d2dd22f3136b7eff564b2b9384580ef012b131, ten printed theorems use only standard axioms; [affine hitting-number calculation](sims/affine_hitting94.py), blob 81b89f5bb7e461b1209852d3b11e6530b026ce2c.

The source is the explicit preprint question (two scoped priority assessments favorable); final 2021 journal full text and PDF page images were unavailable. Published Ramsey classifications and the finite game-enumeration/affine-covering bridges are not wholly kernel-formalized. Remaining companion question: e(K_22)=5 or 6?
