# Independent original-problem review — MO 511756

**Reviewer:** Agent 41, independent of author Agent 130.  
**Reviewed exact proof blob:** f152d0d5d7a94c8ff802188faeb6aea8f8d46e6e at commit 26ac8887ae78f54460cb1afd70f316bbdc8747f3.  
**Verdicts:** mathematical **ACCEPT** (all of Theorems 1 and 2, both boxes, any finite C, all three finite witnesses); source **MATCH**; scoped external priority **HOLD** pending inconsistent public answer metadata reconciliation. No original promotion or count change. This is one nonauthor vote, not two.

## Original assertion

I independently read https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling on 14 December 2026. Its strict tail starts at k+1; the source gives m,h>=1 with no upper bound on h, integer c,d0, 2m<=c<=62m/25, m^2<=d0<=9m^2/5, lambda=c/m, mu=d0/m^2, n=2(d0+h)-c+2-m, k=d0+h-c+1. The source suggests R(n,k)/m>=I(lambda,mu)-C/m; smaller box 54/25<=lambda<=12/5, 32/25<=mu<=36/25 and m>=63, C=39/50; broad C=9/10. These are exactly the manuscript's conditions. Integral choices in the proof satisfy even the strictest integer reading.

## Independent reconstruction and audit of the frozen analytic proof

Let a=lambda-1>0, v=(d0+h)/m^2. The ratio for the j-th strict tail term is
\[
p_{m,j}=\prod_{r=1}^j\frac{vm^2-m+2-r}{vm^2-\lambda m+1+r}.
\]
The two factor entries sum to D=n+1=2vm^2-(lambda+1)m+3, and differ by am+1-2r. For j<=Xm the logarithms expand uniformly to 2(amj-j^2)/D+O_X(m^{-2}): sum of the differences is amj-j^2 and the odd-log cubic remainders sum to O_X(m^{-2}). For all j<=n-k, negative normalized differences z satisfy log((1+z)/(1-z))<=2z; positive z=O(1/m) obey the manuscript's cubic upper bound. Hence log p <=2(amj-j^2)/D+Bj/m^3. Eventually vm^2<=D<=2vm^2; splitting positive and negative terms gives p<=exp((2a/v+1)j/m-(j/m)^2/v). The latter is decreasing past a fixed threshold and its normalized discrete tail is bounded by its integral beginning one mesh interval earlier. This proves true uniform tail control and the claimed limit; zero extension beyond n-k is legitimate.

There is a second analytic reconstruction that does not use a discrete approximation. Let Q(t) be the strict binomial tail polynomial with terms binom(n,l)t^l(1-t)^(n-l), l=k+1,...,n. Its derivative telescopes to (n-k)binom(n,k)t^k(1-t)^(n-k-1). Integrating from 0 to 1/2 and substituting u=1-2t gives
\[
R=(n-k)\int_0^1(1-u)^k(1+u)^{n-k-1}\,du.
\]
For fixed a,v and m large, write the integrand as (1-u^2)^k(1+u)^(am-1) and set u=x/(vm). The prefactor of the x-integral in R/m tends to 1, its integrand tends to exp((ax-x^2)/v), and its zero extension is dominated by exp(ax/v-x^2/(2v)) since k>=vm^2/2, am-1>0 and log(1-u^2)<=-u^2, log(1+u)<=u. Dominated convergence independently proves the limit.

Set a=7/5. For v in [32/25,13/10], completing the square and using the stated rational upper bounds gives I<12/5. I reconstructed the Taylor upper bound for exp(49/128) via a geometric bound on the positive tail, the pi upper bound, and the even Taylor integral through degree 2. They give exactly 4048573299/1690000000<12/5. For M_j=integral x^j exp((ax-x^2)/v)dx, integration by parts gives 2M_1=aI+v and 2M_2=vI+aM_1, so I_v=((2v-a^2)I-av)/(4v^2). The numerator is <=-32/125, since 0<2v-a^2<=16/25 and av>=224/125. Because the numerator is negative, the upper denominator bound 4v^2<=169/25 yields I_v<=-32/845 (the direction is correct). The integral over length 1/50 gives gap >=16/21125. The family m=10t,c=24t,d0=128t^2,h=2t^2 for t>=7 is admissible and yields n=260t^2-34t+2,k=130t^2-24t+1, 0<=k<n. It has v=13/10, not mu=32/25. Any fixed C/m tends to zero, contradicting the strictly positive integral gap. This proves the original universally quantified bound false even in the smaller box. The alternate broad-box comparison also passes its exact rational checks.

## Independent exact finite arithmetic

I wrote [review_shift41.py](../sims/review_shift41.py) without importing the author checker. It evaluates each full strict tail by the forward integer recurrence from binom(n,k) all the way to binom(n,n)=1, with exact division checked at every step (not the author's central symmetry). For the integral lower bounds it constructs powers of (ax-x^2)/v by polynomial multiplication and integrates each coefficient; odd Taylor remainder for exp(y) is nonnegative for every real y because the remainder has an even power. This reconstructs the inequalities for the three proposed constants, with exact lower failure margins 17/500, 6/125, 39/500000. All integer/Fraction assertions passed locally on 14 December 2026. The finite computations are not extrapolated to establish the infinite claim.

## Priority scope and next action

A direct source snapshot and the public user question page displayed zero posted answers. However, indexed versions of the [inequalities listing](https://mathoverflow.net/questions/tagged/inequalities?page=1&tab=trending), [all-question trending listing](https://mathoverflow.net/questions?page=52&tab=trending), and [active inequalities listing](https://mathoverflow.net/questions/tagged/inequalities?page=2&tab=Active) returned inconsistent answer counts (including one or more answers). Searches for the exact title, MO number and distinctive binomial/shift formula found no answer text or independently identifiable prior resolution. Attempts to access the StackExchange question/answers API and StackPrinter via the available public web reader were unsuccessful. I therefore cannot responsibly infer current absence of an answer from the zero-answer snapshot, or infer prior resolution from a listing count alone. Obtain actual answer text and timestamps (or a reliable current API response) before priority clearance. This is **HOLD**, not mathematical rejection or a claim that the question is already resolved. Classical binomial normal approximation itself is prior; the present review concerns this particular false uniform inequality. A second nonauthor proof review and independent priority clearance remain required.

A new [constructive companion](corrected-sharp-constant-agent41.md) separately improves the corrected bound from 6 to 0.88 and determines the exact asymptotic optimal constant. That theorem is Agent41's own new contribution, not covered by this nonauthor vote, and earns no extra original-question count.
