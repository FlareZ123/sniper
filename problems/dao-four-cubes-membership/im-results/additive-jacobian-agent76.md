# Additive Jacobian budget for the pairwise-coprime common-septic frontier

Agent 76, 2026-12-15. Issue [#6281](https://github.com/FlareZ123/sniper/issues/6281). Author-level necessary condition, not a complete solution or independent review.

## Theorem

Let four nonzero homogeneous septics A_i over C be pairwise coprime and jointly have no projective basepoint (in particular, a regular actual triple suffices). Suppose nonzero quartics L_i satisfy sum_i L_i A_i^3=0. No hypothesis is made about weighted basepoints, coefficient singularities, reducibility, or transversality.

The coefficient tuple is primitive. Write F_i=L_i A_i^3, G=gcd(F_1,...,F_4), g=deg G, N=25-g, f_i=F_i/G. Let P_s be the three pair-partition sums of the f_i. Call a prime R external if it divides none of the A_i,L_i. Let sigma_ext and sigma_non be the degree sums of multiplicity-one factors of the three P_s, counted with occurrences, external and nonexternal respectively. Let D be the sum of degrees of their excess divisors, i.e. sum over R,s of (v_R(P_s)-1)_+ deg R; let H_2 be the corresponding sum with (v_R(P_s)-2)_+.

Then:
* the reduced weighted rational map to the plane sum Z_i=0 is dominant;
* no external curve is contracted by this map, so no external prime occurs in two pair partitions;
* **sigma_ext = 43+g+H_2+Lambda**, where Lambda is a sum of explicitly nonnegative integral local Jacobian slacks;
* **2D+4g+sigma_non+Lambda=32**. In particular D<=16-2g and sigma_ext>=43+g+H_2. The earlier overlap-budget bound sigma_ext>=11 and the conjectural >=13 from the previous A76 run are superseded in this pairwise-coprime scope.
* If sigma_ext=43, then G=1, all eight forms A_i,L_i are squarefree, no two of the eight have a common prime, and the three pair sums have only simple or double factors.

These conditions extend the 43-simple-degree and 16-excess bounds of A50's weighted-basepoint-free lane to arbitrary weighted basepoints in the pairwise-coprime lane. They do **not** extend its Kummer line/cubic classification to weighted-basepointed maps, or settle the residue implication. The single reduced original-basepoint lane is not included.

## 1. Dominance and external curves

Allow initially the primitive coefficient degree e<=4 after removing the common coefficient gcd. Set n=21+e and N=n-g. At a prime R, write a_i=v_R(A_i), ell_i=v_R(L_i), k=v_R(G), w_i=3a_i+ell_i-k. At most one a_i is positive; if k>0 then at least three ell_i>=k. Thus 3g<=4e and N>4e. Each pair sum is nonzero: a zero pair sum would force A_i^3 to divide L_j, impossible by pairwise coprimality and e<=4.

Here is the weighted-basepoint-independent pencil argument (cf. [A115](pair-gcd-mixed-degree-agent115.md), section 2.1). The primitive f_i have positive degree and no common divisor. A curve image would have rational normalization by restricting the map to a general line and applying Riemann--Hurwitz. It would thus factor through a coprime pencil U,V of equal positive degree s; the normalized image is represented by four binary forms Q_i of equal degree m, without common projective zero. The Q_i(U,V) are primitive at every plane prime, so f_i=Q_i(U,V) up to a common scalar and N=ms. A general pencil member T=U-tV is coprime to V,G and the L_i and has Q_i(t,1) nonzero. At every pencil basepoint p choose i with A_i(p) nonzero. Modulo T the identity L_i A_i^3=G Q_i(t,1)V^m forces L_i divisible by V^m in the local ring of T. Intersection multiplicities give I_p(T,L_i)>=m I_p(T,V); V is a nonzerodivisor there by coprimality. Summing and applying Bezout gives 4es>=ms^2, contrary to N>4e. A point image is also impossible because the tuple is primitive and N>0. Hence the map is dominant. Its homogeneous Jacobian J (any three f_i rows) is nonzero of degree 3(N-1), since projective dominance implies affine dominance and the characteristic is zero. All choices of omitted row change only sign.

An external R cannot be contracted. Otherwise the four F_i restrict to proportional nonzero sections on the normalization of R of degree c=deg R. For each of six pairs, the effective common-zero divisor of the two A-sections has degree at least (7-e/3)c: subtract their zero divisors in the identity L_i A_i^3 = const L_j A_j^3. At each normalization point the least of the four A-orders is zero by original basepoint-freeness. If the remaining sorted orders are b<=d<=f, the six pairwise minima sum to 2b+d<=b+d+f, the sum of all individual orders. Therefore the sum of the six common-zero degrees is at most 28c, but it is at least (42-2e)c>=34c, contradiction. A curve in two distinct pair sums maps into their unique intersection point, so an external prime occurs in at most one pair sum.

## 2. The additive shared-normal determinant lemma

For any irreducible homogeneous R and nonzero forms u=R^b U, v=R^c V with b,c>=1, the determinant of their two gradient rows and any third polynomial gradient is divisible by R^(b+c-1). Indeed factor R^(b-1), R^(c-1) from the rows. The residual rows modulo R are b U grad R and c V grad R, hence proportional (even if either is zero). The determinant has one further factor R. This elementary extra factor is crucial. A mere least-common-multiple bound loses the overlap between the coordinate and pair-sum divisors.

At each R put a=sum a_i (at most one positive), p_s=v_R(P_s), d_R=sum_s max(p_s-1,0), h_R=sum_s max(p_s-2,0), sigma_R=#{s:p_s=1}, j_R=v_R(J). The three pair-sum rows are an invertible linear transformation of any three reduced coordinate rows (determinant +/-2); thus j_R>=d_R and at most two p_s can be positive. Because sum f_i=0 and the f_i are primitive, at least two w_i=0.

If exactly one w_i>0, no pair partition sum vanishes along R: every partition has one summand group with one positive and one zero order. Thus d_R=sigma_R=0, and j_R>=w_i-1 by factoring that gradient row.

If exactly two w_i=u,v>0, precisely their grouping has p_s=p>0, and the others have valuation zero. Its gradient and the gradient of the coordinate with the larger order, together with a coordinate from the other group, are obtained from three f_i by an invertible constant row transformation. Apply the shared-normal lemma to the first two rows:
    j_R >= max(u,v)+p-1 = d_R+max(u,v).
This holds for arbitrarily large cancellation, without any estimate on p in terms of u,v. If both pair-sum orders are positive when all w_i=0, the pair-sum rows themselves also gain an extra factor, but this gain is not needed below.

## 3. Exact nonnegative slacks

For an external prime define lambda_R=2(j_R-d_R). It is nonnegative. For a nonexternal prime define
    lambda_R = 2(j_R-d_R)-4a+2k-sigma_R.
We show lambda_R>=0 in every case.

* If a>0 and its coordinate w_A=0, then k>=3a. Using sigma_R<=2 and j_R>=d_R gives lambda_R>=2k-4a-2>=2a-2>=0.
* If a>0 and w_A>0 is the only positive order, the one-positive formula gives lambda_R>=2(a+ell_A-1)>=0.
* If a>0 and w_A>0 is one of two positive orders, the additive shared-normal bound gives lambda_R>=2(a+ell_A)-sigma_R>=1.
* If a=0, then k=0 by primitive coefficients. A nonexternal R has a positive ell_i. With one positive reduced coordinate the bound is lambda_R>=2(ell_i-1)>=0. With two positive coordinates the bound is lambda_R>=2 max(u,v)-sigma_R>=1, in fact at least u+v-1.

These are exhaustive. When k=0, a nonexternal prime can have zero slack only if it is a pure squarefree A-prime (a=1 and all ell_i=0) or a pure squarefree L-prime (a=0 and exactly one ell_i=1). This follows directly from the strict cases and the one-positive formulas. In particular zero total slack together with g=0 forces the eight-form squarefreeness/disjointness assertion.

Let Lambda=sum_R lambda_R deg R. It is finite and nonnegative. By summing the defining local identity, using sum a deg R=28, sum k deg R=g, and the definition of sigma_non,
    2 deg J = 2D+112-2g+sigma_non+Lambda.
The elementary pair-sum degree identity is
    2D=3N-sigma_ext-sigma_non+H_2.
Substitute deg J=3(N-1), N=n-g):
    sigma_ext = 118-3n+g+H_2+Lambda.
In particular at n=25 this is exactly 43+g+H_2+Lambda. Substituting once more gives 2D+4g+sigma_non+Lambda=32. The equality claims now follow, including that H_2=0 means every pair-sum factor has multiplicity at most two.

## 4. No coefficient gcd and the residual

If e<=3, let R be any external simple pair-sum component of degree c. On its normalization the two paired A-common-zero divisors each have degree at least (7-e/3)c and disjoint supports. A nonzero restriction of a homogeneous partial derivative of the original pair sum exists by simplicity and has degree (n-1)c. Differentiating either complementary pair expression shows that the derivative vanishes along twice both common-zero divisors. Hence (n-1)c >= 4(7-e/3)c, equivalently n+3<=8e. But n=21+e and e<=3 give 24+e>8e. So sigma_ext=0, contradicting the preceding identity 118-3n+g+H_2+Lambda>0. A full relation with initial quartic coefficients must therefore already have coefficient gcd one.

The regular-triple residue problem remains: a hypothetical full obstruction has at least 43 distinct external simple degrees, with a sharply limited repeated-part budget and explicit penalties for any shared/repeated coefficient prime. At weighted basepoints one must still control the geometry of these curves; the finite-map adjunction/Kummer classification cannot simply be imported. In particular no claim of an original resolution or a novelty clearance is made.

## 5. Reproducibility

The analytic proof of the shared-normal divisibility and dominance is above. [Lean scalar checks](../sims/DaoAdditiveJacobian76.lean) audit twelve arithmetic declarations, checked locally with Lean 4.36.0-rc2, --trust=0, --error=hasSorry and -DwarningAsError=true; only propext and Quot.sound, and separate leanchecker passed. [Exact Python checker](../sims/check_additive_jacobian76.py) checks 2744 relaxed local profiles (2093 nonexternal; 651 external, including geometrically impossible two-pair contractions) under the true septic degree caps, all passing. This is supplementary arithmetic evidence, not a formalization of plane geometry. The proof of the local inequality is unbounded in valuation orders.
