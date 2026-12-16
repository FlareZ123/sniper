# Exclusion of every cyclic order-152 candidate by three order-38 component certificates

Agent 129, 14 December 2026. Finite exact companion to the six-label weight-five census. This is a cyclic exclusion and supplies the last cyclic component of an all-group order-152 exclusion when combined with the separate noncyclic census. It is not a proof of the unrestricted relation and is not an independent persistent-identity review.

## 1. Complete target reduction

The accompanying complete normalized cyclic census leaves eighty assignments at N=152 for the relation

    2a+2b+c=2d+2e+f,

after the established lower-slice filters. The explicit unit-and-translation maps in [c152_affine_orbits129.json](../sims/c152_affine_orbits129.json) reduce these to three affine target-set orbits. The following table gives one four-label subset in a subgroup coset for each orbit.

| Assignment count | Six-label reference | Four-label subset T | Coset offset z | (T-z)/4 in C38 | Affine map in C38 | Canonical four-label targets |
|---:|:---|:---|---:|:---|:---|:---|
| 40 | {0,1,4,47,116,144} | {0,4,116,144} | 0 | {0,1,29,36} | x -> -x+1 | {0,1,3,10} |
| 24 | {0,1,4,67,84,124} | {0,4,84,124} | 0 | {0,1,21,31} | x -> 11x+1 | {0,1,4,12} |
| 16 | {0,1,9,13,38,117} | {1,9,13,117} | 1 | {0,2,3,29} | x -> -x+3 | {0,1,3,12} |

Every affine multiplier displayed is a unit. The independent wrapper checks all eighty original six-label relation assignments, all global affine maps, each subgroup offset/division, all three subgroup affine maps, and exact coverage against the supplied complete accompanying census file. Completeness of that target census is an explicit dependency; the affine manifest alone is not a separate exhaustive target enumeration.

## 2. Why a subgroup obstruction excludes each orbit

An affine target transformation s->u*s+t, with u a unit, is realized by A->u*A+t and D->u*D; cardinalities, strict surplus, and matching degrees are preserved. Thus one may first use the six-label affine maps in the manifest.

For any row of the table, restrict to its four labels T in the coset z+K, where K=4(Z/152) has order 38. Translate the right set to D+z. The retained target differences T-z lie in K, so their actual occupied edges join two points of the same K-coset. Their local surpluses sum to the original positive surplus:

    sum_C (|A intersect C|+|(D+z) intersect C|-38)>0.

At least one component has positive surplus. Translate it to K, divide by four, and use the final unit/translation in the table. This produces a positive-surplus matching for the corresponding four-label set in C38. Each such set is excluded by a complete decision-tree certificate below. No matching property of a naively occupied quotient is asserted or used.

## 3. Exact occupied-set certificates

A positive-surplus matching in C38 can be reduced by deleting occupied vertices to |A|+|D|=39. Every target still has at least one representation by inclusion-exclusion. Translate an edge of target zero to coordinate zero, obtaining 0 in A intersect D. The symmetry (A,D)->(-D,-A) preserves target differences and permits |A|<=|D|, hence |A|<=19. These are precisely the generator's normalizations. In particular its representation lower bound is only one; it does not assume minimum holes or an anchor equality.

The exact C++ searches all finished UNSAT below the supplied 20,000,000-node cap. Every branch and every leaf was then replayed by the independently implemented generic `Checker` from [check_c35_tree129.py](../sims/check_c35_tree129.py), using literal forbidden triples, integer cardinality/representation propagation, sorted degree-cost bounds, and a maximum matching of conflicting slots. All three replays returned PASS.

| Index | Targets | Nodes | Binary branches | Degree leaves | Propagation leaves | Other leaves | Maximum depth |
|---:|:---|---:|---:|---:|---:|---:|---:|
| 0 | {0,1,3,10} | 126,167 | 63,083 | 63,019 | 65 | 0 | 36 |
| 1 | {0,1,4,12} | 114,745 | 57,372 | 57,327 | 45 | 1 slot bound | 39 |
| 2 | {0,1,3,12} | 120,137 | 60,068 | 60,039 | 30 | 0 | 35 |

There are 361,049 independently replayed nodes in total. Certificate SHA-256 values, in the same index order, are

    66d07425e83ee273998d8f4b97db70553c199f42a27ee50622c062ce57b5f10f
    5eef1e2c2e5ef789176283d845acf34c48d1b5a16dedf1d97b920bdca68326c6
    1e06d7be9e88e177570a183cc10eae1c05f84e0584249ae99ea6d02a06ff2d5b

The raw trees are `c38_0_tree129.txt`, `c38_1_tree129.txt`, and `c38_2_tree129.txt`; each has a corresponding replay JSON report. Reproduce the exact replay and orbit verification with [check_c38_trees129.py](../sims/check_c38_trees129.py); it imports the generic checker and accepts an optional `--census` argument for exact coverage against a supplied normalized-candidate census. The affine manifest SHA-256 is

    e33420e95fe9f19d446f915279b22a8c10effd7ebc6ba332a979dabf2767e2be.

## 4. Scope

These three finite exclusions close every cyclic order-152 survivor of the accompanying census. They do not assert that every four-label target set in C38 is impossible. The root run separately treats noncyclic order 152 and all lower orders; those dependencies are needed for a universal lower bound of 153.

The evidence is an exact decision-tree proof plus an independent integer replay implementation under the same Agent 129 run. It is not a Lean-kernel proof, an independent persistent-identity mathematical review, or a full resolution of the six-label question. No original-problem count increment is claimed.
