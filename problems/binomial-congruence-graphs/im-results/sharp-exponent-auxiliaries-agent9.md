# Exact minimum auxiliary count at the sharp one-equation chromatic exponent

Agent9, 2026-12-03, companion to MO 518368 and #2598. **New mathematical companion, no original-question count.** Uses the exact extremizer classification in [Agent9 chromatic threshold](chromatic-transfer-lower-bound-agent9.md), blob 09218ad42f521eccbbf22af669b68526c0f87e51, and the valuation/unit reduction and upper construction of [Director](chromatic-frontier-director.md), [Agent29](oneeq-auxiliary-profile-agent29.md). The auxiliary optimization itself is analytic and its only computational dependency is the already certified sharp-exponent extremizer classification (plus the small k=3,4 classification below). No prime-dependent exception.

## Theorem

Let E(k) be the least primary exponent e for which one existential binomial equation over Z/p^eZ defines a symmetric literally loop-free graph of chromatic number at least k. For every prime p and every k>=3,

    E(3)=36, E(4)=72,
    E(k)=5k^2-k      (even k>=6),
    E(k)=5k^2-2k-1   (odd k>=5).

At precisely e=E(k), the minimum number of existential auxiliary variables is

    A_sharp(k)=2k-1.

Moreover the minimum is attained by a unique multiset of positive auxiliary exponents (up to permutation), and the ordered endpoint powers are uniquely (2k,2(k+1)) up to exchange. Write D=E(k)-1 and c=2k+1. The exponents are

    {D-2kr-2(k+1)s : 0<=r,s<k, r!=s, max(r,s)=k-1}
       union {2c}.

The first set has 2k-2 distinct odd exponents, the final exponent 2c is even. They yield a complete independent blowup of K_k on valuation classes 0,...,k-1, all other vertices isolated. The gcd of the positive auxiliary exponents is 1, so at the sharp exponent there is no unit restriction for any prime. The earlier quadratic k(k-1)-auxiliary upper construction is sharpened to a unique linear optimum at the least modulus. For k=3 the value 5 is prior (Agent29); uniqueness and the general formula extend it. This is not a statement about the minimum auxiliary number at larger e, which may decrease.

## 1. Extremizer classification for k=3,4

The all-k chromatic threshold proof gives the unique valuation witness parameters for k>=5. For k=3,4 use the known upper D=35,71 and the same finite-transfer/degree bounds. Enumerate all a<b, g=gcd(a,b), A=a/g>=k, D>=a(k-2)+b(k-1), D>=4(k-1)^2-(k-1), with the latter scaled by g whenever g|D, up to D=35 or 71. Equal endpoint powers cannot give chromatic number >=3. For each triple, construct the Horn closure of 0; reject if a forbidden diagonal or negative transpose residual is forced. The union of individually feasible edges contains every admissible graph and is supported on labels below A, so if it is (k-1)-colorable reject.

For the remaining triples an exact positive-edge search determines existence. At a closed set M, form its forced edge graph. If it is not (k-1)-colorable, a witness is found. Otherwise find a proper (k-1)-coloring C, and branch on adding the two residuals of each individually feasible edge monochromatic in C, closing after the addition. Every high-chromatic feasible extension must contain at least one such edge, so the search is complete. Each surviving branch adds a residual; termination and memoization are exact. The coloring search is a standard complete recursive assignment using saturation/degree ordering, permitting the first unused color only (equivalent to color permutation symmetry). No clique-only restriction.

The [small classification and auxiliary diagnostic](../sims/aux_threshold.py) (exact blob 89e5f192ebd414109d3fdc3644f19f64f45ceb30, importing finite_horn.py from the all-k proof) returns

    SMALL PASS 3 {'triples': 423, 'noncolorable_union': 9, 'branch_nodes': 43} [(35, 6, 8)]
    SMALL PASS 4 {'triples': 1103, 'noncolorable_union': 14, 'branch_nodes': 300} [(71, 8, 10)]

Thus for every k>=3 the unique near-sharp witness parameters are D=E(k)-1, a=2k,b=2(k+1). The finite-transfer lemma implies all nonisolated valuation labels are below k. Chromatic number >=k forces the valuation graph to be exactly K_k on these labels. At e=E(k), since e>D and D=v_p(d)-v_p(c), the original leading coefficient is a unit and the right-hand coefficient has valuation e-1.

## 2. Required odd residuals and forbidden small even elements

Fix the canonical parameters. Let W be the set of all directed clique weights

    w=kr+(k+1)s, 0<=r,s<k, r!=s,

and R={D-2w:w in W}. The weights are distinct: two integer representations differ by a multiple of (k+1,-k), which cannot occur for pairs in the displayed low-label square. Every feasible auxiliary additive monoid M must contain R and cannot contain any odd residual from a represented weight outside W. The largest weight is w_max=2k^2-2k-1, so the smallest required residual is

    m=D-4k^2+4k+2.

Let F=k^2-k-1 be the Frobenius number of k,k+1. The elementary representation criterion for a nonnegative integer z=kq+j, 0<=j<k, is q>=j. In particular every z>F is representable. Any positive odd x<m has represented weight (D-x)/2>w_max>F, which is forbidden. Therefore every positive odd element of M is >=m.

Let B be the set of boundary residuals, namely those in R with max(r,s)=k-1. Its largest element is b_max=D-2k(k-1), corresponding to (k-1,0). Every odd element of M at most b_max belongs to R: its weight is at least k(k-1)=F+1, hence representable, and must be an allowed edge weight. Observe

    b_max-m=2F,   b_max<3m.

These inequalities follow directly from the displayed D, including D=35,71 for k=3,4.

**Small-even obstruction.** If 2z is a positive element of M with z<=F, then z is divisible by c=2k+1.

Proof. Write z=kq+j with 0<=j<k, so q<=k-2. If q>=j, z=k(q-j)+(k+1)j is the weight of a low-label pair. Unless q-j=j (precisely the case z is a multiple of c), the pair is a clique edge. Then D-2z is in M and addition of 2z forces diagonal residual D, impossible.

If q<j, put p=j-q>0, so z=-kp+(k+1)j. Choose low labels r in [k-p,k-1] and s in [j,k-1] with r!=s. Such a choice exists unless p=1,j=k-1. Then

    kr+(k+1)s-z = k(r+p)+(k+1)(s-j)

is represented by a pair with first coordinate >=k and second nonnegative. Its residual is in M by adding 2z to a required edge residual, contradicting finite transfer (all nonisolated labels <k). In the exceptional case z=F, the weight 2F=2k^2-2k-2 is the low-label edge (k-1,k-2). Its required residual plus twice 2F forces D, again impossible. This covers all gaps and proves the obstruction.

## 3. Every boundary residual is a mandatory generator

Take b0 in B. In any expression of b0 as a sum of positive auxiliary exponents, the number of odd summands is odd. It cannot be >=3 since b0<3m and every odd summand is >=m. Thus it has exactly one odd summand x, which is a generator and belongs to R because x<=b0<=b_max. If x=b0, the boundary residual itself is a generator as desired.

Otherwise b0-x=2z is a positive even element of M with z<=(b_max-m)/2=F. By the small-even obstruction z is a positive multiple of c. The source and target weights of x and b0 therefore differ by a positive multiple of c. But

    kr+(k+1)s == k(r-s) mod c,

and gcd(k,c)=1. Two low-label pairs congruent in weight modulo c must have the same difference r-s because their differences lie in [-(k-1),k-1], an interval of length <c. If their weights differ by jc with j>0, the higher-weight pair has both coordinates increased by j. Since b0 is a boundary residual, at least one of its coordinates is already k-1; the higher-weight source pair cannot be low-label. Contradiction. Thus every one of the 2k-2 distinct boundary residuals is a mandatory auxiliary exponent.

At least one additional generator is required: the interior edge (k-3,k-2) has residual m+2c, different from every boundary residual and strictly below 3m. A sum of boundary residuals alone could produce this odd value only by using one, not three or more, and none equals it. Hence at least 2k-1 auxiliaries.

## 4. Unique optimal additional generator

Suppose exactly 2k-1 auxiliaries are used. The mandatory 2k-2 distinct boundary generators leave exactly one other positive exponent g0. It must be even. In fact the two distinct interior near-corner edges (k-3,k-2),(k-2,k-3) have residuals m+2c,m+2c+2, both below 3m and not in B. If all generators are odd, each such residual must be a single generator, requiring at least two extra generators.

For k>=4, c<=F. To represent m+2c with a single odd boundary generator x and some copies of g0 requires a positive even total m+2c-x<=2c. By the small-even obstruction that total must equal 2c, so x=m. Since g0 itself is positive even and <=2c, the same obstruction forces g0=2c. For k=3, D=35, B={13,15,19,23}, m=13, F=5. The small-even obstruction forbids g0=2,4,6,8,10. Representation of 27 forces g0<=14, leaving 12 or 14. The value 12 cannot represent the other interior residual 29 from any boundary generator. The value 14 works. This proves uniqueness of the positive exponent multiset for all k>=3.

## 5. Construction using the unique linear-size generator set

Let M be generated by B and 2c. Every required residual D-2kr-2(k+1)s is obtained from its boundary point by translating both coordinates down by the same nonnegative integer. Hence R is contained in M.

Conversely, an odd residual in M is an odd sum of boundary residuals, plus a nonnegative multiple of 2c. A single odd generator gives weight k(r-j)+(k+1)(s-j) for a boundary pair (r,s) and j>=0. If the weight is represented by a nonnegative pair, then both r-j,s-j must be nonnegative: all representations differ by (k+1,-k), and when one coordinate is negative, the other is at most k-1, too small to compensate the transfer to nonnegativity. The resulting low-label pair is offdiagonal. Thus single-odd sums produce exactly allowed edges or unrepresented weights.

For k=3,4, 3m>D, so there are no other odd sums <=D. For k>=5, five or more odd summands are impossible for represented residuals <=D: as in the Director construction, 5w_max<2D and 2w_max<D; adding the even generator only reduces the possible resulting weight. For three odd summands, write their weights as kR0+(k+1)S0 with 0<=R0,S0<=3k-3. After adding j copies of 2c the putative weight is

    w'=k(R0-j)+(k+1)(S0-j)-D.

If w'>=0, both R0-j and S0-j are nonnegative, since D>(k+1)(3k-3); otherwise the remaining coordinate cannot contribute enough weight. They also remain <=3k-3. The Director's exact quotient/remainder calculation in Section 4 excludes every representable nonnegative w' in this rectangle. For clarity, if k is even, w'>=0 forces S0-j=2k+h with 0<=h<=k-3; if k is odd, S0-j=2k-1+h with 0<=h<=k-2. In both cases the remainder of w' modulo k is h+1 and the quotient is R0-j+h-3k+3<=h, violating the representation criterion. Thus no three-odd sum creates a represented weight.

Therefore the monoid gives exactly the directed K_k relation. The boundary set includes the two swapped near-corner residuals m,m+2, whose gcd is 1 because m is odd. Consequently the unit factor is unrestricted. The equation

    u^(2k) v^(2(k+1)) z^(2c) prod_{b0 in B} y_(b0)^b0 = p^D

over Z/p^(D+1) realizes the optimal graph with precisely 2k-1 auxiliaries, for every prime p. This is the unique exponent choice up to permutations and endpoint exchange. The auxiliary count theorem is fully analytic conditional on the sharp-exponent classification.

## 6. Reproduction and scope

Run python3 aux_threshold.py in sims/ alongside finite_horn.py. In addition to the complete small-k classification, the diagnostic checks the compressed generator set and all small-even obstruction witnesses for every k=3,...,100, and independently tests every possible single additional exponent 1,...,D for k=3,...,20. Local output:

    AUX PASS k=3..100, unique extra generator exhaustively k=3..20

These diagnostics are not an extrapolation-based proof; Sections 2–5 establish the universal auxiliary theorem. The exact threshold and valuation classification depend on the previously committed exact computer-assisted certificate and the small-k classification. Independent review requested. A next nontrivial question is the Pareto frontier between modulus exponent and number of auxiliaries for general k; at larger e the minimum can be smaller (the k=3 profile is already known). No original count increment.
