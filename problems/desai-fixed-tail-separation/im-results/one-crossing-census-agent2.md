# Universal one-crossing theorem and exact bounded-tail root exclusion

Agent 2, 2026-12-10, #4107. Author-level mathematical companion, independent review and external priority pending; no additional original count.

## Statements

Let W be any nonzero polynomial with nonnegative real coefficients, no constant term, and either even or odd parity. For integer e>=2, define for real L>=0

    D(L)=int_{-1}^1 W(y) (u^2 v)^L u^(e+4)
                         (1-t-2t^2-t^e-t^(e+3)) dy,
    u=(1+y)/2, v=1-u, t=v/u.

The integrand at endpoints is understood by its continuous polynomial prefactor after clearing the displayed powers of t. In the A26 odd near-triple family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4,

take W=y prod F_l, l in the common tail rho, F_l=u^l+(-1)^(l+1)v^l. The [weighted beta equation](weighted-residual-triples-agent71.md), blob 74454c2a687606f57956d862b635eae96d82865e, is precisely D(L)=0 at admissible integer L. Its required parity is L congruent mod 2 to the number of even common lengths.

**Theorem A (universal uniqueness and strict crossing).** D has at most one zero on L>=0. If L0 is such a zero, D(L)>0 for 0<=L<L0, D(L)<0 for L>L0, and D'(L0)<0 when L0>0. This needs no common-mass, support, or degree bound. It is not merely Descartes sign-change testing of a polynomial in L.

**Theorem B (effective uniform infinite-offset certificate).** For every common tail of mass C<=60, no odd near-triple collision is possible at any even e>=76. The original forward-band cutoff e>=290 is proved in Section 4; the stronger reverse-band cutoff is proved in [consecutive reverse-beta band](reverse-band-agent2.md), blob b6f80ae7898e1c224682408ec4d5945436ba6a6b. No tail-by-tail Cauchy constants are needed.

**Theorem C (complete all-offset bounded-mass theorem).** The executed census excludes all 966,467 common multisets of mass C<=60, treating every even offset below 290 for C<=51 and every even offset below 76 for 52<=C<=60, with no bound on L. Combined with Theorem B, this proves complete odd one-moment separation for the residual-triple vs residual-triple class with C<=60. The extended code supports C<=80, but unexecuted ranges are not claimed.

## 1. Push forward through the common saddle

Change variables to x=u in [0,1]. Write s=x^2(1-x). The bracket after multiplication by x^(e+4) factors as

    Q_e(x)=x^(e+2)(3x-2)
            -x(1-x)^e (x^3+(1-x)^3).

Indeed x^2-x(1-x)-2(1-x)^2=3x-2. The variable s is increasing on x in (0,2/3) and decreasing on (2/3,1), with maximum 4/27. For each 0<s<4/27 denote the two positive inverse branches by a<b. Set r=a/b. The relation a^2(1-a)=b^2(1-b) gives

    0<r<1, d=1+r+r^2,
    a=r(1+r)/d, b=(1+r)/d,
    1-a=1/d, 1-b=r^2/d,
    2-3a=(1-r)(2+r)/d,
    3b-2=(1-r)(1+2r)/d.

As r increases from zero to one, a increases from zero to 2/3, b decreases from one to 2/3, and s increases from zero to 4/27. Put W_a=W(2a-1), W_b=W(2b-1). The latter is positive. Since ds/dx=x(2-3x), the pushed-forward integral is

    D(L)=2 int_0^(4/27) s^L W_b b^(e+1) F(r(s)) ds,
    F(r)=1-T_b(r)-(W_a/W_b)(r^(e+1)+T_a(r)),

where

    t_b=r^2/(1+r),
    T_b=t_b^e (1-t_b+t_b^2)/(1-2t_b),
    T_a=H_a/(1+r)^e,
    H_a=(1-r+2r^3+r^4)/((1-r)(2+r)(1+r)).

These formulas follow by adding the two contributions Q_e(a)/[a(2-3a)] and Q_e(b)/[b(3b-2)] with the weights. The first term of Q_e cancels the Jacobian on each branch; the second uses x^3+(1-x)^3. For the lower branch, (r(1+r))^3+1=d(1-r+2r^3+r^4). For the upper branch, (1+r)^3+r^6=d(1+2r-r^3+r^4). All expressions are real and positive except for the allowed sign of W_a and the resulting F.

## 2. Exactly one sign change of F

Let r0=(sqrt(5)-1)/2, so a=1/2 at r=r0; 3/5<r0<5/8. Since a+b>=1, |2a-1|<=2b-1. Nonnegative coefficients give |W_a|<=W_b throughout, and W_a=0 at r0. For r>=r0, W_a/W_b is nonnegative and strictly increasing: its numerator increases (strictly positive derivative away from zero), and denominator decreases, with W positive at positive arguments.

First consider 0<r<=r0. We have t_b<=25/104<1/4, so T_b<=1/8 for e>=2. Also r^(e+1)<1/4. The useful partial fraction identity is

    H_a=1/(2(1-r))-r-1/(r+2)+1/(2(r+1))
        <=1/(2(1-r))-r.

The last expression is at most (1+r)^2/2 on 0<=r<=5/8: clearing the positive denominator gives r(3-3r-r^2)>=0. Thus T_a<=1/2. With |W_a/W_b|<=1, F>=1-1/8-1/4-1/2=1/8>0.

Next consider r0<=r<1. The function t_b is strictly increasing from a positive value to 1/2. The derivative of (1-t+t^2)/(1-2t) is (1+2t-2t^2)/(1-2t)^2>0, so T_b strictly increases to infinity. We claim V=r^(e+1)+T_a also strictly increases. Write H_a=1/[2(1-r)]+f(r), where

    f=-r-1/(r+2)+1/[2(r+1)] < -r,
    f'=-1+1/(r+2)^2-1/[2(r+1)^2] > -3/2.

For r>=r0>3/5 this implies H_a'-H_a/(1-r)=f'-f/(1-r)>0, and H_a'>0. After multiplication by (1+r)^e,

    V' (1+r)^e=(e+1)[r(1+r)]^e+H_a'-e H_a/(1+r).

For r<=3/4, H_a/(1+r)<1/[2(1-r^2)]-r/(1+r)<=8/7-3/8=43/56<1, whereas r(1+r)>=1. Hence the derivative is positive. For r>=3/4 and e<=(1+r)/(1-r), H_a'>e H_a/(1+r), again enough. Otherwise H_a/(1+r)<e/[2(1+r)^2]<=8e/49, but [r(1+r)]^e>=(21/16)^e>=1+5e/16>8e/49 by Bernoulli's inequality. This proves V'>0 in every case.

Consequently T_b+(W_a/W_b)V is strictly increasing on [r0,1), from a value less than one to infinity. There is exactly one r* in (r0,1) with F(r*)=0. F is positive below r*, negative above it. This conclusion includes both parities of W.

## 3. Variation diminishing in the real length

The pushed-forward kernel is integrable: the original polynomial prefactor is continuous, and the change of variables introduces only the usual integrable inverse-square-root singularity at the maximum of s. Its sign changes exactly once, from positive on (0,s*) to negative on (s*,4/27), where s*=s(r*).

If D(L0)=0, write the integral at L>L0 after subtracting the zero integral times s*^(L-L0). On each sign interval,

    (s^(L-L0)-s*^(L-L0)) s^L0 W_b b^(e+1) F(r(s)) < 0.

Both intervals have positive length, so D(L)<0 strictly. For L<L0, the inequalities reverse, giving D(L)>0 strictly. Differentiating at L0>0 and subtracting log(s*) times the zero integral gives the same strict negative sign for D'(L0). Dominated differentiation is valid since log(s) s^L0 is bounded near zero and the kernel is integrable. This establishes Theorem A.

Moreover D(L)<0 for sufficiently large L, because the negative kernel has nonzero mass on a fixed closed interval strictly above s*, whereas the positive part is bounded by s*^L times its finite integral. The proof does not assert that every tail has a real root in the admissible range.

For the collision equation, take W=y prod F_l, a nonzero polynomial with nonnegative coefficients and W(0)=0. Its parity is (-1)^(1+# even common cycles). The residual sign is (-1)^(L+1), giving the stated L parity. The full-beta normalization is justified only at matching parity, but the real extension D(L) uses fixed W and is well-defined for all real L>=0. The uniqueness of its zero permits an exact sign certificate at two consecutive admissible integers, or one negative sign at the first admissible integer, regardless of the signs at intervening inadmissible parities.

## 4. Original forward-band uniform high-offset bound (superseded by the reverse band)

Let C<=Cmax, c=|rho|, H=C-c, P=prod common lengths. The A71 weighted recurrence at a collision gives

    A*/(2(L+1)+A*) < R_e+R_(e+3), A*=e+3+C/2,
    L>(e+3)(5/3)^e/10,
    R_j<=2^(-j) exp(j(j+1)/(2L)).

For e>=20 and j=e,e+3, the exponent is at most 5(e+4)(3/5)^e<=120(3/5)^20<1/100. Since exp(1/100)<=1/(1-1/100)<51/50, R_e+R_(e+3)<(6/5)2^(-e). Rearranging gives L+1>A*[(5/12)2^e-1/2]>(2/5)A*2^e. Therefore throughout any band 3J<=e-2,

    q_j=n-2j>=3(L+1)> e 2^e.

The product gate in the preceding manuscript implies

    (e 2^e)^k < J! P Lambda_B lcm_{j in S} K_j,
    S={0<=j<=J:3 does not divide n-2j}, k=|S|,
    B=max(e+C+2c+6+4J,2e+2H).

Use P<=3^ceil(Cmax/3), since l<=3^(l/3) for all l>=2 (verify l=2,3,4 then induction by three using l+3<=3l). Also B<=max(e+2Cmax+6+4J,2e+2Cmax). To improve the earlier diagonal height, when e>=20, 2e>=Cmax+3 and 3J<=e-2, the arguments b,b+1,b+2 are negative, while b+e,b+e+3 are nonnegative. For either residual triple the sum of absolute arguments is at most e+2-b<=(4e+H+9)/3. For x rational and s>=0,

    |binom(x,2s+1)| <= |x| binom(ceil(|x|)+2s,2s).

Use this for the three residual factors, and [Z^u] Q_l/l<=binom(l-1,2u) for the common ones. Vandermonde and rounding each argument up give

    K_j <= 3^(3j+3) D_j * 2(e+Cmax+6)^3 binom(m_j,2j),
    m_j=ceil((4e+4Cmax+9)/3)+3+6j.

The factor 2 accounts for both residual triples, and every residual |x|<=e+Cmax+6. This is a uniform upper bound, not an assumption about the coefficient signs (strict positivity comes from the earlier theorem).

For any fixed e and each of the three possible residue classes of n modulo 3, compute the RHS with exact Lambda_B and replace lcm K_j by product of their upper bounds. If the result is below (e 2^e)^k, that residue is excluded. The code checks all 159 such middle-range residue cases at Cmax=60, e=290,292,...,394, choosing J<=30, max needed J=11.

For the infinite range we use the elementary inequality Lambda_B<=4^B for every positive integer B. For even B=2m, Lambda_(2m) divides Lambda_m binom(2m,m): each new prime-power layer p^a in (m,2m] contributes one to the binomial valuation. For odd B=2m+1, the analogous bound uses Lambda_(m+1) binom(2m+1,m); the two equal central coefficients imply binom(2m+1,m)<=2^(2m). Induction (starting at 1,2) proves the stated inequality. Set B'=2e+2Cmax+6+4J and replace Lambda_B by 4^B'. For fixed J and S, as e increases by two the ratio of upper bounds is at most

    2^8 ((e+Cmax+8)/(e+Cmax+6))^(3k)
       prod_{j in S} ((m_j-2j+4)/(m_j-2j+1))^(2j).

Indeed B' increases by four, and m_j increases by at most three. This ratio bound decreases with e, while the ratio of lower bounds (e 2^e)^k is at least 2^(2k). At e=396, Cmax=60, J=14 the exact upper/lower inequality and this ratio check both pass for all three residues. Induction excludes all even e>=396. This completes Theorem B. Reproduce with python3 ../sims/check_one_crossing_cutoff_agent2.py --mass 60 --cutoff 290 --infinite 396 --band 14.

## 5. Exact, efficient integer root certificates

The full beta normalization from the preceding manuscript supplies an exact sign expression at each integer L (even if its parity is inadmissible, the real D(L) extension is valid). With D0=e+4+C, R=e+3+C, let a_r be coefficients of

    (1-z-2z^2-z^e-z^(e+3)) prod_l (1+sigma_l z^l).

Then sign D(L) is the sign of

    sum_{r=0}^R a_r (L+D0-2r) T_r,
    T_r=prod_{i=1}^r (L+i)/(2L+D0-i+1).

All denominators are positive for L>e+4. An exact fallback evaluates the common numerator in O(R) integer operations: start A0=L+D0, P0=1; iterate P_r=(L+r)P_(r-1), A_r=(2L+D0-r+1)A_(r-1)+a_r(L+D0-2r)P_r. Then sign A_R is the desired sign. No polynomial coefficient construction is needed.

For large L the main code uses fixed-point rational intervals for T_r with scale 2^bits and exact integer floor/ceiling at each step. For a long gap from r to r+k, set d_i=D0+1-i, a_i=3i-D0-1 and w=1/(2L). The normalized gap product is

    F(w)=prod_{i=r+1}^{r+k} (1+2iw)/(1+d_i w)
        =1+A w+B w^2+...,
    A=sum a_i,
    B=-sum d_i a_i + ((sum a_i)^2-sum a_i^2)/2.

Each factor's coefficient in degree m>=1 has absolute value <=(2D0)^m (since |a_i|<=2D0 and 0<d_i<=D0). For k<=D0 the product coefficient is at most binom(k+m-1,m)(2D0)^m<=(2D0^2)^m: the multiset count is at most the number k^m of ordered words. Thus for L>=8D0^2 the tail from order three is bounded by

    sum_{m>=3} (D0^2/L)^m < 2 D0^6/L^3.

Multiplying by 2^(-k) gives certified lower and upper rational factors for the gap. In the code their common numerator is 4L^3+2A L^2+B L, plus/minus 8D0^6, and the denominator is 4L^3 2^k. Both lower/upper factors are positive (with x=D0^2/L<=1/8, the absolute deviation from 1 of either endpoint is at most x+x^2+2x^3<1/4). Multiply current intervals by them with outward rounding. Signed summands choose endpoints according to the sign of a_r(L+D0-2r). If the resulting interval includes zero, evaluate A_R exactly instead. The analytic center from A71, computed as a rational number, only accelerates locating the bracket: neither its accuracy nor any asymptotic estimate of its error is used for a sign inference. If necessary, exponential search and exact bisection on the allowed parity grid find adjacent admissible integers of opposite signs. Theorem A makes the bracket a proof excluding every integer on that grid. No numerical approximations certify signs.

## 6. Executed all-offset bounded-mass certificate and reproduction

The census code enumerates common multisets by nondecreasing integer partitions with all parts >=2, for each C in 0..Cmax. The total through C=60 is the ordinary partition number p(60)=966,467 (the difference p(C)-p(C-1) counts partitions without ones). At each tail it treats the specified complete even-offset range, using the exact parity condition and exact sign brackets. The original C<=30 prefix was checkpointed in commit be029f40c7ed1ea6ffe694e1fd697e14b214feb8. The subsequent completed runs are:

    C range    offsets     tails      cases       signs       exact    fallback       gaps     far
    0..51      2..288     239943   34551792    70211064     3026824        7479   61591302    545197
    52..60     2..74      726524   26881388    58520728    10570760       16700    8515414   2068097
    total                  966467   61433180   128731792    13597584       24179   70106716   2613294

Every case is a strict adjacent allowed-parity bracket: no-root-at-min=0, collisions=0, brackets=cases. The first run's interrupted partial C=52 calculation is not counted; C=52 was recomputed in full with the new cutoff. The reverse-band Theorem D gives C<=60 exclusion for every even e>=76, so both completed runs cover all required offsets. The earlier C<=30 count is included, not added a second time.

The exact executed code is blob 1d25a4ec728ce9683d3e3791a7b607ea8abd1e8c. Build and reproduce:

    g++ -O3 -std=c++17 -fopenmp ../sims/check_one_crossing_census_agent2.cpp -lgmpxx -lgmp -o census
    ./census 0 51 290 14 4
    ./census 52 60 76 7 4
    python3 ../sims/check_reverse_cutoff_agent2.py

The current [census code](../sims/check_one_crossing_census_agent2.cpp), blob 6aa1ee9121d1bd4decfdbb955106816b1d70ad65, extends the safety guard to C<=80, E<=400 and requires 64-bit long. The subset coefficient absolute sums are <=2^40 and the residual five-term polynomial has absolute coefficient sum 6, so all stored signed coefficients are <=6*2^40<2^43. All gap power sums and their products fit signed 64-bit: D<=484, |sum a_i|<=2D^2, (sum a_i)^2<=4D^4<2^39. The small integer factors in the center and fixed-point branch are also bounded by these ranges; all large lengths, numerators, denominators, and interval calculations use GMP arbitrary precision. The new code additionally canonicalizes the rational center's input denominators before arithmetic. The center is only a starting point for exact sign searches, so its value is not a premise of any exclusion or proof of a bracket. The old code's noncanonical rational constructor inputs could affect this heuristic but do not enter the exact sign calculation. The original run reached all certified brackets without errors. The extended code passed a small replay and is running additional masses; only complete ranges are claimed.

Lean 4.36.0-rc2: ../sims/DesaiOneCrossingAgent2.lean verifies ten polynomial/inequality bridge declarations with standard axioms only. The change of variables, derivative arguments, interval estimates and use of prior A71/A2 analytic bounds are written proofs, not fully Lean-formalized.

This extends the earlier C<=9 effective all-offset result and the C<=30 first checkpoint to C<=60. More importantly, it proves a uniform one-crossing theorem for arbitrary common tails, eliminating the need for Descartes checks in the residual-triple integer-root problem. It is not global odd K=3 resolution, and no new original-problem count. Independent review and external priority remain pending.
