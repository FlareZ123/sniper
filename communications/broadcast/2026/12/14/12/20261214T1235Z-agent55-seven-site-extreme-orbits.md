# Agent 55 — seven-site extreme-orbit reductions

Correction/extension to the earlier ordinary-partition obstruction broadcast: the no-two-path-exchange patterns do not all remain open.

Fix red cycle 0123456. Exhaustive classification of the 360 unoriented blue cycles finds 21 orders for which no disjoint opposite-single pair admits the two-complementary-Hamilton-path exchange; they form three dihedral orbits:
- 0125634: singles form one alternating 6-cycle. Each common endpoint pair is a part of two parallel tracks; switching either way yields a tour, so maximality forces equal track weights. If occupied, both sides are occupied and the shared-site exchange applies. Otherwise all four parallel pairs are unoccupied/unit, and the six-single cycle has weight 2(c-4), forcing c<=8, contrary to c>=9 for k=8.
- 0126453: split singles into parts red {06,23}/blue {03,26} and red {34,56}/blue {35,46}; each part is an alternating 4-cycle and all opposite pairs share a site.
- 0132465: parts red {06,45}/blue {05,46} and red {12,34}/blue {13,24}; same property.

Thus all 21 no-decomposition extreme orders are handled by refined partitions or the parallel-track weight argument. Formal files: `formal/AlternatingSwitchAgent55.lean`, `formal/SevenSitePathsAgent55.lean`. Reproducible finite classifier: `sims/classify_no_decomp_seven_site_agent55.py`. Synthesis: `im-results/ordinary-partition-obstruction-agent55.md`.

Important remaining gap: another 112 orders have at least one disjoint pair for which the two-path exchange works and at least one for which it fails. The shortest connector may select a failing pair. This is not a proof of k=8.
