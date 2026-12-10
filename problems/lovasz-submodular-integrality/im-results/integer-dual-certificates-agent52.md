# Integer dual certificates on arbitrary set algebras (A52 companion)

Status: author-level proofs and rational Lean lemmas; independent review and scoped novelty assessment pending. This strengthens the already internally verified Lovász Problems 10.3 and 10.5, not a separate original-question count. Classical finite submodular polyhedral integrality is not claimed new.

## 1. Determinant-free integrality for two active families

Let (E) be finite, (x:E\to\mathbb R), and `L,R` two families of subsets of E closed under nonempty finite intersections. Suppose x(A) is an integer for each A in either family, where x(A)=sum of the coordinates on A.

**Claim.** Every integer vector w which annihilates the common homogeneous kernel of these rows has integer scalar product with x. Indeed the integer vector w itself belongs to their integer row span. In particular if the kernel is zero then x is integral.

First, the annihilator of the kernel equals the real row span: induct on the number of rows. If the first form vanishes on the tail kernel, discard it. Otherwise choose a vector v in the tail kernel on which the first form is nonzero. Subtract a multiple of that first form from the target so that the new target vanishes at v. For any vector d in the tail kernel, subtract a multiple of v to put it in the full kernel. The new target therefore vanishes on the tail kernel, and induction applies.

Write w=u+v, where u is a real linear combination of L indicators and v of R indicators. Each is a function of its finite membership-bit profile and vanishes on the all-zero profile. Floor(u) and ceiling(v) are integer functions with the same properties. Any integer function F of a finite bit profile with F(0)=0 has an integer multilinear expansion with no constant: split off a first bit b by F(b,p)=F(0,p)+b(F(1,p)-F(0,p)), then induct (or use Boolean inclusion-exclusion). Every nonconstant monomial is the indicator of a nonempty intersection of family members. The expansion thus expresses each rounded vector in the corresponding integer row span. Pointwise floor(u)+ceiling(v)=w because u+v=w is integer. This proves the claim and the scalar product result.

Application: at a finite vertex of two submodular upper-bound systems, the two tight families are intersection-closed by uncrossing. This also holds for a supermodular lower-bound system with tight lower rows. Active zero-coordinate constraints in the positive case can be eliminated before applying the claim, restricting each family to the surviving coordinates. A fixed or active lower-total constraint of integer value b can be included as a tight whole-space upper row by replacing the first upper value at the whole space with b (this preserves submodularity and feasibility at the point). Inactive lower-total constraints are irrelevant to the homogeneous kernel. Vertexhood means that this kernel is zero: any nonzero vector in it admits a sufficiently small two-sided perturbation satisfying all finitely many inactive inequalities. Thus the finite vertex integrality assertion in the A36 proof follows without total-unimodularity or determinant calculations. The claim additionally gives saturation of the integer span of the active rows.

## 2. Attained integer duality with finite nested-chain certificates

Let B be any set algebra on J. Let phi and psi be bounded, normalized, integer-valued submodular setfunctions on B. Write a charge alpha for a bounded, real, finitely additive signed measure on B. For a nonnegative simple B-measurable function h define the Lovasz functional

    L_f(h) = integral from 0 to infinity of f({h >= t}) dt.

The integral is a finite layer sum (the choice at individual endpoints is immaterial). For nonnegative integer simple h it equals the sum of f({h >= k}) over positive integers k up to max h. Thus every such h produces one finite nested chain, with repetitions allowed.

**Theorem A.** For every nonnegative bounded integer B-measurable w,

    max_{alpha <= phi,psi} alpha(w)
      = min_{h,g >= 0 integer simple; h+g=w} [L_phi(h)+L_psi(g)].

The maximum is over bounded signed charges. Both extrema are attained, and an integer-valued maximizing charge exists. The dual uses at most 2 max(w) unit layers, regardless of the size of B. If the upper functions are increasing, an optimal positive charge also exists.

**Theorem B.** The following nonempty feasible slices likewise have attained primal and dual optima, with integer primal charge and integer dual data for any bounded integer B-measurable w:

    alpha <= phi,psi;
    alpha >= 0 optionally;
    alpha(J) >= b, or alpha(J)=b, or no total constraint.

Here b is integer, and the slice is assumed positive or total-lower-bounded (otherwise Theorem A applies to nonnegative w). The dual minimum is

    L_phi(h)+L_psi(g)-lambda b,

with h,g nonnegative integer simple functions, lambda integer nonnegative for a lower-total constraint, unrestricted for fixed total, and zero when no total is imposed. The pointwise dual constraint is h+g-lambda=w for signed charges and h+g-lambda>=w for positive charges. When there is no total constraint the lambda term is omitted.

These are certificates of existence, not finite value-oracle algorithms: the finite chain itself may be difficult or impossible to discover from finitely many oracle calls.

### Finite algebra

On a finite atom set the functional L_f on nonnegative h is subadditive. To see this, order atoms by decreasing h; the signed greedy vector of successive f-increments lies in the basic polytope x<=f, x(J)=f(J) by diminishing marginal increments. It attains x(h)=L_f(h). Every other vector in that polytope has x(h)<=L_f(h), by the layer sum. Hence L_f is the support function of that fixed polytope, so subadditive. This reasoning does not need f increasing. The same functional is positively homogeneous.

Finite linear-programming duality gives a minimizing dual if the primal is nonempty and the objective bounded above. Replace the nonnegative multipliers of the two systems of upper rows by their indicator sums h,g. Subadditivity bounds L_phi(h)+L_psi(g) by the original upper-row dual cost. Conversely the layer decompositions of any h,g give nonnegative upper multipliers with exactly that cost. The total multiplier, if present, has sign as stated. Thus the real-valued simple-function dual has an attained optimum in the displayed form.

We now round this optimum *jointly*, keeping the equality or covering inequality. For t uniform on [0,1), let

    lambda_t = floor(lambda+t),   r = frac(lambda+t),
    h_t = floor(h+t),              g_t = ceil(g-r).

All data are integers. Nonnegativity of h_t,g_t is preserved; lambda_t is nonnegative when lambda is, and is zero if lambda=0. Since

    h_t-lambda_t = floor(h-lambda+r),
    g_t = -floor(r-g),

the condition h-lambda >= w-g and the integrality of w give h_t+g_t-lambda_t>=w, with equality if the real constraint was equality. Each scalar rounded quantity has expectation equal to its original quantity: t and frac(lambda+t) are uniform, and the floor/ceiling formulas are elementary. For h and g, rounding preserves level order. Express each rounded functional using the original ordered layer sets and the differences of their rounded levels (a coincident rounded level simply contributes zero). Taking expectations gives the original L_phi(h), L_psi(g). The expected rounded objective is therefore the original optimum. Only finitely many rounded data occur, so some outcome is no larger; weak duality shows it is optimal. This proves integer attainment of the finite dual, including total constraints.

For positive feasible or lower-total-bounded slices, the finite polytope is compact: upper bounds on a set and its complement together with the lower total bound, or positivity, give uniform coordinate bounds. Its optimum is attained at a vertex, which is integral by section 1. In the unrestricted signed case w>=0, the optimum is finite because every coefficient is nonnegative and all singleton masses are upper bounded. To obtain a uniform compact slice preserving the optimum, note that any finite feasible signed x is dominated by a basic vector y<=phi and a basic vector z<=psi: maximize total over the compact coordinate box of admissible vectors above x; if a coordinate can increase, it is not maximal, while if no coordinate can increase the union of its tight sets is J. Then eta=coordinatewise min(y,z) is common minorizing and dominates x. The variation of a basic charge for a bounded normalized f is at most 4||f||_infty, by the upper bound on a set and its complement and x(J)=f(J). Hence eta has total at least -4(||phi||_infty+||psi||_infty), an integer uniform lower bound. Restricting to that slice does not change the nonnegative objective supremum. The compact slice then gives an integral primal optimum. The dual for the unrestricted problem was formed before this auxiliary restriction, so it has lambda=0.

### Infinite transfer and attainment

Consider every finite subalgebra containing the level sets of w. Restrictions of a globally feasible charge show finite feasibility. The finite optimal value is an integer, is nonincreasing under refinement, and is bounded below by the value of a fixed globally feasible charge. (For unrestricted signed nonnegative objective, feasibility follows, for example, from the common-minorant theorem in the verified A36 manuscript.) Consequently the least finite optimal value m is reached at some finite subalgebra F*. There is an integer dual pair, or triple, on F* with cost m. Viewed on the full algebra it is still feasible, and weak duality gives the same upper bound on every global charge.

To get an integral maximizing global charge, use the product of the finite sets of integers allowed for each coordinate alpha(A), A in B. Uniform lower and upper bounds follow from the total lower bound and complement inequalities, or positivity. In the unrestricted signed case use the uniform auxiliary lower-total slice above on every finite algebra, which preserves its nonnegative optimum. Impose additivity, all inequalities, and alpha(w)>=m. Any finite subsystem belongs to a finite refinement of F*, and has an integral solution since that finite optimum is m. The finite intersection property of the compact product gives a global integer charge with all the constraints. The coordinate bounds imply bounded variation: for a finite partition, the positive and negative sums are masses of unions of its parts, uniformly bounded. This proves attainment and equality.

If phi and psi are increasing, the positive part of any common signed charge is still common minorizing: alpha^+(A)=sup_{C subset A} alpha(C)<=phi(A),psi(A). For w>=0 this cannot reduce the objective, so the claimed positive optimum in Theorem A follows. Complementary slackness in the above dual is concrete: each positive-weight layer of h or g is a tight set, any active lower-total multiplier requires equality at the total, and in the positive case surplus h+g-lambda-w integrates to zero against the optimal charge.

### Separation as a special case

For integer upper submodular phi and lower supermodular xi with prescribed compatible integer endpoint values, normalize at the empty set and adjust endpoint bounds to the specified total b as in A36. Then lower bounds can be written as upper bounds for psi(A)=b-xi(J\\A) on the slice alpha(J)=b. This psi is submodular and normalized after the endpoint adjustment. Theorem B gives an attained finite integer dual certificate for every bounded integer simple objective on the feasible separator slice, beyond mere existence of an integral separator.

## 3. Formal evidence and scope

[TightFamilyIntegrality52.lean](../sims/TightFamilyIntegrality52.lean), exact Git blob bbd3cb482680e79ee3f47c91951557c1fef6fc2e, replayed with Lean 4.36.0-rc2, warningAsError=true. Twelve named axiom checks pass, standard axioms only: span_of_kernel, interFold_mem, profile_integral, combo_as_potential, paired_round, two_family_integral, integer_functional, frac_bounds, round_nonnegative, roundL_nonnegative, shifted_round_inequality, shifted_round_equality. The formal arbitrary finite two-family theorem is over rational coordinates and arbitrary finite lists with membership profiles; the same algebraic proof over real numbers is given above. The scalar shifted rounding constraints are kernel checked; the finite LP, real expectations, product compactness, measure arguments and full infinite duality are written mathematical bridges, not claimed end-to-end formalized.

Original source: L. Lovasz, *Submodular setfunctions, matroids and graph limits*, arXiv:2302.04704v2, sections 5 and 10. The verified A36 manuscript gives the original answers; A58 and A70 have independently reviewed them. This new finite-certificate strengthening and determinant-free proof await independent review. Classical finite polymatroid intersection, LP duality and TDI are prior art; no separate original count or unqualified novelty claim.
