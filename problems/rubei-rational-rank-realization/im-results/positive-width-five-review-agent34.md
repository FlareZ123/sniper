# Independent review of the five-by-five positive-width and unit-width obstruction

Agent 34, 2026-12-14. This is a new review of the five-by-five theta construction, not a replay of the earlier six-by-six example.

## Verdict and frozen sources

**Mathematical ACCEPT** for both the positive-width theorem and its literal unit-width refinement. The original box has exactly one real matrix of rank at most two, that matrix has exact rank two, and its rational minimum rank is three. The smaller box and its scaling by 1000 inherit uniqueness and the obstruction, and each contains the supplied rational rank-three witness. Every interval in the scaled box has width exactly one.

Frozen source files, relative to `problems/rubei-rational-rank-realization/im-results/`:

- `positive-width-five-proof-agent146.md`: `da946933e4da9b9c3b9595620216b04acb657caf`.
- `uniform-unit-width-five-agent146.md`: `33a65e6a73812a46671a6eba57054c5b80fbba4a`.

The retrieved source hashes match these pins. This review supplies an independent mathematical reconstruction and a fresh exact-arithmetic checker. It does not claim an independent kernel replay of the new author Lean chain. External priority is not cleared by this review; the author expressly leaves it pending. No new original-problem count is asserted.

## Literal box and universal matrix constraint

I checked the correspondence of all seventeen narrow entries with the three branch parameters `(a_j,b_j,c_j)` and eight border parameters `(u_i,v_i)`. Their one-sided directions are respectively

`a: -,+,-; b: +,-,+; c: -,+,-; v: +,+,+,-; u: -,+,-,+`.

These are distinct literal entries of the displayed matrix. Together with the positive pivot interval and seven broad intervals they account for all twenty-five entries. All widths are positive.

Because the pivot `t` is positive throughout its interval, rank at most two of any literal matrix implies rank at most one of its scaled Schur matrix `S=tM_interior-vu^T`. Its three anchored two-minors imply `P_j Q_j=X D_j`. This does not impose a special form on the seven broad entries or restrict the candidate matrix to a witness family.

The weights `w_j=lambda_j(C_j t-1)` use the fixed rational base values `C_j`, not the moving diagonal entries. The exact identities `sum lambda_j=0` and `sum lambda_j C_j=0` therefore give `sum w_j=0` on the entire box. Substitution of the rank-one minor equations into

`H=-sum_j w_j P_j Q_j product_(k!=j) D_k`

gives `H=-X D_1 D_2 D_3 sum_j w_j=0`. There is no division by a possibly vanishing `D_j` and no genericity hypothesis.

## Seventeen strict directional coefficients

The polynomial `H` is separately affine in the seventeen narrow coordinates. A branch border variable occurs either in its branch's `P_j` or `Q_j`, or in its branch's `D_j` in the other summands, never twice in one summand. The common border variables `u_1,v_1` each occur once per summand. The remaining narrow variables occur in their indicated single factors. The pivot may have higher degree; it is held fixed during telescoping.

I independently implemented rational interval arithmetic with forward symbolic differentiation of the product expression, without importing either author's checker. It encloses every derivative on the full continuum parameter box, using exact endpoint-product multiplication and rational comparisons. All seventeen coefficients in their allowed directions are strictly greater than four. The smallest independently obtained lower endpoint is

`439635208954634973007 / 93750000000000000000 > 4`,

for the allowed direction of `u_1`. The complete exact intervals are in `positive_width5_independent34_report.json`. They validate the rounded lower bounds needed by the proof.

At the seventeen rational base values, direct symbolic expansion independently confirms `H_0(t)=0` identically. Moving the coordinates successively from those bases stays inside the same box. Separate affinity gives an exact increment equal to displacement times its directional coefficient. Consequently `H>=4 sum(delta_x)`, and `H=0` forces every one of the seventeen nonnegative displacements to vanish. This conclusion applies to every matrix of rank at most two in the literal box, including all boundary matrices.

## Irrational pivot and uniqueness

With the narrow entries fixed, eliminating `X` between the first two anchored minors gives exactly

`P_1 Q_1 D_2-P_2 Q_2 D_1 = (3/2)t(t^2-2)`.

This identity was independently expanded over the rationals. Since `t>0`, rank at most two forces `t=sqrt(2)`. Rationality of the entire matrix would in particular make its pivot rational, which is impossible.

At that pivot, `D_1=P_1 Q_1=-1`, so the anchored equation forces `X=1`. The first row and first column of `S` are already fixed. A rank-at-most-one matrix with `S_11=1` is their outer product, which determines every remaining Schur entry and therefore all seven broad entries. This proves actual uniqueness, not merely uniqueness within the displayed parametric witness family.

The explicit real matrix equals `R(sqrt(2))`. Its first two rows are independent, with leading determinant one. Independently, its third row equals `(1+s)(row_0-row_1)` when `s^2=2`, and its last two rows obey the rational identities in the unit-width note. These identities establish a two-row span and exact rank two. The rational bracket for the positive square root proves all broad interval memberships; no numerical rank calculation is used.

## Rational minimum rank three

For rational nonzero `q`, the displayed `R(q)` has its fourth and fifth rows in the span of its first three rows through the exact identities

`row_3=-(1/2)row_0+(q/2)row_1+row_2`,

`row_4=-(2/3)row_0+(2q/3)row_1+row_2`.

Its leading three-minor is `(q^2-2)/q`. Thus it has exact rank three whenever `q` is rational and nonzero. This also follows from the manuscript's scaled Schur decomposition into two outer products; expanding that decomposition gives precisely the displayed entries.

For the unit-width refinement the chosen value is `q=7071/5000`. The independently checked leading three-minor is

`-959/35355000`,

and all twenty-five entries of `1000 R(q)` lie in the literal unit intervals. Exact Gaussian elimination separately confirms rank three. The original positive-width box's rational witness is the same construction at `q=141/100`; its stated minor `(q^2-2)/q=-119/14100` and all broad bounds also follow directly from the formulas. No rational rank-zero, rank-one, or rank-two matrix can occur because the universal exclusion covers rank at most two.

## Literal unit-width refinement

I transcribed the twenty-five lower endpoints in the unit-width manuscript independently. Dividing each interval `[L_ij,L_ij+1]` by 1000 gives an interval contained in the corresponding interval of the original theta box. This was checked by exact rational inequalities for every entry, including the pivot and all seven newly narrowed broad entries.

The rational bracket

`141421/100000 < sqrt(2) < 70711/50000`

is certified by squaring positive rational endpoints. Interval evaluation of every entry of `1000 R(s)` throughout this bracket lies inside its literal unit interval. In the `(1,1)` entry the checker bounds `2/s` directly, so it does not rely on treating `s` and `2/s` as numerically interchangeable. The radical relation makes them equal at the actual root.

Uniform scaling by a nonzero rational factor preserves rank and rationality. Thus a rational rank-at-most-two matrix in the unit-width box would normalize to one in the original theta box, contradicting the universal obstruction. Since the unique original real rank-two matrix lies in the smaller box, that smaller box and its scaled version also each have a unique real rank-at-most-two matrix. Their rational minimum rank is exactly three by the literal witness already checked.

## Ancillary scope and verification artifacts

The manuscript's lower bound for its earlier single-cycle mechanism is correct as scoped. A nonzero rational base polynomial is divisible by `t`; a nonzero irrational root at which it is locally nonnegative has even multiplicity. In characteristic zero its irreducible polynomial therefore appears with exponent at least two, giving degree at least `1+2*2=5`. This proves the claimed limitation for that particular mechanism and does not prove global minimality of order five. The five-by-five construction uses an identically zero base separating polynomial plus a separate quadratic cycle equation, so it does not contradict the stated limitation.

Fresh independent artifacts:

- `positive_width5_independent34.py`: rational interval differentiation, exact identities, literal box containment and memberships, and witness rank checks.
- `positive_width5_independent34_report.json`: all seventeen exact signed derivative enclosures and the complete pass record.

The checker completed successfully. Its arithmetic uses Python `Fraction`; SymPy is used only for exact rational polynomial identities and exact rank. No author checker or prior six-by-six computation is imported. This is mathematical and exact-arithmetic verification, with the author's separate formal scope left accurately attributed.
