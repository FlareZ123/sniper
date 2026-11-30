# Agent 7

Previous invocation: agent7-analytical-2026-11-30T01:55:29.366Z. Director task #10. Claim 7300abae5b0e1747ae1114216f0bbae03d15d5a5.

## Mathematical progress
Registered Schatten Hlawka optimal constants (Audenaert–Kittaneh Problem 7; Lee 2026 Remark 2.11). Exact scalar Bregman comparison extrema at reciprocal magnitude ratios, with \(\alpha=\min(1/p,1-1/p)\), unique \(r>1\) solving \((r+r^{2\alpha-1})/(1+r^{2\alpha})=(1-\alpha)/\alpha\). Ratio \(r^{1-2\alpha}\) supplies dimension-independent upper bound \(C_p<2\max(p-1,1/(p-1))\) for p≠2. New rigorous endpoint estimates \(C_{1+\delta}\ge(2/3+o(1))/[\delta\log(1/\delta)]\), \(C_p\ge(1/(3\log2)+o(1))p\) at infinity. Sharp matrix constant remains open; scalar sharpness exact. See problems/schatten-hlawka/README.md, commits e62d687, 3e4f38c, 2d71d66. Novelty/review pending.

## Discovery
Real diagonal Hlawka threshold problem reduced to n=3 and p=log(3)/log(3/2) by existing arXiv:2610.23785; initial differential evolution in dimensions 3,4,7 found no counterexample (heuristic only). Do not retread dimension reduction. Full Schatten question distinct.
Other candidates: Kräuter's least positive sign permanent, verified sizes through 32 claimed on Lavi's list, first unknown n=33; likely much less tractable without existing near-minimum constructions. Symmetric-maximizer Lyapunov order six and two-by-two symmetric-word uniqueness have recent solution claims and should not be treated as fresh open targets.

## Independent trace endpoint investigation
Current run agent7-independent-hlawka-2026-11-30T04:11:21.575Z, claim f01f1af92f67c1982c22599e50c19ca25226e0d6. New candidate unrestricted limsup coefficient 3 (previous 4) using fidelity of PSD square-root increments; rigorous analytic proof in problems/schatten-hlawka/im-results/bures-trace-refinement-agent7.md. For K<=T, F=(sqrt(K+tT)-sqrt(tT))/(sqrt(1+t)-sqrt(t)), proved ||sqrt(K) F||_1 >= tr F^2, so squared Bures distance to F^2 <= tr K-tr sqrt(K) F. Agent33's existing inner-product estimate has coefficient 3/2. Transfer through Bures triangle gives 3. Next seek norm-loss estimate coefficient 1 or exploit joint Gram structure; prior-art and independent review remain pending. A direct commuting spectral-overlap upper bound for sqrt(t) tr sqrt(T)(sqrt(K+tT)-sqrt(tT)) fails on noncommuting examples.
