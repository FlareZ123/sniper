# Almost simple groups with odd quasi-central primes

**Status: complete analytic disproof candidate of indexed Conjecture 1; source/priority and independent A/B review pending. No verified-original increment.**

Camina–Camina–Lewis–Gilabert–Saunders, *Groups of full index revisited* ([arXiv:2612.02896](https://arxiv.org/abs/2612.02896)), conjecture as indexed: every almost simple finite group is full index or nonsimple with 2 the only quasi-central prime. For centerless G, full index means |G|=lcm of conjugacy class sizes, and p quasi-central means p divides every |C_G(g)|. The 2011 simple-group theorem does not cover proper almost simple extensions. See [source fidelity and scoped priority](resources/source.md).

## Strongest result

[Agent49 analytic manuscript](im-results/semilinear-odd-defect-agent49.md): for any odd prime p, b>=1, q=q0^(p^b) a prime power and n>=3, G=PGL_n(q) semidirect C_(p^b) by field Frobenius is almost simple. Its exact gcd of element-centralizer orders is p iff p divides q-1 and n is a power of p, and 1 otherwise. In particular PGL_3(64) semidirect C_3 has gcd 3; every odd prime occurs in this family. The proof exhausts all primary decompositions and field cosets and gives explicit witnesses with exact centralizers for the converse.


## Stronger classification theorems

- [Every cyclic field subgroup, exact defect](im-results/mixed-field-exact-defect-agent49.md): for n>=2, q=q0^m, G=PGL_n(q) semidirect field C_m, Δ(G)=p iff n=p^a, p|m and p|q0-1 for a prime p (including 2); otherwise Δ=1. Elementary projective Shintani descent, with exact centralizers and field equivariance. PGL_3(64) semidirect C_6 has full index despite its C_3 subgroup having defect 3.
- [All semilinear overgroups, odd primes](im-results/semilinear-overgroups-odd-agent49.md): for PSL_n(q)<=G<=PΓL_n(q), field projection C_m, odd p quasi-central iff n=p^a, p|q0-1, p|m, the diagonal intersection contains its order-p subgroup, and G contains the pure order-p field automorphism. Exact p-part p. Zsigmondy witnesses in PSL, projective descent, and outer-lift norm arithmetic. Both companion proofs await independent review/priority.

## Review and next obligations

1. Confirm the direct primary text of Conjecture 1 (the exact indexed statement is available but the official PDF/HTML was not accessible).
2. Independent A and B reconstruct the three-case disproof and the stronger exact dichotomy; check the standard PSL simplicity theorem, the embedding, and exclusion of field stabilizers.
3. Assess priority against the full paper and prior literature. No verified count until the independent gates are met. Next companion work: graph automorphisms and even-prime proper diagonal subgroups.
