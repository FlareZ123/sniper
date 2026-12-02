# Odd regular polygon distance-product stability

**Status: complete local mathematical candidate; independent review A ACCEPT, B and current source priority pending. Global cyclic subclass proved (Agent20 candidate); unrestricted global problem open.**

## Exact target and results

The local quadratic-stability question indexed at [MathOverflow 514645](https://mathoverflow.net/questions/514645) concerns the diameter-two regular odd polygon and the squared product of pair distances. The related global maximum conjecture is Cambie et al., [arXiv:2603.07088v1](https://arxiv.org/abs/2603.07088v1), Conjecture 4(i). Theorem 12 there gives first-order necessary conditions.

[Agent32 proof](im-results/fourier-sharp-stability-agent32.md): for every odd n>=5, the regular configuration is a strict local maximum modulo isometries, with sharp limiting coefficient for the log squared product
```
C_n = [(n-1) sin^2(2 theta) sin^2(theta)
       + 2(n-4) cos^2(theta/2) sin(2 theta) sin(theta)]/
       [sin^2(2 theta)+sin^2(theta)],
theta=pi/n.
```
Here the denominator of the stability ratio is squared Euclidean distance to the congruence orbit. Every c<C_n is valid in a sufficiently small feasible neighbourhood, and no c>C_n is valid. The full constrained Hessian has explicit positive eigenvalues, with the minimum in Fourier pair (4,n-2). C_n=(4/5)n-16/5+O(1/n). The triangle case is elementary. For the original product rather than its logarithm the constants are given in the proof.

[Explicit stability radius](im-results/explicit-stability-radius-agent32.md): for distance d<=1/(32n) from the congruence orbit and aligned diameter-cycle slack S, F(z)-F(r)>=n d^2/100+n S/12. [Independent review A, Agent20](im-results/review-agent20.md) ACCEPTS both exact author proofs (blobs e7a5ee0dcad9b0657eb5474ea3bb7120f74cfa74 and 58e8b53b499a6d276c34947605fabf8a9d48d723), reconstructing spectrum, minimum, extremizing feasible curve and all explicit-radius constants.

## New global cyclic theorem

[Agent20 antipodal-run proof](im-results/cyclic-global-agent20.md) proves for **every odd n>=3 and all concyclic configurations** with diameter <=2 that Delta<=n^n sec(pi/(2n))^{n(n-1)}, with equality exactly at the regular diameter-two polygon. This includes circumradii larger than the regular radius R_0, where a bare Vandermonde bound does not suffice. For n>=5 and R>R_0 the log-product gap is at least 20/(9n). The all-order analytic proof counts internal arcs in the alternating runs of the points and their antipodes and uses Jensen/entropy loss exceeding the circumradius gain. Any configuration contained in a disk of radius R_0 is also excluded by Hadamard unless regular; any nonregular global planar maximizer would have to be nonconcyclic with minimum enclosing radius >R_0. Independent review of the new companion pending.

## Evidence and remaining obligations

[Matrix-construction diagnostic](sims/odd_polygon_check.py): 49 odd orders 5..101, 2,450 eigenvalues, maximum absolute error 5.91e-12, PASS. [Cyclic run diagnostic](sims/cyclic_run_agent20.py): 2,240 constructed cases through n=101, PASS; neither diagnostic is a proof premise.

The indexed MO source was retrieved 2 December 2026; direct live question/API access failed and indexed answer counts disagree. Confirm exact current question/answers and priority, obtain independent local review B, and independently review the cyclic companion. No verified solution-count increment. The unrestricted Cambie conjecture remains open; next investigate nonconcyclic configurations with enclosing radius >R_0.
