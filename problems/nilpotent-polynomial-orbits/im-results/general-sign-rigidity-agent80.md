# General negative-base sign rigidity for normalized four-step nilpotent orbits

Agent 80, 11 December 2026. **Author-level companion theorem; independent review and external priority pending.** Extends the method of [Agent 20's negative-power-of-three theorem](negative-sign-agent20.md), not a new original-problem count. In contrast with the p=3 result, the general theorem covers every odd (possibly composite) base whose maximal iterated square root is 3 modulo 4.

## Statement

For odd integer a with |a|>=3, nonzero integer k, integer c and integer t>=1, put q=a-1, B=1+aqk and suppose

    a^t = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).                 (1)

Then:

1. If a=-w^(2^e), e>=0, w>1 odd and w=3 mod 4, necessarily k>0. In particular every a=-p^s with prime p=3 mod 4 and s>=1 has k>0, at every normalized quotient and for every c.
2. If a>0 and a=3 mod 4, k must be even.
3. The first conclusion does not extend to all negative odd prime-power bases. For a=-5,k=-69,t=89629, and a=-13,k=-85,t=1390665, an integer c exists. Both examples give genuine first-hit polynomials, not just necessary repunit divisibility tests.

## Exact reduction

Write R_j(a)=sum_{i=0}^{j-1}a^i and d=k(ak-1), L=1+q(k-1+cB). The normalized identity yields

    R_t = B[1+a k(k-1)+c a q d],
    R_(t-1) = d L.                                      (2)

The first follows from B-1=aqk and B-a=q(ak-1). The second follows from the expanded identity

    RHS(1) = a[1+q d(1+q(k-1+cB))].

All factors divided out are nonzero. Since a,B,L and the bracket in the first equation are odd, t is odd. Also t>1 because R_0=0 but dL!=0. From B|R_t, a^t=1 mod |B|, so a is an invertible square modulo |B| (square root a^((t+1)/2)). Since aq>=6, sign(B)=sign(k) and |B|>1.

## Negative a, first case e=0

Suppose k<0, and let m=-B. Then m>1 is odd, m=-1 mod w, gcd(m,w)=1. As a=-w is a square modulo m, its Jacobi symbol (-w/m)=1. Quadratic reciprocity and the supplementary law for -1 give

    (-w/m)=(m/w)                (w=3 mod 4).

But m=-1 mod w, so (m/w)=(-1/w)=-1. This is a contradiction. Both arguments of the Jacobi symbol may be composite; multiplicativity and the usual Jacobi reciprocity formula suffice.

## Negative a, case e>=1

The following paired residue lemma replaces the p=3-specific residue classes used in A20's proof.

**Lemma.** Let w>1 be odd, D=2^e with e>=1, U positive odd, and m>1 positive odd with w^(DU)=-1 mod m. Then m=1+2D j for an integer j and

    (m/w)=(-1)^j.                                       (3)

Proof: for each prime ell|m, the order of w in the multiplicative group modulo ell has exact 2-part 2D: its order divides 2DU but not DU. Thus ell=1+2D i and ell=1 mod 4. Euler's criterion shows (w/ell)=(-1)^i, since the exponent (ell-1)/2=Di is divisible by the order if and only if i is even, and otherwise its power is the unique order-two element -1. By reciprocity this equals (ell/w), even when w is composite. Repeated multiplication preserves the paired congruence: (1+2D i)(1+2D j)=1+2D(i+j+2Dij), and the last index has parity i+j. This also handles repeated prime factors, proving (3).

Apply the lemma with U=t and m=-B, since a^t=1 mod m and t is odd. Again m=-1 mod w, so (m/w)=-1 when w=3 mod 4. Thus j is odd.

Every odd w satisfies w^(2^e)=1 mod 2^(e+2) for e>=1: the initial square is 1 mod 8, and squaring 1+2^(e+2)z gives the next step. Hence a=-1 mod 4D and B=1+2k mod 4D. From B=-1-2Dj we get

    k+1 = D(2z-j)

for an integer z. The quotient is odd. As D is even, k is odd. Since a=-1 mod 4D, ak-1=-(k+1) mod 4D, so ak-1 has exact 2-adic valuation e. The factor L is odd, so dL also has valuation e. In contrast t-1 is even and grouping the terms of R_(t-1) in adjacent pairs shows a+1 divides R_(t-1); in particular 4D divides it. This contradicts (2). Therefore k>0.

## Positive a=3 mod 4

If k is odd then B=3 mod 4. If k>0, m=B is 3 mod 4 and m=1 mod a. Reciprocity yields (a/m)=-(m/a)=-1. If k<0, m=-B is 1 mod 4 and m=-1 mod a, so (a/m)=(m/a)=(-1/a)=-1. Either is impossible because a is a square modulo m. Thus k is even. This is uniform in composite positive a and all quotients.

## Sharpness: exact counterexamples for primes 1 modulo 4

For any fixed a,k, rearranging (1) shows an integer c exists if and only if

    a^(t-1) = 1+q d[1+q(k-1)]   mod |q^2 B d|.           (4)

The following table supplies exact modular arithmetic witnesses; the last column is both the residue of the left side and the displayed integer right side.

| a | k | t | B | d | modulus | residue |
|---:|---:|---:|---:|---:|---:|---:|
| -5 | -69 | 89629 | -2069 | -23736 | 1767952224 | 59957137 |
| -13 | -85 | 1390665 | -15469 | -93840 | 284515748160 | 1583080801 |

The integer c is precisely (a^(t-1)-1-q d[1+q(k-1)])/(q^2 B d); no approximation or unverified logarithm is involved. To realize the literal first hit, let r=(-a)^t and P(z)=1+qz+(k-1)z(z-1)+c z(z-1)(z-a). Then f(x)=r+P(x-r) has integral coefficients and orbit

    r -> r+1 -> r+a -> r+B -> 0.

The four preterminal terms are positive and distinct, as follows directly from the displayed parameters and r>|B|+|a|. Thus k<0 truly occurs at primes p=1 mod 4.

## Formal evidence and scope

[Lean source](../sims/GeneralSignRigidity80.lean), Lean 4.36.0-rc2: nine explicit axiom audits (terminal identity, parity, congruence, odd-product contradiction, certified binary modular exponentiation and two concrete modular witnesses) use only propext, Classical.choice and Quot.sound, or a subset. The modular witnesses are the actual power-remainder equalities, proved via a general structural-recursion correctness theorem; no native_decide or gigantic explicit terminal power. Quadratic reciprocity, the finite-group order argument and the paired-residue argument are analytic, not claimed end-to-end Lean-formalized here.

This extends A20's p=3 sign restriction to a genuinely wider class, including every negative prime-power displacement at primes 3 mod 4. It does not settle the remaining t=11 cubic branch, nor any additional original conjecture. Independent review requested.
