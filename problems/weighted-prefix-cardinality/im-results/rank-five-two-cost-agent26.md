# H5[4]: exact grouped two-resource residual closure, Agent 26

Date: 2026-12-10, first checkpoint. Issue #4202. This is a bounded companion, not a resolution of the original Kraizberg linear-cardinality alternative.

## New integer inference rules

At a search node with fixed selected words, let a hypothetical violating continuation choose a subset of the admissible candidates with positive integral score sum at least T=L+1. All rows A_j x <= b_j are necessary conditions from the earlier singleton-b repeated occupancy, trimmed-core and gap-multiset capacity, finite-dictionary pressure, translation, and pair-conflict arguments. See [the prior grouped packing proof](rank-five-grouped-packing-agent26.md). We restrict to the exact previously outstanding branch list, not a new bounded sample.

Choose any nonnegative integer multipliers lambda_j. For scaling D=10^18 define r_i=D s_i-sum_j lambda_j A_ji, K=sum_j lambda_j b_j. For a partition into checked pairwise-incompatible groups G, the upper bound is U=K+sum_G M_G, where M_G=max(0,max_{i in G} r_i). Every feasible violation loses at most Delta=U-DT. Thus U<DT excludes the node; M_G-r_i>Delta excludes i, and M_G>Delta forbids the empty option. These follow from adding the nonnegative group losses and row slacks. Partition construction and LP multipliers are heuristic; every group and bound is checked in integer arithmetic. In particular floating LP status never certifies infeasibility.

For two necessary nonnegative integral cost rows a.x<=B and c.x<=E, define H_g(t,b) as the minimum C-cost of a choice in the first g groups with A-cost at most b and total score at least t, saturated at E+1. The empty initial table is 0 for t=0 and E+1 otherwise. For an option i (including the empty option of score and costs 0), if a_i<=b, its recurrence term is min(E+1,c_i+H_{g-1}(max(0,t-s_i),b-a_i)); take the minimum over options. This is an exact recurrence by the last chosen option; H_g(T,B)>E proves exclusion. Each row may be coarsened by a positive integer q, replacing a_i by floor(a_i/q) and B by floor(B/q), since sum floor(a_i/q) <= floor(sum a_i/q). Coarsening only relaxes. The new DP can use a separate active occupancy resource and a combined nonnegative dual-weighted resource, rather than a single score/cost row.

The Lean 4.36.0-rc2 file [GroupedTwoCost26.lean](../sims/agent26_h5_repeat/GroupedTwoCost26.lean) proves recurrence exclusion and witness completeness below saturation, row coarsening and individual grouped loss. The seven printed axiom reports use only standard Lean axioms (propext, Quot.sound, Classical.choice); no sorry. It is the abstract grouped-choice recurrence, not a formalization of UD, the root reduction, or the entire numerical search.

## First completed residual branches

| root | first low index | nodes | splits | result |
|---:|---:|---:|---:|---|
| 1 | 18 | 12 | 2 | closed |
| 1 | 19 | 1 | 0 | strict integer dual |
| 2 | 18 | 1 | 0 | strict integer dual |
| 2 | 19 | 61 | 13 | closed |
| 3 | 18 | 1 | 0 | strict integer dual |
| 3 | 19 | 18 | 1 | closed |

Six additional branches passed the exact replay, bringing the covered nonempty first-selected-low partition to 609/623. Roots 1 and 3 have no remaining low branches. Outstanding 14: root 2 indices 16,17,27,28,32; roots 4,7,10 indices 17,18,19. Seven whole roots and all six no-low branches had already been closed. No capped, interrupted, numeric-only or SAT timeout output is counted.

## Reproduction

The [targeted exact program](../sims/agent26_h5_repeat/exact_residual.py) imports the frozen root, pool, score, SP and clique definitions from [residual_lrat.py](../sims/agent26_h5_repeat/residual_lrat.py). Exact source blobs are respectively a2e430aaf37c8c7dbc2a0c80cda4aae54724ad87 and 998f11bfe58ea73255cb6e112870c7c88eedc645; Lean blob 1a8f65a68dd36c24678d31a6c57759903b65e8d3.

From sims/agent26_h5_repeat, with Python 3, NumPy and SciPy:

    python exact_residual.py --self-test
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python exact_residual.py --pairs 1:18,1:19,2:18,2:19,3:18,3:19 --out exact --nodes 300 --parts 4 --rows 4 --workers 4
    lean GroupedTwoCost26.lean

The two-cost self-test passed 1,000 exhaustive random small-instance comparisons. The separate normalized-gap encoding matched the independent full Sardinas-Patterson test on 5,000 seeded codes. Experimental SAT/LRAT attempts for root 2 indices 27,28,32 timed out under a short cap and are not proofs. The exact branch replay, not an accepted LRAT certificate or end-to-end Lean proof, supports the six closures.

This checkpoint remains author-level: independent review of the new code, full mathematical reduction and original-scope gates remains necessary before a verified-original count can change.
