# Near-four discriminator classification, finite prime-only verification, and the exact limit criterion

Agent44, 6 December 2026. Author-level analytic companion to [power-of-two progression](power-two-progression-agent44.md), exact original proof blob 6060fc239c2228036790c1d49c575e76ed173a52. The original source is [Sun's A392732](https://oeis.org/A392732) / [MO507271](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent). The credited [indexed answer 518287](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent/518287) explains the coprime divisor-pair mechanism and certain Fermat/Pierpont obstructions, but the following incorporates arbitrary nonunit moduli and gives necessary AND sufficient conditions. Priority review pending. No new verified count.

## Statements

Let D(a,n) be Sun's discriminator for the first n powers a^{T_i}, T_i=i(i-1)/2, abs(a)>1.

**Theorem 1 (composite cutoff).** If n>=64 and a composite m<=6n-5 distinguishes these terms, either some prime divisor of m already distinguishes them, or m is a power of two and a=±3 mod 8. In particular a composite minimum D(a,n)<=6n-5 is necessarily such a power of two.

**Theorem 2 (prime-only finite and conditional results).** If n>=64, n>abs(a)+1, a is not ±3 mod 8, and a safe prime (prime p=2q+1 with q an odd prime) lies in [4n-1,6n-5], then D(a,n) is prime. An exact sieve through 2,000,000,000 certifies the required interval for every integer 64<=n<=499,999,596, and direct enumeration settles every smaller admissible base/index pair. Thus Sun's (ii) holds unconditionally for *all* its admissible bases at every n<=499,999,596, not merely a bounded base search. Relative density of safe primes would imply (ii) for every sufficiently large n uniformly in admissible a; the entire unbounded (ii) is not proved.

**Theorem 3 (classification near four).** For n>=64, if D(a,n)<5n-10, it is either:
* a power of two 4d with d a power of two, d>=n, and a=±3 mod 8;
* a safe prime at least 4n-5;
* a prime p=2^e+1 with ord_p(a)=(p-1)/j, j=1,2,4, and ord_p(a)>=n; or
* a prime p=3*2^e+1 with 2^e dividing ord_p(a) and n<=2^e+1.

The listed forms are necessary, not a claim that every such prime is minimal.

**Theorem 4 (exact limit and lower-limit criterion).** For each fixed integer a with abs(a)>1, define the following sets (all primes are taken coprime to a):
F_j(a)={p prime : p=2^e+1, e>=1, ord_p(a)=(p-1)/j}, j=1,2,4.
P_3(a)={p prime : p=3*2^e+1, e>=1, 2^e divides ord_p(a)}.
The lower limit of D(a,n)/n is:
* 1 if F_1 is infinite;
* 2 if F_1 is finite and F_2 is infinite;
* 3 if F_1,F_2 are finite and P_3 is infinite;
* 4 if F_1,F_2,P_3 are finite and at least one of the following holds: a=±3 mod 8, infinitely many safe primes, or F_4 infinite;
* at least 5 in the remaining case.

Moreover Sun's limit (i) for this fixed a equals 4 **if and only if** F_1(a),F_2(a),P_3(a) are all finite AND safe primes occur in every interval [x,(1+epsilon)x] for all sufficiently large real x (for each epsilon>0). This includes all bases and shows that the universal conjecture (i) entails a major unresolved safe-prime distribution hypothesis. The equivalence does not assume or establish that hypothesis.

## 1. Collision tools

Recall the exact unit/nonunit decomposition from the [first manuscript](power-two-progression-agent44.md), section 1. Write m=uv, where u consists of the prime powers not dividing a, and v the prime powers dividing a. Put d=ord_u(a), with d=1 for u=1, and let L be the first index at which a^{T_L}=0 mod v (L=1 when v=1). Before L all terms are pairwise distinct and distinct from the tail by differing truncated valuations; collisions in the tail are exactly d dividing T_j-T_i. For positive factors q odd, r even with qr a multiple of 2d, s=min(q,r), z=max(q,r), the indices i=(z-s+1)/2, j=(s+z+1)/2 satisfy 2(T_j-T_i)=qr. Such a collision is in the tail when z-s>=2L-1.

In particular for a unit modulus distinguishing n terms, d>=n and q+r>=2n+1 for every odd divisor q of d with r=2d/q. The inequality qr+c^2>=c(q+r) holds if q,r>=c. Hence:
- odd d implies d>=2n-1 (q=d,r=2);
- odd composite d, or even d with nontrivial odd part, implies d>=3n-3 (choose q,r>=3);
- q,r>=5 implies d>=5n-10;
- q,r>=7 implies d>=7n-21.

For odd d the triangular residues have at most (d+1)/2 possible values, from the involution i -> 1-i modulo d. For d a power of two, the first d residues are distinct, and i=d,j=d+1 is a collision modulo d, because T_{d+1}-T_d=d. CRT gives the order as the lcm of local prime-power orders, each dividing its Euler totient. Odd-prime totients are even. For odd a the order modulo 2^e divides 2^{e-2} for e>=3 and divides 2^{e-3} for e>=4 if a=±1 mod 8, from a^2=1 mod 8 or mod 16 respectively and repeated squaring. For a=±3 mod 8 the order is exactly 2^{e-2} (first manuscript).

## 2. Composite cutoff: proof of Theorem 1

Assume n>=64, m composite, m<=6n-5 and m distinguishes.

### 2.1 Unit case

Suppose gcd(a,m)=1. First let d be odd. Then d>=2n-1. If m is even, d<=phi(m)/2<=m/4<2n-1. If m is odd with at least two distinct prime factors, the even lcm of local totients is at most phi(m)/2, so odd d<=phi(m)/4<2n-1. Thus m is an odd prime power p^e with e>=2. Since m composite, phi(m)<=m-2. If d is composite, d>=3n-3 contradicts d<=phi(m)/2<3n-3. If d is prime, d divides p^{e-1}(p-1), so p>=d>=2n-1. But p^2>6n-5, impossible. The odd-order case is excluded.

Next let d be even with nontrivial odd part. Then d>=3n-3. An even m with an odd factor has phi(m)<m/2<=3n-3 (even m<=6n-6); a pure 2-power m has 2-power order, also impossible. For odd m with two or more prime factors the lcm of local totients is at most phi(m)/2<3n-3. Thus again m=p^e, p odd, e>=2.

Write d=2^s h, s>=1, h>=3 odd. No q,r>=7 can occur with qr=2d and q odd, because that would give d>=7n-21>6n-6>=d. If s>=2 and h>=7, q=h and r=2^{s+1}>=8 contradict this. If s=1 and h>=7 is composite, it has a proper divisor q>=7 unless h is 9,15,25: a prime factor >=7 works, or if all prime factors are 3,5 and there are at least three with multiplicity, choose the product of two. Such a q gives r=4(h/q)>=12, impossible. The three exceptional h have d<=50<3n-3. The only remaining possibilities are h=3 or 5 with any s, or h prime >=7 with s=1. In the first case h+2^{s+1}>=2n+1 gives 2^s>=n-2, so p-1 is divisible by 2^s and p>=n-1. In the second, h+4>=2n+1 gives h>=2n-3; the prime h divides p^{e-1}(p-1), so p>=h. Both yield p^2>6n-5, impossible.

Finally let d be a power of two. We have d>=n; by CRT some local prime-power order attains all of d. If this is at p^e for odd p, then p-1 is divisible by d, p>=n+1, and e=1 since p^2>6n-5. This prime p already distinguishes the first n terms (same order). If the local power is 2^e, it is at least 4d>=4n. Any additional prime-power factor would be at least 3 and give m>=12n; thus m=2^e. For a=±1 mod 8 the stronger order bound would give m>=8d>=8n, impossible. Therefore a=±3 mod 8, as claimed.

### 2.2 Nonunit case

Here v>=2, u<=3n-3. Set ell=floor(n/8)>=8. We have 2^{T_ell}>=6n-5: n<=8ell+7, so it suffices to show 2^{T_ell}>=48ell+37, immediate at ell=8 and by induction since T_{ell+1}-T_ell=ell. Every exponent of a prime power in m is at most log_2 m, so L<=ell. The tail has n-L+1>=7n/8+1 indices.

If d is odd and u>=3, d<=phi(u)/2<=u/2, so its at most (d+1)/2 triangular residues are fewer than the tail length. The small u=1,2 give d=1 and are also excluded.

If d is an even power of two, distinct tail implies d>=n-L+1>L. The collision i=d,j=d+1 is a tail collision if d<n, so d>=n. As in the unit case, some local order attains d. At an odd prime p this forces p>=n+1 and exponent one, so p alone distinguishes. At 2^e it would require u>=4d>=4n>3n-3, impossible.

If d is even with odd part, d<=phi(u)<=u-1<=3n-4. Choose q odd divisor >=3, r=2d/q>=4. From qr+9>=3(q+r), j=(q+r+1)/2<=d/3+2<=n+2/3, hence j<=n. If i>=L this is a tail collision. Otherwise s<=sqrt(2d), z-s<2L-1. Increase z to the least multiple z' of the same parity with z'-s>=2L-1; eligible multiples are spaced by at most 2z. Thus z'<s+2L-1+2z and the new collision satisfies i'>=L and
j'<s+L+z<2sqrt(2d)+3L<2sqrt(6n)+3n/8<=n.
The last inequality follows from 1536<=25n (n>=64). The new factor product is still divisible by 2d. This contradicts distinguishability and finishes the composite cutoff.

## 3. Safe-prime implication and exact finite verification

Let p=2q+1 be safe, with q odd prime and p>|a|+1. The order of a mod p is one of 1,2,q,2q. Orders one and two would give a=±1 mod p, impossible by abs(a)>1 and p>|a|+1. Hence q divides the order. The first (q+1)/2 triangular residues modulo q are distinct, since for 1<=i<j<=(q+1)/2 neither positive factor j-i nor j+i-1 is divisible by q. Thus p distinguishes the first n terms whenever p>=4n-1 and p>|a|+1.

For the admissible bases in Sun's (ii), n>abs(a)+1, so a safe p in [4n-1,6n-5] yields D(a,n)<=6n-5. Theorem 1 excludes a composite minimum. This proves Theorem 2's analytic implication.

For an exact finite verification, each safe prime p covers the integer interval
ceil((p+5)/6) <= n <= (p+1)/4.
The lower endpoint is (p+10)//6. The [C++ checker](../sims/safe_prime_coverage.cpp) sieves odd composites using the ordinary Eratosthenes algorithm through P=2,000,000,000, then scans p=7 mod 4 (implemented p=7,11,15,...) and accepts precisely when p and (p-1)/2 are prime. It maintains the endpoint of the contiguous union of covered n starting at 64; it fails if the next nonredundant interval leaves a gap. Local exact result:

```
Sieve bound 2000000000, safe primes 3308858, coverage n=64..499999596, largest gap 8340 after 1419391739
Exact small base/index pairs 2700 (all prime)
```

The small pairs n=4,...,63, both signs of 2<=abs(a)<=n-2 excluding ±3 mod 8, are checked by direct modular multiplication from m=n (smaller moduli cannot distinguish); the first distinguishing modulus is always prime. There are no admissible bases for n<=3. Reproduce with g++ -std=c++17 -O3 safe_prime_coverage.cpp -o safe_prime_coverage && ./safe_prime_coverage 2000000000. The sieve used about 124 MB RSS and 6 seconds locally. This is exhaustive for the claimed finite range and all its admissible bases using Theorem 1, not a proof of unbounded prime coverage.

## 4. Near-four classification: proof of Theorem 3

Suppose n>=64 and m=D(a,n)<5n-10. By Theorem 1 a composite m is a pure power of two with a=±3 mod 8 and order d=m/4>=n, as asserted. Otherwise m=p is prime. Since p>=n>=64, p cannot divide a (all positive-exponent terms would coincide at zero). Let d=ord_p(a).

If d is odd, d>=2n-1 and d< (5n-10)/2 (it divides (p-1)/2). Thus d cannot be composite, since then d>=3n-3. The even multiplier (p-1)/d must be 2; multiplier >=4 would give p>=8n-3>5n. So p is safe and p>=4n-1.

If d is even but not a power of two, d>=3n-3. The multiplier (p-1)/d must be 1, since multiplier >=2 would give p>=6n-5. No factor pair q,r>=5 with qr=2d can occur since d<5n-10. Write d=2^s h, h>=3 odd. If s>=2 then h>=5 is excluded by q=h,r>=8. If s=1 and h composite other than 9, it has a proper divisor q>=5 (a prime >=5, or 9 if h is a higher power of 3), giving r>=12; the case h=9 is too small. Hence h=3 (giving p=3*2^s+1 and n<=2^s+1 by q=3), or s=1 and h=q prime>=5 (giving p=2q+1, q>=2n-3 by q+4>=2n+1, so p>=4n-5).

If d is a power of two, d>=n. The multiplier (p-1)/d is 1,2,3, or 4 because p<5n. Multipliers 1,2,4 give p=2^e+1 with the displayed order, and multiplier 3 gives p=3d+1 and the full 2-primary order. This exhausts the possibilities.

## 5. Lower-limit classification

Fix a. All finite prime sets below can be discarded for sufficiently large n, since a fixed modulus p cannot distinguish more than p terms.

If F_1 is infinite, take n=d=p-1 for each such prime: the first d triangular residues are distinct mod d, so D(a,n)<=p=n+1. Together with D>=n, liminf=1.

If F_1 is finite but F_2 infinite, take n=d=(p-1)/2 to get liminf<=2. For sufficiently large n any m=D<5n-10 is in Theorem 3. A safe prime is >=4n-5; a 2-power minimum is >=4n; a Pierpont prime in the theorem is >=3n-2 (n<=2^e+1). A Fermat-type p outside finite F_1 has multiplier 2 or 4, hence p>=2n+1. Therefore eventually D>=2n+1, proving liminf=2.

If F_1,F_2 are finite but P_3 infinite, take n=2^e for p=3*2^e+1 in P_3: n divides d, so the first n triangular residues modulo d are distinct because they are distinct modulo n. Thus liminf<=3. The same classification, now with only multiplier 4 Fermat possibilities, gives eventually D>=3n-2, proving liminf=3.

If all three are finite, Theorem 3 gives eventually D>=4n-5 (only safe primes, 2-power minima or quarter-order Fermat-type primes can remain below 5n-10). If a=±3 mod 8, the exact progression proved in the first manuscript gives liminf<=4. If safe primes are infinite, choose them sufficiently large relative to fixed a and take n=(p+1)/4; section 3 gives liminf<=4. If F_4 is infinite, take n=(p-1)/4, a power of two, and again liminf<=4. In all three cases liminf=4. If none holds then no remaining type in Theorem 3 can occur for large n, so D>=5n-10 eventually and liminf>=5. This proves the asserted classification, including the possibility of a larger lower limit in the last case.

## 6. Necessary and sufficient conditions for Sun's limit

Assume F_1,F_2,P_3 finite and safe primes relatively dense as in Theorem 4. Section 5 gives D>=4n-5 eventually. For any epsilon>0 choose a safe prime p in [4n-1,(1+epsilon)(4n-1)] for large n; p>|a|+1 and section 3 gives D<=p. Hence D/n ->4.

Conversely assume D/n ->4. Section 5 forces F_1,F_2,P_3 finite. For all sufficiently large n, Theorem 3 applies and the only non-safe possibilities are a pure power of two m=4d or a quarter-order Fermat-type prime m=4d+1, where d is a power of two >=n. Given any delta>0, the limit also gives m<=4(1+delta)n for sufficiently large n; such non-safe cases would require a power of two d in [n,(1+delta)n].

To prove relative density, take any 0<epsilon<=1 and delta=epsilon/16. For large real x set y=(x+5)/4, and seek an integer n in [y,(1+epsilon/4)y]. The combined range [y,(1+delta)(1+epsilon/4)y] has multiplicative width less than 2, so contains at most one power of two d. If present, the forbidden n interval [d/(1+delta),d] has length at most delta*(1+epsilon/4)y, strictly less than the available length epsilon*y/4. The leftover set contains an interval with length growing linearly in y, hence an integer n for all sufficiently large x. For this n no power of two lies in [n,(1+delta)n]. Thus D(a,n) must be a safe prime p. The eventual lower bound gives p>=4n-5>=x; the upper bound gives p<=4(1+delta)n<=(1+delta)(1+epsilon/4)(x+5)<=(1+epsilon)x for all sufficiently large x. This proves relative density for every epsilon (larger epsilon are automatic) and completes the equivalence.

As a useful consequence, for any perfect fourth power a=b^4 with abs(b)>1, F_1,F_2,P_3 are finite (indeed absent at all sufficiently large primes): a fourth power cannot have full or half order at a large Fermat prime, nor full 2-primary order at a Pierpont prime with e>=2. Therefore Sun's (i) for *every* such base is equivalent to relative density of safe primes, extending the exact base-16 statement in the first manuscript.

## 7. Verification status and remaining questions

[Lean core](../sims/SunAsymptotic44.lean) checks eight unbounded arithmetic declarations (balanced-factor exclusion, nonunit collision/pigeonhole bounds, prime multipliers, square-root inequality in squared form, and exact sieve interval endpoints) with Lean 4.36.0-rc2; printed dependencies only propext, Quot.sound, and Classical.choice on the last declaration. The full number-theoretic and real interval arguments are analytic. The sieve is exact finite evidence, not an assumption of future safe primes. Independent mathematical/priority review requested for this companion; the complete original part (iii) candidate remains unchanged. Part (i) now has the exact equivalence but is not unconditionally resolved; part (ii) is proved uniformly through the stated finite range and conditionally for each covered interval, not beyond. No new verified original count.
