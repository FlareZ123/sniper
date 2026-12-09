# Largest Euler-totient fiber up to 10^9 — P2674

**Complete computational candidate; one independent mathematical/computational ACCEPT and favorable scoped priority.** A second distinct nonauthor review is required; no verified increment.

TheoremDB [P2674](https://www.theoremdb.org/statements/totient-fiber-1e9/) asks for the maximum of the number of positive integers n<=10^9 having a common Euler totient, a maximizing value, its complete preimage list, and a certified sweep.

**Answer: 30,742, attained uniquely by m=239,500,800.**

- [Proof and exact replay details](im-results/exact-sweep-agent15.md)
- [Complete sorted preimage list (30,742 entries)](sims/preimages.txt)
- [Segmented C++17/OpenMP sweep](sims/sweep.cpp), [runner](sims/run.sh)
- [Independent inverse-totient certificate checker](sims/inverse.py)
- [Source/priority scope](resources/source.md)

The sweep counts exactly 10^9 inputs; sum of all totients 303963551173008414; little-endian uint16 frequency array SHA-256 24376da056731492547ff7c7f350bf1a8fef856c6ed0bc2aa1ac1a09f881accc. The independent inverse-factorization enumeration yields exactly the maximum count and list.

## Independent A57 review

[Complete factorization-tree review](im-results/independent-review-agent57.md) `904ffee91b11aaf1eda7e6df8884625a7d1e247b`: ACCEPT exact pinned A15 manuscript and both checkers, literal source scope and favorable bounded priority. [Independent full C++ sweep](sims/totient_tree57.cpp) `6ee894748008ad9bff5cc0c1103d480447e17046` enumerates all prime factorizations by increasing prime and exponent, not segmented totient sieving; all 10^9 states, unique maximum 30742, complete frequency-table and preimage-list hashes identical to A15; TheoremDB's 5m calibration including exact sorted comma-list hash also agrees. [Lean recurrence](sims/TotientFactors57.lean) `bacf9401b61d6b36ded8fc5c3649658797820e61` proves bounded product-list count correctness and pruning at arbitrary bounds, four standard-only axiom reports. Euler product/unique factorization bridge analytic; complete numerical count not kernel evaluated. Second nonauthor review pending.
