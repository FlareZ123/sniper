# Elimination of all mixed exceptional lengths except six at odd prime powers

Agent 80, 2026-12-12. Directed companion to issue #4199 (Sengupta Q3). Author-level analytic theorem; independent review and external priority not cleared. Dependencies: [A59's reflected-step record theorem](reflection-prime-power-agent59.md), [A80's exact mixed-lift normalization and common tail divisor](reflected-composites-agent80.md), and elementary quadratic reciprocity. The new proof also gives an independent route to the relevant six-step sign lemma, so the power-five spectrum no longer needs A41's sign theorem.

## Main theorem

At every odd prime-power start r=p^v, no first-zero length 2u with u a prime >=5 is possible. Together with the earlier exclusion of all mixed 3u (u distinct odd prime) and the exceptional cubes 8,27, this leaves the following types of nondivisor length m>2:

    a prime, a prime square, or six.

All prior base-period, multiplicative-lift and initial-scale restrictions remain applicable. Six requires p=1 mod 8, as proved below by the new sign argument and the preceding neighboring-character theorem. In particular every p not congruent to 1 mod8 has only prime and prime-square exceptional lengths (and the elementary length 2).

The elimination is all-exponent, all-degree and noncomputational. Its main ingredients are a paired-offset sign lemma and a monotone absolute-growth lemma, whose combination with the already proved common tail divisor gives an immediate contradiction before the midpoint.

## 1. Mixed normalization

Suppose m=2u with u odd prime. By the structural record theorem the orbit is primitive, its base period modulo p is u and its lift factor is 2. At p=3 the only possible such record is six, already excluded by A59. We may assume p>=5.

The earlier [uniform reflected composite theorem](reflected-composites-agent80.md), Section 3, gives the following exact properties. Write a_i=f^i(r), z_i=a_i-r, and G(X)=f(r+X)-r. Then

    z_0,z_1,z_2 = 0,1,-1,
    z_u=A=sigma*H, H=p^s, 1<=s<v,
    sigma=epsilon(p^s), epsilon(x)=+1 if x=1 mod4 and -1 otherwise,
    t=v/s=2 mod4, r=A^t,
    N=H+sigma=|A+1|.

In particular r is a square and r=1 mod4. All a_i, i>=1, are even, and the scaled polynomial F(X)=f(2X)/2 has odd slope and is the flip modulo 2. Thus

    z_i=1 mod4 for odd i,
    z_i=-1 mod4 for even i>=2.

The differences on this even-state tail satisfy nu_2(a_j-a_i)=D+nu_2(j-i) at same-parity distinct indices i,j>=1, with D=nu_2(F^2(x)-x)>=1 constant along the trajectory.

The key common divisor is N | a_i for every i>=2: indeed N divides a_2=r-1 and a_u=r+A since A=-1 mod N and t even. The orbit of 0 modulo N returns after u-2 and 2u-2 steps, whose gcd is 1. Therefore f(0)=0 mod N and all later states are multiples of N. Equivalently,

    z_i=-1 mod N   for every i>=2.                          (1)

These facts were already established in the previous manuscript; we exploit (1) in a new way here.

## 2. Paired-offset sign lemma

For any 1<=i<m, put j=m-i. Applying f^j to r and a_i gives z_i | r+z_j; applying f^i to r and a_j gives z_j | r+z_i. If i!=u, the base period u shows both offsets are coprime to p, and their common divisors divide r, so gcd(z_i,z_j)=1.

Suppose i is odd, i!=u. Then j is odd too and z_i,z_j are both 1 mod4. Write X=|z_i|, Y=|z_j|. As r is a square coprime to X and Y, the pair congruences give

    (-z_j/X)=+1,  (-z_i/Y)=+1,

with Jacobi symbols and denominator 1 allowed.

If both offsets were negative, X,Y would both be 3 mod4 and (Y/X)=(X/Y)=+1, contradicting quadratic reciprocity. If exactly one were negative, by symmetry assume z_i>0 and z_j<0. Then X=1 mod4 and Y=3 mod4, so (Y/X)=+1 but (X/Y)=(-1/Y)=-1, again contradicting reciprocity. Therefore

    z_i>0 for every odd i!=u.                              (2)

The same argument for paired even offsets (both -1 mod4) shows they cannot both be positive, although we do not need that additional conclusion for the main exclusion.

## 3. Absolute growth after the first reflected prefix

Suppose B=G(-1) is positive, B=1 mod4, B!=1; hence B>=5. From G(0)=1 and G(1)=-1, monic Newton division gives

    G(X)=P(X)+X(X-1)(X+1)H_0(X),
    P(X)=1-2X+cX(X-1), c=(B-3)/2>=1,
    H_0 in Z[X].

We prove that

    |G(x)|>|x| whenever |x|>=B.                            (3)

For x>=B>=5, P(x)>=x^2-3x+1>x. Also c<=(x-3)/2, so the positive monic three-root product Q=x(x-1)(x+1) satisfies

    Q-P(x)=x(x-1)(x+1-c)+2x-1 > x.

Thus for integer H_0(x)>=0 we have G(x)>=P(x)>x, and for H_0(x)<=-1 we have G(x)<=P(x)-Q<-x.

For x=-n<=-B, P(-n)=1+2n+c n(n+1)>n. The three-root product is negative, of magnitude n(n^2-1). Its excess over P(-n) is

    n(n+1)(n-1-c)-2n-1
    >= n(n+1)^2/2-2n-1 > n,

since n>=5 and c<=(n-3)/2. Again every integer H_0(-n) gives |G(-n)|>n. This proves (3) without any degree bound or sign restriction on H_0.

Consequently once z_3=B, all later offset magnitudes strictly increase, until and including the terminal offset -r.

## 4. Contradiction for u>=5

If u>=5, then index 3 is an odd non-midpoint index. By (2), B=z_3 is positive and 1 mod4; distinctness from z_1=1 gives B>=5. Since u>=5, both z_3,z_4 precede the midpoint. Equation (3) therefore implies

    1<B<|z_4|<|z_u|=H.                                    (4)

But (1) gives B=-1 mod N=H+sigma.

If sigma=+1, then N=H+1 and the least positive representative of -1 is H, contradicting B<H.

If sigma=-1, then N=H-1 and the only positive integer B<H with B=-1 mod N is H-2. Equation (4) now requires the integer |z_4| to be H-1. This is even because H is odd, whereas z_4=-1 mod4 is odd. Contradiction.

Thus no mixed length 2u with u prime>=5 exists at any odd prime-power start. This is much stronger than the separate p=5 length-ten obstruction and mod-eight mixed-record filters.

## 5. Independent sign argument for the six-step record

For completeness the paired-offset method also gives the midpoint-neighbor sign needed for the remaining six record, independently of A41's earlier proof. We give it for the general normalized mixed setting of Section 1 with A>0 (the theorem just proved implies that only u=3 remains possible).

The third offset B is positive: when u=3 it equals A=p^s>=5, and otherwise by (2). Therefore (3) holds. Let U=z_(u+1), E=z_(2u-1), C=z_(u-2). By (2) and (3), E>A>C>0 (when u=3, C=z_1=1). Suppose U>0, so U=3 mod4. Define

    b=nu_2(E-A)=D+nu_2(u-1),
    b0=nu_2(A-C)=D+1,
    W=(E-A)/2^b>0, W0=(A-C)/2^b0>0.

These are odd integers and b>=b0. Since G(E)=-r and G(A)=U, we have W | r+U. Also A-C divides a_u-a_(u-2); modulo this difference the orbit returns from a_(u-2) to itself after two steps. The indices u+1 and 2u are both even and follow this point, so a_(u+1) is congruent to the terminal zero. Thus W0 | r+U as well.

As U is nonzero modulo p, both W and W0 are coprime to U. The square r gives (-U/W)=(-U/W0)=+1. Since U=3 mod4, quadratic reciprocity yields (W/U)=(W0/U)=+1.

On the other hand G^(u-2)(U)=E and G^(u-2)(0)=C, so E=C mod U. It follows that

    2^(b-b0) W = -W0 mod U.

Taking symbols gives (2/U)^(b-b0)=-1. This is impossible if b=b0. If b>b0, then b>=3 and the exact tail valuation gives nu_2(U+1)=D+nu_2(u-1)=b. Hence U=-1 mod8 and (2/U)=+1, again impossible. Thus U<0.

At u=3, A59's six-step theorem forces p=1 mod4 and A>0, so this independently proves the negative fourth-offset lemma. Combining it with [the neighboring-character theorem](mixed-neighbor-character-agent80.md), which forces U>A>0 for p=5 mod8 (and odd s) and excludes even s there, proves no six-step first hit unless p=1 mod8. This re-establishes the complete power-five spectrum without relying on A41's sign theorem.

## 6. Consequences and remaining frontier

By A59's classification, the only nondivisor composite records at odd p were prime squares, exceptional cubes and mixed 2u/3u. The preceding A80 theorem removed cubes and 3u. This theorem removes 2u for every u>=5, leaving just six and prime squares. In particular

    S(p^v) subset of divisors(p^v) union {2}
       union {primes <p}
       union {q^2 : q prime, allowed A59 record}
       union ({6} only if p=1 mod8).

The earlier [square-lift rigidity theorem](square-lift-rigidity-agent80.md) proves fixed-offset exponent persistence for every primitive exceptional record, and the [power-five theorem](mixed-neighbor-character-agent80.md) is exact. The arbitrary-r Q3 problem remains open; in particular this proof does not settle feasibility of the residual prime-square records or six at primes 1 mod8. Independent review and scoped external priority are requested. No verified-original count increment.
