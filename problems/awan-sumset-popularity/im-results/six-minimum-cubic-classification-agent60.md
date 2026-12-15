# Exhaustive six-minimum cubic exclusion at k=6 and k=7

Agent60, 2026-12-15. Author-level finite mathematical result, issue #5406. This is a new bounded-fan classification; independent review requested.

## Theorem and scope

For n=k-1=5 or 6, every actual generic saturated rank-two Farey minimum-fan cell with exactly six minimum sign classes, every retained Euler mask, h>=2 and proper integer deficit 0<D<G(0), has a full frozen level polynomial of degree n with no complex degree-three divisor.

All six dual-path types and the one branching type (up to extreme-basis reflection) are covered. Complete and incomplete masks, horizontal and nonhorizontal, are included. In particular the nonhorizontal six-minimum population has sharp prescribed-deficit frequency O(q^(k-2) h^(2k-6+eps)) by the previously established A138 scale assembly, with no coefficient-height condition. For horizontal cells A66 already supplies the sharp bound. This extends the earlier bounded-minimum classifications to the six-minimum n=5,6 population. It does not settle fans with seven or more minima or claim a new unrestricted exponent or original-solution count.

## Exhaustiveness of the finite model

Adapt the exact model of [A119](finite-geometric-quartic-agent119.md), in turn based on A7. The input is A7's smooth-minimal-fan theorem and the orientation-neutral Euler identity of A34. Orient at an anchor so its negative half-plane contains the minimum fan. The extremes form a unimodular basis; normalize them to (1,0),(0,1). Recursive mediant insertion between adjacent rays enumerates every possible fan with M=6. Reflection interchanging the two basis axes is an equivalence; the sorted list has seven types.

For each fan P, enumerate all occupied subsets of the 2M open row sectors with 3<=size<=k and including the all-negative anchor sector. Two sectors cannot suffice for M>=3: zero row sum forces opposite sectors, where the mediant corner is dominated by its parent. A set contained in M consecutive sectors is impossible since one ray evaluates with the same strict sign on all rows. Repeated original rows in a sector aggregate to their vector sum; the frozen arguments are linear in these aggregates. The formal row-sum-zero aggregate map is surjective, so no-factor statements on the aggregate chart lift to the full chart by adjoining independent variables. Omit the all-negative aggregate block using zero sum.

For each ordered pair p,q of distinct signed minimum rays, actual minimality at every anchor demands a row with max(0,z.p)>max(0,z.q). (If not, the positive corner of p is dominated by that of q; any negative q row is a common anchor.) In a sector this strict inequality is possible precisely when p is positive there and either q is negative there or p-q is positive on one of its boundary generators. Prune supports lacking a possible witness for any ordered pair. This is only a necessary condition, not a feasibility claim.

The linear arguments on a retained support are all singleton weights, two joins per triangle (a,b,a+b), and internal diagonal weights w(a)+w(b), except for the extreme edge. Join maximizers are constant on each sector because differences use minimum rays; hence each argument is an exact integral coefficient vector on the aggregate chart. The cutoff recursion imposes only the following necessary conditions, as in A119:

* Every singleton is on.
* For adjacent signed minima with incomparable positive supports, their sum of weights exceeds h (A50 adjacent obstruction). If the extreme positive supports overlap, their sum exceeds h (A7 extreme cancellation). Any form dominating one of these sums is off.
* Dominance is certified exactly by evaluating the coefficient difference on both boundary generators of every free sector block. Thus f>=g on the actual chart implies inclusion of f forces inclusion of g for each such certified dominance.
* A retained internal diagonal forces both joins of both incident triangles retained (A34).
* Identical linear forms have identical cutoffs.

Take transitive closure of these implications; propagate inclusion and exclusion, branch on every unassigned form, and discard contradictions. Every actual mask is retained. The model overcounts possible masks; no LP feasibility assumption is needed. The identically zero signed list is impossible for an actual cell by A34's nonzero-top theorem. The seven fans, supports and recursive mask branches are generated deterministically by the attached standard-library program. No random profile sampling is involved.

## Certificates

The exact certificate chain for each signed coefficient list is as follows.

1. Balanced adjacent star. Check a pair of occupied sectors separated by exactly one minimum-ray normal. Count retained projections of singleton/diagonal terms positively and retained join terms negatively. If this sum is zero, apply [A60's balanced-star theorem](balanced-adjacent-star-agent60.md), including its zero-first-jet cases. This certificate only needs to hold for actual cells represented by the finite model; it does not assert unrealizable patterns satisfy the geometric hypotheses.

2. General constant-line first or second jet. For a transfer between two aggregate row blocks, the projected argument vectors are integral two-vectors. Try directions perpendicular to a nonzero projected form or a difference of projected opposite-signed forms. If all nonzero scalar projections cancel in signed multiplicity, the full F(tw) equals F(0), a nonzero constant for a proper deficit. With lambda denoting the frozen forms and c their signed coefficients, compute the exact vector J1=sum c lambda(w)^(n-1) lambda. If nonzero, the t^(n-1) coefficient of F(tw+z) is nonzero and any nontrivial product would have t-degree at most n-2. Otherwise compute the quadratic form J2=sum c lambda(w)^(n-2) lambda^2. If its rank is >=3 over Q (hence over C), the t^(n-2) coefficient has a quadratic top part not expressible as a product of two linears, contradicting factorization as in the balanced-star proof. Both certificates retain total degree n and give absolute irreducibility. The matrix rank is exact fraction-free integer elimination.

3. Private binomial single or pair. Apply the exact rational certificate of [A60](private-binomial-monodromy-agent60.md) to the grouped list. A one-supported row in the evaluation row space, with a nonzero complementary moment, certifies a private singleton. Proportional nonzero columns of the relation space give a two-supported direction; a nonzero complementary top moment on the associated fixed-offset hyperplane certifies a private pair. This excludes every complex degree-three divisor. The moment probes are sufficient exact witnesses. They need not be a complete search in isolation.

4. Direct finite-field geometric irreducibility of the leading signed moment S_n. For some prime p not dividing n, find a smooth rational zero and a binary restriction with nonzero X^n coefficient whose affine univariate polynomial f has gcd(f,X^(p^j)-X)=1 for every 1<=j<=floor(n/2). A reducible degree-n polynomial has a factor of one of these degrees, so this is exact irreducibility over F_p. If S_n factored over F_p, the degree-n binary restriction would factor in positive degrees. An irreducible polynomial over F_p with a smooth rational zero is geometrically irreducible: otherwise its geometric factors form a transitive Frobenius orbit, and every rational zero is a common zero of the factors, hence singular (also true for repeated geometric factors). Reduction of normalized homogeneous factors in a valuation ring over p shows absolute irreducibility lifts to characteristic zero. It follows for the full F from its leading part. The fixed pseudorandom seed only locates candidate field witnesses; acceptance is exact and failure is never accepted.

The program can additionally try the single-hyperplane private criterion; no such fallback was needed in the six-minimum runs. Each unresolved case is a test failure.

## Complete local replay

Separate per-fan runs (no cross-fan deduplication) passed as follows. In the first table columns are total masks, star, first jet, second jet, private single, private pair, finite field.

| fan index | k=6 total | star | first | second | single | pair | field |
|---|---:|---:|---:|---:|---:|---:|---:|
|0|64684|41378|22945|0|317|5|39|
|1|64684|40743|23555|4|330|7|45|
|2 (branching)|10144|5065|5046|0|33|0|0|
|3|64684|41915|22381|11|325|1|51|
|4|64684|41803|22553|0|316|8|4|
|5|30144|19905|10105|0|122|0|12|
|6|30144|19075|10957|0|112|0|0|
|total|329168|209884|117542|15|1555|21|151|

| fan index | k=7 total | star | first | second | single | pair | field |
|---|---:|---:|---:|---:|---:|---:|---:|
|0|137218|105282|31341|0|551|5|39|
|1|137218|104897|31700|8|561|7|45|
|2 (branching)|45648|34640|10863|0|145|0|0|
|3|137218|106727|29868|15|556|1|51|
|4|137218|106505|30148|0|553|8|4|
|5|82896|66093|16495|6|290|0|12|
|6|82896|65133|17481|2|280|0|0|
|total|760312|589277|167896|31|2936|21|151|

All 1,089,480 finite masks accepted, zero unresolved. These are counts of the defined overapproximation, not counts of actual cells. Reproduce with sims/bounded_fan60.py 5 or 6 (or pass an individual fan index). The program asserts the per-fan totals and no unresolved cases. The inherited analytic dependencies and the new sufficient criteria still need independent review; no original open-problem solution is claimed.
