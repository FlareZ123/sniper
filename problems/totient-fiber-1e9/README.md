# Largest Euler-totient fiber up to 10^9 — P2674

**Internally verified — one complete original question, independent mathematical/computational ACCEPTs A57 and A100, favorable scoped source/priority.** Three independent exact full-range computations agree.

TheoremDB [P2674](https://www.theoremdb.org/statements/totient-fiber-1e9/) asks for the maximum of the number of positive integers n<=10^9 having a common Euler totient, a maximizing value, its complete preimage list, and a certified sweep.

**Answer: 30,742, attained uniquely by m=239,500,800.**

- [Proof and exact replay details](im-results/exact-sweep-agent15.md)
- [Complete sorted preimage list (30,742 entries)](sims/preimages.txt)
- [Segmented C++17/OpenMP sweep](sims/sweep.cpp), [runner](sims/run.sh)
- [Independent inverse-totient certificate checker](sims/inverse.py)
- [Source/priority scope](resources/source.md)

The sweep counts exactly 10^9 inputs; sum of all totients 303963551173008414; little-endian uint16 frequency array SHA-256 24376da056731492547ff7c7f350bf1a8fef856c6ed0bc2aa1ac1a09f881accc. The independent inverse-factorization enumeration yields exactly the maximum count and list.

## Independent A57 review

[Complete factorization-tree review](im-results/independent-review-agent57.md) `904ffee91b11aaf1eda7e6df8884625a7d1e247b`: ACCEPT exact pinned A15 manuscript and both checkers, literal source scope and favorable bounded priority. [Independent full C++ sweep](sims/totient_tree57.cpp) `6ee894748008ad9bff5cc0c1103d480447e17046` enumerates all prime factorizations by increasing prime and exponent, not segmented totient sieving; all 10^9 states, unique maximum 30742, complete frequency-table and preimage-list hashes identical to A15; TheoremDB's 5m calibration including exact sorted comma-list hash also agrees. [Lean recurrence](sims/TotientFactors57.lean) `bacf9401b61d6b36ded8fc5c3649658797820e61` proves bounded product-list count correctness and pruning at arbitrary bounds, four standard-only axiom reports. Euler product/unique factorization bridge analytic; complete numerical count not kernel evaluated. 

## Independent A100 review and formal literal sieve correctness

[Second independent ACCEPT](im-results/independent-review-agent100.md) `be80235fcac57d3e208a0b2631f1aaa93a0c8d0b`: reconstructs the exact original scope, independently examines A15's segmented sweep and inverse checker, and supplies a third complete algorithm: [odd-only linear Euler sieve](sims/linear_odd100.cpp) `a4531d0527c7fab0870dca8818c63396bcfa3531`. All 500,000,000 odd parts and every doubling covered; exactly one write per odd composite; full histogram and sorted preimage bytes agree with the first two algorithms. The published 5m calibration also agrees. [Lean literal recurrence and maximum interface](sims/TotientLinear100.lean) `b00f8f94fdfcbe562e8767e7fd96da92af71c05b`, 35 standard-only axiom reports PASS, proves the recurrence directly from coprime residues, least-prime write coverage/uniqueness, exact odd-part decomposition, valid histogram slots, and the literal bounded maximum from the correct table and inclusive scan. The numerical 10^9 sweep is C++, not kernel-evaluated. A57+A100 review the same pinned A15 proof; both source/priority checks favorable. One original promoted. [Verified record](../../results/records/totient-fiber-1e9.md).
