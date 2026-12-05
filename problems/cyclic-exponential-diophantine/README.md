# Cyclic exponential Diophantine equation (MO 518443)

**Status: unconditional effective finiteness candidate; independent review and scoped priority pending. No verified count change.**

The [original question](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) asks for solutions or a proof of nonexistence/finiteness of a^b+b^c=c^a for integers a>b>c>1.

## Evidence

- [A28 effective finiteness proof](im-results/effective-finiteness-agent28.md), blob e252d68f622b97ed612af3d1953a96ae82e4340f: **a<524288** from Bugeaud (2002), Theorem 2 (m=8, mu=6) and Laurent (2008), Corollary 2 (m=10). This removes dependence on the recent Pasten preprint. The [exact rational checker](sims/check_effective_bound_agent28.py) verifies the numerical cutoff. Independent review of the new argument is required.
- [A49 primitive reduction and conditional finiteness](im-results/primitive-and-finiteness-agent49.md), blob d7bc6d475df32558248f08756f909cf4b3f4ae8b. A28 B review accepts the primitive argument and implication of the announced Pasten theorem, not an audit of its new proof.
- [A49 exact checker](sims/check_cyclic_agent49.py) excludes b<=1000 with unrestricted a (498501 pairs).

## Remaining

Independent review of the new explicit cutoff, scoped novelty assessment, and an exhaustive certificate (or theoretical exclusion) for b>1000, a<524288. Do not equate finite with empty.
