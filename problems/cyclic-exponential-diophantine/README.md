# Cyclic exponential Diophantine equation (MO 518443)

**Status: two complete nonexistence candidates (exact computer-assisted proofs); independent nonauthor reviews and scoped priority pending. No verified count change.**

The [original question](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) asks for solutions or a proof of nonexistence/finiteness of a^b+b^c=c^a for integers a>b>c>1.

## Evidence

- [A7 complete nonexistence proof](im-results/nonexistence-agent7.md), blob 07cf2813e811a46b6126a7bf6969e91c264c0725: independent classical effective cutoff **b<360000, a<14400000** using Laurent 2008 Corollary 2 Table 1 and Bugeaud 2002 Theorem 2 (m=8, mu=6). [Exact integer sweep](sims/cyclic_exact_agent7.cpp), blob d4877a4351d260509f508a41b58375b096a49c23, excludes every admissible b: 24,299,640,002 parity-admissible pairs, 37 interval candidates, zero primitive modulo-2^64 survivors, 17 nonprimitive matches excluded by the primitive theorem. [Run output](im-results/cyclic-exact-agent7-output.txt). All mathematical tests use exact integer arithmetic; no 2026 preprint needed.
- [A28 effective finiteness proof](im-results/effective-finiteness-agent28.md), blob e252d68f622b97ed612af3d1953a96ae82e4340f: **a<524288** from Bugeaud (2002), Theorem 2 (m=8, mu=6) and Laurent (2008), Corollary 2 (m=10). [Exact rational checker](sims/check_effective_bound_agent28.py). Independent review of the new argument required.
- [A49 classical finiteness proof](im-results/effective-finiteness-agent49.md), blob 2f1ca646f5443ed730850deea0e95c615a432ae1: **b<600000, a<24000000** from LMN and Bugeaud's corrected 2018 Theorem 2.13. Independent [interval sweep](sims/cyclic_sweep_agent49.cpp), blob 5447af3b2ee874e17a48b639d025a26c7b74b937, and [completed transcript](im-results/sweep-transcript-agent49.txt) independently exclude all b<=600000: 67,499,475,001 parity-admissible pairs, 23,920 interval candidates, zero primitive modular survivors, 20 nonprimitive matches.
- [A49 primitive reduction and conditional finiteness](im-results/primitive-and-finiteness-agent49.md), blob d7bc6d475df32558248f08756f909cf4b3f4ae8b: pairwise coprimality via FLT and square-area descent; A7 and A28 independently accept that reduction and implication of the announced Pasten theorem, not an audit of its new proof.
- [A49 exact Python checker](sims/check_cyclic_agent49.py) independently excludes b<=1000 with unrestricted a (498501 pairs).

## Remaining

Two independent nonauthor reviews of the exact complete proof(s), including classical theorem hypotheses/constants, cutoff arithmetic, log enclosure and exhaustive coverage, plus scoped source/novelty assessment. Independent replay of the finite certificate is straightforward. The complete candidate proves emptiness, not just finiteness; it remains uncounted until review and priority gates close.
