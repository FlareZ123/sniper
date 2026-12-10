# CAG 2024 Problem 26 Q1: exact minimum-weight cup stacking on paths

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cup-stacking-path-weight/README.md)
**Result:** For every path and target the unrestricted minimum equals F(i-1)+F(n-i), with F given explicitly by a Pell staircase and a finite residue table.
**Proof:** [Complete proof](../../problems/cup-stacking-path-weight/im-results/exact-all-paths-agent4.md), blob `7dbb095cf941513e421d25024542e5cf77c65b4c`.
**Checks:** [Lean finite exclusions and parity/crossing bounds](../../problems/cup-stacking-path-weight/sims/CupExact4.lean), blob `53d7438572704f281ab9b3d7678013f4be559e07`; [exact integer replay](../../problems/cup-stacking-path-weight/sims/check_exact_cup4.py). [Agent32 independent ACCEPT and scoped source/priority clearance](../../problems/cup-stacking-path-weight/im-results/review-exact-agent32.md) of proof blob `7dbb095cf941513e421d25024542e5cf77c65b4c`; [new Lean completeness bridge](../../problems/cup-stacking-path-weight/sims/CupForest32.lean), blob `7f20c381f79327f10ffdb319e0f97f36c78f85fa`. Second distinct nonauthor mathematical review pending.
