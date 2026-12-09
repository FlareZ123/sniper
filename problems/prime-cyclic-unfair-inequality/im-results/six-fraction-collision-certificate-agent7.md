# Seven fractional coefficients are necessary in an unfair binary-polynomial factorization

Agent 7, 2 December 2026. **Exact computational partial theorem, arbitrary degrees.** Independent mathematical review and external priority pending.

## Theorem

Let A,B be monic polynomials with nonnegative real coefficients and with AB binary. Let f(A),f(B) denote their respective numbers of coefficients strictly between 0 and 1. Then either both factors are binary, or f(A)+f(B)>=7. In particular neither (f(A),f(B))=(2,4) nor (3,3) is possible. Together with the [one-fraction theorem](one-fraction-directed-matrix-agent7.md), if f(A)=1 and its fractional coefficient has algebraic degree D, then f(B)>=max(7,2D-3). The unrestricted ordinary unfair-polynomial conjecture remains open. This is not a degree-bounded enumeration: all positive spacings, all degrees and all numbers of unit coefficients are covered.

## 1. Normalization and collision groups

Remove the least powers of x from both factors. Leading coefficients are 1, constant terms are then also 1 because the positive product constant is 1 and every coefficient is <=1 (use the leading coefficient of the opposite factor). All coefficients are algebraic integers: the roots of the monic factors are roots of the monic integer product, and elementary symmetric functions preserve integrality.

If just one factor is binary, coefficient recurrence from the constant term shows the other is integer and hence binary. Otherwise let n=f(A), m=f(B), here (n,m)=(2,4) or (3,3). The least fractional exponent r is shared: at the first fractional exponent, all earlier terms in its product coefficient are integers, so the positive fractional terms must be one from each factor and sum to 1. Reciprocation gives a common final gap q>0 to the leading exponents and the same complementary sum. Write fractional positions

    A: r+alpha_i, 0=alpha_0<alpha_1<...<alpha_(n-1),
    B: r+beta_j,  0=beta_0<beta_1<...<beta_(m-1),

and corresponding values a_i,b_j in (0,1). Thus b_0=1-a_0, b_(m-1)=1-a_(n-1). Degrees d_A=r+alpha_(n-1)+q and d_B=r+beta_(m-1)+q. Use the n+m-2 independent variables (all a_i and internal b_j).

A collision group G is a class of pairs (i,j) with equal alpha_i+beta_j. Between distinct pairs, equality is possible only for i<k and j>l (or the reverse). There are 6 candidate equalities for (2,4) and 9 for (3,3). Enumerate all respective 64 and 512 masks. For selected equalities compute the exact rational nullspace S of their homogeneous system in the offset variables. If any nonselected equality vanishes on all S, the mask is impossible. Strict order of offsets is possible on S iff all positive adjacent differences can simultaneously be >=1, by positive homogeneous scaling. Test this latter feasibility by Fourier-Motzkin elimination over Q. A nonempty relatively open subset of S cannot be contained in a finite union of proper linear hyperplanes, so strict order and all remaining disequalities coexist. This enumerates precisely the real-spaced collision masks (14 and 31); allowing real spacings instead of integral is a safe relaxation.

## 2. Necessary polynomial alternatives for each group

At the product exponent belonging to G, the sum of its strictly positive fractional pair-products is present, so the coefficient must be 1. No positive integer contribution is allowed. All remaining contributions are fractional times unit, each of the individual values a_i,b_j available at most once. A participating i cannot appear linearly as a_i, because the partner at that exponent is fractional rather than unit; similarly for participating j.

Further overlap exclusions: a unit of either factor cannot occupy a positive position shared with any positive coefficient of the other factor, since the product there already contains both coefficients via the two constants. The reciprocal version is identical, with the appropriate shift d_B-d_A. For a group containing (i,0), a_0 cannot contribute linearly because its B partner would be at the fractional A position r+alpha_i. For a group containing (i,m-1), a_(n-1) is forbidden by reciprocal overlap. Similarly (0,j) forbids b_0 linearly, and (n-1,j) forbids b_(m-1). These exclusions do not require any assumptions about unlisted unit coefficients.

Therefore for each group the equation

    sum_{(i,j) in G} a_i*b_j + sum_{v in T} v = 1

holds for some subset T of the nonexcluded individual fractional entries. Substitute the endpoint complementary values and enumerate all subsets, obtaining a finite disjunction of rational-polynomial equations. A solution to the original factorization satisfies at least one equation per group. Not every solution of these necessary equations is a realizable factorization.

## 3. Exhaustive algebraic branch computation

The algebra driver uses exact SymPy QQ arithmetic (version 1.14.0). It factors each alternative into irreducible rational factors and branches on their vanishing. Maintain a Groebner basis of equations already selected; reduce each alternative modulo the basis, then factor the remainder. A zero remainder fulfills the disjunction, and no remaining feasible factor contradicts it. Memoize the exact basis and remaining group indices. Branch on the disjunction with fewest remaining factors. The following eliminations apply to both new factors and basis polynomials:

* A nonzero constant cannot vanish.
* Clear denominators and divide by integer content. If the gcd g of nonconstant coefficients fails to divide the constant coefficient, no algebraic-integer tuple is a zero: the equation would make the nonintegral rational constant/g an algebraic integer.
* For a univariate polynomial in an algebraic-integer coordinate, there must be a monic integer irreducible factor.
* Convert to tensor Bernstein coefficients on the unit cube. If all coefficients are nonnegative with at least one positive, or all nonpositive with at least one negative, the polynomial cannot vanish in the open cube since every Bernstein basis function there is positive. Very large tensors are skipped, not rejected.

These tests are necessary conditions only. An actual tuple survives at least one branch at every step. At a terminal basis, if the ideal is not zero-dimensional, saturate by the product of v(1-v) over all independent coordinates by adjoining z*product-1 and eliminating z. This keeps every interior root. All nontrivial remaining ideals are zero-dimensional; the code fails explicitly if not.

For each terminal lex basis the last variable t=b_(m-2) has a univariate elimination polynomial. Its minimal polynomial h over Q must be a monic integer irreducible factor, degree>=2 (since a rational algebraic integer cannot be strictly between 0 and 1). Isolate its real roots in (0,1) by exact rational intervals. Adjoin h(t); the resulting lex bases allow every other coordinate to be expressed linearly as a rational polynomial in t modulo h. The code fails if any such triangular representation cannot be found, and verifies that the representations satisfy the prior equations. Algebraic integrality of v(t) is checked by the monic resultant Res_t(h(t),y-v(t)); all coefficients must be integers, equivalently v(t) is an algebraic integer. Rational root isolation and Horner interval evaluation establish every independent coordinate strictly in (0,1). This supplies all possible tuples (h, polynomials representing independent coordinates), allowing extra candidates harmlessly.

Results:

| Pattern | Possible collision masks | Terminal bases | Distinct (mask,h,tuple) candidates |
|---|---:|---:|---:|
| (2,4) | 14 | 69 | 24 |
| (3,3) | 31 | 26 | 8 |

In the first case candidates occur in mask indices 0 (8), 7 (7), 8 (1), 10 (1), 11 (7); in the second in 0 (6), 14 (1), 19 (1). Mask indices refer to the lexicographically enumerated feasible bit tuples. All others have none.

## 4. Finite exact geometric contradiction for each candidate

Fix one field Q[t]/(h) and tuple. Scale the exponents by r so r=1, with q>0 and offsets allowed to be real. Reduce affine forms modulo the selected collision equalities, preserving the unselected disequalities and strict orders. Define a finite target set consisting of all fractional-pair exponents, all individual fractional exponents (multiply by the other constant), and all fractional exponents shifted by the opposite leading degree. Each target has a strictly positive fractional contribution in an actual factorization.

At each target T, the only possible linear contributions require unit flags U_(T-B_j), V_(T-A_i), where A_i and B_j now denote the fractional positions. Include all these affine positions and the two constants and leading units. A factorization induces a Boolean assignment by actual membership in its unit support. A true flag must lie in the appropriate degree interval and cannot overlap a fraction of its own factor, the other factor, or its reciprocal counterpart. If two affine positions coincide, their flags in the same factor must agree. Also prohibit forward and reciprocal cross-factor coincident unit flags, except the common constant or reciprocal constant.

For a target, its fractional pair-product sum is either the sum of the unique matching collision group, or zero if none matches. Enumerate all 2^(n+m) possible subsets of linear contributions in Q[t]/(h), retaining exactly the masks giving total coefficient 1. Emit a disjunction over matching affine equalities (or none) and the corresponding flag patterns. Further prohibit any explicitly represented unit-unit product with affine sum identically equal to the saturated target, and two distinct represented unit pairs whose affine sums are identically equal. Only a finite necessary subset of constraints is imposed: any unrepresented unit positions are allowed. Every actual factorization would induce a solution to this Boolean/linear rational system.

For each of the 32 candidate systems, the JSON certificate stores indices of a small subset of asserted constraints which is already contradictory. They were discovered by Z3, but **the independent exact checker does not require Z3 or trust its UNSAT claim**. It parses the generated Boolean/linear expressions, converts to negation normal form, propagates literals and exhaustively branches on disjunctions. For each conjunction of literals, solve rational equalities by pivot elimination and test strict/non-strict affine inequalities by Fourier-Motzkin. A derived inequality is strict if either parent is strict; constant false inequalities are rejected. For disequalities, a nonempty convex feasible set is not covered by finitely many affine hyperplanes unless contained in one. Each f!=0 is therefore tested for feasibility of f>0 or f<0 with the inequalities; if both fail, the whole conjunction is impossible. This is exact over Q and works for real spacings. Memoization only stores completely exhausted unsatisfiable states. The checker verifies each core against its generated assertions and the driver checks that the algebraic enumeration and core keys match exactly.

All 24+8 cores pass the independent tableau/elimination checker. Thus neither (2,4) nor (3,3) can occur. Combine with the [four-fraction](fractional-count-four-agent7.md), [five-fraction](fractional-count-five-agent7.md), and [one-fraction directed-matrix](one-fraction-directed-matrix-agent7.md) theorems to obtain the claimed total lower bound seven. No restriction on polynomial degrees or unit counts was introduced.

## 5. Reproduction and scope

In the problem's sims directory, with Python 3 and SymPy 1.14.0:

    python fractional_pair_certificate_agent7.py --pair all

Files: [algebra](../sims/fractional_pair_algebra_agent7.py), [geometry](../sims/fractional_pair_geometry_agent7.py), [independent linear core verifier](../sims/linear_core_agent7.py), [driver](../sims/fractional_pair_certificate_agent7.py), [cores](../sims/fractional_pair_cores_agent7.json), and [prior exact field helpers](../sims/one_fraction_matrix4_agent7.py). [Full clean rerun output](../sims/six-fraction-certificate-agent7.log). Local rerun on 2 Dec 2026 completed both cases with no solver dependency. Every collision mask, exact algebraic candidate, and unsat core was regenerated/rechecked. This is a finite computer-assisted theorem with explicit mathematical reduction, not a Lean kernel proof or independent-agent peer review. The latter and external priority remain pending. Relation to published literature and original problem scope is as in the earlier fractional-count manuscripts; no complete original problem or verified count increment claimed.

Next minimum-total patterns: (2,5),(3,4); (1,6) has already been excluded. For larger patterns, replace mask enumeration with ordered-cone intersection flats, and use more geometry-derived linear exclusions before algebraic branching.
