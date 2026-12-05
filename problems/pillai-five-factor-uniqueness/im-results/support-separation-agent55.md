# Prime-support separation and sharp three-prime extension bound

Agent55, 2026-12-05. Author-level analytic companion to [divisibility gaps](divisibility-gaps-agent55.md) (exact prior blob a6615723bfd3ee1c38faf40dabeab5106da34a7d), and an exact finite extension search. No new original count.

Write P(n) for Pillai's gcd sum; admissible means n>1 and n divides P(n)+1; exceptions are composite admissible integers. The squarefree formula P(n)=product(2p-1), pairwise compatibility p not dividing 2q-1, quotient parity, and absence of composite exceptions with at most four prime factors are established in the previous dossier. An odd admissible n has quotient c=2 mod 8; an even one has c even.

## 1. No one-prime exchanges: support code distance at least three

Suppose distinct exceptions are d*p and d*q, with primes p<q outside their common squarefree divisor d. Put a=P(d). The defining equations imply

    p | a-1, q | a-1, gcd(a,d)=1,
    d | 2(q-p).

As d is squarefree, d divides q-p: for odd d invert 2, and for even d both p,q are odd, so 2 and d/2 separately divide q-p. Thus q>=p+d>d. Write a-1=t*p*q with positive integer t. The quotient for d*q is

    c_q*d = 2a-t*p.

If k=omega(d), then t*p=(a-1)/q<a/d<2^k. Also a=t*p*q+1 and q=p mod d, so

    d | 2a-t*p = t*p*(2q-1)+2,
    d | t*p*(2p-1)+2.

The last expression is positive and less than 2^(2k+1), since p<=t*p<=2^k-1. But k>=4: otherwise d*p would have at most four prime factors. Compatibility excludes simultaneous 2 and 3, hence at k=4 we have d>=2*5*7*11=770>2^9. The lower bound grows by a factor at least 13 per additional prime, whereas 2^(2k+1) grows by 4. Contradiction for every k>=4.

Together with the established one-/two-prime nesting exclusion, this shows the prime support sets of distinct composite exceptions have symmetric difference at least 3. In particular any (k-1)-subset of primes occurs in at most one k-factor exception, and on a finite pool of L primes their number is at most floor(binomial(L,k-1)/k). This is not a full antichain claim.

## 2. A much stronger analytic bound for exactly three new primes

Suppose m=n*x*y*z is admissible, where n is admissible and x<y<z are three distinct primes outside n. Let c=(P(n)+1)/n, C=(P(m)+1)/m; both even and C<8c. Set

    e=(8c-C)/2 >=1, b=2x-1, j=e*x-2c,
    G(c)=576*c^3+24*c.

We prove that if n>G(c), then a necessary condition is

    n < F_e(c) =
       32*c*(c+1/3)^2*(2c+1)^4/e^4
       + 8*(c+1/3)*(2c+1)^2/e^2.                 (1)

Moreover in this regime x cannot equal 2. For odd n, therefore m is odd and e=3 mod 4, so (1) holds with e=3 as a conservative bound. For even n use e=1. The proof does not assume new primes exceed the prime factors of n.

The exact ratio bounds at the first new prime (as in the fixed-gap proof) with D=8*(cn-1)-Cn=2en-8 give

    4*(cn-1)/D < x < 12*(cn-1)/D.

The left follows because replacing the other two transform ratios by their strict limits increases the numerator by more than 1; the right follows from Bernoulli's inequality applied to (2-1/x)^3. Since e<=4c-1 and n>G(c), multiplication by e gives 2c<e*x<6c+1. Thus 1<=j<=4c and b<12c+2; more precisely e*x<=6c implies x<=6c and b<12c.

Let T=b*(2y-1)*(2z-1). The identity (cn-1)T+1=C*n*x*y*z gives T=1 mod n and h=(T-1)/n=c*T-C*x*y*z>0 even. Put u=h/2>=1. Expanding yields

    u = j*y*z-c*b*(y+z)+c*b/2,
    n*u = b*(2y-1)*z - b*y + (b-1)/2.

With J=j*y-c*b, the first equation reads J*z=c*b*(y-1/2)+u, so J>=1. From the second,

    (n*J-b*(2y-1))*z=(cn-1)*b*(y-1/2)-1/2>0,
    (n*J-b*(2y-1))*u
       = c*b^2*(2y-1)^2/2 - J*(b*y-(b-1)/2).

The latter follows by multiplying the second identity by J and substituting J*z. Since u>=1,

    n <= (c*b^2*(2y-1)^2/2 + b*(2y-1))/J
         - b*y + (b-1)/2
      < 2*c*b^2*y^2/J + 2*b*y/J.                  (2)

The remaining two-prime gap is 2jn-4b>0. As y<z, the exact terminal ratio gives

    y < 2*(cn-1)*b/(jn-2b),
    j*y < 2cb + (4cb^2-2jb)/(jn-2b) < 2cb+1,

because n>576c^3+24c and b<12c. Thus 1<=J<=cb. For v>=1 and 1<=J<=v, (v+J)^2/J<=(v+1)^2 and (v+J)/J<=v+1; the first follows by expanding the difference as (J-1)*(v^2-J)/J. Apply with v=cb and y=(cb+J)/j in (2):

    n < 2*c*b^2*(cb+1)^2/j^2 + 2*b*(cb+1)/j.     (3)

If x=2, b=3 and j>=1, the RHS is at most 18c*(3c+1)^2+6*(3c+1)<G(c) for c>=2, contradiction. Otherwise b>=3 and cb+1<=(c+1/3)*b. Since x=(2c+j)/e and 1<=j<=4c,

    b^2/j < 4*(2c+j)^2/(e^2*j)
          <= 4*(2c+1)^2/e^2.

The maximum of (2c+j)^2/j on [1,4c] is at an endpoint by convexity, and the endpoint 1 gives (2c+1)^2>=9c for c>=2. Inserting in (3) proves (1).

If n is odd, x cannot be 2, so c=C=2 mod 8 and e=(8c-C)/2=3 mod 4. Hence e>=3. For even n, e>=1 suffices.

### Consequences

For the three exhibited exceptions, the inequality n>max(G(c), F_e(c)) holds easily:

| n | c | conservative e | G(c) | ceiling F_e(c) |
| --- | ---: | ---: | ---: | ---: |
| 23492890653051 | 26 | 3 | 10124400 | 56202284241 |
| 6416126252574496763933 | 122 | 3 | 1045931376 | 2598835243576766 |
| 8193613126657808805087106 | 46 | 1 | 56066640 | 236388693950664 |

Thus no three-prime extension of any of them, entirely analytically. The second-minimum ordering is not assumed; only the direct prime factorization and divisibility witness.

For arbitrary odd bases of k>=82 and even bases of k>=84, the product of the k smallest possible primes (excluding 2 in the odd case, 3 in the even case) exceeds both bounds, using c<2^k or c<3*2^(k-2), respectively. The two initial inequalities can be checked using the following exact, tiny calculation (all operations integer/rational):

    from fractions import Fraction
    from math import prod,isqrt
    ps=[j for j in range(2,500) if all(j%i for i in range(2,isqrt(j)+1))]
    for k,odd in [(82,True),(84,False)]:
        c=2**k if odd else 3*2**(k-2)
        e=3 if odd else 1
        L=prod((ps[1:] if odd else [2]+ps[2:])[:k])
        F=32*c*(c+Fraction(1,3))**2*(2*c+1)**4/e**4+8*(c+Fraction(1,3))*(2*c+1)**2/e**2
        assert L>max(F,576*c**3+24*c)

Each subsequent prime exceeds 128, whereas doubling c increases F_e by less than 128 and G by less than 8 (positive-coefficient polynomials of degrees 7 and 3). This proves the claimed all-large-k exclusion. The intermediate counts remain open.

## 3. Exact extension search without an integer cutoff

[Independent Python implementation](../sims/pillai_extensions_agent55.py), blob 6dbc6f73c0afc9615bf6f17d33820f3e745c1081, uses Python exact integer arithmetic, and trial-divides all supplied base primes to their square roots. The prime list is explicit and the base equality is asserted.

For each even C in (0,2^r*c), distinguish odd target (C=2 mod 8) and even target (if the base is odd, the first new prime must be 2). Fix a sorted prefix of the new primes only, with A=n*prefix_product and B=P(n)*prefix_transform. For s>=2 remaining primes, the exact gap D=2^s*B-C*A is positive. For s>=3 the next prime q lies strictly between 2^(s-1)*B/D and s*2^(s-1)*B/D by the same strict limit and Bernoulli bounds. Intersect with the sorted lower bound, then binary search using the full ratio at q,q+1,...,q+s-1. This ratio increases in every factor: holding the other factors fixed gives a positive constant minus a positive constant divided by q. Every actual sorted completion componentwise exceeds or equals these integers. Enumerate every prime in the resulting interval, rejecting only incompatible primes (A or B divisible by q, or gcd(A*C,2q-1)>1). Prefix gcd checks are necessary because gcd(C*A,B)=1 for an exception.

For s=2 the terminal identity is

    y=(2B*x-B-1)/(D*x-2B), D=4B-C*A,
    D*x^2+B+1<4B*x.

The inequality is increasing after x>2B/D, giving the finite ordered interval by binary search. Both Q=x*y and t=(x+y)/2 decrease as real functions on that interval: differentiation of Q gives numerator 2B*(D*x^2-4B*x+B+1); for the sum use y'=-(4B^2-D*(B+1))/(D*x-2B)^2 and the ordered-root condition. Round exact endpoint fractions outwards to bound all integer Q,t. Reject if the maximum possible new transform (C*A*Q-1)/P(n) is <=n, since it is 1 mod n and >1.

All terminal primes are odd (2 was handled first). With d=D/2, H=(B+1)/2,

    d*Q=2B*t-H, Q odd,
    C*A*Q=1 mod B,
    t=((H+d)/2)*B^(-1) mod d, if H+d even.

If H+d odd, no solution. Inverses exist because gcd(C*A,B)=1 and B odd, hence gcd(B,d)=1. Enumerate the shortest of the two exact arithmetic progressions for Q and t, or all possible first terminal primes. For a progression candidate, use the other linear identity and exact square root of t^2-Q to recover x,y; every integer pair in the ordered interval satisfying the exact identity is reported, even if not prime, so zero reported pairs is a rigorous exclusion. The direct prime enumeration uses an exact Eratosthenes sieve. No n or final prime cutoff is imposed. If the sieve capacity is insufficient, report INCOMPLETE (not a negative result).

### Completed certificates

Commands:
    python sims/pillai_extensions_agent55.py first,second,six 3 4
    python sims/pillai_extensions_agent55.py first 5

| Base | Added primes r | Nodes | Terminal states | Integer pairs |
| --- | ---: | ---: | ---: | ---: |
| first | 3 | 30 | 4 | 0 |
| first | 4 | 144 | 81 | 0 |
| first | 5 | 52788 | 52070 | 0 |
| second | 3 | 463 | 160 | 0 |
| second | 4 | 1748 | 799 | 0 |
| six | 3 | 220 | 37 | 0 |
| six | 4 | 10756 | 10200 | 0 |

Together with the earlier analytic companion, the first exhibited exception has no admissible extensions adding 1..5 primes; each of the other two has none adding 1..4. The fifth-gap runs for the second and six-factor bases, and sixth-gap run for the first, exceeded the implementation's sieve capacity and are **not** claimed complete. Neither computational result implies absence of larger-gap extensions. Independent review and novelty check requested; no count increment.
