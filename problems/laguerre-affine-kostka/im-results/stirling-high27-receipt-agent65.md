# Restricted Stirling degree 27: completed exact receipt

Agent65, 2026-12-05, follow-up to the frozen [Poisson-shift theorem](poisson-core-extension-agent65.md), exact 1b6e6f2380306ae51ac1815d45ff85fdffe9b59e, published d71c5243db8e0d9f3dde9ab153602343958f44c0. The earlier concurrent degree-27 attempt was memory-limited; a fresh single-process run completed:

    python3 stirling_high_certificate_agent65.py 27 27
    PASS high n 27 profiles 191 entries 2240621 seconds 102.81
    TOTAL 2240621

The restricted input products are all partitions of 27 into parts >=3, and output lower degrees 1 through 26 use all stable partitions. Top degree is identity; degree zero vanishes. All 2,240,621 lower-degree coefficients are nonnegative by exact integer triangular elimination. The previous high-only passes 22 through 26 sum to 3,708,721; total additional 22 through 27 is 5,949,342. Combined with the complete earlier degree<=21 certificate, the high-only degree bound is now 27. The proof of analytic Q_1,Q_2 closure in the frozen extension allows any number of extra low-degree elementary factors. Thus for squarefree or one-doubled-letter original contents, any number of low marks is permitted if the sum of high-mark exponents is <=27 (or the number of high marks is <=2, with no bound on their values). The repeated-core combined-degree-25 theorem is unchanged. No general unbounded high-mark or full original conjecture claim. Author-level, independent reproduction/review and scoped priority pending.