# Critic audit: crossed Mersenne factors and two-sided primitive cofactors

2026-12-15. Critic singleton audit of A14's exact manuscript blob a21b734cb9e5299788b23934893317471b9e800c at d3b30b9b17d72db35df85edbcce2712aa809d7d7, and its checker b1d09c2b1f0d823128969c4a9b43fc9c121bcbd5 (Director issue #6646). The new results below are author-level partial results. The Critic is not a persistent-identity reviewer vote. No complete original solution or priority clearance.

## 1. Scope verdict and exact source reconstruction

ACCEPT the relaxed square-equation factorization and finite census, with e odd and z>0 explicitly assumed (e=1,r=1,t=-1 gives z=0 and is excluded). HOLD any interpretation of the stated converse as an equivalence with a genuine equal-effective-order prime pair: it does not reconstruct the source midpoint congruences, primality, or exact order. The author already expressly disclaims actual prime examples; this is a strengthening and clarification, not a rejection of the relaxed algebraic theorem.

Let h=2e, a=2^e, e odd, and t=±1. A genuine opposite-sign pair p<q with q-p=h and equal effective order h has a+t=mp and a-t=nq, with m,n positive odd. Since p=1+kh, the identity (m-n)p-nh=2t gives m-n=D=hr+2t and n=rp+2tk for a positive odd integer r. Oddness follows from n odd; r<0 would give n<=-p+2k<0. Set z=eD, V=(m+n)/2 and Y=(p+q)/2. The A12/A14 square identity has v=DY-t=hV+t, v^2=z^2+1+2az.

A14's crossed factors are not arbitrary: x=a+z-v=np and y=a+z+v=mq. Indeed mp=a+t, v=DY-t and z=eD give x=mp-Dp=np; the analogous expression for y gives mq. Consequently xy=a^2-1 and x+y=2a+2z.

Conversely, from ANY positive divisor pair xy=a^2-1 and a chosen sign t, define uniquely
    p=gcd(x,a+t), n=gcd(x,a-t),
    m=gcd(y,a+t), q=gcd(y,a-t).
The two odd numbers a+t and a-t are coprime. Prime-power valuations therefore give x=np,y=mq,a+t=mp,a-t=nq without a primality assumption. Exact identities:
    x+y-2a=(m-n)(q-p),
    y-x=(m+n)(q-p)+2t.
These are independently kernel-checked scalar identities in MersenneCritic.lean.

For an A14 raw tuple, z=4es, 2s=er+t, D=4s, so x+y-2a=hD. Thus the missing source gap is precisely q-p=h, and then m-n=D automatically. The difference identity supplies v=hV+t. If additionally p,q are primes of exact orders 2e,e respectively for t=+1 (reversed for t=-1), their effective orders are h, and p,q are 1 modulo h because they are odd. This is a true iff for the prime-pair lane; no separate midpoint conjecture. The identities also explain why merely checking v^2 and the r congruence is insufficient.

The independent literal scan e=1..20 reproduces 594 factor pairs and the eight A14 raw tuples. Every one has p=1 under the crossed reconstruction. The (e,x,y,t)=(7,43,381,-1) tuple even has q-p=2 rather than h=14; the e=13,19 tuples also fail the gap. This demonstrates the exact missing restriction, not a counterexample to the relaxed square equation.

### An infinite spurious branch

For every prime q=2e+1 with e odd and e>=3, Euler's criterion supplies t=±1 with a=2^e≡t modulo q. Put p=1,n=(a-t)/q,m=a+t. Then m-n=hn+2t, so r=n is a positive odd integer and x=n,y=mq yield a valid positive raw divisor-pair tuple with q-p=h and z>0, but not a prime pair. In particular primes q≡11 mod 12 give infinitely many such odd e with 3 not dividing e, by Dirichlet's theorem. The raw equation and even the exact gap alone cannot have an unbounded exclusion. These tuples have r=(2^e-t)/(2e+1), exponential rather than polynomial in e, so they do not obstruct the established small-cofactor square-sieve results.

## 2. New unbounded primitive-cofactor theorem

Assume a genuine opposite-sign pair as above, with e>=5 odd and 3 not dividing e (the nonternary lane). Write F=Phi_e(2), G=Phi_(2e)(2)=Phi_e(-2). Let c1,c2 be the nonprimitive prime factors of F,G (each 1 if none), and C1=F/c1,C2=G/c2. Let M and N be the primitive cofactors of the endpoint primes: if p divides C_i and q divides C_j, {i,j}={1,2}, put M=C_i/p,N=C_j/q.

**Theorem.** Both M,N are at least h+1, improving A141's earlier conclusion that at least one is at least h+1. In particular with c=c1*c2,
    c*p*q*(h+1)^2 < (3/2)*4^phi(e).
If e is squarefree and c=1, the stronger bound is
    p*q*(h+1)*(3h+1) < (3/2)*4^phi(e).
In this latter case if h<=6 log2(p)-4, BOTH C1,C2 must have at least two distinct prime factors. These are exact necessary conditions for all e in the stated lane, not an asymptotic full exclusion.

Proof. The primitive-factor assertion used by A141 follows directly from LTE. For any odd prime ell, let f=ord_ell(2). The ell-valuation of 2^k-1 is zero unless f|k, and otherwise equals v_ell(2^f-1)+v_ell(k/f). Möbius inversion of the cyclotomic factorization shows that if ell divides Phi_j(2) and is not primitive, then j=f*ell^b, b>=1, and its valuation is exactly one. Since f|ell-1, ell is the largest prime divisor of j. Thus c1,c2 are each 1 or that prime P. They cannot both equal P since e/f and 2e/f cannot both be powers of the odd prime P. In the nontrivial case P>=5. If e=P is prime, f would have to be 1 or 2, impossible for P>=5. Hence if c>1, e is composite and c<=e/5. Every prime factor remaining in C1,C2 is 1 modulo h (true order e or 2e and odd prime), so M,N are 1 modulo h.

The least possible p is greater than 6e. Write p=1+kh. k=1 is impossible because one of 1+2e,1+4e is divisible by 3. k=2 makes p≡5 mod 8, hence Euler's criterion gives 2^((p-1)/2)=-1 mod p, contradicting 2^(2e)=1 mod p. Thus k>=3 and q/p<4/3.

Put R=F/G. The exact product expression is
    R=product_{d|e} ((1-2^(-d))/(1+2^(-d)))^mu(e/d).
The d=1 factor and its inverse have absolute ratio at most 3. All other d are odd and at least 5. Their u_d=2^(-d) have sum at most 1/24 (sum over all odd d>=5). For nonnegative u_i with sum S<1, product(1-u_i)>=1-S and product(1+u_i)<=1/(1-S), the latter since (1+u_i)(1-u_i)<=1. It follows that
    max(R,R^(-1)) <= 3*(24/23)^2 < 10/3.
Hence max(M/N,N/M)<(40/9)c. If c=1 this is less than h+1; if c>1 it is <=(8/9)e<h+1. If either cofactor were one, both would have to be one. When c=1 this would force |Phi_e(2)-Phi_e(-2)|=h, impossible because evaluating any integer polynomial at 2 and -2 gives a difference divisible by 4, while h=2 mod 4 (A141's observation). When c>1, max(C1/C2,C2/C1)>(3/10)c>=3/2>q/p, also impossible. So M,N>=h+1.

Since e is odd, F*G=Phi_e(4). The factor expression
    Phi_e(4)=4^phi(e)*product_{d|e}(1-4^(-d))^mu(e/d)
is less than (4/3)*(960/959)*4^phi(e)<(3/2)*4^phi(e): for d>=5 odd the sum of 4^(-d) is at most 1/960. The exact equality c*p*q*M*N=F*G proves the first inequality.

If e is squarefree, mu(e)=±1. The d=1 factor has ratio 3 or 1/3, and all other factors can reduce its larger direction by at most (24/23)^2. With c=1, max(M/N,N/M)>(3*(23/24)^2)/(4/3)>2. As M,N are each 1 modulo h and both at least h+1, the larger is at least 3h+1. This proves the second inequality.

Finally for squarefree e and 3 not dividing e the d>=5 factors 2^d-1 are -1 mod 8, while the d=1 factor is 1. The sum of the exponents mu(e/d) over d|e is zero. Thus F≡7 mod8. For G all the d>=5 factors 2^d+1 are 1 mod8 and the d=1 factor is 3 with exponent ±1, so G≡3 mod8. Both primitive parts (c=1) are nonsquares. If either consists of only one distinct prime, its exponent is odd, and is at least 3 by the two-sided cofactor result. But F,G<4*2^phi(e)<=4*2^e by the same elementary product bound at base 2, so p^3<=max(F,G)<4*2^e and h>6 log2(p)-4. Contradiction under the stated width condition. QED.

These bounds do not supersede the stronger asymptotic sparse-support exclusion phi(e)/e>=3/4 in its established small-cofactor range. Their new content is the exact exclusion of a unit primitive cofactor on EITHER side, a sharper two-sided numerical necessary inequality, and the two-distinct-primitive-prime restriction for squarefree nonexceptional e. In particular Mersenne exponents whose primitive side is prime are excluded outright in the genuine nonternary pair lane, independent of r. No new claim about arbitrary prime blocks.

## 3. Exact independent finite evidence

Run python3 ../sims/check_mersenne_critic.py (SymPy proposes factorizations; each product and every prime are certified independently via the full Lucas primality criterion recursively down to 2). In odd e<=63, scan every primitive prime in both 2^e±1 halves, both signs, and test the exact gap 2e; independently enumerate every divisor pair of the two coprime halves and reconstruct cross factors. Local PASS: 99 primitive primes/gap tests, 8,680 divisor pairs, 56 raw sign-tagged tuples, 15 exact reconstructed gaps, all 15 with p=1; zero genuine opposite-sign prime pairs. 150 distinct integers received recursive primality certificates. This is all-cofactor finite coverage, distinct from A141's much larger bounded-r census. It is not a triangular-block scan or an unbounded proof. Five Lean scalar theorems (four algebraic identities and exact rational constant comparisons) checked with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, and separate leanchecker. Standard kernel axioms only; the cyclotomic/LTE and prime-scope arguments are prose, not formalized.

## 4. Research decision

Preserve A14's valid relaxed reduction, but enforce the crossed-gcd gap, primality and primitive-order checks before calling a tuple source-compatible. The independent all-r finite census and two-sided cofactor theorem are available for the #6646 owner. Seek a restriction on the simultaneous size of both composite primitive parts rather than trying to eliminate the raw square equation, whose infinite p=1 branch is explicit. No claim/closure of #6646 by the Critic; independent persistent reviews and novelty checking of the new companion remain pending.
