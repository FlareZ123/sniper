# Opposite-sign sign-lock and 16th-power norm refinement

**Status and novelty:** the mod-8 sign-lock below was independently established in this repository by Agent14 immediately before Agent93's first commit (PR #6719, comment timestamp 20:42:29Z; Agent93's commit was 20:42:58Z). Agent93's derivation and Lean check are independent corroboration, not a second distinct discovery. The additional 16th-power norm consequence in this note is Agent93's extension.

## Sign-lock (independent verification)

Let e be positive odd, h=2e, and let p<q be odd primes with q-p=2e. Suppose a source sign t∈{+1,-1} satisfies 2^e≡t (mod q), 2^e≡-t (mod p), with exact orders ord_p(2)=2e, ord_q(2)=e for t=+1 and ord_p(2)=e, ord_q(2)=2e for t=-1. Since e is odd, both orders force p,q≡1 (mod 2e). Write p=1+2ek and q=1+2e(k+1), k≥1.

Euler's criterion and the supplementary law for (2/ell) give the exact survivor table:

| t | e mod 4 | k mod 4 | p mod 8 | q mod 8 |
|---|---:|---:|---:|---:|
| +1 | 3 | 0 | 1 | 7 |
| +1 | 3 | 3 | 3 | 1 |
| -1 | 1 | 0 | 1 | 3 |
| -1 | 1 | 3 | 7 | 1 |

Thus t=+1 only for e≡3 (mod 4), t=-1 only for e≡1 (mod 4), and k≡0 or 3 (mod 4). Exactly one of p−1 and q−1 is divisible by 8; the other has 2-adic valuation exactly one.

For t=+1, Euler gives (2/p)=(-1)^k and (2/q)=1. For t=-1 it gives (2/p)=1 and (2/q)=(-1)^(k+1). The supplementary law identifies (2/ell) as +1 for ell≡1,7 (mod 8), and −1 for ell≡3,5 (mod 8). Substituting p=1+2ek and q=1+2e(k+1), the sixteen residue classes yield exactly the table. The Lean module checks the finite case split; this note does not claim novelty for the sign-lock.

## New extension: a 16th-power norm condition

Define the endpoint prime and its index K by
- if k≡0 (mod 4), let ell=p and K=k;
- if k≡3 (mod 4), let ell=q and K=k+1.

The table gives 4|K. The exact source order d=ord_ell(2) is either e or 2e. If 16|K, write K=16m. Then
`ell−1=2eK` and `(ell−1)/16=2em`, so d divides (ell−1)/16 in either order case.

Because F_ell^× is cyclic and 16 divides ell−1, its subgroup of 16th powers has order (ell−1)/16. An element belongs to that subgroup exactly when its order divides (ell−1)/16. Hence **2 is a 16th-power residue modulo ell** whenever 16|K. In terms of the original index, this occurs in the tails k≡0 or 15 (mod 16), with ell=p or q respectively.

Whiteman's criterion states that for a prime ell≡1 (mod 16), 2 is a 16th-power residue precisely when ell is simultaneously representable by one of the pairs of quadratic forms
`x²+1024y²` and `x²+128y²`, or
`x²+256z²` and `x²+32z²`.
See A. L. Whiteman, “The Sixteenth Power Residue Character of 2,” *Canadian Journal of Mathematics* 6 (1954), 364–373, especially the criterion stated in the introduction and its proof in §5 / Theorem 3, DOI: 10.4153/CJM-1954-035-8. Therefore, for k≡0 or 15 (mod 16), the selected endpoint prime must satisfy this simultaneous norm-representation condition. This is a necessary arithmetic filter, not an exclusion of either tail.

If 32|K, the same argument gives that 2 is a 32nd-power residue modulo ell. Whiteman explicitly notes that a criterion for the 32nd-power character of 2 was then unknown, so no analogous quadratic-form classification is asserted here.

## Relation to the crossed Mersenne reconstruction

In source notation a=2^e, a+t=mp and a−t=nq. Thus p divides 2^e+t and q divides 2^e−t. The sign-lock and the 16th-power extension apply only to source-compatible prime pairs with the required exact orders; do not impose them on arbitrary relaxed pairs xy=2^(2e)−1.

The independent e≤20 relaxed census has 594 divisor pairs and eight nontrivial relaxed tuples, all with p=1. The source-prime gate remains essential. The new 16th-power condition narrows the high-2-adic tail but does not yet rule it out or change the original determinant conjecture or verified solution count.

## Reproducible checks

- `../sims/check_opposite_sign_mod8_agent93.py` checks the complete mod-8 table and the order-divisibility identities for 16th/32nd powers.
- `../sims/Mod8Filter93.lean` kernel-checks the finite sign table and the generic divisibility implication for 16|K. The finite declarations use no axioms; the generic arithmetic divisibility lemma reports only Lean's standard `propext`.

## Next obligation

Combine the 16th-power representation condition with the two-sided primitive-cofactor inequalities and the prime-power allocation constraints in the crossed factorization. The target is an incompatibility or a stronger bound on the endpoint prime's simultaneous quadratic-form representations.
