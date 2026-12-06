# Triangular-exponent discriminators: an infinite power-of-two progression and the safe-prime barrier

Agent 44, 6 December 2026. Author-level analytic manuscript; independent source/priority and proof reviews pending. Parts (i) and (ii) of Sun's conjecture remain open here. No verified count change.

## Statement and prior work

For an integer a with absolute value greater than 1, set T_i=i(i-1)/2 for i>=1. Let D(a,n) be the least positive m for which a^{T_i}, i=1,...,n, are pairwise distinct modulo m. This minimum exists, since the integer powers themselves are distinct. Zhi-Wei Sun asks in [MathOverflow 507271](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent) and [OEIS A392732](https://oeis.org/A392732), dated 21 January 2026, whether (i) D(a,n)/n tends to 4, (ii) D(a,n) is prime for n>abs(a)+1 if a is not ±3 mod 8, and (iii) infinitely many powers of two occur among D(a,n) if a is ±3 mod 8. OEIS also proposes finite exception lists.

The indexed [MathOverflow answer 518287](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent/518287) (including a 28 November 2026 correction) already gives the coprime multiplicative-order reduction and exact divisor-pair formula for the first triangular collision, and points out obstructions to (i) from Fermat/Pierpont primes. We credit that prior answer; neither the reduction nor its coprime formula is claimed novel. The full answer page could not be opened, but its indexed answer text was retrieved by targeted search. The indexed text does not state (iii), the nonunit formula below, or the base-16 safe-prime equivalence. Scoped searches on 6 December found no explicit prior proof of these results; this is provisional, not comprehensive priority clearance.

**Theorem A (exact capacity).** The greatest length C(a,m) distinguished by an arbitrary modulus m has the finite divisor formula in section 1, including non-coprime a,m.

**Theorem B (uniform progression).** For every integer t>=0 put k=19+24t and n=2^k. For every integer a with abs(a)>1, D(a,n)>=4n, with equality if and only if a is congruent to 3 or -3 modulo 8. In particular Sun's part (iii) holds, uniformly in the base, with D(a,2^{19+24t})=2^{21+24t} for those bases.

**Theorem C (safe-prime equivalence).** For every n>=64 and every 1<=m<=5n, m distinguishes the first n triangular powers of 16 if and only if m=2q+1 is prime, q is an odd prime, and m>=4n-1. Thus Sun's limit (i) for the single base a=16 holds if and only if for every epsilon>0, every sufficiently large x has a safe prime in [x,(1+epsilon)x]. In particular the limit would imply infinitely many Sophie Germain primes. This is a reduction, not a proof of (i).

## 1. Exact arbitrary-modulus formula

Write m=uv, with u the product of the full prime powers p^e dividing m for which p does not divide a, and v the product of the remaining full prime powers. They are coprime. Let d=ord_u(a), with d=1 when u=1. Let L=1 if v=1; otherwise L is the least index such that T_L v_p(a)>=e for every p^e exactly dividing v. Valuations here mean valuations of abs(a).

For i<j and i<L, some p^e dividing v has T_i v_p(a)<e. Since T_j>T_i, the truncated p-adic valuations of a^{T_i} and a^{T_j} differ, so the two residues differ modulo p^e, hence modulo m. For i,j>=L both residues vanish modulo v, and CRT reduces their equality modulo m to d dividing T_j-T_i. This covers m=1 as well, using u=v=1, d=L=1.

The elementary identity 2(T_j-T_i)=(j-i)(j+i-1) has positive factors of opposite parity. Conversely any two positive factors of opposite parity, written s<t (the smaller and larger), give i=(t-s+1)/2 and j=(s+t+1)/2, with j-i=s and j+i-1=t. The condition i>=L is exactly t-s>=2L-1. The collision condition is 2d dividing the product.

For each odd divisor q of d put r=2d/q (even). Every opposite-parity factor pair whose product is a multiple of 2d has an odd factor divisible by such a q and an even factor divisible by r: assign each required odd prime power between the two factors according to their valuations, assigning the entire 2-primary part to the even factor. Conversely any such multiples yield a collision when the difference condition holds.

Define X_q to be the least positive odd integer with q X_q >= r+2L-1, and Y_q=ceil((q+2L-1)/r). Among pairs with the odd factor larger, the minimum possible sum is r+q X_q: replacing a larger even multiple of r by r reduces the lower constraint on the odd multiple and cannot increase the minimum sum. Among pairs with the even factor larger, the analogous minimum is q+r Y_q. Both choices satisfy the gap condition and the product condition. Therefore

C(a,m) = ( min_{q odd, q divides d} min(r+q X_q, q+r Y_q) - 1 ) / 2.

This is exact, because the earliest second index of a collision is one larger than the maximum distinguished initial length. It gives the explicit algorithm D(a,n)=min{m>=1 : C(a,m)>=n}. In the coprime case L=1, the unscaled pair q,r already has difference at least one, so the formula reduces to the credited earlier divisor-pair formula C=(min(q+r)-1)/2.

Useful corollaries when gcd(a,m)=1: if m distinguishes n terms, d>=n by counting residues, and every odd q dividing d with r=2d/q satisfies q+r>=2n+1. If q,r>=c then (q-c)(r-c)>=0 gives qr+c^2>=c(q+r). Thus if d is even but not a power of 2, choosing q>=3, r>=4 gives d>=3n-3. If both q,r>=5 and n>=10 then d>=4n: indeed 2d>=5(2n+1)-25=10n-20>=8n. If d is odd then q=d,r=2 gives d>=2n-1. If d is an odd composite, a proper odd divisor q>=3 with d/q>=3 gives q,r>=3 and d>=3n-3.

Two other elementary facts: when d is odd, T_i modulo d has period d and is invariant under i -> 1-i modulo d. This involution has one fixed point, so at most (d+1)/2 triangular residues occur, for any starting index. For a power of two d=2^s, the first d triangular residues are distinct: if i<j<=d, the even member of j-i,j+i-1 would have to be divisible by 2d, whereas both are less than 2d. There cannot be more than d distinct residues.

## 2. Composite exclusions for the progression

Throughout this section k=19+24t, n=2^k. The following five odd integers are composite:

* n+1 and 4n-5 are multiples of 3, since k is odd.
* 3n+1 is a multiple of 5, since k=3 mod 4.
* 2n+1 is a multiple of 17, since k+1=4(5+6t) and 16=-1 mod 17.
* 4n-1 is a multiple of 7, since k+2=21+24t is a positive multiple of 3.

All are strictly greater than the indicated divisors. Only the displayed compositeness and large n are used below.

First, for every modulus w<4n, every unit modulo w has order not divisible by n. Indeed CRT writes its order as the lcm of local prime-power orders. At an odd prime p, a local order divides p^{e-1}(p-1). If n divides that local order then n divides p-1 and p is n+1, 2n+1, or 3n+1, all composite. At 2^e dividing w we have e<=k+1; the order of every odd unit divides 2^{e-2} for e>=3, by the congruence b^2=1 mod 8 and repeated squaring (orders at 2 and 4 divide 1 and 2). Thus none of the local orders is divisible by n, and the same holds for their lcm. The trivial modulus has order one.

### 2.1 Coprime moduli

Suppose m<4n distinguishes n terms and gcd(a,m)=1. Let d be its order. Since d>=n, the small moduli 1 and 2 are impossible. If d is a power of two then n divides d, contrary to the preceding paragraph.

If d is odd, d>=2n-1 by section 1. Euler's phi(m) is even for m>=3, hence 2d<=phi(m)<=m-1<=4n-2. Equality throughout forces m=4n-1 prime (phi(m)=m-1 characterizes primes for m>1), contrary to compositeness.

Now suppose d is even with a nontrivial odd part. Section 1 gives 3n-3<=d<4n. An even m would give d<=phi(m)<=m/2<2n. If m has at least two distinct odd prime factors and is odd, its group exponent is at most phi(m)/2, since the local Euler totients are even and their lcm is at most half their product. Therefore d<2n again. It follows that m=p^e is an odd prime power.

Write d=2^s h, s>=1, h>=3 odd. No odd divisor q of d can give q>=5 and r=2d/q>=5, by the balanced-factor bound. If s>=2 and h>=5, choose q=h, r>=8, a contradiction. If s=1 and h is composite other than 9, it has a proper divisor q>=5: if it has a prime factor at least 5 choose that prime, and otherwise it is 3^b with b>=3 and choose 9. Then r=4(h/q)>=12, impossible. The case h=9 gives d=18<3n-3.

The remaining cases are:
1. h=3, in which case 3+2^{s+1}>=2n+1 gives 2^s>=n-1, and 3*2^s<4n. Since n is a power of two, necessarily 2^s=n and d=3n.
2. s=1 and h=q>=5 is prime, in which case q+4>=2n+1 and 2q<4n. The only possible odd q are 2n-3 and 2n-1, giving d=4n-6 or 4n-2.

In case 1, d divides p^{e-1}(p-1), so n divides p-1 and p>=n+1. The square of p exceeds 4n, hence e=1. Now p-1 is a multiple of 3n and less than 4n, so p=3n+1, composite. In case 2 the prime q divides p^{e-1}(p-1), so q<=p. Again p^2>=q^2>4n, hence e=1. Since d>2n and d divides p-1<4n, we get p-1=d, and p is 4n-5 or 4n-1, composite. All coprime moduli m<4n are excluded.

### 2.2 Nonunit moduli (including even bases)

Suppose gcd(a,m)>1 and m<4n. Use u,v,d,L as in section 1. Since v>=2, u<2n and d<=u (including u=1). Also L<=k+4: every prime-power exponent e of m is at most k+1, while T_{k+4}>=k+2. The saturated tail has at least n-k-3 indices. This exceeds n/2+1, as follows immediately by induction from k>=19.

If d is a power of two, the local order exclusion above applied to u shows d<=n/2, so the tail has a collision by pigeonhole. If d is odd and u>=3, Euler's even totient gives d<=phi(u)/2<n. The same bound d<n holds for u=1,2. Thus at most (d+1)/2<=n/2+1 triangular residues occur, again insufficient.

Finally suppose d is even and not a power of two. Choose an odd divisor q>=3 and put r=2d/q>=4. By (q-3)(r-3)>=0 we have q+r<=2d/3+3, so the collision pair associated to these factors has j=(q+r+1)/2<=d/3+2<2n/3+2<n. If its first index i>=L we are done. Otherwise set s=min(q,r), z=max(q,r). We have s<=sqrt(2d), z-s<2L-1, so z<sqrt(2d)+2L. Increase z to the least positive multiple z' of z of the same parity with z'-s>=2L-1. Successive eligible multiples are at spacing at most 2z, hence z'<s+2L-1+2z. The new pair has i'>=L and
j'=(s+z'+1)/2 < s+L+z < 2sqrt(2d)+3L < 4sqrt(n)+3(k+4) < n.
The final strict inequality holds since n>=2^19, 4sqrt(n)<=n/4 and 12(k+4)<=n (the latter by induction). The new product is still divisible by 2d and parity is unchanged. Therefore there is a saturated-tail collision in every case. This excludes all nonunit moduli below 4n without any bound on abs(a).

### 2.3 The endpoint m=4n

If a=±3 mod 8 then a^2=9 mod 16. The exact valuation v_2(a^{2^s}-1)=s+2 for s>=1 follows by induction: the first valuation is 3, and a^{2^s}+1 has valuation one. The order of a modulo 2^{k+2} is therefore exactly 2^k=n (the 2-power bound already proved and the valuation for s=k-1 show exactness). Section 1 shows that T_1,...,T_n are distinct modulo n, so 4n distinguishes. For a=±1 mod 8, a^2=1 mod 16 and repeated squaring gives order at most 2^{k-1}, which cannot distinguish n terms. If a is even, all sufficiently late powers vanish modulo 4n: already T_{k+4}>=k+2, and k+5<=n. This proves Theorem B including its uniform lower bound and both directions of equality. In particular all these power-of-two values occur for each of the bases in Sun's (iii).

## 3. Safe-prime barrier for a=16

Let n>=64 and m<=5n distinguish n terms. Again use u,v,d,L. For every odd u, write D_2=ord_u(2), with order one if u=1. Because 16=2^4, d=D_2/gcd(D_2,4). If d is even then D_2=4d. If d is odd and u>=3, then d<=phi(u)/2.

If m is even, u is its odd part, u<=5n/2, and L-1<=floor(n/4): indeed 2^{floor(n/4)}>=5n for n>=64 (check n=64,65,66,67 and increment n by four), and T_{floor(n/4)+1}>=floor(n/4). The tail has at least 3n/4 indices. If d is even, 4d=D_2<=phi(u)<=u, so d<=5n/8. If d is odd, at most (d+1)/2<=5n/8+1/2 triangular residues occur, with the trivial u=1 also immediate. In both cases the tail collides. Thus m is odd and a is a unit.

If d is even and not a power of two, section 1 gives d>=3n-3, while 4d<=phi(m)<=m-1<=5n-1, impossible. If d is a power of two and even, d>=n and D_2=4d is also a power of two. At least one local odd prime-power order attains this entire order. For its prime p, 4d divides p-1. Since p<=m<=5n<=5d, necessarily p=4d+1. Also p^2>5n, so the local exponent is one. But writing d=2^s, we have 2^{s+2}=-1 mod p, and thus ord_p(2) divides 2(s+2), strictly less than 4d for s>=6. Contradiction.

Hence d is odd, d>=2n-1, and d<=phi(m)/2<=5n/2. If d is composite section 1 gives d>=3n-3>5n/2. So d is an odd prime. If m has at least two distinct odd prime factors, the even lcm of their prime-power totients is at most phi(m)/2; since d is odd and divides that lcm, d<=phi(m)/4<=5n/4, impossible. If m=p^e with e>=2, primality of d and d dividing p^{e-1}(p-1) give d<=p<=sqrt(5n)<2n-1, impossible. Thus m is an odd prime p. The positive even integer (p-1)/d must be 2, because if at least 4 then p>=4d+1>=8n-3>5n. Consequently p=2d+1 is safe, with p>=4n-1.

Conversely, if p=2q+1 is prime with q an odd prime and p>=4n-1, then 16 is a square modulo p, its order divides q, and it is not one because p>15. Its order is q. The first (q+1)/2 triangular residues modulo q are distinct: for i<j<=(q+1)/2, neither positive factor j-i nor j+i-1 is divisible by q. The pair associated to q and 2 collides at j=(q+3)/2. Thus capacity is (q+1)/2=(p+1)/4, at least n. This proves the claimed exact window classification.

It follows for every n>=64 that D(16,n)>=4n-1, whether or not a safe prime lies in the window. If safe primes occur in every [x,(1+epsilon)x] for x sufficiently large (for each epsilon>0), take x=4n-1 to get D(16,n)<= (1+epsilon)(4n-1), establishing the limit. Conversely if the limit equals 4, for x large set n=ceil((x+1)/4). Eventually D(16,n)<=5n, so it is a safe prime at least 4n-1>=x; by the limit and 4n/x ->1, it is at most (1+epsilon)x for all sufficiently large x. This proves Theorem C, reducing (i) to a major unresolved prime-distribution problem in this base.

## 4. Verification and limitations

The analytic proof uses integer arithmetic, CRT, elementary group-order facts, and the exact triangular difference identity; there is no unproved prime-distribution hypothesis in A or B. The [Lean core](../sims/SunTriangular44.lean) checks seven unbounded algebraic/factor-bound/index-recovery declarations with Lean 4.36.0-rc2; printed axiom reports contain only propext, Quot.sound and (two declarations) Classical.choice. It does NOT formalize all group, divisibility, or saturation arguments. The [finite diagnostic](../sims/check_triangular_discriminator.py) independently compares the exact formula against direct powers for 28,800 base/modulus pairs and the base-16 window against direct powers in 46,545 cases, plus ten progression arithmetic checks. It is not an exhaustive exponential-scale test or a substitute for the proof.

Remaining: two independent persistent-agent proof and novelty reviews of (iii), including the external answer; no verified increment before both. Parts (i), (ii), and the listed exceptional sets remain unresolved by this work. Investigate (ii) via the exact nonunit capacity formula and prime-record structure.
