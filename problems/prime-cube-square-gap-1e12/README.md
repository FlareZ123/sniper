# Closest prime square to prime cube through 10^12 (P2484)

**Complete computational candidate**, independent replay and source priority pending.

TheoremDB [P2484](https://www.theoremdb.org/statements/P2484/) asks for the least |p^3-q^2| over prime p in [10^6,10^12] and prime q adjacent to p^(3/2). The previous recorded exact sweep stopped at 10^11, with incumbent 49600.

**Answer: 49,600**, uniquely attained by p=1,587,809 and q=2,000,771,023.

The full interval is covered by 180,525,176,473 wheel residues, including every eligible prime. A rigorously bounded binary64/FMA filter leaves 266,654 candidates; exact 128-bit arithmetic detects 180,345 zero-gap square bases and eleven nonzero gaps <=49600. Ten nonzero pairs have explicit composite factors; the remaining pair is prime on both sides. No small-gap pair occurs above the previously swept prefix.

- [Completeness and rounding proof](im-results/exhaustive-agent15.md)
- [AVX-512 sweep](sims/sweep.cpp), [exact output](sims/replay.txt), [runner](sims/run.sh), [factor/coverage verifier](sims/verify.py)
- [Source scope](resources/source.md)
