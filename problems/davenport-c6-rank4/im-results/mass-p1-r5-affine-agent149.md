# R5 multivariate affine clauses: complete three-group stratum (Agent 149)

**Conditional author-level theorem.** In the nonaligned four-mark mass-(p+1) frontier, for every prime p>=11, assume the family-B separator, actual-position common-majority/capacity conclusions of A57, zero-free within-type conclusion of A44, and the previous R5 two-/three-value closures. If there are exactly five actual exceptions to a normalized nonzero common projected scalar 1, every possible stock template with three exception groups (multiplicities 3,1,1 in some order) is impossible. Thus, any remaining R5 example must belong to one of the 125 five-single-group templates. This does not resolve R5 in full, R6>=4 values, R>=7, p=5,7, or the higher-prime Davenport problem.

## Necessary templates and equations

Use [A44's canonical template generator](../sims/mass_p1_general_R5_templates44.py), originally pinned at 2a83a67bff9a30bdf0dd917dc9009c238de10db4. A descriptor for marked type i is (epsilon_i, lower stock, fixed stock or -1, q_i, B_i, d_i, group sizes). The 332 necessary R5 templates for at least four distinct scalars have sum B<=4, sum d<=2. The group count is three (207) or five (125); three groups comprise a triple and two singles. The marked type shapes are E=(4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14). No sole-stock cases occur in this census. These are necessary templates, not realized examples.

The full marked projected sum gives sum m_j x_j = R-6 = -1, where m_j are exceptional-group multiplicities and x_j their scalar labels. Start with a rational affine parameterization by all but the last x_j; the denominator m_last is a unit for p>=11. Within a type, repeated zero and any opposite pair are forbidden by the inherited zero-free theorem; an exceptional scalar cannot be 1, and cannot be -1 in a type with guaranteed positive common stock. Any assignment with fewer than three distinct noncommon labels is excluded by A44's previous two-/three-value theorem.

For each allowed C, retain C+1-sum q_i common pairs in addition to the exceptional actual positions and the parity singles. The inherited pool lemma leaves 2C+6 actual bits, p-C common pairs outside. The missing projected count columns are precisely among those satisfying
  sum_j a_j x_j + a_common = t,
where t is one of 2,4,...,2(C-1). The checker uses C<=2 and escalates unresolved affine spaces to C=3. Stocks are lower bounds; each enumerated feasible split is a necessary test. The [arbitrary-Q Fourier lemma](mass-p1-three-values-agent44.md) supplies forbidden-frequency rows for all 256 interior profiles Q (with degree 5-|Q|-G_w); [two-value pooling](mass-p1-two-values-agent44.md) supplies the count-grid interpretation. All actual positions in an exceptional multiplicity group share the projected scalar, not necessarily their actual odd vector; count averaging is the inherited separator test. We rely on these analytic lemmas, not a pure-actual-label assumption.

In each count matrix A the endpoint column is all ones. The necessary Fourier equation in row r is A[r,0] + sum_(j>0) A[r,j] z_j=0, with z_j=0 unless count column j is missing. The complement/sign convention is exactly that of the inherited arbitrary-profile grid.

## Global disjunctive clauses and exact affine branching

On an affine parameter space S, first identify the columns for which at least one missing equation is identically zero. Find a rational integer-scaled or finite-field row combination that annihilates these columns and has nonzero endpoint coefficient h. This is verified by exact arithmetic; modular rank screening is only a search heuristic. Let c_j be the combined column coefficients. Every solution anywhere in the original parameter space satisfies the global clause
  OR over j>0 with c_j != 0, and missing targets t, of (sum_j a_j x_j + a_common = t).
Indeed, otherwise every supported z_j vanishes and h=0, a contradiction. This implication is independent of the affine space used to discover the row combination. The checker stores the original-coordinate equations, not equations valid only on S.

If a known clause has no identically true member on S, discard the members that are constant nonzero and branch over the remaining nonconstant affine hyperplanes. An empty set closes S. Every child has smaller dimension. If all existing clauses are identically satisfied, discover a fresh exact row combination and learn its clause. Superset clauses are unnecessary when a stronger subset exists. Every processed space is closed by a forbidden scalar condition, an empty necessary clause, or exhaustively closed children. An unresolved space is explicitly reported and is never counted closed.

Variables of equal multiplicity in the same marked type are interchangeable: both the actual count grid and forbidden conditions are invariant. The memoization key is the primitive rational (or field) row-reduced basis of the homogenized affine space, with every such permutation marked as equivalent. This is not a reduction by an arbitrary permutation of marked types. Count-grid tests may additionally be grouped only when the complete allowed pool specifications, descriptors, and flags guaranteeing common stock are identical.

### All-prime specialization

Write S as x=V(y,1)/D with integer V,D and positive D. Initially one coordinate row for each free y is D times its unit row, and exact pivot elimination preserves this property for surviving free coordinates. Hence the homogenized affine basis has full rank modulo every p not dividing D. Rational equalities of affine spaces (including permutation-equivalent spaces) remain equal in those fields: the appropriate larger minors are zero over the integers and both ranks are preserved.

Normalize nonzero affine hyperplane forms by their integer content. Record all prime divisors >=11 of every denominator D, every nonzero learned endpoint h, the contents of every clause member restricted to the current space, and each selected nonzero pivot. The original, un-substituted forms have coefficient/constant bounds <=9 for R=5,6 and C<=4, so their primitive normalization loses no prime >=11. Consequently, outside the explicitly recorded exceptional set, each rational branch, constant exclusion, equality test, and symmetry memoization transfers exactly to F_p. Even if a combined nonendpoint coefficient vanishes modulo p, the learned OR is still a necessary (possibly weaker) clause. No real-order or rational-root assumption is used.

For every recorded exceptional p, rerun the entire search over F_p, optionally seeding with the globally necessary rational clauses whose endpoint coefficients are units. Since original forms lose no prime >=11 under normalization, these seeds are sound. The proof does not infer a uniform result merely from checking selected small primes.

## Exact computational result

Local exact rational/field replay, using the same inherited Krawtchouk matrix and template algorithms, completed all 207 three-group templates:

| E | Three-group templates | Closed at C<=2 | Closed by C=3 fallback |
|---|---:|---:|---:|
| (4,5,6,8) | 34 | 33 | 1 |
| (4,5,8,10) | 25 | 25 | 0 |
| (4,5,8,12) | 98 | 80 | 18 |
| (4,5,8,14) | 50 | 50 | 0 |
| Total | 207 | 188 | 19 |

All 19 small-pool residual templates were closed independently by the learned-clause search with C=3 fallback. Their rational residuals had the same exceptional multiset (-1,-1,-1,0,2). For example, at E=(4,5,6,8), the enlarged pool with ns=(1,5,1,0,1,1,3), types=(4,5,6,8,6,6,8), Q=(7,13) admits an exact integer dual with endpoint 16. The replay's finite exceptional set is contained in {11,13,17,19,23}; each required field in every completed template passed. There are no unresolved templates in this stratum.

The local five-group exploration also closed its first representative in all primes: 7,376 rational affine spaces, 829 learned clauses, and direct field replays in F11,F13,F17,F19,F23. The complete five-group census is not asserted here. Grouping by identical necessary tests reduces the 125 five-group templates to 73 distinct C<=2 test signatures.

## Reproduction and status

Python: [mass_p1_r5_affine_agent149.py](../sims/mass_p1_r5_affine_agent149.py), numpy; inherited generator, arbitrary-Q grid and exact row-dual functions are imported rather than copied. For each shape 0,1,2,3 run:
```sh
OPENBLAS_NUM_THREADS=1 python mass_p1_r5_affine_agent149.py --shape 0 --groups 3 --cmax 3 --require-closed
```
Replace 0 by the other shapes. Five-group exploration uses --groups 5 --cmax 2 --group-specs, without --require-closed until its full result is established. The exact branch revision 63e16609fbbbba9c406957b8b0bbee9815b4b75e includes the improved unified checker and push-triggered workflow; the local census used independent standalone copies of the same mathematical routines, not this exact Git blob. CI status must be matched by head SHA, not inferred from the local runs.

[MassP1Clause149.lean](../sims/MassP1Clause149.lean) is the narrow modular support implication. Local Lean 4.36.0-rc2 --trust=0 checks both declarations; each axiom report is [propext]. It is not a formalization of the inherited separator, template generation, or complete theorem.

Independent mathematical review and source/priority review pending. No new verified-original count. Continue the 125 five-group tests, then R6>=4 and larger strata. 
