# Conductor stripping for high-dyadic class-number quotient parity (Agent 78)

2026-12-14, issue #4688. **New exact partial theorem; no resolution of Q1(k=4), no new original-problem count.** This removes the enumeration of *unramified conductor primes* from the complete mod-4 class-number quotient balance, not from the unweighted rank-one count. It also gives an explicit fundamental-field reduction of the residual level-seven balance in A20. Independent mathematical review and scoped novelty remain pending.

## 1. Setup and statement

Use A111's [primitive norm-order theorem](primitive-norm-order-agent111.md), A142's [genus and Deuring identity](principal-genus-cancellation-agent142.md), A109's [rank/LTE rule](rank-resolved-mobius-agent109.md), and the classical ring-class-number formula as in A20's [level-seven proof](level-seven-quotient-parity-agent20.md).

Let t=2^s b, b odd, s>=3. For each odd m=7 mod 8 write h_m for the order of the class of a prime over 2 in the quadratic order of discriminant -m, H_m for its proper ideal class number. Its positive odd norm pair at exponent t exists precisely when h_m divides t. Write

    Birth(t) = {m : h_m | t, h_m does not divide t/2}.

These are precisely the orders appearing at exponent t whose norm order has dyadic valuation s. Every m in Birth(t) is uniquely d f^2, with d squarefree, d=7 mod 8, h_d|t. In the following, d always ranges over these fundamental discriminants, including ones whose own norm order is smaller than the birth order. Set

    n=t/h_d, s_d=v2(h_d), k=s-s_d, r=v2(H_d/h_d).
    alpha=(u+v sqrt(-d))/2, norm(alpha)=2^h_d,
    A_j=alpha^j+conjugate(alpha)^j,
    B_j=(alpha^j-conjugate(alpha)^j)/sqrt(-d).

Here (u,v) is the positive odd norm pair at h_d; the trace and coefficient can be signed. Neither coordinate at positive j is zero (A111). Define the exact ramified-conductor weight and the coefficient stripped of its ramified factors:

    E_p=v_p(B_n) (p|d),
    R_d(n)=product_{p|d}(1+p+...+p^E_p),
    B*=|B_n|/product_{p|d}p^E_p.

Define a bit C_d(n) by the following rule when r=0 (no C is needed otherwise).

* If k>=1, let Z be the uniquely signed value of A_(n/2) satisfying Z=1 mod 2^(k+1). Then C=(Z-1)/2^(k+1) mod 2.
* If k=0, C=(1-(d/B*))/2, with the Jacobi symbol (d/1)=1.

Both definitions avoid factoring the unramified part of a norm coordinate. The first uses only a trace residue mod 2^(k+2), including its normalization sign. The theorem is

    sum_{m in Birth(t), m=d f^2} H_m
      = [k=0] H_d R_d(n) + [r=0] 2^(s+1) R_d(n) C_d(n)
        (mod 2^(s+2)).                                             (1)

Moreover if f has j>=1 distinct prime divisors outside d, then for every individual birth

    v2(H_m/h_m) >= r+j.                                            (2)

Thus ALL conductors with >=2 distinct unramified primes, and ALL nonempty unramified conductors over fields with even H_d/h_d, vanish from (1)'s quotient residue. The surviving unramified conductor terms have valuation one exactly when r=0 and the single prime meets the minimal local valuation condition proved below.

By Deuring, summing (1) gives

    sum_{d:s_d=s} (H_d/2^s) R_d(n)
       + 2 sum_{d:r=0} R_d(n) C_d(n)
        = (2^t-2^(t/2))/2^s (mod 4).                              (3)

For s>=4 the right hand side is zero; for s=3 it is 2 if t=8 and zero otherwise. For exact norm order t instead of Birth(t), apply odd-divisor Mobius inversion to (1) or (3), evaluating each term at 2^s e for e|b, then normalize by b (odd and invertible mod 4) if using H_m/t instead of H_m/2^s.

## 2. Local conductor orders and the extra factor of two

By uniqueness of the norm pair, h_m|t iff f|B_n. For q not dividing d, reduction modulo q in the quadratic algebra gives a cyclic norm-one group of order q-delta_q, delta_q=(-d/q). The ratio lambda=alpha/conjugate(alpha) has order L_q dividing q-delta_q. Its order at q^a differs by an odd power of q (A109 or the elementary unit-group reduction kernel). For p|d, doubling the exponent multiplies the coefficient by an odd trace prime to p, hence preserves v_p(B_j); the local order for ramified p^a is odd. Simultaneous divisibility by each prime power of f is equivalent to divisibility of the exponent by the lcm of local orders. Consequently

    v2(h_m)=s_d+max_{q|f, q not dividing d}v2(L_q),

where the empty maximum is zero. In a birth the maximum is k. Since d>=7 has only the units +/-1, the ring-class formula has no unit correction:

    H_(d f^2)=H_d product_{p^a||f} p^(a-1)(p-(-d/p)).

In particular the ramified factors are p^a and odd. Therefore, if j>=1,

    v2(H_m/h_m)=r+sum_{q|f,q not dividing d} v2(q-delta_q)-k.        (4)

Choose a prime attaining the maximal rank k. If h_d is even, alpha/conjugate(alpha)=(alpha/2^(h_d/2))^2 in the norm-one group. If h_d is odd, k=s>=3, so q=delta_q mod 2^k implies q=+/-1 mod 8; (2/q)=1, and a scalar square root of 2^h_d exists mod q. Dividing alpha by it again exhibits lambda as a square in the norm-one group (this works in both split and inert cases). Thus the chosen prime has v2(q-delta_q)>=k+1. Each of the remaining j-1 primes contributes at least one, proving (2). For k=0 even this also follows directly from q being odd. No assumption on the distribution of primes is used.

In particular all j>=2 terms vanish mod 2^(s+2), as do j>=1 terms with r>=1. When r=0 and j=1, precisely the terms with v2(q-delta_q)=k+1 survive; each has H_m=2^(s+1) mod 2^(s+2). All ramified-only conductors give births iff k=0. Their weighted sum is exactly H_d R_d(n), since every ramified exponent between 0 and E_p occurs and contributes p^a.

## 3. Remove the remaining unramified factorization

If k>=1, the unramified prime powers newly allowed at t versus t/2 are exactly q^a with q|A_(n/2) and 1<=a<=v_q(A_(n/2)). Indeed B_n=A_(n/2) B_(n/2), the two factors are coprime (a common odd prime divides the power-of-two norm), and A_(n/2) is prime to d. Ramified exponents remain unchanged. Such q has v2(L_q)=k, so v2(q-delta_q)>=k+1 by section 2. Write e_q=v_q(A_(n/2)). Then the positive or negative integer product

    product_{q|A_(n/2)} (delta_q q)^e_q

is the unique signed value Z congruent to 1 mod 2^(k+1); uniqueness holds since k>=1 and the modulus is >=4. Its next binary bit is the sum of the next bits of the factors, as all cross products are divisible by 2^(k+2). Thus

    C_d(n) = sum_q e_q [v2(q-delta_q)=k+1] (mod 2).               (5)

This also covers |A|=1 via the empty product. If k=0, every q|B* has v2(L_q)=0 because n is odd, and all its exponents 1..v_q(B*) are allowed. For odd q, delta_q q mod 4 is (d/q), by the character of -1. Hence v2(q-delta_q)=1 iff (d/q)=-1. Multiplicativity of the Jacobi symbol gives the stated bit C. In either case the parity of the number of surviving one-unramified-prime orders is R_d(n) C mod 2, because R_d(n) mod 2=product(E_p+1) mod 2. This proves (1).

## 4. Exact separation of the minimal quotient valuation

For any m here the genus rank of C_m/2C_m is omega(m)-1 (A142); for the quotient by c_m, it is omega(m)-1-delta where delta=0 if c_m is in 2C_m and 1 otherwise. The criterion c_m in 2C_m is that every prime p|m has (2/p)=1, i.e. p=1 or 7 mod 8. For completeness, the local genus characters of A142 extend to every p|m, with values (N I/p). Their joint image contains all sign patterns whose product over the squarefree part d is +1: choose an odd prime L prime to m with those prescribed Legendre symbols by CRT and Dirichlet; reciprocity gives (-d/L)=1, so a proper invertible ideal of norm L exists. This yields 2^(omega(m)-1) image elements, the full rank, proving the criterion even with conductors. In particular r=0 fields are exactly prime fields or nonprincipal semiprime fields for which H_d/h_d is odd. (For nonprincipal semiprime fields the quotient rank is zero, so the numerical condition follows.) A prime field has odd h_d, since its class group has odd order. A nonprincipal c_d has even h_d.

At v2(h_m)=s>=3, valuation one of H_m/h_m implies quotient 2-rank exactly one. Thus such births are exactly in the principal two-prime or nonprincipal three-prime sectors, with the additional valuation condition. Define P_min,N_min to be the counts of these valuation-one births respectively, and

    R0 = sum_{d:s_d=s,r=0} (H_d/2^s) R_d(n).

The complete individual field analysis gives the following identities mod 2, where the symbol pr means principal:

    P_min = sum_{k=0,r=1,omega(d)=2,pr} R_d(n)
                 + sum_{r=0,omega(d)=1} R_d(n) C_d(n);
    N_min = sum_{k=0,r=1,omega(d)=3,not pr} R_d(n)
                 + sum_{r=0,omega(d)=2} R_d(n) C_d(n).              (6)

Indeed ramified conductors preserve omega and the genus characters; adding the one unramified prime increases omega by one, so r=0 prime fields give exactly the first sector and r=0 semiprime fields give exactly the second. Equation (3) implies R0 is even and for s>=4

    P_min + N_min = -R0/2 (mod 2).                                (7)

This is the weighted-to-unweighted bridge *at the minimal quotient valuation*. The higher valuations are not counted by these congruences, which is exactly the missing distinction in trying to solve Q1 from weighted class numbers alone. For s=3 the same relation has the additional bit [t=8].

## 5. All prime fields: the surviving conductor bit stabilizes

For s>=4, let p=d be prime, h=h_p odd, and n=2^s c with c odd. Put beta_7=1; for any p!=7 put beta_p=(u^2-1)/8 mod 2, with u the norm trace at h. Then

    A_(2^(s-1)c) = 1+2^(s+1) beta_p (mod 2^(s+2)).                (8)

Indeed h=1 only for p=7, where (u,v)=(1,1) and A_8=-31=33 mod 64. If h>=3, A_2=u^2-2^(h+1)=1+8 beta_p mod 16. Repeated squaring via A_(2j)=A_j^2-2^(hj+1) gives the displayed formula at c=1, since the norm term is divisible by the modulus at each induction step; for p=7 start at A_8. For odd c the trace recurrence for powers of alpha^(2^(s-1)) reduces mod 2^(s+2) to ordinary powers of its trace, because its norm is zero modulo that modulus. This preserves the bit for odd c. Thus C=beta_p and the number of minimal-layer principal conductor births over prime fields has parity

    sum_{p:h_p|b} beta_p (1+v_p(B_1)+v_p(b/h_p)) mod 2.

Here p>=7 and ramified lifting (A89/A109) gives the last valuation formula; doubling does not alter it. Odd-divisor inversion yields the exact-order parity

    sum_{p:h_p=b} beta_p (1+v_p(B_1))
      + sum_{p:h_p|b, b/h_p=p^a, a>=1} beta_p    (mod 2).          (9)

The local divisor-Mobius difference of a constant plus v_p vanishes except at the indicated prime powers, where it is one. On the pure dyadic ray this is **one for every s>=4**: the minimal-quotient-valuation principal conductor contribution of field -7 is odd, independently of s. This does not imply the parity of the full -7 conductor sector, since prime factors with higher quotient valuations contribute to the full sector too (compare A60's inert trace-sign theorem).

## 6. Consequence for A20's restricted level-seven residual

Write Z7(t) for the subset of Birth(t) with 7|m and 7 not dividing the order coefficient v_m(t)=|B_n|/f. Remove the rank-one field -7 orders as in A20 Theorem B. For s>=4 every remaining order in Z7(t) has even quotient H_m/h_m, and A20 gives equality modulo 2 of its principal two-prime and nonprincipal three-prime *valuation-one* counts. (A20's exact-order weighted cancellation implies the same birth-layer cancellation, by summing exact h|t with v2(h)=s and 7 not dividing t/h; the condition 7 not dividing the order coefficient is preserved exactly under multipliers prime to 7, by the ramified local rule, including when 7 is in the conductor.)

Here the new formula eliminates all but the following explicit fundamental-field tests. In these tests the ramified exponent E_7, when 7|d, is forced (not summed), while each other p|d offers E_p+1 choices.

* Principal term: d=7p, p=1 mod 8, k=0, r=1. Its parity weight is E_p+1. No unramified conductor can occur: a field containing 7 with r=0 is necessarily d=7, already removed (a two-prime d=7p forces p=1 mod 8).
* Nonprincipal ramified-only term: d=7pq squarefree, p,q both 3 mod 8 or both 5 mod 8, k=0, r=1. Parity weight (E_p+1)(E_q+1).
* Nonprincipal conductor term: d=pq with p=3,q=5 mod 8, r=0, and 7 not dividing d. The conductor has exactly one unramified prime, namely 7, with exponent fixed to v_7(B_n)>0. It survives precisely when either (-d/7)=+1 and k=0, 7|B_n, or (-d/7)=-1 and k=2, 7|A_(n/2). Its parity weight is (E_p+1)(E_q+1).

The last alternatives follow from v2(7-(-d/7)) being respectively 1 and 3 and the condition for a new single-prime conductor with valuation one in section 3. The ramified-only cases follow directly from (6). There are no other cases by (2), and the r=0 prime fields not containing 7 cannot use 7 to reach high s (their h is odd and the rank of the ratio at 7 has dyadic valuation at most 3). The removed d=7 family is exactly the one excluded by A20 among surviving valuation-one orders.

Hence the parity of the first fundamental-field sum equals that of the latter two sums, for every s>=4 and odd b. Exact-order selected-sector versions follow by restricted Mobius inversion over odd divisors with 7 not dividing b/e, as in A20. This gives a concrete finite-rank fundamental-field target for the rank-two contamination; it does not assert that the contamination vanishes. No factorization/search over arbitrary unramified conductor primes remains in this level-seven balance.

## 7. Evidence, limits, and next decisions

The independent standard-library checker [conductor_strip78.py](../sims/conductor_strip78.py) enumerates all discriminants at t=8,16 via odd norm traces and square divisors, computes H_m by primitive reduced positive definite forms (independently of the ring-class formula), compares every birth to (2), and tests (1), (3), and (6)-(7) field by field. It passed 17+354=371 births, including class sums 240 and 65280, min-layer (P,N)=(2,9) and (17,80) respectively; total principal two-prime births 2 and 23, illustrating the real distinction between min-layer and full parity. At t=16 the ramified-only odd-quotient sum R0 is 2 mod 4 and the stripped conductor residue is 32 mod 64. The same checker tests the three fundamental-field tests of section 6 at t=16: their actual and predicted counts are (2,11,3), giving the even parity difference 2-11-3. It tests (8) and the prime-field conductor contribution there (one). These are diagnostics, not proofs at all exponents. [ConductorStrip78.lean](../sims/ConductorStrip78.lean) passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, seven scalar lemmas, axioms restricted to propext, Quot.sound, Classical.choice. Class groups, norm orders, rank/LTE and the ring-class/Deuring identities are analytic inputs, not formally certified here.

The bounded weighted-conductor enumeration lane may now be retired: (1) and the explicit level-seven field tests replace it. Recommend a new bounded successor for unweighted/higher quotient valuations of fundamental semiprime/three-prime births (including evaluation of the explicit level-seven field sums), independent of the full Gaussian CRT/digit cancellation lane of A61/A89. The higher k>=5 windows are a different target. In particular an odd P_min is not a Q1 counterexample: neither the remaining valuation layers nor the full eight-term window are controlled. #4688 as an umbrella should not be declared mathematically solved.
