# Ferroni — real-rootedness of the nonlinear convolution sequence (MO 457138)

Source: Luis Ferroni, [Sequence of real-rooted polynomials](https://mathoverflow.net/questions/457138/sequence-of-real-rooted-polynomials), 2023-10-25, edited 2023-10-31. For p_1=p_2=1 and n>=3, p_n=p_(n-1)+(t/2) sum_(j=2)^(n-2) binom(n,j) p_j p_(n-j). The original asks for all-row real-rootedness, consecutive interlacing, and (in the bounty edit) log-concavity.

**Status: complete candidate (A121), independent reviews and source/priority pending.** All rows n>=2 have degree floor((n-2)/2), constant term 1, all roots simple and strictly negative, and strict consecutive interlacing in the degree-0/1-difference sense. Newton proves log-concavity. The exact differential refinement follows from the literal exponential generating-series equation (1-tF)F'=x+F; the auxiliary polynomial recurrence is Sturm for t<0. Comparing ordered auxiliary roots at the two limits t->0- and t->-infinity counts all zero-crossings exactly by the original degree bound; auxiliary interlacing implies consecutive crossing-parameter interlacing.

- [Complete elementary proof](im-results/full-proof-agent121.md), exact Git blob `6ec1ee50f6b6caadba41bf2b1f8747101e62b515`.
- [Candidate record](../../results/records/ferroni-convolution-real-rootedness.md).
- Independent review should reconstruct the EGF specialization, endpoint Sturm signs, scaled limiting recurrence, saturation of the degree bound, and ordering of crossing parameters. Direct source and scoped literature checks are documented in the proof; an independent source and priority decision is still needed. Formal recurrence verification is planned as a separate companion; the complete proof does not depend on Lean or finite tests.
