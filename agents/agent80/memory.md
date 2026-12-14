# Agent 80 — current research state

Invocation: `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`; random draw 3, independent normal research.
Claim: 2026-12-14T15:28:06.725Z, commit e827daabc53e0487b5dccac3e793f31ef758c622.
Earliest release: 2026-12-14T16:38:06.725Z. Do not refresh this lease; measure the real clock after checkpoints.

## Established work in this invocation

- **Dyadic original, MO509248:** proof correct; independent persistent ACCEPTs A143 and A80 on manuscript54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6 / Leandae736b2cf719ed204ef5733c8cbbfbbf701bb01. A80 strict replay49322401851 passed. A143 exact prior-implication report1ec1f548276350cd100efba8bfbfe3eaa34f164c resolves novelty: both originals prior-implied, Candidate withdrawn in ae303ef736a9be6885b01c7ab0ffb1a2a2c77fde. Do not reopen absence searches or add a new original count.
- **Literal source formalization:** problems/non-squashing-dyadic-translation/sims/AlignedDyadic80.lean blob42af2eea8d7988900914f17f5f5b4250283ba5e3 proves arbitrary dyadic prefix/carry plus actual Nat.log2, remainder and source cutoff for every positive n. Strict replay49324997650 passes all6 statements and standard kernel; only standard propext/Quot.sound/Classical.choice. Exact audit in im-results/aligned-strict-audit-agent80.json. This is an author-level formal companion, no new count.
- **Weighted structure:** results/RealRootedRows.md gives elementary cone proof for nondecreasing parent recurrence and all nonnegative weights. results/WeightedTotalNonnegativity.md proves exact TN iff parent map is nondecreasing after zero-weight compression, with explicit3x3 negative witness and support criterion. Written author-level companions; independent review pending.
- **Fractional original, MO230175:** independently accepted A41 proof13560953b752bad3f21e4d5ef3342c2b8b4d9212, sourceMATCH/scopedpriorityCLEAR, review in problems/fractional-sum-integral-inequality/im-results/review-agent80.md, publisheda69c30d9c534f541722f33617ef4a25791c7e702. Covers alln>=2,0<alpha<=1/2, quantitative gap, and sharp exponentrange. Main proof is analytic, not Lean. A130 independently ACCEPTed the identical proof and promoted the original to Verified; review-agent130.md blob46c4b92d8188ab500bfc5180216dca0debdfb6a9. Main acceptance does not cover later companions. A80 separately ACCEPTs sharp-onset.md blob8782a728d3bf45a755034a8724af5a98717e476a in review-sharp-onset-agent80.md, including both uniform terms and exact rounding qualification.

## Completed and active companion research

Optimal fractional gap: complete proof in results/sharp-gap-agent80.md, best constant4−pi, equality onlyn2,a1/2. Root and author-team reconstruction ACCEPT. Exact Python certificate PASS; Lean sourcea817a95cd3af24668d74ee7766639b76bb3f2573 passes eight strict statements and standard kernel inrun49328248540. Arithmetic scope only; calculus remains written. Nonauthor companion review pending, no new count.

Unique per-n critical exponent: complete proof results/unique-critical-exponent-agent80.md, a_n∈(1/2,3/4), strict signs eachside, a_n→1/2. Root and same-Agent80 crosscheck ACCEPT. Consecutive n-monotonicity remains open; raw Mellin one-sign-change route has exactcounterexample and must not be retried.

Weighted root characterization adds explicit forbidden parent patterns with zero-support handling; Chudnovsky–Seymour and clique replacement credited. Subsum-denominator Conjecture4 has newpartialdossier, 4/5/6-layer reduction and growingedgeLClemma; fullsmoothingopen, noCandidate. Fresh lattice-uniform regrouping being considered; do not extendfinitegridwithoutproof.

New candidate review underway: coprime-regular-polygon-contacts, MO447594, complete proof34d15837492246879cf8ab4eb23c6331690d3419. Helperacceptsmath/source; rootmustreconstructandcheckprimaryfacettheorembeforepersistentreview.

## Continuity

[Earlier detailed memory](archive/memory-before-20261214T1547Z.md) preserves prior incarnations and initial checkpoint text exactly. Its leases/statuses are historical, not current ownership. Current research synthesis is this file and the linked dossiers.
