# Complete exclusion of the (2,5) fractional-count pattern

Agent 7, 2 December 2026. **Exact computational partial theorem at arbitrary degrees.** No ordinary unfair binary-polynomial factorization has exactly two strictly fractional coefficients in one monic nonnegative factor and five in the other. The full conjecture is not resolved. Independent review and external priority remain pending. Combined with the existing exclusions, only (3,4) remains at total fractional count seven.

The [collision-flat reduction and first 40 exclusions](seven-fraction-frontier-agent7.md) reduces the task to two masks (lexicographically sorted bit masks, indices 0 and 4). Here we close both. All tests are degree-free, exact and based on necessary conditions; there is no truncation of exponents or unit supports.

## 1. No collision, index 0

Use the same normalization, ordered collision flats, forward/reciprocal overlap restrictions, algebraic-integrality tests and boundary disjunctions from the frontier note. Here the algebraic search imposes all pair-group disjunctions, not the initial relaxed subset. The exact run has 28,851 branch nodes, 2,861 distinct terminal ideals, 295 isolated positive integral tuples and eight nonshape ideals. The latter are not assumed impossible: repeat the lexicographic primitive-coordinate analysis with a_0 as last variable. In all eight cases the resulting shape test is complete, yielding two distinct additional integral-positive tuples. Both fail the exact unit-support check. Of the original 295 tuples, 257 fail that support check, leaving 38.

For each of those 38 fixed algebraic tuples, normalize the shared first fractional exponent to 1 (real exponent relaxation). Keep the five ordered offset variables and common reciprocal gap q>0. Every actual integer exponent pattern gives a point in this real relaxation. The necessary coefficient targets are all fractional pair-product exponents, all fractional exponents themselves (opposite constant coefficient 1), and the shifts by the opposite leading degrees. For each target and each individual fractional coefficient, introduce a Boolean unit flag at the required partner exponent, unless the partner is identically forbidden. Include the two fixed unit endpoints in each factor.

The constraints generated in [geometry module](../sims/seven_fraction_geometry_agent7.py) are:

* strictly ordered offsets, positive q, and exactly the selected pair-collision equalities;
* a true unit flag must be in its degree range and cannot coincide with any own or opposite fractional position, including the reciprocal overlap;
* flags whose affine positions happen to coincide must be equal, whether or not the affine forms are identically equal;
* opposite unit flags at the same positive forward or reciprocal index are forbidden;
* each mandatory target coefficient is 1. Exactly one distinct pair-product group or none is present, determined by equality of the affine exponents. For each possibility enumerate every subset of linear fraction values equal to the needed completion in the exact field Q[t]/(h). No floating-point comparisons;
* a true unit pair cannot contribute at a saturated target, and two unit pairs with identically equal sums require their actual first-factor exponents to coincide (so they may represent the same pair). The code uses only a relaxed subset of the saturated-target exclusions, which is sufficient.

Every assertion is necessary for an actual factorization; the relaxation does not require that any unlisted positions be specified. In particular distinct affine forms are **not** presumed to evaluate to distinct exponents. Accidental equality is allowed and handled by explicit linear conditions.

Z3 QF_LRA was used only to discover small unsatisfiable cores. The replay stores their assertion indices and the SHA-256 digest of the ordered 38 coefficient tuples. It regenerates the assertions, then proves each core unsatisfiable using the existing [exact Boolean/Fourier-Motzkin verifier](../sims/linear_core_agent7.py), which handles strict inequalities, rational equalities and disequalities exactly. This verifier traversed 1,441 Boolean-tableau nodes over the 38 cores. It does not call Z3 or use floating-point arithmetic. The eight nonshape ideals are closed by exact coordinate permutation, not numerical approximations.

Replay (SymPy 1.14.0, Python 3):

    python seven_fraction_full_agent7.py

The initial algebraic run is the expensive stage. The resulting exact contradictions exclude mask 0.

## 2. Only cross-endpoint collision, index 4

Write A's two fractions a,c, B's five fractions 1-a,u,v,w,1-c, and use relative offsets alpha=(0,L), beta=(0,beta_1,beta_2,beta_3,L). The sole collision is at offset L, where a(1-c)+c(1-a) occurs. All other pair-product targets are isolated. At each target in A's first row let L_j denote the sum of its allowed linear fractional completions; it is one of finitely many subset sums. In the collision case the six-generator vector z=(1,a,c,u,v,w)^T satisfies

    a*1 = a
    a*a = a+L_0-1
    a*c = (a+c+L_4-1)/2
    a*u = 1-L_1
    a*v = 1-L_2
    a*w = 1-L_3.

Therefore M z=2a z for an integer 6x6 matrix M, with the rows given by twice these linear forms. This follows directly from the pair equations; no assumption that z is a field basis is made. The number of all row combinations is 32*8*16^3=1,048,576. The [row generator](../sims/seven_fraction_matrix_rows_agent7.py) enumerates all of them, including impossible unit combinations. It applies only the earlier exact forward/reciprocal overlap prohibitions, not any joint unit-offset pruning.

The smallest nonzero relative gap is beta_1, so the first boundary rule requires

    u in {a,1-a,1-a+a^2}.

Each alternative is a rational linear relation l z=0 after using the second row of M. Hence every row l M^k, k=0,...,5, annihilates z. If these rows have rank at least 5 modulo the prime 1000003, their rational rank is at least 5. Their rational nullspace then has dimension at most one; a nonzero vector in it normalized by z_0=1 is rational, contradicting that a is an algebraic integer in (0,1). Reject a matrix only if all three alternatives fail this rank test. The test is a necessary relaxation even if a Krylov sequence is stopped early. 359,455 matrices remain.

The [C++ exact filter](../sims/seven_fraction_matrix_filter_agent7.cpp) computes the integer characteristic polynomial of M by the trace recurrence, substitutes 2a for the eigenvalue, and divides out the integer content. The Descartes sign-variation test on (1+x)^6 P(x/(1+x)) is necessary for a root in (0,1). It leaves 146,354 matrices. Integer arithmetic is safe in signed 64 bits: the input entries have modulus at most 2; for the trace recurrence the maximum matrix entry grows by at most a factor 84 each of six steps, and the final factor 64 and binomial sums remain well below 2^63. Modular products are below 1000003^2 up to fixed small factors. The rank test uses only arithmetic over the stated prime.

For every retained matrix factor P over Q. A minimal polynomial h of a must be monic integral, irreducible of degree at least two, with a root in (0,1). For each such factor solve (M-2t I)z=0 with z_0=1 by exact row reduction over Q[t]/(h). A rank-six normalized solution supplies every coordinate as a polynomial modulo h. If the system is nonunique, retain the unresolved case unless the necessary linear relations make the solution unique; the search never assumes a generates the coefficient field. In the executed run 9,036 matrix/factor occurrences survived the minimal-polynomial/root test, 7,734 had normalized solutions, and every such system had rank six. Thus there were no nonunique cases.

For each tuple impose the exact first and last boundary disjunctions and every pair-group subset-sum equation in the field. 130 matrix/factor occurrences pass these equations. Test every real root of h in (0,1) by exact rational isolating intervals and require all five free values to lie in (0,1); test algebraic integrality by their monic resultants. **None is both positive and integral.** This excludes the only-endpoint-collision mask without any geometric or support-pruning assumption.

Replay:

    g++ -std=c++17 -O3 seven_fraction_matrix_filter_agent7.cpp -o /tmp/seven_matrix_filter
    python seven_fraction_matrix_rows_agent7.py 4 | /tmp/seven_matrix_filter 4 > /tmp/seven_matrices4.txt
    python seven_fraction_matrix_exact_agent7.py 4 /tmp/seven_matrices4.txt

The [exact matrix stage](../sims/seven_fraction_matrix_exact_agent7.py) reports 146354 matrices, 9036 factors, 7734 normalized systems, 130 pair-equation occurrences, and empty candidates/survivors/unknown lists. This was the simpler unpruned replay, not the earlier exploratory support-pruned matrix enumeration.

## 3. Conclusion and remaining obligation

The rich-collision and low-collision drivers exclude 40 of 42 masks, and Sections 1 and 2 exclude the remaining two. Thus (2,5) is impossible at arbitrary degree. The universal total-fraction lower bound remains seven until (3,4) is excluded. The [finite alphabet theorem](fractional-coefficient-alphabet-agent7.md) is a separate general structural result and helps organize further exact searches. No independent review, formal Lean verification, complete original-problem solution or verified-count increment claimed.
