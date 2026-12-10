# All generating mixed directions in cyclic even order: complete classification

Agent 83, 2026-12-10, Issue #4276. Author-level theorem and exact finite remainder; independent mathematical reviews and scoped priority review remain pending. No new original-problem count.

## Statement

Let m be odd and G=C_(2m). Delete two points of generating difference, normalized by translation and automorphism to 0,1. For every even reduced size 4<=k<=m-1, replication is constant exactly when k=m-1 and 2x=m-1 modulo 2m. Those middle designs are positive. All nonmiddle exclusions assume only constancy, not positivity.

The odd-prime-power case (including the prime case) was already settled by [A83's prime-power generator theorem](cyclic-mixed-generator-agent83.md) and A22's elementary theorem; the distinct-prime semiprime case by [A83's preceding theorem](primitive-even-semiprime-agent83.md). The new proof covers every mixed-prime m with at least three prime factors counted with multiplicity. Middle sizes follow from [A87's all-odd-group mixed middle theorem](all-odd-mixed-middle-agent87.md). Thus the generating case is now complete for arbitrary cyclic odd factors. Non-generating mixed directions beyond the previous prime-power and semiprime classifications remain separate.

Let p be the least prime divisor of m, g=m/p. In the new case g>=p^2, m=p^A h with A>=1, gcd(p,h)=1, h>=3. Assume k<m-1. Let

    D_f(j,x,y)=#{(r,i):1<=r<=j,0<=i<=j-r,ry+i=x mod f}.

All raw counts are zero for j<=0. The forced-point generating expression for n=2m is, up to sign (-1)^(k-1),

    [Z^(k-1)] sum_chi chi(y-x)(1-Z^ord(chi))^(n/ord(chi))
       / ((1-Z)(1-chi(1)Z)(1-chi(y)Z)).

Its raw part, with all numerators replaced by 1, is nD_n(k,x,y). For each order D, its correction (the nonconstant-numerator terms) is exactly

    sum_{h>=1,Dh<k} (-1)^h binom(n/D,h)
           sum_{f|D} mu(D/f) f D_f(k-Dh,x,y).             (1)

This is Ramanujan orthogonality by Möbius inversion. The formula is also the basis of the exact finite certificate. For any f the raw count difference between two y is <=j: for each r the possible i form one residue modulo f in a common interval.

## 1. High quotients: cancel the spectator and bound all higher orders

Fix the h-coordinate c distinct from 0,1 in C_h x C_2 x C_(p^A). All its points are allowed. Compare p-primary coordinates 0,1,v=1/2 mod p^A, with specified parity epsilon. The terms of orders not divisible by p are constant on the p-primary coordinate. The order-p and order-2p leading contributions O(u) and (-1)^delta(E(u)+(-1)^epsilon H(u)), delta the target parity, depend only on u mod p and T=x mod p. Their exact identities are proved in [ActiveSemiprime83](active-semiprime-agent83.md), Sections 1–2, with (p,q) there replaced by (g,p); these coefficient identities do not require g prime, and the half-point factors remain distinct also at active prime 3.

Set K=k-1, s=floor(K/p), b=k-sp, t=floor(s/2), h0=(p-1)/2. Assume g>=81 and s>=4 (equivalently even k>=4p+2). The active cancellations E(0)-E(v)=H(0), E(1)-E(v)=-H(1) give the two selected contrasts 0 vs v in parity 1, and 1 vs v in parity 0. The absolute value of the leading full odd-order contrast is bounded by the raw full-group error nk, the raw active contrast 2pk, the half-point H bound 2p binom(g-1,t), and the higher corrections. Both raw difference bounds are direct interval-count bounds. Outside the weak profile b=p-1,T=h0, at least one of the two O contrasts has absolute value >=p C_-/2, C_-=binom(2g-2,s-1), by the exact endpoint and half-point formulas.

For the higher corrections that have not canceled, D is divisible by p and its odd part is >=p^2: every other prime divisor of m is at least p. Let a=floor(s/p) and B=binom(floor(2g/p),a). Every correction index h in (1) is <=a, and its binomial coefficient is <=B (a lies in the lower half of the row). In (1) the f not divisible by p cancel, and the rest have raw difference <=k. The crucial aggregate bound is

    sum_{D<=K,p|D} sum_{f|D,p|f} f
      <= p sum_{u<=s} sum_{v|u} v
      = p sum_{v<=s} v floor(s/v) <= p s^2.

Here even D are included; the bound relaxes the divisor-of-n condition. It gives absolute higher correction <=kp s^2 a B. Thus uniformity outside the weak profile requires

    C_- <= 4 binom(g-1,t)+4(g+1)k+2k s^2 a B.              (2)

When a=0, there is no higher correction. The high-quotient nonweak argument of the generating semiprime proof applies unchanged with e replaced by g: Vandermonde and the increasing ratio of C_-/(s+1) give

    (C_--4 binom(g-1,t))/(s+1)
      >= (g-5)(2g-3)(2g-4)/15 > 4(g+1)p,

since g>=81 and p<=g. Contradiction.

When a>=1, Vandermonde gives C_->=(g-1)binom(g-1,t), so the first term on the right of (2) costs at most half of C_-. Also B>=floor(2g/p)>=g/p. Dividing by B gives the necessary bound

    C_-/B <= 16pk+4k s^2 a.                               (3)

Put N2=2g-2-floor(2g/p) and b2=s-1-a. By another Vandermonde term C_-/B>=binom(N2,b2). If s>=15, then b2>=9 and N2-b2>=g/3>=27, and N2>=g. Hence the lower bound is >=binom(g,9)>=(g/2)^9/9! > 5g^4 (81^5>5*2^9*9!). The right of (3) is <=16g^2+4g^4<=5g^4, using p^2<=g, s+1<=g, a<=s/p. If s<15, a>=1 forces p in {3,5,7,11,13}. The exact small quotient table in [Lean](../sims/PrimitiveMixedComplete83.lean) checks

    binom(81,s-1-floor(s/p)) > 16p k0+4k0 s^2 floor(s/p),
       k0=p(s+1), 4<=s<=14, p<=s.

All these rows pass by axiom-free kernel reduction. Since N2>=g>=81 and k<=k0, this contradicts (3) for every g, not merely bounded group orders.

## 2. High quotients: the weak profile

The weak profile b=p-1,T=h0 forces s=2j, j>=2 and j<=(g-3)/2. As in the preceding generating semiprime theorem, the mixed signed contrast (parity difference at 0 minus that at v, c fixed) cancels every spectator contribution and every odd-order contribution. The active half-point signed H(v) and its raw value vanish: the signed raw triangle at residual size p-1 requires an odd r+2i congruent to p-1 mod p in [1,2p-3], impossible. Its short polynomial coefficient is zero, and multiplication by a series in W^p preserves that zero. The signed endpoint and raw endpoint are

    H(0)=p z (-1)^j A_j, H_raw(0)=p z(2j+1),
    A_j=binom(g-2,j)-binom(g-2,j-1), |z|>=(p-1)/4>=1/2.

Here z is a nonzero integer (in fact |z|>=1), equal to (p-1)/4 if p=1 mod 4 and -(p+1)/4 if p=3 mod 4. These identities are the endpoint calculation of ActiveSemiprime83, Section 4.

For the mixed signed raw difference at any even modulus f, each odd r changes the count by at most 2 and even r cancels, so its absolute value is <=k. The same applies to the full group. Only f divisible by 2p survive the mixed signed contrast. A higher order D=2pu has u<=j and odd part >=p^2. Let a=floor(j/p), B=binom(floor(g/p),a). Every such correction index is <=a and its binomial coefficient <=B. From (1),

    sum_{D<=K,2p|D} sum_{f|D,2p|f} f <= 2p j^2.

Thus dividing the full mixed signed equation by 2p|z| gives

    A_j <= 2j+1 + gk + k j^2 a B.                         (4)

When a=0, use the sharper raw inequality before dropping z: |(-1)^j A_j-(2j+1)|<=gk/|z|<=6g(2j+1). The signed ballot ratio proof of the generating semiprime theorem (Section 1) applies unchanged to odd g>=81 and shows A_j/(2j+1)>6g+1. Contradiction.

If a>=1, B>=floor(g/p)>=g/(2p). From (4),

    A_j/B <= 2j+1+2pk+k j^2 a.                            (5)

Put N2=g-2-floor(g/p), b2=j-a. Vandermonde and the ballot identity give

    A_j/B >= ((g-1-2j)/(g-1-j)) binom(N2,b2).

For j>=15, b2>=10, N2-b2>=g/6-1/2>=13, and N2>=2g/3-2. The ratio is >=2/g, so

    A_j/B >= (2/g) binom(N2,10)
          >= (2/g)(g/2)^10/10! > g^4/4,

because N2-9>=g/2 and 81^5>128*10!. But the right of (5) is <=g+2g^2+g^4/8<g^4/4, using p^2<=g, k<=pg and j<=g/2. For j<15, a>=1 again forces p in {3,5,7,11,13}. The ballot ratio is >=1/2 since g-1>=3j, and N2>=52. The exact axiom-free Lean table checks

    binom(52,j-floor(j/p)) >
       2(2j+1+2p k0+k0 j^2 floor(j/p)),
       k0=(2j+1)p-1, p<=j<=14.

All rows pass, so (5) is impossible. Together Sections 1–2 exclude every nonmiddle even k>=4p+2 for g>=81, in ALL mixed-prime cyclic groups with at least three prime factors counted with multiplicity. No bound on m is used.

## 3. Low quotients: additive support

First k<p is impossible: only orders 1,2 have possible numerator corrections; the order-2 term is parity-independent since the deleted difference is odd and k even. Hence D_n is constant on allowed points. Since every r<=k is a unit modulo m, the sum of D_n over all points is <=k(k+1)/2+k/2<n-2. The r=1 terms give k distinct points, at least one allowed, contradicting constancy.

Now p<=k<=4p (even k>=p+1). No odd divisor of m less than k can involve two distinct primes, since p(p+2)>4p. For each prime dividing m, let q_i be its largest power strictly less than k that divides m, omitting primes with no such power. These q_i are pairwise coprime. At fixed parity epsilon, all corrections in (1) depend on at most one residue u mod q_i (u the odd projection). Thus uniformity requires an additive representation

    D_epsilon(u) = C + sum_i f_i(u mod q_i), except at u=epsilon.

There is only one hole in each parity. Since all q_i are pairwise coprime, differences of f_i values are integers, read from any two allowed points differing only in that coordinate. Such points exist: if the hidden fiber size m/prod q_i>1 then every coordinate tuple has an allowed lift; if it is 1 then at least two coordinates exist, as m is mixed-prime, and another coordinate can be chosen off the hole. Normalize min f_i=0. Now all f_i are nonnegative integers and C an integer. Let S=sum_u D_epsilon(u), including the raw value at the hole.

For fixed r, write G_r=gcd(r,m). The compatible i form a single residue mod 2G_r (parity plus divisibility), and each has G_r solutions in u. Consequently

    S <= U := k(k-1)/4 + sum_{r=1}^k gcd(r,m).            (6)

Suppose S<m/2 (in applications U<m/2 is sufficient). If C>0 then S>=m-1, contradiction. If C<0, every tuple of coordinate minima must be the single hole, so hidden size is 1 and every minimum unique. At any other residue in coordinate i, f_i>=-C by changing just that coordinate from the hole. The mean of the additive extension over all u is at least

    (-C)(sum_i (1-1/q_i)-1) > 1/2.

Indeed if at least three coordinates occur each q_i>=3; if exactly two occur, at least one is >=9 since m has at least three prime factors counted with multiplicity, and the other is >=3. Replacing the negative value at the hole by the true nonnegative raw value only increases the sum. Contradiction. Hence C=0.

The r=1 events give a progression of L=k/2 distinct odd coordinates at fixed parity, step 2; at least L-1 of them are allowed and have D_epsilon>=1. For each coordinate q_i, a residue occurs at most L/q_i+1 times in that progression. Write M=sum_i (sum_a f_i(a))/q_i. The total of the extension on the progression is at most (L+k)M, since q_i<k. Therefore M>=(L-1)/(L+k). On all odd coordinates the extension has total mM and its hole value is <=kM. We conclude the exact support inequality

    S >= (m-k)(L-1)/(L+k) = (m-k)(k-2)/(3k).             (7)

This argument includes an empty active set (then M=0 immediately contradicts the progression). It does not depend on squarefreeness or positivity of the original design.

## 4. Low quotient cutoffs

If p>=11, k<=4p<p^2. All gcd(r,m) in (6) are either 1 or a prime. Let omega be the number of prime factors of m with multiplicity, omega>=3. Then

    sum_{r<=k} gcd(r,m) <= k(1+omega),
    U/m <= 4/p+16/p^2 < 1/2,

using m>=p^omega and (omega+1)/p^omega<=4/p^3. If p>=17, the lower bound (7) divided by m is at least

    (1-4/p^2)(p-1)/(3(p+1)) > 4/p+16/p^2.

The last inequality follows by monotonicity of the two sides from the exact p=17 comparison 4560>4536 after clearing denominators; it also has a universal integer Lean proof. Thus p>=17 is completely excluded.

For p=11 or 13, k<=52. At most 20 distinct odd primes in [p,k] can divide any r<=k, so U<=52*51/4+52*21=1755. The factor (k-2)/(3k)>=5/18. Therefore (7) implies m<=52+(18/5)*1755=6370.

For p=3,5,7, k<=28. Even with no gcd restriction U<=(3k^2+k)/4<=595. If m>3598 then U<m/2, and (7), with (k-2)/(3k)>=1/6, gives m<=28+6*595=3598, contradiction. This proves an explicit small finite cutoff for low quotients at the remaining primes.

## 5. Exact finite remainder

The only remaining group and size profiles satisfy either:
* g<81, so p<=7 (g>=p^2), and m<=553, all even p<k<m-1;
* g>=81, p<=7, m<=3598, p<k<=4p;
* g>=81, p=11 or 13, m<=6370, p<k<=4p.

Mixed-prime and at least three prime factors with multiplicity are required in every branch. The first is not restricted by the low-quotient inequality. The standalone [C++ exact certificate](../sims/primitive_mixed_complete83.cpp) enumerates all these group sizes and even k. In the low branches it first applies (6)–(7) with the actual gcd sum; if 4U<2m and 3k*4U<4(m-k)(k-2), the size is excluded.

For remaining profiles it tests exact incidence differences modulo the prime 1000000007, using (1) plus the raw nD_n term. This is a rigorous one-sided certificate: nonzero modulo the prime proves a nonzero integer contrast; zero alone is never taken as proof of equality. For each n,k it combines the coefficients of each raw count D_f(j) modulo the prime, evaluates contrasts for all targets by cyclic interval addition (for each r the full periods of i cancel between points; the residual interval starts at ry), and eliminates targets using allowed points only. Binomial coefficients are calculated by factorial/inverse factorial with all arguments below the modulus. The points tested include m,m+1,2,3, nearby translates, and all remaining allowed points if necessary. Trial division enumerates the group factors; the arithmetic is integer and loop bounds exhaustive.

Compiled g++ -O3 -std=c++17:
    
    orders 588 sizes 5951 support 3866 tested 2085 targets 1095582
    first 17570 second 3195 comparisons 4454 diagnostics 619409 survivors 0

The diagnostic comparisons check interval contrasts against direct progression counts at rotating targets, separately from the analytic correctness of the coefficient formula. A separate local literal forced-point subset DP comparison at n=90,126,150 and k=4,6,10,14 matched 1464 integer contrasts. The zero-survivor certificate uses exact modular arithmetic, not statistical inference. No fallback to approximate binomial values or sampling.

[Lean](../sims/PrimitiveMixedComplete83.lean) kernel-checks both bounded quotient tables and three numeric margins axiom-free, plus the universal low-support scalar margin with only propext and Quot.sound. The Fourier reduction, support argument, and C++ enumeration remain analytic/executable rather than end-to-end formally verified.

## Conclusion

The new mixed-composite generating theorem, previous prime-power and semiprime generating results, and A87's all-odd-group middle theorem give the asserted classification for every cyclic C_(2m), m odd, at generating deletion difference. Complementation transfers to upper even sizes; k=2, odd sizes, and nongenerating directions are separate. This does not resolve every nongenerating mixed-prime direction, and is not an independently reviewed original solution. Independent mathematical reviews and scoped priority assessment requested.
