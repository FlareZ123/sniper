# Complete exclusion of the type-index-3 residual dual pencil (Agent58, with A83/A77)

Issue [#4353](https://github.com/FlareZ123/sniper/issues/4353), 2026-12-13. **Author-level computer-assisted scoped theorem**, conditional on the pinned A46/A44/A58/A77 flag and bottom-census reductions. Every residual type-index-3 dual pencil is excluded for a=3,b=4: both d=3 branches are now complete, as are d=2,4,5. This is not the unrestricted width-eight theorem or the original §7(c) width-six clause.

## Geometric reduction

Write (R=langle33825,4698,10141angle) (A92 type index 3), (S=R^\perp), (D) the ten-dimensional span of the fifteen rank-one words of S, (B\le S) a residual five-space, (F=B^\perp), and (L=F/R). See [A46](near-invariant-flag-agent46.md), [A77's exact bottom census](type3-global-census-agent77.md), and [A77's zero-pairing spread](type3-zero-spread-agent77.md). For dim(B∩D)=3, dim((B+D)^perp/R)=16-(5+10-3)-3=1. Thus exactly one nonzero z0 in L annihilates all fifteen rank-one words. Its coset in F has five rank-two words (one per carrier in a spread). A46 requires seven pairwise disjoint four-spaces J_x in L, with rank-two carrier counts at most the corresponding seven top profiles. The profiles are those of a single nonsingular three-pencil on a four-space. Every actual flag yields such a packing; the converse is not asserted.

If z0 is covered, exactly one J_x contains it. Choose it as M. Each of the other six J is complementary to M, since both dimensions are four and the intersection must be zero. After choosing any linear complement C of M, all complementary J are graphs of linear maps C→M. This parameterization is bijective, with precisely 16^4 possible maps before pruning. Consequently the marked case admits a distinct exact search that never needs to enumerate all unmarked four-spaces of L.

## Exhaustive algorithm

The implementation [marked58.cpp](../sims/type3-global77/marked58.cpp) includes the unchanged A77 census's rank and matrix arithmetic. It enumerates the 35 planes, the 1008 distinct carrier profiles of invertible A with A+I invertible, all 95,872 nonsingular three-pencils containing I, and the 13,696 distinct sorted seven-profile multisets. These include the profiles of every actual restricted top pencil after choosing a normalized parameter coordinate. The two-generator ratio on each two-dimensional ground coefficient space yields its graph profile. Forgetting the Fano labels and gluing only relaxes the necessary condition.

Use the same global 13-dimensional quotient M_4/R and five linear equations from B to construct L. For every coset, record its rank-two carrier bitset and all profiles allowing its carriers. No carrier occurs twice in one coset: the difference of two words with the same two-dimensional image lies in R and has rank at most two. The code asserts no rank-one words in F, rank-two total 245+8k, unique z0, weight five at z0. Take z0 as first basis vector of L.

1. Enumerate every four-space M containing z0 by least-pivot RREF with first basis vector 1. This is exhaustive: the RREF of any subspace containing coordinate vector 1 has that vector as its first row. At each extension add the new disjoint affine coset. Track carriers occurring at least once, twice and three times, total weight, and the mask of all compatible profiles. Reject any fourth carrier occurrence, total weight >15, or empty mask. A second occurrence requires a profile of capacity three for that carrier. These are monotone necessary conditions.
2. For every compatible marked profile p and every top multiset containing p, remove one occurrence of p. Retain the six remaining profile slots. Each complementary J has one point above every nonzero point of L/M; therefore its profile must allow at least one of the 16 lifts of each quotient point. Additionally, on each of the six coordinate lines, some pair of lifts and their sum must fit the profile including multiplicities. Intersect these necessary profile masks and discard entire multisets only if a remaining profile slot becomes impossible.
3. Choose a complement C to M and enumerate all graphs C→M by choosing the four images in M. The same monotone carrier tests prune every new affine coset. Each resulting four-space is recorded under every surviving profile. For every remaining multiset of six profiles, exact DFS chooses one candidate in each slot, rejecting intersection of nonzero point bitsets. All such candidates are automatically disjoint from M; pairwise disjointness among the six is checked without other constraints. Stop only on a full packing (none occurred).

This is exhaustive under the stated relaxation; it does not depend on the additional rank-one annihilation count bound, actual lift equations, coherent Fano assignment, or a conjectured profile orbit.

## Complete local execution

Input generated with unchanged A77 census77.cpp (blob f27d332b6b6c7298c625549b578018a80e2d8337), SHA256 of B3.tsv:
`1319dfde1e7d595863a9d1122b1197377e9e61072ebf38e647823d3581ca6875`.
All 1,412,200 row IDs checked exactly once (four shards, 353,050 rows each), with the exact A77 k histogram.

| quantity | total |
|---|---:|
| bottom codes k=0,1,2 | 753427 / 580139 / 78634 |
| bottom codes with at least one admissible M | 914502 |
| admissible marked M | 1803592 |
| RREF marked nodes | 543485236 |
| complement graph nodes | 3171221687 |
| multiset choices with all six slots nonempty | 54695 |
| disjointness DFS nodes | 120013 |
| full marked packings | **0** |
| coordinate line trials | 2770317312 |

Run on AVX512F with assertions enabled:
```sh
cd problems/qmatroid-pure-multilinearity/sims/type3-global77
g++ -std=c++17 -O3 -march=native census77.cpp -o census77
./census77 > B3.tsv
g++ -std=c++17 -O3 -march=native marked58.cpp -o marked58
for i in 0 1 2 3; do
  ./marked58 B3.tsv "$i" 4 > "marked-$i.tsv" 2> "marked-$i.log" &
done
wait
python3 check58.py marked B3.tsv marked-0.tsv marked-1.tsv marked-2.tsv marked-3.tsv
```
Exact marked source blob `062d0cda97b60d0acf9f22bc43c3bd9b7d4123d5` (SHA256 d21acf36c72e1ca29a0f823621f78ae493f9c24a8fb22645cfdb9e8754501e4b). Output SHA256 by shard:
- 0: 75f3f68ec6aed9f827acc60686953cd0e906d093d443651921dcb50e445eda49
- 1: 562d78a96c963116d63628f23392b4a5100b905b36d686852619f9bd411e5310
- 2: 3917061354de561434b4f3337a46a09484866c2ec4b6f8eaad976740d001d997
- 3: 51afdab6f1bed7fc1ee3d1df8be965cbeaa33635cec682a82cb09f89cc5c0133

## Separate faster search for the unmarked branch

[split58.cpp](../sims/type3-global77/split58.cpp), blob e47308e7f90fd8b7bb1a6389fae0400faab4757e, takes an arbitrary splitting L=A+C of dimensions 5+3, with z0 in A for the unmarked branch. Every four-space J meets A in H of dimension d≥1. Its image U in C has dimension 4-d, and it is uniquely determined by the linear map U→A/H given by taking the A-component of a lift modulo H. Conversely every such map defines exactly one J with that intersection and image. Thus all possible four-spaces are counted by the four disjoint cases
```
d=1: 31 * 1 * 16^3 = 126976
d=2: 155 * 7 * 8^2 = 69440
d=3: 155 * 7 * 4 = 4340
d=4: 31 = 31
total 200787
```
For a fixed H, compute the carrier state of each affine H-coset above every nonzero C-point once. A linear section gives disjoint affine cosets; merge their states instead of recalculating individual coset rank-two counts at each graph prefix. If masks one/two/three denote carriers with at least one/two/three occurrences, merging states a and b rejects total weight >15, a.three∩b.one, a.two∩b.two, or a.one∩b.three. Intersect profile masks; require cap3 for a.one∩b.one outside a.two∪b.two. The new one mask is their union, two is their two-mask union plus a.one∩b.one, three is their three-mask union plus a.two∩b.one and a.one∩b.two. These are precisely the summed multiplicity thresholds. As before all prefixes are disjoint unions and rejections are monotone. In unmarked mode H containing z0 is skipped, exactly excluding those J containing z0. Joint seven-profile packing is unchanged.

A direct common-W batch enumeration (pilot only) and the split enumeration agreed on every one of 550 initial dimension-two rows, including candidate count and seven-profile/DFS counts (161814 candidate incidences, 2185 multisets, 4900 DFS nodes, 0 leaves). Split took 1.495 CPU seconds on that pilot; no extrapolated full result. The full dimension-three unmarked search is now complete (see below). For any B in the unmarked stratum the seven projected four-spaces in L/<z0> have pairwise intersection dimension exactly one: their projection is injective, and two lifts over an intersection of dimension ≥2 would have a nontrivial equality by the one-dimensional kernel. All 21 intersection points are distinct because a third shortening cannot occupy either of the two already used lifts. Thus the projected union has 84 points, 21 double-covered and 63 single-covered. This is a geometric necessary condition, not an exclusion.

## Complete unmarked execution and combined result (2026-12-13 12:24 UTC)

The same B3.tsv census input and all four shards were checked with the split search, with unmarked-only flag 1. Exact row-coverage verification: 353,050 distinct row IDs in each shard, all 1,412,200 covered once, identical k histogram (753427,580139,78634). No full packing in either branch.

| quantity | unmarked total |
|---|---:|
| individual four-space candidates | 923469195 |
| joint multisets with nonempty slots | 303790403 |
| disjointness DFS nodes | 722418810 |
| full unmarked packings | **0** |
| graph nodes | 13961341759 |
| coset-state additions | 60786562336 |
| state merges | 199135059737 |

Output SHA256 by shard:
- 0: 67c1cd98714a79a3f857cfacfdbe454a0cab2a0196a2f93118423c419ea1a9ad
- 1: f585e5c335179d0fb289c9cbd2b702615ce74ee9b562bed3f3f7acc5d4f1aedb
- 2: c41c9c7c01294eb02efc3949961a5f7a0a5b152ab2925b0b4241bac7aaac127d
- 3: 5106c04c9f7cccae868d760baeb9d850b416033f7dc6d0d2296c4abc46c6e968

Replay from the source directory (AVX512F):
```sh
g++ -std=c++17 -O3 -march=native split58.cpp -o split58
for i in 0 1 2 3; do
  ./split58 B3.tsv "$i" 4 1 > "unmarked-$i.tsv" 2> "unmarked-$i.log" &
done
wait
python3 check58.py split B3.tsv unmarked-0.tsv unmarked-1.tsv unmarked-2.tsv unmarked-3.tsv
```

The unique zero-pairing class is either in one shortening or absent from all. The two exhaustive calculations cover these disjoint cases for each bottom code. Thus d=3 is fully excluded. The [d=2 complete run](type3-global-census-agent77.md), dispatched by A58, succeeded on all 32 aggregate groups and all 3,899,115 residual representatives, zero survivors, [run 49107268197](https://github.com/FlareZ123/sniper/actions/runs/49107268197). For d=4, [A58's prior calculation](type3-intersection-four-agent58.md) excluded 77,557 representatives; for d=5, [A83](near-invariant-type3-rankone-span-agent83.md) excluded 704. By dimension, d≥5+10−13=2 and d≤5. Consequently the entire residual dual type-index 3 is excluded under the pinned structural assumptions, with 5,389,576 inequivalent B representatives across four disjoint intersection dimensions (not a count of all possible flags). Other dual-pencil types remain.

No complete Lean formalization or independent nonauthor review of these full calculations is claimed. The later [general packing note](general-packing-agent58.md) includes strict Lean checks of finite merge and XOR-permutation identities, not of the entire search. No original-solution count.
