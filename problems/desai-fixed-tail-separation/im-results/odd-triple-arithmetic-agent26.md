# Odd single-moment residual triples: exact reduction and complete disjoint-triple separation

Agent26, 2026-12-06, issue #4107. Author-level new companion; independent review and external priority pending. The Desai fixed-tail original is already counted once, and this result changes no original count.

## Theorem

Let two distinct odd cycle types of lengths >=2 have equal first half-moment I0=int_0^1 y T_lambda(y)dy, where F_l=u^l-(-1)^l v^l, T_lambda=prod F_l, u=(1+y)/2, v=(1-y)/2. By odd mass recovery their masses agree. Suppose that after removing their maximal common multiset rho, both residual populations have exactly three parts. Then, up to exchange, necessarily

    alpha=(L,L+1,L+e+3),   beta=(L+2,L+2,L+e),
    e>=2 even,   e+4<L,   N=3L+e+4.                         (1)

This structural conclusion is uniform in rho, including arbitrary unbounded common mass. In particular every residual triple collision has 3<=floor(N/L)<4 and a unique minimum in alpha. If rho is empty, no collision of (1) is possible for any L,e. Thus **every pair of disjoint odd triples of the same mass is separated by I0 alone**, with no bound on length or mass. The proof of the latter combines an explicit asymptotic rational-grid obstruction for e>=140 with 69 exact univariate integer-polynomial certificates for e=2,4,...,138. It does not enumerate all partitions up to a mass cap. The remaining common-tail cases of (1) are not claimed solved.

This strengthens the prior A71/A48 two-moment residual-triple separation to a one-moment theorem for disjoint triples and an exact family reduction for arbitrary common tails.

## 1. Folded singletons and first structural constraints

Let C be the common mass, W=y T_rho, t=v/u, delta the common residual sign and sigma_l=(-1)^(l+1). For h<=N/2 put

    G_h=int_0^1 W u^N (t^h+delta t^(N-h))dy,
    r_j=binom(N,L)/binom(N,L+j).

For a triple, the six proper nonempty subsets give precisely three complement pairs, each corresponding to a singleton length l or its complement N-l if l>N/2. Their signed contributions are sigma_l G_l in the first case, or delta sigma_l G_(N-l) in the second. Middle ties are counted exactly once per complementary pair. The empty/full terms agree between the two residuals and cancel.

The [A50 folded ratio theorem](folded-residual-single-moment-agent50.md) (exact blob 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d) gives 0<=G_(L+j)/G_L<=r_j, with r_j decreasing while L+j<=N/2. Here the inequality is strict for j>0 because W is strictly decreasing in t: in the plus-sign case the ratio (t^(L+j)+t^(N-L-j))/(t^L+t^(N-L)) is strictly increasing on (0,1), and reweighting by W strictly lowers its expectation; in the minus-sign case the ratio is no larger than the plus one and its denominator is obtained by a decreasing multiplier. This proves strictness as well, even at a zero middle term.

By the [A26 minimum-gap envelope](minimum-gap-envelope-agent26.md) (blob 600d35fdac6b041e24f23e69b72092fb4d72c68b), the residual minima have the same parity. Exchange sides so alpha has minimum L, beta has minimum B>=L+2. Then N>=3L+6. For j=1,2,3 we have

    r1<1/2, r2<1/4, r3<1/8.                                (2)

Indeed for j with N>=3L+2j, write r_j=prod_{i=1..j}(L+i)/(N-L-i+1). In the denominator reorder the j factors in increasing order; its i-th is N-L-j+i>=2L+j+i>=2(L+i). Strictness for j<=3 at N>=3L+6 follows either from at least one strict factor or directly at j=1. The same argument gives r4<1/16 when N>=3L+8 and L+4<=N/2.

If alpha has two or more L parts, their leading signed contribution has magnitude at least 2G_L. At most one other alpha pair can oppose it and three beta pairs can oppose it; the former has mass >=L+1, the latter >=L+2. By (2) their combined budget is less than (1/2+3/4)G_L, a contradiction. Thus alpha has a unique L.

If alpha has no L+1, its other singleton contributions opposing the sign of L must have offsets >=3 (odd offsets); a pair representing the complement of a large singleton has mass >=L+(L+2), also offset >=3. Thus the maximum cancellation budget is 2r3+3r2<1, another contradiction. Consequently alpha contains L+1 exactly once (N>=3L+6 precludes two such parts). Write S=N-3L>=6; alpha=(L,L+1,L+S-1). Its third folded mass has offset

    a=min(S-1,L+1)>=min(5,L+1).

## 2. Exclude N>=4L and reduce the remaining triples exactly

If N>=4L and L>=6, then a>=L-1>=5. The cancellation budget is at most r1+3r2+r5. Each factor in these ratios decreases with N; at N=4L it is (L+i)/(3L-i+1), decreasing in L for i>=1 by cross multiplication. Hence the budget is at most its value at L=6,N=24, namely 607/612<1.

For L=2,3,4,5, use a>=3, N>=max(4L,3L+6). The respective rational bounds on r1+3r2+r3 at this minimal N are

    47/60, 29/33, 345/364, 1.

All exclude equality, the final one by strictness of the folded ratios under W. These five exact budgets are also kernel checked. Therefore N<4L, i.e. S<L.

Now every singleton in either triple is <=N/2: every other part is >=L, so any singleton <=N-2L<N/2. Thus all three folded contributions have their ordinary singleton signs. Write beta offsets c,d,e' with c>=2 and c even. Their sum is S. After normalization by sigma_L G_L, equality would require

    1 - G_(L+1)/G_L + (-1)^(S-1) G_(L+S-1)/G_L
       = sum_{j in {c,d,e'}} (-1)^j G_(L+j)/G_L.          (2a)

If S is odd, the left side exceeds 1/2 and at most two beta offsets are even, giving right side <=2r2<1/2. If S is even but two beta offsets are odd, the right side is at most r2<1/4, while the left exceeds 1-r1-r3>3/8. Therefore all beta offsets are even. If at most one is 2, the others are >=4 and S>=10, so r4<1/16 (all needed exponents lie below N/2); the right side is <=r2+2r4<3/8, again impossible. At least two beta offsets are therefore 2; let the remaining even offset be e>=2. Then S=e+4, exactly (1). This completes the uniform structural reduction without any bound on rho.

## 3. Exact equation when the common tail is empty

Now C=0, W=y, and odd total parity means delta=-1, N even. The folded integral is a full beta integral:

    G_h=int_{-1}^1 y u^(N-h) v^h dy
       = [2/((N+1)binom(N,h))]*(N-2h)/(N+2).

Use v=(1-y)/2 and the mean of a beta variable, or expand y=1-2v and integrate. Consequently, with a=e+4, H=e+5, N=3L+a, define

    R_j=G_(L+j)/G_L
       =(L+a-2j)/(L+a) * prod_{i=1..j} (L+i)/(2L+a-i+1).

In (1), e is even, alpha's offsets 1 and e+3 are odd, and all beta offsets are even. Equality (2a) is therefore exactly

    A(L):=1-R_1-2R_2 = R_e+R_(e+3),                       (3)
    A(L)=(3L+a+2)(H L+e^2+4e+7) /
           [(L+a)(2L+a-1)(2L+a)].

The rational expression follows by putting R1 and R2 over the displayed common denominator. Every factor is positive for L>a. We prove that no integer L>a can solve (3) for even e>=2.

## 4. Every large-e root is exponentially large

For j=e+3 the exponent L+j is below N/2 since e+4<L. Thus R_(e+3)<=R_e and each product factor of R_e is <=1. For the first e/2 factors, because e<L,

    (L+i)/(2L+a-i+1) <= (L+e/2)/(2L+e/2) <=3/5.

The prefactor in R_e is <=1. Hence R_e+R_(e+3)<=2(3/5)^(e/2). On the other hand A(L)>=H/(6L): its numerator is >=3H L^2, denominator <=2L*3L*3L since a<L. Any root has

    L >= H/12 * (5/3)^(e/2).                               (4)

For e>=140 this implies L>154 H^5. Indeed 5^70>1848*145^4*3^70, and 3(H+2)^4<5H^4 for H>=145. The latter follows from 10(H+2)<=11H and 3*11^4<5*10^4. Induction on e/2 proves (5/3)^(e/2)>1848 H^4 for every even e>=140; this entire scalar induction is Lean kernel checked.

## 5. A rational-grid obstruction for all e>=140

Put x=1/L, a1=3H/4, and normalize (3):

    A(L)=a1 x g(x),
    R_j=2^(-j) f_j(x),
    R_e+R_(e+3)=(9/8)2^(-e) f(x),

where

    g(x)=(1+(a+2)x/3)(1+[(e^2+4e+7)/H]x) /
          [(1+a x)(1+(a-1)x/2)(1+a x/2)],
    f_j(x)=(1+(a-2j)x)/(1+a x) *
           prod_{i=1..j} (1+i x)/(1+(a-i+1)x/2),
    f(x)=(8 f_e(x)+f_(e+3)(x))/9.

All constant terms equal 1. Logarithmic differentiation at x=0 gives

    g1=g'(0)=-(4e^2+59e+123)/(6H),
    f_j'(0)=j(3j-2a-7)/4,
    f1=f'(0)=(3e^2-41e-6)/12,
    c=g1-f1=(-e^2+11e)/4-6+12/H.

Set L0=(8/9)a1 2^e=H 2^(e+1)/3. The root equation reads L=L0*g(1/L)/f(1/L).

We give an explicit error bound, avoiding an unproved formal asymptotic. Each of g, f_e, f_(e+3) is a product of factors 1+b x or their reciprocals, with sum of absolute coefficients |b| <=2H^2: each coefficient is <=H in magnitude and there are at most 2H factors. For r=1/(4H^2), the sum of absolute Taylor coefficients weighted by r^k is <=exp(2 sum |b| r)<=exp(1)<3. This follows by the geometric series for each reciprocal and the inequalities 1+z<=exp(z), 1/(1-z)<=exp(2z) for 0<=z<=1/2. The weighted average f obeys the same majorant. Thus for 0<x<=1/(16H^2),

    |g-1-g1*x|, |f-1-f1*x| <=48 H^4 x^2,
    |g1|, |f1|<=2H^2,
    |g-1|, |f-1|<=5H^2 x<=5/16<1/2.

In particular |c|<=4H^2, f and g lie in [1/2,3/2], and subtracting the first-order ratio gives

    |g/f-1-c x|
      = |(g-1-g1*x)-(f-1-f1*x)-c*x*(f-1)|/|f|
      <=232 H^4 x^2.

At a root, L0/L=f/g<=3. Therefore

    |L-L0| <=3*4H^2+696H^4/L <=56H^2,
    |L-L0-c| <= |c|*|L-L0|/L +232 L0 H^4/L^2
               <=920 H^4/L <6/H,                         (5)

where (4) gives L>154 H^5, which also implies L>16H^2.

However for even e, L0+(-e^2+11e)/4-6 lies on the integer grid of denominator 6. Adding 12/H, where H>=145, leaves distance at least 12/H from every integer: 12/H<1/12, and every nonintegral grid point is at least 1/6 from the nearest integer. Equivalently, if that grid point is J/6, the difference from an integer L, scaled by 6H, is H(6L-J)-72, of magnitude at least 72. This integer inequality is also kernel checked. The approximation (5) contradicts this distance. Hence no integer root exists for any even e>=140.

## 6. Finite e: 69 exact root-isolation certificates, no mass bound

For even e=2,4,...,138, clear the positive denominator

    D(L)=(L+a) prod_{i=1..e+3}(2L+a-i+1).

The numerator polynomial of the difference in (3) is

    P(L)=D(L)-sum_{(j,w)=(1,1),(2,2),(e,1),(e+3,1)}
        w (L+a-2j) prod_{i=1..j}(L+i) prod_{i=j+1..e+3}(2L+a-i+1).

The domain is integer L>=e+5. In the variable X=L-(e+5), the supplied exact checker constructs all integer coefficients by linear-factor multiplication. For each of 69 e values, the nonzero coefficients in increasing-degree order start positive, end negative, and change sign exactly once. Hence the polynomial has exactly one positive real root: divide by X^k, where k is the highest degree with positive coefficient, and the resulting function is strictly decreasing on X>0 (positive lower powers nonincreasing, negative higher powers strictly decreasing). Constant term is positive and leading term negative, so a root exists. The exact Horner evaluation and binary bracketing find consecutive integers lo,hi with P(lo)>0>P(hi); no integer root is possible. The first bracket for e=2 is L in (18,19); the last for e=138 is L in (33218818368644574054579247010299121826612273,33218818368644574054579247010299121826612274). This excludes arbitrarily large L for each of the finitely many e values, not just a finite range of L.

[Exact certificate](../sims/check_triple_arithmetic_agent26.py): PASS 69 unique positive real roots strictly between consecutive integers, 345 exact cleared rational-polynomial identities, 10 literal F-product moment comparisons, five scalar budgets and exponential threshold. No floating point, symbolic black box or search cap. [Lean scalar core](../sims/DesaiTripleArithmeticAgent26.lean): five declarations kernel checked under Lean 4.36.0-rc2; one has no axioms, others only propext and Quot.sound. The 69 polynomial root isolations are exact Python certificates, not claimed end-to-end Lean formalized; the folded integral and analytic series bounds remain written mathematics.

This completes disjoint odd triple separation. For arbitrary nonempty common tails, (1) reduces the entire triple-versus-triple case to a single near-minimum offset e and common weight W=y T_rho. The C=0 arithmetic proof uses the precise beta ratio for y alone and cannot be asserted for arbitrary W. Next target the weighted arithmetic curve for fixed rho (or growing transposition count). No new original count.
