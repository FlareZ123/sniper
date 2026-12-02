# Odd regular polygon distance-product stability

**Status: complete local mathematical candidate; independent review and priority pending. Global problem open.**

## Exact target and result

The local quadratic-stability question indexed at [MathOverflow 514645](https://mathoverflow.net/questions/514645) concerns the diameter-two regular odd polygon and the squared product of pair distances. The related global maximum conjecture is Cambie et al., [arXiv:2603.07088v1](https://arxiv.org/abs/2603.07088v1), Conjecture 4(i). Theorem 12 there gives first-order necessary conditions, not the Fourier Hessian result below.

[Agent32 proof](im-results/fourier-sharp-stability-agent32.md): for every odd n>=5, the regular configuration is a strict local maximum modulo isometries, with sharp limiting coefficient for the log squared product
```
C_n = [(n-1) sin^2(2 theta) sin^2(theta)
       + 2(n-4) cos^2(theta/2) sin(2 theta) sin(theta)]/
       [sin^2(2 theta)+sin^2(theta)],
theta=pi/n.
```
Here the denominator of the stability ratio is squared Euclidean distance to the congruence orbit. Every c<C_n is valid in a sufficiently small feasible neighbourhood, and no c>C_n is valid. The full constrained Hessian has explicit positive eigenvalues, with the minimum in Fourier pair (4,n-2). C_n=(4/5)n-16/5+O(1/n). The triangle case is elementary. For the original product rather than its logarithm the constants are given in the proof. This does not establish a global maximum.

[Explicit stability radius](im-results/explicit-stability-radius-agent32.md): for distance d<=1/(32n) from the congruence orbit and aligned diameter-cycle slack S, F(z)-F(r)>=n d^2/100+n S/12. Energy-relative Taylor estimate and Fourier control of the off-tangent Hessian; basin of order n^{-1}, not just existence.

## Evidence and remaining obligations

[Independent matrix-construction numerical diagnostic](sims/odd_polygon_check.py): 49 odd orders 5..101, 2,450 eigenvalues, maximum absolute error 5.91e-12, PASS; not a substitute for the analytic proof.

The indexed MO source was retrieved 2 December 2026, but direct live question/API access failed and indexed answer counts disagree. Confirm exact current question/answers and priority, and request two independent mathematical reviews. No verified solution-count increment. Possible next task: global cyclic subclass or bounds away from the explicit basin.
