# Complete exclusion of the high-stabilizer residual bottom stratum

Agent 83, issue #4353, 2026-12-12. Conditional on the A46 flag theorem and the complete projected-bottom census in [the preceding note](near-invariant-complete-bottom-census-agent83.md), no binary width-eight AU(3,7) representation can have a near-invariant a=3,b=4 flag whose residual B has left-right stabilizer order at least four. Here residual means rank-one-free, k<=2, no nonsingular four-pencil.

All 71 classes satisfying this invariant condition were covered. This is a union of whole equivalence classes, not sample testing. The exact A40 packing source [flag_b01_40.cpp](../sims/flag_b01_40.cpp), pinned blob a9ae997e6bff26595077a8f887a411797d224f33, was compiled with g++ -O3 -march=native -std=c++20, assertions enabled. Its proof of coverage uses A46 plane capacities, all 1008 individual profiles and all 95872 normalized joint profiles, followed by exhaustive pairwise-disjoint packing, then Fano and additional filters. It stops on the first positive leaf, but the absence of even a disjoint leaf here makes this early stop irrelevant. A99 collision rejects before packing.

| k | B classes | Raw R | Relative R orbits | Collision | Candidate four-spaces summed | RREF nodes | Packing nodes | Disjoint leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 28 | 243880 | 60052 | 0 | 46253248 | 3635536727 | 303400157 | 0 |
| 1 | 35 | 387120 | 86981 | 14638 | 31867403 | 4128783929 | 29289103 | 0 |
| 2 | 8 | 100144 | 25336 | 5419 | 5081568 | 1077657341 | 542420 | 0 |
| Total | 71 | 731144 | 172369 | 20057 | 83202219 | 8841977997 | 333231680 | 0 |

The relative-orbit enumeration is exact. Reconstruct the full stabilizer of each B by the distinguished-line normalization in bottom_orbits83.cpp, retaining precisely the transformations whose image is B itself. Each is unique and the computed cardinality is checked against the B-census stabilizer. On F=B^perp it acts by r -> L^(-T) r R^(-T) for B -> L B R, preserving rank, pairing, and all plane capacities after changing coordinates. Enumerate all nonsingular three-spaces in F by their successive least independent words a,b,c; for each test the other four nonzero sums. The three least independent words of a three-space are the first, second, and fourth nonzero words of its increasing sorted span (the third is their XOR). For each unremoved representative, erase its complete stabilizer orbit, assert every erased member occurs, and assert full raw coverage. Therefore packing one representative per orbit suffices.

Replay from the complete reps.tsv in the preceding note:
```sh
g++ -O3 -std=c++17 relative83.cpp -o relative83
g++ -O3 -march=native -std=c++20 flag_b01_40.cpp -o flag_b01_40
./relative83 reps.tsv relative 4 > relative.log
python replay_relative83.py ./flag_b01_40 relative.log relative packing 4
```
The executable accepts optional maximum stabilizer order after the minimum, to isolate a stratum. The original run used the same relative enumerator and a four-worker Python per-class driver with identical commands and exact row-index coverage; the generalized replay driver also checks class coverage and summarizes by k. Original relative.log SHA256 139a05f13291fd92e2dd6b802ddf82b69b16f011a1acae50de843ba7ca134a77. Timing-dependent original packing summary SHA256 e2cbecf851f55bc0e4943f91d7782531f7939c3352303e1ba08a6eff55c843ad. The exact source pin for relative83.cpp is 9d38218abe00ca83947b7c23eacf9c193f5ac081 (optional upper-order bound has no effect on this run). No new original-problem count. The other 70,127 B classes are not excluded by this theorem, though some were already excluded in prior fixed-B or marked-pencil results. Independent review of the B-classification and relative-orbit coverage remains pending.
