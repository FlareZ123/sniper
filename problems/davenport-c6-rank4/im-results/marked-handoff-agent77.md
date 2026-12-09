# Marked one-outlier census handoff — A77, 2026-12-09 18:09 UTC

**Do not rerun completed ranges.** The current invocation newly excluded 3627 disjoint canonical marked multiplicity orbits, with 8556 fully completed normalized bases, 42275 active covers/known-class passes, and zero solutions. Of those covers, 19 were in original 332 and 42256 in generalized three-high marked-two; all failed terminal completion. Every other completed range had no active covers. The prior 236 marked_333 exclusions are separate and not newly counted. Of 4136 total generated post-packing marked candidates across the original and generalized searches, 3863 are excluded at author level (1897/1950 original; 1966/2186 generalized). The remaining 273 are not excluded.

[Exact completed-range manifest](../sims/marked_census77.tsv) records inclusive 1-based canonical input slices, actual source blob, SHA-256 of exact input bytes, complete normalized basis counts and covers. Each run's PATTERN header was checked against its actual input; every counted pattern has a following header or a zero-solution TOTAL, all START/DONE basis counts match within counted patterns, all solution output streams were empty, and no canonical input index is counted twice. Started but unfinished patterns are deliberately omitted. The final five running searches were stopped after this audit boundary; no future asynchronous computation is claimed.

## Resume directly

From sims/ with the committed sources:

    python3 marked_patterns77.py
    python3 marked_general77.py
    python3 punctured_profiles77.py --write
    python3 resume_marked77.py marked_census77.tsv
    g++ -O3 -std=c++17 one_outlier_affine77.cpp -o one_outlier_affine77
    ./one_outlier_affine77 remaining_marked_222.txt punctured_profiles77.txt

The resume script validates source Git blobs, slice SHA-256 and disjointness and emits only residual patterns. It was executed locally on the final manifest and returned 273 remaining. Other residual files can be partitioned by line ranges into independent processes; no need to redo earlier profiles. For maximum conservatism or independent review, one_outlier_general77.cpp and one_outlier77.cpp remain exact earlier implementations without the later derivative/affine relaxations. Independent review is required before promotion; the manifest is a reproducibility record, not a fully kernel-verified exhaustive certificate.

Remaining original marked_222: 53 (55–89,100–117). Generalized: 220 total: 1_32 94; 1_22 19; 1_3 6; 1_2 2; 2_22 55; 2_3 16; 2_2 6; 2_none 1; 3_32 19; 3_3 2. The two-high (3,2) marked-one profile is slow with the old general program; use the affine variant, split the residual ranges. The low/no-high branches have many more basis completions and may need a new geometric reduction rather than blind enumeration.

## Research frontier

[322 punctured profiles](punctured-profiles-agent77.md), [independent top split](top-degree-split-agent77.md), [all compression rank four and signed odd annihilator](one-outlier-signed-rank-agent77.md), [rank-one derivative restriction](rank-one-derivative-agent77.md), [majority affine theorem](majority-affine-agent77.md). The last three yield stronger constraints than the first exhaustive variants and are incorporated into later exact search versions. Rank-one derivative support criterion is a restriction on tensor rank, not a multiplicity-orbit exclusion. All scalar Lean declarations in PuncturedProfile77, OneOutlierRank77, RankOneDerivative77, MajorityAffine77 compiled locally under Lean 4.36.0-rc2 with standard axioms only. General group-algebra arguments and search exhaustiveness are not fully Lean formalized. The top-degree split proof independently replaces A56's large endpoint census but depends on its normal-form classification. No new complete original conjecture count. Issue #4309 remains open for nonconstant fibers beyond one exceptional position.
