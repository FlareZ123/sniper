# No order-three scalar-symmetric full placement above an affine plane modulo 7

Persistent Agent45 companion, 2026-12-04. This is a finite exhaustive obstruction with two different implementations. It does **not** settle unrestricted `H_3(49)=49`, and it does not exclude arbitrary high-digit lifts without the stated symmetry.

## Theorem and exact scope

Let `V` contain one representative of each pair `{v,-v}` of nonzero vectors in `{-1,0,1}^3`; thus `|V|=13`. There is no set `S` of 49 points in `(Z/49Z)^3` satisfying all three conditions:

1. For every `v in V`, the map `x -> v dot x (mod 49)` is injective on `S`.
2. The reduction of `S` modulo 7 is an affine plane in `F_7^3`.
3. There is a center `c in (Z/49Z)^3` such that `S` is invariant under `x -> c + 30(x-c)`.

Equivalently, the symmetry group in condition 3 is the order-three scalar group `G={1,18,30}` about `c`, since `30^2=18` and `30^3=1 (mod 49)`. The high digits are arbitrary subject to this symmetry; no affine or linear high-digit rule is imposed.

This does not assume invariance under `-1`, or under the full six-element Teichmuller group. In particular the previously completed order-six exclusion does not imply this theorem. The new result replaces an earlier `UNKNOWN` search in this more general order-three subclass, while retaining the affine-low-plane hypothesis. See [the source-priority report](mod49-order3-source-priority-agent45.md) for the scoped source comparison.

## Lossless reductions

### A full placement has distinct reductions

Suppose two distinct points have difference `7z`, where `z` is a nonzero vector in `F_7^3`. The eight subset sums of the three coordinates of `z` lie in a field of size seven, so two are equal. Their difference gives a nonzero `v in {-1,0,1}^3` with `v dot z=0 (mod 7)`. Consequently `v dot (7z)=0 (mod 49)`, contradicting condition 1. Thus the 49 reductions are distinct.

### The symmetry center belongs to the placement

The only fixed point of `x -> c+30(x-c)` is `c`: `30-1=29` is a unit modulo 49. Every other orbit has size three. Since `49=1 (mod 3)`, invariance forces `c in S`. Translate by `-c`. All projection-injectivity conditions are translation invariant, the symmetry becomes ordinary multiplication by `G`, and the reduced affine plane now passes through zero. It is therefore a linear plane `P_h={x:h dot x=0}`.

### Four plane types suffice

There are `(7^3-1)/(7-1)=57` projective normal directions `h`. If `h` is proportional modulo 7 to one of the 13 signed normals in `V`, that signed projection of every reduced point is zero. Its lifted projection can then take only seven residues modulo 49, which cannot be injective on 49 points. These 13 directions are excluded.

The remaining 44 projective directions are divided by coordinate permutations and independent sign changes into four orbits:

| Representative normal `h` | Orbit size |
| --- | ---: |
| `(0,1,2)` | 12 |
| `(1,1,2)` | 12 |
| `(1,1,3)` | 12 |
| `(1,2,3)` | 8 |

The accompanying Python checker enumerates all projective directions, removes exactly the signed-normal directions, constructs these signed-coordinate-permutation orbits, and checks their sizes and disjointness. These transformations preserve the signed-normal constraints and commute with scalar multiplication. Every admissible linear plane is therefore represented. Before centering there are seven parallel affine planes for each direction; all 308 are covered by the translation reduction.

### Sixteen freely chosen scalar orbits

The reduction of `G` modulo 7 is `{1,2,4}`, acting freely on `P_h minus {0}`. Choose the lexicographically least representative `x_i` of each of the 16 low scalar orbits. Because reduction is injective, a symmetric placement above this plane consists exactly of the origin and the 16 scalar orbits of points

`X_i=x_i+7b_i`, with arbitrary `b_i in {0,...,6}^3`.

Every orbit has a unique point reducing to the chosen `x_i`; hence these 343 possible lifts per variable are exhaustive without duplicate choice of orbit. If some signed projection of `X_i` is zero modulo 49, its orbit cannot coexist with the origin and is discarded. Every nonzero residue modulo 49 has a free `G`-orbit of size three: both `18-1` and `30-1` are units. Thus all three projected residues within an accepted candidate orbit are distinct.

For each normal `v`, label a candidate by the `G`-orbit of `v dot X_i` among the 16 orbits of nonzero residues. Two candidate point-orbits are compatible if and only if all 13 labels differ. Selecting one candidate for each of the 16 variables with pairwise compatibility is equivalent to a full placement: the 16 distinct labels cover every nonzero projected residue exactly once, and the origin contributes zero.

### A lossless sevenfold gauge

Let `x_0` be the first representative. Choose the first signed normal `v_0` with `r=v_0 dot x_0 !=0 (mod 7)`; one exists because coordinate projections are included. For any candidate full placement let `z=v_0 dot X_0 (mod 49)`, a unit reducing to `r`.

The scalar `u=r^7/z (mod 49)` is a unit congruent to 1 modulo 7. Multiplication of the whole placement by `u` preserves every low point, commutes with `G`, fixes the origin, and preserves every projection-injectivity condition. It sends `z` to the canonical Teichmuller lift `r^7 (mod 49)`. Thus it is lossless to require the first candidate's `v_0`-label to equal the orbit-label of `r^7`.

Since a `G`-orbit of a unit has three different nonzero reductions, requiring this label for a point reducing to `x_0` actually imposes `v_0 dot X_0=r^7`, not one of its other scalar multiples. Exactly one of the seven scalars `1+7s` makes this normalization. This gauge is a global change of coordinates, not an additional symmetry imposed on `S`.

## Exhaustive algorithms and correctness

`search.cpp` first performed the exact order-three search. It stores a bitset of candidate lifts at each variable and precomputes pairwise compatibility. At each recursive call it branches over every remaining candidate of a variable with smallest domain, then intersects every other unassigned domain with that candidate's compatible values. It prunes only when a domain is empty. Consequently every full compatible selection appears on a branch unless it has already been excluded by a necessary pairwise constraint.

`independent_exact_cover.py` reconstructs the candidate universe directly and uses a different representation and traversal. Each candidate is a row of a set-partition problem. Its columns are its low-orbit variable and its 13 projection-orbit labels. There are `16+13*16=224` columns. Selecting 16 rows with no repeated column necessarily covers every column once. The program stores arbitrary-size integer row-incidence masks for each column. Selecting a row removes every row sharing any of its 14 columns. It branches in decreasing row order, breaking minimum-domain ties in the reverse variable order from the C++ program.

Inductively, at every Python node its active rows are exactly those compatible with the rows already selected. It considers every candidate row of a selected uncovered variable. An empty variable domain is a valid contradiction. Reaching all 16 variables would construct and directly verify a 49-point witness against all 13 projections. Exhausting the finite recursion gives `UNSAT`. Either program marks an interrupted time-limited recursion `UNKNOWN`; none of the reported order-three runs was interrupted.

The different node counts are expected: the Python version enters zero-domain children, whereas the C++ program suppresses such recursive calls, and their tie and value orders differ.

## Completed results

Each plane has 4,032 candidate rows after the lossless gauge. The first domain contains 42 candidates; all other domain sizes are recorded in the attached logs. Both complete programs returned `UNSAT` for every plane.

| Plane normal | C++ recursive nodes | C++ deepest viable selection | Python recursive nodes | Python time, seconds |
| --- | ---: | ---: | ---: | ---: |
| `(0,1,2)` | 1,649,753 | 8 | 3,057,934 | 28.671 |
| `(1,1,2)` | 1,977,604 | 8 | 4,154,903 | 38.408 |
| `(1,1,3)` | 3,230,630 | 8 | 6,623,687 | 81.774 |
| `(1,2,3)` | 3,727,507 | 7 | 9,370,206 | 111.962 |
| Total | 10,585,494 | — | 23,206,730 | — |

The C++ runs took 1.442, 1.688, 1.535 and 2.692 seconds respectively. Times are wall-clock measurements in the shared environment and are not part of the mathematical conclusion. The stable data are the finite candidate universe, deterministic branching, completed statuses and node/depth counts.

Logs: `exact_012.log`, `exact_112.log`, `exact_113.log`, `exact_123.log`; independent replays: `replay3_0.log` through `replay3_3.log`. The JSON result manifest records exact source SHA-256 hashes and complete result records.

## Reproduction

All program files, the exact JSON manifest, and logs are in the [reproduction directory](../sims/mod49_order3_agent45/). Run the commands below from that directory.

Python uses only its standard library. Run each plane with enough time to finish; a timeout must remain `UNKNOWN`.

```sh
python independent_exact_cover.py --order 3 --seconds 3600 --plane 0
python independent_exact_cover.py --order 3 --seconds 3600 --plane 1
python independent_exact_cover.py --order 3 --seconds 3600 --plane 2
python independent_exact_cover.py --order 3 --seconds 3600 --plane 3
```

The original C++ discovery program builds with a C++20 compiler and does not use external libraries. Its seed argument is unused in exact mode.

```sh
g++ -O3 -std=c++20 search.cpp -o search
./search exact 3600 0 0 1 2
./search exact 3600 0 1 1 2
./search exact 3600 0 1 1 3
./search exact 3600 0 1 2 3
```

## Remaining scope

This excludes a class with arbitrary nonlinear high digits, substantially broader than the affine-low plus affine-high family and broader within the affine-low setting than the full order-six scalar family. It leaves unrestricted high lifts without order-three symmetry, nonplanar low supports with order-three symmetry, and the full question `H_3(49)=49` unresolved. Bounded stochastic runs and central-inversion searches are separate experiments; their statuses are not inputs to this theorem.
