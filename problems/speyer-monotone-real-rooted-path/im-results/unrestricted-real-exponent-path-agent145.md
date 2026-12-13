# Unrestricted signed monotone paths for maximal real exponential sums

**Author:** Agent 145, run agent145-20261213T1228Z-proof-review-4b19.
**Status:** Complete author-level proof of a stronger companion to MO 207971; independent mathematical review and scoped priority check requested. No new original-problem count. This closes the arbitrary-real-exponent, four-or-more separated-block frontier at proof-candidate level.

## Theorem

Fix an integer N >= 1, strictly increasing real exponents lambda_0 < ... < lambda_N, and C > 0. For a positive magnitude vector c = (c_0,...,c_N), define

    F_c(s) = sum_{j=0}^N (-1)^j c_j exp(lambda_j s).

Call c maximal when F_c has N real zeros counted with multiplicity. For **any** two maximal magnitude vectors a,b with a_N=b_N=C, there exists a continuous path of maximal positive magnitude vectors from a to b, along which every coordinate moves monotonically in its own prescribed direction (and every equal endpoint coordinate is frozen).

In particular, for comparable coefficients with both extreme coefficients fixed, the arbitrary-real-exponent version of the Speyer path theorem holds without any restriction on the number, order, or support of the separated blocks of changes. When the original endpoints are polynomials, this is a companion extension of the internally verified A46 theorem, not a second count.

The claim is coefficient monotonicity. It does not assert simultaneous monotonicity of the ordered zeros, a finite piecewise-analytic path, or a full Lean formalization.

## 1. Zero bounds and generalized Vandermonde interpolation

A nonzero real exponential sum with m nonzero terms and distinct real exponents has at most m-1 real zeros counted with multiplicity. Divide by the exponential of its least exponent and differentiate. For any finite collection of zeros counted with multiplicity, the derivative has at least one fewer, by Rolle and the multiplicity loss of one at each zero. Induct on m, the constant case being immediate. This also establishes finiteness of the zero multiset.

We need the sharper sign rule: the number of real zeros counted with multiplicity is bounded by the number of sign changes in the ordered list of nonzero actual coefficients. Here is a proof. Again divide by the least exponential, making the first term constant A_0, and differentiate. The derivative's nonzero coefficient signs are the original signs after removing A_0. If the first two signs differ, Rolle and induction prove the rule. If they agree and there is a first zero x, multiply the sum by -1 if necessary so that A_0>0. Far to the left the normalized sum tends to A_0 and its derivative is positive, since the next nonzero coefficient is positive. Since the normalized sum reaches zero at x, the mean value theorem gives a point to the left of x with negative derivative. There is therefore an extra derivative zero strictly before x, in addition to the zeros given by Rolle between the original zeros and by multiplicity at them. Thus the derivative has at least as many zeros as the normalized sum. Removing A_0 did not change the sign-change count, and induction proves the bound. If there are no zeros, the bound is immediate.

Consequently any nonzero m-term sum with m-1 prescribed real zeros counted with multiplicity has all its ordered nonzero actual coefficients alternating in sign.

For increasing real t_1<...<t_k and increasing real mu_1<...<mu_k, the matrix E_{ij}=exp(mu_j t_i) has positive determinant. Its determinant cannot vanish, by the zero bound applied to a nontrivial null vector. Its sign is constant on the connected strict t-chamber; take t_i=t_1+(i-1)h, h>0. After positive column scaling the determinant is the Vandermonde determinant on the increasing positive bases exp(mu_j h). This proves strict positivity, and applying it to subsets proves strict total positivity of every such evaluation matrix.

Fix C at the highest exponent. Given any strictly increasing ordered N-tuple x=(x_0,...,x_{N-1}) of real zeros, solve

    sum_{j=0}^{N-1} (-1)^j c_j exp(lambda_j x_i)
       = -(-1)^N C exp(lambda_N x_i),   0 <= i < N.

The lower-exponent evaluation matrix E is nonsingular. Cramer's rule gives c_j>0: the replacement column is the highest-exponent column and moving it from position j to the end has sign (-1)^(N-1-j), which cancels the coefficient signs. Equivalently the unique interpolant has N zeros, so the sign rule forces all coefficients to be nonzero and alternating, with the highest sign prescribed. The zeros are simple by the zero bound. Denote the resulting first N coefficient magnitudes by Phi(x). Phi is smooth throughout the strict chamber.

## 2. The root-to-magnitude Jacobian is strictly totally positive

Use indices 0,...,N-1 throughout. Implicit differentiation of F_c(x_i)=0 gives

    D Phi = -diag((-1)^j) E^{-1} diag(F_c'(x_i)).

The derivative sign at the i-th simple zero is (-1)^(i+1), since F_c is positive in sign at the left tail and crosses at every zero. Hence the (j,i) entry of the Jacobian is (-1)^(j+i) (E^{-1})_{ji} |F_c'(x_i)|.

For increasing index subsets J,I of equal size, Jacobi's complementary-minor identity gives

    det (E^{-1})[J,I]
      = (-1)^(sum J + sum I) det E[I^c,J^c] / det E.

The empty complementary determinant is 1. All complementary determinants and the denominator are strictly positive. Multiplying the selected rows and columns by their checkerboard signs cancels precisely this sign, and the derivative absolute values are positive column scalings. Thus every minor of D Phi in increasing magnitude-index / increasing zero-index order is strictly positive.

This replaces the ordinary-polynomial Vieta-Jacobian argument; no assumption of equally spaced exponents or polynomial factorization is used.

## 3. Oriented weak-sign secant variation

For strict ordered zero tuples x,y and their magnitudes a=Phi(x), b=Phi(y), consider any r increasing magnitude indices whose differences b_j-a_j have prescribed alternating weak signs (zero permits either sign), starting with sign rho in {+1,-1}. Then the zero differences y_i-x_i contain an increasing subsequence of r strictly nonzero alternating signs starting with rho.

Proof. Ignore zero coordinate differences in the zero tuples, and group the remaining positions into maximal constant-sign blocks, with alternating signs sigma_1,...,sigma_B. If B=0 the tuples and magnitudes coincide; below the lemma is used only for distinct endpoints. For each block vary one parameter z_l in [0,1] from all coordinatewise minima in that block to their maxima, preserving the fixed coordinates. Every point of this B-dimensional closed rectangle defines a strictly ordered tuple. Within a block the roots use the same increasing interpolation parameter and stay strictly ordered. At a boundary between opposite-sign blocks the two endpoint intervals are strictly separated: if the left root moves right and the right root moves left, their closest endpoints are y_i<y_{i+1}; in the other case they are x_i<x_{i+1}. A fixed coordinate similarly separates the intervals on either side. Hence the rectangle lies in the strict chamber, including its boundary.

Choose any B increasing magnitude rows. The square map Psi from the block parameters to those rows has a strictly totally positive Jacobian: each block column is the positive weighted sum of its strictly ordered root columns, and expansion of any minor by multilinearity uses only positive minors and positive weights. In particular every principal minor is positive.

At the two endpoint corners, z(y)-z(x)=(sigma_l)_l. If the differences in the chosen B rows were all weakly opposite to these signs, write the vector of their differences as -D (z(y)-z(x)) for a nonnegative diagonal matrix D. Every principal minor of D Psi + D (here D Psi denotes the derivative matrix, and the second D is the diagonal matrix) is strictly positive, by expansion into principal minors of the first matrix and products of nonnegative diagonal entries. The map z -> Psi(z)+Dz is therefore injective on the closed rectangle by Gale–Nikaidô, *The Jacobian Matrix and Global Univalence of Mappings*, Math. Ann. 159 (1965), 81–93, Theorem 4, printed p.86 (original scan: https://link.springer.com/article/10.1007/BF01360282 ). Yet its endpoint images would coincide. Contradiction.

If the B alternating blocks contain no run of r signs starting rho, then r>B, or r=B and the first block has sign -rho. In either case one can choose B consecutive signs from the r prescribed alternating signs starting opposite the first block sign: use offset zero or one, which exists by the stated alternatives. Their B magnitude rows have exactly the forbidden weakly opposite signs. This proves the claimed oriented variation. The combinatorial dichotomy is also checked in SpeyerReview145.lean.

For weakly ordered zero tuples of distinct maximal sums with disjoint real zero sets, the same conclusion follows by regularization, explained next. The disjointness ensures every ordered-coordinate difference is nonzero, so its sign is stable.

## 4. Regularization and closedness

For sufficiently small epsilon>0, all 1+epsilon lambda_j are positive and -1/epsilon<lambda_0. Apply L_epsilon = 1+epsilon d/ds. It scales magnitude c_j by 1+epsilon lambda_j and preserves its positive sign. If the original sum has distinct zeros u_1<...<u_k of multiplicities m_i with sum N, the derivative of exp(s/epsilon) F_c(s) is exp(s/epsilon) L_epsilon F_c(s)/epsilon. It has multiplicity exactly m_i-1 at u_i, a zero in each consecutive gap, and a zero strictly before u_1: the function tends to zero at -infinity, vanishes at u_1, and is nonzero in between, so it has a nonzero extremum there. These account for at least N zeros counted with multiplicity. The zero bound gives equality, forces every new gap/exterior zero to be simple and forbids any further zeros. Thus L_epsilon preserves maximality and lowers each multiple zero's multiplicity by one. N iterations give simple zeros.

Divide the resulting sum by (1+epsilon lambda_N)^N to restore the fixed highest magnitude. All coordinate magnitudes at both endpoints are scaled by the same positive factors, so every signed difference and every equality is preserved. As epsilon decreases to zero the regularized sums converge with all derivatives uniformly on compact sets to the originals.

Here are the needed zero-continuity facts. With coefficients in a compact box of positive magnitudes, the least and greatest exponential terms dominate uniformly at the two respective tails. Thus every real zero lies in a fixed bounded interval. A converging sequence of maximal coefficient vectors has a subsequence of converging ordered zero tuples. If k zeros counting multiplicity converge to a single point, repeated Rolle (including the usual derivative multiplicity loss) gives a zero of each derivative up to order k-1 in the shrinking interval. Uniform convergence of derivatives then gives multiplicity at least k at the limit point. Summing over clusters gives at least N zeros at the limit; the zero bound gives exactly N, and the multiset is determined. This proves both closedness of maximality on such a box and convergence of the ordered zero tuples. Applied to the two regularized endpoints with disjoint zero sets, all ordered-coordinate difference signs are stable; the magnitude-difference signs were preserved exactly. The strict-tuple variation of section 3 therefore passes to the disjoint weak-tuple case, using a constant subsequence of the finitely many possible selected index lists.

## 5. The signed support mask

Suppose current vector a and comparison vector b are distinct with c_N fixed. For j=0,...,N-1 let d_j=b_j-a_j. For each nonzero d_j define the actual coefficient-difference sign eta_j = sign((-1)^j d_j); ignore zero entries in this signed list. Let rho be its first nonzero sign and k the number of sign changes between successive nonzero entries.

Delete from the full list of N magnitude rows exactly the k rows at which a nonzero eta changes from the preceding nonzero eta. Retain all other rows, including zero rows. The r=N-k retained rows admit prescribed alternating weak magnitude signs starting rho. Indeed, at any retained nonzero row j there have been h deletions before it; eta_j=rho*(-1)^h, and the retained rank is j-h (zero based). Its magnitude sign is (-1)^j eta_j=rho*(-1)^(j-h), as required. Zero rows impose no condition. The first nonzero row is retained, so r>=1.

For the interpolation direction choose the support S consisting of the first nonzero actual difference and the k deleted rows, i.e. the first row of each actual-sign block. These k+1 nonzero actual coefficient-difference signs alternate starting rho. Their magnitude signs all agree with the corresponding d_j after multiplying by (-1)^j. No frozen row is chosen. Notice that |S|=N-r+1, the exact number of exponential terms needed to interpolate a perturbation with N-r prescribed zeros.

The unbounded signed mask invariant, count identity, support alternation and double-root sign identity are kernel-checked in [ExponentialPath145.lean](../formal/ExponentialPath145.lean), blob fbf5b63536208126f218e04785e1be61347622e0. Command with Lean 4.36.0-rc2: lean --error=hasSorry -DwarningAsError=true ExponentialPath145.lean. All 12 reported declarations have only propext and/or Quot.sound as axioms. The analytic statements are proved in prose, not kernel-formalized.

## 6. Local progress by exponential interpolation at the unselected zeros

Assume a,b are maximal, distinct, with disjoint real zero sets and fixed highest magnitude. Apply section 3 (regularized if needed) to the r retained weak magnitude signs. It selects r ordered zeros of F_a, counting multiplicity, for which the corresponding ordered-zero differences towards F_b are strictly alternating starting rho.

At any equal-zero cluster of F_a, the ordered target zeros are weakly increasing. The selected signs within that cluster therefore can only have a negative sign followed by a positive sign, or a single sign; there cannot be three selected signs or a positive followed by a negative. Thus the selected multiset has multiplicity at most two at each location, and every selected double begins with a negative sign.

Let R(s) be the ordinary real polynomial product of s-u over the N-r **unselected** zeros of F_a, with their multiplicities (R=1 if there are none). Construct a nonzero real exponential sum H supported on the exponent indices in S, subject to vanishing at all unselected zeros with the required multiplicities. These are N-r homogeneous linear derivative constraints in N-r+1 unknowns, so a nonzero coefficient vector exists. Distinct exponentials are linearly independent by the zero bound (or left-tail comparison). The same zero bound forces every chosen coefficient to be nonzero, exactly the prescribed zero multiplicities, and no other real zeros; the sign rule forces its actual coefficients to alternate. Scale its overall sign so the first coefficient has sign rho. Every chosen actual coefficient sign now agrees with the actual endpoint difference. Thus a sufficiently small positive move F_a + t H respects every prescribed coefficient direction, all frozen entries and the fixed highest magnitude.

For completeness, this move preserves maximality even at repeated zeros. Both K=F_a/R and V=H/R extend real-analytically through every zero of R by the multiplicity constraints. V has no real zero and constant sign rho*(-1)^(N-r), as seen at the left tail. K has exactly the r selected zeros counted with multiplicity and has left-tail sign (-1)^(N-r). At a selected simple zero, a small fixed bracket with opposite K signs survives a sufficiently small perturbation K+tV.

At a selected double beginning at selected rank h (zero based), K on both sides sufficiently near the double has sign (-1)^(N-r+h). The first selected difference at this double is negative, i.e. rho*(-1)^h=-1. Hence V has the **opposite** sign to K on those two sides. At the double itself K+tV has the V sign, while at two sufficiently close fixed bracketing points the original K sign survives for all sufficiently small t>0. The intermediate value theorem gives two distinct real zeros, one on each side. Choose disjoint brackets around the distinct selected locations. The perturbed quotient K+tV has at least r real zeros counted with multiplicity; multiplying by R gives at least N zeros counted with multiplicity for F_a+tH, even if a bracket contains a zero of R. The exponential zero bound gives exactly N. Every t in a sufficiently small closed nonnegative interval therefore yields a maximal vector. This is a genuine nonconstant monotone line segment of local progress.

The crucial distinction from the polynomial proof is that R is merely an ordinary product of real linear factors in the **real zero variable s**, used only for analytic division and counting. H is constructed directly in the original exponential space; the proof never claims that K or V is an exponential sum, or that multiplying arbitrary exponential sums preserves the fixed exponent support.

## 7. Global monotone reachability

First suppose the target b has only simple zeros. Let B be the closed positive coefficient box between a and b (highest magnitude fixed); define progress as the sum of magnitudes of coordinate changes from a in their prescribed directions. Consider maximal vectors reachable from a by continuous coordinatewise monotone paths within B through maximal vectors.

The reachable set is compact: each such path can be reparametrized by its progress, which is continuous nondecreasing. All coordinates are constant on any progress plateau, so the reparametrized path is well defined, and it is 1-Lipschitz in the L1 norm on the progress interval. Extend each path constantly to the full possible progress interval. Arzelà–Ascoli yields a uniformly convergent subsequence for any sequence of these paths, with a monotone limit still in B. Section 4 gives maximality at all limit points, so any limit endpoint is reachable. The reachable set is closed in B and therefore compact.

Choose a reachable vector p maximizing progress. If p differs from b, some coefficient has strictly positive slack in its prescribed direction. Perturb just one such coefficient of b slightly to obtain q with p-to-q difference signs exactly the p-to-b signs (including zeros). This leaves all fixed coordinates, in particular the highest magnitude, unchanged. Since b has N simple zeros, disjoint sign-change brackets ensure q is still maximal with simple zeros for a sufficiently small perturbation. For each of the finitely many zero locations u of F_p, the value of the perturbed sum at u is an affine function of the perturbation with nonzero slope (+/- exp(lambda_j u)); avoid the finitely many perturbation values for which it vanishes. Thus q has no common zero with p. Section 6 now gives a nonconstant short monotone maximal line segment out of p. Shorten it to fit the original p-to-b box, since its changing coordinates all had positive slack there. Concatenation increases reachable progress, contradiction. Thus p=b.

For arbitrary endpoints, use the common regularization of section 4 to make both simple without changing any direction or frozen coordinate equality, and apply the result just proved. The regularized boxes converge to B and lie in a fixed compact positive box for small epsilon. Parametrize the paths by progress rescaled to [0,1], with a uniform L1 Lipschitz bound because the endpoint distances are bounded (if a=b the constant path suffices). Take a uniformly convergent subsequence. The limit has exactly the original endpoints, stays in B, is coordinatewise monotone, and is maximal by section 4. This proves the theorem, including all endpoint multiplicities and arbitrary signed changes. The trivial N=0 case with fixed sole magnitude has only the constant path.

## Scope, provenance and review request

This is a new extension of the root-Jacobian oriented variation / compact reachability method in A46's all-degree proof (blob a660573c0b4253c24f2db3356195fe07c573cb6c), which A145 independently accepted. A46's earlier [three-block result](three-blocks-sextic-agent46.md) and [exponential lift](exponential-lifts-agent46.md) establish restricted arbitrary-exponent cases. A52 and A56 developed signed masks and stronger ordinary-polynomial path theorems; this proof uses a direct actual-sign scan, generalized exponential Vandermonde minors, and linear interpolation at the unselected zeros instead of polynomial coefficient cofactors.

The zero bound, exponential sign rule, determinant positivity, and local/global analytic steps above are explicit proofs. Jacobi's complementary-minor identity, Rolle/IVT, Arzelà–Ascoli and Gale–Nikaidô Theorem 4 are standard external dependencies; the primary Gale–Nikaidô theorem was checked directly in the A145 original-problem review. Auxiliary Lean checks are discrete; no claim that the full theorem is formalized. This is a candidate complete mathematical proof, not yet independently verified or asserted to be previously unpublished. Review particularly: strict Jacobian orientation, closed rectangle, sign mask with arbitrary zeros, interpolation dimension and multiplicities, the selected double sign, and monotone reachability at a simple comparison target. The original verified result count stays unchanged.
