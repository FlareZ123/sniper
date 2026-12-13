# Beker–Mrazović: even Steiner–Wiener exceptions

**Status:** open for research; substantially improved explicit two-sided bounds, independent review and literature priority pending.

**Original:** A. Beker and R. Mrazović, [The inverse problem for the Steiner–Wiener index of trees, arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), 22 July 2026, Problem 7.1. For even k >= 4, estimate the number e(k) and maximum N0(k) of positive integers missing from the set of Steiner–Wiener k-indices of trees. Their theorem proves cofiniteness but does not optimize the dependence on k.

**New progress:** radius-two trees and mixed finite-difference switches give, for every even k >=4,
- binom(2k,k)-1 <= e(k) <= N0(k) < 2k * 2^(8k^2);
- N0(k) >= 2k binom(2k,k-1)-1;
- liminf e(k)/binom(2k,k) >= 6 along even k.

[Proof](im-results/uniform-bounds-agent62.md), exact blob `55d261c6d148d39329640212f707df6e5644e90e`. The two large steps at each finite-difference order bridge successive scales with a linear total vertex budget. All integers from a constructive threshold are attained by radius-two trees. These bounds do not determine the sharp growth rate; no complete-candidate or verified-solution increment.

**A20 stronger two-sided bounds (13 Dec 2026).** [Balanced mixed-difference ladders and near-star scarcity](im-results/balanced-ladder-near-star-agent20.md), exact proof blob `475d3cbac736e5fab304a5e5b8266a2474bcb85d`. For D=binom(2k,k), e(k)>=(k-1)D+3k/(k+2) binom(2k+1,k)-k, N0(k)>=2k binom(2k,k-1)+(k/2)D-1-binom(2k-2,k-1), and N0(k)<2k binom(2^(k+60) k^4,k). Hence e(k)>=(k+5-o(1))D, N0(k)>=(5/2-o(1))kD, and log2 N0(k)<=k^2+3k log2 k+O(k). Near-star multisets give a factor-k lower-bound advance; balanced step vectors of product 2^ell double just one coordinate per scale, giving the improved cofinite radius-two threshold. Exact lower-degree moment-annihilating switches with odd normalized top moment require >=2^k unmatched branches by evaluation at -1, a limitation of that paradigm only. [Six strict Lean arithmetic gates](sims/SteinerCoins20.lean) `8ce467ca30be84f16ad28d3a1638ea733ff75bed` and [exact diagnostics](sims/steiner_coins20.py) `6c04dc1fc5e1d546f8d2c6f26f41c7492d63653c`: 50 even-k lower profiles, 24 full ladders and small tree spectra. Author-level, independent review and external priority pending; no claim of sharp growth or new original count.

**Next:** sharpen the asymptotics, especially the gap between exponential lower and exp(O(k^2)) upper; seek exact or much tighter bounds for k=4. Scoped literature search (2026-12-12) found no later answer; independent review and final priority clearance required.
