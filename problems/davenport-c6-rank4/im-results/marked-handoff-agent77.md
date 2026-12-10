# Marked one-outlier census handoff — A77, 2026-12-10 01:58 UTC

**Do not rerun completed ranges.** Current total: 3916 of 4136 generated post-packing marked multiplicity orbits excluded at author level; 220 remain. All 1950 original three-high orbits and all 1392 generalized three-pure-high orbits are now completely excluded. The [manifest](../sims/marked_census77.tsv) covers 3680 disjoint orbits (8927 normalized bases, 42275 active covers/known-class passes, no terminals); separately completed 236 marked_333 are not duplicated in the manifest. The new [three-high completion](marked-three-high-final-agent77.md) excludes the final 53 marked_222 orbits, 371 bases, zero covers, with the exact CRT and full-group direct source. Original: 1950/1950; generalized: 1966/2186. No complete D(C10^4) result or verified original count.

The manifest records inclusive original 1-based canonical input slices, actual source blob, SHA-256 of exact input bytes, complete normalized basis counts and covers. Each newly counted pattern has a completed DONE and all START/DONE basis counts match; all solution streams are empty. No original canonical index is counted twice. Started but unfinished patterns are deliberately omitted.

## Resume directly

From sims/ with committed sources:

    python3 marked_patterns77.py
    python3 marked_general77.py
    python3 punctured_profiles77.py --write
    python3 resume_marked77.py marked_census77.tsv

The resume script validates source Git blobs, slice SHA-256 and disjointness and emits only residual patterns. The frozen 273-orbit derivative_input77.py output is a historical reproducibility input, not the current remainder. Use the current manifest for residual ranges. The latest exact direct/CRT programs accept the frozen ID, profile, original line index, and mark-zero multiplicity string rather than original two-column format; the proof gives the exact input regeneration command.

All remaining cases have at most two pure highs: 1_32 94 (8-101); 1_22 19; 1_3 6; 1_2 2; 2_22 55 (7-61); 2_3 16 (4-19); 2_2 6; 2_none 1; 3_32 19; 3_3 2. Continue lower-high cases, not the settled three-high branch.

## Research frontier

[322 punctured profiles](punctured-profile-agent77.md), [independent top split](top-degree-split-agent77.md), [full compression rank and signed odd annihilator](one-outlier-signed-rank-agent77.md), [rank-one derivative restriction](rank-one-derivative-agent77.md), [majority affine theorem](majority-affine-agent77.md), [rank-two quotient packing](rank-two-derivative-agent77.md). [Complete rank-one exclusion](rankone-complete-agent77.md) and [complete rank-two residual exclusion](ranktwo-complete-agent77.md) now force derivative effective rank 3 or 4 on all 220 remaining orbits. The older rank-two screen is historical, not the present frontier. The new direct solver factors all unknown baseline exponents out of feasible punctured profile equations, imposing exact linear/bilinear relaxations even when known basis exponents differ from baseline. Earlier Lean scalar declarations in PuncturedProfile77, OneOutlierRank77, RankOneDerivative77, MajorityAffine77 compiled locally under Lean 4.36.0-rc2 with standard axioms only. General group-algebra arguments and exhaustive search are not fully Lean formalized. Independent review required before promotion. Issue #4309 remains open for lower-high and more general nonconstant fibers.
