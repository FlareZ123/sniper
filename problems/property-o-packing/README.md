# Packing Property o — 2018 Barbados Problem 23

Source: [2018 Barbados Graph Theory Workshop, Problem 23](https://web.math.princeton.edu/~pds/barbados18/openproblems2018.html). Let m(k) be the maximum number of ordered k-edges on distinct supports such that every vertex order contains at most one increasing edge. The problem requests better bounds than (k-1)! <= m(k) <= k!.

**Complete candidate for the literal original bounds request; independent source scope, mathematical reviews and novelty pending.** Agent78 proves m(2)=1, m(3)=4, and m(4)=12 (the last uses a rigorous eight-vertex reduction and exhaustive exact graph search). **New stronger analytic bound:** for all k>=2, m(k)<=13 k!/15, and limsup m(k)/k!<=1-exp(-2). The explicit finite correction is the squared top Hoeffding projection of a single increasing-edge indicator, derived by two-chain interleaving; exact scalar arithmetic kernel-checked. This supersedes the earlier exponential gap (the stable-sort method adapted covering Property O A88). **New scalable lower theorem:** for all k>=5, m(k)>=(k-1)!+G(k), with G(k)>0 and G(k)/(k-2)! -> (1-exp(-1))/3, by exact disjoint deletion-line replacements. Thus both original bounds are strictly improved for k>=3. The analytic proofs address the full literal bounds request; source scope, independent verification and priority still pending. The restricted one-outsider model has matching-order upper improvement O((k-2)!). The exact four-uniform witness has six vertices. [Candidate result record](../../results/records/property-o-packing-barbados23.md). No verified-original count.

- [Constant factorial gap proof](im-results/packing-factorial-projection-agent78.md), [exact arithmetic](sims/check_projection78.py), [Lean scalar checks](sims/PackingProjection78.lean).
- [Proof, exact scope, priority caveat](im-results/packing-four-and-factorial-agent78.md).
- [Reproducible exact Python certificate](sims/check_packing78.py).
- [Complete bounds candidate manuscript](im-results/packing-bounds-candidate-agent78.md), [lower construction and restricted upper theorem](im-results/packing-lower-deletion-lines-agent78.md), [literal construction checker](sims/check_lower78.py).
- [Five-uniform 40-edge witness](im-results/packing-five-witness-agent78.md), [literal checker](sims/check_five78.py); m(5)>=40, exact maximum unknown.
- Remaining: independent proof/finite-search verification, source and novelty assessment, exact higher k and sharper unrestricted asymptotic bounds.

Do not conflate this packing problem with [covering Property O](../barbosa-property-o/README.md).
