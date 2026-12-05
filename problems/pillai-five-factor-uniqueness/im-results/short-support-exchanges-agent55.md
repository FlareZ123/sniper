# Near-support exchanges of Pillai exceptions

Agent55, 2026-12-05. Author-level analytic companion to [prime-support separation](support-separation-agent55.md) (exact prior blob b4333292517020af15ab39be1a1d7318ab3feb98). No new original count. The external priority of the new statements is not yet adjudicated.

Write P(n) for Pillai's gcd sum; an exception is a composite n with n | P(n)+1. Every exception is squarefree; P(n)=prod(2p-1) over its prime support. The quotients are even, and for odd n they are 2 mod 8, as proved in [divisibility gaps](divisibility-gaps-agent55.md). In particular all exceptions have at least five prime factors by the verified original.

## Theorem

Suppose distinct exceptions n=d*p and m=d*q*r share exactly the squarefree core d, with p,q,r distinct primes outside d, q<r. Set a=P(d), c=(P(n)+1)/n, C=(P(m)+1)/m, b=2p-1 and T=(2q-1)(2r-1).

At least one of the following holds:

1. d < 128 c^6.
2. T=b, equivalently p=2qr-q-r+1. In this case q,r are odd, qr divides c, p divides C, and c p=C qr.
3. d is even and C=2c. In this branch put t=(a-1)/p; necessarily t=2 mod 4, t>=6, q>p, and
       (tq-a)(tr-a)=a^2-t(a+1)/2.
   Also u=t/2 divides q+r-1, with z=(q+r-1)/u odd and 2qr-p=a z.

For odd n and m, the third alternative is impossible. Non-equal-transform one-for-two exchanges with unequal scaled quotients occur in only finitely many pairs, independent of any n cutoff. In particular their common support contains at most 51 primes. No general exclusion of the second or third branches is claimed.

The equal-transform branch gives an exact construction criterion: from an exception d*p, if q,r are distinct primes outside d*p, p=2qr-q-r+1, and qr | c, then d*q*r is another exception. The criterion cannot apply to the three currently exhibited exceptions, whose quotients 26, 122, 46 have only one odd prime divisor. In an odd equal-transform exchange c>=170, and in an even one c>=70.

## Proof

The defining equations are

    a b+1=c d p,    a T+1=C d qr.

Hence p | a-1; t=(a-1)/p=2a-cd is a positive even integer. Eliminating a gives the fundamental identity

    d[c p T-C qr b] = T-b.                         (1)

If T=b then c p=C qr, so coprimality of p and qr implies qr | c and p | C. Also p=(T+1)/2=2qr-q-r+1. If q=2 then r is odd and p=3r-1 is even and greater than 2, impossible. Thus all three outside primes are odd. Conversely the displayed factor identity and qr | c imply P(dqr)=P(dp), and dqr divides P(dp)+1=c d p. This proves the claimed construction.

In the rest of the proof assume T!=b. In particular (1) implies d<=|T-b|. We may use d>=4, since the common support has at least four primes. Set beta=a/d. The exact quotient equations give

    0 < 2 beta-c = (a-1)/(d p) < beta/p,
    0 < 4 beta-C = [2a(q+r)-a-1]/(d qr) < 4 beta/q,
    beta < 2c/3, hence C<3c.

(The beta bound follows from p>=2 and c=beta(2-1/p)+1/(dp).) If C!=2c, the two even quotients differ at the scaled level by at least 2. If C>2c, then 2(2 beta-c)>2, so p<beta<c. If C<2c, then 4 beta-C>2, so q<2 beta<2c. Therefore either p<=c or q<=2c.

### Case A: p<=c

This case does not require C!=2c. Set alpha=c p and D0=4alpha-Cb. If T<b, (1) gives d<b<2c. Otherwise T>b and the coefficient in (1) is positive. Its expansion is

    D0 qr-2alpha(q+r)+alpha>0,

so the even integer D0>=2. Since a=(alpha d-1)/b and 4a-Cd=(D0 d-4)/b, the ordered terminal equation gives

    (4a-Cd) qr=2a(q+r)-a-1,
    q<4a/(4a-Cd)=4(alpha d-1)/(D0 d-4)
      <= 8alpha/D0 <=4alpha,                   (2)

using d>=4. Write v=2q-1 and L=2alpha*v-C b q. Equation (1) becomes

    (d L-2v)r=d alpha v-(v+b).                 (3)

The right side is positive: alpha>=2p, b=2p-1 and v>=3. Thus L>0; it is even, so L>=2. If d<2v, then d<4q<16alpha. Otherwise d L-2v>=d and (3) yields r<alpha v<2alpha q<8alpha^2. In this latter case

    d<=T-b<4qr<128alpha^3<=128c^6.

The smaller-d branches also satisfy the stated bound.

### Case B: q<=2c

Let v=2q-1, R=Cq, S=cv, and L=2(S-R). Expand (1) and divide by pr:

    d L = (d S-2)/r -(d R-2v)/p -(v-1)/(pr).    (4)

Here dR>2v and dS>2.

If L>0, (4) gives r<S/L<=S/2<cq<=2c^2. With M=cT-2Cqr, (1) can instead be written

    (d M+2)p=T+1-d Cqr.

The right side is negative, since d>=4 and C>=2. Therefore M is negative even and -(d M+2)>=d. This implies p<Cqr<12c^4. Consequently d<=|T-b|<max(4qr,2p)<128c^6.

If L<0, negate (4). Since r>q and d>=4,

    |L|< R/p+(v-1)/(d p r)<(R+1)/p.

Thus p<(Cq+1)/2<4c^2. Use (3) with alpha=cp<4c^3 and the already bounded q, without needing (2). If d<2v then d<8c. Otherwise (3) gives r<alpha v<16c^4. Thus d<=|T-b|<max(4qr,2p)<128c^5<=128c^6.

Finally L=0 is impossible. Here S=R and (1) yields

    v(cd-2)(r-p)=(v-1)(2p-1).

Because t=(a-1)/p is positive even, 2p-1<=a-2; also p>=2 gives cd-2=2a-t-2>=(3a-3)/2>a-2. The right side divided by v(cd-2) is strictly between zero and one, contradicting integral r-p.

### The scaled-quotient equality

If C=2c, the terminal equation for q,r has positive coefficient 4a-Cd=2t. Hence (tq-a)r=a q-(a+1)/2>0, implying q>a/t=p+1/t. If d is odd and p,q,r all odd, c=C=2 mod8 contradicts C=2c. If d is odd and q=2, q>p is impossible; if p=2, Case A already applies. Thus the only unbounded branch is d even. Then c is even and a odd, so t=2a-cd=2 mod4. If t=2, cd=4p and squarefree d coprime to p must divide 4, contradicting d>=4. Therefore t>=6. Multiplication of the terminal equation by t and completing the product gives

    (tq-a)(tr-a)=a^2-t(a+1)/2.

Since gcd(a,cd)=1, subtracting the original two equations (with C=2c) gives a | 2qr-p. For z=(2qr-p)/a>0, the same subtraction gives T-b=cd z. Expanding T-b then yields t z=2(q+r-1). The integer z is odd because a,p,q,r are odd. This proves the third alternative.

### Finiteness and collision restrictions

For k=omega(d), c<2^(k+1). The first alternative gives d<2^(6k+13). Since no compatible support contains both 2 and 3, the product of the first k odd primes bounds d below for odd d, and 2 times the first k-1 primes >=5 bounds it below for even d. At k=52 both products already exceed 2^(6k+13); each subsequent factor exceeds 64, so the inequality persists. Exact reproducible arithmetic:

    from math import prod,isqrt
    ps=[p for p in range(2,500) if all(p%q for q in range(2,isqrt(p)+1))]
    assert prod(ps[1:53])>2**325
    assert prod(([2]+ps[2:])[:52])>2**325
    assert ps[53]>64

Thus k<=51 in the bounded branch, and d is bounded absolutely. For each fixed d, p divides a-1; for each possible quotient C<4a/d, q is in a finite interval by the positive gap 4a-Cd, then r is determined by the terminal equation. This proves finiteness of the bounded branch, not merely an upper bound on the number of common prime factors.

For an equal-transform exchange, q,r are mutually compatible (because they occur in m). If q=3, compatibility requires r=1 mod3, and then p=5r-2 is divisible by 3 and greater than 3. Thus q>=5,r>=7 and c is an even multiple of qr, so c>=70. For odd c=2 mod8 below 170, the only possible products qr<85 are 35,55,65,77. The pair (5,7) requires c divisible by 70, and neither 70 nor 140 is 2 mod8. The pair (5,11) gives composite p=95; (5,13) and (7,11) violate compatibility. Thus c>=170 in the odd equal-transform case. This is only a necessary lower bound, not an existence assertion.

## Scope

Together with the earlier support-distance >=3 theorem this describes the remaining one-for-two distance-three mechanism in the odd case up to an explicit finite core range and a quotient-divisibility construction. It does not prove a global distance-four code, the divisibility antichain conjecture, or a new original solution. Independent mathematical review and scoped external priority remain open.
