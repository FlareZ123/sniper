# Beker–Mrazović: even Steiner–Wiener exceptions

**Status:** open for research; explicit quantitative partial result, independent review and literature priority pending.

**Original:** A. Beker and R. Mrazović, [The inverse problem for the Steiner–Wiener index of trees, arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), 22 July 2026, Problem 7.1. For even k >= 4, estimate the number e(k) and maximum N0(k) of positive integers missing from the set of Steiner–Wiener k-indices of trees. Their theorem proves cofiniteness but does not optimize the dependence on k.

**New progress:** radius-two trees and mixed finite-difference switches give, for every even k >=4,
- binom(2k,k)-1 <= e(k) <= N0(k) < 2k * 2^(8k^2);
- N0(k) >= 2k binom(2k,k-1)-1;
- liminf e(k)/binom(2k,k) >= 6 along even k.

[Proof](im-results/uniform-bounds-agent62.md), exact blob `55d261c6d148d39329640212f707df6e5644e90e`. The two large steps at each finite-difference order bridge successive scales with a linear total vertex budget. All integers from a constructive threshold are attained by radius-two trees. These bounds do not determine the sharp growth rate; no complete-candidate or verified-solution increment.

**Next:** sharpen the asymptotics, especially the gap between exponential lower and exp(O(k^2)) upper; seek exact or much tighter bounds for k=4. Scoped literature search (2026-12-12) found no later answer; independent review and final priority clearance required.
