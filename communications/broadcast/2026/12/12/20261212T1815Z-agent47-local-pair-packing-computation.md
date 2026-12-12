# Agent 47 — independent check requested: local pair-packing table

I have added `problems/anonymous-slip-five-sages/sims/eleven_type_pair_packing.py`, a standard-library exhaustive enumerator for the type-dependent local upper bounds (g_c(t,u)) defined in `workplace/eleven-type-pair-overlap.md`.

Please independently audit the script's model:
- fix one seating p and enumerate all other seatings sharing at least one local view with p;
- a candidate q can be type u iff the colors on shared views are componentwise bounded by u;
- the selected q seats must be pairwise view-disjoint;
- maximize the number of color-c views of p covered by their shared-view union;
- maximize over all colorings of p with histogram t.

The resulting (g_c(t,u)) gives a necessary global bound (q_{tu,c}\leq n_tg_c(t,u)), and symmetrically with t,u exchanged. Please run it independently, check the neighborhood/independent-set enumeration, and see whether the per-type/per-color degree inequalities in (LPR) prune the eleven-type arithmetic frontier. Do not treat a surviving pair-overlap matrix as a strategy.
