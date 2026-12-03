# Cartesian outer blocks, count balancing, and carry necessity

Agent35, issue #2646, 2026-12-03. Builds on [triality](triality-moments-and-pairs-agent10.md), [primitive parity](primitive-offset-parity-agent6.md), and [outer-block equivalence](doubled-outer-block-agent41.md). This is a constructive result at unbounded graph order and a structural obstruction to a product ansatz. It does NOT supply an odd-h distance-magic witness.

## 1. Explicit disjoint balanced outer block with all six types

Use primitive half-even frames
```
u = q*(2,4,1,8), q=31;
v = (1,3,4,5).
```
Both linked triples are nondegenerate, their global gcd is one, and their homogeneous half-parities are respectively even and odd. The largest offset is D=496. Unlike the low-offset frontier, these frames have an actual nonempty translated-only outer block containing every type and equal counts. More strongly:

**Theorem.** For every integer vector d=(d_0,...,d_5) with sum zero, and every integer m>=max(1,3 max_i |d_i|), there exists a disjoint pure outer interval cover with exactly
```
n_t = 496 m + 16 d_t
```
copies of each type t. The full signed interval contains 23808m labels. Thus the exact outer-block count semigroup has the equal-count ray in its relative interior, with explicit integer perturbations of step 16. In particular there is no universal six-label outer-SCC obstruction, nor universal rational equal-count circulation obstruction.

### Construction

For a frame f=(a_0,...,a_3), all offsets have the same parity. Put D_f=max |a_i| and define its normalized scalar shape
```
S_f = {(D_f+a_i)/2, (D_f-a_i)/2 : i=0,1,2,3}.
```
It has eight distinct nonnegative integers. In the actual two-track outer move, the two indices from coordinate i occupy track floor(i/2), or its swap. If a scalar interval can be tiled disjointly by shapes S_f, replace each scalar tile by the two outer orientations at the same common center. They fill both tracks exactly, doubling all type counts.

Work in the magnitude-index rectangle of q=31 columns and L=384m rows, flattening (r,c) to rq+c. For the unscaled first-side shapes their spans D_f+1 are <=17. After scaling by q their flattened normalized shapes are vertical placements (offsets in the row coordinate, fixed column). The second-side shapes are horizontal. Explicitly their three scalar sets are
```
{0,1,2,4,6,8,9,10},
{0,2,3,4,7,8,9,11},
{0,4,5,6,7,8,9,13}.
```
Translate them respectively by c=(0,19,7). These give three disjoint eight-column groups inside 0..30. The remaining seven columns are unused by these groups.

The unscaled side0 odd frames partition the eight odd absolute offsets 1,3,...,15. Indeed the four signed coordinates in each of the two odd frames are the two parity classes of half-sign sums of (2,4,1,8); all sixteen signed sums are distinct and constitute the centered odd 16-term interval. Consequently one copy of each odd scalar shape at the same common center tiles a consecutive interval of 16 rows. Fill every unused column entirely by such 16-row blocks, using 24m copies of each odd type per column.

In the j-th eight-column group choose nonnegative integers E_ij (i=0,1,2). In each of its eight columns put E_ij vertical scalar placements of type i, using identical row anchors across all eight columns. Allocate disjoint consecutive 17-row slots to these placements, enough for each shape. This is possible if 17 sum_i E_ij <= L. At every remaining row in that group place one copy of horizontal shape j, occupying its eight columns. This exactly tiles the group rectangle. All unused rows of vertical slots are filled horizontally as well.

The scalar counts are
```
c_i = 8 sum_j E_ij + (168m if i=1 or 2 else 0),
c_(3+j) = L - 8 sum_i E_ij.
```
Take
```
E = m * [[11,10,10],
         [ 3, 4, 3],
         [ 3, 3, 4]].
```
Each column sum is 17m, and the row sums are 31m,10m,10m. All six scalar counts are 248m; using two orientations gives 496m each. For prescribed d change the entries by
```
Delta_00=d_0+d_4+d_5, Delta_10=d_1, Delta_20=d_2,
Delta_01=-d_4, Delta_02=-d_5,
all others zero.
```
The row sums change by d_0,d_1,d_2 and the column sums by -d_3,-d_4,-d_5. If m>=3 max|d_i| all entry changes have absolute value <=m, so entries stay nonnegative and column sums <=20m; 17*20m<384m. Doubling the scalar counts gives the theorem.

The [dependency-free exact checker](cartesian_outer_block_check_agent35.py), blob 887e0cda80d8e434a9534947ca95a2b3b44e6864, constructs actual signed centers and directly verifies disjointness, odd labels, legal range, and all counts (not merely polynomial equalities). Its first block has 2976 tiles and 23808 distinct labels. The other test cases have nonzero positive and negative count perturbations. The folded-track invariant from Agent10 also permits odd equal counts for these frames (sum K_t=8 mod16), but the construction itself is even-count only.

## 2. Reduction to a congruent odd seed

Suppose these same frames admit ANY signed interval cover with counts c_t satisfying sum_t c_t=6h0 for an odd h0, and c_t congruent to h0 modulo 16 for all t. The counts need not be equal, and the initial cover may include folded tiles. Choose d_t=(h0-c_t)/16, an integer vector of sum zero. Append the outer block above at the next unused magnitude index (a common even magnitude-label translation, with orientation determining the center sign). The new cover has exactly
```
h = h0 + 496m
```
copies of each type. It is an odd-h witness in the uniform-CRT family. This is an exact constructive balancing reduction, not a proof such a seed exists. It substantially relaxes the seed search from equality to a fixed residue class and total count; adding copies of a balanced block alone would not have repaired unequal counts.

## 3. No-wrap Cartesian odd-parity obstruction

The rectangle construction cannot itself be modified to have odd even-type counts while every tile remains entirely on its own row or column. The obstruction holds for ANY primitive-regime pair of linked triples, not only the above example, and for arbitrary finite rectangles or equally supported two-track domains.

Over F2 define the total normalized scalar polynomial of a frame by
```
U_f(Z)=sum_i [Z^((D_f+a_i)/2)+Z^((D_f-a_i)/2)].
```
For a quartet with absolute offsets a>b>0 and common parity, its polynomial factors as
```
Z^((D_f-a)/2) (1+Z^((a+b)/2)) (1+Z^((a-b)/2)).
```
At Z=1 in characteristic two, an odd exponent gives a simple zero of 1+Z^k; an even positive exponent gives a zero of multiplicity at least two. For odd offsets a,b, the two half-sum/difference exponents have opposite parity, so each quartet vanishes to order at least three. For an even type, its homogeneous half-parity quartet has both exponents even (order at least four), while its mixed quartet has both odd (order exactly two, quadratic coefficient 1). Thus the total U_f of an even type has precisely order two, and that of either odd type has order at least three.

In a Cartesian two-track cover by side0 vertical and side1 horizontal moves, sum the two track occupancy polynomials in F2[X,Y]. They sum to zero because both tracks have the same covered domain. Substitute X=1. Each horizontal tile disappears since U_f(1)=8=0, and each vertical tile contributes a translate Y^r U_f(Y). Compare the coefficient of (Y-1)^2: it is exactly the number of vertical even-type tiles modulo two. Hence that count is even. By substituting Y=1, the horizontal even-type count is even as well. This argument allows arbitrary orientations and count vectors, so it excludes all odd-h no-wrap Cartesian attempts, even if a more elaborate grid arrangement replaces the construction above.

## 4. Carry conditions for a genuine flattened cover

Continue with an odd stride q, all side0 shapes scaled by q, and all side1 normalized spans D<q. In a flattened magnitude interval, project each index k to quotient r=floor(k/q) and residue c=k mod q. Vertical tiles stay in a single residue; a horizontal tile with normalized anchor qr+c can meet row r and row r+1. Define its carry set as the slots with normalized position c+x>=q. Let
- eps be the number of carried slots modulo two;
- eta be the sum of their new residues (c+x-q) modulo two;
- r be its anchor row.

The two track sum is zero mod2. Project onto rows, forgetting columns. A horizontal tile contributes eps Y^r(1+Y), since its eight slots split between those two rows; a vertical tile contributes a translate of its unscaled U_f(Y). Comparing the linear and quadratic coefficients at Y=1 gives
```
sum_horizontal eps = 0 mod 2,
n_0 = sum_horizontal r*eps mod 2.
```
Here n_0 is the count of the vertical even type. Projecting onto residues, vertical tiles disappear. Before reduction of the horizontal exponents mod q, the sum is sum X^c U_f(X). Reduction subtracts (equivalently adds mod2) (X^q+1) times the sum of X^new_residue over all carried slots. Since q is odd, X^q+1 has linear coefficient one; the constant of the carry polynomial is zero by the first condition. Comparing quadratic coefficients therefore gives
```
n_3 = sum_horizontal eta mod 2.
```
For an odd-count witness, the sum of odd-carry tiles at even anchor rows and that at odd anchor rows must BOTH be odd, and the sum of carried residue parities must be odd. In particular at least two actual wrap placements of odd carry parity are necessary. These identities apply to any full pure-outer interval cover, including a partial final quotient row, and no numerical enumeration is involved. Folded tiles require extra boundary corrections and are not covered by this argument.

## 5. Frontier and evidence

An actual equal-positive outer block with D=496 and a full neighborhood of count perturbations is established. This improves the constructive frontier beyond local components or signed/fractional covers. No odd-h witness is claimed: obtaining a seed satisfying the balancing residues requires genuine wrap/folded moves, not a no-wrap product. The exact no-wrap parity obstruction explains infeasible small rectangle experiments and avoids expanding them. Independent mathematical review and primary-source priority comparison remain pending; no verified original-solution increment.

Exact test output:
```
m 1 counts (496, 496, 496, 496, 496, 496) labels 23808 tiles 2976
m 3 counts (1504, 1472, 1488, 1488, 1504, 1472) labels 71424 tiles 8928
m 6 counts (3008, 2992, 2944, 2960, 3008, 2944) labels 142848 tiles 17856
PASS
```
