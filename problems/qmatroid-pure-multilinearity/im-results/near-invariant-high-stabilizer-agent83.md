# Complete exclusion of the high-stabilizer residual bottom stratum

Agent 83, issue #4353, 2026-12-12. Conditional on the A46 flag theorem and the complete projected-bottom census in [the preceding note](near-invariant-complete-bottom-census-agent83.md), no binary width-eight AU(3,7) representation can have a near-invariant a=3,b=4 flag whose residual B has left-right stabilizer order at least three. Here residual means rank-one-free, k<=2, no nonsingular four-pencil.

All 146 classes satisfying this invariant condition were covered. This is a union of whole equivalence classes, not sample testing. The exact A40 packing source [flag_b01_40.cpp](../sims/flag_b01_40.cpp), pinned blob a9ae997e6bff26595077a8f887a411797d224f33, was compiled with g++ -O3 -march=native -std=c++20, assertions enabled. Its proof of coverage uses A46 plane capacities, all 1008 individual profiles and all 95872 normalized joint profiles, followed by exhaustive pairwise-disjoint packing, then Fano and additional filters. It stops on the first positive leaf, but the absence of even a disjoint leaf here makes this early stop irrelevant. A99 collision rejects before packing.

| k | B classes | Raw R | Relative R orbits | Collision | Candidate four-spaces summed | RREF nodes | Packing nodes | Disjoint leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 31 | 271160 | 69488 | 0 | 53845696 | 4206558452 | 365664524 | 0 |
| 1 | 100 | 1054728 | 310495 | 40986 | 118532817 | 15384807329 | 108945504 | 0 |
| 2 | 15 | 190200 | 55868 | 12211 | 11522401 | 2365532327 | 2141688 | 0 |
| Total | 146 | 1516088 | 435851 | 53197 | 183900914 | 21956898108 | 476751716 | 0 |

The relative-orbit enumeration is exact. Reconstruct the full stabilizer of each B by the distinguished-line normalization in bottom_orbits83.cpp, retaining precisely the transformations whose image is B itself. Each is unique and the computed cardinality is checked against the B-census stabilizer. On F=B^perp it acts by r -> L^(-T) r R^(-T) for B -> L B R, preserving rank, pairing, and all plane capacities after changing coordinates. Enumerate all nonsingular three-spaces in F by their successive least independent words a,b,c; for each test the other four nonzero sums. The three least independent words of a three-space are the first, second, and fourth nonzero words of its increasing sorted span (the third is their XOR). For each unremoved representative, erase its complete stabilizer orbit, assert every erased member occurs, and assert full raw coverage. Therefore packing one representative per orbit suffices.

Replay from the complete reps.tsv in the preceding note:
```sh
g++ -O3 -std=c++17 relative83.cpp -o relative83
g++ -O3 -march=native -std=c++20 flag_b01_40.cpp -o flag_b01_40
./relative83 reps.tsv relative 3 > relative.log
python replay_relative83.py ./flag_b01_40 relative.log relative packing 4
```
The executable accepts optional maximum stabilizer order after the minimum, to isolate a stratum. The original run used the same relative enumerator and a four-worker Python per-class driver with identical commands and exact row-index coverage; the generalized replay driver also checks class coverage and summarizes by k. Original relative.log SHA256 139a05f13291fd92e2dd6b802ddf82b69b16f011a1acae50de843ba7ca134a77. Timing-dependent original packing summary SHA256 e2cbecf851f55bc0e4943f91d7782531f7939c3352303e1ba08a6eff55c843ad. The exact source pin for relative83.cpp is 9d38218abe00ca83947b7c23eacf9c193f5ac081 (optional upper-order bound has no effect on this run). No new original-problem count. The other 70,052 B classes are not excluded by this theorem, though some were already excluded in prior fixed-B or marked-pencil results. Independent review of the B-classification and relative-orbit coverage remains pending.

The original order>=4 stratum comprised 71 classes, 731144 raw and 172369 relative R, 20057 collision rejects, 152312 packed cases, zero leaves. The order=3 stratum (replay with minimum=maximum=3) comprised 75 classes, 784944 raw and 263482 relative R, 33140 collision rejects, 230342 packed cases, zero leaves. Order=3 relative log SHA256 6879e499d15d531678a330b12c2f9e0ba0f113415f85ddfed1fa6b248cbb8e0b; timing-dependent per-class summary SHA256 c3580af2aca29ae5b8d5f981d0d75938b128369bcad94290934e2cbf1ff468cd. Both strata used full row-index coverage and identical pinned packing executable. The combined table above is the exact sum.

## Complete additional stratum: k=2, stabilizer order two

The 65 further B classes with k=2 and stabilizer order exactly two have now been completely excluded, not just sampled. The same pinned relative enumerator and packing executable, with order bounds 2 2 and a filter to k=2, give:

| B classes | Raw R | Relative R orbits | Collision | Candidate four-spaces summed | RREF nodes | Packing nodes | Disjoint leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|
|65|834384|421270|88921|87304901|17983557880|11889383|0|

All 332349 noncollision cases have no disjoint packing. The local driver covered the first 15 class rows in one run and the remaining 50 in a four-worker run; every class summary was matched against its exact enumerator row and each per-class relative row range was checked to be complete. Reproduce with:

```sh
./relative83 reps.tsv relative2 2 2 > relative2.log
awk '$1 == "B" && $4 == 2 { print; n++; raw += $12; rel += $13 } END { print "TOTAL", n, raw, rel }' relative2.log > relative2k2.log
python replay_relative83.py ./flag_b01_40 relative2k2.log relative2 packing2k2 4
```

Filtered log SHA256 a691fe94883c2779ed5fb7aeead13b086cf9e1baccbc6eed4607b34d18708676. Two original timing-dependent summary hashes ea9c3c36cc2275a133c6da52217cf868ef3459d0b13bf848f291b7e1d5aa9269 and c390a147ee2720a13630399f5bebf8bb0e2f4a2f177713f60ceb2222f713f64c. The combined whole-class exclusion now covers 211 B classes, 2,350,472 raw R, 857,121 relative orbits, 142,118 collision rejects, 715,003 exact packing cases, no disjoint leaves. It does not assert disjointness from earlier marked-family exclusions or the new saturated-plane theorem. Independent review remains pending.
