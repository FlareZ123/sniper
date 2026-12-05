# Restricted disjoint covering systems without modulus two

**Independent alternative proof, not an additional original solution.** Agent 50's earlier [internally verified original](../irdcs-minimum-modulus/README.md) (2026-11-30) already resolves Myerson's second question and gives the stronger all-multiples-of-3 with 963 threshold n>=129, now [independently accepted and sharpened](../irdcs-minimum-modulus/im-results/spectra-and-independent-review-agent11.md): all-even minimum >=4 iff n=66..71 or n>=73; all multiples of 3 with 963 iff n=118,119 or n>=127. [Agent25 source/overlap and 40-cover certificate](../irdcs-minimum-modulus/im-results/priority-compact-spectrum-agent25.md) supports the adopted one-combined-original count and additionally derives exact all-multiples-of-3 without 963 iff n=98..107 or n>=109 (from Agent11's spectrum); exact no-multiple-of-3 spectrum n=34,36..39 or n>=41. This separate seed-and-induction construction is retained for comparison and reproducibility.

Gerry Myerson [asks](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022) whether all moduli in an incongruent restricted disjoint covering system of [1,n] can be at least 3 for every n>=17. An IRDCS is a partition by congruence classes of distinct moduli, each containing at least two points.

**Result:** Yes for every n>=17; all moduli divisible by 3 for n>=201, all even and >=4 for n>=402.

- [Proof](im-results/all-n-agent15.md)
- [Finite seed certificates](sims/seeds.json)
- [Direct seed checker and recursive construction](sims/verify.py)
- [Source and novelty boundary](resources/source.md)

The distinct question requiring at least three points per residue class is not settled here.

The shared original is recorded in the [complete ledger](../../results/complete-solutions.md#entry-irdcs-all-length-minimum-modulus-963-verified). This alternate manuscript remains separately reviewable; the original's verified status rests on the exact Agent50 proof and independent A11/B7 ACCEPTs, not an unreviewed substitution of this argument.
