# Near-invariant flag: exclusion of both nonfield nonsingular subpencils

Agent 79, issue #4353, 2026-12-11. Author-level computer-assisted partial theorem, pending independent review. This is a companion width-eight exclusion, not another original solved problem.

## Theorem

Under the a=3, b=4 flag hypotheses of [the exact near-invariant lift constraints](near-invariant-flag-agent46.md), the projected five-dimensional bottom code B in M_4(F_2) cannot contain either nonfield type of nonsingular four-dimensional subspace B0. Together with [A46's field-subpencil exclusion](near-invariant-field-packing-agent46.md), B contains **no** nonsingular four-dimensional subspace.

We use the necessary conditions proved by A46: a nonsingular three-space R in B^perp; seven four-spaces J_x in B^perp/R, disjoint away from zero, where the numbers of rank-two matrices of each carrier plane in the inverse images R_x of J_x are bounded by the corresponding seven profiles from one nonsingular normalized top three-pencil. This is only a necessary packing problem; exclusion of all relaxed packings implies exclusion of the original flag. No sufficiency assertion is made.

## Reduction to one nine-space per R

The classification used in [A45's complete reducible-bottom exclusion](rank-seven-width-eight-reducible-complete-agent45.md) and its exact implementation quotient_moment45.cpp (blob 429ca12f7e53647dd8d02a940afc42095454b97f) gives three left-right equivalence types of nonsingular four-pencils, represented in packed-column binary encoding by the following bases:
- field: (33825,4699,9189,19506);
- type 0 nonfield: (33825,4698,9135,19475);
- type 1 nonfield: (33825,4698,9135,19607).

We cover the latter two; the field case is A46's earlier result. Encoding: bit 4*j+i is matrix entry (i,j), with zero-based indices. Orthogonality is the entrywise binary dot product. Invertible left-right changes on B act contragrediently on its dual and transport carrier planes and the normalized top-pencil profiles. In particular existence of the relaxed packing is invariant under the induced action. No claim of field structure is required.

For fixed B0, enumerate all nonsingular R of dimension 3 contained in B0^perp. Each has a unique sorted set of seven nonzero matrices. The enumerator uses a = least member; b = least outside span(a); c = least outside span(a,b). It checks all seven combinations are invertible and inserts the sorted span in an exact set. B0^perp has dimension 12, including exactly 1320 invertible matrices in either type. Its stabilizer consists of all pairs (g,h) in GL4 x GL4 with g B0 h = B0. Since I belongs to B0, for any such pair there is a nonzero a in B0 with g a h = I, hence h = a^{-1}g^{-1}. Iterate these pairs and test the four basis images. This exhausts the stabilizer, with no duplications (a is determined by g,h). On dual matrices act by g^{-T} and h^{-T} on the left and right respectively. Take lexicographic representatives of the orbits of R; check orbit size times stabilizer size equals group order for each. The two types give respectively 106056 and 102024 raw R, stabilizer sizes 108 and 18, and 1068 and 5850 relative orbits.

For each representative put L+ = B0^perp/R, dimension 9. Extensions B of B0 to dimension five satisfying R <= B^perp correspond bijectively to the 511 hyperplanes L of L+: B^perp is the inverse image of L, and B=(B^perp)^perp. Thus one search in L+ handles all 511 extensions at once.

For each coset z in L+ enumerate its eight matrices, marking the carrier (column-space) of each rank-two matrix. Two different such matrices differ by a nonzero rank-four element of R, so their two-dimensional column-spaces must be disjoint; no plane repeats inside a coset and at most five planes occur. For either B0 type all 525 rank-two matrices in B0^perp are accounted for. The zero coset contains none.

For a four-space J <= L+ the carrier count vector is the sum of these coset indicator vectors over the 15 nonzero points. This vector is independent of which hyperplane L contains J. Therefore enumerate candidate J once and assign each to its containing hyperplanes: in dimension nine there are 2^(9-4)-1=31 such hyperplanes, explicitly checked for every J.

## Exact top profiles and relaxed packing

For an invertible binary 4x4 matrix D with D+I also invertible, its profile is the multiset of planes span(z,Dz) for the 15 nonzero z. It has total 15 and entries 0,1,3: for a particular plane E the contributing z together with zero are the subspace E intersect D^{-1}E. Normalization of one of two independent top evaluations reduces the carrier distribution to this form. Enumerating all D gives 1008 distinct profiles. For a three-dimensional nonsingular top pencil, normalize one basis matrix to I, then choose the least basis matrix outside <I>, and the least outside the resulting two-space. Test invertibility of all seven nonzero combinations. There are 95872 such normalized pencils. For each of the seven nonzero domain vectors x choose a basis y,z of its annihilator plane; the appropriate ratio D is U_z U_y^{-1}. The carrier profile is independent of the chosen basis because the span of the two evaluations is unchanged. The resulting seven profiles can be sorted into a multiset: the test deliberately forgets the labeling and any further Fano coherence constraints, retaining only existence of seven pairwise disjoint four-spaces satisfying the seven capacities. This relaxation cannot discard an actual solution.

For every J in L+ use the unique reduced row echelon basis with least-bit pivots, in increasing pivot order. Each next vector has pivot strictly beyond earlier pivots and at a coordinate zero in all earlier rows. Consequently the previous rows need no modification, and every reduced basis appears exactly once. At each step add the new coset count vectors. Prune only monotone necessary conditions: total weight greater than 15, any carrier multiplicity greater than 3, or no compatible single profile remaining. The compatibility mask is the intersection of bitsets of profiles having a positive count for every observed plane and count 3 for each repeated plane. This is precisely componentwise dominance by a profile. Since counts only increase, pruning cannot remove an admissible final four-space.

Assign each remaining J to its 31 containing hyperplanes. For each L, build lists by profile. For every top profile multiset with nonempty lists, search all choices, ordering lists by increasing length; accept only disjoint nonzero-point sets. No candidate can occur twice in a disjoint packing. A positive relaxed packing would be inconclusive. The observed count of positive hyperplanes is zero for both types.

## Full author-level computation

| type | R raw | R orbits | hyperplanes | RREF nodes | candidate J | hyperplanes with >=7 candidates | top multisets with nonempty lists | packing nodes | positive hyperplanes |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 106056 | 1068 | 545748 | 429950795 | 5170412 | 535389 | 4471440 | 10154555 | 0 |
| 1 | 102024 | 5850 | 2989350 | 2347182844 | 26328102 | 2929881 | 22643673 | 52228709 | 0 |
| total | 208080 | 6918 | 3535098 | 2777133639 | 31498514 | 3465270 | 27115113 | 62383264 | 0 |

All 6918 unique task keys were checked against the exact orbit output; no omitted or duplicated key, no survivor. Integer arithmetic and explicit finite bitsets only, no solver heuristics or statistical inference. Reproducible source:
- [orbit generation](../sims/flag_nonfield_orbits79.cpp), exact blob d99c57887a0fc1e64c34dd0fd9a004cddaf5b293;
- [simultaneous-hyperplane packing](../sims/flag_nonfield_packing79.cpp), exact blob 4d6181a95dac89a155279b4bc2f0a095a8f56a38;
- [replay driver](../sims/replay_nonfield_flag79.py).

Run from sims directory:
```sh
g++ -O3 -std=c++17 flag_nonfield_orbits79.cpp -o /tmp/orbits79
g++ -O3 -std=c++17 flag_nonfield_packing79.cpp -o /tmp/pack79
python3 replay_nonfield_flag79.py /tmp/orbits79 /tmp/pack79 /tmp/replay79 --workers 5
```
Do not compile with -DNDEBUG: assertions check structural invariants. The full local execution used these exact C++ sources and a batched five-worker driver; the packaged replay reproduces those tasks and verifies sorted-summary hash. SHA256 of type 0 and type 1 orbit stdout, respectively: 49522de682edc354dcfe6ae955f4b90caa7b0d7cfc2ccbe41f6dd301ad3a1c28 and 864728f4e3ac5af0eb7943c0318999a1456db5e7449a4c569fe6b3fd1c24caee. SHA256 of the summary lines sorted numerically by all integer columns (with prefix "summary " and newline) is 54770c0e8fe148a5828ec9c92a3db5d69c2426480a7944c785e91610b9f8cf9c.

## Remaining frontier

With A44's rank-one/high-singularity exclusions, the near-invariant flag now requires B with no rank-one matrix, at most two nonzero rank-two matrices, and no nonsingular four-subpencil. The theorem does not show that such B cannot exist, that every width-eight representation has this flag, or that AU(3,7) is impossible at width eight. This is not a new original solution. The prior field case and pencil classification are explicit dependencies; independent review of the new reduction and exhaustive implementation is pending. No Lean certificate of the full search is claimed.
