# Principal-genus reduction and exact nonprincipal cancellation (Agent 142)

**Status:** new all-exponent partial theorem toward Question 1 at k=4, with independent review and external novelty assessment pending. This does not resolve the infinite tail and does not change the original-problem count. The classical class-number identity and elementary quadratic-form reduction are used as theorems; only the scalar parity lemmas are Lean-certified. This is a different approach from the earlier Euclidean/run-length, local norm-order and rank-resolved Möbius calculations.

## 1. Statement

Use S_n = sum_{0<u odd, u^2<2^n} tau(2^n-u^2). For each positive integer m == 7 (mod 8), let C_m be the proper invertible ideal class group of the imaginary quadratic order of discriminant -m (including nonfundamental discriminants), c_m the class of either prime above 2, h_m = ord(c_m), and H_m = |C_m|. The choice of prime does not affect the conditions below. Let r_m = omega(m)-1, with omega counting distinct prime divisors. Define finite counts
* A(t) = #{m: h_m divides t, omega(m)=1};
* P(t) = #{m: h_m divides t, omega(m)=2, c_m in 2C_m};
* B(t) = #{m: h_m divides t, omega(m)=2, c_m not in 2C_m}.

Here and throughout m == 7 mod 8. Write P_=(t), B_=(t) for the corresponding exact-order counts h_m=t. In additive class-group notation the principal-genus criterion is c_m in 2C_m. Then for **every t >= 1**,

    S_(t+2)/2 = sum_{h_m|t} |C_m[2]| = sum_{h_m|t} 2^(omega(m)-1).       (1)

Moreover A(t)=A(oddpart(t)) is odd, and

    B_=(t) == 1 mod 2 iff t=2^s b, s in {1,2}, b odd and squarefree;
    B(t) == [t=2] mod 2.                                                (2)

Consequently, putting a(b)=(A(b)-1)/2 mod 2 for odd b,

    S_(t+2) == 2 + 4*(a(oddpart(t)) + P(t) + [t=2]) mod 8.                (3)

The parity of the entire nonprincipal two-prime-discriminant sector is thus known, not a heuristic. Only principal-genus two-prime discriminants and the explicit one-prime correction remain in the k=4 criterion. For omega(m)=2 the principal-genus criterion is simply that both distinct primes dividing m are 1 or 7 mod 8.

In particular, for even t write G(t)=1/4 sum_{a|t} mu(t/a) S_(a+2), an integer. Then

    G(t) = sum_{h_m=t} 2^(omega(m)-2),
    G(t) == P_=(t) + [v2(t) in {1,2}, oddpart(t) squarefree] mod 2.       (4)

Thus every high-dyadic exact-order Möbius obstruction in A109 is a principal-genus count, even when conductors are nontrivial. On the pure dyadic ray A111's D_s (new squarefree semiprime fields with both ramified valuations even, at norm order 2^s) satisfies

    #{d in D_s: its primes are 3 and 5 mod 8} == 0 mod 2  (s >= 3).       (5)

The distinction between fields and orders is essential: the remaining one-field moving-rank contribution in A111 comes from orders with an extra nonramified conductor prime, not from new fundamental discriminants.

## 2. The norm-order / genus identity

Every m == 7 mod 8 is d f^2 for squarefree d == 7 mod 8 and odd f. The discriminant -m is that of Z[(1+sqrt(-m))/2], and 2 splits into two distinct invertible prime ideals, prime to the conductor. In this order an element with norm 2^t and both odd coordinates (u,v) in (u+v sqrt(-m))/2 generates precisely one of the two prime powers above 2: it cannot be divisible by 2 in the order since its coefficient of (1+sqrt(-m))/2 is odd. Conversely if such a prime power is principal, its generator has norm 2^t and odd coordinates. Indeed if the coefficient v were even, the norm formula in the integral basis, reduced mod 2, forces the constant coefficient to be even, contradicting that only one prime divides the generator. Neither coordinate is zero. The only units are +/-1 (d>=7), and conjugation interchanges the two primes. Thus there is exactly one positive odd pair u,v with u^2+m v^2=2^(t+2) when h_m|t, and no such pair otherwise. This also follows from the elementary norm-order theorem of A111, with the ideal interpretation explaining why the order is a Frobenius period.

For any odd positive M, the elementary identity

    tau(M) = sum_{v^2|M} 2^omega(M/v^2)

follows by multiplicativity: for M=p^e the right side is a sum of 2 for every possible positive residual exponent and 1 for residual exponent 0, precisely e+1. If M=2^(t+2)-u^2 with u odd, M==7 mod8; so M/v^2==7 mod8. The preceding uniqueness identifies all pairs (u,v) in the expanded S sum with exactly the discriminants h_m|t.

For completeness the number of ambiguous proper classes for an odd negative discriminant -m is 2^(omega(m)-1), also for nonfundamental discriminants. Use the standard unique reduced primitive positive definite form (a,b,c) in each proper class, with |b|<=a<=c and the usual positive b boundary convention. Inversion sends b to -b. An ambiguous class therefore has b=0, b=a, or a=c; b=0 is excluded for odd discriminant. For every unordered coprime factor pair m=xy with x<y (both odd, x+y divisible by 4), construct the canonical ambiguous form:
* y>3x: (x,x,(x+y)/4);
* y<3x: ((x+y)/4,(y-x)/2,(x+y)/4).

These have discriminant -xy, are reduced with b positive, and are primitive exactly when gcd(x,y)=1, as follows directly by taking common divisors of the displayed coefficients. In the second case b is odd, so there is no exceptional factor 2. Conversely a primitive reduced ambiguous form gives one of these factor pairs: if b=a, x=a and y=4c-a; if a=c, x=2a-b and y=2a+b. Equality y=3x is impossible because m==7 mod8, and x=y is impossible since m is nonsquare. The coprime pairs correspond to assigning each entire prime power to one of two unordered factors. Hence their number is 2^(omega(m)-1). This proves (1), and the elementary kernel/cokernel equality for doubling in a finite abelian group gives dim_F2 C_m/2C_m=r_m.

## 3. Exact nonprincipal parity via Deuring

For t>1 the classical Deuring class-number identity in characteristic 2 states

    sum_{h_m=t} H_m = I(t) := sum_{a|t} mu(t/a) 2^a.                     (6)

The exact form, including all nonfundamental discriminants -m == 1 mod8 and the order of Frobenius above 2, is given explicitly in Patrick Morton, *Periodic points of algebraic functions and Deuring's class number formula*, Ramanujan J. 50 (2019), 323–354, DOI 10.1007/s11139-018-0120-x, [arXiv:1712.03875v3](https://arxiv.org/abs/1712.03875), Corollary (6), p.4. The Artin map identifies the Frobenius order in that statement with h_m. The equivalent cumulative identity is sum_{h_m|t} H_m=2^t-1. We do not claim a new proof of Deuring's theorem.

For each exact-order discriminant, the quotient Q_m=C_m/<c_m> has size H_m/t. Its mod-2 rank is r_m minus the dimension delta_m of the span of c_m in C_m/2C_m, with delta_m either 0 or 1. Thus H_m/t is odd iff r_m=delta_m. When t is even, r_m>=1, so oddness occurs exactly at r_m=delta_m=1, the nonprincipal rank-one sector. Summing and applying (6),

    B_=(t) == I(t)/t mod 2   (t even).

Let a0=t/rad(t), where rad is the product of distinct primes. The unique least a|t with mu(t/a) nonzero is a0, its coefficient is +/-1, and all other terms have a>a0. Factoring 2^a0 from I(t) therefore leaves an odd integer. In particular v2(I(t))=a0. Write t=2^s b, b odd, s>=1. The quotient I(t)/t is odd iff

    2^(s-1) * b/rad(b) = s,

which holds exactly when s=1 or 2 and b is squarefree. For s>=3, 2^(s-1)>s (and b/rad(b)>=1). If t is odd, c_m has odd order and necessarily belongs to 2C_m, so B_=(t)=0. Summing B_=(a) over all divisors a|t gives (2): if s>=2 the two possibilities for its 2-adic valuation each contribute the same number 2^omega(b) of squarefree odd divisors and cancel; if s=1 this number is odd only for b=1.

When t>1 is odd, delta_m=0, and H_m/t is odd iff r_m=0. In this case I(t)/t is even (v2(I(t))=a0>=1); hence the exact-order rank-zero count is even. When t is even there are no rank-zero discriminants of exact order t. At t=1 the norm equation gives only m=7. It follows that A(t) is odd. Every rank-zero class group has odd order, hence A(t)=A(oddpart(t)) exactly. Reducing (1) mod 4 leaves A(t)+2(P(t)+B(t)); multiplying by 2 gives (3). Finally Mobius inversion of (1), using omega(m)>=2 at even exact order, gives (4).

## 4. Explicit genus condition for two-prime discriminants

Let m have exactly two distinct prime factors p,q. Its genus rank is one by the reduced-form argument. For every odd prime ell|m, the genus character chi_ell([I])=(N I / ell) is a homomorphism on proper ideal classes, using a representative integral invertible ideal prime to m. Here the symbol is Legendre. One can justify well-definedness directly: each class admits such a representative (equivalently, a primitive form represents an integer coprime to its discriminant); for equivalent representatives the ratio of their norms is a norm of a local unit at ell. The quadratic order modulo ell is the algebra of a repeated quadratic root, and the norm of a unit is a nonzero square mod ell. Multiplicativity then follows from multiplication of invertible ideals. In particular chi_ell(c_m)=(2/ell).

There is at least one nontrivial character among chi_p, chi_q. To see this without assuming a fundamental-discriminant-only genus theorem, write m=d f^2 with d squarefree. If d=pq, choose an odd prime L prime to m with (L/p)=(L/q)=-1, by CRT and Dirichlet's theorem. Since d==3 mod4, quadratic reciprocity gives (-d/L)=1, so an invertible ideal of norm L exists and both characters take value -1. If d=p (respectively q), choose (L/p)=1, (L/q)=-1 (respectively interchange p,q). It again splits in the field and the conductor-prime character is nontrivial. As the mod-2 quotient has dimension one, any nontrivial genus character has kernel exactly 2C_m. Consequently c_m is in 2C_m iff (2/p)=(2/q)=1, precisely p,q in {1,7} mod8.

## 5. Pure dyadic specialization to the earlier squarefree-field obstruction

Take t=2^s, s>=3. For a rank-one order m=d f^2 with d squarefree having two distinct primes p,q, f is supported on p,q. Write V_d(j) for the odd imaginary coordinate of the unique norm representative at exponent j. If h_d|t then h_d is a power of 2. Repeated squaring preserves v_p(V_d), v_q(V_d): the new imaginary coefficient is (up to sign) U_d V_d, and the norm equation forces p,q not to divide U_d. So if f divides V_d(t), it already divides V_d(h_d), and h_m=h_d. Thus the number of orders with fixed d born at t is (1+v_p(V_d(t)))(1+v_q(V_d(t))), odd exactly when both valuations are even. By the explicit genus test the nonprincipal such fields have residue pair (3,5) mod8, because d=pq==7 mod8.

If d has one prime and h_d|t, its maximal-order class number is odd by the genus theorem. Hence h_d=1, and d=7. Repeated squaring from (U,V)=(1,1) keeps v_7(V)=0, so a rank-one order with d=7 has conductor q^a for a prime q!=7. Exact order 2^s means q first divides the imaginary coordinate at that exponent: once q occurs, squaring preserves its valuation since q cannot divide both coordinates. In F_q[sqrt(-7)] set alpha=(1+sqrt(-7))/2 and beta=conj(alpha). The element alpha/beta has exact order 2^s by the first-occurrence criterion, and its order divides q-1 if -7 is a square modulo q, q+1 otherwise (norm-one group, or Frobenius). Thus q==1 or 7 mod8 for s>=3. These orders are all principal genus. There are no other rank-one orders. Combining with B_=(2^s)==0 gives (5) exactly. This cancels one whole class of A111 semiprime births; the 1/7 sector and the moving -7 conductor ranks are not cancelled by this argument.

## 6. Consequence for Question 1 and remaining obstruction

The proven A11 k=4 identity gives, for all n>=4,

    Mbar(2^(n+16))-Mbar(2^n) == -8 sum_{i=1}^8 S_(n+2i) mod64.

Combining with (3), the source's eventual assertion at k=4 is equivalent to eventual vanishing mod 2 of the eight-term window of a(oddpart(t))+P(t), at t=n,n+2,...,n+14. No nonprincipal rank-one terms occur in any such late window. In particular at every even exact order divisible by 8 the Mobius obstruction (4) is exactly the parity of the principal-genus rank-one births. On t=2^s with s>=2 the correction a(1)=0, so S_(2^s+2)==2+4P(2^s) mod8.

The original problem still requires infinite control of P(t) and the one-prime correction across odd parts, or an infinite family violating the window. Deuring determines the parity of the quotient class numbers, not of principal-genus births: for those, H_m/t is even and the preceding parity argument provides no count. It would be invalid to infer the remaining cancellation from class-number parity alone.

## 7. Evidence and limits

[Lean scalar checks](../sims/GenusCancellation142.lean): strict local Lean 4.36.0-rc2 PASS with 6 named axiom reports, only standard propext, Classical.choice, Quot.sound. These prove the rank parity reductions, unique minimal signed-term valuation algebra, dyadic exponent criterion and finite-sum parity; they do not formalize class group theory or Deuring.

[Independent standard-library diagnostic](../sims/genus_check142.py): enumerate the expanded norm representations at t=1..16, isolate exact orders by divisors, compute primitive reduced forms and class numbers by their inequalities, test (6) and each individual H_m/t parity criterion at even order. All pass, including t=8: 17 exact-order discriminants, total H_m=240, 8 rank-one (6 nonprincipal, 2 principal); t=16: 354 exact-order discriminants, total H_m=65280, 55 rank-one (32 nonprincipal, 23 principal). The odd principal count at t=16 shows that the principal sector really remains. This finite check is not the proof of (2) or an infinite obstruction.

The classical ingredients are standard and the external novelty of this particular overpartition application is not yet independently cleared. Source formula checked against indexed arXiv text; PDF screenshot endpoint failed, so no visual inspection claimed. Compare A11 mod64, A111 primitive norm orders and A109 rank-resolved Mobius transform for the earlier exact reductions. No claim of source Q1 resolution.
