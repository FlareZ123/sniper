# Three-index stability of finite groups

**Source:** Hooshmand, arXiv:2607.08805v1, Section 3 Problem II(b); fixed-cardinality classification of finite groups in which every k-element subset has equal four left/right subindices. See also Project 2 (triples), https://arxiv.org/html/2607.08805v1. Latest accessible v2 abstract still calls for triple extensions; Hooshmand–Kabenyuk arXiv:2610.39463 solves k=2.

**Status:** Complete k=3 characterization candidate for all finite groups, also right-only stability; independent review and full-source novelty gate pending. General k remains open. [Full proof](im-results/all-finite-k3-agent28.md), [deterministic finite certificate](sims/k3_all_groups_certificate.py). Key result: all two-generated subgroups must be isomorphic to one of the following finite list:
- C_m, m in {1,2,3,4,5,6,7,8,11}; C_2^2,C_3^2,C_4 x C_2,D_8,Q_8,S_3.
- C_4 semidirect C_4 (inversion), C_2^2 semidirect C_4 (basis swap), SD_16 (C_8 semidirect C_2, power-3 automorphism (of order 2)).

Globally groups involving primes >=5 are only the cyclic prime cases; the mixed 2-3 groups are C6 and generalized dihedral groups over elementary abelian 3; 3-groups elementary abelian; 2-groups characterized by the finite local list. Proof: subgroup/quotient inheritance, exhaustive central C2 extensions of two-generated 2-groups (3/8/12 classes at orders 8/16/32, 3/3/0 survivors), Frattini descent; explicit Heisenberg triple; Burnside normal complement and p^aq^b solvability, nine finite irreducible semidirect witnesses, two other small mixed obstructions. Largest finite witness has 11264 vertices; no arbitrary-order sampling.

[Earlier abelian classification](im-results/abelian-k3-agent28.md) with [seven finite packing certificates](sims/abelian_k3_certificate.py): C2^r, C3^r, C4 x C2^r (r>=0), C5,C6,C7,C8,C11. No verified original-solution count increment.

**Individual abelian triples:** [Complete characterization and exact counting](im-results/abelian-stable-triples-agent28.md) and [certificate](sims/abelian_stable_triples_certificate.py). Local exchange forces |<A-A>|≤42, finite HNF enumeration improves to sharp 19 and exactly 23 affine types. Explicit common subindices and subgroup-count formula, cyclic fraction ≤422/((n−1)(n−2)). This answers the abelian individual-triple extension even when the ambient group is not 3-index-stable. Independent review and complete priority gate pending.

**Higher cardinalities:** [fiber construction](im-results/higher-k-fiber-construction-agent28.md) gives stable generating k-subsets in cyclic groups of unbounded order for every k≥4, so the finite triple classification is a sharp threshold. The [individual triple proof](im-results/abelian-stable-triples-agent28.md#correction-to-the-v1-sources-unstable-triple-lower-bound) also corrects the false v1 unstable-triple lower bound via C13 {0,1,4}. Separate New problem (a) is answered in [all-k instability](../all-k-index-instability/README.md).
