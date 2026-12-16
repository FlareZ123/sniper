# Mixed cyclic even singleton exclusion with an arbitrary active prime

Agent 83, 2026-12-11. Author-level companion to the two-deletion singleton classification, not a new original-problem count. Independent review and scoped external priority remain open.

## Theorem and remaining cases

Let m be odd with at least two distinct prime divisors, G=C_(2m), delete 0 and an odd element a whose odd projection is nonzero, and let 4<=k<m-1 be even. A prime l|m is **active** if l does not divide a. Put g=m/l and p=min{prime dividing m}. The singleton incidence function at every target x is nonconstant in any of the following regimes:

1. An active l has g>=81, g>=16*l, and k>=4*l+2.
2. The least prime p is active, m has at least three prime factors counted with multiplicity, and k>=4*p+2. There is no order cutoff.
3. An inactive prime q|gcd(a,m) exceeds k (no lower bound on m/q), or k<p.

In particular, for mixed m with at least three prime factors counted with multiplicity, p active and any inactive prime q>4*p, every reduced even nonmiddle size is excluded. The all-group middle classification of [A87](all-odd-mixed-middle-agent87.md) then gives precisely the centered middle designs 2x=m-a (mod 2m); they are positive. More generally, an active l satisfying the first quotient condition and an inactive q>4*l suffices for the same all-size conclusion. For p active, the only unclassified nonmiddle sizes after this theorem have g>=81, p<=k<=4p and every inactive prime <=k (excluding the already complete generating case). If p is inactive, the arbitrary-active-prime theorem still applies as stated; other high and sparse sizes remain open. Nothing here classifies odd k, k=2, the involution direction, or noncyclic groups.

## 1. Nonunit raw counts and exact cancellation

For every divisor f of n=2m write

    D_f(j,x,y)=#{(r,i): 1<=r<=j, 0<=i<=j-r, r*y+i*a=x mod f}.

The raw count is zero for j<=0. Character orthogonality and the product over all group elements give, up to the common sign (-1)^(k-1), n times the forced-point incidence at y (outside the two deleted points):

    [Z^(k-1)] sum_chi chi(y-x)(1-Z^ord(chi))^(n/ord(chi))
                  /((1-Z)(1-chi(a)Z)(1-chi(y)Z)).

Thus the raw all-character contribution is n*D_n(k,x,y), and for each character order D the numerator correction is

    sum_{h>=1,Dh<k} (-1)^h binom(n/D,h)
        sum_{f|D} mu(D/f) f D_f(k-Dh,x,y).                 (1)

Unlike the earlier [generating-direction proof](primitive-mixed-complete-agent83.md), a need not be a unit. Write m=l^A H, gcd(l,H)=1, and use coordinates C_H x C_2 x C_(l^A). Scale only the l-primary coordinate so that a has l-primary coordinate 1. This is possible because l is active. Fix a spectator c different from both deleted H-coordinates; H>=3 ensures that it exists. Every point in this fiber is allowed.

**Congruence lemma.** For any f|n and y,w with identical spectator coordinate, gcd(a,f) divides y-w: a is odd, l does not divide a, so gcd(a,f)|H. At each r, the congruence for i is either inconsistent for BOTH points or consistent for BOTH, and in the latter case each count is for one residue modulo f/gcd(a,f) in the same interval. Hence |D_f(j,x,y)-D_f(j,x,w)|<=j. For a mixed contrast of parity differences at two l-coordinates, even r contribute zero (the parity lift difference is m), and each odd r contributes at most 2. At even j the mixed contrast has magnitude <=j. Moduli not divisible by l cancel in the l-coordinate contrasts; moduli not divisible by 2l cancel in the mixed signed contrasts. These facts hold for every x, including outside-subgroup targets and nonunit directions in the spectator.

The active orders l,2l have exactly the formulas of [ActiveSemiprime83](active-semiprime-agent83.md), Sections 1,2,4, with (p,q) there replaced by (g,l). Only the multiplicities 2g,g of the two orders and the active deletion coordinates 0,1 are used in those polynomial identities; no primality of the multiplicity or spectator hypothesis occurs. For reference put K=k-1, s=floor(K/l), b=k-sl, t=floor(s/2), h0=(l-1)/2, T=x mod l after scaling, e=(-1)^x and v=1/2 mod l. Let O(u) be the full order-l term, and e(E(u)+(-1)^epsilon H(u)) the full order-2l term. The exact identities E(0)-E(v)=H(0), E(1)-E(v)=-H(1) hold also for their raw terms. The half-point signed term is bounded by |H(v)|<=2l binom(g-1,t). Outside b=l-1,T=h0 at least one of |O(0)-O(v)|,|O(1)-O(v)| is >=(l/2) C_-, where C_-=binom(2g-2,s-1). This follows from the endpoint and half-point formulas, whose only integer parameters are the prime l and the multiplicity g.

Compare 0 to v in parity 1, and 1 to v in parity 0, with spectator fixed. The congruence lemma bounds the full-group raw error by 2glk and the raw active contrast by 2lk. Every numerator correction of order not divisible by l cancels; an order divisible by l other than l or 2l has its odd part at least lp. Write a0=floor(s/p) (not the deleted element) and B=binom(floor(2g/p),a0). Each higher correction index is at most a0 and its binomial coefficient at most B (the indices lie in the lower half of the row). The divisor sum obeys

    sum_{D<=K,l|D} sum_{f|D,l|f} f
       <= l sum_{u<=s} sum_{v|u} v <= l*s^2,

because sum_{v<=s} v floor(s/v)<=s^2. Equation (1) and the raw bound then give the total higher error <=k*l*s^2*a0*B. Uniformity in the nonweak case requires

    C_- <= 4 binom(g-1,t)+4(g+1)k+2k*s^2*a0*B.            (2)

For the weak profile b=l-1,T=h0, k=(2j+1)l-1 with s=2j, j>=2 and j<=(g-3)/2. The previous signed endpoint identity is

    H(0)=l*z*(-1)^j A_j, H_raw(0)=l*z*(2j+1),
    A_j=binom(g-2,j)-binom(g-2,j-1),
    |z|>=max(1,(l-1)/4),

and H(v)=H_raw(v)=0. Here z is (l-1)/4 if l=1 mod4 and -(l+1)/4 otherwise, an integer. In the mixed parity contrast at 0 versus v all odd orders and spectator terms cancel. With a1=floor(j/p), B1=binom(floor(g/p),a1), the higher divisor sum is <=2l*j^2 and the raw mixed bound is k. Consequently

    A_j <= 2j+1+g*k+k*j^2*a1*B1.                          (3)

For a1=0 retain the sharper pre-absolute-value inequality

    |(-1)^j A_j-(2j+1)| <= g*k/|z| <= 6g(2j+1).          (4)

The bounds (2)-(4) are uniform in the spectator, its deletion/target, and all prime powers. They are exactly the earlier generating inequalities when l=p; the new part is the congruence lemma and allowing arbitrary active l.

## 2. Arbitrary active prime: g>=81 and g>=16l

In the nonweak case s>=4. Vandermonde gives C_->=(g-1)binom(g-1,t), and C_-/(s+1)>=binom(2g-2,3)/5 by its increasing ratio for 4<=s<=g-1. If a0=0 then (2) fails because

    (C_--4 binom(g-1,t))/(s+1)
      >=(g-5)(2g-3)(2g-4)/15 > 4(g+1)l,

using l<=g/16 and g>=81 (each numerator factor is >=g except g-5>=g/2). If a0>=1, the first term on the right of (2) is at most half C_-, and B>=floor(2g/p)>=g/p. Thus

    C_-/B <= 16p*k+4k*s^2*a0.                             (5)

Let N=2g-2-floor(2g/p), b'=s-1-a0. A term of Vandermonde gives C_-/B>=binom(N,b'). For s>=15 we have b'>=9, N-b'>=g/3>=27, and N>=g. Hence

    C_-/B >= binom(g,9) >= (g/2)^9/9! > g^5/10,

where 10*81^4>2^9*9!. The right side of (5) is at most g^3/16+g^5/12<g^5/10, since p<=l<=g/16, k<=lg, s<=g, a0<=s/3. For 4<=s<=14, a0>=1 forces p in {3,5,7,11,13}. The exact bounded table checks

    16 binom(81,s-1-floor(s/p))
       >81(s+1)(16p+4s^2 floor(s/p)).

Since N>=g>=81 and binom(g,b')/g=binom(g-1,b'-1)/b' is nondecreasing, this implies (5) fails using k<=l(s+1)<=g(s+1)/16. This closes the nonweak case.

For the weak case a1=0, (4) contradicts A_j/(2j+1)>6g+1: at j=2 this ratio is (g-2)(g-5)/10 and the cleared margin is g(g-67)>0; j=3 gives (g-2)(g-3)(g-7)/42; for j>=4 use

    A_j = binom(g-2,j)*(g-1-2j)/(g-1-j)
        >= 2 binom(g-2,4)/(g-5),
    A_j/(2j+1) >= (g-3)(g-4)/12 > 6g+1,

with cleared margin g(g-79)>0. If a1>=1, B1>=g/(2p), and (3) implies

    A_j/B1 <= 2j+1+2p*k+k*j^2*a1.                         (6)

Put N=g-2-floor(g/p), b'=j-a1. Vandermonde and the ballot identity give

    A_j/B1 >= ((g-1-2j)/(g-1-j)) binom(N,b').

If j>=15, b'>=10, N-b'>=g/6-1/2>=13, N>=2g/3-2. The ratio is >=2/g, and N-9>=g/2, so the lower bound is >=g^9/(2^9*10!)>g^5/100 (100*81^4>2^9*10!). The right side of (6) is at most g+g^3/128+g^5/384<g^5/100, since j<=g/2, a1<=j/3, p<=l<=g/16, k<=lg. If 3<=j<=14 and a1>=1, the ballot ratio is >=1/2, N>=2g/3-2>=52g/81, and N>=52. Monotonicity of binom(N,b')/N implies binom(N,b')/g>=binom(52,b')/81. The exact finite table checks

    8 binom(52,j-floor(j/p))
        > 16(2j+1)+81(2j+1)(2p+j^2 floor(j/p)).

Using k<l(2j+1)<=g(2j+1)/16 and g>=81 gives a strict contradiction to (6). The [Lean module](../sims/ActivePrimeMixed83.lean) kernel-checks both bounded tables and both numeric margins axiom-free; the two ballot scalar inequalities have only standard axioms. The group-theoretic and binomial reductions remain analytic.

## 3. Least-active-prime theorem without the ratio restriction

For l=p, m mixed with at least three prime factors counted with multiplicity, g>=p^2. If g>=81, (2)-(4) are exactly the high-quotient inequalities of the earlier generating theorem (Sections 1-2), whose strict arithmetic margins require only g>=p^2 and g>=81, not that a is a unit. Apply them unchanged. In the g<81 case, p<=7 and m<=553. Section 5 excludes all nonunit directions with p active, all reduced even nonmiddle sizes. Generating differences are already covered by the cited theorem. This proves part 2.

## 4. Large inactive primes and the complete unbounded family

Suppose q|gcd(a,m) is prime and q>k. All numerator corrections in (1) depend on y only through moduli <k, so they are unchanged when just the q-primary coordinate varies. At fixed parity choose an r=1 event y=x-i*a, 0<=i<k, of that parity. There are k/2>=2 choices of i, and consecutive choices differ by 2a, nonzero because a is not the involution. At least one y is allowed (one hole in each parity).

If x=0 mod q, every raw event forces y=0 mod q, since q>k makes every r a unit mod q and q|a. Vary only the q-primary coordinate to a nonzero residue mod q; the new point is allowed and its raw count is zero. If x!=0 mod q, choose the new coordinate to be 0 mod q; its raw count is again zero. If q^E|m with E>=2, there are q^(E-1)>=q possible lifts, at most one a hole. If E=1, a has nonzero odd projection in the other primary coordinates, since a_q=0 and a is not the involution. Among the first two r=1 choices of i their other coordinates are distinct, so choose one whose other coordinates differ from the unique hole of the chosen parity. The new zero-q point is then allowed. This contradicts uniformity by the raw contribution nD_n and cancellation of all corrections.

For k<p, all r<=k are units on the odd part and all numerator corrections depend at most on parity. At fixed parity the total raw count over the odd coordinates is <=k(k+1)/2<m-1 (m>=p^2). At least one allowed r=1 event as above is positive. Constancy on the m-1 allowed points is impossible.

Combining these sparse results with Sections 2-3 proves the complete families stated at the start. In particular every p-active mixed direction with an inactive q>4p is classified for m having at least three prime factors; no assumption on valuations of a or x. The known semiprime classification handles the separate two-prime case.

## 5. Exact small-quotient remainder

For l=p with g<81, there are finitely many m<=553 (p<=7). The [C++ checker](../sims/active_prime_mixed83.cpp) enumerates every mixed m of at least three prime factors counted with multiplicity in this range with g<81. Every odd a is automorphism-equivalent to gcd(a,2m)=gcd(a,m), so it suffices to enumerate divisors a with 1<a<m and p not dividing a. It tests every even 4<=k<=m-3 and every target x mod 2m.

It implements (1) modulo the prime 1000000007, including the raw nD_n term. For a nonunit modulus f, write d=gcd(a,f), L=f/d. For each r and point, the progression ry+a*i lies in the single coset ry mod d, and after dividing the coordinate by d and scaling by (a/d)^(-1) mod L, its full periods cover the whole coset and its remaining terms form one cyclic interval. This gives exact all-target contrasts by coset-indexed interval addition. Full periods are retained (unlike the generator-only implementation, they need not cancel across distinct cosets). The checker verifies each selected contrast against an independent direct congruence count on a rotating target, and tests allowed comparison points until all targets have a nonzero residue contrast or every allowed point was compared. Nonzero modulo a prime certifies nonzero over the integers, and zero is never taken as proof of equality.

    orders 22 directions 36 sizes 3470 targets 1755076
    first 193232 second 13450 comparisons 10647 diagnostics 1079976 survivors 0

The [independent Python diagnostic](../sims/check_active_prime_mixed83.py) compares literal forced-subset DP to the full character formula in seven mixed orders, including nonunit deleted differences. All 16,488 exact incidence contrasts and 258,414 raw-bound cells pass. This does not substitute for the exhaustive C++ remainder or the analytic argument. Lean 4.36.0-rc2: six named declarations pass, four axiom-free and two with propext, Classical.choice, Quot.sound only. No full group-theorem formalization is claimed.
