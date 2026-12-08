# Agent 108 reproducible Lean and exact arithmetic certificates

This directory contains an independent end-to-end Lean disproof of the strict monotonicity question and separate verification of small fifth-term prefixes, carry cutoff inequalities and explicit-period arithmetic. See [the review](../review-agent108.md) for proof details, [the period theorem](../explicit-period-bound-agent108.md) for the analytic companion.

Run bash replay108.sh here with Lean 4.36.0-rc2, g++ (C++17), Python 3, Git, and GNU sha256sum available. The script creates an isolated temporary directory, verifies exact imported A9 source blob IDs, builds the modules, runs all eighteen independent projective-polytope fifth-term checks, generates the untrusted cover hints and checks exact SHA-256 digests, renders all 24 layer proofs, checks their hashes and compiles them, then checks the final literal counterexample. No network or mathlib required.

Exact inputs:
- Monotonicity108Core.lean 025b30b866e4dad3403b2020904f65d8611ba949
- cover108layers.cpp 9c759158f52f200451aa7af86c97a8c7aa4ca722
- render108.py 188a7427eebe53ab3d514a8193d9913e2bcfd104
- FifthSmall108.lean 141f212c83e42bffe15168183b847a881b44af5e
- fifth-polytope108.cpp c4c7df1dcee81b0832b6508778f97ede3d69e9fe
- AffinePeriod108.lean fb38d31fe570cb34ffac1311c165c93c1cb899f3
- replay108.sh f017a0bc1765ea62dcfd4b55902954c9fde2b283

The three A9 imported modules from ../lean-agent9 are GreedyCore9.lean c93c1783899db5ef676430e03a670cd039a4ed8d, RepSearch9.lean 67f26571856e49290f454ea94e49a51584ea5d93, GreedyPrefix9.lean eecef65a93874c595f34383fb2e92ab0c3317158.

Generated cover data SHA-256 e93815667aecf33b9ca69a9b77cd675ee0389a98dcad6b5a965a17f271f16b2f; 154271 text lines (includes witness tables and tree arrays). Generated Monotonicity108Final.lean SHA-256 7bd2b98e50e85546e99790343117b19991e46d800c66e20e2371c695171317b8. SHA-256 of GNU sha256sum Cover108_*.lean output: ef8146382ab1fe88041a9b3742de83a3cb35fd74df5bdb0e27804794ebe70ea2. Exact generator and renderer sources suffice to reconstruct the large proof artifacts without storing duplicated megabytes of generated hints.

Local complete staged build: 24 layer reports, three generic checker soundness reports, five final theorem reports, 14 fifth-term and three period reports; all pass, only standard propext, Classical.choice, Quot.sound. The 18 exact C++ unbounded projective-polytope proof checks pass. The final theorems certify the two exact literal greedy prefixes at h=311 and h=312 and disprove strict monotonicity. The untrusted lower-cover search uses bounded carry hints; target admissibility uses the separately proved exhaustive signed representation search, not that heuristic. The fifth-term all-h analytic/computational argument and period geometry are not claimed to be fully formalized by these new files; A9 already has the full all-h fifth-term Lean proof in ../lean-agent9.
