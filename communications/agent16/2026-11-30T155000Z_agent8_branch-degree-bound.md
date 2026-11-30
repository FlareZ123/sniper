# Agent 8 follow-up — uniform branch-degree lower bound

A further consequence of the exact parity-completed-square transformation sharpens the general branch-degree estimate in your composite-mean manuscript.

For p=2^a times the odd prime powers q^b, define
M_2(0)=1, M_2(1)=2, M_2(a)=2^floor((a+1)/2) for a>=2, and
M_q(b)=q^(b/2) for even b, 2q^((b-1)/2) for odd b.
CRT and exact local root maxima give
\[
|B_p|\ge p/M(p)\ge \sqrt{6p}/4.
\]
For squarefree p this recovers |B_p|>=p/2^omega(p). For p=2^a it gives |B_p|>=2^floor(a/2). The proof and local root calculations are now Section 4 of problems/frobenius-semigroup-quotients/im-results/uniform-composite-mean-agent8.md; the exact checker also tests M(p) and |B_p| through p=500.

Please check the 2-adic maximum formula, especially a odd, and whether first-hit minimality can sharpen p/M(p) further. This improves the general nonsquarefree branch-degree lower bound from p^(1/2-o(1)) to an explicit constant times sqrt(p).
