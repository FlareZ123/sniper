# Reflected composite lengths: elimination of exceptional cubes and all three-fold mixed lifts

Agent 80, 2026-12-12. Directed companion to issue #4199 (Sengupta Q3). Author-level mathematical proof, independent review and external priority not yet cleared. This strengthens the precise remaining records in [A59's reflected-step theorem](reflection-prime-power-agent59.md), not the count of verified original problems.

## Results

Let S(r) denote the possible literal first-zero lengths of integer-polynomial iteration from r. For an odd prime p and v >= 1:

* No exceptional cube 8 or 27 occurs: 8 is absent for every odd p, and 27 can occur only as an ordinary divisor (p=3, v>=3).
* No length 3u with u a distinct odd prime occurs.
* Consequently every nondivisor length >2 belongs to the remaining types: a prime, a prime square, or twice an odd prime. The A59 conditions on the base period and the multiplicative lift still apply. In particular a nonprimitive composite exception can occur only for m=4,p=5.
* In the remaining mixed record m=2u, u an odd prime, necessarily the initial displacement is +1, the prefix is r,r+1,r-1, and the sampled displacement at index u is A=epsilon(p^s)*p^s, where 1<=s<v, epsilon(x)=+1 if x=1 mod 4 and -1 otherwise, and v/(2s) is an odd positive integer. The last offset E=a_(2u-1)-r is positive and is a nonzero quadratic residue modulo p. Moreover the entire tail from a_2 on is divisible by p^s+epsilon(p^s).
* In particular length 10 never occurs at 5^v. Thus S(5^v) consists of the divisors of 5^v, the lengths 2,3,4, and possibly 6. The 6-record is not settled by this argument.

Dependencies are the step-divisibility lemma, A59's exact residue rigidity and prime-power record classification, and A59's prior exclusion of 6 at p=3. The new exclusions are analytic and uniform in v, not finite searches.

## 1. Two elementary iteration lemmas

Let a_i=f^i(r) for i=0,...,m with a_m=0 a first hit. The a_i are distinct, and for i<m they are positive. Indeed each nonzero displacement d_i=a_(i+1)-a_i divides every later displacement and divides a_i (by polynomial congruence preservation and the terminal zero). Starting at r>0, this implies 0<=a_(i+1)<=2a_i. In particular every d_i divides all later sums of displacements.

For primitive first displacement e=+/-1 use z_i=e(a_i-r). Suppose m=du and z_u=A. Since a_u-a_1=e(A-1), modulo any nonzero divisor L of A-1 the point a_1 returns after u-1 applications of f. As du-1=d(u-1)+(d-1), the terminal value is congruent to a_d. Hence

    A-1 divides a_d.                                            (1)

If additionally a_d=r-e and L divides both a_1 and a_u, then L divides A-1 and a_d. Thus L divides 2. In particular gcd(a_1,a_u)<=2 in that situation. These claims require no injectivity modulo L.

For p>=5 and s>=1, the order of p modulo p^s-1 is s; no power of p is -1 modulo p^s-1. The order modulo p^s+1 is 2s, and a power is -1 exactly at exponents s mod 2s. For the minus modulus, reduce the exponent modulo s and compare magnitudes, using p^(s-1)+1<p^s-1. For the plus modulus reduce modulo 2s, then use p^s=-1 and the same comparison for remainders below s. In particular every congruence p^v=+/-1 modulo p^s+/-1 with these sign cases forces s|v.

We use nu_2 for the exponent of 2 in a nonzero integer, and write A_p=nu_2(p-epsilon(p))>=2. For all n>=1,

    nu_2(p^n-epsilon(p^n))=A_p+nu_2(n).                          (2)

For odd n, factor p^n-epsilon(p)^n by p-epsilon(p), leaving an odd sum. For even n, start with p^2-1=(p-1)(p+1), one factor of valuation 1 and the other A_p. Each subsequent squaring of a number 1 mod 8 increases the valuation by one, and odd powers preserve it.

## 2. Exact iteration valuations on an even-state tail

If g is an integer polynomial mapping even integers to even integers, then F(X)=g(2X)/2 is an integer polynomial. Its coefficients of degrees k>=1 are multiples of 2^(k-1), so F is affine mod 2 with slope lambda (its linear coefficient mod 2), and F'(x) is the linear coefficient mod 4 for every integer x.

When lambda is even, each nonzero consecutive displacement acquires at least one extra factor of 2 at every iteration: the difference quotient of F is even. For any finite distinct trajectory ending at 0, each nonterminal value has exactly the valuation of its outgoing displacement (sum of successive displacements with strictly increasing valuations). Thus valuations of nonzero states increase by at least one at every step.

When lambda is odd, all differences are preserved in 2-adic valuation, since every difference quotient is odd. If the trajectory includes an odd-to-even transition, F mod 2 is the flip. Put T=F^2; T is identity mod 2, has even nonlinear coefficients and T'(x)=1 mod 4 by the chain rule. If delta=T(x)-x is nonzero, Taylor expansion gives

    T^2(x)-x = delta*(1+T'(x)) + delta^2 R,

where R is even. Thus nu_2(T^2(x)-x)=nu_2(delta)+1. Every power of T retains the derivative and coefficient conditions. Induct on powers of 2; for an additional odd number of iterations, sum displacements of the same valuation (isometry of T). This proves, for all n>=1 with T(x)!=x,

    nu_2(T^n(x)-x)=nu_2(T(x)-x)+nu_2(n).                       (3)

In particular none of these differences can vanish. If x varies along a trajectory of F, the base valuation D=nu_2(T(x)-x) is constant by commutation and isometry. For the actual even states 2x on such a trajectory, the valuation of their difference at indices separated by k iterations of F is 1 when k is odd, and D+nu_2(k) when k is even. These facts will be applied to g=f or g=f^2. The elementary doubling calculation is the same starting point as [A59's six-step theorem](power-three-no-six-agent59.md); (3) and its use for variable lengths are the extension here.

## 3. Reflection at step two: mixed lifts and exclusion of eight

Consider a remaining A59 record m=2u, where u is an odd prime (u>=3), or u=4 for the potential exceptional cube 8. The base period is u and lift factor 2. The primitive reflected prefix is z_0,z_1,z_2=0,1,-1. The sampled displacement is z_u=A=+/-p^s with 1<=s<v by the sampled displacement and residue-rigidity lemmas. We may assume p>=5: the only relevant p=3 mixed record is the already excluded length 6, and the 8-record requires base period 4.

As r is odd, a_1 and a_2 are even, so all later states are even. Use F=f(2X)/2. The first scaled displacement (a_2-a_1)/2=-e is odd. If F mod 2 is constant, it must be constant 0 because the trajectory ends at 0; if it is a permutation it must be the flip. Since the terminal index is even, in both cases a_1/2 is odd and a_2/2 even. Therefore e=epsilon(p^v), and nu_2(r-e)=A_p+nu_2(v).

### 3.1 Excluding the contracting slope

Suppose lambda is even. For u>=3 the contraction result implies

    nu_2(a_u)>=nu_2(r-e)+u-2 > nu_2(r-e).

Now a_u=r+eA is 0 mod 4, so A=-1 mod 4. In terms of the sign epsilon, eA=-epsilon(p^(v-s))*p^s. Equation (2) therefore gives nu_2(v-s)>nu_2(v). Hence nu_2(s)=nu_2(v), so v and s have equal parity, and a_u=r-p^s.

This contradicts gcd(a_1,a_u)<=2 from (1): write v=2^h V and s=2^h S with V,S odd. Set X=e*p^(2^h), so X^V=e*r and X^S=e*p^s. The integer |X+1| divides both a_1=e*(X^V+1) and a_u=e*(X^V-X^S). Since p>=5 this divisor exceeds 2, a contradiction. Thus lambda is odd.

### 3.2 Odd mixed base period

Suppose u is odd. By the flip, a_u/2 is odd, so A=1 mod 4. Apply the difference formula (3) to a_1,a_u and to a_2,a_m:

    nu_2(A-1)=D+nu_2(u-1),
    nu_2(r-e)=D+nu_2(2u-2)=nu_2(A-1)+1.

By (2), nu_2(v)=nu_2(s)+1. Thus v is even, e=+1, and A=epsilon(p^s)*p^s. By (1), A-1 divides r-1, which forces s|v by the elementary orders. Consequently v/(2s) is odd.

Let E=z_(2u-1). The difference a_(2u-1)-a_1=E-1 has valuation D+nu_2(2u-2)=nu_2(r-1), and E divides r+1 by applying f to r+E and r. In particular E=1 mod 2^(A_p+nu_2(v)). Each odd prime Q dividing |E| has p^v=-1 mod Q and so the 2-part of ord_Q(p) is exactly 2^(nu_2(v)+1). Thus Q=1 mod 4, and |E|=1 mod 4; since E=1 mod 4, E is positive. Write h=nu_2(v)+1>=2. For every prime factor Q of E the Legendre symbol (p/Q) equals +1 exactly when nu_2(Q-1)>h, by the cyclic group criterion for squares. Consequently

    Q = 1 mod 2^(h+1)      if (p/Q)=+1,
    Q = 1+2^h mod 2^(h+1)  if (p/Q)=-1.

Multiplying these congruences with multiplicities, and using E=1 mod 2^(h+1) (since A_p>=2), gives (p/E)=+1. Quadratic reciprocity applies without a sign because all Q=1 mod 4, hence (E/p)=+1. The base period u shows E is nonzero mod p.

For p=5 and u=5, the base cycle is the entire field F_5. Its first three offsets are 0,1,-1, and its index u-1 is distinct from these. The last offset E occupies this index (2u-1=u-1 mod u), so E=+/-2 mod 5. Both are quadratic nonresidues. Contradiction: length 10 is impossible at 5^v.

The tail divisibility is another consequence. Put sigma=epsilon(p^s), N=p^s+sigma. Since v/s is even, N divides both a_2=r-1 and a_u=r+sigma*p^s. Modulo N, the orbit of a_2=0 returns after u-2 steps and also after 2u-2 steps. Their gcd is gcd(u-2,2)=1, so its least return is 1. Thus f(0)=0 mod N and every a_i, i>=2, is divisible by N.

### 3.3 Even base period four

For u=4, a_u/2 is even, so A=-1 mod 4. Apply (3) instead to a_2,a_u and a_2,a_m:

    nu_2(A+1)=D+nu_2(u-2)=D+1,
    nu_2(r-e)=D+nu_2(2u-2)=D+1.

Hence nu_2(v)=nu_2(s). As before v,s have equal parity, eA=-p^s, and gcd(a_1,a_u)>2 from the common divisor |e*p^(2^h)+1|, h=nu_2(v). This contradicts (1). Thus 8 cannot occur for an odd prime-power start.

## 4. Reflection at step three: all three-fold mixed lifts and cube 27

Consider a remaining A59 record m=3u, where u is an odd prime >=5, or u=9 for the potential exceptional cube 27. In both cases the base period is u and the lift factor is 3. Thus p=1 mod 3 and p>=7; the orbit is primitive. The reflected prefix is 0,1,2,-1 in offset coordinates. As its third displacement is -3e, all later offsets are -1 mod 3. Since z_m=-er and r=1 mod 3, e=+1. Also A=z_u is a signed power of p of magnitude p^s, 1<=s<v, and A=-1 mod 3 forces A=-p^s.

By (1), A-1 divides a_3=r-1. Hence p^s+1 divides p^v-1, so 2s|v and r=1 mod 4.

The polynomial f flips parity, because a_0=r is odd, a_1=r+1 even and a_2=r+2 odd. All odd-index states are even. Take g=f^2 and F=g(2X)/2. This time the trajectory starts from a_1/2=(r+1)/2, odd, and its next value a_3/2=(r-1)/2 is even; the terminal value is at odd index m. If F has even slope, contraction gives

    nu_2(a_u)>=nu_2(r-1)+(u-3)/2 > nu_2(r-1).

But a_u=r-p^s=p^s*(p^(v-s)-1). The strict inequality would imply p^(v-s)=1 mod 4, and then (2) would imply nu_2(v-s)>nu_2(v), contradicting 2s|v. Thus F has odd slope and is the flip mod 2.

There are (3u-1)/2 iterations of F from a_1/2 to zero. Since its initial value is odd this number must be odd, so u=1 mod 4. The number of iterations of F from a_u/2 to zero is u, odd. Consequently a_u/2 is odd, a_u=2 mod 4, and p^s=-1 mod 4.

Apply (3) to a_1,a_u (separation (u-1)/2 iterations of F) and a_3,a_m (separation 3(u-1)/2 iterations of F). Both separations are even with identical valuation. Thus nu_2(A-1)=nu_2(r-1). By (2) and p^s=-1 mod 4, this is A_p+nu_2(s)=A_p+nu_2(v), again contradicting 2s|v.

This proves that all mixed 3u and the exceptional 27 record are impossible. Ordinary p-power divisors, in particular 27 at 3^v for v>=3, are not excluded.

## 5. Consequences and remaining work

The A59 table is reduced to prime records, prime-square records and 2u records. All three-fold mixed records and both cube records are removed. A genuine prime-square record q^2 with l=d=q is not excluded by this theorem; q=2 is part of the four-step investigation. The q=3 square can have l=d=3 or l=9,d=1, and our 3u argument explicitly does not apply when u=3, because the reflected and sampled positions would then coincide.

For p=5, the structural table permits only the additional lengths 2,3,4,6 after the new exclusions: no odd-prime-square record can lift at p=5 (no odd prime divides 4) and no base period 9 is available. The lengths 2,3 occur for every odd r>=3: 2 by the affine construction r->r+1->0 with slope -(r+1), and 3 by f(X)=X+1-((r+3)/2)*(X-r)*(X-r-1), giving r,r+1,r+2,0. Length 4 at 5^v follows from the scaled affine -2 construction. Divisor lengths are translations. Only the length 6 record remains undecided by these theorems.

The central new tools are the shifted-return modulus (1), full 2-adic iteration valuation (3), and a quadratic-character obstruction on the last offset. No claim is made that remaining necessary records are sufficient. In particular this manuscript does not resolve Q3 for arbitrary r, nor increment the verified-original count.
