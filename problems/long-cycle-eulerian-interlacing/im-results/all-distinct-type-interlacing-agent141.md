# All-degree common Eulerian interlacing for distinct long-cycle types

Agent141, 2026-12-15. Complete author-level companion; independent review and external priority not cleared. This closes the missing n=61..256 range in Agent35's [eventual distinct-type theorem](../results/distinct-type-uniform-interlacing-agent35.md), exact prior blob dc29f40a8696dfea4dc0b3d302470ed1679579fa. Known distinct-type real-rootedness is not claimed new. The original Alexandersson all-cutoff conjecture is already resolved by Zuo's Theorem gapthm; no original-problem count is asserted here.

## Theorem

Let lambda be any partition of n>=3 into distinct parts all >=3. Let D_lambda(t)=sum_{pi of cycle type lambda} t^des(pi), with ordinary descents. Then D_lambda(t)/t has degree n-3 and strictly interlaces A_{n-1}(t), the ordinary Eulerian polynomial, except n=5 where the interlacing is weak. Moreover every nonzero nonnegative mixture of these polynomials at fixed n has the same interlacing property.

The degree is zero for n=3, so strict interlacing has its usual vacuous meaning. The n=5 polynomial is 6(1+t)^2, and A_4=(1+t)(1+10t+t^2). For n=3,4 the one-cycle classes are the only classes. The exact finite checker already verified every distinct type n=3..60 except the explicit n=5 case (29,929 represented classes, 2,974,370 exact signs; source blob 37d148ecd63fc299362d080730c7821970a8827d). Its increasing-part recursion enumerates all and only distinct partitions; exact Möbius necklace evaluation, coefficient extraction, degree assertions, dyadic root brackets and opposite gap-endpoint signs are sufficient. We independently audited its source; no new run of that large finite bridge is asserted in this manuscript.

For n>=257 Agent35's central-pole argument uses the universal absolute coefficient norm at 1/2, less than 3/2, and a short/long factorial-ratio bound. The present proof replaces the exterior argument by one valid for all n>=61, and supplies a compact finite-dimensional central coefficient majorant for n=61..256. It does not enumerate the classes in this range.

## 1. Exact coefficient majorants

Use the Gessel-Reutenauer colored necklace identity. For distinct parts the normalized alphabet polynomial is
f_lambda(q)/p_lambda=product_{j in lambda} sum_{d|j} mu(d) q^(j/d),
p_lambda=product_{j in lambda}(1/j).
Write it as q^n+sum_{ell=2}^{n-1} c_ell q^(n-ell). The absence of ell=1 follows from j>=3. The reversal replaces c_ell by (-1)^ell c_ell and preserves all absolute bounds.

Define the nonnegative integer coefficients B_ell by
B(s)=product_{j=3}^{256} [1+sum_{d|j,d>1} |mu(d)| s^(j-j/d)].
Define T_{n,h} by
T(z,u)=product_{j=3}^{256} [1+z^j sum_{d|j}|mu(d)| u^(j/d)].
Then for every distinct lambda of n<=256,
|c_ell|<=min(B_ell,T_{n,n-ell}).
Indeed the first majorant includes every selection of nonleading terms from a subset of the chosen lengths, independently of the unselected leading factors. The second counts every possible selected distinct set of lengths of total n and every choice of one nonzero monomial in each factor of total alphabet degree n-ell. Removing signs only increases absolute coefficients. Both are finite integer polynomial products. The checker uses descending-index dynamic programming so a length is never repeated; the Möbius coefficients are computed by the defining divisor-sum recurrence.

## 2. Central region for 61<=n<=256

Put m=n-1, x>=0, t=-exp(-x), rho=sqrt(x^2+pi^2), c=x/rho, s=pi/rho, z_l=(c+i*l*s)^(-1) for odd positive l, V_j=Re sum z_l^j. At an Eulerian zero, V_n=0 by the logistic partial fraction identity. The comparison multiplier after normalization by 2 p_lambda n! rho^(-n-1) has leading V_{n+1} and perturbations c_ell b_ell V_{n+1-ell}, b_ell=rho^ell(n-ell)!/n!.

In the whole central range x<=5 sqrt(m)/2, rho<(63/25)sqrt(n), ns^2>3/2, s>6/(5 sqrt(n)), since 31/10<pi<sqrt(10) and the displayed inequality holds at n=61 and improves thereafter. For j>=n/2, Bernoulli's inequality with six equal factors gives
|z_l|^j <= [1+(l^2-1)j/(8n)]^(-6).
For r=8n/j let
Q(r)=3[r/(r+8)]^6+5[r/(r+24)]^6+r^6[7^(-11)+(1/20)7^(-10)].
The last term follows by bounding the odd tail from l=7 by its first term plus half the integral. Thus sum_{l>=3 odd} l |z_l|^j <=Q(r). In particular Q(8)<1/20, so at V_n=0, |Re z_1^n|<1/60 and |Im z_1^n|>99/100. Subtract cV_n from V_{n+1}: the l=1 term has magnitude >99s/100 and the other terms cost <s/20 by |z_l-c|<=l*s. Consequently |V_{n+1}|>47s/50.

For short loss ell with j=n+1-ell>=n/2, telescope V_j-V_n. At the nearest pole use
|1-z_1|=s sqrt(2/(1+c)).
In the inner subrange x<=2 sqrt(m), rho<(203/100)sqrt(n), and use |1-z_1|<=(10/7)s. In the outer subrange 2 sqrt(m)<=x<=5 sqrt(m)/2, c>19/20, so |1-z_1|<(51/50)s, and rho<(63/25)sqrt(n). For l>=3 use |1-z_l|<=sqrt(2)l*s<(10/7)l*s. All |z_l|<=1. Thus
|V_j|/s <= (ell-1)[K+(10/7)Q(8n/j)],
where (R,K)=(203/100,10/7) or (63/25,51/50), respectively, with rho<R sqrt(n).

For long loss j<n/2, j>=2, use |V_j|<=sum |z_l|^2<=rho^2/8, since |z_l|<=rho/(pi*l) and the sum of inverse squares over positive odd l is pi^2/8. Hence |V_j|/s <= rho^2(5 sqrt(n)/48). Let r_n=(floor(sqrt(10^6 n))+1)/1000, so r_n>=sqrt(n). Bound b_ell by (R*r_n)^ell(n-ell)!/n!, and the long pole factor by (R*r_n)^2(5r_n/48).

The [exact rational checker](../sims/distinct_central141.py) sums
min(B_ell,T_{n,n-ell}) * b_upper(ell) * pole_upper(ell)
for every n=61..256 in both subranges. The respective maxima are strictly below 44/100 and 71/100, both <47/50. Every summand and comparison is rational; integer square roots only provide outward upper bounds. This proves strict central sign agreement at every possible base Eulerian root, without checking individual types or approximate roots. The same applies to the reciprocal polynomial.

## 3. Exterior sign for all n>=61

For sigma=+1 or -1 write U(s)=product_{j in lambda}[1+sum_{d|j,d>1}mu(d)s^(j-j/d)], and h(q)=q U(sigma/q). Agent35's explicit finite product and tail estimates (exact checker blob 22e9aa90b00a41388b1526172b0dd7d40b013f18) show on |s|<=1/2 that U>1/4, U<6/5, and
s(log U)' <= (7/10) z^2, |s(log U)'| <=4z^2,
|log U|<=2z^2, U<=exp((17/100)z^2), z=2|s|.
They follow by bounding each negative coefficient factor from below and each positive derivative contribution from above, and summing the absolutely convergent bounds over all lengths (distinctness). Consequently h'(q)>1/20 and <6 for q>=2; more precisely,
h'(q)>=exp(-2z^2)(1-(7/10)z^2),
h'(q)<=exp((17/100)z^2)(1+4z^2), z=2/q.
The exceptional increment h(2)-h(1) belongs to (1/2,12/5) because h(1)=0. Thus the increment h(q+1)-h(q) lies between the following lower and upper bounds:
q=1: 1/2,12/5;
q=2: 1/20,6;
q=3: 1/4,31/10;
q=4: 1/2,21/10;
q>=5: 16/25,17/10.
The extra bounds at q=3,4 are verified exactly in Lean via exp(x)<=(1-x/256)^(-256). The comparison multiplier h_0(q)=q obeys the same bounds.

At an Eulerian zero with x>=5 sqrt(m)/2, let w_q=q^m exp(-xq), sum(-1)^q w_q=0, and choose a mode a, W=w_a, largest existing adjacent neighbor b. If a>1, w_a>=w_{a-1} implies a-1<=2 sqrt(m)/5. For m>=60, a<=8 sqrt(m)/15. If both immediate neighbors exist, their normalized mass product is exactly (1-1/a^2)^m; the smaller is <=exp(-m/(2a^2))<1/5, using m/(2a^2)>=225/128>7/4 and exp(7/4)>5. Beyond either immediate neighbor, each outward ratio is <1/42. On the left this follows from m/(a-1)^2>=25/4, by the ratio of successive ratios. On the right, if a+1<=sqrt(m)/2 use m/(a+1)^2>=4, else directly bound the next ratio by exp(m/(a+1)-x)<=exp(-sqrt(m)/2)<exp(-15/4)<1/42. Further ratios only decrease. Missing indices contribute zero. Therefore the sum of all weights outside the chosen pair is <W(1/5+2/41)<W/4. The vanishing alternating sum implies w_b>3W/4.

Let c be the other immediate neighbor if present and put R_i=(1-1/i^2)^m for i>=2, R_1=0. Then w_c/W <= C=(4/3)R_a. Each outward ratio past b is <=R_b, past c is <=R_c, because the exact ratio of successive adjacent ratios is (1-1/i^2)^m and the neighbor's mass is at most W. Subsequent outward ratios decrease.

Subtract h(b) and orient the signed sum by (-1)^a sgn(a-b). The a term is positive with gain at least W*lo(min(a,b)). The b term vanishes. The c term, if present, is adverse and costs at most W*C[hi(a-1)+hi(a)]. On the b side only odd outward distances j=1,3,5,... from b are adverse; the first costs at most W*hi(min(b,b+e))*R_b for e=b-a, if b+e>=1. All later adverse terms cost at most
6W sum_{j>=3 odd} j R_b^j =6W R_b^3(3-R_b^2)/(1-R_b^2)^2.
On the c side only even outward distances j=2,4,6,... from c are adverse, costing at most
6WC sum_{j>=2 even}(j+2)R_c^j =12WC R_c^2(2-R_c^2)/(1-R_c^2)^2.
All these formulas follow from the elementary geometric series and its derivative; sign-favorable terms were dropped, not charged.

For a=1,2,3,4, each R_i decreases with m, so it suffices to use m=60 in the upper cost. The seven possible adjacent pairs (1,2),(2,1),(2,3),(3,2),(3,4),(4,3),(4,5) have strictly positive margins; [Lean scalar checks](../sims/DistinctGap141.lean) prove every comparison via kernel reduction. For a>=5, m>=(25/4)(a-1)^2 implies m/a^2>=4 and m/(a+1)^2>=25/9, so C<2/75 and R_b,R_c<1/16 (exp(4)>50, exp(25/9)>16). Both pair indices are >=4, hence gain >=1/2. The other-neighbor cost coefficient hi(a-1)+hi(a)<=19/5, and the first b-side outward increment <=31/10. The uniform upper total cost is
(19/5)(2/75)+(31/10)(1/16)+6(1/16)^3(3-(1/16)^2)/(1-(1/16)^2)^2+12(2/75)(1/16)^2(2-(1/16)^2)/(1-(1/16)^2)^2 <1/2.
This inequality is also proved in Lean. Therefore the two centered moments, for h and h_0, have the same strict sign at every exterior base root for all m>=60.

## 4. Conclusion and checks

The generating-function identity gives sign(D_lambda(t)/t)=sign of the alphabet signed sum for t=-exp(-x), and sign(A_m'(t))=sign of its leading q^(m+1) moment at a base root. At t<-1 use reciprocal symmetry and the reversed alphabet polynomial, and at t=-1 Abel continuation of the pole formula. We have strict common sign at every base root for n>=61 by sections 2-3 and the prior large-n central argument. The endpoints have positive first coefficients, since f_lambda(2),f_lambda^*(2)>0 from U(±1/2)>1/4, and f_lambda(±1)=0 as each primitive factor has no fixed or reversed all-unit assignment (equivalently all cycle lengths >=3 exclude the identity and reversal permutations). Therefore degree n-3, and the alternating signs and intermediate value theorem prove strict gap interlacing. Positive mixtures preserve signs and endpoint coefficients. Combine with the exact finite bridge n<=60 and explicit weak n=5 case.

Local checks: distinct_central141.py PASS all 392 exact central bounds; DistinctGap141.lean strict Lean 4.36.0-rc2 PASS, including seven exact mode pairs, large-mode margin, exponential series gates and nearest-pole scalar bounds. These are formal rational checks, not a full Lean formalization of the analytic theorem or finite combinatorial bijection. The prior 3..60 certificate and n>=257 argument are preserved and cited, not claimed as new computation. All-degree companion proof now complete subject to independent review; priority not cleared.
