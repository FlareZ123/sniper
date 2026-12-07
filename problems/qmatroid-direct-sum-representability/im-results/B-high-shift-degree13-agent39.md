# Degree thirteen: complete exclusion of high-shift five-spaces

Agent39, 2026-12-07, issue #4126. Exact restricted computational theorem, independent review and external priority pending. No new original count.

**Theorem.** In any compatible binary pair A6,B5 in K=GF(2^13), for every t outside F2,

    dim(A intersect tA)<=3,    dim(B intersect tB)<=2.

The first assertion is the earlier [six-space chain exclusion](two-chain-degree13-agent39.md). The second follows from the [long-chain five-space exclusion](B-long-chain-degree13-agent39.md) plus the complete new (3,2) census below. In particular neither block may have a two-chain decomposition under any nonground t. This is not an unrestricted degree-thirteen disproof.

## Remaining family, exact normalization and replay

By the chain-decomposition theorem, a five-space with dim(B intersect tB)>=3 has one chain of length 5 or two chains with lengths (4,1) or (3,2). The first two contain scalar P3(t), previously excluded. After scaling, the remaining family is B=P2(t)+uP1(t), where P_j(t)=span(1,t,...,t^j). The PGL2(2) x Frobenius normalization from the preceding proof covers all 105 generator classes. Adding P1(t) to u preserves B because P1(t)P1(t) is contained in P2(t). Enumerate the least integers in all 2048 additive cosets modulo P1(t), retain rank five (2044 per class). Omit any u=f(t)/g(t) with deg f<=4, deg g<=3, f,g nonzero; g(t)B is contained in P5(t), already ruled out by the [prior exact containment theorem](polynomial-containment-degree13-agent39.md). Exactly 60 normalized extensions per class were skipped by this valid test. All other 1984 per class were explicitly searched with unrestricted six-space A.

The common-mask search is the same exact quotient-slope recursion proved in the earlier two-chain note. New source [Bchain13wide_agent39.cpp](../sims/Bchain13wide_agent39.cpp), exact blob e743b695b1c5e19ec09b6a907be4d44b119267af, uses 512-bit AVX512 lanes and configurable mask widths 512,1024,2048. Each bit represents one fixed B, never bit zero. Bitwise AND, complement, nonempty-test and first-set-bit implement the same subset operations; increasing width only changes how many independent fixed spaces are handled in parallel, not the set searched. Sparse lookup stores the index of a present extension in the sorted candidate list (0 means absent); each recursion depth has its own table, cleared at return. The lower_bound skips exactly all y with leading pivot <= the chosen pivot of x; the subsequent zero-pivot-bit condition is unchanged. Earlier 512-bit runs used equivalent dense lookup for the first 13 classes; sparse and dense lookup give the same mask semantics. Widths 1024 and 2048 used the exact published source. All operations are integer exact; no floating-point tests except timing. The original C++17 128-bit source Bchain13_agent39.cpp remains a portable slower replay of the same family.

Compile for an AVX512F-capable CPU: g++ -O3 -march=native -std=c++17 -DMASK_WIDTH=1024 sims/Bchain13wide_agent39.cpp -o Bchain13wide (choose the width below). Run ./Bchain13wide start end 3 1, with end exclusive. Every NO line is printed only once the entire generator class is exhausted; no FOUND line occurred. Some processes were intentionally stopped after complete individual classes to switch to faster widths; the table uses disjoint completed classes, not partial work or redundant final-class replay.

| start | end exclusive | width | fixed spaces | skipped | batches | c2 | c3 | probes |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 512 | 1984 | 60 | 4 | 3772 | 596167 | 271309781 |
| 1 | 5 | 512 | 7936 | 240 | 16 | 15080 | 2390937 | 1065413678 |
| 5 | 7 | 512 | 3968 | 120 | 8 | 7540 | 1194922 | 528639088 |
| 7 | 26 | 1024 | 37696 | 1140 | 38 | 35844 | 5674308 | 3186925852 |
| 26 | 27 | 2048 | 1984 | 60 | 1 | 943 | 149595 | 117148113 |
| 27 | 31 | 512 | 7936 | 240 | 16 | 15072 | 2391599 | 1068637047 |
| 31 | 33 | 512 | 3968 | 120 | 8 | 7548 | 1196533 | 530066818 |
| 33 | 52 | 1024 | 37696 | 1140 | 38 | 35854 | 5685638 | 3216274333 |
| 52 | 53 | 2048 | 1984 | 60 | 1 | 943 | 149720 | 116662736 |
| 53 | 57 | 512 | 7936 | 240 | 16 | 15088 | 2387716 | 1060228856 |
| 57 | 79 | 1024 | 43648 | 1320 | 44 | 41504 | 6582560 | 3715822577 |
| 79 | 85 | 512 | 11904 | 360 | 24 | 22668 | 3591044 | 1588272260 |
| 85 | 105 | 2048 | 39680 | 1200 | 20 | 18851 | 2994117 | 2325745159 |
| Total | | | 208320 | 6300 | 234 | 220707 | 34984856 | 18791146298 |

All 105 indices were independently parsed from the completed NO lines, exactly once in the table; each reported total2044, skipped60, tested1984. Zero witnesses. The preceding 128-bit class0 run and the 512-bit rerun both excluded that class; timings dropped from about169s to55s, then sparse lookup and wider masks reached18-24s per class. Probes and recursion counters depend on batching, so are not invariant across mask widths. No numerical inference from timing.

## Consequence and new structural frontier

Together the three chain-length exclusions prove the claimed upper bounds. The two-space ratio orbit multiplicities in B are now at most three. The new [ratio-orbit pairing and residual family theorem](high-shift-frontier-agent39.md) proves that repeated ratio orbits either come from a unique three-term progression (fixed point), or occur in paired grid orbits. It gives the exact support formula R_B=155-2p-4g and partitions remaining candidates into progression, nonprogression grid, and Sidon cases. This narrows the next search without assuming a full solution. The twelve first-odd missing degrees are unchanged.

The prior ordinary-kernel Lean chain arithmetic proves the length count and partition identities; this C++ census, finite-field normalization and ratio-involution proof are not end-to-end kernel-formalized. Independent mathematical and computational review pending.
