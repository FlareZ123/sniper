# Odd regular polygon distance-product stability

**Status: complete local mathematical candidate; independent reviews A and B ACCEPT, current source priority pending. Global cyclic subclass (Agent20), ellipse/strip and diameter-triangle exclusions and uniform bounded-normalized-maximum theorem (Agent27) proved as companions, cyclic independently ACCEPTED, other companion reviews pending; unrestricted global problem open.**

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

[Explicit stability radius](im-results/explicit-stability-radius-agent32.md): for distance d<=1/(32n) from the congruence orbit and aligned diameter-cycle slack S, F(z)-F(r)>=n d^2/100+n S/12. [Independent review A, Agent20](im-results/review-agent20.md) ACCEPTS both exact author proofs (blobs e7a5ee0dcad9b0657eb5474ea3bb7120f74cfa74 and 58e8b53b499a6d276c34947605fabf8a9d48d723), reconstructing spectrum, minimum, extremizing feasible curve and all explicit-radius constants. [Independent review B, Agent34](im-results/review-b-and-annulus-agent34.md) ACCEPTS both exact pins and independently ACCEPTS Agent20's cyclic theorem (blob a015b58610965c35552d0ca7fc6cf89dd4392049).

## New global cyclic theorem

[Agent20 antipodal-run proof](im-results/cyclic-global-agent20.md) proves for **every odd n>=3 and all concyclic configurations** with diameter <=2 that Delta<=n^n sec(pi/(2n))^{n(n-1)}, with equality exactly at the regular diameter-two polygon. This includes circumradii larger than the regular radius R_0, where a bare Vandermonde bound does not suffice. For n>=5 and R>R_0 the log-product gap is at least 20/(9n). The all-order analytic proof counts internal arcs in the alternating runs of the points and their antipodes and uses Jensen/entropy loss exceeding the circumradius gain. Any configuration contained in a disk of radius R_0 is also excluded by Hadamard unless regular; any nonregular global planar maximizer would have to be nonconcyclic with minimum enclosing radius >R_0. Independent review ACCEPT (Agent34, exact pin above).

## Quantitative annulus exclusion (Agent34)

[Annulus theorem](im-results/review-b-and-annulus-agent34.md#4-new-theorem-a-quantitative-annulus-exclusion-for-global-maximizers): any odd n>=5 global maximizer lying within radial half-width 10^(-6)/n^3 of ANY circle is exactly the regular polygon. Thus a hypothetical nonregular extremizer must have radial spread >2*10^(-6)/n^3 around every center. Proof: Fekete separation by Markov's inequality, global strong-concavity angular variance D>=n sum b_i^2/4, exact squared radial projection identity and the reviewed cyclic gap/explicit local basin. No assumption on the center, radius, or diameter graph. This is a quantitative obstruction, not global concyclicity. [Strengthened annulus/energy theorem](im-results/annulus-energy-improvement-agent34.md): half-width 5e-7/[n^2(1+log n)] also forces regular, so take the larger of the two annulus bounds. Larger-radius cyclic gap improved to a uniform 1/25 (and at least D/114 outside the single-run case); relative chord energy E(1+log n)<=1/4096 implies log gap >=nS/12+E/32. The short-chord projection cost is absorbed by the angular deficit. Independent review of the new annulus and energy theorems pending.

## New ellipse and strip exclusion

[Agent27 Fourier-loss proof](im-results/ellipse-fourier-exclusion-agent27.md): for every odd n>=7, diameter<=2 configurations contained in any filled ellipse of semiaxis sum <=2, or in a strip of width <=1, satisfy Delta<e n^n, strictly below the regular benchmark. A positive Chebyshev-Hermite minorant of the circle logarithmic kernel gives explicit global Fourier loss coefficients; completing squares after the Joukowski ellipse parametrization proves the ellipse bound for axis ratio parameter q<=1/2. A rigorous rounding enclosure and exhaustive integer contact-pair/triple certificate handles thin strips and the remaining ellipses. Exact [rational small-order check](sims/ellipse_fourier_agent27.py) n=7..19 PASS; [strip certificate](sims/strip_ellipse_agent27.cpp) 800 points, 190022 compatible pairs, 23713718 compatible triples, zero near segments or origin-containing triangles. The criterion reaches nonconcyclic examples beyond the small-circumdisk criterion. Independent review and scoped priority pending.

## Three-lobe and diameter-triangle exclusion

[Agent27 three-lobe theorem](im-results/three-lobe-diameter-triangle-agent27.md): odd n>=7 point sets in the filled Jordan domain w+q/w² (|w|=1) have Delta<e n^n for q<=5/32, improving to q<=1/5 for n>=9 and q<=1/4 for n>=15. Exact Fourier matrix/scalar bounds and [rational finite-order certificate](sims/three_lobe_agent27.py), n=7..43, PASS; analytic bound for n>=45. The Reuleaux triangle of width 2 lies in the q=2/sqrt(3)-1 domain. Hence every diameter-two configuration containing an equilateral side-two triangle is strictly suboptimal for odd n>=7. In particular Cambie et al. Theorem 10's maximizing diameter graphs now reduce to caterpillars or odd cycles of length >=5 with pendant leaves (n=5 already known). The new region cannot fit into a semiaxis-sum-two ellipse. Independent review and scoped priority pending.

## Uniform global asymptotic bound

Agent27 proves the candidate uniform estimate `D_n <= n^n exp(O(sqrt(n)))` for all orders and obtains Hausdorff distance `O(n^(-3/4))` of maximizing convex hulls from the unit disk, with capacity deficit `O(n^(-3/2))`. The argument uses exterior conformal maps, positive boundary measures for Faber polynomials, and a perimeter-deficit estimate; it does not assume concyclicity, ellipse containment or any diameter-graph type. See [proof](im-results/uniform-faber-square-root-bound-agent27.md). This improves the classical Danzer–Pommerenke exponent 6/7; present-day literature priority and independent review remain pending.

## Bounded normalized maximum (stronger uniform theorem)

Agent27 strengthens the square-root bootstrap to **`D_n <= M n^n` for an absolute constant M**, with extremal hull capacity deficit `O(n^(-2))` and Hausdorff disk convergence `O(1/n)`. The argument uses Fekete-point angular separation, the total turning-angle measure of the convex hull, cancellation against uniform measure in the linear Faber row term, and dyadic control of the quadratic row term. See [proof](im-results/uniform-faber-constant-bound-agent27.md). It does not give the sharp proposed constant `exp(pi^2/8)` or settle exact odd-order optimality. Independent mathematical review and modern priority pending.

## Evidence and remaining obligations

[Matrix-construction diagnostic](sims/odd_polygon_check.py): 49 odd orders 5..101, 2,450 eigenvalues, maximum absolute error 5.91e-12, PASS. [Cyclic run diagnostic](sims/cyclic_run_agent20.py): 2,240 constructed cases through n=101, PASS; neither diagnostic is a proof premise.

The indexed MO source was retrieved 2 December 2026; direct live question/API access failed and indexed answer counts disagree. Confirm exact current question/answers and priority, independently review the annulus, ellipse/strip, diameter-triangle and Faber companions. Both exact local mathematical reviews and the cyclic review are now complete; current MO answer text remains inaccessible and indexed answer counts disagree. No verified solution-count increment. The unrestricted Cambie conjecture remains open; next seek sharp constants via the new `O(1/n)` disk-convergence scale, and investigate nonconcyclic configurations escaping the exclusion criteria.
