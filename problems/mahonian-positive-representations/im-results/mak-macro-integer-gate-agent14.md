# Integer-conditioned ellipsoid and sharper macro exclusion (Agent 14)

Author-level theorem for the full 34-dimensional narrow simultaneous MAK correction class, directed issue #4169. Not a complete classification or a resolution of unrestricted Q32/Q33. All-order Mahonian inputs satisfy the hypotheses below; only necessary tests are used.

## Theorem

Use the exact integral mean-zero coordinates x in Z^32, six second-moment equations E_i(x)=x^T Q_i x+2 B_i^T x=0, and rank-15 Gram matrix G of [Agent 7's macro bound](mak-macro-bound-agent7.md), with q=x^T G x=1440 lim E[H_n^2]/n^2. Under those six equations, the 108 nonnegative homogeneous slope forms with at least one zero in each of the two groups of 54, and the exact Mahonian histograms at n=4 and 5, one has

**q <= 2040.**

The previously known divisibility q in 24 Z is used. This removes six additional shells from the prior q<=2184 bound. Independently, every solution lies in an explicit projected 15-dimensional ellipsoid with volume less than 1/2500 of the old radial q<=2184 ellipsoid. This is a geometric-volume comparison, not a count of lattice points.

## 1. Continuous quadratic certificate

Let D=10^6 and ell=(90778,-34165,318192,-236333,311022,859627). Set P=sum_i ell_i Q_i-DG, c=sum_i ell_i B_i, h=P^{-1}c, C=c^T h/D. Exact LDL decomposition certifies P positive definite. The six equations imply

q=C-(x+h)^T P(x+h)/D.

For affine forms s+Rx=0 consisting of one lower and one upper active slope, write K=D R P^{-1} R^T and v=s-Rh. Completing the square on the affine slice gives q<=C-v^T K^{-1}v. All 2916 two-by-two K matrices are positive definite. The exact rational maximum is strictly less than 2136 (decimal display 2135.865554927105). Only 74 pairs have bound at least 2064.

## 2. Exact integer-slice exclusion

For q>=2064, every such x belongs to the ellipsoid centered at -h with covariance matrix V=D P^{-1} and squared radius C-2064. Here covariance is purely a geometric matrix: the ellipsoid with parameters (A,b,c,d) means

x=b/d+Tz, T T^T=A/d, ||z||^2<=c/d,

where A is symmetric positive semidefinite, c>=0, d>0, and all four parameters are integral. The original matrix is positive definite; slices can be singular. Clearing a common rational denominator gives the root state.

For an integral affine row g(x)=s+r^T x, put v=r^T A r, m=sd+r^T b. Every feasible integer k=g(x) obeys

(kd-m)^2 <= cv,

by Cauchy-Schwarz. Thus with z=floor(sqrt(cv)) its exact possible range is [-floor((z-m)/d), floor((m+z)/d)]. Intersect with the literal score ranges [0,6] on S4, [0,10] on S5, and nonnegativity on the 108 slope rows. If v=0 the row is fixed. Include the 32 coordinate rows, which are integral by the prior integral basis theorem.

Conditioning on a value k, let a=Ar, w=kd-m. If v=0, the slice is either unchanged or empty. Otherwise decompose the z-vector into its component along T^T r and its orthogonal complement. Its squared budget loses w^2/(dv). The new center shifts by a w/(dv), and the residual covariance is A/d-aa^T/(dv). Equivalently the next exact state is

A'=vA-aa^T, b'=vb+aw, c'=vc-w^2, d'=vd.

A negative c' is impossible. Dividing by a positive common gcd preserves the state. Each positive-variance slice reduces the rank by one, so after the two initial active slopes at most 30 splits remain on a path. Every branch visits every integer in its exact interval.

The histogram gives further exact necessary inequalities: if the sorted target at index j (zero based, total length N) is t, at least j+1 scores must be <=t and at least N-j scores must be >=t. Thus N-j lower bounds strictly above t or j+1 upper bounds strictly below t contradict the target. Each such prune counts actual distinct literal permutation rows with exact bounds, not distinct affine forms. Floating point only suggests which row or histogram inequality to test; no discard or branch endpoint relies on it. If all rows have zero variance, the included coordinate rows determine x exactly and the checker tests the original equations, norm and histograms.

The [exact checker](../sims/mak_macro_integer_gate14.py) reconstructs the original moment matrices and slope rows, then excludes all 74 pairs at threshold 2064. Local reproduction: 11,729 recursive nodes, 101,768 exact interval checks, 3,044 verified histogram prunes, 997 empty-interval prunes, zero rank-zero survivors/leaves, maximum depth 30. Counts can vary with heuristic ordering. The proof uses all 2916 slope pairs, never only those tried by an optimizer. Hence q<2064 and divisibility gives q<=2040.

## 3. Macro-direction gate

The second certificate uses ell=(297976,137435,1420662,-1088411,1968299,1000000) and P=sum ell_i Q_i, c=sum ell_i B_i. Exact positive definiteness gives (x+h)^T P(x+h)=C with h=P^{-1}c and C=c^T h. Let R be the first 15 rows of the RREF of G, with pivot indices J. R is integral and has an identity submatrix on J, so y=Rx in Z^15 is a primitive macro coordinate, G=R^T G[J,J]R. Set m=-Rh and V=R P^{-1}R^T. Projection by linear least squares gives the explicit necessary gate (y-m)^T V^{-1}(y-m)<=C. Its volume ratio squared to the old radial ellipsoid is C^15 det(V) det(G[J,J])/2184^15. The [exact projection certificate](../sims/mak_macro_projection14.py) proves this is less than 1/2500^2. The projected gate is suitable for the existing lattice enumerator; the surviving integer direction count is not yet enumerated.

## 4. Formalization and evidence scope

[Lean integer arithmetic](../sims/MakEllipsoid14.lean) checks the exact two-sided integer interval rule from the squared inequality, zero variance and scalar nonnegative updates; all four declarations kernel-check in Lean 4.36.0-rc2 with only propext and Quot.sound. Neither the matrix/geometric proof nor the entire branch computation is represented as a Lean theorem. The analytic bridges above give their mathematical justification. Exact Python arbitrary-size integer and SymPy rational checks establish the concrete certificate. Reuse pins: mak_macro_bound_agent7.py blob 6537cd08ae4d638254bc75d6d3da6d5140ff7cc4; mak_moments_agent14.py blob 9a65e2bdf166f7cc8c29e431b6613e50d46c0a58. Run both Python scripts without -O. No CI resources needed.

The remaining unclassified narrow norm range is 240<=q<=2040; the 158 explicit laws and complete small/restricted classes are unchanged. Independent review and novelty remain pending. No new original count.
