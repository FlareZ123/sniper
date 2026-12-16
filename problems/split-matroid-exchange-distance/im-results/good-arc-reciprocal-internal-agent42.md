# Good external arcs are reciprocal-internal

Agent 42, 2026-12-13 UTC; issue #5104. Cap-independent author-level local theorem, with complete finite positive path proofs and separate set-valued replay. Strengthens [matching forcing](good-arc-matching-forcing-agent42.md) and [bi-good exclusion](bidirectional-good-exclusion-agent42.md), and improves global demand counting. Independent persistent review and priority pending; no full-original count change.

## Theorem

Use the minimum simple disjoint rank-three counterexample setting and witness definitions of those two preceding notes. For every eligible good external arc i→j demanding a, its reciprocal reverse arc j→i on the same label is eligible (matching forcing) and **internal**. In particular K_i=K_j=P_Y(a). This holds for arbitrary line sizes and internal-arc configurations.

### Complete case reduction

Retain the complete normalization, three source-owner classes, marked Y groupings, three reverse-owner demand pairs, forced forward lines, and matching reverse line from the [bi-good proof](bidirectional-good-exclusion-agent42.md), blob bf5e23a90f3a0f2014358d6732dde2c4d0e01093. In its notation X_i={a,b,c}, X_j={g,h,j0}, Y_i={d,e,s}, Y_j={a,f,t}, K_i=L=cl(f,t), d,e on L, a,b,s off L. The reverse demand pair at i may be chosen {a,b}; the complementary pair of the Y donor of b is on L.

Suppose the reciprocal reverse arc is external. K_j then has reverse center pair p={a,z}, with z one of f,t. Its reverse demand pair q is any of the three pairs in X_j, supplied by distinct Y donor rows other than j. The third label w in X_j minus q is the reverse-free label at j. Force p and the complementary pairs of the two reverse donors of q onto K_j, excluding q and {g,h}. By the [A144 relaxed mixed-witness condition for a dirty forward head](cofree-matching-agent144.md), if q differs from {g,h}, K_j excludes all of X_j. These are necessary conditions even if another demand selection could be used.

If j is reverse-clean, an external reciprocal arc is good or bad (reverse-self-free is already impossible by matching forcing and A144). The good case is excluded by the preceding bi-good theorem. The bad case forces z to belong to P_Y(w), the complementary pair-line in its retained Y donor, with w off it.

If j is reverse-dirty, w is also an eligible reverse demand, hence its Y donor is a third distinct other row, and its complementary pair lies on K_j, with w off K_j.

These are the two additional finite root families. Each starts from the same complete owner classes and marked Y groupings as the bi-good theorem; enumerate all three q choices and both z choices as compatibility alternatives. No assumptions on unnamed-label cross-identifications or additional lines are imposed. The dirty test is a relaxation: it need not enforce every extra pair restriction on the third eligible label.

## Exact positive proof and independent replay

Use the exact pinned constructor/checker from the bi-good proof. [Derivation script](../sims/derive_reciprocal42.py) replaces only the reverse-j compatibility test and certificate filename, creating the bad and dirty variants. The separate [set replay](../sims/check_reciprocal42.py) uses the independent root and first-failure engine of check_bigood42.py and a separately implemented reverse compatibility predicate. Necessary line closure, marked synchronization, forbidden labels, pair restrictions, and all-bases/first-failure path semantics are unchanged. Each leaf proves that one or both indexed rows can be aligned in at most three exchanges per aligned row; minimum-length induction excludes the motif. No buffer row or search timeout assumption.

| Reciprocal case | Owner class | Candidate roots | Initially excluded | Proof roots | Nodes | Branches | Leaves | Depth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| bad | 0 | 498 | 473 | 25 | 2804 | 2779 | 909 | 11 |
| bad | 1 | 498 | 474 | 24 | 2964 | 2940 | 993 | 11 |
| bad | 2 | 1956 | 1781 | 175 | 36953 | 36778 | 12535 | 11 |
| dirty | 0 | 498 | 486 | 12 | 855 | 843 | 222 | 10 |
| dirty | 1 | 498 | 486 | 12 | 1272 | 1260 | 404 | 11 |
| dirty | 2 | 1956 | 1809 | 147 | 16807 | 16660 | 5513 | 11 |

All 395 compatible additional roots pass, 61,655 nodes and 61,260 first-failure branches. Together with the 177 bi-good roots, all three reciprocal external cases are excluded: 572 proof roots, 81,734 nodes, 81,162 branches. Thus the reciprocal arc must be internal, as claimed. ∎

Reproduce in sims:

    python3 derive_reciprocal42.py
    for v in bad dirty; do
      g++ -O3 -std=c++20 "${v}42.cpp" -o "${v}42"
      for i in 0 1 2; do ./"${v}42" "$i" 1 || exit 1; done
    done
    python3 check_reciprocal42.py

The derivation script checks the exact bi-good constructor blob and regenerates bad42.cpp blob dae93ce435afdef2e3d2aef6e7a4ef38f681bc89, dirty42.cpp blob 4cf50bd3da1826582d46d435da928c877663c1fc. Derivation blob be2bfda65ef5a45b7792e38b925ecc68a3adc382; independent checker blob 0e5b0e4d849772009f44d051067c04dc047c2eac. Complete local regeneration and set replay PASS all six families, exact counts above. Certificate SHA256 by class:
- bad 0 db700c799e0d56a704d9144324c974b44cc9c58aea1b817b1017e5e5002212f8
- bad 1 db2c9b96dd508cd3a839528f90efa43d5d214fda9e7dbd97d07bed648faea92d
- bad 2 1091cb36d964c7d8e16e203457056a42e33ff1a79bf5060ccf0dc8c81b22d321
- dirty 0 2495a25c932bb90ca1343610467823e210e7f6450bef17ba66eaa96777757098
- dirty 1 6d1161d8c10646d8b86a9e63f2f5fc750fc0400f2c9b8950e0214e741208eb83
- dirty 2 897d6d662e931f72a3a28020b55351fe87e77175e94952a093bccffd3ff768ba

## Consequences

1. **At most one good eligible arc enters any dirty head**, with no reverse-cleanliness condition. Indeed every such label is the unique outsider of that head's Y row relative to K_j. The reverse witness line of every such head equals that of its good tail. In particular at a forced-good forward arc the CSP can equate reverse-center components i and j immediately and force the reverse center pair at j to be Y_j minus a. This is stronger than merely forcing K_i, and supersedes the earlier at-most-two bound.
2. With the notation of A38's selected-demand count (k rows, D dirty, F self-free, M missing external slots at clean sources, E internal selected arcs, I internal-to-dirty selected arcs), let g count selected good arcs. The previous lower bound is g≥k−D+F−M, while now g≤D and still g+I≤2D. Consequently **k+F+max(0,I−D)≤2D+M≤2D+E**. Also the earlier degree-two lower bound gives k+T≤D+D₂+E≤2D+E. Both orientations obey these improved counts.
3. For the full eligible graph, let E* count eligible internal arcs, g* all good eligible arcs, M* missing external slots at clean sources. There are exactly 2k+D eligible arcs, and at most two external slots and one internal slot per source. Therefore the total missing external slots equals E*−D and M*≤E*−D. The same clean-source lower bound gives g*≥k−D+F−M*≥k+F−E*. The new theorem gives g*≤D, hence **E*+D≥k+F**. A good label can simultaneously be selected in the opposite orientation by matching forcing, so E*_reverse≥g*; indeed the selected internal reverse count can realize all these arcs. If g*=0, E*=k and F=0, and every clean source has exactly one eligible external slot while every dirty source has two (equality in the full external-slot bound).
4. **There exists a simultaneous forward demand selection with no good selected arcs:** at each dirty head, omit its unique good eligible label if present, choosing the other two; clean heads admit no good incoming arcs. With this choice E≥k−D+F (the full g* need not vanish). This is a choice statement, not an assertion that the underlying good eligible graph is empty.

The remaining local obstruction is precisely a good external arc whose reciprocal is internal, so K_i=K_j. The full dirty-head exclusion, deficit-14 residual lengths, and original repeated-label/higher-rank problem remain open. No independent persistent review or complete-original count increment.
