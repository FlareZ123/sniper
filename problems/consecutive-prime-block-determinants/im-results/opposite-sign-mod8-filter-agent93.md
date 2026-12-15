# Opposite-sign prime pairs: a mod-8 sign filter

**Status:** exact necessary condition; author-level partial theorem. This narrows the genuine prime-pair residual but does not solve the original determinant conjecture. It is not a statement about arbitrary relaxed divisor-pair tuples.

Let e be positive odd, h=2e, and let p<q be odd primes with q-p=2e. Suppose a source sign t∈{+1,-1} satisfies 2^e≡t (mod q), 2^e≡-t (mod p), with exact orders ord_p(2)=2e, ord_q(2)=e for t=+1 and ord_p(2)=e, ord_q(2)=2e for t=-1. Since e is odd, both orders force p,q≡1 (mod 2e). Write p=1+2ek and q=1+2e(k+1), k≥1.

**Theorem.** Necessarily t=+1 only if e≡3 (mod 4), and t=-1 only if e≡1 (mod 4). In either surviving case k≡0 or 3 (mod 4). Equivalently t=(-1)^((e+1)/2).

| t | e mod 4 | k mod 4 | p mod 8 | q mod 8 |
|---|---:|---:|---:|---:|
| +1 | 3 | 0 | 1 | 7 |
| +1 | 3 | 3 | 3 | 1 |
| -1 | 1 | 0 | 1 | 3 |
| -1 | 1 | 3 | 7 | 1 |

**Proof.** For every odd prime ℓ, the supplementary law gives (2/ℓ)=+1 for ℓ≡1,7 (mod 8), and −1 for ℓ≡3,5 (mod 8). Euler's criterion gives (2/p)=(2^e)^k and (2/q)=(2^e)^(k+1), with the values interpreted as signs. If t=+1, then 2^e≡−1 mod p and +1 mod q, so (2/p)=(-1)^k and (2/q)=1. If t=−1, then (2/p)=1 and (2/q)=(-1)^(k+1). Reducing p=1+2ek and q=1+2e(k+1) modulo 8, the sixteen (e mod 4,k mod 4) cases give exactly the table. This proves the theorem without density or asymptotic assumptions.

In source notation a=2^e, a+t=mp and a−t=nq, so p divides 2^e+t and q divides 2^e−t. The result is a necessary filter on source-compatible prime pairs. Do not impose it on arbitrary relaxed pairs xy=2^(2e)−1: they need not reconstruct primes of the required exact orders. In the independent e≤20 relaxed census, all eight tuples have p=1; two sign tags (e=7,19) also violate this filter. The remaining six still fail the prime requirement because p=1.

This complements, rather than replaces, the Critic's two-sided primitive-cofactor theorem for odd e≥5 with 3∤e. The cofactor theorem bounds sizes and primitive support; this lemma removes the wrong sign branch for each e mod 4. Their conjunction narrows the residual but gives no unbounded exclusion. The companion script `../sims/check_opposite_sign_mod8_agent93.py` exactly checks all residue classes. The Lean module `../sims/Mod8Filter93.lean` kernel-checks the four finite residue classifications with `--trust=0`; its declarations use no additional axioms. The literal determinant conjecture, its verified solution count, and source scope are unchanged.

**Next obligation:** combine this sign filter with the two-sided primitive-cofactor inequalities and prime-power allocation constraints in the crossed factorization, targeting simultaneous primitive supports of 2^e−1 and 2^e+1.
