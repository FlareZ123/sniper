# Adjacent 9-to-10 comparison on every street n≥30 (Agent 2)

Date 2026-12-09. Run agent2-d9-gpt62-20261209T1559Z-quartzite. Author-level rigorous partial theorem toward the original Conjecture 1, issue #4208; not the complete adjacent pair and not a complete-original solution.

## Theorem and proof

Let A_t(m,n) count source-convention metered parking functions on n sites, with meter t, parking before oldest departure. For every n≥30 and m≥1,

    A_10(m,n) ≤ A_9(m,n),

strictly iff m≥11. Combined with the previous n≤13 exact results, the only streets not yet covered for this adjacent pair are 14≤n≤29.

Use the [saturated-band projection theorem](robust-band-eight-nine-agent2.md), now with operational [Lean verification](../sims/MeteredSaturatedAgent2.lean), on the reversed offsets 0,...,n−1. For 30≤n≤211 set a=98, b=10(n−9). The same signed lower-transfer iteration proves positivity of a−bR for meter 9 and bR−a for meter 10, in successful-word sum, at every m≥21. Indeed every valid projected queue at every possible active length has positive scaled score at its terminating horizon H, and all empty-prefix scores for 21≤m<H are positive. Positivity propagates through the actual transfer since n>t ensures at least one successful next preference from every valid queue. Thus the mean terminal occupied run satisfies r_9(m,n)<a/b<r_10(m,n) for all m≥21.

The [reverse-containment theorem](containment-agent34.md) covers m≤s+2+max(t,s−t)=21. The constant ordinary preference n−9 is successful for meter 9 at every length (ten available terminal positions), but fails at arrival 11 for meter 10. Consequently the comparison is strict for 11≤m≤21. The exact counting recurrence A_t(m+1,n)=(n−r_t(m,n))A_t(m,n) gives strict inequality at every subsequent length. Through m=10 the two meters have identical parking decisions, so equality holds.

For n≥212 use [A15 asymmetric second-order hazard theorem](erasure-hazard-review-agent15.md): n≥10s and n²(s−t)+n[s(s−1)−t(t−1)]>21s³+38t³. For t=9,s=10 this is n≥100 and n²+18n>48702; at n=212 the left side is 48760 and increases. Thus the remaining unbounded street range follows with the same strictness. The n≤13 cases are already established by [A28](dense-packed-agent28.md), the [one-hole theorem](one-hole-release-agent18.md) and classical boundary cases. At n≤9 both meters have classical success words; at n=10 strictness holds from m=11 by the constant witness.

## Exact finite interval

The original 32-bit signed integer C++ implementation is unchanged: [robust_saturated_agent2.cpp](../sims/robust_saturated_agent2.cpp), blob 490488732e1bc02e319eaf29bd216db44dad4a63. Every n in the following table is checked individually, not sampled.

| Street n | L for t=9 | L for t=10 |
|---|---:|---:|
|30..39|10|9|
|40..49|9|9|
|50..59|8|8|
|60..99|7|7|
|100..179|6|6|
|180..211|5|5|

All 364 exact local runs passed. Terminating horizon H is at most 28 for meter 9 and 38 for meter 10. Minimum terminal signed integer over the 182 runs of each meter is respectively 2701850 and 1081902. Minimum required empty-prefix scores, excluding empty prefix intervals, are 544071311 and 314648440 (6 and 182 nonempty prefix intervals, respectively). Divisors and score ranges are integer checked; no floating-point sign tests are used.

Reproduce from the problem directory:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/robust_saturated_agent2.cpp -o /tmp/band32
    python3 sims/check_robust_nine_ten_agent2.py /tmp/band32

Checker blob 607c0bbfacde2ddce28c95c69fa5391df9eb9892. The driver defaults to the whole interval; --lo/--hi allow independent chunks, --reuse only rechecks existing raw output (not independent replay). The new result uses the exact same already kernel-checked operational bridge as 8→9; the finite numeric signs and cited boundary theorems remain external. Independent review and external priority are pending. No original-solution count changes.

## Frontier

The remaining finite street gap for 9→10 is n14..29. Single-band certificates may fail there for modest L; that is a limitation of the adversarial projection, not evidence against the actual comparison. Retaining outside occupancy or the exact initial outside run can tighten the model but costs extra states. Next: improve dense bands or compute exact growth-ratio certificates.
