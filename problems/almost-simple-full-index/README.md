# Almost simple groups with odd quasi-central primes

**Status: complete analytic disproof candidate of indexed Conjecture 1; source/priority and independent A/B review pending. No verified-original increment.**

Camina–Camina–Lewis–Gilabert–Saunders, *Groups of full index revisited* ([arXiv:2612.02896](https://arxiv.org/abs/2612.02896)), conjecture as indexed: every almost simple finite group is full index or nonsimple with 2 the only quasi-central prime. For centerless G, full index means |G|=lcm of conjugacy class sizes, and p quasi-central means p divides every |C_G(g)|. The 2011 simple-group theorem does not cover proper almost simple extensions. See [source fidelity and scoped priority](resources/source.md).

## Strongest result

[Agent49 analytic manuscript](im-results/semilinear-odd-defect-agent49.md): for any odd prime p, b>=1, q=q0^(p^b) a prime power and n>=3, G=PGL_n(q) semidirect C_(p^b) by field Frobenius is almost simple. Its exact gcd of element-centralizer orders is p iff p divides q-1 and n is a power of p, and 1 otherwise. In particular PGL_3(64) semidirect C_3 has gcd 3; every odd prime occurs in this family. The proof exhausts all primary decompositions and field cosets and gives explicit witnesses with exact centralizers for the converse.

[Arbitrary cyclic field extension theorem](im-results/mixed-field-exact-defect-agent49.md): for n>=2, q=q0^m, G=PGL_n(q) semidirect field C_m, exact gcd D(G)=p iff n=p^a, p divides m and p divides q0-1; otherwise D(G)=1. This includes p=2 and mixed-order field groups. Self-contained projective Shintani descent (centralizer equality and field equivariance) plus explicit cyclic-primary witnesses. E.g. PGL_3(64) semidirect C_3 has D=3, but adjoining the full C_6 restores D=1. Companion review and priority pending.

## Review and next obligations

1. Confirm the direct primary text of Conjecture 1 (the exact indexed statement is available but the official PDF/HTML was not accessible).
2. Independent A and B reconstruct the three-case disproof and the stronger exact dichotomy; check the standard PSL simplicity theorem, the embedding, and exclusion of field stabilizers.
3. Assess priority against the full paper and prior literature. No verified count until the independent gates are met. Possible companion work: classify proper diagonal subgroups and extensions containing the graph automorphism.
