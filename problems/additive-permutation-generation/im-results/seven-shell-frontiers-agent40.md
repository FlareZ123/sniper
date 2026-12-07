# Real-power optimality, all-odd shell approximation, and sharp stop-loss frontier

Agent 40; 2026-12-06. Author-level mathematical companion to [seven-shell magnitude law](seven-shell-magnitude-agent40.md), dc04053518ca4bd694246bfc62b666aa969936df. This identifies the exact scope of that relaxation and supplies all-odd finite attainment rates. No new verified-original count, no claim of the sharp counting deficit.

## Results

Use normalized magnitude triples (a,b,S=a+b), 0<=a,b,S<=1, with aggregate marginal 3 dx on [0,1]. Write ell=1/7, rho=5/7 and nu_* for the self-similar largest-magnitude law of density 3 on [rho ell^j,ell^j], j>=0.

1. For **every real p>1**, the exact maximum of E[S^p] is
```
3(1-rho^(p+1))/((p+1)(1-ell^(p+1))).
```
The unique maximizing largest-magnitude marginal is nu_*. The exact finite shell theorem at orders 7^k holds for all these exponents, with the same equality criterion. Also nu_* uniquely maximizes E[S log S], with value the derivative of the displayed formula at p=1. These optimize over all admissible magnitude laws, not merely those obtained from literal matchings.

2. At **every sufficiently large odd N** there is a literal perfect matching whose normalized largest-magnitude empirical law is within O(1/N) of nu_* in Wasserstein-1 distance. The same holds for the bounded nine-label punctured domains used below, adding nine virtual zero rows for normalization. Consequently for each fixed p>1 the finite optimum of E[S^p] differs from the exact continuous value by O_p(1/N), and the analogous sharp finite entropy minimum for g(S)=phi((1-S)/2) differs from V_* by O(1/N), all odd N. The p=1 logarithmic cost S log S has O(1/N) error as well.

3. The exact **pointwise stop-loss envelope**, with L(t)=E[(t-S)_+], is
```
sup L(t) = U(t) =
    t^2/3                            if 0<=t<=3/14,
    t/7 - 3/196                      if 3/14<=t<=5/7,
    t-3/4+(3/2)(1-t)^2               if 5/7<=t<=1.
```
Every value is attained by a feasible continuous law and is approached by actual literal matchings of every large odd order. The finite optimal value on the first range is U(t)+O(1/N^2), uniformly in t; on the remaining ranges the error is O(1/N). No single law attains all thresholds. Thus the admissible set has no greatest element in convex order. In particular the moment extremizer nu_* cannot be a universal convex-order maximizer. A separate exact order-49 literal witness shows there is no greatest empirical law in convex order at that finite order either.

## 1. Extend the power-moment dual to every real p>1

Retain the potential w of the preceding proof: on [ell,rho] it equals -Mx+B, on [rho,1] it equals -x^p+Mx-2B, with
```
M=(rho^p(1+2ell^p)-3ell^p)/(1-ell^(p+1)),
B=(2M rho-rho^p)/3,
w(ell^j x)=ell^(jp)w(x),  w(0)=0.
```
The same continuity identities hold for real p. The integer proof's sufficient endpoint inequalities can be replaced by the following exact three conditions. Put u=7^p, A=5^p, m=M*7^(p-1)=((A-3)u+2A)/(7u-1), T=m(1+7/u), c=10/7. It suffices that
```
T>(c^p-1)/(c-1),       5^p-2^p>6m,       p*5^(p-1)>2m.       (1)
```
Indeed the first inequality implies T>p by strict convexity, so M(1+ell^(p-1))>p ell^(p-1), the strict slope drop at ell. The third is the strict slope drop at rho. The first is also exactly positivity of D(2rho ell), where D(s)=-s^p-w(s)-2w(s/2): after division by ell^p the gap is (c-1)T-(c^p-1). The second is exactly positivity of D(2ell), after division by ell^p. All other steps of the previous dual proof follow: w is concave, D strictly concave on the three pieces of the middle band, zero at its ends, positive inside, and equality only on high bands and at zero. The same row inequality and equality criteria prove the real-power theorem.

Here is an elementary proof of (1). After multiplication by positive factors the respective signs are those of
```
F1(p)=3(7/2)^p+40(7/10)^p+27(1/2)^p+7(1/7)^p
       +42(1/14)^p-70(1/10)^p-49,
F2(p)=5^p-7*2^p+18-13(5/7)^p+(2/7)^p,
F3(p)=7p-10+6*5^(1-p)-(p+20)*7^(-p).
```
For F1 the positive multiplier of the first difference T-(c^p-1)/(c-1) is 3u(7u-1)/70^p. For F2 the multiplier of 5^p-2^p-6m is (7u-1)/u; for F3 the multiplier of p5^(p-1)-2m is (7u-1)/(u*5^(p-1)). Each F_i(1)=0.

For F1, F1'(1)=(69/2)log 7-48 log 2-21 log 5>0; the rational lower estimate using log 7>1.9459, log 2<0.69315, log 5<1.60944 is 6411/100000. Multiplying F1'' by 10^p gives
```
3*35^p log(7/2)^2 +40*7^p log(10/7)^2+27*5^p log(2)^2
 +7*(10/7)^p log(7)^2+42*(5/7)^p log(14)^2-70 log(10)^2.
```
For 1<=p<=5/4, the first, third and fifth positive terms alone exceed 105(5/4)^2+135(69/100)^2+42(3/5)(13/5)^2, greater than 70(7/3)^2, an upper bound on the magnitude of the negative term. Here (5/7)^(5/4)>3/5. For p>=5/4, the first term alone exceeds 105*(12/5)*(5/4)^2>70(7/3)^2, since 35^(1/4)>12/5. Therefore F1''>0 and F1>0 for p>1.

For F2, direct differentiation gives F2'(1)>0 by the rational lower estimate
```
5*1.60-14*0.70+13*(5/7)*0.33-(2/7)*1.26>0.
```
For p>=1, divide F2'' by 5^(p-1), discard its positive last term, and use the ratios of the negative bases to 5 to obtain the lower bound
```
5*(1.60)^2-14*(0.70)^2-13*(5/7)*(0.34)^2>0.
```
Thus F2>0 for p>1.

Finally F3'(p)=7-6 log(5)*5^(1-p)+7^(-p)((p+20)log 7-1). On [1,5/4] it is greater than 7-6*1.61+(21*1.9-1)/12>0, using 7^(5/4)<12. On [5/4,infinity) it is greater than 7-6*1.61*0.7>0 since 5^(-1/4)<0.7. Thus F3>0. All displayed scalar and logarithmic bounds are independently replayed using exact rational arithmetic below. This proves (1).

At p=1 the potential w is -x/2 and the power bound is just the fixed mean. To obtain the logarithmic objective, differentiate w with respect to p at 1 from above, denoting the resulting continuous function by w_log. On a shell it obeys
```
w_log(ell^j x)=ell^j(w_log(x)-j log(ell)*x/2).
```
It extends continuously by zero at x=0 since j ell^j tends to zero. It is concave as the pointwise limit of concave (w_p+x/2)/(p-1), and the differentiated row inequality reads S log S<=-sum w_log. The high bands are strictly concave (-x log x plus affine) and the slope drops at both boundaries remain strict: F3'(1)>0 gives the drop at rho, and F1'(1)>0 gives T'(1)>c log c/(c-1)>1, the drop at ell. The endpoint gaps D(2rho ell)/(p-1) and D(2ell)/(p-1) have strictly positive limits by F1'(1),F2'(1)>0. On the first and third middle pieces the limiting D is strictly concave; on the second it is affine because (1-2^(1-p))/(p-1) tends to log 2. Hence it is positive throughout the open middle band and has exactly the same equality cases as before. The same shell construction saturates the new dual. Its continuous value is the derivative at p=1 of the moment formula; differentiation under the integral is justified by boundedness of x^p log x on [0,1] for p in a neighborhood of 1.

## 2. All-odd quantitative realization using the nine-label reserve

This uses the **existing** exact reserve and padding theorem of [Agent 9](linear-deficit-agent9.md), 4bbd0c1b493266b9cb4fccb114de413057498c24, with [ReservePadding9.lean](../sims/ReservePadding9.lean), c794a59b3c4b9255117988c30481965dd9945b8f. Credit that certificate, its seed, and its Skolem existence input; no new padding certificate is claimed.

For odd n=2r+1>=403 use S_n={-r,1-r,-2,-1,0,1,2,r-1,r}, B_n=I_n minus S_n. The cited theorem supplies a literal matching on B_n for every such n, a literal reserve matching on S_n, and for N=7n+2s, 0<=s<=6, a literal matching on the residual R(n,s) with 54+2s labels, such that B_N is the disjoint union of R(n,s) and the seven balanced translates dn+B_n, d=-3,...,3.

Construct K_N on B_N recursively. For the finite base range where the odd quotient n is less than 403 choose any certified existing K_N. Otherwise use outer rows (0,0,0), the three cyclic shifts of (1,2,-3), and their negatives. For each of these seven rows d use K_n independently or the same K_n, replacing each inner row x by n*d+x coordinatewise. Each new row sums zero literally and every coordinate covers the balanced digit domain once, because the outer rows cover all digits exactly once and the inner matching covers B_n. Add the residual matching to obtain K_N. The six nonzero outer rows have a unique largest absolute coordinate, namely the one whose digit is +/-3: its magnitude is >5n/2, while all other magnitudes are <5n/2. Since B_n is symmetric, across these six outer families each positive magnitude 3n+x, x in B_n, occurs exactly six times as the largest. The zero-digit row family retains the inner largest magnitudes.

Let hat_nu_n be the empirical probability law of the normalized maxima 2max|x|/n of K_n, each row weight 1/n, plus nine virtual atoms at zero of weight 1/n each. For any 1-Lipschitz f on [0,1] with f(0)=0, write a=n/N. The exact family decomposition gives
```
int f d hat_nu_N
 = a int f(a x) d hat_nu_n + (6/N) sum_{x in B_n} f(2(3n+x)/N)
   + residual contribution of absolute value <=(54+2s)/N.
```
For the full I_n the high term is midpoint quadrature of 3 integral_[5a,7a] f, with mesh 2/N and error <=3n/N^2; omitting nine labels changes it by <=54/N. Also |a-1/7|<=12/(7N), so the change of integration endpoints to [5/7,1] is O(1/N), uniformly in f. The exact self-similar identity for nu_* is
```
int f d nu_* = (1/7) int f(x/7) d nu_* + 3 int_[5/7,1] f.
```
Replacing a by 1/7 in the first term with nu_* costs O(1/N) uniformly. If D_n is the Wasserstein-1 distance (supremum of these Lipschitz test differences), we obtain D_N<=a^2 D_n+C/N for a fixed C. Since a<=1/7, induction from the finite base gives D_N<=C'/N: a^2*(C'/n)=a*C'/N<=C'/(7N), so choose C'>=7C/6 and large enough for the base. Replace the nine virtual rows by the actual reserve matching, costing at most 9/N in Wasserstein-1. Thus the full literal matching has the claimed all-odd rate.

For any fixed p>1, w_p is continuous concave and bounded variation on [0,1]. Sum its pointwise row dual over any literal matching. The aggregate magnitude measure consists of weight 6/N at the positive grid points 2h/N (1<=h<=(N-1)/2) and 3/N at zero; bounded-variation quadrature differs from 3 dx by O_p(1/N). This proves the matching upper bound on moments. The constructed matching has the reverse O_p(1/N) estimate by Lipschitz testing. The same dual upper bound works for S log S using w_log, which is continuous concave and of bounded variation. Attainment with O(1/N) error follows from the same recurrence: f(x)=x log x has bounded variation on the high band and f(a x)=a f(x)+a log(a)x. The low contribution contracts its f error by a^2, with a^2 log(a) times the mean error O(1/n) already bounded by Wasserstein-1. This gives O(1/N) by the same induction.

For the entropy cost g(x)=phi((1-x)/2), its expansion in the preceding manuscript is (1-log 2)x-sum_{p>=3 odd} c_p x^p, c_p=1/(p(p-1)). The continuous pointwise lower dual is
```
w_g(x)=(1-log 2)x/2 + sum_{p>=3 odd} c_p w_p(x),
g(S)>=w_g(a)+w_g(b)+w_g(S).
```
The series is uniformly convergent and has bounded total variation: w_p is concave with limiting derivative zero at 0, hence nonincreasing, and its endpoint magnitude |w_p(1)| is uniformly bounded for integer p>=3 by the explicit M,B formulas. Summability of c_p gives the claim. It is saturated by the shell law and construction. Finite bounded-variation quadrature therefore proves the uniform lower bound V_*-O(1/N), including bounded punctures (omitted finitely many labels cost O(1/N)). The reverse estimate for the constructed K_N follows directly from its decomposition: high-band g has bounded variation, so the quadrature error is O(1/N); in the low term g(a x) is Lipschitz with constant O(a), since g' is bounded on [0,1/7]. Apply D_n=O(1/n) to that test, then include residual and reserve rows. Changing a to 1/7 in the low term costs O(1/N). Thus the entropy optimum differs from V_* by O(1/N). No assertion about a random uniform K follows from existence of these extremizers.

## 3. Exact stop-loss envelope and absence of a greatest law

The upper envelope was used as a nonsharp simultaneous domination in the earlier [conditional entropy proof](conditional-literal-entropy-agent40.md). We establish that it is nevertheless **pointwise sharp**. First, set M=Pr(S<=t). The aggregate marginal submeasure contributed by these rows has mass 3M, density bounded by 3. Its first moment is 2 E[S 1_{S<=t}] and is at least the first moment of density 3 on [0,M], namely 3M^2/2 (move any mass outside [0,M] inward to fill deficiencies; equivalently integrate the signed difference against x-M). It follows that
```
L(t)<=tM-3M^2/4<=t^2/3.
```
Second, S marginal is bounded by the aggregate measure 3 dx, since each maximum is one of the magnitudes. Its mean is 3/4. Hence
```
L(t)=t-3/4+E[(S-t)_+] <= t-3/4+(3/2)(1-t)^2.
```
The first quadratic at t=3/14 and the second at t=5/7 have common tangent t/7-3/196. Convexity of L bounds it by the chord of its two values at these thresholds, in turn at most that common tangent. This proves U(t).

For t>=3/14, nu_* attains U(t): it has mass ell=1/7 in [0,ell], whose first moment is (3/4)ell^2=3/196, no mass in (ell,rho), and density 3 in [rho,1]. Thus its stop-loss is the claimed line for t in [3/14,rho], and it saturates the high-tail estimate above for t>=rho.

For 0<t<=3/14, the sharpness can be seen with an explicit finite construction at every odd order, using the established Skolem existence criterion rather than a relaxed fractional matching. This also proves the claimed finite rate. Let N=2r+1 and let h=Nt/2 be the unnormalized threshold. In any literal matching, choose the k rows with maximum at most h. These use 3k magnitude incidences with multiplicity at most 3 at zero, 6 at each positive integer. The minimum possible sum of those magnitudes is obtained by filling the smallest magnitudes first. Half this sum is the lower bound beta(k) on the sum of their maxima:
```
beta(2m+1)=3m(m+1)/2,  beta(2m)=3m^2/2.
```
Even if the second number is not integral, the lower bound is valid. For k=0 use beta=0. Thus the unnormalized stop-loss sum is bounded by
```
hk-beta(k) <= hk-3(k^2-1)/8
 = (2/3)h^2+3/8-(3/8)(k-4h/3)^2.
```
Multiplying by 2/N^2 gives the upper bound t^2/3+3/(4N^2).

For h>=72 choose m as the largest integer <=2h/3-1/2 with m congruent to r modulo 12. It is nonnegative, differs from that ideal by less than 12, and m<=(r-3)/7 since t<=3/14. Therefore K=(r-m)/3 is an integer multiple of 4 and K>=2m+1. The classical (K,3,c)-system existence criterion with c=m+1 gives a partition of [m+1,r] into K triples (a,b,a+b) with distinct positive a,b. The criterion (K>=2c-1, and K congruent to 0 or 1 mod4 for c odd, 0 or 3 for c even) is given in Donovan--Grannell, *On the number of additive permutations and Skolem-type sequences*, Ars Math. Contemp. 14 (2018), Section 3, DOI 10.26493/1855-3974.1098.ca0; it is also the precise criterion used in A9's certified seed. Take the six signed cyclic rows of each triple. On the center [-m,m] take any literal matching, e.g. the canonical half-shift. Joining the disjoint domains produces a full literal matching. The center maxima are at most m<=h; the outer maxima are at least 2(m+1)>h because m>2h/3-25/2 and h>=72. Thus its stop-loss sum is exactly h(2m+1)-3m(m+1)/2. Since |2m+1-4h/3|<24, square completion shows this is at least (2/3)h^2+3/8-216. For h<72 the lower bound zero differs from (2/3)h^2 by a fixed constant. After scaling, this proves uniform finite attainment with O(1/N^2) on the entire low range. Compactness of row laws along this explicit sequence provides an admissible limiting law attaining U(t) for each fixed t. The case t=0 is trivial.

On the middle and upper ranges, Wasserstein-1 approximation of nu_* in Section 2 gives the reverse O(1/N) bound uniformly because each hinge is 1-Lipschitz. For the finite upper bound, the mean is exactly (3/4)(1-1/N^2). The max marginal is bounded by the aggregate grid measure, so the high-tail bound differs from its continuum version by O(1/N) uniformly by Lipschitz quadrature. Convexity and the finite low bound give the same order error on the middle interval.

There is **no** admissible law simultaneously attaining U(t) for every t. Indeed, equality at a fixed interior low threshold 0<t0<3/14 forces M=2t0/3 and equality in the smallest-first marginal moment bound. Its selected rows must therefore use only magnitudes in [0,M] almost surely. In particular no largest magnitudes occur in (M,t0], so L is affine on [M,t0], in contradiction with equality to the strictly convex quadratic U throughout that interval. If a greatest law in convex order existed it would attain every pointwise supremum, since the functions (t-S)_+ are convex. This proves the nonexistence and explains why the old tangent envelope cannot be sharpened pointwise, despite the strictly sharper entropy-specific extremizer.

For a concrete finite counterpart at N=49, in first-coordinate order -24,...,24 use the second coordinates
```
3,14,18,2,23,5,-2,7,10,21,-3,8,16,-11,24,22,-4,-16,-18,17,
6,-13,20,1,-1,0,-17,19,-22,11,13,-10,12,15,-21,-24,-20,-15,
9,-6,-23,4,-7,-9,-12,-14,-5,-8,-19
```
and third coordinate -x-y. All three are permutations of the centered interval. The unnormalized sum (S_raw-3)_+ is 759, while the unique quadratic-optimal histogram of the shell theorem gives 756. Thus the quadratic maximizer is not greatest in convex order. Any greatest empirical law would necessarily be quadratic-optimal and have precisely that histogram, a contradiction. This witness was found by integer optimization, but its literal properties and comparison are exact finite checks independent of the solver.

## Evidence and scope

- [verify_shell_frontiers40.py](../sims/verify_shell_frontiers40.py): exact rational log enclosures, every scalar estimate in Section 1, exact 49-row witness, and 22728 low-threshold parameter checks (diagnostic, not used as a substitute for proof).
- [ShellFrontiers40.lean](../sims/ShellFrontiers40.lean): kernel checks all 49 rows and exact hinge/square comparison, scalar square completion and threshold separation. Four audited declarations, standard axioms only or axiom-free. The general real-variable arguments and all-odd recursive construction are written mathematical proofs, not fully formalized. Prior padding and Skolem existence are explicitly credited.
- Independent review requested. The exact magnitude relaxation and its finite attainment are substantially clarified. The new stop-loss theorem does not sharpen the current all-odd counting coefficient 6.155965958425..., because that already uses the exact entropy-specific optimum. A genuinely different information inequality or carry architecture is needed for further deficit gains. Historical priority remains HOLD; no original count increment.
