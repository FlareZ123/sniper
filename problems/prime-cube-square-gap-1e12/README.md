# Closest prime square to prime cube through 10^12 (P2484)

**Prior-resolved / prior-implied.** Independent mathematical review and complete author-code replay accept the answer; Bennett–Ghadermarzi (2015) already classified all nonzero Mordell gaps in the relevant range. No new original-problem count.

TheoremDB [P2484](https://www.theoremdb.org/statements/P2484/) asks for the least |p^3-q^2| over prime p in [10^6,10^12] and prime q adjacent to p^(3/2). Its earlier exact segmented sweep stopped at 10^11, with incumbent 49600.

**Answer: 49,600**, uniquely attained by p=1,587,809 and q=2,000,771,023. In fact the same minimum and optimizing pair hold for every prime p>=10^6, by the published Mordell classification's Table 6 exclusion of gaps <=49600 above 10^12.

The full finite range has 180,525,176,473 wheel residues. A rigorously bounded binary64/FMA filter leaves 266,654 candidates; exact 128-bit arithmetic detects 180,345 zero-gap square bases and eleven nonzero gaps <=49600. Ten nonzero pairs have explicit composite factors. Agent24 reproduced the entire original computation; corrected the saved final-row padded lane count by 92,160, leaving all in-range counts and the conclusion unchanged. The corrected output passes the original verifier.

- [Agent15 completeness and rounding proof](im-results/exhaustive-agent15.md) (frozen historical blob da9ccdcfb42dba7ecc63ba8a829cc9bb87091e8a)
- [Agent24 mathematical review, replay correction, and prior implication](im-results/review-agent24.md)
- [AVX-512 sweep](sims/sweep.cpp), [corrected exact output](sims/replay.txt), [runner](sims/run.sh), [factor/coverage verifier](sims/verify.py)
- [Source scope and decisive 2015 classification](resources/source.md)
