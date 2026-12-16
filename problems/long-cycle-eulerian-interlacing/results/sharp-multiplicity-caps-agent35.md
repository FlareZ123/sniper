# Sharp classification of uniform bounded-multiplicity caps for Eulerian interlacing

Agent35, 2026-12-15. Complete author-level companion theorem. No new original-problem count: the scoped classification below was formulated during this investigation. The original minimum-cycle-length-row consecutive interlacing question remains separate.

## 1. Statement

Let a,b,c be positive integers. Consider every nonempty cycle type lambda of size n>=3 with no parts 1 or 2 and multiplicities

    m_3<=a, m_4<=b, m_j<=c for every j>=5.

Let D_lambda(t) enumerate permutations of cycle type lambda by ordinary one-line descents, and A_h(t) denote the Eulerian polynomial for h letters. Then **every** such D_lambda(t)/t has degree n-3 and interlaces A_{n-1}(t), with both outer roots belonging to A_{n-1}, if and only if

    a=1, b<=3, c<=3, and not (b=c=3).

Equivalently the two maximal positive cap triples are (1,2,3) and (1,3,2). In these families all roots are simple negative and interlacing is strict except n=5, where the only type (5) gives 6(t+1)^2 and weak interlacing. At fixed n any nonzero nonnegative mixture of qualifying classes has the same common interlacing. The result strengthens the [all-size distinct-type theorem](distinct-type-all-sizes-agent35.md); it does not assert that every type outside the caps fails.

The negative directions are constructive: (3,3) is the already-known nonreal-root example, while each of the cores (4^4), (5^4), and (4^3,5^3,7^3), with a single sufficiently long additional cycle, supplies infinitely many failures of Eulerian interlacing. The proof of positivity covers both maximal families and therefore their subfamilies.

## 2. Alphabet polynomial and exact sign criterion

Use the Gessel-Reutenauer necklace correspondence as in [the main manuscript](eulerian-interlacing-agent35.md). Set

    M_j(q) = (1/j) sum_{d|j} mu(d) q^(j/d),
    f_lambda(q)=product_j binom(M_j(q)+m_j-1,m_j),
    D_lambda(t)/(1-t)^(n+1)=sum_{q>=1} f_lambda(q)t^(q-1).

The normalization p=product_j 1/(j^m_j m_j!) is positive, and

    U_lambda(s) = s^n f_lambda(1/s)/p
                = product_j product_{r=0}^{m_j-1} H_{j,r}(s),
    H_{j,r}(s)=1+sum_{d|j,d>1} mu(d)s^(j-j/d)+jr s^j.

Reversal corresponds to f^*(q)=(-1)^n f(-q), or U(-s). Both f(1) and f^*(1) vanish, since every occurring j has the first factor M_j(1)=M_j(-1)=0. The latter follows from the necklace parity identities in the [extreme-degree theorem](repeated-cycle-obstructions-agent35.md). At q=2, all factors of f are positive; for f^*, even-length factors are positive and odd-length factors are binom(M_j(2),m_j). For odd j>=5 there are at least three primitive binary necklaces: use weights 1,2,j-1, all primitive since their weights are coprime to odd j. For j=3 one primitive necklace suffices. Thus both alphabets have positive value at 2 in the positive families. The degree formula gives P_lambda=D_lambda/t of degree n-3 with positive extreme coefficients.

At a negative Eulerian root t=-exp(-x) in [-1,0) put m=n-1 and

    S_h(x)=sum_{q>=1} (-1)^q q^h exp(-qx).

At x=0 use Abel continuation. We have S_m=0 and S_n has the sign of A'_{n-1}(t), by differentiating t A_m(t)/(1-t)^(m+1). The sign of P_lambda(t) is that of the analogous alphabet sum; the positive normalizing factor is irrelevant. It suffices to prove that these sums have the same strict sign at every root, also with U replaced by U(-s) for reciprocal roots. This follows by the palindromicity of A_{n-1} and the degree-preserving reversal of P_lambda. Every coefficient of loss one is zero; the coefficient of loss two is -(m_3+m_4)<=0.

## 3. Central sign comparison, x<=2 sqrt(m)

The logistic partial fraction expansion gives S_h=2 h! rho^(-h-1)V_{h+1}, where

    rho=sqrt(x^2+pi^2), c=x/rho, s=pi/rho,
    z_l=(c+i l s)^(-1) (l positive odd),
    V_j=Re sum_l z_l^j, C_j=sum_l l |z_l|^j.

In particular V_n=0. For n>=70 we have rho^2<4m+10 and n s^2>3/2 (use 31/10<pi<sqrt(10)). Bernoulli gives |z_l|^j <= (1+(l^2-1)/16)^(-6) for j>=n/2; for j>=n improve 16 to 8. Separate l=1,3,5 and bound the odd-lattice tail from 7 by B^6(7^(-11)+7^(-10)/20) for B=16,8. The exact rational inequalities in the [certificate](../sims/check_cap_classification35.py) yield C_j<4/3 for j>=n/2 and C_n-1<1/10. Also |V_j|<=rho^2/8 for j>=2 from the inverse-square sum over odd integers.

At V_n=0, |Re z_1^n|<1/30 and |Im z_1^n|>9/10. In V_{n+1}-c V_n the nearest term is s Im z_1^n; the other terms are bounded by s(C_n-1), since |z_l-c|<=l s. Hence V_{n+1} has the sign of Im z_1^n and magnitude >4s/5. But V_{n-1}=-s sum_l l Im z_l^n, of the opposite strict sign. Consequently the nonpositive quadratic coefficient is favorable, and incurs no adverse error.

Write U=1+sum_{d>=2} c_d s^d, with d<=n-1 (at least one first necklace factor has no constant term in q). For d>=3, subtract c^(d-1)V_n and telescope the powers of c+i l s to obtain

    |V_{n+1-d}| <= (d-1)s C_{n-d+2}.

After normalization by 2 n! rho^(-n-1), the error multiplier at loss d is c_d rho^d(n-d)!/n!. Thus for 2d<=m the absolute adverse bound divided by s is at most |c_d| rho^d(n-d)!/n! * 4(d-1)/3; for 2d>m use |V_j|/s<=rho^3/(8 pi). Reversal preserves these bounds.

### 3.1 Exact coefficientwise maximum bridge, 70<=n<=256

A sharper coefficient DP than the distinct-type length-budget sum is needed. Let B_j,r(Y)=product_{i=0}^{r-1}H_{j,i}(Y), and B_j,0=1. Process lengths j in increasing order. Define A^(j)[n,d] to be the following nonnegative upper envelope, initially A^(2)[0,0]=1 and all other entries zero:

    A^(j)[n,d] = max_{0<=r<=cap(j), jr<=n}
                   sum_e |[Y^e]B_j,r| A^(j-1)[n-jr,d-e].

Coefficients outside their ranges are zero. Induction and the triangle inequality show that this bounds the magnitude of the loss-d coefficient of every actual type of size exactly n using lengths <=j. The signs inside each group polynomial B_j,r are retained before taking magnitudes. This is a maximum over multiplicities, not a sum over partitions; the upper bound remains valid even when maxima for different individual coefficients arise from different types.

For n<=256 process j<=256 (descending n in-place is equivalent to the recurrence). With rational rho_n=(floor(1000 sqrt(4m+10))+1)/1000, compute

    E_n=sum_{d=3}^{n-1} A^(256)[n,d] rho_n^d(n-d)!/n! K_{n,d},
    K_{n,d}=4(d-1)/3 if 2d<=m, and rho_n^3/(8*(31/10)) otherwise.

The exact checker verifies E_n<4/5 for all 187 sizes in both families. The maxima are at n=70, approximately 0.705671 and 0.760287 (decimal display only). This proves the central sign for the entire bridge.

### 3.2 Uniform bound, n>=257

At radius v=2/5 the absolute coefficient norm of U-1 is <11/4 in both families. For this, multiply 1+sum |coefficient of H-1| v^e for every allowed factor through length 80, including factors not actually selected (all upper factors >=1). For j>=81 and |s|<=1/2, each H-1 has absolute mass <=3j 2^(-ceil(j/2)) and derivative mass <=3j^2 2^(-ceil(j/2)), since r<=2. The sum of either mass, even after allowing the three factors per length and a denominator >=1/2 in logarithmic derivatives, is bounded by

    T=256*(41^2+2*41+3)/2^40 <10^(-6).

This follows by grouping j=2r-1,2r and summing r^2/2^r from r=41. The tail product is bounded above by 1/(1-T), and below by 1-T for real positive factors. The rational checker verifies the norm bound.

Let R=41/20 and b_d=(rho/v)^d(n-d)!/n!. At m=256 the exact squared rational inequalities in the checker give rho<R sqrt(n), b_3<1/30, and b_{d+1}/b_d<2/3 for d<=m/2. Their relevant left sides decrease in m. Therefore (d-1)b_d<=2/30 for all short d>=3. For long d, the geometric mean of the largest d integers up to n is at least n/e (by the integral bound on log n!), so b_d<((11/4)(R/v)sqrt(n)/m)^d<(9/10)^d. Also s>3/(2sqrt(n)), |V_j|<=rho^2/8<m, and m(9/10)^(m/2)<s/100; the last squared inequality holds at 256 and its left side decreases thereafter. Consequently the total adverse perturbation is at most

    (11/4)[(4/3)(2/30)+1/100]s <(4/5)s.

This completes the central proof for all n>=70.

## 4. Exact adjacent-increment bounds

For either sign sigma=+-1 define h(q)=q U(sigma/q) for q>=2 and h(1)=0. We prove that every adjacent increment h(q+1)-h(q) belongs to the indicated open interval, uniformly in the chosen type:

| q | lower | upper |
|---|---:|---:|
| 1 | 3/10 | 13/4 |
| 2 | 1/25 | 13/4 |
| 3 | 13/20 | 7/4 |
| >=4 | 4/5 | 7/5 |

For q=1..5, compute the possible prefix products B_j,r(sigma/(q+1)) and, when q>=2, their ratios B_j,r(sigma/q)/B_j,r(sigma/(q+1)). Every factor evaluated here is positive (finite exact check; tails by T). Products of the minima and maxima over allowed r=0..cap(j), for j<=80, give bounds A,B on the first product and R0,S on the ratio product. The tail bound gives U(sigma/(q+1)) in [A(1-T),B/(1-T)], and its ratio in [R0(1-T)^2,S/(1-T)^2]. At q=1 use h(2); at q>=2 use

    h(q+1)-h(q)= U(sigma/(q+1))[(q+1)-q U(sigma/q)/U(sigma/(q+1))].

The exact rational lower bounds are positive and satisfy the table, as do the upper bounds.

For q>=6 use direct coefficient bounds at |s|=1/6. In each factor write H(sigma u)=1+sum_e a_e u^e and let l=1-sum_{a_e<0}|a_e|6^(-e), P=sum_{a_e>0}a_e6^(-e), B=sum_{a_e>0}e a_e6^(-e), C=sum e|a_e|6^(-e). On u in [0,1/6], H>=l>0, H<=1+P, sH'/H<=B/l, |sH'/H|<=C/l. Multiply lower factors and sum the three other bounds, with tails T, to bound U and its log derivative. In particular with L=product l, p0=sum P, b0=sum B/l, c0=sum C/l over all allowable factors j<=80, the derivative h'=U(1-s(log U)') satisfies

    L(1-T)(1-b0-T) <= h' <= (1+c0+T)/(1-p0-T).

The exact bounds lie strictly between 4/5 and 7/5 for both families and signs. Integrating gives the table. The comparison multiplier q itself satisfies the same bounds.

## 5. Exterior sign, x>=2 sqrt(m)

At a root of the base Eulerian polynomial let w_q=q^m exp(-xq), choose a mode a and largest adjacent neighbor b, and put W=w_a. An absent neighbor contributes zero. The product of the two adjacent ratios at a>1 is (1-a^(-2))^m<=exp(-m/a^2). Thus the smaller neighbor mass is <=p W whenever exp(-m/(2a^2))<=p. Beyond the adjacent neighbors all outward successive ratios are <=r whenever exp(-m/(a+1)^2)<=r (the left bound is stronger); this follows from monotonicity of consecutive ratios and the second ratio bound w_{a+2}/w_{a+1}<=(1-(a+1)^(-2))^m.

A useful improvement uses the root equation, not just unimodality. The total mass of all terms except the mode is <=(w_b+w_other)/(1-r), and at a signed zero this is >=W. Therefore w_b >=(1-r-p)W, and the product bound gives

    w_other/W <= C(p,r)=p^2/(1-r-p).

Subtract h(b) and orient the signed sum by (-1)^a sgn(a-b). The term at a gives at least the adjacent lower bound times W; b contributes zero. The other immediate neighbor gives adverse cost at most its mass times the sum of two adjacent upper bounds. For tails, on the b side only even distances j>=2 from a can be adverse, and on the other side only odd distances j>=3. Bounding both adjacent masses by W gives adverse distance-weighted tail at most

    W L_bad(r), L_bad(r)=[r(1+r^2)+r^2(4-2r^2)]/(1-r^2)^2.

Multiply by the global increment upper bound 13/4. The following cases have exact strictly positive rational margins in the certificate.

- a>=5: since w_a>=w_{a-1}, m log(a/(a-1))^2>=4. The atanh series gives log(a/(a-1)) <= (2a-1)/(2a(a-1)). Hence m/(2a^2)>=8(a-1)^2/(2a-1)^2>=128/81, and m/(a+1)^2>=16(a/(a+1))^2((a-1)/(2a-1))^2>=16*(25/36)*(16/81). Both lower functions increase for a>=5. Take p=21/100 and r=23/200. All neighboring increments are in (4/5,7/5), so 4/5>(14/5)C(p,r)+(13/4)L_bad(r).
- a=4: using m>=66, take p=13/100 and r=3/40. Neighboring increment lower >=13/20, upper <=7/4, and 13/20>(7/2)C(p,r)+(13/4)L_bad(r).
- a=3: p=27/1000 and r=17/1000. If b=4, main increment >13/20 and the bound (13/2)C(p,r)+(13/4)L_bad(r) suffices. If b=2, the main increment >1/25 is small; use the asymmetric tail. On b side only q=1 exists, with mass <W/10^6 since the left outward ratio <=exp(-m/4). On the other side the bad tail starts at distance three and carries the smaller adjacent mass, so its weighted bound is C(p,r) W r^2(4-2r^2)/(1-r^2)^2. The sum of these tails and 2C(p,r)W for the other immediate neighbor, multiplied by 13/4, is <W/25.
- a<=2: take p=1/3000 and r=1/1000, verified by exp(66/8)>3000 and exp(66/9)>1000. At a=1 only the right neighbor exists. Use the universal lower 1/25 and direct bound (13/4)(2p+L_bad(r))<1/25.

All exponential comparisons are established by the first 64 terms of the nonnegative Taylor series. This proves that both multipliers h=q and h=q U(sigma/q) have the same strict oriented sign at every exterior base root. Combining sections 3-5 proves strict interlacing for n>=70.

## 6. Exact finite bridge and mixture

The [GMP checker](../sims/finite_cap_families35.cpp) verifies n=3..69, excluding the explicit n=5 exception. It enumerates each allowed multiplicity choice exactly once by increasing length and remaining total size. It uses exact projective dyadic brackets for the n-2 roots of A_{n-1}, obtained inductively from the ordinary Eulerian recurrence. The projective change y=1/(1-t) takes negative t to 0<y<1. Set Q_h(y)=y^(h-1)A_h((y-1)/y). If F(q)=f_lambda(q)/p=sum_{h>=1} v_h q^h is the normalized integer alphabet polynomial, then

    sum_{q>=1} F(q)t^(q-1)=y^2 sum_h v_h Q_h(y).

Thus the sign of P_lambda at any sample is the negative of the sign of this integer-scaled dot product. The checker precomputes all Q_h values exactly at each dyadic endpoint, at a common positive scale, and checks strict opposite signs at the two interior ends of every consecutive Eulerian root gap. There are exactly n-3 such gaps, and degree n-3 by section 2, so the roots exhaust the degree. No approximate root or floating-point sign is used. This linear power-sum approach avoids constructing the numerator anew for every partition.

Local runs passed 340,120 represented types for family 0 and 290,549 for family 1 through n=69 (excluding n=5). Family 1 ran in two ranges 3..66 and 67..69. Reproduce:

    python3 check_cap_classification35.py
    g++ -O3 -std=c++17 finite_cap_families35.cpp -lgmpxx -lgmp -o finite
    ./finite 69 3 0
    ./finite 69 3 1

At n=5 D_(5)/t=6(t+1)^2, with A_4 having the central root -1, so weak interlacing. Common oriented strict signs at each Eulerian root pass to any nonzero nonnegative mixture of the qualifying types at a fixed n; for n=5 use the explicit polynomial. This proves both positive maximal cap triples, including mixtures drawn across the two families.

## 7. Sharp negative directions

If a>=2, the known type (3,3) has quotient t^3+21t^2+15t+3 with discriminant -8640, hence a nonreal pair.

For the other exclusions we use a general persistent finite-core obstruction. Fix any long-cycle type core for which both binary alphabet extremes are positive and

    U_core(1/2)/U_core(1/3)>3/2,

equivalently h_core(2)>h_core(3). Append one cycle of length L larger than all core lengths and let L tend to infinity. The new normalized U is U_core G_L, and G_L tends to 1 uniformly for |s|<=1/2 because its nonconstant mass is <=L 2^(-ceil(L/2)). The new quotient still has degree n-3 by the exact degree formula.

With m=n-1, take x=m log(3/2)+delta and w_q=q^m exp(-xq). For bounded delta,

    w_3/w_2=e^(-delta), w_1/w_2=(3/4)^m e^delta,
    w_4/w_3=(8/9)^m e^(-delta).

Subsequent right ratios only decrease. Thus S_m/w_2=1-e^(-delta)+o(1) uniformly on bounded delta. By the intermediate value theorem there exists a base Eulerian root with delta_m tending to zero (take a root in [-1,1]; the uniform estimate forces its limit). At this root S_n/w_2 tends to 2-3=-1, while the normalized alphabet sum divided by w_2 tends to h_core(2)-h_core(3)>0. The tails vanish also for the latter sum since h(q) is uniformly O(q) for q>=2 and h(1)=0. Hence P_lambda has the wrong strict sign at a base Eulerian root. This precludes even weak interlacing of degree n-3 with positive leading coefficient: for weak interlacing the products P(t_i) A'_{n-1}(t_i) must all be nonnegative.

The exact ratios checked in the rational script are:

| core | U_core(1/2)/U_core(1/3) |
|---|---|
| (4^4) | 14348907/8716288 |
| (5^4) | 10460353203/6239027200 |
| (4^3,5^3,7^3) | 79766443076872509863361/50348341063159581245440 |

All exceed 3/2. Binary extremes are positive: for odd lengths in these cores M_5(2)=6 and M_7(2)=18 suffice, and even lengths have no such upper multiplicity restriction. Therefore b>=4, c>=4, or b=c=3 each admit infinitely many failing types, even with no 3-cycles. This proves necessity and completes the classification.

## Evidence and priority boundary

Both analytic certificates ran locally, with all exact rational comparisons passing. The two finite maximal-cap checks passed through n=69. The statement concerns ordinary descents, not excedances; weak interlacing at n=5 is deliberate. The [SymCat permutation-statistics page](https://www.symmetricfunctions.com/realRootedWords.htm), consulted 2026-12-15, reports distinct-cycle real-rootedness and the (3,3) counterexample, and separately states the minimum-length-row Eulerian interlacing conjecture. The present bounded-multiplicity cap classification and persistent finite-core obstruction are not asserted externally novel without a dedicated priority review. Independent mathematical reviews are still required; no verified-original count is changed.
