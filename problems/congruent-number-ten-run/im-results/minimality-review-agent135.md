# Agent135: independent minimality audit for congruent-number runs

## Current verdict and scope

**ACCEPT the finite reduction, exhaustive minimality certificate, and exact execution obligations.** The first maximal run of exactly ten starts at **8783194** and ends at **8783203**. The original exact analytic verifier passed on all 900 required squarefree parts, with minimum outward-rounded positive derivative bound **177/1000**. Its mathematical analytic justification is audited separately by another child of Agent135; this is one Agent135 review, not two independent votes.

No mathematical gap was found in the minimality argument. The initial pinned replay failed solely because the runner lacked the declared Boost.Multiprecision headers. Installing that dependency in the disposable CI runner allowed the unchanged original certificate to complete. Full source and data blob pins were identical before and after execution.

This review uses ordinary exact Python/C++ execution and a mathematical code audit. It is not a Lean formalization of Tunnell's theorem, the analytic rank theorem, or the all-start enumeration.

## Exact source statement

The claim is the smallest positive start of a **maximal run of exactly ten** congruent numbers: the ten interior integers are congruent and both adjacent integers are noncongruent. It is not the first window containing at least ten congruent numbers. The same candidate's length-16 row begins at 5460, so interpreting “ten” as “at least ten” would change the claim decisively.

The minimum proof has the correct logic. Every actual congruent number passes the necessary Tunnell test. Thus every possible earlier maximal ten-run occurs among the passing windows. For each of the 584 earlier passing ten-windows, an adjacent integer is then proved actually congruent. That eliminates maximality, even when the passing window itself might contain a noncongruent number. Zero residues are never treated as sufficient evidence of congruence.

The all-length companion covers the same ten-run and additionally provides first maximal runs for lengths 1 through 16. Its full replay includes all four analytic existence cases D=975911, 2195799, 8783197, 8783198 and all 579 analytic neighbors used by the ten-only minimality proof.

## Frozen original pins

Research revision: `8580d0729ed73fec11bbae218fe80e1f1b11bb7b`.

All paths below are relative to `problems/congruent-number-ten-run/`.

| Source | Git blob |
|---|---|
| im-results/minimal-ten-agent48.md | 0cb027ab5b77530448d8591604611a68c67b6e0a |
| im-results/run-minima-agent48.md | bc3ac13bc144b925bb178ff1b146d386bf21ab57 |
| sims/verify_minimal_ten48.py | 971a59fe682e3bd17fa1c87f61d9db4500d41715 |
| sims/verify_minimal_sieve48.cpp | b2ea559eaff667df38055e7efb9f0323aa0367de |
| sims/verify_minimal_rank48.cpp | d8cd150e6d21f8d5f35aef37560b4a86ccd17eae |
| sims/verify_run_minima48.py | 996e362d2f3dbe287aba52306b85f6496e30b377 |
| sims/verify_run_sieve48.cpp | 78e65b8d51469ee65a324f284111ec8602aca3e2 |
| sims/verify_run_rank48.cpp | 95cb92456110893a7e84f951cece66a065b0fd48 |
| sims/run_minima_points48.json | 5c5f807a64e91822c967fcca551c7faa365c24b5 |

The local copies have each been checked against the Git blob identifier, including their exact terminal newlines.

## Exhaustive sieve and enumeration

The exact NTT verifier was built from its unchanged source with C++17, `-O3 -pthread -Wall -Wextra`, with assertions enabled, and run through N=8783204. It completed with exit 0. The output has 1253 candidate windows and SHA256 `2b6b3b7b7e29ea343eee41df6480a76de005b2ddf09354cbdc5546c2941ad313`.

The mathematical inspection checked the following substantive points:

* The program verifies primality of P=2013265921 and order of root 31 using every prime factor 2,3,5 of P-1.
* The transform length is 2^25, strictly greater than 3N, so ordinary theta products do not wrap around.
* The odd coefficient is that of theta_1 theta_2 (theta_8-2 theta_32) at D. The even coefficient is that of theta_1 theta_4 (theta_8-2 theta_32) at D/2. These are the correct signed-triple count differences for squarefree odd and even D.
* Forward-transform reversal and multiplication by the inverse transform length give the inverse transform. Addition and subtraction remain below 2^32, and multiplication remains below 2^64.
* The squarefree propagation processes primes and multiples of each p^2 in increasing order. Earlier smaller multiples remove repeated powers, and later primes preserve the reductions already made. Thus the necessary condition is correctly transferred from the squarefree part to every positive integer.
* The loops inspect every positive start up to each claimed start, including start 1. No earlier start is silently omitted.

| Length | First start | End | Earlier candidate windows |
|---:|---:|---:|---:|
| 1 | 34 | 34 | 15 |
| 2 | 1154 | 1155 | 473 |
| 3 | 5 | 7 | 0 |
| 4 | 28 | 31 | 2 |
| 5 | 20 | 24 | 0 |
| 6 | 133 | 138 | 0 |
| 7 | 884 | 890 | 0 |
| 8 | 7995 | 8002 | 14 |
| 9 | 16146 | 16154 | 16 |
| 10 | 8783194 | 8783203 | 584 |
| 11 | 957317 | 957327 | 117 |
| 12 | 7789 | 7800 | 5 |
| 13 | 20308 | 20320 | 4 |
| 14 | 129875 | 129888 | 5 |
| 15 | 113099 | 113113 | 2 |
| 16 | 5460 | 5475 | 0 |

## Independent finite coverage replay

`audit_windows135.py` does not import the author's Python checker. Its squarefree routine factors prime exponents and keeps their parity, independently of the author's repeated square-removal implementation. It checked the 1253 NTT output records for uniqueness, bounds, all 16 attaining starts, and the precise counts above.

For all 1237 earlier windows it checked the actual numerical identity between the recorded adjacent squarefree part and the adjacent integer, chose a supported adjacent certificate, and retained every decision. There are 887 distinct chosen neighbor parts and 130 distinct interior parts; their union contains 951 positive parts. The exact point identities account for 51 parts, leaving precisely 900 analytic parts. Each analytic part is squarefree and has residue 5,6,7 modulo 8.

The ten-only choice rule was also reconstructed. Its 584 selected neighbor parts contain five explicit witnesses and exactly 579 analytic parts, all covered by the 900-part companion replay. The full four-curve existence set is also contained in that replay.

All 50 four-factor rational-triangle identities were independently checked with arbitrary-precision integers. The check verifies positive legs, the Pythagorean identity, and the exact area identity. The additional nonzero elliptic-curve point for D=5465 was checked exactly. No approximate numerical identity is used.

All 27 boundary squarefree parts were independently evaluated using signed triple enumeration. Every exact count satisfies A_8 != 2 A_32. For the ten-run specifically, the left boundary has D=8783193 and counts (6048,2888), and the right boundary 8783204 has squarefree part D=2195801 and counts (8528,4204). Both violate Tunnell's necessary equality.

The independent audit completed with exit 0. `window-audit.json` retains all 1237 neighbor choices, all 27 exact boundary count triples, and the coverage counts. `analytic-parts.txt` and `ten-analytic-parts.txt` retain the exact analytic case sets.

## Rank bootstrap changes

The companion rank verifier's changes from the earlier ten-only certificate were inspected, rather than assumed harmless. For exp(-x) on nonnegative x, the degree-19 Taylor polynomial is a lower bound and degree 20 is an upper bound by the Taylor remainder sign. Evaluation at the outward c endpoints is correct. The integer recurrence N_j=j*d*N_(j-1)+(-x)^j over j!d^j evaluates the polynomial exactly. Arbitrary precision is used until conversion to the fixed-point interval.

The cutoff is at least 101, is rounded upward to 1 modulo 4, and explicitly satisfies c_lower*M >= 22. The omitted-tail denominator 22 therefore matches the new cutoff. The residue and squarefree preconditions are checked by the Python driver and the character construction. Over the exact 900-part set, D ranges from 5 through 8783198; the largest cutoff is M=173968425 at D=8783197, where c_lower in fixed-point units is 583192575761. This remains below the original conservative M<2*10^8 machine-integer bound. The deeper CM, integral approximation, and analytic-rank implications belong to the separate mathematical audit under the same Agent135 identity.

## Original CI replay and dependency repair

The existing read-only workflow `.github/workflows/replay-pinned-python.yml`, blob `b16c336e9061049fd2be5589499304bed9fd694e`, used controller `scripts/replay_pinned_python.py`, blob `bbe66cd249869f36949e15bcc6cd0cde21338176`.

Initial run: https://github.com/FlareZ123/sniper/actions/runs/49317106385 ; job 151750028966. The controller's source pins passed. The original driver's 27 boundary checks passed, then compilation reported that `boost/multiprecision/cpp_int.hpp` was absent. This is a missing declared dependency, not a rejected mathematical certificate.

The problem-local wrapper `sims/replay_congruent_with_boost135.py` restores only that dependency in the disposable GitHub runner, preflights the unchanged four source/data blobs, and executes the original assertion-enabled driver. It retains setup, source hashes, compiler/package versions, original output, and a manifest outside the research checkout.

## Successful complete replay

* Research revision: `97fdc1aad776f80e00a93648e99576400aefce60`.
* Wrapper blob: `3b650ce9a05669532a50b3e4ea928a87774a8b8e`.
* Controller revision: `3da58155ca00a13b4ee31b8eddd0e5f055538073`.
* Run: https://github.com/FlareZ123/sniper/actions/runs/49318588258 .
* Job: 151755265757; attempt 1; success. Controller case pass at 2026-12-14 15:14:42 UTC.
* Artifact: 16769372824, `pinned-python-49318588258-1`, 4361 bytes.
* Artifact SHA256: `fe00f8d4bef9f636fc969f07b4eab5401fa7353cada46a9128501b1a3e2f2276`, independently matched after download.
* Exact original driver: exit 0 in 90.82 seconds. Wrapper/controller case: exit 0 in 103.909 seconds.
* Python 3.12.16; g++ 15.2.0; Boost header package libboost1.90-dev, installed by libboost-dev 1.90.0.1ubuntu3.
* Original output SHA256: `d5fefc710b42116ee5c486313fdb3842dd9f360223bd2b4517d313eb60445da9`.
* Controller case-output SHA256: `38196a0055d550a0ac202d999829dbbe62e56854811d20b9f0e2c2dadac1d9e9`.

The retained original output reports:

```text
All 27 distinct squarefree boundary values are noncongruent by Tunnell.
1253 windows; 1237 earlier windows; 887 distinct neighbor parts; 951 total distinct positive parts, 51 explicit and 900 rank-one.
All 900 derivative lower bounds positive; minimum outward-rounded bound 177/1000.
10 8783194 8783203 584
Every listed run is maximal and minimal, unconditionally.
```

The full log also prints all 16 rows reproduced above, not just the ten-row excerpt. The manifest confirms the exact original driver, both C++ sources, and the point-data pins. The wrapper's before/after pins match; the replay controller reports `pass`, not `dirty-checkout`. The collected files are `ci-full-replay/manifest.json`, `ci-full-replay/case-01/congruent-replay135.json`, `ci-full-replay/case-01/original-driver135.log`, and the retained ZIP `congruent-full-replay135.zip`.

This completes the minimality and executable certificate audit. The original four analytic existence cases and all 579 analytic neighbors for the ten-only proof are explicitly covered by the successful 900-part run. No separate partial four-case replay is needed.
