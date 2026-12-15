# Sharp height caps for three-row single-attachment skew diagrams, arbitrary bottom width

Agent 16, 2026-12-15. Complete author-level proof of a stronger companion height-cap classification, independently reviewable; external priority pending. The original FMP Conjecture 6.9 is already disproved, and the repaired width cap for three rows already has an author-level synthesis (A86 et al.). The result here determines the much smaller **sharp height-based cap** in an unbounded non-NW family, including arbitrarily wide full bottom rows. It strictly extends the [two-cell-bottom theorem](sharp-three-row-erosion-agent16.md); no new original-problem count.

## Theorem

For integers a>=2, b>=3 and 2<=p<=b, let sigma=(a+b-1,b,p)/(b-1), N=a+b+p, and h=max(a,b,p+1). The minimum integer shift cap in an unscaled nonnegative INTEGER sum of degree-N shift words for N! Omega_sigma is

    K=h-1+1_(a=max(b,p+1) and b odd).

The same cap is necessary over nonnegative real weights on words with integer shifts. Thus the cap is height minus one except an odd-b tie between the top row and the height of the straight remainder. All three parameters may tend to infinity independently (subject to p<=b). The case p=2 is the prior two-cell-bottom theorem; below we prove p>=3.

The lower bound follows from height reciprocity, and at the indicated tie from the [arbitrary lower-core derivative theorem](eroded-tie-derivative-agent16.md) with c=b-1 and lower partition nu=(p). The height of the straight remainder is max(b,p+1), and the top row attaches to its last middle cell at only one column. The entire upper argument is independent of the width-cap synthesis.

## 1. Two-product determinant and the endpoint bracket

Let R=max(a,b), S=min(a,b), n=a+b, d=S+1, B=binom(n+1,a), A=A_p=binom(n+p,p)/(n+1), and L_m(t)=prod_(i=0)^(m-1)(t+i).

The Kreweras determinant gives exactly

    N! Omega_sigma(t)
       = A (L_p(t)/t) [ B L_a(t)L_b(t)((b+1-p)t+p)
                       -(t-1)L_(n-1)(t)((n+1-p)t+2p) ].       (1)

Indeed its first column is (L_a/a!,1,0). In the remaining columns the second-row entries are L_b/b! and (t-1)L_b/((b+1)b!), and the third-row entries are C=(L_p/t)/(p-1)! and t C/p. The first-row entries in those columns are D=(t-1)L_(n-1)/n! and (t-2)D/(n+1). Their two cofactors have linear multipliers ((b+1-p)t+p)/(p(b+1)) and ((n+1-p)t+2p)/(p(n+1)). Multiplying by N! gives (1).

Factor L_R(t)(L_p(t)/t), a monic legal product at K (which is always R or R-1). The degree-d quotient

    Q(t)=A [B L_S(t)((b+1-p)t+p)
               +(1-t) U(t)((n+1-p)t+2p)],
    U(t)=prod_(j=0)^(S-2)(t+R+j),

has integer coefficients by monic division of the integral normalized polynomial.

Put x=t/(t+K), Q/(t+K)^d=sum_j f_j x^j. With L=S-1, define

    V(x)=prod_(q=1)^L(q+(K-q)x),
    U_*(x)=prod_(j=0)^(L-1)(R+j+(K-R-j)x)=sum_j(-1)^j u_j x^j,
    V0=L!, U0=prod_(j=0)^(L-1)(R+j), C0=U0/V0=binom(n-2,S-1),
    v0=K(b+1-p)-p, v1=K(n+1-p)-2p,
    alpha=v1-2p(K+1), beta=v1(K+1).

Then

    K^d f(x)=A [ B K x V(x)(p+v0 x)
                    +(2p+alpha x-beta x^2) U_*(x) ].          (2)

The correction at j is (-1)^j(2p u_j-alpha u_(j-1)-beta u_(j-2)). Set out-of-range coefficients to zero. The primary exceptional types are:

* Balanced even: a=b=S even, p<=b-1, K=S-1. V has degree S-2 and d is odd. The top coordinate is positive, exactly A beta (S-1)!/K^d, but may be too small for a conductor.
* Full-width tie, b even: p=b, a=b+1, K=b=S, v0=0, d odd. Again the top coordinate is A beta (S-1)!/K^d.
* Full-width dominated: p=b, a<=b, K=R=b, v0=0. Q has a further factor t+K (both summands in Q do), so use degree D=d-1 after its monic division. The normalized endpoint coordinates f_0,...,f_D are unchanged, and f_d=0.

Elsewhere v0>=1. For p<=b-1 it is at least p, and for p=b it is K-b. In all cases p<=K, v1>0, beta>0.

## 2. Uniform margin

We prove, whenever S>=20 or R>=16 S, for every j>=1,

    f_j >= A B [p V_(j-1)+v0 V_(j-2)]/(8 K^S).              (3)

Here the exceptional top coordinates just listed are treated by their exact values; in particular a zero right-hand side at a positive exceptional top is allowed.

Each relative absolute slope in U_* is at most 1/2, since R>=S and K>=R-1. Consequently u_j<=U0 binom(L,j)2^(-j), u_j<=L u_(j-1)/2. If K>=S, the AM-GM inequality on all j-subsets of the relative slopes of V yields

    V_j/V0 >= binom(L,j)(K/S)^j.

In fact (K-q)/q >= (K/S)(S-q)/q, and the product of the reference slopes (S-q)/q for 1<=q<=L is 1. Thus u_j<=C0 V_j at all admissible indices. In the balanced even case K=L, the last slope is zero and the same argument gives V_j/V0>=binom(L-1,j) for j<=L-1. Again u_j<=C0 V_j there, because binom(L,j)/binom(L-1,j)=L/(L-j)<=j+1<=2^j.

For fixed cap in the interval 2<=p<=b-1, both the primary bracket and correction in (2), after removing A, are affine in p. The p=2 bound (3) is exactly the endpoint margin of the [two-cell-bottom theorem](sharp-three-row-erosion-agent16.md), valid at K>=11 (which holds here). Hence it suffices to prove (3) for p=b-1 and separately p=b. In the rest of this section p is one of these two values.

Write B/C0=n(n+1)(n-1)/(ab(b+1)), which is >=4(n-1)/(b+1)>=4, and also >=(R/S)(n-1)/(b+1). At odd j, the negative part of the correction is at most

    2p u_j+(-alpha)_+ u_(j-1)
      <= C0 p (3K+4) V_(j-1)

because (-alpha)_+<=2pK+4p, L<=K. Since K>=8 this is at most 7/8 of the primary first term B K p V_(j-1). If V_(j-1)=0 at an odd index, the correction is nonnegative, by the explicit degree and top-coordinate cases above.

For even j with V_(j-1)>0 we need the sharper comparison

    V_(j-1) >= gamma K u_(j-2)/C0,                         (4)

where gamma=2/3 if S>=20, and gamma=1/2 if R>=16S. This concerns j>=2. For K>=S let t=j-2, so 0<=t<=L-1. The ratio is at least

    (K/S)^(t+1) 2^t (L-t)/(t+1).

When L>=19, 2^t (L-t)/(t+1)>=L-1: check t=0,...,5 at L=19 and use the linear dependence on L with slope at least one; for t>=6 use (L-t)(t+1)>=L and 2^t>=(t+1)^2. The latter follows at t=6 and by induction, since (t+2)^2<=2(t+1)^2. Thus the ratio is at least K(S-2)/S. When R>=16S, K>=4S and (2K/S)^t>=(t+1)^2, so the ratio is at least K L/S. For the balanced even case K=L>=19, t<=L-2, the ratio is at least

    2^t (L-t)(L-t-1)/(L(t+1)).

For t<=10, divide by L and note the resulting expression increases with L; the eleven integer inequalities at L=19 give >=2/3. For t>=11 use (L-t)(t+1)>=L, (L-t-1)(t+1)>=L-1, and 2^t>=(t+1)^3 (base t=11, then induction). The ratio is at least L-1. This proves (4).

The negative part at these even j is bounded by

    alpha_+ u_(j-1)+beta u_(j-2)
      <= K(n+1-p)(K+1+L/2) u_(j-2).

By (4), its ratio to the primary first term is at most

    (C0/B) ((n+1-p)/p) (3/2+1/K)/gamma.

For S>=20 this is at most (21/19)(3/2+1/19)/(4*(2/3)) < 7/8, using p>=b-1 and b>=S. In the highly imbalanced case it is at most 2(3/2+1/31)/(16*(1/2)) <7/8, using b>=3, K>=31. Thus the first primary term absorbs the negative correction with room to spare.

It remains to consider even j with V_(j-1)=0. When K>=S this only happens at j=d. If K=R then u_L=0, so no negative correction. Otherwise the ratio to the primary second term is bounded by

    (C0/B)(n+1-p)(K+1)/v0 * (S/(2K))^L.

For p=b-1, v0>=K. If S>=20 the bound is at most (K+2)/2*(S/(2K))^L <=(S+2)/2^S <7/8, using K>=S and monotonicity in K. For p=b and K=R-1, a>b, the sole case v0=0 has odd d and was already addressed. Otherwise v0>=1, S=b; the bound is at most (S+1)(K+1)/4*(S/(2K))^L <=(S+1)^2/2^(S+1) <7/8. In the highly imbalanced case, for both p values with K=R-1, v0>=K/2, and the bound is at most 8S/30^(S-1) <7/8. Here K>=15S, b+1<=2R, and the last bound decreases from S=2. Finally the balanced even case has the even j=S=L+1. Use u_L<=L u_(L-1)/2 and u_(L-1)/(C0 V_(L-1))<=L/2^(L-1). The ratio to the second primary term is at most

    (b+1)/4 * (3/2+1/K) * L/2^(L-1) <7/8

for b=S>=20, L=K=b-1 and v0>=K. All monotonic bounds here are immediate by comparing consecutive integers (or the derivative of (K+2)/K^L). Thus at every index the correction costs at most 7/8 of one positive primary term, except the already explicit positive/zero exceptional tops. Affine interpolation in p proves (3) throughout.

In particular for p<=b-1, all nonexceptional coordinates j>=1 are at least A B p V0/(8 K^S), and those with j>=2 are at least A B v0 V0/(8 K^S). For p=b, all coordinates in 1..D, apart from the two-sided exceptional top, are at least A B min(p,v0) V0/(8 K^S) when v0>0, or A B p V0/(8 K^S) when v0=0. This uses V_j>=V0 at every nonzero index in its admissible range.

## 3. Integer conductors

For completeness the exact integer carry lemmas from the two-cell-bottom proof are restated. Let an integer polynomial of degree D have normalized endpoint coordinates f_j at cap K>=2. The following conditions suffice for its full-degree unscaled word representation:

* Direct: f0>=0, f_j>=D(K-1) for 1<=j<=D.
* Constant stage: Q0>=0, Q1>=D Q0 and f_j>=D+(D-1)(K-1) for j>=2, where Q0,Q1 are ordinary coefficients.
* Two-sided: let X=Q(0), Z=(-1)^D Q(-K). Both are integers, Z congruent to (-1)^D X modulo K. If X,Z >=(K-1)^(ceil(D/2)+1) and f_j>=(D-1)(K+1) for 1<=j<D, the representation exists.

For the direct lemma first use the integral unimodular basis t^i(t+1)^(D-i). Reduce each signed coefficient at successively decreasing counts of t+1 modulo K, retaining the nonnegative residue and replacing K(t+1) with (K-1)t+(t+K). At a given layer the retained terms' contribution to any endpoint coordinate is at most K-1: the binomial probabilities from their different t-shifts have sum at most one. At j=0 the sum over layers is strictly less than (K-1) sum_(b>=1) K^(-b)=1. The final endpoint coefficients are integers and therefore nonnegative under the stated budgets.

For constant stage, pay Q0 by all-K words and at most D radix digit words with positive shifts <=K. Linear cost <=D Q0 (sum of reciprocals of the positive shifts), and each higher endpoint coordinate costs at most D since each digit word has total endpoint mass 1. Factor the remaining t and use direct carry. For two-sided carry, use at most K-1 copies of the mixed word with floor(D/2) shifts K-1 and the rest 1, to make both endpoint products divisible by K (the first product is a unit mod K). Each endpoint cost is at most (K-1)^(ceil(D/2)+1). Pay the remaining X/K by positive radix words multiplied by t+K and Z/K by reflected such words multiplied by t. Only the at most 2(D-1) digit words and the mixed word copies cost interior coordinates. Subtract, factor t(t+K), and use direct carry, since (D-1)(K+1)-(K-1)-2(D-1)=(D-2)(K-1).

All operations preserve the exact integer normalization, in contrast to multiplying the polynomial by a common denominator of its endpoint coordinates.

## 4. Infinite parameter regions

Let M=B V0/K^S. Since B>=binom(n,S), M>=(1/S) prod_(i=1)^S(1+i/R)>=1/S. Also A_p increases with p, A_3>=n^2/6, A_4>=n^3/24, A_6>=n^5/720.

**R>=16S.** For p=3, the exact ordinary coefficient ratio is

    Q1/Q0 = B/(2 C0)+(n+1-3p)/(2p)+sum_(i=R)^(R+S-2)1/i
            >= (n-8)/6 >= S+1=d.

Here p=3 implies v0>=K/2, even if p=b. For j>=2, (3) gives f_j>=n^2 K/(96S)>= (256/96)SK > SK+1, which suffices for the constant-stage conductor. There is no exceptional top in this regime for p=3 (the full-width dominated case p=b=3 with a<=3 cannot be imbalanced).

For p>=4, either v0>=p, or p=b,a<=b and the top factor t+K was removed. Thus f_j>=n^3 M/48 >= R^3/(48S)>= (256/48)SR for every remaining j>=1. This exceeds d(K-1). Direct carry applies.

**S>=136 and R>=8S.** If p=3 then p<=b-1; again Q1/Q0 >=(n-8)/6>=d, v0>=K(b-3), and f_j>=n^2 K(b-3)/(48S)>SK+1 for j>=2. For p>=4,p<=b-1 the direct bound n^3/(48S)>=(64/48)SR>d(K-1) applies.

**S>=136 and R<8S, p<=b-1.** Using log(1+y)>=y/(1+y), and R<8S,

    M >= (1/S) prod_(i=1)^S(1+i/(8S))
       >= exp((S+1)/18)/S
       > (19/18)^(S+1)/S >= 8(S+1)/S.

The last inequality holds at S=136 by exact integer powers and persists by the ratio 19/18>=(S+2)/(S+1). Since p>=3, every nonexceptional j>=1 has f_j>=n^2 M/16>=2dR>=2dK, using n^2>=4SR. This is ample for direct or two-sided interior budgets.

**S>=136, p=b.** Regardless of R, use A_p>=A_6 and the least positive coefficient in the primary linear factor at least 1. All required nonexceptional j>=1 have f_j>=n^5/(5760S)>=2dK; the last follows from R>=S>=136 and R^4>=11520 S(S+1). The zero top, where present, is factored.

For either positive exceptional top in these large-S regions, K>=135 and d<=K+2. The exact endpoint masses satisfy X=2p A U0>=K^K and Z=A beta (S-1)!>=K!, because U0>=R^(S-1), beta>=K and A>=1. For K>=135,

    K! >= (K/4)^(3K/4) >= K^((K+5)/2),

where the first inequality retains at least 3K/4 factors >=K/4, and the second follows from log_2 K>=7 and 7(K/4-5/2)>=3K/2. Both masses therefore exceed (K-1)^(ceil(d/2)+1). The two-sided conductor applies. This completes the infinite regions, including imbalanced and full-width extremes, with no shape-dependent limit argument.

## 5. Entire finite complement, exact interval certificates

The remaining parameter pairs have 2<=S<=135 and S<=R<16S. For each orientation with b>=3 split 3<=p<=b into intervals {3} if b>=4, [4,b-1] if b>=5, and {b}. On each interval the cap is fixed. The determinant bracket in (2) before multiplication by A_p is affine in p, and A_p is increasing.

The [standard-library exact checker](../sims/ErodedThreeRowFull16.py) first tries (3) for S>=20, using the least p and v0 on the interval and a lower binomial value A_min(p,6), or the actual A_p. In the constant-stage singleton case it uses (n+1-3p)/(2p)>=d; in the two-sided case it checks explicit lower bounds on both endpoints. These are exact cross-products of positive integers.

If that scalar certificate does not suffice, the checker computes the two affine endpoint vectors of (2) exactly. Every coordinate across the interval is bounded below by the minimum of the two ends before the increasing A_p factor. It checks all relevant conductor inequalities as integer cross-products using the lower A_p, including the affine ordinary coefficient inequality K Q1-d Q0 >= d(K-1)Q0 for the constant stage (equivalently Q1>=d Q0). In the factored full-width case, the reduced degree D=d-1 is used and the numerator of each endpoint is divided by K for the endpoint masses; its normalized coordinates are unchanged. If needed, an interval is bisected. Any uncovered singleton would require a full exact word construction, but there are none. No approximate linear programming or floating point is used.

The exact run with maximum S=135 gives:

    margin-direct   117141263
    interval-direct    339973
    margin-constant     55267
    margin-both          4350
    interval-both          61
    total            117540914
    blocks              825464
    remaining                0
    failures                []

These 117,540,914 triples are covered by explicit finite integer arithmetic certificates on 825,464 parameter blocks; this is a finite exhaustive bound argument, not 117 million separately enumerated word lists. The checker also compares (1) with the independent literal 3x3 Kreweras determinant at 1,296 positive-integer evaluations.

[Lean scalar core](../sims/ErodedThreeRowFull16.lean): twelve declarations checked with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, no sorry, standard axioms only. They cover affine interpolation, odd margin, ratio product, square/cube exponential bounds, finite ratio bases, large-imbalance mass and the geometric base at S=136. They do not purport to formalize the whole determinant/conductor theorem.

This completes the sharp cap for the entire stated three-row single-attachment family, beyond the previously proved bottom-row-length-two and width-cap results. Four or more rows and arbitrary lower straight diagrams still require upper constructions; the lower-core derivative theorem supplies the tie obstruction but not that upper proof. Independently review (2)-(4), the conductor and exact interval checker before promotion.
