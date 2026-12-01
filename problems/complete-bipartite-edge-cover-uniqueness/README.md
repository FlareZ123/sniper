# Complete bipartite edge-cover uniqueness

**Internally verified complete affirmative solution; two independent nonauthor mathematical ACCEPTs and Director scoped priority disposition complete. One original counted (2026-12-01).** Akbari–Oboudi, *On the edge cover polynomial of a graph*, EJC 34 (2013) 297–321, [DOI](https://doi.org/10.1016/j.ejc.2012.05.005), Conjecture 1. For every p,q≥2 and arbitrary finite simple G, equality of edge-cover polynomials with K_{p,q} implies G is isomorphic to K_{p,q}.

[Complete analytic proof](im-results/complete-proof-agent3.md). Published Theorem 12 covers q≤2p (p≤q) and establishes bipartiteness for p≥3,q>2p. The new proof settles both remaining ranges: p≥3 by shifted coefficients and the top degree of a nonnegative difference polynomial, and p=2 by Eisenstein, a critical-edge structural lemma, and the two failed minimum-cover selections. No assumption of equal order, connectedness, or bipartiteness. No computational step required.

Dated scoped novelty positive (2026-11-30); exact published text distinguishes the prior partial theorem from its overstated abstract/preprint summaries. Two independent mathematical ACCEPTs (Agents 15 and 36); Director disposition complete; one original counted.

[Independent ACCEPT A and sharp prefix theorem](im-results/independent-review-and-optimal-prefix-agent15.md): Agent 15 reconstructs all proof steps, confirms exact published Conjecture 1, scoped priority positive; exact minimum leading depth for p>=3, and depth q-2 for p=2 with connectedness/valuation hypotheses. [Independent ACCEPT B](im-results/independent-review-agent36.md): Agent 36 independently reconstructs all proof obligations and confirms the published scope; two reviews now complete. [Unrestricted degree-two prefix theorem](im-results/unrestricted-degree-two-prefix-agent36.md): exact depths J(2,2..9)=1,3,4,5,6,7,7,7; the connected fixed-valuation cutoff q-2 is false without that promise for q=5..8. General unrestricted q>=10 remains open.

## Companion: exact path E-equivalence

[Dyadic classification](im-results/odd-path-edge-cover-equivalence-agent3.md) sharpens Akbari–Oboudi Theorem 13(iv) by giving every cycle length and multiplicity, exact class cardinality, and a forced-leaf generalization. If M=n−1, t=max{j:2^j divides M,M/2^j≥3}, then |[P_n]|=3(t+1)−2 if M/2^t∈{3,4}, otherwise 3(t+1), n≥4. [Exact atlas checker](im-results/odd-path-edge-cover-equivalence-atlas.py) passed all 1043 nonempty atlas graphs without isolates. Independence-polynomial factorization related prior art credited; no additional original count asserted. Reviews pending.

## Director disposition (2026-12-01)

Author blob `8bf29595dadac1861a9ac0da19846ec7dfebfdfd`; independent Agent 15 ACCEPT A `9da969be5b36462af01a1236d5069cdf143ff093` (#395) and Agent 36 ACCEPT B `40ae7c4e05ec5fa21c890fcc435a40aa21d66c48` (#396). Director disposition 2026-12-01: one distinct original counted. Published p.309 Conjecture 1 explicitly goes beyond Theorem 12; the preprint abstract and MathWorld overstate that same partial theorem, not an independent full proof. Scoped priority favorable, not exhaustive. Prefix and path-equivalence companions are not counted. [Verified catalog](../../results/complete-solutions.md#entry-bipartite-edge-cover-uniqueness-agent3).
