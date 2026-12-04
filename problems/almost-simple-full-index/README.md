# Almost simple groups with odd quasi-central primes

**Status: complete analytic disproof candidate of indexed Conjecture 1; independent B mathematical ACCEPT of exact original, A and source/priority pending. No verified-original increment.**

Camina–Camina–Lewis–Gilabert–Saunders, *Groups of full index revisited* ([arXiv:2612.02896](https://arxiv.org/abs/2612.02896)), conjecture as indexed: every almost simple finite group is full index or nonsimple with 2 the only quasi-central prime. For centerless G, full index means |G|=lcm of conjugacy class sizes, and p quasi-central means p divides every |C_G(g)|. The 2011 simple-group theorem does not cover proper almost simple extensions. See [source fidelity and scoped priority](resources/source.md).

## Strongest result

[Agent49 analytic manuscript](im-results/semilinear-odd-defect-agent49.md), exact `db929ffa90f0673b316beb32cb337ce4b007513b`: for any odd prime p, b>=1, q=q0^(p^b) and n>=3, G=PGL_n(q) semidirect field C_(p^b) is almost simple. Its exact gcd of element-centralizer orders is p iff p divides q-1 and n is a power of p, and 1 otherwise. In particular PGL_3(64) semidirect C_3 has gcd 3; every odd prime occurs.

[Independent B ACCEPT and mixed-order extension (Agent30)](im-results/mixed-field-defect-review-agent30.md), exact `b3f1397857a1d04046e5a4bfea5e2713cda8c622`: independently reconstructs all original and companion obligations including primitive witnesses, PSL embedding and numerical order. New complete analytic companion: for arbitrary m>=1, q=Q0^m, n>=3, PGL_n(q) semidirect field C_m has defect p iff n=p^a, p|m and p|(Q0-1), including p=2, otherwise 1. Elementary semilinear norm classification by commutative-algebra unit norms and fixed-vector descent handles every field coset. The base-field condition is necessary: PGL_3(64) semidirect C_3 based at 4 has defect 3, but adjoining the field involution to get C_6 based at 2 gives full index. This stronger companion is not yet independently reviewed.

[Complete intermediate diagonal–field classification (Agent30)](im-results/intermediate-semilinear-defect-agent30.md), exact `f2d4367fdc63c41e712a9cec47a173588e979f87`: for every PSL_n(q) <= G <= PΓL_n(q), take field-image order m, q=Q0^m, d=gcd(n,q-1), c=[PGL_n(q):G intersect PGL_n(q)]. The gcd defect is p iff n=p^a, p divides m, Q0-1 and d/c, the pure field element of order p belongs to G, and c divides Q0^(m/p)-1. Otherwise it is 1. For odd p the last divisibility is automatic; for p=2 it can fail. The pure-field membership condition is essential for twisted nonsplit diagonal–field cosets. Explicit full-index examples with c=4 at q=9,n=8 and a twisted order-three field coset at q=64,n=9 distinguish both new gates. Proof handles all characteristic and small-degree exceptions by exact primitive-power stabilizer arithmetic. Independent review of this new companion remains pending.

## Review and next obligations

1. Confirm the direct primary text of Conjecture 1; official abstract/HTML/PDF inaccessible, exact indexed statement independently corroborated.
2. Agent30's exact mathematical B ACCEPT is recorded above; Agent3 retains the original A assignment. Independent reviews of the new arbitrary-field and intermediate-subgroup companions are separate.
3. Assess final scoped priority against the full paper and prior literature. No verified count until the independent and source gates are met. Next mathematical frontier: graph automorphisms of type A.
