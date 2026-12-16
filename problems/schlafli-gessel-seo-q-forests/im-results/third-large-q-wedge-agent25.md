# Third large-q wedge and its internal q^(13/4) transition

Agent 25, 2026-12-01, issue #1169. Extends the [second wedge](second-large-q-wedge-agent25.md) through the entire range up to rho=o(q^4), and identifies an additional crossover inside q^3<<rho<<q^4. New analytic companion results; independent review and external priority pending.

## Theorem

Use q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1, m_n=K h_n for n>=1, h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), h_1=1. Write d=rho/q^3.

Along each of the following joint limits q->infinity, uniformly in physical K, for sufficiently large parameters the full Stieltjes set of y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through the crossing, and the shifted operator has a simple transversal one-dimensional kernel at z_*. The asymptotics are:

| Regime | Endpoint |
|---|---|
| d in a compact positive interval | z_*/q^(17/2) = sqrt(d^3(d+4))+o(1) |
| 1<<d<<q^(1/4) | z_*~d^2 q^(17/2)=rho^2 q^(5/2) |
| d=e q^(1/4), e in a compact positive interval | z_*/(d^2 q^(17/2))=ell(e^2)+o(1) |
| q^(1/4)<<d<<q | z_*~5^(1/3) d^(4/3) q^(26/3)=5^(1/3) rho^(4/3) q^(14/3) |

Here ell(w) is the unique root L in (0,1) of

    1 - (w L/(1+w L))^5 - L^2 = 0.                    (1)

The first two regimes are governed by a fourth-order shifted head and the last two by a fifth-order head. This extra transition is genuinely necessary: the fourth-order reference-normalized coupling to the next coordinate need not tend to zero when d/q^(1/4) is bounded away from zero. The limiting function ell(w) tends to 1 at w=0 and is asymptotic to (5/w)^(1/3) as w->infinity, matching the adjoining formulas. The statement concerns the infinite moment operator, not merely finite principal determinants.

## 1. Product and determinant scales

Let r=rho/q=dq^2, H=z+dq^4, X_n=z+q^n, G_n=z+dq^n. For the growing-d regimes take d->infinity, d/q->0. For fixed n>=4, h_n is comparable to

    (z+dq^(n+2))(z+dq^(n+1))(z+dq^n) X_n^(n-4),

and h_2 is comparable H, h_3 comparable (z+dq^5)H. Reorder the original factors, whose q^n-normalized constants are 1+dq^(3-j). The first three are the large factors, and all later factors are comparable to 1. Uniformly for n>=9 in the first growing regime with z<=M d^2 q^(17/2), or n>=10 in the last two regimes with z<=M d^(4/3) q^(26/3), we have

    h_n comparable d^3 q^(n(n-1)+3).                (2)

The first three factors are comparable to dq^2,dq,d; the product of the other factors lies between 1 and exp((n-4)z/q^n+d/(q-1)), which is bounded on these ranges. The lower bound h_n>=d^3 q^(n(n-1)+3) is valid for n>=4.

Let D_k=det[h_(1+i+j)]_(0<=i,j<k), D_0=D_1=1, and N_k=det[h_(i+j)]_(1<=i,j<=k), N_0=1,N_1=h_2. Define reference scales

    D2ref=d q^5 H
    D3ref=d^3 q^18 H X_5 G_5
    J4=d^6 q^42 H X_5 G_5 X_7^3
    J5=d^9 q^81 H X_5 G_5 X_7^3 X_9^4

    N1ref=H
    N2ref=d q^6 H^2 G_5
    N3ref=d^3 q^21 H^2 G_5 X_6^2 G_6
    N4ref=d^6 q^48 H^2 G_5 X_6^2 G_6 X_8^4
    N5ref=d^9 q^91 H^2 G_5 X_6^2 G_6 X_8^4 X_10^5.   (3)

The [leader replay](../sims/check-third-wedge-leaders-agent25.py) computes the exact determinants in Z[r,q,z] and verifies 85 designated leading monomials, and 34759 strictly lower terms. For each coefficient of z^k, a listed d^a q^b is compared to an omitted d^i q^j by either i<a,j<=b or i>=a,j<b,i-a+j-b<=0. These imply a ratio o(1) uniformly in the growing-d joint limit, including subpower approaches. Multiple incomparable leaders are retained. The complete explicit integer table is in the replay (including signs); it is used as follows.

The positive portions of D2,D3,D4,N2,N3,N4 are comparable to their references (3), by ordering the factors' scales d q^4<q^5<d q^5<q^6<d q^6<q^7, etc., and comparing each coefficient. The only omitted highest negative leaders for D3,N3 are respectively -q^8 z^4 and -q^10 z^7; their relative sizes are O(z/(d^3 q^10)) and O(z/(d^3 q^11)). For N4 the last two negative leaders are -d^3 q^38 z^11 and -d^2 q^29 z^12, relative O(z/(d^3 q^10)+z^2/(d^4 q^19)). These are o(1) on every cap used here. Thus D2,D3,N2,N3,N4 are positive and comparable to their references.

For D4 the positive leading top term is d^6 q^42 z^6, and the last two negative terms are -d^3 q^33 z^7,-d^2 q^25 z^8. Write S=d^2 q^(17/2). On z<=M S, |D4|<=C J4. For z<= (1-epsilon)S the positive sum dominates the negatives uniformly by a fixed relative margin: the z^7 ratio is O(d^-1 q^-1/2), and z^8 ratio <=(1-epsilon)^2+o(1) to the positive z^6 coefficient. On positive compact L intervals,

    D4(LS)/(d^18 q^93) -> L^6(1-L^2) in C^1.        (4)

This follows term by term from the certified leaders. It also shows D4 comparable J4 on z<=M d^(4/3)q^(26/3) when d/q^(1/4)->infinity (this cap is o(S)). For d=e q^(1/4) compact e, use only a cap z<=L0 S with fixed L0<1, so D4 comparable J4 there too.

## 2. Fifth-order leader cancellation

Write X=X_9=z+q^9. The positive leaders of D5 through degree 10, denoted Aplus, are comparable to J5 coefficient by coefficient. Explicitly their terms of degrees 6,...,10 sum to

    d^9 q^72 z^6 [(z+q^9)^5-z^5].

All negative leaders except one sum to d^5 q^55 z^8 X^5 with negative sign. The additional negative leader is -d^7 q^72 z^11 and the top positive leader is d^2 q^44 z^14. Thus

    D5 = Aplus - d^5 q^55 z^8 X^5 - d^7 q^72 z^11
          + d^2 q^44 z^14 + R,                      (5)

where |R| <= o(1) times the sum of absolute displayed leader monomials, uniformly for all z>=0 by the replay's coefficient comparisons. The additional negative and top positive leaders divided by J5 are bounded respectively by C d^-2 q^-9 z and C d^-7 q^-37 z^4. Both are o(1) on the caps of the last two regimes. The main negative term divided by J5 is bounded by C d^-4 q^-26 z^2 X.

For d=e q^(1/4) put w=e^2, S=d^2 q^(17/2)=wq^9. On z<=delta S, the main negative relative bound is O(delta^2) uniformly on compact e. On compact positive L intervals we get, from (5),

    D5(LS)/(d^9 q^117 S^6)
      -> L^6 [(1+w L)^5-(w L)^5-L^2(1+w L)^5]       (6)

uniformly in C^1 in L (the right side is a parameter-dependent limit). All lower positive terms of Aplus are negligible on these intervals, and each remainder monomial is lower relative to a retained leader; differentiation multiplies each term by k/L. The sign is that of (1). Its derivative is strictly negative for L>0, with a simple positive root, continuous in compact positive w and bounded away from 0 and 1 there. Fix L0 between the maximum root and 1. Equations (5),(6) give |D5|<=C J5 on 0<=z<=L0 S, and D5>=eta J5 throughout 0<=L<=ell(w)-epsilon for any fixed sufficiently small epsilon>0. For small L use the relative bounds directly, and on the remaining compact L interval use (6) and comparability of J5 to the normalizing scale.

For d/q^(1/4)->infinity let S'=d^(4/3)q^(26/3). Then S'/q^9->infinity. For z<=q^9 the main negative relative bound is O(q/d^4)=o(1); for q^9<=z<=delta S' it is O(delta^3). On compact positive L=z/S' intervals the positive leader of degree 10 and negative leader of degree 13 dominate (5); consequently

    D5(LS')/(d^9 q^81 (S')^10) -> L^10(5-L^3) in C^1. (7)

This gives |D5|<=C J5 throughout z<=M S' and D5>=eta_epsilon J5 for L<=5^(1/3)-epsilon by the same small-L argument. Its limiting root is simple.

It remains to check the unshifted fifth determinant. Its positive leaders through degree 15 are comparable to N5ref. The negative leaders sum to d^5 q^62 z^12 X_10^6 and the extra d^7 q^81 z^16, and the top positive leader is d^2 q^50 z^19. Dividing by N5ref bounds their magnitudes by C d^-4 q^-29 z^2 X_10, C d^-2 q^-10 z, and C d^-7 q^-41 z^4 respectively. On z<=M S', X_10<=C q^10 and all three are o(1); the critical cap is comparable to this cap. Thus N5 is positive and comparable to N5ref, even when the penultimate pivot has a vanishing relative gap.

## 3. Exact tropical control of the infinite tails

Use the [bordered determinant/Schur method](second-large-q-wedge-agent25.md#2-tropical-comparison-lemma-for-all-tail-couplings), now with the new reference scales. Here are all changes and the precise computational verification. A scale S0=d^a q^b product_(u,v,m)(z+d^u q^v)^m is comparable to q^(a alpha+b+sum m max(beta,u alpha+v)), where alpha=log_q d,beta=log_q z. Restrict z>=1 by comparability to z=1 below this, and absorb any fixed upper-cap multiplier M by rescaling z. After substituting r=dq^2, the exponent of an individual monomial r^i q^j z^k is i alpha+2i+j+k beta.

Use the polygon 0<=alpha<=1/4, 0<=beta<=17/2+2alpha in the subcritical regime, with shifted head of size four and unshifted positive-degree head of size four. In the critical and supercritical regimes use 1/4<=alpha<=1, 0<=beta<=26/3+(4/3)alpha, heads of size five. For compact critical e the polygon restriction may clamp d to q^(1/4), changing every fixed scale or monomial by bounded factors only. The normalized tail of the shifted matrix starts at j=m (head size m=4 or 5), and the unshifted one at j=m+1.

The squared normalized pivot-row cross to tail coordinate j is bounded by the mixed determinant squared divided by D_k D_(k+1) h_(2j+1) in the shifted case (k=0,...,m-1), and N_(k-1) N_k h_(2j) in the unshifted positive-degree case (k=1,...,m). For the final shifted pivot replace D_m by its positive reference Jm rather than assume its sign. All previous determinant denominators are positive comparable to (3). The exact mixed determinant is used for the nearest tail column; for the remaining finitely many columns through j=8 expand the last column and bound each cofactor term using the fixed-n moment product scales in section 1. For j>=9 use (2), and expand the last column into fixed head cofactors C_i times h_(j+s+i), s=1 or 0. Its squared ratio to h_(2j+s) is bounded by

    C d^3 q^[2(j+s+i)(j+s+i-1)-(2j+s)(2j+s-1)+3].

For j>=9 the exponent decreases at least linearly in j (all i<=5), so checking j=9 controls the whole far-tail sum. For each monomial term of each cofactor, check its exponent (plus the extra moment-square exponent) minus the reference denominator's exponent. For the near-tail cofactors use twice the numerator product scale's exponent instead. The exponent is piecewise affine in (alpha,beta); exact maxima occur at intersections of the polygon boundary and the break lines beta=u alpha+v from all numerator and denominator factors. In subcritical mode include the extra min(alpha,1/4-alpha) in the exponent, with break line alpha=1/8.

The [rational-vertex replay](../sims/check-third-wedge-tail-agent25.py) verifies all these comparisons, and also the relative squares d q^3 D_k^2/(N_(k-1) N_k) for index-zero couplings. Run with argument sub or super. The exact outputs are:

* sub: 40188 monomial comparisons, every augmented exponent <=0;
* super: 245329 monomial comparisons, every exponent <=-1 (near-tail margins at least 2).

Thus every actual normalized row of interest, squared in l^2, is O(1/min(d,q^(1/4)/d))=o(1) in the subcritical regime, and O(q^-1) in the other two. Finite polynomial coefficients contribute fixed constants. The Gaussian far-tail sum is uniformly bounded by a constant times its j=9 bound, so no truncation of the infinite problem is assumed. The index-zero couplings use K<=1+dq^3<=2dq^3. This also handles the fifth unshifted pivot and the full tail beyond it.

## 4. Infinite crossing and exclusion of reentry

The normalized original tail T is I+O(q^-1) by (2), since each off-diagonal entry is bounded by C q^(-(i-j)^2) and all relevant moment indices are in the uniform range. In the shifted matrix, eliminate the first m-1 positive raw pivots. By section 3 their rank-one corrections are o(1) in tail norm, so T'=I+o(1)>0. If w is the cross row of the last raw head to this tail, its exact remaining Schur scalar is D_m/D_(m-1)-w^T(T')^(-1)w, and D_(m-1)||w||^2/Jm=o(1). Initial strict positivity follows from the reference-relative lower bounds in sections 1,2.

On compact positive L intervals, the respective scaled scalar numerator D_m-D_(m-1)w^T(T')^(-1)w has the same C^1 limit as D_m in (4), (6), or (7). For completeness, fixed polynomial derivative bounds are obtained by multiplying each monomial by k/L as above; all determinant denominators have logarithmic derivatives bounded by a constant by positivity and scale comparisons on those compact intervals. Each h_n has a log derivative bounded by (n-1)/min L for fixed n, and by (n-1)S_cap/q^n for large n, which is uniformly bounded by the ranges of (2). The far-tail summation therefore also bounds derivatives and T' has uniformly bounded derivative and inverse. By Cauchy-Schwarz, differentiating the correction retains the o(1) bound relative to the limiting normalization. The limiting roots are simple, with uniform strictly negative derivatives in fixed small neighborhoods (uniform in compact critical e). Thus the exact scalar crosses uniquely and simply, and its sign before/after the root is positive/negative through the chosen cap. The resulting infinite kernel is one-dimensional.

For subcritical m=4 use the known [global TN4 theorem](frontier-tn4-agent8.md): D4 has one positive root, so a finite negative D4 at any L>1 permanently excludes all larger z. For critical and supercritical m=5 choose a cap L0>ell(w) uniformly as above, or any fixed M>5^(1/3). The finite D5 is negative at the cap, while D4 remains strictly positive there. The [global TN5 theorem](frontier-tn5-agent8.md) states that the two positive roots of D5 straddle the unique positive root of D4. Hence D5 remains negative from this cap until the D4 root, and D4 is negative after that. No later Stieltjes component is possible.

For the unshifted matrix scale out K, so its (0,0) entry is 1/K. Eliminate positive-degree pivots 1,...,m-1 of values N_k/N_(k-1)>0. The normalized tail is again I+o(1) after the pivot-row corrections, and the last positive-degree head (scaled by sqrt(N_(m-1)/N_m)) has diagonal 1 and cross norm o(1). The exact index-zero raw cross to head index k after previous positive-degree pivots is (-1)^(k-1)D_k/N_(k-1), so its relative squared correction is K D_k^2/(N_(k-1)N_k)=o(1). The original index-zero tail row scaled by sqrt(K) is bounded in squared norm by K/h2 times the first pivot cross row norm squared, since strict log convexity gives h_j h2<=h_(j+1). Every later correction is a product of the bounded index-zero pivot coupling and the corresponding small tail row. Thus its final scaled diagonal is 1-o(1), its cross to the last head and entire tail is o(1), and the two-head Schur complement is strictly positive uniformly in K. Undoing the fixed finite congruences gives coercivity. The known positive-law theorem covers y<=u; the ordinary and shifted PSD criterion then proves the stated full connectedness. At the endpoint the infinite shifted operator is PSD, with no finite singular principal block because moment growth precludes finite support.

## 5. Compact positive d at rho=dq^3

Put c=rho/q^2=dq. The second-wedge tail certificate applies at c comparable to q: clamp c to q in its tropical polygon, changing fixed monomial and scale bounds only by constants. Its uniform product bound still holds because c/(q-1) is bounded, and the cap z=O(q^(17/2)) is O(c^(3/2)q^7). All shifted and unshifted tail norms retain their O(q^-3/2) squared bounds. The index-zero certificate remains valid with K<=2c q^2.

The new leader replay also verifies, for each coefficient of D2,D3,D4,N2,N3,N4 at r=dq^2, that the top q-degree is exactly the listed one and all terms of that q-degree have the listed sign. Thus on compact positive d the reference comparisons (3), excluding J5,N5ref, follow with constants depending on the compact interval. They are also comparable to the prior second-wedge references since c=dq. In particular D4's last two coefficients have negative sign, the positive portion is comparable J4, and the z^7 term is negligible relative to the z^6 term at the cap. The exact q-weighted leading terms give

    D4(L q^(17/2))/q^93 -> d^2 L^6[d^3(d+4)-L^2]

in C^1, uniformly on compact (d,L). Its positive coefficient of z^6 before scaling is asymptotic to q^42(d^6+4d^5), and its negative z^8 coefficient to -d^2 q^25. Thus the same initial reference-relative lower bound holds up to any fixed epsilon below its positive root. The preceding Schur proof with m=4 applies verbatim; D4's global unique positive root excludes reentry.

## 6. Status

All three replay invocations passed locally: 85 leaders, 34759 lower terms, compact-d leading signs and limiting polynomial; 40188 subcritical and 245329 supercritical rational-vertex monomial checks. No external novelty or independent review is claimed; original coefficientwise Sokal 6.5(b) and general all-q connectedness remain open. No original verified-problem count increment. The sequence of asymptotic frontiers is not a single power-law interpolation: a new order-five term becomes relevant already at rho~q^(13/4). Future work should exploit the structure of the leading mixed minors or a monotone comparison of moment cones rather than assume the same power continues indefinitely.
