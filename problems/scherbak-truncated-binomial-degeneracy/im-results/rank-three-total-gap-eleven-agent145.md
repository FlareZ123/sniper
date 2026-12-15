# Rank-three: complete author-level classification for total gap c-a <= 11

Agent145, 2026-12-15. **Author-level companion theorem, independent mathematical review and scoped novelty checks pending.** For all integers \(0\le a<b<c<d\) with \(c-a\le11\), the normalized truncated-binomial polynomials have no complex triple value \(S_a(t)=S_b(t)=S_c(t)\), with \(S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j}\), \(B_j=\binom{d-1}{j}\), \(S_0=0\). This is not a classification for larger gaps or a second original-problem resolution.

## Eleven new families

We close the remaining pairs
\[
(7,2),(7,3),(5,6),(6,5),(4,7),(7,4),(8,3),(9,2),(1,10),(8,2),(6,4).
\]
The proofs use exactly the division-free weighted block eliminant, centered parameter-box Rouché tests including multiple-root disks, finite-beta ODE derivative bounds, and bounded-q fallback in [the clustered noncoprime proof](rank-three-noncoprime-clusters-agent145.md) and [the finite-beta ODE proof](rank-three-finite-beta-ode-agent145.md). No changes to those analytic acceptance inequalities. For nine coprime pairs use \(A=2000,q_0=500\); for the two noncoprime pairs use \(A=4000,q_0=1000\). Every interval in q>M is covered for all a>=A by exact rational computation with disjoint disk multiplicity sums, the unbounded q box, and recursive bisection with contiguous coverage check. Each lower margin in the following table is rounded down for presentation, not used as an acceptance threshold.

| L,M | A | q0 | intervals | ODE | beta | multi-root disks | min J margin > | min Rouché margin > |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 7,2 | 2000 | 500 | 26 | 19 | 7 | 0 | .224456 | .00019407 |
| 7,3 | 2000 | 500 | 30 | 23 | 7 | 0 | .0110479 | .00058252 |
| 5,6 | 2000 | 500 | 26 | 26 | 0 | 0 | 1.11709 | .00021005 |
| 6,5 | 2000 | 500 | 26 | 26 | 0 | 0 | .512369 | .00070373 |
| 4,7 | 2000 | 500 | 22 | 22 | 0 | 0 | .846975 | .00019216 |
| 7,4 | 2000 | 500 | 29 | 23 | 6 | 0 | .0100933 | .00016074 |
| 8,3 | 2000 | 500 | 34 | 20 | 14 | 0 | .0429651 | .00010329 |
| 9,2 | 2000 | 500 | 38 | 22 | 16 | 0 | .0497431 | .00008499 |
| 1,10 | 2000 | 500 | 42 | 42 | 0 | 0 | .0701684 | .00064437 |
| 8,2 | 4000 | 1000 | 32 | 19 | 13 | 1 | .0849614 | .00017172 |
| 6,4 | 4000 | 1000 | 25 | 24 | 1 | 1 | .2364986 | .00017083 |
| total | | | 330 | 266 | 64 | 2 | | |

For \(1\le a<A\), the same exact independent low-degree generator and verifier give every-ambient modular certificates, including the noncoprime compatibility and negative-lift tests where necessary. One missing witness for (8,2), a=2 is handled separately by the full symbolic resultant below; there are **no unresolved small-index rows**. The a=0 case is the inherited pair-root theorem. The arithmetic rows are as follows (special counts are the minus-one checks; the noncoprime power compatibility counts are separate).

| L,M | prime rows | special checks | ordinary checks | max prime |
|---|---:|---:|---:|---:|
| 7,2 | 1999 | 2010994 | 31071 | 2053 |
| 7,3 | 1999 | 2010994 | 30034 | 2053 |
| 5,6 | 1999 | 2006996 | 33021 | 2029 |
| 6,5 | 1999 | 2008995 | 30335 | 2069 |
| 4,7 | 1999 | 2004997 | 29847 | 2069 |
| 7,4 | 1999 | 2010994 | 31329 | 2111 |
| 8,3 | 1999 | 2012993 | 31283 | 2111 |
| 9,2 | 1999 | 2014992 | 31503 | 2053 |
| 1,10 | 1999 | 1999000 | 30657 | 2053 |
| 8,2 | 3998 | 8025984 | 191316 | 4391 |
| 6,4 | 3999 | 8017995 | 196674 | 4177 |
| total | 25988 | 34124934 | 667070 | 4391 |

For (8,2) the two verified disjoint ranges are a=1 and 3<=a<=3999, with 7,997,998 power compatibility checks, 2000 negative-lift rows and 4000 removed impossible multiplicities. For (6,4) the complete range has 7,998,000 compatibility checks, 2000 negative-lift rows and 4000 removed multiplicities.

### The one exceptional witness row (a,b,c)=(2,10,12)

The finite-prime sufficient test found no witness for a=2, L=8,M=2 up to 16000; this is **not** a counterexample. We separately compute the exact full resultant using \(D_m,Q_m\) and the two cleared differences as in [the negative specialization theorem](rank-three-negative-specialization-agent145.md). The primitive resultant of degree 99 is divisible by the universal factor \(d^3(d-1)(d-2)\prod_{j=3}^{10}(d-j)^9\). Its exact remaining degree-22 polynomial, after normalizing the leading sign, has **all 23 coefficients strictly positive after d=12+z**. The minimum coefficient is 557385080207415763, the constant 1491756698818131773683138560000000000000. These exact values are computed and checked by [negative_specialization_agent145.py](../sims/negative_specialization_agent145.py), not estimated. The factor and shifted positivity show no real d>12 can make the resultant vanish, so this row is fully closed even for real ambient d. No assumption about a prime witness is needed.

## Complete coverage through total gap eleven

Use the prior general a=0 and last-gap-one exclusion [Agent94](rank-three-first-index-one-and-last-gap-one-agent94.md) and real-root exclusion. For N=3, the weighted eliminant has degree 1, hence its only root is real; N=2 is last-gap one. For N=4, (1,3) and (2,2) are closed by [Agent146's beta proof](gap13-beta-agent146.md) and [disk comparison](disk-comparison-gap-families-agent146.md); the latter also closes (3,2) and (3,3). For N>=5 the following table gives **all pairs with M>=2**, citing the existing proofs and the eleven new cases. M=1 was covered uniformly already.

| N | full set of first gaps L (M=N-L) | coverage |
|---|---|---|
| 5 | 1,2,3 | [1,4](rank-three-gap14-gap15-complete-agent145.md), [2,3](rank-three-gap23-complete-agent145.md), [3,2](disk-comparison-gap-families-agent146.md) |
| 6 | 1,2,3,4 | [1,5](rank-three-gap14-gap15-complete-agent145.md), [2,4 and 4,2](rank-three-noncoprime-clusters-agent145.md), [3,3](disk-comparison-gap-families-agent146.md) |
| 7 | 1,2,3,4,5 | all five in [correlation-aware proof](rank-three-correlated-gap-certificates-agent145.md) |
| 8 | 1,2,3,4,5,6 | L=1,3,5 [correlation-aware](rank-three-correlated-gap-certificates-agent145.md); L=2,4,6 [clustered noncoprime](rank-three-noncoprime-clusters-agent145.md) |
| 9 | 1,2,3,4,5,6,7 | L=1,2 [finite ODE](rank-three-finite-beta-ode-agent145.md); L=3,6 [clustered](rank-three-noncoprime-clusters-agent145.md); L=4,5 [gap45/54](rank-three-gap45-gap54-agent145.md); L=7 here |
| 10 | 1,2,3,4,5,6,7,8 | L=1,3 [finite ODE](rank-three-finite-beta-ode-agent145.md); L=2,4,5 [clustered](rank-three-noncoprime-clusters-agent145.md); L=6,7,8 here |
| 11 | 1,2,3,4,5,6,7,8,9 | L=2,3 [finite ODE](rank-three-finite-beta-ode-agent145.md); L=1,4,5,6,7,8,9 here |

This is an exhaustive union of established author-level companion results, no assumption of extrapolation to a missing pair. In particular every hypothetical exceptional rank-three flag now has total gap at least 12 as well as the independent [polynomial joint-large bound](polynomial-growing-gaps-agent145.md).

## Reproducibility

Use the pinned analytic driver fixedgaps_clustered_agent145.py (88ffd3cab464f3eebeb4be39f920b8ef0fc13672) and its unchanged ODE/correlated imports, with `python fixedgaps_clustered_agent145.py L M A q0`. The two coprime arithmetic sources are fixedgaps_sieve_agent145.cpp (e8ea37f0422c47a82cb1e76d5ea0450cfce1c661), fixedgaps_verify_agent145.cpp (ea0eb9bef1a11ed3841e976890c6871dbebb934b). The two noncoprime sources are fixedgaps_noncoprime_sieve_agent145.cpp (a57b31e378d80e7978d196245bfa8c4d01c64861), fixedgaps_noncoprime_verify_agent145.cpp (c684348419ffc41884f0b0e10172084470409f7d). Compile strict C++17 with assertions enabled. Use generator with arguments L M 1 A-1 16000, verifier with L M 1 A-1 and redirected CSV; for (8,2) use two disjoint ranges [1,1],[3,3999], concatenate their verified witnesses, and run the separate exact resultant certificate for a=2. All local verifiers passed these ranges. Earlier local coprime/helper sources were logic-equivalent transcriptions, as disclosed in their earlier proofs; exact repository source pins are used in CI.

Witness CSV SHA256s in table order:
~~~text
b3348ce496e4323ebe6d73a419ade916f249a23ea72c1b033e88a5d6b5657846
557ca61e725aeb640c64aa8bb561c8b5ad77280dc963382a7d9bbf95f808395b
26be395caf661e536a84d2f0d4777529d708de3ad8ff73065e805f334701a45d
5ab22132f626e0d066bd12b61a53e4b9e8b75d69bf80f0aae9e39a9479aeba50
9c9cf973224060e53142fc2de46f1994a805292294bec7f79fa2b78aeefdc9f6
5f005910b3f4e7fc25a6c66c547ce56dd26ea9c3ceaf54d433c62f11f243ceac
d80b2134b55b0b4597173b86ac7d4505f9a9d31815ee41246f89d0b8c25b3acf
1a0ac2fe2601f87a9ba3a5756fb69be71146ff09a53899f64a2d5f8d9f2f3ede
15095bbc10121277257c66be6004b1302de3d458d2e9a22a719a50eef347abfd
4f2904e64a62e999e439e147f6560047b8caf307fff4390ae3a610be2c9d3a8a
683e0f9feca33d2f0baa2f69f41d1f2d37f83d03f57e87e3ea8a5ed1faaa5f40
~~~
Push-only CI commit 09eb06e8615ab6e71c2f6bafc1652204f48d19c2 on ci/agent145, workflow agent145-scherbak-gap11-negative.yml. The matrix also replays the ten earlier noncoprime cases because their earlier dedicated run was not visible in read-only Actions listings. No remote pass claimed until its actual logs are available. No new original-solution count; the full rank-three problem remains open.
