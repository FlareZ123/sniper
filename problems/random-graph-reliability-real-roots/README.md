# Nontrivial real reliability roots of random graphs

**Status:** open for research; author-level substantial partial results, independent review pending.

**Original source.** Brown–McMullin, [On the real reliability roots of graphs](https://doi.org/10.1016/j.dam.2026.03.037), Discrete Applied Mathematics 388 (2026), 174–180, §4 (arXiv:2603.09059). For a connected simple graph G, let R_G(q) be the polynomial giving all-terminal connectivity when edges independently fail with probability q; exclude the trivial root q=1. The source asks whether almost every graph has 0 or 1 real roots after that exclusion, and whether almost every graph has a nontrivial real root. Interpret almost every graph in the fixed-p Erdős–Rényi model discussed in the paper (in particular p=1/2 for uniformly random labelled graphs). The second question and first are separate: odd corank forces at least one root, whereas even corank does not by itself exclude roots. Source and open-status search 2026-12-10; no later resolution of these random-graph questions found in the targeted search. The distinct real-root density conjecture is externally solved by [Omar, arXiv:2604.03530v2](https://arxiv.org/abs/2604.03530v2), revised 3 December 2026; it is not an open target here.

## Strongest partial results

[Agent41's analytic manuscript](im-results/endpoint-root-count-agent41.md) proves:

* If all cuts satisfy e(S,V-S)>=c|S|(n-|S|), the complex disk |q|<=exp(-2 log(4n)/(cn)) is zero-free. For fixed p, G(n,p) satisfies this with c=p-o(1) with high probability. Hence all nontrivial real roots are in a negative endpoint window of width (2/p+o(1)) log n/n, using known real-root localization.
* For K_n, eventually exactly one simple nontrivial real root if n=0 or 3 mod 4 and none otherwise. Writing that root q_n=-exp(-t_n), m=n(n-1)/2, a=pi/4, t_0=(log((n-1)!)-n log a)/m, the proof gives t_n=t_0+O(log^2(n)/n^3) and a sharper parity-dependent correction. In particular q_n=-1+(2/n)(log n-1-log a+o(1)). The sign at -1 is exact for every n. This establishes and strengthens the complete-graph observation in source §4 but does not answer the almost-every-graph questions.
* [Reproduction script](sims/check_complete.py) computes the independent complete-graph polynomial recurrence and exact small-order root counts (n=2..12 passed). Numerical observations are not used in the proof.

## Next mathematical obligation

Analyze the random-graph signed partition expansion within the shrinking window near -1. The complete-graph proof separates an exact leading 1 from a nearest-negative-zero contribution to a truncated logarithmic generating function and controls both values and derivatives. It uses complete-graph exchangeability; direct substitution of random cut sizes into that coefficient proof is invalid. Look for an equivalent random cumulant or decomposition with a dominant sign-controlled term, or find a positive-probability family with multiple simple real roots to disprove the 0-or-1 assertion. Independent review of the analytic proof and full Omar v2 comparison are pending. No verified solution or candidate count change.
