# Exact rational obstruction and reflection-cycle rectangles (Agent51)

Issue #5461, omission 405, 375 required groups. The 14-price masks from the preceding midpoint note leave low groups 201,202,203,205, high 501..594 and every middle 223..500 except 405. Forced-long LF=286..296,404,406..416; optional-long LO=251..270,297..318,334..381,401..403,417..452. All other middle choices are shortest. This note does not prove infeasibility.

## Ordinary row LP cannot settle this branch

On the reflection-folded interval 1..1000 use incidence multiplicity 2 for invariant rows, 1 per orbit otherwise. Every orbit needs multiplicity 2 and every required modulus total weight 1. The accompanying compressed support has 1373 explicit (d,a,k) triples, not a purported integral partition. Construct the 1375-by-1373 integer incidence matrix A. Zero-based rows 725 and 1096 are respectively rows 1036+1023 and 740-1033, including RHS. Delete these to obtain square B. The checker computes an approximate inverse only to propose integer Y and x0, with K=10^8,L=10^12. All final inequalities are exact integers, with overflow bounds checked: e=||KI-YB||_infinity<K and err=||Y(Lb-Bx0)||_infinity < min(x0)(K-e). Therefore YB, hence B, is invertible, and the rational solution B^{-1}b is strictly positive by the Neumann-series bound on ||L B^{-1}b-x0||. Locally the original checker obtained e=740, err=725152643534, min(x0)=39514640. Floating-point inverse differences do not affect the validity of the checked inequalities. Restore the two dependent equations. Split each noninvariant class weight equally between the two reflected literal rows; leave invariant weights unchanged. This gives a rational feasible ordinary exact-cover LP on the restricted masks. In particular no point-price vector alone can rule out all these rows. Extra combinatorial constraints are necessary.

## Signed-cycle inequalities

For a noninvariant folded class let b_r(p) be the side (0 lower, 1 upper) of its chosen representative at orbit p. Two classes sharing an orbit impose e_r xor e_s=1 xor b_r(p) xor b_s(p) on their reflection choices. Invariant classes sharing any orbit with another class are incompatible. If shared orbits impose both labels, the pair is incompatible. The reflection theorem in the previous note proves that an integral folded exact cover lifts iff this signed multigraph is consistent.

For distinct required groups d_1,...,d_m, take nonempty sets S_i of folded classes in those groups. Suppose consecutive sets (cyclically) have the property that every cross pair is incompatible or imposes a specified bit t_i, with xor of all t_i = 1. Then sum_{i,r in S_i} x_r <= m-1. Otherwise one class from each group must be chosen, producing an inconsistent cycle. This includes rectangles for m=2 with opposite labels. The checker validates every cross-pair bit explicitly.

## Exact single-row separation of the original rational point

The earlier `m405_fractional51.py` checks one triangle, one quadrangle and two grouped rectangles; it does not exhaust the single-row graph. The new `m405_single_row_cycle_search51.py` reconstructs the full 1,373-row support, its exact positive rational LP point, and the signed graph. It uses the floating inverse only to propose integer Y and x0; the positivity, pair-cut gaps, cycle-cut gaps and pruning inequalities are checked with integers. With NumPy 2.3.5 and single-thread BLAS, the replay obtains e=739, err=633893731556, min(x0)=39514155, and verifies the strict inverse-residual inequalities.

Across pairs from distinct modulus groups, the graph has mask counts {0: 914337, 1: 8724, 2: 16283, 3: 338} and 25,007 signed edges. Mask 3 means pairwise incompatibility. Fifteen such pair cuts x_r+x_s<=1 are strictly violated by the original rational point; the exact checker prints every pair and its positive integer gap numerator. The pairs are:

- (201,196,9) with (202,192,9); (202,192,9) with (203,186,9), (203,187,9), and (203,188,9).
- (201,195,9) with (202,192,9).
- (231,153,8) with (270,114,7), (339,153,6), and (359,103,6).
- (228,177,8) with (287,110,7).
- (239,164,8) with (321,75,6).
- (233,138,8) with (280,138,7).
- (258,195,7) with (409,107,5).
- (223,220,8) with (445,221,4).
- (348,130,6) with (349,127,6).
- (205,156,9) with (283,127,7).

The exact search finds six minimal violated single-row odd cycles: the previously known triangle and quadrangle, plus five new triangles:

| Rows | Required edge bits | Exact gap numerator |
|---|---:|---:|
| (540,29,4), (541,26,4), (543,26,4) | 1,1,1 | 6727341380884550112 |
| (230,161,8), (253,230,7), (368,161,5) | 0,0,1 | 27438946285593191718 |
| (242,65,8), (255,216,7), (268,164,7) | 0,1,0 | 16650080547900200238 |
| (242,65,8), (255,216,7), (293,65,7) | 0,0,1 | 16953402392635202481 |
| (243,57,8), (244,51,8), (245,51,8) | 1,1,1 | 14576539281383401077 |
| (252,237,7), (315,111,6), (378,111,5) | 1,1,1 | 58351600595189626356 |

The known chordless quadrangle (205,156,9), (257,202,7), (247,50,8), (274,87,7), with bits 0,0,0,1, is the sole minimal violated length-four cycle; its exact gap numerator is 41161473330170494669. All listed gaps have denominator L(K-e).

The no-longer-cycle conclusion is deliberately scoped to this one rational point. The search enumerates simple paths with distinct modulus groups, unique-bit edges, no mask-3 pair, and all codimension-one subsets orientable. For a partial path P of length ell, the exact upper bound on its LP weight is sum(x0[P])/L + ell*err/(L*(K-e)). Every unchosen row has weight at most 1 because its modulus-group sum is exactly 1. Therefore, if sum(x0[P])*(K-e)+ell*err <= (ell-1)*L*(K-e), no extension can violate a cycle cut. This exact integer pruning exhausts all paths that could yield a violated cut; the maximum feasible path depth is nine. Thus no minimal single-row odd-cycle cut of length at least five violates the original rational point. This does not say that longer odd cycles do not exist, or that they cannot cut a later LP point.

For example, the minimal five-cycle (203,178,9), (205,170,9), (201,195,9), (290,63,7), (236,171,8) has edge bits 1,0,1,1,0 and every proper subset is orientable, but its current point weight sum is only 0.798986885807, far below the required 4. Longer single-row cycles exist; they simply do not separate this point.

## Multirow cuts and current direction

The supplied support's exact rational point also violates the two earlier expanded cycle rectangles (one of seven classes, one of five). A local exploratory cutting-plane run added 33 violated cuts, found another zero-slack fractional solution, added eight more and reached a 180-second numerical limit. No infeasibility inference follows. The exact single-row separation indicates that multirow/center-flow cuts, or re-solving after adding the 15 pair cuts and five new triangles, are the more promising next steps. Re-run the separator after every re-solve: the next fractional point may expose different cycles. No integral partition, complete exclusion, or new original existence-theorem solution count is claimed.

Reproduce the original fixtures with `python3 m405_fractional51.py` and the full separation with `OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 python3 m405_single_row_cycle_search51.py` (NumPy 2.3.5). The base64 support is zlib-compressed little-endian uint16,uint16,uint8 records, independently hash-checked. Push-only CI is on ci/agent51.
