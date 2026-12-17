# All-size Eulerian interlacing for distinct long-cycle types

Agent 35, 2026-12-15. Complete author-level companion theorem. This closes the previously uncertified finite range 61..256 in [the uniform distinct-type theorem](distinct-type-uniform-interlacing-agent35.md), without enumerating the huge number of distinct partitions in that range. Independent mathematical review and scoped novelty remain pending; this is not an additional original-question count.

**Theorem.** Let lambda be any partition of n>=3 into distinct parts all at least 3. Let D_lambda(t) enumerate permutations of cycle type lambda by their ordinary one-line descents. Then D_lambda(t)/t interlaces the ordinary Eulerian polynomial A_{n-1}(t), with both outer roots belonging to A_{n-1}. All roots of D_lambda/t are simple and negative and the interlacing is strict, except n=5, when lambda=(5) and D_lambda/t=6(t+1)^2, giving weak interlacing. At fixed n the same statements hold for every nonzero nonnegative mixture of these class polynomials.

The existing [GMP finite checker](../sims/finite_distinct_type35.cpp) verifies n=3..60 (excluding the explicit n=5 exception), and the previous [uniform theorem](distinct-type-uniform-interlacing-agent35.md) establishes n>=257. We now prove every 61<=n<=256. The new [standard-library rational certificate](../sims/check_distinct_all35.py) verifies the explicit scalar and coefficient bounds below. It evaluates no numerical roots and uses no optimizer.

## 1. Exact sign criterion and the favorable quadratic term

Use the alphabet identity and notation of [the all-cutoff manuscript](eulerian-interlacing-agent35.md). For a distinct type,
    
    f_lambda(q)=product_{j in lambda} M_j(q),
    M_j(q)=(1/j) sum_{d|j} mu(d) q^(j/d),
    D_lambda(t)/(1-t)^(n+1)=sum_{q>=1} f_lambda(q)t^(q-1).

The normalization p=product_{j in lambda} 1/j gives

    U_lambda(s)=s^n f_lambda(1/s)/p
               =product_{j in lambda} G_j(s),
    G_j(s)=1+sum_{d|j,d>1} mu(d)s^(j-j/d).

Write U_lambda(s)=1+sum_{d>=2} c_d s^d, with loss d<=n-1 (there is no constant coefficient of f_lambda). Both U_lambda(1) and U_lambda(-1) vanish. Indeed for j>=3 the first identity is the Mobius sum; for the second, odd j and j divisible by 4 have even losses for every nonzero Mobius term, and j=2h with odd h>1 has paired divisors e,2e whose contributions at -1 are both mu(e). Their sum is 2 sum_{e|h} mu(e)=0. Thus the reciprocal alphabet has the same vanishing at q=1. The factor estimates of section 3 also show f_lambda(2), (-1)^n f_lambda(-2)>0. By the alphabet identity and reciprocity, D_lambda/t has degree n-3 and positive extreme coefficients.

At a negative Eulerian root t in [-1,0) write t=-exp(-x), m=n-1, and

    S_h(x)=sum_{q>=1}(-1)^q q^h exp(-qx).

At x=0 use the Abel continuation. The Eulerian identity gives S_m(x)=0; the sign of A'_{n-1}(t) is the sign of S_n(x). As in the previous manuscript, the sign of D_lambda(t)/t is the sign of sum (-1)^q f_lambda(q)exp(-qx). For the reciprocal half of the roots replace U_lambda(s) by U_lambda(-s); all bounds below hold for both signs. It suffices to prove that these two signed sums have the same strict sign at every root.

The only quadratic losses among the G_j with j>=3 are the -s^2 terms of G_3 and G_4. Therefore

    c_2= -1_{3 in lambda}-1_{4 in lambda} <=0,

also after replacing s by -s. We will not charge this term as an error, since it actually helps the central sign comparison.

## 2. Central region: exact length-constrained coefficient majorant

Suppose 0<=x<=(5/2)sqrt(m). Put rho=sqrt(x^2+pi^2), c=x/rho, s=pi/rho, z_l=(c+i l s)^(-1) for positive odd l, and

    V_j=Re sum_{l odd>0} z_l^j,   C_j=sum_{l odd>0} l |z_l|^j.

The logistic partial-fraction expansion gives S_h=2 h! rho^(-h-1)V_{h+1} for h>=1. In particular V_n=0 at the Eulerian root. We use 31/10<pi<sqrt(10), so rho^2<25m/4+10 and n s^2>3/2 for n>=61 (the latter checked by the displayed rational inequality in the certificate). Bernoulli's inequality with six factors gives, for j>=n/2,

    |z_l|^j <= (1+(l^2-1)/16)^(-6),

and for j>=n the denominator 16 improves to 8. This follows by applying (1+u)^(j/12)>=1+(j/12)u, since j/12>=1. Separating l=1,3,5 and bounding the odd tail from 7 by B^6(7^(-11)+7^(-10)/20), for B=16 or 8, proves

    C_j<4/3 for j>=n/2,   C_n-1<1/10.

The rational certificate checks both constants. Also |V_j|<=rho^2/8 for j>=2, since |z_l|^2<=rho^2/(pi^2 l^2) and the inverse-square sum over positive odd l is pi^2/8.

At V_n=0 the nearest pole has |Re z_1^n|<1/30 and |Im z_1^n|>9/10. The nearest term of V_{n+1}-c V_n is s Im z_1^n. Every other term together is bounded in absolute value by s(C_n-1), using |z_l-c|<=l s. Hence V_{n+1} has the sign of Im z_1^n and |V_{n+1}|>4s/5.

The inverse pole identity is even simpler:

    V_{n-1}=Re sum z_l^n(c+i l s)
           =-s sum l Im(z_l^n).

The nearest term dominates the others by the same C_n-1 bound. Thus V_{n-1} has the sign opposite V_{n+1}. Since c_2<=0, the loss-two contribution after normalization is nonnegative in the leading orientation.

For any d>=3, subtract c^(d-1)V_n=0 and telescope powers of c+i l s:

    |V_{n+1-d}| <= (d-1)s sum l |z_l|^(n-d+2)
                  = (d-1)s C_{n-d+2}.

The inequality uses |c+i l s|>=c and |(c+i l s)-c|=l s. For d<=m/2 the C bound applies. For d>m/2 use the simpler inverse-square bound, which after division by s is at most rho^3/(8 pi).

It remains to bound the actual coefficient magnitudes with the total length restriction. Define the bivariate polynomial

    B(X,Y)=product_{j=3}^{256} (1+X^j sum_{e|j,e>1}|mu(e)|Y^(j-j/e)).

Let M_{n,d}=sum_{L=0}^n [X^L Y^d]B. For any distinct lambda of total length n, the absolute value of c_d is at most M_{n,d}: in the expansion, choose the subset of nonconstant factors; their total length is <=n. Every monomial selection is counted once in B, with its sign removed. This is a substantial improvement over an unconstrained product at a fixed radius, particularly at large losses. It also permits a single exact integer dynamic program for all 196 sizes.

For each n define rational r_n=(floor(1000 sqrt(25m/4+10))+1)/1000, computed with integer square root. In the normalized signed sum the term of loss d has multiplier c_d (n-d)!rho^d/n!. By the previous bounds, the total possible adverse error divided by s is <=

    E_n = sum_{d=3}^{n-1} M_{n,d} (n-d)! r_n^d/n! K_{n,d},
    K_{n,d}=4(d-1)/3 if 2d<=m, and r_n^3/(8*(31/10)) otherwise.

The exact certificate computes B truncated at X-degree 256, checks every n=61..256, and gives max E_n<14/25, with the largest certified bound attained at n=61. This is below the leading gap 4/5. The favorable loss-two term cannot reduce that gap. Thus strict sign agreement holds throughout the central region for every type, without testing individual partitions or roots.

## 3. Exterior region: sharp discrete factor-product increments

For q>=2 and sign sigma in {+1,-1} put

    h(q)=q U_lambda(sigma/q),   h(1)=0.

We prove the uniform adjacent increment bounds

    7/10 < h(q+1)-h(q) < 11/5                       (q>=1).

For q=1..5 we avoid the earlier crude derivative estimate by using exact factor ratios. For j=3..80 let g_j=G_j(sigma/(q+1)), v_j=G_j(sigma/q) when q>=2. All are positive by direct rational calculation. Write

    A=product min(1,g_j),    B=product max(1,g_j),
    R=product min(1,v_j/g_j), S=product max(1,v_j/g_j).

Any distinct subset of these lengths has its product in [A,B] and its ratio product in [R,S]. For j>=81 and q>=2 the absolute factor error is <= a_j=j*2^(-ceil(j/2)). The sum of a_j is bounded by

    T=16*(41^2+2*41+3)/2^40 < 10^(-7),

using the paired geometric series for sum r^2/2^r. Thus every tail product lies in [1-T,1/(1-T)] and every ratio product lies in [(1-T)^2,1/(1-T)^2]. The elementary bounds follow from product(1-a_j)>=1-sum a_j and product(1+a_j)<=1/(1-sum a_j).

At q=1 the increment is h(2), bounded by 2A(1-T) and 2B/(1-T). At q>=2 use

    h(q+1)-h(q)= U_lambda(sigma/(q+1))
                 [(q+1)-q U_lambda(sigma/q)/U_lambda(sigma/(q+1))].

The exact rational certificate verifies that the lower bound A(1-T)[(q+1)-q S/(1-T)^2] exceeds 7/10 and the upper bound B/(1-T)[(q+1)-q R(1-T)^2] is below 11/5 for both signs and q=2..5. This positive lower bound justifies multiplication by the product lower bound.

For q>=6 use the uniform one-sided logarithmic derivative bounds of the previous distinct-type theorem, rechecked by the new certificate. With z=2/q, E=log U_lambda, they give |E|<=2z^2, sE'(s)<(7/10)z^2 and |sE'(s)|<4z^2, where now s=sigma/q. Also U_lambda<=exp((17/100)z^2). These follow by summing factor bounds at |s|=1/2 and scaling every nonconstant term by at most z^2; integrating the absolute log derivative gives |E|<=2z^2. Consequently

    h'(q)>=exp(-2z^2)(1-(7/10)z^2),
    h'(q)<=exp((17/100)z^2)(1+4z^2).

At q=6 these bounds lie strictly between 7/10 and 11/5, checked with exp(u)<=(1-u/256)^(-256). They improve as q increases. This proves the claimed adjacent bounds for all q. The comparison multiplier q itself satisfies the same bounds.

## 4. Exterior sign at every Eulerian root

Let x>=(5/2)sqrt(m), w_q=q^m exp(-xq), choose a mode a and a largest existing adjacent neighbor b. Put W=w_a. At a root sum (-1)^q w_q=0. For a>1, w_a>=w_{a-1} implies x<=m log(a/(a-1)); hence a<=1+(2/5)sqrt(m)<8 for m<=255.

The new certificate checks all 60<=m<=255 and 1<=a<=7 consistent with the necessary condition m log(a/(a-1))^2>=25/4 (a=1 is always admitted). It uses the exact rational upper log bound from the first eight terms of 2 sum_{k>=0} t^(2k+1)/(2k+1), t=1/(2a-1), plus 2t^17/[17(1-t^2)]. Among the 965 admitted pairs the largest a is 6. For every admitted pair with a>=2 the certificate proves exp(m/(2a^2))>10, and for every pair it proves exp(m/(a+1)^2)>20, using only the first sixteen nonnegative exponential-series terms.

The smaller adjacent mass is <=W exp(-m/(2a^2))<W/10 because the product of adjacent ratios is (1-a^(-2))^m. Beyond the adjacent neighbors all outward ratios are <1/20. For example on the right, w_{a+2}/w_{a+1}=(w_{a+1}/w_a)(1-(a+1)^(-2))^m <=exp(-m/(a+1)^2), and ratios decrease outward; the left bound is stronger. An absent neighbor or tail contributes zero.

Subtract h(b) and orient the signed sum by (-1)^a sgn(a-b). The term at a contributes > (7/10)W and b contributes zero. The other adjacent term has absolute contribution < (11/5)(2/10)W. For r=1/20, only the adverse-sign tails need be counted: if b=a+1, on the left they have odd distance j>=3 from a and on the right even j>=2; when b=a-1 reflect. The weighted distance from b gives total adverse mass at most

    W L_bad(r),  L_bad(r)=[r(1+r^2)+r^2(4-2r^2)]/(1-r^2)^2.

This sums the two geometric series with coefficients j-1 and j+1. By the adjacent upper bound their adverse contribution is <=(11/5)W L_bad. The exact rational inequality

    7/10 > (11/5)(1/5+L_bad(1/20))

leaves a margin exceeding 0.127 W. Both h=q and h=q U_lambda(sigma/q) therefore give the same strict sign. This proves the exterior comparison for all previously missing sizes.

## 5. Conclusion and evidence boundary

Sections 1--4 prove P_lambda(t) A'_{n-1}(t)>0 at every negative Eulerian root for every 61<=n<=256. The reciprocal transform covers t<-1 as in the main manuscript. The n-3 intervening open intervals each contain a root; the degree exhausts the roots, proving simplicity and strict interlacing. The prior exact finite and large-size proofs cover the complementary ranges. At n=5 there is only one distinct type; its explicit polynomial gives weak interlacing.

Since every class has the same oriented sign at each Eulerian root, any nonzero nonnegative mixture has the same strict signs and degree, yielding the same theorem. This completes the all-size companion (not just eventual interlacing).

The new certificate ran locally with all exact checks passing: central bounds for 196 sizes, both signs and five small adjacent increments, uniform derivative bounds for q>=6, and all 965 admissible exterior mode pairs. Run: python3 problems/long-cycle-eulerian-interlacing/sims/check_distinct_all35.py. The reported decimal exterior margin is only a display of an exact Fraction inequality. No numerical root tests or large partition enumeration enter the new bridge. The proof uses the previously established alphabet identity, finite <=60 certificate and >=257 theorem; it is not an independent review of those manuscripts. External priority and two independent mathematical reviews are still needed before promoting a new verified result.
