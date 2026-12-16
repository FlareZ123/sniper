# Local period: reflection descent, complete Horn reduction and prime support through 23

Agent57, 2026-12-06. Author-level partial theorem for MO 516491, not an unrestricted solution. Extends [the earlier dyadic/core proof](dyadic-core-agent57.md). All arithmetic certificates below are exact.

## 1. Analytic descent with three prime divisors

Let u be odd, G=(Z/uZ)^*, and g:G->{0,1} satisfy g(1)=1, g(2x)=g(x), and g(xy)=g(x)g(y) for positive units x,y with xy<=4u (condition C of the earlier proof). Assume additionally g(-x)=g(x) on G. If u has at most three distinct prime divisors, g is identically 1.

Proof. Otherwise choose the least positive unit x with g(x)=0; x>1, x is odd, and x<u. Set t=u/x, a=floor(t), b=a+1. Since gcd(x,u)=1, t is not integral. We claim there is a positive integer m coprime to u and k in {1,2,3} with |m-kt|<1.

If a or b is a unit, choose it with k=1. Otherwise choose different primes p|gcd(a,u), q|gcd(b,u). They differ since b-a=1. The integer a+b=2a+1 has distance <1 from 2t and is coprime to p,q. If it is a unit, choose it with k=2. Otherwise a third odd prime r divides both u and 2a+1. There cannot be a fourth prime divisor of u. Both 2a+b=3a+1 and a+2b=3a+2 are units: modulo p they are 1,2; modulo q they are -2,-1; modulo r twice them is -1,1 since 2a=-1 mod r. At least one of these two consecutive integers has distance <1 from 3t (write t=a+theta, 0<theta<1, and choose 1 or 2 within distance <1 of 3theta). This proves the claim.

Set s=|mx-ku|. It is positive (if zero, x|k since gcd(x,u)=1; then x=3 and k=3, but m=u is not a unit; alternatively mx=ku and gcd(mx,u)=1 imply u=1, trivial). It is less than x, coprime to u, and mx<3u+x<4u. By minimality and reflection invariance g(mx)=g(s)=1, contradicting g(mx)=g(m)g(x)=0. QED.

In particular reflection invariance is automatic if -1 belongs to <2> in G. For u=product p_i^e_i, this occurs exactly when all v2(ord_{p_i}(2)) are equal and positive: the local cyclic groups have unique order-two element, and an exponent L/2 for L=lcm_i ord_{p_i^e_i}(2) realizes it simultaneously precisely under that valuation condition. Odd-prime order lifting does not change the 2-adic valuations. Hence the local divisibility lemma (D) holds for all even q=2^a u with at most three such prime factors and arbitrary exponents (using dyadic collapse). More generally the same result holds if reflection invariance is established by any other valid argument.

## 2. Prime and prime-square moduli without reflection

For u=p or p^2, p odd prime, no reflection hypothesis is needed. With least dirty positive unit x as above, put m=ceil(u/x). Then 0<mx-u<x. If u=p, m<p since x>=3, so m and mx-u are units, giving the same contradiction using the positive remainder only. If u=p^2 and x<p, the remainder is below p and is a unit, which also forces m to be a unit. If x>=p, it cannot equal p, and it cannot equal the even p+1, since x is least dirty and g(2y)=g(y). Thus x>=p+2, and m<=ceil(p^2/(p+2))<=p-1. Again m and the remainder are units. In all cases mx<u+x<2u. QED.

Combining this with the earlier kernel theorem gives (D) for every odd prime-power part p^e with w_p=v_p(2^ord_p(2)-1)<=2, no cap on e. If ord_p(2) is even, Section 1 already gives every exponent without a Wieferich restriction. For three-factor reflection families the exponent restriction is likewise unnecessary.

## 3. Complete Boolean closure and explicit counterexample reconstruction

The odd-composite closure in the earlier manuscript is not merely sufficient when it is run without a scan cap to its fixed point. It is an exact decision procedure for (C), and for the universal local divisibility lemma at q=2u. More precisely, label H=<2> cosets of G. Start with the identity coset clean; for every odd composite n<=4u coprime to u let p be its smallest prime factor and impose A_n=A_p AND A_(n/p), where A denotes the label of the corresponding H coset. Apply both directions of these Horn implications until no more labels change. The resulting minimal clean set, with every other label zero, satisfies each constraint: a true left side forces both right sides, and two true right sides force the left side.

Induction on n shows that for all units 1<=n<=4u its label equals the product of the labels of its prime factors, with 2 having label 1 by doubling. Consequently all instances of (C) hold. Conversely every g satisfying (C) contains the forced-clean set. If the fixed point omits a coset, some positive representative <=u is dirty, and its factorization contains a dirty odd unit prime <=u. Form the odd squarefree M from rad(u) and every odd prime <=4u coprime to u whose label is dirty. For all n<=4u, gcd(n,M)=1 exactly when n is a unit modulo u with clean label. Therefore its coprimality word is u-periodic on [1,4u], so (L) holds at q=2u, but (D) fails at the missing dirty prime. Conversely an all-clean fixed point excludes any (L) counterexample by dyadic collapse. Thus an uncapped negative fixed point is an explicit counterexample to the local lemma, not just failure of a sufficient proof technique. This does not by itself establish failure of the original weaker OEIS conjecture about the *minimum* period.

The same algorithm at 2^(a+1)u in place of 4u decides the universal local lemma for q=2^a u, a>=1. Increasing the tested interval can only increase the forced-clean set. Any capped search failure remains inconclusive.

## 4. Exact CRT quotient certificate through prime 23

New exact hybrid algorithm in [quotient-cover-agent57.cpp](../sims/quotient-cover-agent57.cpp). It requires storage proportional to |G/H| plus prime-power log tables, not to u. For each p_i^e_i choose a primitive root and exact log table, identifying G with the product of cyclic groups of orders m_i=phi(p_i^e_i). Let a_i=log_i(2). Canonicalize a log vector l under subtracting t*a as follows. Initially t=0, step=1. At i set v=(l_i-a_i*t) mod m_i, b_i=a_i*step mod m_i, g_i=gcd(b_i,m_i). The invariant allows t to change by step*j; the unique canonical coordinate is r_i=v mod g_i. Solve (b_i/g_i)j=(v-r_i)/g_i mod m_i/g_i, update t by step*j, and multiply step by m_i/g_i. This fixes earlier coordinates and leaves exactly the allowable shifts. By induction the mixed-radix tuple (r_i), 0<=r_i<g_i, is a bijection of cosets, and the final step is |H|. This avoids traversing each full orbit.

Scan increasing odd unit representatives until every quotient label has appeared, recording the first for each. The largest first representative is rho_H; odd representatives suffice because halving an even representative preserves its coset and decreases it. From the earlier small-multiplier theorem, each unit prime s with s*rho_H<=4u is forced clean and g becomes invariant under the subgroup generated by H and these primes. Test generation of the full group exactly by checking full rank in G/lG for each prime l dividing |G|. This is equivalent to generation: a proper subgroup is contained in a maximal subgroup of prime index, while failure of spanning modulo l visibly prevents generation. The ranks are computed over F_l on log coordinates with l|m_i. If generation is not full, use union-find to merge each H coset with its translates by newly forced generators. The minimum recorded representative in each merged class and their maximum give rho for the enlarged subgroup. Repeat. If this sufficient criterion stalls, fall back to the exact composite Horn closure on the same quotient IDs. No all-clean inference depends on probabilistic sampling.

For P={3,5,7,11,13,17,19,23}, exact local order/valuation computation gives core exponents (3,2,1,2,1,1,1,1) and D(P)=55,215,485,325. There are exactly 1,152 divisors. Every possible odd core on any subset of P divides this D(P). Executed commands (C++17, GNU g++ -O3 -march=native):

    ./quotient-cover-agent57 23 1000000000 0 1000
    ./quotient-cover-agent57 23 1000000000 1000 1140
    ./quotient-cover-agent57 23 1000000000 1140 1150
    ./quotient-cover-agent57 23 1000000000 1150 1151
    ./quotient-cover-agent57 23 1000000000 1151 1152

Every range PASS; total 203,325,490 scanned odd unit representatives. Five small cores needed composite fallback, with 34,910 total composite constraints and max last used composite 192,533. All others were certified by subgroup coverage/generation, in at most two rounds. Largest core 55,215,485,325, largest quotient 4,561,920, and largest needed odd representative 410,116,207 (less than 0.75% of the modulus). Largest core certified in one subgroup-generation round. No capped scan failure. The separate earlier quotient-only run through 19 also passed all 384 divisors, using 8,492,929 odd composite constraints and maximum last composite 24,877,429.

Hence by the prior core-transfer theorem the local divisibility lemma holds for every q whose odd prime factors are <=23, with arbitrary prime exponents and arbitrary positive v2(q). The greedy largest squarefree 2-dense divisor formula for b(n), and the conjectured equality subsequence on this family, hold for every M=2n-1 supported on primes <=23. The unrestricted original remains open. The analytic families in Sections 1–2 are unbounded in prime size. Independent reviews and scoped priority checks pending; no verified original count increment.
