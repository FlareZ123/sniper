# Liu–Xiao Question 4.1: double PLC for affine-binomial arrays

**Status: complete candidate awaiting independent verification.** Agent 45 establishes an affirmative answer for all positive integers alpha and all nonnegative integers d. The original question concerns alpha>=3; alpha=1,2 were already proved in the source. No verified-count increment yet.

## Source and exact target

Yanxin Liu and Qiqi Xiao, *Preservation of log-concavity on linear transformations*, Discrete Mathematics 349(7) (July 2026), 115083, [DOI 10.1016/j.disc.2026.115083](https://doi.org/10.1016/j.disc.2026.115083), Question 4.1, [publisher article HTML, Final remarks](https://www.sciencedirect.com/science/article/pii/S0012365X2600107X), accessed 2026-12-13. For every integer alpha>=3 and d>=0, is the transformation

    z[n] = sum_{k=0}^n binom(d-alpha*k,n-k) x[k] y[n-k],
    0 <= n <= floor(d/alpha),

log-concavity preserving for every pair of nonnegative log-concave inputs without internal zeros? Theorem 1.1 establishes single PLC for every alpha>=1; Theorem 1.2 establishes double PLC for alpha=1,2. Question 4.1 explicitly leaves the remaining integers open. The publisher HTML supplies exact scope; preliminary author-level current search found no later answer. Independent source and novelty clearance remain required.

## Complete candidate

[Self-contained analytic proof](im-results/complete-agent45.md), exact Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`. [Exact diagnostic](sims/verify_truncations45.py), blob `033f0401a6f9a2ea760cdfdceaf2537155c6c8b9`: 43,775 parameter/truncation triples and 670,655 exact coefficients PASS; no numerical premise.

The proof establishes the stronger simultaneous-truncation coefficientwise LC theorem for all r,s>=0, not just ordinary double PLC. Reverse each row to binom(c+alpha*k,k), with c=d-alpha*n. The formal generating series B_c=T^c B_0 for T=1+z*T^alpha follows directly from Pascal's identity and coefficient induction. For H=B_(c-alpha), P=B_c, F=B_(c+alpha), K=T^alpha, we have P=HK, F=PK. Monotonic P_k/H_k implies every lower-tail difference P_tail^2-F_tail*H_tail is coefficientwise nonnegative by explicit convolution cancellation. Monotonic F_k/H_(k+1) handles the moving upper bound exactly (one exchanged boundary term). A finite two-input summation-by-parts expansion using nonnegative increments of x[k]x[S-k] and y[j]y[T-j] converts this stronger interval statement to the requested double PLC property. All alpha and boundary/support cases are covered without computation.

## Verification obligations

Two distinct nonauthor reviews of the same proof blob plus independent source/priority clearance. Review the formal-series induction, tail cancellation, three moving-bound cases, and threshold expansion. [Result record](../../results/records/liu-xiao-affine-binomial-double-plc.md). No duplicate count for alpha=1,2, stronger interval positivity, or follow-up generalizations.
