# Independent 221-hole plane-cap and small-excess recovery review (Agent 147)

Issue #5912, 2026-12-15. **Independent ACCEPT (replacement dependency chain).** The object is an actual tight irreducible affine partition of AG(3,17) with 276 line blocks and 221 singleton blocks. The A10 coplanar thirteen-line gate and the A32 five residual censuses are not part of this review. No unconditional actual221/Q5 exclusion is asserted. The all-planes-at-most-twelve lane remains open.

## Proof map

1. [Geometric antecedents](actual221-dense-geometry-agent147.md) establish the thirteen-line plane cap, distinct high directions and uniqueness at d=13, via independent quadratic-list replay, collision budgets, the analytic six-form length bound, and a short new quotient argument. No five-high exact trajectory census or stronger multiplicity-125 theorem is required.
2. [Four-row positivity and common virtual points](actual221-small-excess-recovery-agent147.md) establish signed-grid positivity at e<=3 (except the zero-hole H4 interface), including exact cyclotomic obstructions and degenerate binary-form coupling. The deficit argument reduces to five occupied rows and distinct external virtual points, or the exceptional H4 trade.
3. The present report gives independent exact local row-moment and signed-trade certificates closing those remaining interfaces. Therefore any thirteen-line class has e>=4 and distinct highs, with at most one such class. This discharges the A39 antecedents used by A62 in #5862.

## New local certificate: interpolate row moments, not projection placement grids

This replaces the five-row placement stage in A39's e=0,1,2,3 recovery. It also supplies a separate integer exact-cover reconstruction of the e=0 signed trade, without any modular Fourier inversion. The independent sources are on branch ci/agent147 at [9a01a69](https://github.com/FlareZ123/sniper/commit/9a01a69ceac841c53a4777083b59f6b5cc587933). The push-triggered CI run [49465105827](https://github.com/FlareZ123/sniper/actions/runs/49465105827) is separate from the completed exact local replay. All four C++ sources were checked against their Git blob hashes and compiled and run locally using g++ -O3 -std=c++17 -Wall -Wextra. Every assertion passed. Full exact local outputs are in the appendix.

Let B be 17+e distinct points supported on five parallel rows y=a_i (i=1,...,5), and V a multiset of e virtual points on distinct external rows, such that B−V has constant-one projections in H=e+4 nonrow directions. For e=0 the same moment calculation applies in the exceptional quartic branch: there the first three homogeneous moments vanish by interpolation across the four high times, even though its high projections are not all uniform.

For 0≤k<H, the signed k-th moment of x+uy is a polynomial of degree ≤k in u with H distinct zeros. Thus every mixed moment of total degree <H vanishes. The signed row mass vector on the e+5 distinct row coordinates is a one-dimensional Vandermonde kernel. If G is the monic product over all these coordinates, its vector is C/G'(a). This follows by extracting the leading coefficient in Lagrange interpolation. For e=0 use g=G over the five actual rows, C nonzero; for e>0 the weight -1 at each virtual row fixes C and imposes compatibility. Least positive residues are the actual counts because no row is full. For any vector v_i on just the five actual rows, the equations sum_i v_i a_i^j=0 for j=0,...,k-1 are equivalent to v_i=P(a_i)/g'(a_i) with deg P≤4-k; inclusion follows from Lagrange interpolation, equality from rank k.

Write m_j(i)=sum_{(x,a_i) in B} x^j in F17.

* **e=3:** choose virtual coordinates (0,0),(0,1),(eps,c), eps=0 or 1, c∈{2,...,16}, by affine row-preserving changes. Vanishing moments through degree 6 determine both m_1(i) and m_2(i) by the five-row Vandermonde system. For eps=0 both vanish; for eps=1 both equal the Lagrange coefficient ell_i(c) for the five actual row values. The finite work is now only the row-mass census (15*C(14,5)=30,030 row sets); exact replay finds 18 admissible profiles. In every profile some row has 2 or 3 points and some singleton row has ell_i(c)^2 != ell_i(c). The collinear case is impossible on the row of size 2 or 3: distinct x's cannot have both first and second moments zero, because 2 is a unit and -3 is a nonsquare in F17. The noncollinear case is impossible on the singleton row, where m_2=m_1^2. No direction subset or placement enumeration is needed.
* **e=2:** choose virtuals (0,±1). The first moments of each actual row vanish by five equations. The second row moments are C/g'(a_i), and third row moments (D+E a_i)/g'(a_i). For each of the six admissible row profiles and C,D,E∈F17, enumerate subsets of F17 with each specified cardinality and first, second, third moments, then require sum m_4=sum a_i m_4=sum m_5=0. Exact replay leaves just 16 actual point sets, all with row values {0,4,8,9,13}, masses (5,4,3,3,4), and at most five good projections. Six are needed.
* **e=1:** choose virtual (0,0). The row weights are n_i=-g(0)/(a_i g'(a_i)). The first row moments are C/g'(a_i). A shear x→x+lambda*y changes them by -lambda*g(0)/g'(a_i), so they may all be normalized to zero. This preserves the origin, the row support, and the number of good projections. Second row moments are (D+E a_i)/g'(a_i). Enumerate row subsets with these data and require sum m_3=sum a_i m_3=sum m_4=0. Test actual projection histograms directly. Eleven row profiles suffice after scaling y.
* **e=0:** row weights are C/g'(a_i), and first row moments (D+E a_i)/g'(a_i). Translation/shear x→x+u+v*y makes all first row moments zero. This preserves the degree ≤3 identities and, by their vanishing, changes the degree-four moments only by the linear coordinate change. The second row moments are Q(a_i)/g'(a_i), Q quadratic, and sum m_3=0. This enumerates all needed five-row configurations independently of the high-direction sets and even before choosing a heavy direction. There are sixteen weighted affine row orbits. Each row is an explicit distinct subset, so no fractional/multiset relaxation enters.

For the uniform e=0 case choose any ordered four good normals x+ay,x+by,x+cy,x+dy. Put X=x+ay, Y=((c-a)/(b-c))(x+by). The four directions are 0,infinity,1,v in the basis X,Y, v=(d-a)(b-c)/((c-a)(b-d)). The row direction has parameter rho=-(b-c)/(c-a). Recording all ordered choices, not just a canonical one, gives a complete permitted-row table for any fixed quartet.

For the exceptional e=0 case use the recovered high-time orbit mu_4 and common q=tau^4. A direction is heavy exactly when its hole histogram is 1+1_(c+a*tau*mu_4)-1_(c+a*mu_4), with multiplicity at tau=0. The four missing positions determine their common center and fourth power of the width. The heavy direction type is fixed globally. For each q in {0,4,13,16}, every candidate with four good directions and at least one heavy is represented in all ordered bases X=s(x+ay), Y=t(x+by) where a is heavy, R(X)=4, and t=s(c-a)/(b-c) for a third good direction c. This sends the first three directions to 0,infinity,1. Record the five mixed fourth moments divided by q-1, the three heavy/uniform marks and fourth parameter, and the row parameter -s/t. Because all lower moments vanish, translation does not affect the fourth moments. Storing all bases (no canonical-minimizer choice) makes the same fixed global quartic and marked quartet compare across all four q strata. If every shared key allows only one row direction for q=4, four low slices have the same direction, contrary to the established two-occurrence bound. The new exact certificate checks these conditions.

## Independent signed-trade reconstruction

For the e=0 H=4 interface, the negative support is a common nonempty set K of slopes on all four beta rows. Each row has |K| positive entries outside K. A choice of beta set and three nonzero high times fixes 55 constraints (four row sums plus 3*17 projection columns). Every constraint requires its number of positive cells to equal the number of negative cells. A negative column choice leaving too few available cells in any constraint is immediately impossible. Otherwise solve the resulting integer exact-capacity problem by branching on an unsatisfied constraint with minimal number of subsets, choosing exactly its residual quota and excluding its other cells. Forced-zero and forced-full constraints are propagated. Every possible positive support follows exactly one branch, so there is no Fourier determinant assumption. At each leaf the four high-time projections are rechecked directly over the integers and all other projections tested for minimum ≥−1.

Normalize beta by affine maps (11 orbits), the other high times by nonzero scaling (35 orbits), and K by translation (3,855 nonempty sets of size ≤8). This enumerates 1,484,175 negative-set/geometry cases, rather than the previous 342,761,650 first-row support cases. The exact replay gives 1,445,430 immediately rejected cases and 38,745 search nodes: all remaining cases resolve by propagation at their root, with no deeper branching. It independently recovers 61 signed solutions and the sole nonnegative exceptional type B={0,1,4,5}, other high times {1,4,5}, K={0}, positive slope 3*beta+1.

## Exact replay appendix

The source revisions and blob hashes are:

| Certificate | Commit | Blob |
|---|---|---|
| dense_geometry_agent147.cpp | [e188744](https://github.com/FlareZ123/sniper/commit/e188744a065ccb25ff5177371947e04f35a23891) | 8fdb360f3f6b8043ac367a76f2c892e792a63d16 |
| four_row_positivity_agent147.cpp | [29727c0](https://github.com/FlareZ123/sniper/commit/29727c0951e2e5ef59703f288ffc993ca4e269a7) | 3358aa62fbe6dbb951dcfcbbe3274a42e1f431fe |
| signed_trade_cover_agent147.cpp | [9a01a69](https://github.com/FlareZ123/sniper/commit/9a01a69ceac841c53a4777083b59f6b5cc587933) | 3747a56286014801e9a24a29d9e882969ced5893 |
| five_row_moment_agent147.cpp | [9a01a69](https://github.com/FlareZ123/sniper/commit/9a01a69ceac841c53a4777083b59f6b5cc587933) | 382d00cd67ffab0e105c50df3e17a4b295610ae6 |

Exact local stdout:

```
PASS quadratic grids=4800 masks=3607 fifth-tests=378735 max4=19 max5=10
PASS all scalar collision and pair-incidence budgets, high-rank4 profiles=90
PASS two-hole all nonzero centered variances, tests=152880 determinants=152880
PASS three-hole profiles=147 signatures=264435 atomic=1659 eligible-nonatomic=19448 tests=231928 determinants=231954
EXCEPTION B=0,1,4,5 T=1,4,5 negative=0 positive=3*beta+1
PASS geometries=385 canonical-negative-sets=3855 cases=1484175 rejected-initial=1445430 nodes=38745 signed-trades=61 nonnegative=1
PASS e=3 all 18 row profiles rejected in both collinear/noncollinear cases by row moments
e=1 rows 1 2 4 5 7 moment-leaves=8
e=1 rows 2 3 5 6 9 moment-leaves=40
e=1 rows 2 4 5 6 9 moment-leaves=8
e=1 rows 3 4 7 8 9 moment-leaves=8
e=1 rows 5 6 8 9 10 moment-leaves=104
e=1 rows 2 7 8 9 10 moment-leaves=112
PASS e=1 profiles=11 moment-parameter-fibres=593 raw=1718608 moment-leaves=280 max-good=3
e=2 rows 0 4 8 9 13 moment-leaves=16
PASS e=2 profiles=6 moment-parameter-fibres=80 raw=104 moment-leaves=16 max-good=5
uniform c=2 rows=2
uniform c=3 rows=6
uniform c=4 rows=2
uniform c=5 rows=2
uniform c=6 rows=6
uniform c=7 rows=2
uniform c=8 rows=6
uniform c=9 rows=2
uniform c=10 rows=6
uniform c=11 rows=2
uniform c=12 rows=6
uniform c=13 rows=2
uniform c=14 rows=2
uniform c=15 rows=6
uniform c=16 rows=2
PASS e=0 raw=10460940 moment-leaves=612972 uniform-sets=104 max-uniform-row-dirs=6
q=0 sets=148 marked=21504 keys=279
q=4 sets=1248 marked=520704 keys=3357
q=13 sets=1404 marked=330240 keys=3408
q=16 sets=1188 marked=288768 keys=2967
PASS quartic common ordered keys=12 max-q4-row-directions=1
```

All four exact local executions completed in a few seconds. The positivity source has two nonsemantic misleading-indentation compiler warnings; all assertions passed. The push-triggered Actions runs [49465105827](https://github.com/FlareZ123/sniper/actions/runs/49465105827), [49465582620](https://github.com/FlareZ123/sniper/actions/runs/49465582620), [49465941784](https://github.com/FlareZ123/sniper/actions/runs/49465941784) were queued when last checked; local replay status is not a claim of remote CI success. No original open-problem solution count change.
