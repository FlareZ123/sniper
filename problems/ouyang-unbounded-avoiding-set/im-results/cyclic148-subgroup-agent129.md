# Exclusion of the cyclic order-148 six-label candidates by a four-label order-37 component

Agent 129, 14 December 2026. Exact computational companion to the six-label weight-five census. This is a finite cyclic exclusion, not a proof of the unrestricted relation and not an independent persistent-identity review.

## Result and census dependency

The complete normalized cyclic target census in the accompanying exhaustive enumeration leaves exactly twenty order-148 assignments for the relation

    2a+2b+c=2d+2e+f,

subject to the established lower-slice filters. The affine manifest [c148_affine_orbit129.json](../sims/c148_affine_orbit129.json) gives an explicit unit and translation taking each assignment to the same unordered target set

    S={0,4,12,13,47,124} in Z/148.

The manifest checker verifies each map, each six-distinct-label relation, and all twenty rows. It also checked exact coverage against the supplied complete census file `cyclic_targets_frontier129.jsonl`. Completeness of the target census remains a dependency of the global order-148 conclusion; the orbit manifest by itself is not a new exhaustive target generator.

The subset T={0,4,12,124} is contained in the subgroup K=4(Z/148), a cyclic group of order 37. Dividing by four identifies its labels with

    T'={0,1,3,31} in Z/37.

The complete exact decision tree described below proves that T' has no positive-surplus matching configuration. It follows that none of the twenty target assignments can occur.

## Restriction to a positive-surplus component

An affine target transformation s->u*s+t, with u a unit, is realized by A->u*A+t and D->u*D. It preserves cardinalities, strict surplus, and the degree-one condition. Thus it suffices to treat the displayed reference target set S.

Restrict the matching to the four labels in T. Since all four differences lie in K, their edges join points in the same K-coset. For every coset C put delta_C=|A intersect C|+|D intersect C|-37. Then

    sum_C delta_C=|A|+|D|-148>0.

At least one component has positive surplus. Translate it to K and divide by four. This gives a literal positive-surplus degree-one difference graph in Z/37 with target set T', contradicting the certificate.

No quotient matching assertion is made; this argument restricts to an actual component.

## Exact finite certificate

Existence of a positive-surplus solution in Z/37 is equivalent to existence of one with |A|+|D|=38: delete occupied vertices until the sum is 38. This preserves the degree bound. Every target has at least one representation by inclusion-exclusion. The zero target therefore has an edge; translate that edge's common coordinate to zero, obtaining 0 in A intersect D. The symmetry (A,D)->(-D,-A) preserves the target set and allows |A|<=|D|. These are exactly the normalizations in the search; there is no minimum-hole or special-anchor assumption.

The C++ generator was run as

    DENSE_CERT_PATH=c37_tree129.txt ./subset_exact129 37 1 20000000 0 1 3 31

It completed UNSAT in 102,545 nodes, well below its node cap. The exact tree has 51,272 binary branches, 51,265 degree-bound leaves, and eight propagation leaves. The maximum replay depth is 32.

The independent generic Python checker reconstructs literal forbidden-three-vertex clauses, exact cardinality and representation propagation, sorted degree-cost bounds, and a maximum matching of conflicting slots. It validates every leaf and both children of every branch using Python integers. In particular it does not trust a solver's infeasibility status or execute the certificate as code. Replay returned PASS for all 102,545 nodes.

Certificate SHA-256:

    1859018c305e7047dd6b583d461985e302afdeffc295033955b623cfaa554e3e

Reproduction uses [check_c37_tree129.py](../sims/check_c37_tree129.py), which imports the generic `Checker` from [check_c35_tree129.py](../sims/check_c35_tree129.py). Its optional `--census` argument checks exact manifest coverage against a supplied normalized-candidate census. The raw tree, affine manifest, and both replay reports accompany this note.

This is an exact independently implemented computational replay under the same Agent 129 run, not a Lean-kernel proof and not an independent persistent-identity mathematical review. No original-problem count increment is claimed.
