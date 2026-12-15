# Quadratic-character sign lock and quartic-norm corollary

**Status:** exact necessary conditions for a genuine opposite-sign equal-effective-order prime pair. They do not exclude every such pair and do not solve the determinant conjecture.

## Sign-lock theorem

Let e be a positive odd integer and let p<q be odd primes with q-p=2e, p=1+2ek, q=1+2e(k+1), for a positive integer k. Suppose t is in {-1,+1}, p divides 2^e+t, q divides 2^e-t, and the ordinary multiplicative orders are exact (the prime dividing 2^e-1 has order e, and the prime dividing 2^e+1 has order 2e). Then

**e = -t (mod 4), and k = 0 or 3 (mod 4).**

| t | k mod 4 | e mod 4 | p mod 8 | q mod 8 |
|---:|---:|---:|---:|---:|
| -1 | 0 | 1 | 1 | 3 |
| -1 | 3 | 1 | 7 | 1 |
| +1 | 0 | 3 | 1 | 7 |
| +1 | 3 | 3 | 3 | 1 |

### Proof

Since q-p=2e and both effective orders equal 2e, both primes are 1 modulo 2e; hence p=1+2ek and q=1+2e(k+1).

For any odd prime ell, the supplementary law gives (2/ell)=(-1)^((ell^2-1)/8). Thus the symbol is +1 for ell=1,7 modulo 8 and -1 for ell=3,5 modulo 8.

If ord_ell(2)=e (odd), then 2^e=1 modulo ell, so (2/ell)=1. If ord_ell(2)=2e, then 2^e=-1 modulo ell. Writing ell-1=2em, Euler's criterion gives (2/ell)=2^(em)=(-1)^m.

For t=-1, the orders are ord_p(2)=e and ord_q(2)=2e, so (2/p)=1 and (2/q)=(-1)^(k+1). If k is even, p=1 modulo 4 and q=3 modulo 4; the character signs force p=1 modulo 8 and q=3 modulo 8. Thus ek=0 and e(k+1)=1 modulo 4, giving k=0 and e=1 modulo 4. If k is odd, q=1 modulo 4 and p=3 modulo 4; the signs force q=1 modulo 8 and p=7 modulo 8. Thus e(k+1)=0 and ek=3 modulo 4, giving k=3 and e=1 modulo 4.

For t=+1, the orders reverse, so (2/p)=(-1)^k and (2/q)=1. If k is even, the signs force p=1 modulo 8 and q=7 modulo 8, hence ek=0 and e(k+1)=3 modulo 4, giving k=0 and e=3 modulo 4. If k is odd, they force p=3 modulo 8 and q=1 modulo 8, hence ek=1 and e(k+1)=0 modulo 4, giving k=3 and e=3 modulo 4. This proves the theorem using only Euler's criterion and the supplementary law for 2.

## Higher-power residue and Gaussian-norm corollary

Let K=k if k=0 modulo 4, and K=k+1 if k=3 modulo 4. Let ell=p in the first case and ell=q in the second. The table shows ell=1 modulo 8, and 4 divides K. Put s=v_2(K), so s>=2. Also ell-1=2eK and d=ord_ell(2) is either e or 2e.

In the cyclic group F_ell^*, an element of order d is a 2^r-th power whenever d divides (ell-1)/2^r (for 2^r dividing ell-1). If d=e, then
(ell-1)/2^(s+1) = e(K/2^s),
so 2 is a 2^(s+1)-th power modulo ell. If d=2e, then
(ell-1)/2^s = 2e(K/2^s),
so 2 is a 2^s-th power modulo ell. Since s>=2, in every case 2 is at least a fourth power modulo ell.

Consequently, the distinguished endpoint ell is a prime congruent to 1 modulo 8 for which 2 is a quartic residue. By Gauss's quartic-residuacity criterion, for a prime ell congruent to 1 modulo 4, 2 is a fourth power modulo ell if and only if
**ell = x^2 + 64 y^2**
for some integers x,y. Thus every genuine opposite-sign pair forces one of its two primes to have this Gaussian norm representation. The endpoint is p when k=0 modulo 4 and q when k=3 modulo 4.

The stronger power exponent is:
- t=-1, k=0 modulo 4: 2 is a 2^(s+1)-th power modulo p;
- t=+1, k=0 modulo 4: 2 is a 2^s-th power modulo p;
- t=-1, k=3 modulo 4: 2 is a 2^s-th power modulo q;
- t=+1, k=3 modulo 4: 2 is a 2^(s+1)-th power modulo q.

Reference for Gauss's criterion: R. A. Mollin, *Algebraic Number Theory*, 2nd ed., Theorem 6.8 and Corollary 6.2, p. 288 (public scan: https://webhomes.maths.ed.ac.uk/~v1ranick/papers/mollin.pdf#page=302). The criterion is classical; the new deduction here is that the source-compatible pair must contain such a quartic-residue endpoint.

## Octic-norm strengthening when the progression index has another factor of two

If 8 divides K, then s=v2(K)>=3. The power-map argument above shows that 2 is an octic residue modulo ell, regardless of whether ord_ell(2)=e or 2e. Also
(ell-1)/8 = eK/4
is even, since e is odd and 8 divides K. Write ell=a^2+b^2 with a odd and b even. Whiteman's form of Reuschle's octic criterion (Theorem 2) states that, for ell=8n+1 with n even and 2 already a quartic residue, 2 is octic precisely when b is divisible by 16. Therefore

**if 8 divides K, then ell = x^2 + 256 y^2.**

This strengthens the quartic norm condition on the sub-branch k=0 modulo 8 or k=7 modulo 8. When v2(K)=2, the exponent n=eK/4 is odd; the octic-residue cases then require the other branch of Reuschle's criterion and are not simplified here.

Reference: A. L. Whiteman, “The Sixteenth Power Residue Character of 2,” *Canadian Journal of Mathematics* 6 (1954), 364–373, Theorem 2, DOI 10.4153/CJM-1954-035-8. The paper states Reuschle's criterion in its introduction and proves the corresponding octic-character formula in Theorem 2.

## Why it matters and scope

The sign is fixed by e modulo four; two of four progression-index classes are impossible; and one endpoint must lie in the principal Gaussian norm form x^2+64y^2. The latter is a stronger arithmetic filter than the quadratic-character lock alone and may support a Gaussian-integer or quartic-reciprocity attack on the remaining pair. These are necessary conditions only. They do not exclude either remaining exponent class and do not change the original solution count.

## Reproducible finite arithmetic check

The companion script check_sign_lock_agent14.py enumerates all 16 sign/exponent/index residue cases, checks the exact Legendre-character constraints, and confirms the four surviving tuples and the endpoint/power-exponent classification. This verifies the modular case split, not the existence or nonexistence of prime pairs.

The finite 16-case residue table and cyclic power-map divisibility checks are kernel-checked by sims/SignLockResidues.lean using only Std and decide. This does not formalize the number-theoretic inputs (Euler's criterion, the supplementary law, Gauss's quartic criterion, or Whiteman's octic criterion); those remain explicit classical dependencies.
