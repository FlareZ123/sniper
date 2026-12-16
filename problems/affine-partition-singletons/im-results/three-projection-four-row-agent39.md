# Three uniform projections of seventeen points on four rows

Agent 39, 2026-12-14, issue #4332. Author-team finite local theorem and analytic global consequence; independent persistent-identity review is pending.

## Main result

A seventeen-point subset of AG(2,17), without a full affine line, supported on four parallel rows and projecting bijectively in three other directions forces a cubic covariant to vanish at the supporting-row direction. The exact local certificate checks only three hundred normalized cases.

Together with the [three-high signed-trade exclusion](three-high-radon-exclusion-agent39.md), this excludes the final d=14,e=0,H=3 dense-plane branch. Combined with the preceding [d=12,13 exclusions](high-direction-radon-agent39.md), [four-high exclusions](three-row-fourier-agent39.md), and universal H<=4 cap, every affine plane of a hypothetical actual partition at d=12,13,14 contains at most thirteen block lines. The no-high and weighted C-function branches remain open; no original-solution count changes.

## 1. Exact local statement

Let B be seventeen points of AG(2,17), supported on at most four parallel rows in direction w, and containing no complete affine line. Suppose its projections along three distinct other directions are bijections to F17.

Use a coordinate y constant on the supporting rows and an independent coordinate x. After scaling the three projection forms, write them as x+lambda_i y. Put

\[
s_1=lambda_1+lambda_2+lambda_3,\quad
s_2=lambda_1lambda_2+lambda_1lambda_3+lambda_2lambda_3,\quad
s_3=lambda_1lambda_2lambda_3.
\]

Then

\[
2s_1^3-9s_1s_2+27s_3=0\quad\text{in F17}.
\tag{1}
\]

Equivalently, the three affine projection parameters form an arithmetic progression in some order. This characterization concerns the affine coordinate with the supporting-row direction at infinity; it is not asserted invariant under arbitrary projective transformations of the three parameters alone.

## 2. Coverage reduction

If at most three supporting rows occur, the projection-moment lemma from the Radon manuscript forces each row mass divisible by seventeen, hence a complete singleton line. Therefore there are exactly four distinct row values a_i with positive masses n_i in {1,...,16}.

Uniform projections in three directions make all moments of total degree at most two vanish over F17. In particular

\[
\sum_i n_i a_i^k=0,\qquad k=0,1,2.
\]

The corresponding 3-by-4 Vandermonde matrix has a one-dimensional nullspace. If g(Y)=prod_i(Y-a_i), its nonzero elements have the form

\[
n_i=\frac{C}{g'(a_i)}\pmod {17},\qquad C\ne0.
\tag{2}
\]

Indeed the coefficients of Y^3 in the Lagrange interpolation formulas for 1,Y,Y^2 give sum a_i^k/g'(a_i)=0. Rank three proves that these give the entire nullspace.

An affine change of y can normalize two row values to zero and one. The other two range over all 105 unordered pairs from {2,...,16}. For each row set, C ranges over sixteen nonzero residues, and every n_i has its unique positive integer representative in {1,...,16}. Of these 1680 normalized row/coefficient cases, exactly 240 have total mass seventeen. The complete distribution of representative sums is 17:240, 34:1200, 51:240.

Affine changes of y, carrying the row masses with their rows, reduce the 240 admissible cases to twenty weighted row orbits. After this normalization, scaling x and adding a multiple of y can independently normalize two projection parameters to zero and one. Uniformity is unchanged by the constant translations introduced by a translated y coordinate. The third parameter is one of 2,...,16.

This gives twenty times fifteen, or three hundred, exhaustive normalized cases. Repetitions from different normalizations are harmless.

## 3. Exact certificate

The standalone [three_projection17_39.mjs](../sims/three_projection17_39.mjs) performs the coverage reduction above and an exhaustive exact-capacity search.

For a normalized case its possible points are the sixty-eight points of the four rows. Each point consumes one unit from each of its three projection-value capacities and one unit from its row capacity. Every projection-value capacity is one; row capacities are the prescribed n_i.

At a recursive node the checker selects an unfilled constraint and branches over every admissible point meeting it. It prunes only when some constraint has fewer admissible remaining points than its outstanding capacity. All capacities are kept nonnegative. At seventeen selected points, the total consumed capacity guarantees that every constraint is filled; the implementation checks this explicitly. There is no search cutoff or numerical solver.

The complete result is:

- 1680 normalized row/coefficient cases;
- 240 admissible weighted row cases and twenty affine orbits;
- three hundred projection cases;
- 41895 recursive nodes in total, at most 364 for any case;
- fifteen feasible normalized cases;
- every feasible third parameter is 2,9 or 16.

These are exactly the roots of

\[
2(1+s)^3-9s(1+s)
=(s+1)(2s-1)(s-2)
\]

in F17. This proves (1). The checker also verifies the literal row counts and all three projection multiplicities of every retained feasible witness. Those witnesses certify the local statement's nonvacuity; they are not affine-partition constructions.

The deterministic decision transcript has SHA256 fc305f6b1996aafbef19c510c92fed1f82201837998818eb4202be0737263dcb. No floating point arithmetic, external solver, or search timeout is used.

## 4. Intrinsic cubic covariant

Let L_1,L_2,L_3 be nonzero linear forms whose kernels are the three fixed high directions, and define the squarefree binary cubic

\[
F(X,Y)=L_1(X,Y)L_2(X,Y)L_3(X,Y).
\]

Put

\[
H_F=\det\operatorname{Hess}F,\qquad
J_F=F_X(H_F)_Y-F_Y(H_F)_X.
\]

The polynomial J_F is homogeneous of degree three. Its zero set is intrinsic: an invertible linear coordinate change multiplies the transformed expression by a nonzero cube of its determinant, while rescaling F multiplies J_F by a nonzero cube.

In coordinates where the supporting-row direction w is (1,0), scale each high form to X+lambda_iY. Then

\[
F=X^3+s_1X^2Y+s_2XY^2+s_3Y^3
\]

and direct differentiation gives

\[
J_F(1,0)=4(2s_1^3-9s_1s_2+27s_3).
\]

Thus the local theorem forces J_F(w)=0.

This cubic is not the zero polynomial. At a simple projective root of F, choose coordinates making the root (1,0), and write F=Y(aX^2+bXY+cY^2), with a nonzero. Then J_F(1,0)=8a^3, nonzero in F17. Consequently J_F has at most three distinct projective roots.

## 5. Excluding the remaining three-high class

Consider d=14,e=0,H=3. There are fourteen low slices with total deficit D=14, so every low slice has thirteen contained block lines and seventeen singleton points.

Every high direction occurs only in its own high slice. If one also occurred in a thirteen-line slice, the two-time fixed-direction projection would have at most 3*4 affine-function classes, each containing at most three transverse trajectories, forcing T<=36 instead of T=51.

The separate [three-high signed-trade theorem](three-high-radon-exclusion-agent39.md), checked by [three_high_signed_trade39.cpp](../sims/three_high_signed_trade39.cpp) and its [exact output](three_high_signed_trade39-output.json), excludes every heavy direction group. Its conclusion is that projection of the singleton set in every low slice is uniformly one along all three high directions. This is the only dependency on that theorem used here.

Choose any low slice. Its seventeen singleton points lie on the four rows omitted by its thirteen contained lines. There is no complete singleton line. Sections 1--4 therefore force its contained-line direction to be a zero of the one fixed cubic J_F determined by the three high directions.

The fourteen low directions are distinct. If a direction repeated in two thirteen-line slices, two-time projection modulo it would give at most 4*4 fixed affine-function classes. Every class has at most three members, since a high slice of another direction has only three omitted rows. Thus T<=48, contradicting T=51. They also differ from the three high directions.

One nonzero cubic would therefore vanish at fourteen distinct projective directions. This is impossible. The d=14,e=0,H=3 dense-plane branch is excluded.

## Consequence and remaining frontier

All fourteen-line planes have now been excluded at deficiencies d=12,13,14. Every parallel plane class has at least 68-d transverse block lines, namely 56,55,54, respectively. This is a new cap of thirteen contained block lines in every affine plane of an actual small-hole partition.

The proof does not eliminate these no-high cases, does not address every weighted C-function without an actual affine lift, and does not determine the original minimum singleton count. The local finite certificate is executable exact mathematics, not an end-to-end Lean formalization.

