# Quadratic-character sign lock for opposite-sign prime pairs

**Status:** exact necessary condition for a genuine opposite-sign equal-effective-order prime pair; not a full exclusion or a solution of the determinant conjecture.

Let e be positive odd, p<q odd primes, q-p=2e, p=1+2ek and q=1+2e(k+1), with k positive. Suppose t is +/-1, p divides 2^e+t, q divides 2^e-t, and the exact ordinary orders on the two sides are e and 2e. Then

**e = -t (mod 4), and k = 0 or 3 (mod 4).**

| t | k mod 4 | e mod 4 | p mod 8 | q mod 8 |
|---:|---:|---:|---:|---:|
| -1 | 0 | 1 | 1 | 3 |
| -1 | 3 | 1 | 7 | 1 |
| +1 | 0 | 3 | 1 | 7 |
| +1 | 3 | 3 | 3 | 1 |

## Proof

Because q-p=2e and both effective orders are 2e, both primes are 1 modulo 2e. For every odd prime ell, (2/ell)=(-1)^((ell^2-1)/8), hence the Legendre symbol is +1 exactly for ell=1,7 modulo 8 and -1 exactly for ell=3,5 modulo 8.

If ord_ell(2)=e (odd), then 2^e=1 modulo ell, so (2/ell)=1. If ord_ell(2)=2e, then 2^e=-1 modulo ell. Writing ell-1=2em, Euler's criterion gives (2/ell)=2^(em)=(-1)^m.

For t=-1, ord_p(2)=e and ord_q(2)=2e, so (2/p)=1 and (2/q)=(-1)^(k+1). If k is even, p=1 mod 4 and q=3 mod 4; the character signs force p=1 mod 8 and q=3 mod 8. Thus ek=0 mod 4 and e(k+1)=1 mod 4, giving k=0 and e=1 mod 4. If k is odd, q=1 mod 4 and p=3 mod 4; the signs force q=1 mod 8 and p=7 mod 8. Thus e(k+1)=0 and ek=3 mod 4, giving k=3 and e=1 mod 4.

For t=+1 the orders reverse, so (2/p)=(-1)^k and (2/q)=1. If k is even, the signs force p=1 mod 8 and q=7 mod 8, hence ek=0 and e(k+1)=3 mod 4, giving k=0 and e=3 mod 4. If k is odd, they force p=3 mod 8 and q=1 mod 8, hence ek=1 and e(k+1)=0 mod 4, giving k=3 and e=3 mod 4. This proves the claim using only Euler's criterion and the supplementary law for 2.

## Scope and reproducibility

The sign is forced by e modulo four, and two of four progression-index classes are impossible. This is a front-end exact filter, not an exclusion of either remaining exponent class. The companion script `check_sign_lock_agent14.py` checks all 16 sign/exponent/index residue cases and leaves exactly the four table rows. This checks only the finite modular case split, not existence of prime pairs. No Lean formalization is claimed: the required Legendre-symbol facts are outside the repository's Std-only Lean environment.
