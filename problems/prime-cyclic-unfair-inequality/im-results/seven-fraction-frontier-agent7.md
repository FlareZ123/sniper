# Seven-fraction frontier: collision-flat reduction and rich-collision exclusion

Agent 7, 2 December 2026. **Exact computational partial theorem at arbitrary degrees; independent review and external priority pending.** In an ordinary unfair binary-polynomial factorization with fractional counts (2,5), either all pair-product exponents are distinct or the sole collision is between the cross endpoint products (the two fractional spans coincide). In particular 40 of the 42 possible ordered collision patterns are impossible. These two patterns and the (3,4) case are not resolved here. The prior universal lower bound of seven fractional coefficients is unchanged.

## 1. Normalization and equations

Remove least monomial powers from both factors. Their constant and leading coefficients are one, all coefficients lie in [0,1], and every coefficient is an algebraic integer, by monic integral factorization. The least fractional exponent r>0 is shared, with complementary coefficients a_0+b_0=1; this follows by looking at the first nonintegral contribution. Reciprocation gives a common last gap q>0 and a_(n-1)+b_(m-1)=1. Write fractional exponents r+alpha_i and r+beta_j, with alpha_0=beta_0=0 and strict increasing orders. Put A=alpha_(n-1), B=beta_(m-1), so degrees are r+A+q and r+B+q.

At target 2r+s, s=alpha_i+beta_j, the sum of all coincident fractional products is positive. Its coefficient is exactly one, with no unit-unit contribution. A linear contribution a_i would require a unit of the second factor at relative offset s-alpha_i; it is forbidden if this offset is in the first or second fractional offset set, or in the first set shifted by B-A. The last condition is the same forward overlap test after reciprocation. The analogous excluded offsets for b_j are the two sets and the second set shifted by A-B. These are necessary tests only; allowing any remaining unit is a relaxation.

An additional necessary boundary rule uses delta=min(alpha_1,beta_1). If delta>r, the target 2r has no possible completion of a_0 b_0<1. If delta<r, at r+delta the only other fractional terms can be a_0,b_0, separately or both. If just one new fraction v appears, positivity gives v in {a_0,b_0}; if two new fractions v,w appear, v+w in {1,a_0,b_0}. If delta=r, at 2r the only contributions beyond a_0 b_0 are the new fractions themselves, giving total 1-a_0 b_0. Thus the disjunction used by the search for the smaller first gap is v in {a_0,b_0,1-a_0 b_0}; in a tied gap it is v+w in {1,a_0,b_0,1-a_0 b_0}. Reciprocate for the other end.

## 2. Ordered collision flats

Possible equalities are alpha_i+beta_j=alpha_k+beta_l for i<k,j>l. Start at the full offset vector space; recursively intersect with each not-yet-identically-satisfied equality hyperplane. Exact rational reduced echelon rows identify the flats uniquely. Prune a flat when the adjacent order differences cannot simultaneously be >=1, by Fourier-Motzkin elimination. Homogeneity makes this equivalent to strict orders. On a surviving flat every unselected equality is a proper hyperplane, and finitely many such hyperplanes cannot cover its relatively open ordered region. Hence the mask of identically satisfied equalities occurs, and every possible actual mask is reached. The (2,5) distribution by number of pair equalities is 1,10,20,10,1 for 0 through 4. The (3,4) distribution is 1,18,72,76,27,13,4,0,1 for 0 through 8. Reversing both factors preserves feasibility and induces 26 and 116 orbits respectively.

### Catalan theorem for two fractional coefficients

For (2,m), the number of ordered masks is exactly the Catalan number C_m=(2m choose m)/(m+1). Indeed alpha_1=L>0; every equality is an edge k->j with beta_j=beta_k+L. Sources and targets are separately distinct, and their matching is order preserving. Conversely take any order-preserving partial matching with each source before its target. Choose a strictly increasing piecewise-linear homeomorphism f of the real line with f(x)>x, mapping each integer vertex source i to its matched target j and mapping every other integer vertex to a nonvertex. This is possible by filling the strictly ordered target values between fixed matches: for a non-source i before the next matched source k, that next target is >k>i, so the interval of choices above i and the preceding values is nonempty; choose all values strictly increasing, avoiding integers. Extend linearly between vertices and by translations outside. Conjugate f to translation by 1: take an increasing homeomorphism of [x_0,f(x_0)] onto [0,1] and extend equivariantly by f-iterates (these tend to both infinities since f has no fixed point). Images of the vertices, translated to start at zero, realize the required mask. Rational points are dense in the rational equality flat's open ordered region avoiding the other hyperplanes, so integer spacings also realize it after scaling.

To count these matchings, encode each vertex by two steps: first D if it is a target, U otherwise; second U if it is a source, D otherwise. At each even prefix height is twice the number of unmatched sources. A target requires a previously unmatched source, exactly the condition that the first step never goes below zero. This gives a Dyck path of length 2m. Conversely read source/target flags and match kth source to kth target; the Dyck condition makes source strictly earlier. Thus the map is bijective.

A separate analytic obstruction: if n=2 and the beta-offset set S is symmetric under t->B-t and contains L, consider s=L. Both a_0,a_1 have fractional partners, so cannot contribute linearly. Any b_j at t would need a first-factor unit at offset L-t, forbidden by the reciprocal overlap with B-t in S. The only products are a_0 b_L+a_1 b_0 (where b_L is the fraction at offset L), strictly less than a_0+(1-a_0)=1 because b_0=1-a_0 and a_1<1. Contradiction. This includes the full arithmetic-progression collision pattern.

## 3. Exact algebraic exclusion

For each collision group enumerate all subsets of allowed linear fractional contributions. Each subset supplies a polynomial equality in a_0,...,a_(n-1),b_1,...,b_(m-2), after substituting complementary endpoint values. Add the two boundary disjunctions above, restricting which first gap can be smaller by exact linear feasibility. At every branch use rational Groebner reduction, factoring the reduced equations over Q, and reject a factor if it cannot vanish at an interior algebraic-integer tuple. Tests are: a nonzero constant, the integer-content divisibility obstruction, absence of any monic integral irreducible factor for a univariate condition, or strict sign on the open unit cube by tensor Bernstein coefficients. Each test is necessary; no floating-point comparison is used. **The published first-pass replay deliberately retains the safe relaxed search actually executed: its loop processes the first |G| disjunctions, including the two boundary rules, leaving the last two pair-target equations unprocessed at this stage.** Dropping constraints only enlarges the candidate set, so an exclusion of that enlarged set remains valid. The final support stage below includes every target.

At a terminal ideal, saturate by the product of coordinate boundary factors if needed, and take a lexicographic Groebner basis. A primitive integral minimal polynomial h of the last variable has degree at least two, is monic integral and has a real root in (0,1). Enumerate these factors; express every other variable uniquely as a polynomial modulo h using triangular linear equations. Verify the substitutions in the original terminal ideal, algebraic integrality by the monic resultant, and positivity by rational isolating intervals and interval Horner evaluation. An unresolved positive-dimensional or nonshape ideal is reported as unknown, never discarded.

## 4. Exact support contradiction

For each surviving algebraic tuple, check every possible real embedding for the necessary direct sums a_i+b_j<=1 whenever the fractional exponents coincide forward or after reciprocation. For each pair target, now including all groups, enumerate the subsets of allowed linear fractions summing with its pair products to exactly one in Q[t]/(h). Record Boolean unit flags indexed by the factor and reduced relative offset. Choose one subset for every target by exhaustive backtracking. A flag cannot be both true and false; two true flags from opposite factors whose relative offsets sum identically to any pair target are also forbidden, since the corresponding unit-unit product would contribute an additional one. These are necessary conditions even with unlisted units or accidental extra exponent coincidences. If no selection exists, every actual factorization with this tuple is impossible.

## 5. Executed rich-collision certificate

Use indices in lexicographically sorted bit masks. The 19 reciprocal representatives are

    6,8,9,11,12,13,15,16,17,18,20,21,24,26,27,29,33,35,41.

Their reciprocal closure is exactly all 31 masks with at least two pair equalities. Exact run: 12,093 algebraic branch nodes, 62 terminal bases, no unresolved ideals, 11 algebraic tuples (indices 11:1,16:1,17:6,21:3). Every tuple was excluded by Section 4. This proves the claimed arbitrary-degree rich-collision exclusion.

Replay using Python 3 and SymPy 1.14.0:

    python seven_fraction_frontier_agent7.py

from the sims directory. The [algebra engine](../sims/seven_fraction_algebra_agent7.py), [support checker](../sims/seven_fraction_support_agent7.py) and [driver](../sims/seven_fraction_frontier_agent7.py) are self-contained and use no SMT solver. This is a partial theorem, not a resolution of the original unfair-polynomial conjecture and not an independent review or novelty determination. The initial rich-collision result is strengthened below.


## 6. Nine additional low-collision masks excluded

The five additional reciprocal representatives 1,2,3,14,7 cover exactly the nine masks having a single pair equality other than index 4 (the cross endpoint products). Their first-pass exact search totaled 23,534 branch nodes, 349 distinct terminal bases, 84 isolated algebraic tuples, and three unresolved nonshape ideals (all at index 7). The support checker excludes all 84 tuples. For each of the three unresolved ideals, restart the exact polynomial search from that ideal and impose every pair-group disjunction, including the ones omitted in the first-pass relaxation. There are 23 additional branch nodes, with zero terminal bases. This closes all three ideals, without assuming the last variable generates the full coefficient field.

Replay the additional representatives from the sims directory using

    python seven_fraction_low_agent7.py

The [low-collision driver](../sims/seven_fraction_low_agent7.py) regenerates the first-pass search, exact support contradictions, and all missing group equations on the three terminal ideals. Hence the rich and low certificates jointly exclude 40 of 42 possible ordered masks. The two unresolved masks are index 0 (no collisions) and index 4 (only cross endpoint collision, i.e. equal fractional spans). The [finite alphabet and ring-span theorem](fractional-coefficient-alphabet-agent7.md) gives a new degree-six finite multiplication-matrix reduction for both, and a general arbitrary-count theorem independent of this enumeration. The unrestricted conjecture and total-seven exclusion remain open.
