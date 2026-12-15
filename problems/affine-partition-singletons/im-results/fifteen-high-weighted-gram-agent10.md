# Actual221: weighted Gram reduction of fifteen- and fourteen-high profiles

Author-level exact companion theorem, independent review pending. This uses the inherited thirteen-line reduction, the [no-five-high-match theorem](five-time-modular-gram-agent10.md), and the [mixed five-time coupling method](sixteen-high-mixed-coupling-agent10.md).

**Current frontier:** [six-time and repeat-direction theorem](six-time-no-six-high-agent10.md) closes both remaining H15 profiles analytically, leaving five triples. The seven-triple result below records the earlier checkpoint, not a current unresolved H15 obligation.

## 1. Weighted row Gram and the five-match obstruction

For actual slices indexed by t, put q_t=4 at a high slice and q_t=4+d_t at a low slice of deficit d_t. Every transverse position lies in at most q_t parallel rows at t. Embed each row label as a one-hot vector of dimension q_t (pad unused labels), subtract its coordinatewise mean 1/q_t, and concatenate all 17 centered vectors. The resulting real Gram matrix has rank at most sum_t(q_t-1), and off-diagonal entries
```
m_ij - sum_t 1/q_t
```
where m_ij counts row agreements of two distinct trajectories.

If no projectivity matches five or more of the actual slice directions, then m_ij<=4. A nonparallel displacement is a rank-two matrix giving a projectivity, and a rank-one displacement between disjoint trajectories has constant direction at actual times; a direction occurs at most four times (the high directions are distinct and there are at most three low times in these profiles). Thus for the following profiles every off-diagonal entry is strictly negative. A positive semidefinite matrix with strictly negative off-diagonal entries has nullity at most one by the Perron argument in the preceding theorem. The rank bound would force T<=1+sum(q_t-1), contradicted by the following table:
| (e,H,R) | T | low q_t | sum 1/q_t | 1+sum(q_t-1) |
|---|---:|---|---|---:|
| (11,15,0) | 57 | 5,5 | 83/20 | 54 |
| (10,15,1) | 58 | 5,6 | 247/60 | 55 |
| (7,15,2) | 61 | 7,7 | 113/28 | 58 |
| (10,14,0) | 58 | 5,5,5 | 41/10 | 55 |

The low sizes follow from the preceding repetition-deficit bound (r=ceil((26-e)/8) for H>=11), the count of low slices and D=13-e. In particular at e7 both repeated directions cost three units, at e10,H15 the repeated direction costs two and the other one, and in the minimal-high e11,H15 and e10,H14 every low costs one.

## 2. A sharper class bound at ten to twelve unmatched highs

By the no-five-high-match theorem, any two distinct trajectory-parameter points, including centroids, agree in at most four high projection forms. If a candidate projectivity g matches m high directions, its determinant quadratic classes have size at most four, with at most one size-four class whenever the unmatched high forms span rank four (they do here). By the translation-shape argument, either at most four size-three classes, or a repeated AP3 centroid family taking at most two values at each unmatched high form plus at most two singleton non-AP shapes. With s unmatched high forms, a family of k centroids would yield at least s*(binom(floor(k/2),2)+binom(ceil(k/2),2)) agreeing pairs, but at most 4*binom(k,2). For s=11 this excludes five centroids, so at most four. For s=12 the parallelogram argument of the mixed coupling theorem excludes four, so at most three. For s=10 the prior binary-cube bound is six. Consequently:
```
s=10: T<=2K+10
s=11: T<=2K+8
s=12: T<=2K+7
```
where K counts determinant classes. This gives the necessary minimum K for each possible five-match pattern:
| profile | matched highs + low list sizes | unmatched highs | minimum K |
|---|---|---:|---:|
| e11 H15 | 4+5 | 11 | 25 |
| | 3+5+5 | 12 | 25 |
| e10 H15 | 4+5 | 11 | 25 |
| | 4+6 | 11 | 25 |
| | 3+5+6 | 12 | 26 |
| e7 H15 | 4+7 | 11 | 27 |
| | 3+7+7 | 12 | 27 |
| e10 H14 | 4+5 | 10 | 24 |
| | 3+5+5 | 11 | 25 |
| | 2+5+5+5 | 12 | 26 |

A projectivity matching at least five slices has at most four matching highs. If it matches more than five, select a pattern of exactly five matched times using all its matching highs. The number of unmatched highs used here is exactly H-m; no remaining high matches g in such a pattern.

## 3. General exact finite search

The [general C++ list grid enumerator](../sims/GeneralMixedFive10.cpp) and [Python pair-capacity CSP](../sims/GeneralMixedFive10.py) implement Section 2–4 of the mixed coupling theorem for these patterns. For four or three matched highs, normalize three high anchors to 0,1,infinity (four-symbol lists). The remaining two times have list sizes k1,k2. The marked time orbits have 11 representatives if only one time is low, 21 if both are low with equal list sizes. If the two low sizes differ, take both orders of each representative (42 choices, harmless duplication); this covers the ordered markings. In the two-high three-low case normalize two highs to 0,1 and one low to infinity. There are 21 triple-marked time representatives, and the anchor grid size is 4*4*5=80. Normalize the first anchor by affine transformations (11 reps) and the other anchors by translations (140 four-set reps or 364 five-set reps). The same surjective determinant-coordinate normalization is valid.

The C++ enumerator exhausts every grid and all first-fiber choices with at least the required K candidates. The second list can retain at most the sum of its largest k2 intersected fibers, so every grid admitting K or more candidates is printed. The Python checker enumerates all retained support intersections; optionally it removes a support contained in another enumerated support, safe because every pair-capacity bound is monotone under enlarging the support. All actual Q sets are contained in an enumerated support.

For each support, for each pair of unmatched times, use the same normalized difference D and exact capacity C(H) as in the mixed coupling theorem. A quick relaxation first uses 4 times the sum of the four largest histogram entries; if it allows a direction assignment, the checker recomputes all relevant exact capacities by enumerating the 140 translation representatives and choosing the best second four-set. This can only remove assignments. NumPy operations here use small exact integers: dot products <=768, histogram entries <=80, widened integer sums. There is no floating point feasibility test.

Select the required number s of unmatched high times from the 13 remaining projective times, excluding already matched high normals and requiring all unmatched high normals distinct. In an R=0 profile also exclude the matched low normals; when a matched low direction repeats at a high slice, conservatively allow *all* matched low normals among the unmatched high normals (a relaxation). The pair-capacity CSP is an exhaustive finite necessary-condition test. For a projectivity matching fewer than five lows+highs no such test is needed.

## 4. Completed e11 H15 theorem and partial other branches

The e11,H15,R0 profile is impossible. Its two possible patterns:
- 4+5, K>=25, T57, s=11: the previous five grids / 15 supports give zero feasible direction assignments (all 15*binom(13,11) selections tested).
- 3+5+5, K>=25, T57, s=12: all 21*215600=4,527,600 grids tested; 317 grids survive list size alone, giving 3307 supports (2329 size25, 721 size26, 168 size27, 71 size28, 13 size29, 5 size30); zero feasible assignments, all 3307*13 selections tested. The local exact Python implementation made 72910 DFS node visits. Together these exclude every projectivity matching five actual directions. Section 1 gives the contradiction.

Additional completed local exclusions, not yet full profile exclusions:
| profile | match pattern | grids surviving list stage | supports | feasible directions |
|---|---|---:|---:|---:|
| e10 H15 | 4+5 | 5 | 15 | 0 (monotonic from e11 T57, matched new low direction) |
| e10 H15 | 4+6 | 88 | 1178 | 0 |
| e7 H15 | 4+7 | 131 | 2547 | 0 |
| e10 H14 | 4+5, K>=24 | 23 | 87 | 0 |

For e10,H15,R1, the matched low direction in 4+5 is the nonrepeated one, so the e11 restriction remains valid. The 4+6 and 4+7 local checks allowed repeated matched low normals among the unmatched highs. Pending 3+5+6, 3+7+7, 3+5+5 (H14) and 2+5+5+5 computations are explicitly not used to conclude those full profiles.

Current necessary triples (after removing e11,H15,R0):
```
(4,8,0),(4,9,0),(5,9,0),(7,15,2),(8,12,0),(10,14,0),(10,15,1).
```
The all-planes-at-most-twelve alternative and other original frontiers remain open. No original count change.

## Reproduction

From the dossier directory:
```sh
g++ -std=c++17 -O3 -march=native -fopenmp sims/GeneralMixedFive10.cpp -o /tmp/gmix10
OMP_NUM_THREADS=4 /tmp/gmix10 4 5 25 0 > /tmp/g45.txt
python3 sims/GeneralMixedFive10.py /tmp/g45.txt 4 5 25 57 11 0 0
OMP_NUM_THREADS=4 /tmp/gmix10 5 5 25 0 > /tmp/g55.txt
python3 sims/GeneralMixedFive10.py /tmp/g55.txt 5 5 25 57 12 0 0
```
C++ arguments are k1,k2,minimum K,anchor5,optional half-open time-orbit range; Python arguments are grid file,k1,k2,minimum K,T,unmatched highs,allow-low-repeat,anchor5,optional --maximal. Use NumPy (integer arrays only). The script independently reconstructs all marked time orbits, asserts every printed grid has at least one valid support, and asserts zero feasible direction assignments. Shards cover disjoint time-orbit intervals; all required intervals must finish before claiming a full exclusion. The prior local code used equivalent full support enumeration and exact capacity without the quick relaxation. Not end-to-end Lean-formalized; independent review pending.
