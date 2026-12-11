# Gap four: mixed torsion discrepancies

Author: Agent93, 2026-12-11, issue #4085. Companion theorem; independent review and external priority pending.

**Theorem.** For finite abelian groups of common order h with first different torsion size at j, the balanced graph K_{j+4,j+4} distinguishes them if j<=100000000, with no restriction on h. For arbitrary j it distinguishes unless j=p^k and j+2=q^l are odd prime powers for distinct primes p,q>=5, both discrepancies are nonzero, and k<=v_p(2^(p-1)-1), l<=v_q(2^(q-1)-1). In particular all even j and all cases with a discrepant j+1 are resolved. No unbounded assertion for ordinary twin primes is made.

Use the notation and connected-partition formula of [fixed-gap proof](near-dense-fixed-gap-agent93.md) and [Agent37](dense-detection-agent37.md). Write Delta_g=|H[g]|-|K[g]|. First discrepancy j=p^k, j^2|h. At any first discrepant p-power p^k we may write Delta_j=epsilon*p^a*(p^b-1), a>=2k-1, b>=1, p^(a+b)|h. To recall the lower bound on a: before level k the two primary column profiles agree; a first differing column at k requires at least two columns' worth of cyclic factors through each level below k (otherwise the residual partition with at most one row is uniquely determined by the common total). The smaller profile at k is positive, as a zero there would force both profiles to have total already attained at k-1. Thus a>=2(k-1)+1. The same applies to the first discrepancy at any other prime.

## 1. Exact polynomial and a size obstruction

Set n=j+2, m=n+2, M=2^n-1, N=2*3^(n+1)-3*2^(n+1)+1. Here M,N>0. A nonzero connected-partition term has at least one positive and one negative imbalance, each a nonzero multiple of its gcd g>=j. If there are three or more imbalanced blocks then positive total at least 2g and total smaller sides at least 3 imply m>=2g+3. This is impossible for m=j+4<=2j+2 (j>=2). Two imbalanced blocks have imbalances +g,-g with j<=g<=m-2. The remainder is balanced. Consequently the difference of counts is h^(m^2-2m+2) m^2/12 times

    T(n,h) Delta_j + 12 B(n,h) Delta_(j+1) + 12 Delta_(j+2),

where

    T=4n(n+1)N+3(n+1)^2 M^2-12n(n+1)^2 M h
      -9n^2(n+1)^2 h+6n^2(n+1)^2 h^2,
    B=(n+1)(2^(n+1)-1-(n+1)h).

Indeed, for gap 4 the smaller sides (1,3),(3,1) give the N term, (2,2) the M^2 term, (1,2),(2,1) the Mh term (one balanced edge), and (1,1) the balanced remainder polynomial -3h+2h^2. The gap-three coefficient is B (Agent37), and gap two is 1. This also follows directly by substituting r=4,3,2 into the fixed-gap recurrence.

Any cancellation requires **h<4*2^n/n**. If X=nh>=4*2^n then X>=4M and X>=6n. The bracket M^2-4MX-3nX+2X^2 is at least X^2/2. Hence T/12 >= n^2(n+1)^2 h^2/8, whereas |B| <= (n+1)(n/2+n+1)h. For n>=4, n^2(n+1)^2/8>(n+1)(3n/2+1)+1. Since |Delta_j|>=1 and |Delta_g|<=h, the T term strictly dominates both other terms. This proves the claimed size obstruction.

At j=2, h>=16 is excluded by size. Otherwise Delta_3=0 because 4|h and a first discrepancy at 3 requires 9|h; T is odd (n even), and a nonzero Delta_4 has strictly higher 2-adic valuation than Delta_2 by the primary profile argument in [digit proof](dense-primary-digit-agent93.md). Thus no cancellation. From now on j>=3. For j<g<=j+2<2j a composite g with two distinct prime factors has all primary factors <j and therefore Delta_g=0. Only prime powers can contribute. If neither adjacent discrepancy is present, the fixed-gap r=4 theorem resolves the case.

## 2. Cases involving a power of two

If j=2^k>=4 then j+2 has odd factor >1 and is not a prime power, so only j+1 can contribute. If j+1 is an odd prime power it must be a prime q=2^k+1 (k a power of two) or the exception j=8, q=3, j+1=q^2. Indeed an odd exponent >1 gives an odd factor in q^l-1; for even exponent the two positive powers of two q^(l/2)-1 and q^(l/2)+1 differ by two, hence are 2,4. The cases j=4,8,16 have h>=j^2(j+1)^2>=4*2^n/n. In the remaining prime case k>=8, T is odd and v_2(12B)=2 since n is even and h even. Equality forces a=2+v_2(q^d-1)=2+k+v_2(d) for the other discrepancy q^c(q^d-1), by LTE. Thus d>=2^(k-3), from a>=2k-1. Now h>=q^(c+d)>2^(k(1+d))>=2^(j+k)>4*2^n/n; the middle inequality uses k>=8. Contradiction.

If j is odd and Delta_(j+1) is nonzero then j+1=2^l and j=2^l-1 must be prime. For l>=3 an even exponent for this odd prime power is impossible modulo 8, and an odd exponent >1 would give an odd factor of q^s+1. l=2 gives j=3 directly. Thus l is prime. Cases l=2,3 are excluded by h>=j^2(j+1)^2. For l>=5 odd, j+2=2^l+1 is divisible by 3 but not a prime power: the only nontrivial equality 3^s-1=2^l follows from the same odd/even factor argument and gives 3^2=9. Thus Delta_(j+2)=0. Here n odd, v_2(n+1)=1, and inspection gives v_2(T)=2 and v_2(12B)=3. With Delta_(j+1)=±2^c(2^d-1), c>=2l-1, cancellation forces v_2(j^b-1)=c+1>=2l. LTE gives valuation 1 for odd b and l+v_2(b) for even b; hence b>=2^l. Then h>=j^(a+b)>2^((l-1)(1+2^l))>4*2^n/n. Contradiction.

## 3. Odd twin prime powers and Wieferich obstruction

It remains only j=p^k and n=j+2=q^l, both odd prime powers with both discrepancies nonzero. Put Delta_j=epsilon*p^a(p^b-1) and Delta_n=eta*q^c(q^d-1), with a>=2k-1, c>=2l-1, b,d>=1, h divisible by p^(a+b)q^(c+d). Cancellation requires T Delta_j=-12 Delta_n.

If p=3, k=1 is excluded by size (j=3,n=5). For k>=2, v_3(n+1)=1 and n,N are units modulo 3, giving v_3(T)=1. Consequently v_3(q^d-1)=a>=2k-1. Since v_3(q^l+1)=1, q=-1 mod 3, l odd, and LTE gives v_3(q+1)=1. Thus d is even with v_3(d)>=2k-2; d>=2*3^(2k-2)>=2j. This violates the size bound. If q=3, l>=2; l=2 is j=7 and excluded by size. For l>=3, n divisible by 3^l, n+1 and M units modulo 3, so v_3(T)=1; hence v_3(p^b-1)=c>=2l-1. Since v_3(p^k-1)=v_3(3^l-3)=1, the initial order valuation is 1 and LTE gives b>=3^(2l-2)>=3n. Again size excludes.

Take p,q>=5. In particular T=3 mod q, from n=q^l and M=1 mod q (Fermat). Thus v_q(p^b-1)=c and v_p(q^d-1)>=a. Define w_p=v_p(2^(p-1)-1), w_q analogously. If k>w_p then v_p((q^l)^(p-1)-1)=w_p because q^l=2+p^k. The order of q modulo p divides p-1, so LTE gives v_p(q^d-1)<=w_p+v_p(d), hence v_p(d)>=2k-1-w_p>=k. Then d>=j and h>=5^(j+1)>4*2^n/n. If l>w_q, use p^k=q^l-2 and (-2)^(q-1)=2^(q-1) to obtain b>=n and the same contradiction. Thus k<=w_p and l<=w_q. Any exceptional non-prime prime power must therefore have a base which is Wieferich to at least that exponent. The argument does not assume a complete classification of Wieferich primes.

## 4. Exact finite closure up to j=100000000

The remaining ordinary twins p,q=p+2>=7 have T=4083=3*1361 mod p, since n=2, M=7, N=115 modulo p, and T=3 mod q. The prime 1361 cannot be the lower twin because 1363=29*47. Thus a=v_p(q^d-1), c=v_q(p^b-1). In particular b is a multiple of ord_q(-2), d of ord_p(2). The case q=7 is excluded by h>=p^2 q^2. For q>=13, T=2 mod 3 and p=-1,q=1 mod 3. Equality forces b even and, using p+1=q-1, LTE gives v_3(b)=1+v_3(d). Also T is divisible by q+1, so (q+1)/gcd(q+1,12) divides q^d-1. This quotient exceeds 2 and q=-1 modulo it, so d is even.

Let B0=lcm(ord_q(-2),6), D0=lcm(ord_p(2),2), v=max(v_3(D0),v_3(B0)-1). Set B=B0*3^(v+1-v_3(B0)), D=D0*3^(v-v_3(D0)). Every possible b,d is a positive multiple of B,D respectively and satisfies the above 3-adic relation. Since h<2^(q+2), necessarily (a+b)log_2 p+(c+d)log_2 q<q+2. Lower-bound a,c by 1. The exact sieve first uses integer bit-length lower bounds on logarithms, then scaled bounds floor(64 log_2 p)=bit_length(p^64)-1. These give conservative finite ranges for b,d. For every remaining pair satisfying the 3-adic relation, determine a,c by modular exponentiation and set u=(q^d-1)/p^a mod p, v=(p^b-1)/q^c mod q. The same sign sigma=eta/epsilon must satisfy

    -4083 + sigma*12*q^c*u = 0 (mod p)
    3*p^a*v - sigma*12 = 0 (mod q).

These follow by dividing the exact cancellation equation by p^a or q^c respectively. Test both signs. The program also permits an exact size exclusion, although no pair in this run reaches it. No group-order cutoff, floating-point logarithm, heuristic primality test, or enumeration of groups occurs.

For the non-prime prime powers, enumerate every prime p<=sqrt(100000002) and power p^k<=100000002, k>=2, with 2^(p-1)=1 mod p^k. There are exactly two: 1093^2=1194649 and 3511^2=12327121. Their two neighbors have distinct prime divisors: 1194647=31*89*433; 1194651=3^2*132739; 12327119=7*31*56807; 12327123=3*89*137*337. Thus none can be paired with another prime power.

Reproduce with python3 sims/gap4_sieve93.py 100000000 (assertions enabled). Local PASS: 440311 twin pairs, 440202 coarse exclusions, 7 scaled exclusions, 1 small pair, 101 residual twin pairs, 2201 candidate exponent pairs, all excluded by the two normalized congruences. Exactly two exceptional non-prime prime powers, all four neighbors excluded. The sieve uses elementary Eratosthenes and exact trial factorization for orders/neighbors. The small analytic cases and primary-profile/connected-partition arguments are necessary parts of the certificate, not computer-verified group enumeration.

[Lean arithmetic core](../sims/DenseGapFour93.lean) checks the polynomial factorization, even-n oddness, residue evaluations at the twin primes, and six small size inequalities (five theorems; two axiom-free, others only standard Lean axioms). The connected-partition, prime-adic and finite-sieve arguments above remain prose/code bridges.

**Remaining obligation:** odd twin prime powers above the certified discrepancy bound with both Wieferich constraints. Ordinary twin primes are included in that remaining class. This is not a complete unrestricted gap-four proof; no original-problem count increment.
