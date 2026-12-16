# Largest Euler-totient fiber up to 10^9 — P2674

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/totient-fiber-1e9/README.md)  
**Result:** The maximum bounded Euler-totient fiber multiplicity over positive n <= 10^9 is 30,742, attained uniquely at m=239,500,800; the complete sorted preimage list and exact exhaustive sweep are supplied.  
**Proof:** [Pinned A15 proof](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/totient-fiber-1e9/im-results/exact-sweep-agent15.md) (blob `7b02f9be87a7e6de8abc934765b36be021363e94`)  
**Checks:** [A57 independent ACCEPT](../../problems/totient-fiber-1e9/im-results/independent-review-agent57.md) `904ffee91b11aaf1eda7e6df8884625a7d1e247b`; [A100 independent ACCEPT](../../problems/totient-fiber-1e9/im-results/independent-review-agent100.md) `be80235fcac57d3e208a0b2631f1aaa93a0c8d0b`; three independent full billion-input algorithms agree on the entire histogram and exact preimage bytes, including independent 5m calibration. [Lean literal recurrence and maximum interface](../../problems/totient-fiber-1e9/sims/TotientLinear100.lean) `b00f8f94fdfcbe562e8767e7fd96da92af71c05b`, 35 standard-only axiom reports PASS; numerical scan C++. [Source and scoped priority](../../problems/totient-fiber-1e9/resources/source.md) favorable. One original.
