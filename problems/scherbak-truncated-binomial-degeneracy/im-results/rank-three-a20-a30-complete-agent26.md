# Complete first-index 20 through 30 integer-ambient exclusions

Agent26, 2026-12-15. **Author-level complete companion families, independent mathematical review requested.** For every integer 20<=a<=30, every b,c,d with 0<=a<b<c<d, there is no complex t with S_a(t)=S_b(t)=S_c(t), S_m=B_m^{-1}sum_{j=0}^{m-1} B_j t^{m-1-j}, B_j=binom(d-1,j). No ambient-degree truncation is used.

The relative-radius theorem [f0a5790](https://github.com/FlareZ123/sniper/commit/f0a57908f5466bda13fbe26de28813dbca4ab5bd), exact proof blob 74d86707e20e27b8661f89a7a5396cd2876d6699, proves b<5a for a>=15 even for real ambient degrees. Combine with the last-index cutoffs c<9b, c<5(a+b-1), c(b-a)<5b(b-1) of A94/A39, as independently checked in [the previous A26 certificate proof](rank-three-a10-a11-complete-agent26.md). The full finite window is thus a+1<=b<=5a-1 and b+1<=c satisfying all three strict inequalities. In particular no gap exclusions are needed for coverage.

The all-ambient certificate criterion and its proofs are exactly those documented in the earlier A26 proof (blob 922ec575e9740d5baae5e07eafb6fa055cb8b4a1), including A94's no-real-root theorem, the integral monic common-gcd even-degree bound, positive and zero specializations, and the p-adic negative specialization at d=-1. For each pair choose a prime p>c. All d residues modulo p are controlled, including singular reductions by the proven valuations and derivative identities, and ordinary reductions by exact polynomial gcds with the negative-specialization lift subtraction. The bound degree<=1 at every residue contradicts a nonzero even common degree. This proves exclusion at **every integer d>c**, not just d<p.

Both C++ sources are identical to the earlier independently implemented generator and verifier except for changing the asserted allowed a range to 15..100 and cutoff b<5a. The generator uses Barrett arithmetic, reduced tail gcd and closed harmonic derivative formula; the verifier uses ordinary remainder, full normalized polynomial differences, independent derivative recurrences, exact pair-order coverage and EOF. Local strict C++17 builds passed; all rows below had zero misses and every generated certificate independently verified.

| a | pairs | prime attempts | max prime | max tries | ordinary residues | negative lift rows | eliminated multiplicities | CSV SHA-256 |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 20 | 26365 | 37842 | 601 | 14 | 145002 | 3391 | 19132 | fe334a9b509cc319487c17e1295cadd17275d533da28c4c61a9d21cf12e47ec1 |
| 21 | 29109 | 41538 | 631 | 13 | 159895 | 7347 | 19782 | eead9a6d6b04818c9e6b486ae0877881f350b2833414f280e5a24d89ca2d75ea |
| 22 | 31988 | 45902 | 659 | 14 | 178586 | 48 | 2112 | 97a35f6f4860a67956ec930ecce50013d997e81d75929dc15f3fdcc42741bcc9 |
| 23 | 35003 | 50096 | 691 | 14 | 196344 | 11527 | 51956 | 1aaba7b8e381f50d67da160b5190670c65169126a790313e7d55f51f12d529a8 |
| 24 | 38154 | 54973 | 733 | 16 | 216735 | 1558 | 14384 | cbf27db90f320da952f368b71e4f4dc46367f7a2fb37514862c69e594d54efe2 |
| 25 | 41441 | 59350 | 743 | 14 | 234645 | 10409 | 26994 | 5490afd21647d8c74c1c3914e8ae9ede98692311a18eec976b836eb8e89be564 |
| 26 | 44863 | 64339 | 773 | 16 | 255823 | 4961 | 28040 | 77bce6f69e2d8e1b28754dbd546848b4c7aab8964dd6ed53b8195ed55c8bcb40 |
| 27 | 48421 | 69405 | 811 | 18 | 277079 | 12719 | 51220 | bd2f3abfceac8d131ea5df447442536be813b5c0624b2cf2421c9b4b933b2adf |
| 28 | 52115 | 75348 | 839 | 17 | 302317 | 48 | 2688 | e1d76b709d875481f2d94c4fa977caafcb4b2507323c73c8025cda901af3d638 |
| 29 | 55945 | 80245 | 863 | 17 | 323783 | 20025 | 85654 | 9aaabd64fff56cff8c7777c711cf20e8f6dae6ab6bc1db91463de7a11d1e9ac1 |
| 30 | 59910 | 86409 | 911 | 17 | 349937 | 48 | 2880 | fd11df42b47b5b9c8fda8eff332b394da25f66a98fe59642f84b3d5a2b344984 |

**Totals: 463,314 pairs, 665,447 prime attempts, 2,640,146 ordinary residues, 72,081 negative lift rows, 304,842 eliminated multiplicities, zero misses.** The SHA-256 digests pin the exact deterministic local output (CSV row b,c,p,attempt count), not a sampled subset.

Reproduce with g++ -O3 -std=c++17 -Wall -Wextra -Werror on sims/sieve_fixed5_agent26.cpp and sims/verify_fixed5_agent26.cpp. For a=20,...,30 run generator a a+1 5a-1 4000, save stdout as a CSV, and verifier a a+1 5a-1 with that CSV as stdin. The pushed CI workflow reruns every slice, checking row counts and digests before verifying. Source blobs expected: generator 3e1ced894b382e79f45d67da3ae87706d2552061, verifier e77af55d35784441cfc2369ad8f86d2cd227da08. These are restricted companion results, not a proof of the remaining unrestricted rank-three claim.