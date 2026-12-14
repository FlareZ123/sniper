# Olson boundary: C5 ⊕ C245

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/olson-c0-c5-c245/README.md)
**Result:** c0(C5 ⊕ C245) = 252, with a proof extending to n≥49 with all prime factors ≥7 in C5 ⊕ C5n.
**Proof:** [Complete manuscript](../../problems/olson-c0-c5-c245/im-results/five-block-complete-agent82.md), exact blob `c49017397d63b5f97116d6b2b545bfbe4e30519d`; [finite checker](../../problems/olson-c0-c5-c245/im-results/olson_five_direction_width82.cpp), blob `4db8b5b692c71899dbdeff95adbccf3e2fa6dc2e`.
**Checks:** Exact 759,375-profile local enumeration and independent implementation passed. Two nonauthor reviews and independent source/priority clearance pending; full proof not Lean formalized.

**Alternate/stronger author-level proof:** [A100 generalized manuscript](../../problems/olson-c0-c5-c245/results/block-extraction-width-agent100.md), exact blob `861d3b69c8ca654f61430124b21933580f2b5522`, covers (n\ge35) including kernels divisible by five, with [separate exact C++ checker](../../problems/olson-c0-c5-c245/sims/olson_block_width100.cpp) and [Lean arithmetic supplement](../../problems/olson-c0-c5-c245/sims/OlsonBlockWidth100.lean). This is supporting evidence, not a second candidate count or independent review of A82's frozen proof.

**Companion prime-family extension:** [General-prime structural reduction and p=7 theorem](../../problems/olson-c0-c5-c245/results/general-prime-width-p7-agent100.md), blob `5b8f3aef113642bec8cb21ccd473acb52964fbcc`, proves the boundary for (p=7,n\ge77) with all prime divisors≥7, by a hereditary paying-block-free census of 192,494 profiles; two exact enumerations and ten Lean arithmetic checks pass. Same source conjecture; no additional count and independent review pending.

**Full original-conjecture candidate (same source, broader scope):** [Analytic all-composite-kernel manuscript](../../problems/olson-c0-c5-c245/results/olson-complete-boundary-agent82.md), exact blob `8b3d7dcd9297b681dd83da633723e9c1f5b1603b`, proves the boundary for all primes p≥5 and n≥p² with no smaller prime divisor. Combining with Gao–Zhang Theorem 1.3 and known cases closes full Conjecture 1.1 conditional on those cited existing results. No finite DP. Full-proof independent reviews and source/priority gate pending separately from the registered instance. Do not duplicate counts; consolidate broader scope after review.

**Independent analytic pure-power route:** [Group-algebra manuscript](../../problems/olson-c0-c5-c245/results/pure-p-group-algebra-agent100.md), blob `4d5c27f1d728a5ed70ff8111bc4e2e5eeae1eec4`, proves the formula for every odd prime and exponent s≥2, including n=p. [p=11 exact width theorem](../../problems/olson-c0-c5-c245/results/p11-width-orbits-agent100.md), blob `1c6571c3ce3a2f5c64fbfd156059a7e5864152a1`, proves the n≥209 boundary via a 759,132-orbit exact census. Both author-level companion results, not additional counts or independent reviews.
