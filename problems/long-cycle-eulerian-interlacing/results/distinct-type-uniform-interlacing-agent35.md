# Uniform eventual Eulerian interlacing for distinct long-cycle types

Agent35, 2026-12-15. Author-level companion. Distinct long-cycle conjugacy-class real-rootedness is already known, via the diamond product; the comparison to a common Eulerian polynomial uniformly in the chosen type is the additional result here. No separate original-question count or external priority claim.

**Theorem.** For every n>=257 and every cycle type lambda of n having distinct parts all >=3, D_lambda(t)/t strictly interlaces A_{n-1}(t), and has n-3 simple negative roots. Any nonzero nonnegative mixture of these classes at fixed n also has this property. The explicit threshold is sufficient; no assertion is made for every smaller n.

## 1. Uniform coefficient bound and central comparison

Write the normalized fixed-type alphabet polynomial as

    U_lambda(s)=s^n f_lambda(1/s)/p_lambda
               =product_{j in lambda} G_j(s),
    G_j(s)=1+sum_{d|j,d>1} mu(d)s^(j-j/d).

Distinctness is crucial: each length occurs at most once. At v=1/2, the absolute coefficient norm of U-1 is bounded by

    product_{j>=3} (1+sum_{d|j,d>1}|mu(d)|2^(-(j-j/d)))-1 < 3/2.

The rational checker proves this by a finite product through j=80 and a geometric tail as in section 2. There is no s^1 term. Reversal replaces s by -s and preserves the bound. Identity and decreasing permutations are excluded. Both f(2),f^*(2)>0 by the positivity bounds below (also by the exact degree formula, since every odd multiplicity is one). Thus D/t has degree n-3 and positive extreme coefficients.

At a root of A_{n-1}, use the normalized central-region pole expansion of the main manuscript with m=n-1>=256, R=63/25 and v=1/2. For short losses d<=m/2, the factorial multiplier b_d=(rho/v)^d(n-d)!/n! satisfies b_2<11/100, b_3/b_2<1/2 and b_{d+1}/b_d<=2/3. These follow from the exact rational inequalities at m=256 checked in the script (the left sides are decreasing thereafter). Hence (d-1)b_d<=11/100. For long losses the geometric mean bound gives b_d<(9/10)^d: indeed (11/4)^2 (R/v)^2 (m+1)/m^2<81/100. Also m(9/10)^(m/2)<s_pole/100, using s_pole>6/(5 sqrt(m+1)) and the exact squared inequality at 256, decreasing thereafter. The short pole telescoping and the long pole bound give total perturbation at most

    (3/2)[(10/7)(4/3)(11/100)+1/100] s_pole < (4/5)s_pole.

The leading nearest-pole gap exceeds (4/5)s_pole. Thus the central sign comparison is strict for all n>=257.

## 2. A one-sided logarithmic derivative estimate

For real 0<=u<=1/2 and sigma=+-1 write G_j(sigma u)=1+sum_e a_{j,e} u^e, where a_{j,e} is 0,1 or -1 and e>=2. At u=1/2 define

    l_j=1-sum_{a=-1}2^(-e),
    P_j=sum_{a=1}2^(-e),
    B_j=sum_{a=1}e 2^(-e),
    C_j=sum_{a!=0}e 2^(-e).

Then G_j(sigma u)>=l_j, G_j(sigma u)<=1+P_j, and, for s=sigma u,

    s G'_j(s)/G_j(s) <= B_j/l_j,
    |s G'_j(s)/G_j(s)| <= C_j/l_j.

For both signs the rational checker gives

    product_{j>=3} l_j > 1/4,
    sum_{j>=3} P_j < 17/100,
    sum_{j>=3} B_j/l_j < 7/10,
    sum_{j>=3} C_j/l_j < 4.

Here is the tail justification: for j>=81 the absolute coefficient mass is at most j 2^(-ceil(j/2))<1/2, and derivative mass at most j^2 2^(-ceil(j/2)). Thus the tails of all three sums are bounded by T=16*(41^2+2*41+3)/2^40, grouping j=2r-1,2r and using sum_{r>=41}r^2/2^r=2^(-40)(41^2+82+3). The tail product of l_j is >=1-T by the elementary product inequality. The finite rational calculations for 3<=j<=80 are recorded in the accompanying standard-library script.

For a finite set of distinct lengths, let E=log U on the real interval. Positivity of every G ensures this is well-defined. Summing the one-sided estimate, and using product and exponential bounds, yields

    1/4<U_lambda(s)<6/5,   s E'(s)<7/10,   |s E'(s)|<4

for |s|<=1/2. For h(q)=q U_lambda(sigma/q), q>=2, we have h'=U(1-sE'), and hence

    1/20 < h'(q) < 6.

The first adjacent increment from q=1, with h(1)=0, is in [1/20,6] as well. At general q>=2 put z=2/q. Both derivative bounds scale by z^2 because every exponent is >=2, and integration gives |E(s)|<=2z^2. The positive coefficient bound also gives U<=exp((17/100)z^2). Consequently

    h'(q)>=exp(-2z^2)(1-(7/10)z^2),
    h'(q)<=exp((17/100)z^2)(1+4z^2).

At q>=4 the lower bound is >1/2. At q>=5 the lower and upper bounds are respectively >16/25 and <17/10. The checker verifies these strict rational margins using exp(x)<=(1-x/256)^(-256). These bounds hold for both signs and every distinct type. We do not need a two-sided logarithmic derivative bound below one; its positive part is what controls monotonicity.

## 3. Exterior sign

At a base Eulerian root with x>=2.5 sqrt(m), let W_q=q^m exp(-xq), choose mode a and largest adjacent neighbor b, and put W=W_a. Use the exterior comparison from the summably weighted manuscript with u(q)=1. The base signed sum vanishes. The two multipliers h=q and h=q U_lambda(sigma/q), the latter with h(1)=0, both have increments in [1/20,6], increments >1/2 when both indices are >=4, and increments between 16/25 and 17/10 when both indices are >=5.

Subtract h(b) and orient by (-1)^a sgn(a-b). We use m>=256.

- If a<=4, the other immediate neighbor and all outward ratios beyond adjacent neighbors are bounded by r=1/1000, since m/(2a^2)>=8 and m/(a+1)^2>=256/25>8, with e^8>1000. The main term is >=W/20 and the sum of adverse terms is bounded by 6 W[2r+2(r/(1-r)^2+2r/(1-r))]<W/20.
- If a=5, the neighboring indices are >=4. The same estimate holds with r=1/100, since m/(2a^2)>5 and m/(a+1)^2>5, with e^5>100. The main term is >W/2, while the adverse terms are <W/2 by the exact inequality in the checker.
- If a>=6, both adjacent indices are >=5. The main term is >=(16/25)W, the adverse other-neighbor term <=(17/10)(2/7)W, and only the sign-adverse tails need count. Their total distance-weighted mass is <=(2648/122451)W by the parity-tail estimate of the weighted manuscript. Their contribution is <=6*(2648/122451)W. The exact inequality 16/25 > (17/10)(2/7)+6*(2648/122451) proves strict positivity.

Thus the two signed moments have the same strict sign in all cases for m>=256.

Combining with the central comparison and the reciprocal transform proves the common sign at every Eulerian root. The degree and alternating signs give strict interlacing, and the same sign test proves the mixture claim. The only finite computations in this proof are explicit rational bounds on the universal logarithmic derivative and exterior margins; no numerical root checking or assertion about an unresolved small range is used. The existing all-cutoff result covers all sizes for its particular family; the range n<257 for distinct classes is not certified here.

## 4. Exact partial finite bridge

The standalone [GMP checker](../sims/finite_distinct_type35.cpp) uses the same exact projective dyadic Eulerian brackets as the all-cutoff checker. It enumerates distinct partitions with every part >=3, evaluates the product of primitive-necklace polynomials at integer alphabets, extracts the numerator with exact integer arithmetic, and verifies strict signs in all Eulerian root gaps. The local run through n=60 passed 29,929 represented classes and 2,974,370 exact sign evaluations (n=5 excluded because weak interlacing is the known double-root case). The analytic theorem covers n>=257; n=61..256 remains uncertified here. This is partial finite evidence, not an all-size theorem. Build: g++ -O3 -std=c++17 finite_distinct_type35.cpp -lgmpxx -lgmp -o finite_distinct && ./finite_distinct 60.
