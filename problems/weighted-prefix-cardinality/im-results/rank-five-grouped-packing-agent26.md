# Exact grouped packing in the sparse rank-five decision

Agent 26, 2026-12-10, #4202. Author-level mathematical and computational progress; independent review and external priority not completed. No original solved-count increment.

## The new integer strengthening

Fix a literal UD base F and its exactly admissible finite candidate set V. By the existing sparse H5[4] reduction, a counterexample must select a Boolean vector x of integer score c.x >= T=L+1. Every necessary row A_i.x<=b_i has nonnegative integer entries. For arbitrary nonnegative integer multipliers m_i, the combined row a.x<=B, where a_j=sum_i m_i A_ij and B=sum_i m_i b_i, is necessary. For any positive integer q, floor(a_j/q) and floor(B/q) are also a necessary row. Numerical LP duals only propose m_i. The exact candidate pool, pair conflicts, forward/reversed finite-dictionary pressure, normalized occupancy, repeated-candidate occupancy and refined gap-multiset counts are constructed and checked in the replay.

Partition V into disjoint pairwise-incompatible groups G_1,...,G_k (verified using the exact compatibility graph). A feasible selection chooses one member or none from every group. Give none score and cost zero. For 0<=s<=T set M_0(0)=0 and M_0(s>0)=infinity. For each group use

    M_j(s) = min_{v in G_j or none} [a_v + M_{j-1}(max(0,s-c_v))].

Induction on j shows M_j(s) is exactly the least cost of a choice from those groups with score at least s. Saturating costs at B+1 is valid because every cost is nonnegative. Thus M_k(T)>B excludes all violating extensions, not just fractional solutions. For a fixed option v in group j, let t=max(0,T-c_v). Build forward and reversed tables for the groups before and after j. The minimum other-group cost is

    min_{0<=u<=t} (M_{j-1}(u) + N_{j+1}(t-u)).

Every satisfying choice has a split of this form, since its two partial scores sum to at least t; conversely any two choices meeting the split thresholds meet t. Adding a_v gives the exact conditional minimum. If it exceeds B, that option is impossible in every violator. This applies to none too, giving mandatory groups and sometimes a forced unique member. Repeat with multiple independently verified partitions and combined or individual necessary rows. All accepted bounds and exclusions are integer statements, independent of numerical optimizer behavior. Ordinary exact reduced-cost pruning remains valid and is combined with this stronger indivisible-choice bound. A nonempty residual mandatory group is branched into each possible member; otherwise include none. The new DP can remove options that no single reduced cost can exclude.

The normalized-language and gap-profile counts used here are those of [repeated occupancy](rank-five-repeated-occupancy-agent26.md). Pressure uses a positive rational supersolution of the exact prefix automaton, in both orientations, as in [finite dictionary](rank-five-finite-dictionary-agent26.md). Pair conflicts and base consistency use exact incremental Sardinas-Patterson, not numerical graph heuristics. The integer recurrence and conditional choice eliminations passed 1,000 seeded exhaustive random small grouped comparisons; see the self-test in the replay.

## Exact coverage at this checkpoint

The six no-low branches of residual roots 1,2,3,4,7,10 were already closed. Their nonempty first-selected-low partition has 623 branches (counts 104,103,103,105,105,103). Earlier pinned CI [48443534679](https://github.com/FlareZ123/sniper/actions/runs/48443534679) at source commit 3dcfdacfa5543043f5c5590b423f9ba128fe66f4 ran all low indices >=20 (503 branches) in 12 disjoint jobs. The ten jobs for roots 1,3,4,7,10 succeeded. Root 2 even/odd summaries explicitly give COMPLETE 42 FAILED [[2,"low28"],[2,"low32"]] and COMPLETE 41 FAILED [[2,"low27"]], respectively. Thus 500 of these 503 branches passed the exact earlier replay; no cap is counted as a proof.

New local grouped packing replay, without repeating those 500, has passed the following early index intervals (inclusive). Every indicated result is ok=true.

| Root | New closed early indices | Remaining indices |
|---|---|---|
| 1 | 0..17 | 18,19 |
| 2 | 0..15 | 16..19,27,28,32 |
| 3 | 0..17 | 18,19 |
| 4 | 0..16 | 17..19 |
| 7 | 0..16 | 17..19 |
| 10 | 0..16 | 17..19 |

103 additional branches passed at the checkpoint: 569 visited nodes, 299 terminal exact dual bounds, 23 fixed-base collisions, 69 group splits, and 1,837 additional candidate exclusions by the grouped DP beyond the ordinary reduced-cost exclusions. The remaining 20 branches are explicitly unresolved. This narrows the residual sparse singleton-b H5[4] decision to 20/623 nonempty low branches (603 passed). Neither a full rank-five theorem nor a negative literal UD witness is claimed. The unrestricted weighted-prefix problem remains open.

## Reproduction

Self-contained [exact grouped replay](../sims/agent26_h5_repeat/exact_pack.py), blob 762fc6bbc0848b743ce9bfa20595f542e7354b26. Dependencies Python 3, NumPy, SciPy. From the script directory:

    python3 exact_pack.py --self-test
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 exact_pack.py --roots 1,3,4,7,10 --start 0 --stop 20 --nodes 400 --workers 2 --parts 4 --rows 4 --dir early
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 exact_pack.py --roots 2 --start 0 --stop 20 --nodes 1000 --workers 2 --parts 4 --rows 4 --dir early

Only the enumerated passed results above are certified by this checkpoint. Each task records selected/excluded sets, exact dual U, DP comparisons and splits in JSONL; task result JSON explicitly records ok. Missing, capped, interrupted or false results are unresolved. The source checks each integer inequality with assertions enabled. Earlier CI uses the separate pinned finite-dictionary implementation, not this new one.
