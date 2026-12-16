# W6 generated certificate: first-triple quantifier obstruction

**Status:** exact finite counterexample to the auxiliary first-certificate assertion; **not** a counterexample to W6 gluing or to the original prescribed-cover conjecture. Organizer, 2026-12-09; referred to the mathematical reviewers.

The successful C++ sweep in [W6All23Agent24.cpp](../sims/W6All23Agent24.cpp) searches over admissible triples separately for each lift. By contrast, [W6PartitionCertGenAgent24.cpp](../sims/W6PartitionCertGenAgent24.cpp) returns the first valid partition of each C17 order, and the draft [W6FullCatalogueGluingAgent24.lean](../workplace/W6FullCatalogueGluingAgent24.lean) extracts only that triple in `checkOne`, then requires it to work for every composition and boundary in `checkRow`. The generated import is absent from the tracked dossier, but the stated generation/verification route is already falsifiable without compiling a giant module.

## Literal obstruction

The first tracked raw C17 order canonicalizes to

    B = (0,2,9,7,10,16,14,4,15,8,5,1,12,6,13,11,3).

Its first lexicographic valid singleton triple is (0,1,3); the remaining two classes are {4,5,6,7,8,9,10,13,14,15,16} and {2,11,12}. They are odd-gap in both compressed cycles. There are 47 valid triples under the existing partition search.

Use exceptional boundary 0, red blocks (0,0,17), blue blocks (0,2,15). The resulting full orders are

    R = (17,18,19,20,21,22,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16)
    B = (17,20,18,21,0,2,19,22,9,7,10,16,14,4,15,8,5,1,12,6,13,11,3).

Number W labels 17+j by bits j=0,...,5. A mask is allowed if it has even cardinality and its union with the singleton is odd-gap in both full orders. Literal enumeration of the 32 even masks gives

| Singleton | Allowed masks (decimal) |
|---|---|
| 0 | 0, 9, 48 |
| 1 | 0, 30 |
| 3 | 0, 18 |

Masks 30 and 18 overlap. If only 30 is used, singleton 0 must take complement 33, which is not allowed. If only 18 is used, singleton 0 must take 45, also not allowed. If neither is used, singleton 0 must take 63, not allowed. Thus no disjoint triple of allowed masks covers all six W labels.

Yet the same lift has the literal five-class witness

    {0,17,20}, {2,19,22}, {3,18,21},
    {4,5,8,9,14,15,16}, {1,6,7,10,11,12,13}.

The first three classes use singleton triple (0,2,3) and masks 9,36,18. All five classes have odd cyclic gaps in both full orders, are disjoint, and cover all 23 labels.

## Required certificate representation

The verified computational assertion is: for each C17 order and each lift, **there exists** an admissible C17 partition and an even W assignment. It is not the assertion that the first partition works for every lift. To formalize the computational route, store a list of valid triples with their two complementary odd-gap classes for each order, and require an existential witness over that list for each lift. A compact subset covering all 4,050 lift cases is sufficient; a greedy set-cover computation can choose it, while the checker independently verifies literal partitions and complete coverage. Do not retain the old single-certificate `checkRow` as a claimed theorem.

The regression `check_first_certificate_obstruction` in [w6_direct_replay.py](../sims/w6_direct_replay.py) tests the exact canonical order, first triple, complete allowed-mask lists, and literal alternative witness. It runs in the smoke replay. This finite obstruction does not settle catalogue completeness, normalization, or external priority.
