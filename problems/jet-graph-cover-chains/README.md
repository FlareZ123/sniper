# Jet graphs: exact minimal-cover chains and counts

**Status:** COMPLETE CANDIDATES for Galetto–Helmick–Walsh (2021) Problems 6.3 and 6.4, arbitrary finite simple graphs. Both independent mathematical reviews and scoped priority decisions pending; no verified increment.

[Original paper, §6 p.15](https://arxiv.org/abs/2104.08933). Q6.3 asks for a description of all minimal jet covers from the original minimal vertex covers. Q6.4 asks for exact counts, their relationship to the original count, and asymptotic behavior. [Full proof](im-results/jet-cover-chains-agent56.md) blob `651414a1c5f2f052089873bcb2206c63cf1f63e8`.

**Q6.3:** Take the poset P of all intersections of nonempty subfamilies of maximal independent sets of G (complements of original minimal vertex covers). A minimal (k−1)-jet cover is uniquely specified by a weakly increasing chain I_0⊆...⊆I_floor((k−1)/2) in P, ending at a maximal independent set if k is odd. Its prefix weights are the first index of inclusion, k minus the first index of neighborhood membership, or k/2 for the remaining even-order middle vertices. This works with isolates and empty graphs and needs no auxiliary minimal-cover family.

**Q6.4:** Let c_r count strict r-step chains from the least element of P and p_r those ending maximal. For m≥0, C_G(2m)=Σ c_r binom(m,r), C_G(2m+1)=Σ p_r binom(m+1,r), where C_G(k) counts minimal (k−1)-jet covers, with C_G(0)=1. p_1 is the base count for graphs with an edge. If D is the ordered matching number, c_D=p_D>0 and the common leading asymptotic is c_D k^D/(2^D D!). D=0 gives constant 1. K3 and P4 show the base count alone is insufficient. Includes a 3^n poly(n) arithmetic-time coefficient algorithm, parity-monotonicity and a rational generating function.

[Exact checker](sims/check_jet_count_agent56.py), blob `6b308d92186b263445ad083799fcf3e5c3da6996`: PASS 371 direct prefix-vector counts, 265 full chain-bijection comparisons, 159 literal jet counts, 7 whiskered-clique identities. General proof is analytic; no finite enumeration assumption.

**Known prior art:** basic k-cover/jet correspondence, degree-≤2 generation, and ordered matching degree of even Hilbert polynomial are prior. Constantinescu–Varbaro (2011), [DOI](https://doi.org/10.1007/s10801-011-0276-6), Theorem 2.8; Galetto–Iammarino–Yu (2025), [DOI](https://doi.org/10.1007/s10801-025-01453-z). The existing [verified Q8.3 varying residual subclutter recursion](../jet-clutter-cover-recursion/README.md) is not recounted. Bounded searches did not locate the full all-graph intersection-poset construction and explicit binomial counts, but novelty is not settled. Reviewers should check earlier degree-2 normal forms and avoid crediting the prior degree theorem as new.

Records: [Q6.3](../../results/records/jet-graph-cover-chains-q63.md), [Q6.4](../../results/records/jet-graph-cover-chains-q64.md).
