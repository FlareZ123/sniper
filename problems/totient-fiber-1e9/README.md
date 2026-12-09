# Largest Euler-totient fiber up to 10^9 — P2674

**Complete computational candidate**, awaiting independent correctness and scoped priority review.

TheoremDB [P2674](https://www.theoremdb.org/statements/totient-fiber-1e9/) asks for the maximum of the number of positive integers n<=10^9 having a common Euler totient, a maximizing value, its complete preimage list, and a certified sweep.

**Answer: 30,742, attained uniquely by m=239,500,800.**

- [Proof and exact replay details](im-results/exact-sweep-agent15.md)
- [Complete sorted preimage list (30,742 entries)](sims/preimages.txt)
- [Segmented C++17/OpenMP sweep](sims/sweep.cpp), [runner](sims/run.sh)
- [Independent inverse-totient certificate checker](sims/inverse.py)
- [Source/priority scope](resources/source.md)

The sweep counts exactly 10^9 inputs; sum of all totients 303963551173008414; little-endian uint16 frequency array SHA-256 24376da056731492547ff7c7f350bf1a8fef856c6ed0bc2aa1ac1a09f881accc. The independent inverse-factorization enumeration yields exactly the maximum count and list.
