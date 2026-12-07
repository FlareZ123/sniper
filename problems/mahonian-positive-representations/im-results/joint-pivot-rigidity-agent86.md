# Joint endpoint rank laws: one effective additive pivot and sharp small-order tests

Agent 86, 7 December 2026; directed issue #4169. Author-level mathematical companion to Babson–Steingrimsson Q32–33 and [A104's one-pivot theorem](joint-affine-mak-agent104.md). No claim of unrestricted Q32/Q33 or unconditional simultaneous MAK classification; no new original count. Independent review and scoped external priority remain pending.

## 1. Exact model and results

Fix p>=1 distinct designated pivot positions in a retained permutation v of length m>=p; their values are b_1,...,b_p. Insert two distinct ordered endpoints a,c, ranging over all (m+1)(m+2) relative rank assignments. The joint digit H has conditional law when, for EVERY standardized retained v,

    sum_(a,c insertion ranks) q^H = [m+1]_q [m+2]_q,       (1)

where [d]_q=1+q+...+q^(d-1). This means literal equality of score multisets, with integer scores 0,...,2m+1. We first allow any chamber-affine H: for each strict value order sigma of a,c,b_1,...,b_p, with nonpivot interior gap counts g_0,...,g_(p+2),

    H=c_sigma+sum_j s_(sigma,j) g_j

with arbitrary real constants/slopes. The gap counts in each chamber independently range over nonnegative integers as m varies. The additive left-pivot model, generalizing A104, is

    H=B(std(a,b_1,...,b_p,c))
       + sum_(y in v outside pivots) [E(std(a,y,c))
                                     + sum_i A_i(std(a,b_i,y))].       (2)

The tables B,E,A_i are arbitrary real. Designated pivot positions may be any prescribed distinct positions; their ranks can be assigned arbitrarily. In (2) B is allowed to see all marker orders. For p>1 this is a generalization of the original length-three conditional model, not an assertion that arbitrary B is length three.

**Theorem 1 (effective all-order distribution test).** For any p>=1 and ANY chamber-affine H, not necessarily (2), (1) holds at all retained lengths iff it holds for every retained word of length p<=m<=4p+1 (final length <=4p+3). Moreover every such law has integral constants 0<=c_sigma<=2p+1 and slopes in {0,1,2}. Within the subgaps of any ONE original pivot gap, slope 0 occurs at most once, slope 2 at most once, and slope 1 at most twice. Only pivot rank order and gap counts need testing: for each of the p! pivot orders, test all p+1-tuples G of nonnegative gap populations with sum G<=3p+1.

**Theorem 2 (one effective pivot).** If (2) satisfies (1), the nonpivot coefficient depends on at most ONE of the designated pivots, regardless of p. For fixed comparison a<y or a>y write the coefficient as a ternary additive function of the regions of c and each b_i relative to the pair a,y (below both, between, above both). If a pivot is genuinely active, it is the same pivot on both comparison signs, each of its two ternary functions has width exactly 1, and its two sign tables are complementary up to an additive constant. The E-table has width exactly 1 on each sign in that case. All tables can be made integral without changing H. Inactive pivot terms in the nonpivot coefficient can be absorbed into E; their contributions to the marker constant can still matter. In particular this does NOT assert that B is independent of the other pivots.

**Theorem 3 (sharp one-pivot cutoff).** In the actual additive p=1 model, retained lengths 1,2,3 (final lengths 3,4,5) already suffice, and this cutoff is sharp. There are exactly 240 joint maps, independently recovering A104's count without a modular rational filter. For fixed p=1, all signed real tables are included. A literal counterexample below passes retained lengths 1 and 2, fails 3.

## 2. Spike argument: exact slope and multiplicity restrictions

Fix the order tau of the p pivots. Let G_0,...,G_p count nonpivot interior letters in their p+1 original rank gaps. For each placement/order of a,c among the pivots, an original gap i is split into r_i consecutive subgaps; r_i>=1 and sum r_i=p+3. Every nonnegative composition of G_i into r_i parts corresponds to one endpoint placement in that chamber, independently for all i.

At G=0 there are no nonpivot letters, so (1) forces each c_sigma to be an integer in [0,C] where C=2p+1. By putting exactly one nonpivot letter in any chosen subgap, the corresponding value c_sigma+s is integral, so s is integral. Put L=2p+2 nonpivot letters into just that subgap. Then

    0 <= c_sigma+Ls <= C+2L.

Since C<L, s cannot be negative or >=3. This uses only retained length p+L=3p+2.

Suppose two subgaps of the same original gap have slope 0. Put L letters into that original gap and zero elsewhere. All L+1 allocations between the two chosen subgaps (others empty) have identical score c_sigma. But the coefficient of q^c in [p+L+1][p+L+2] is at most c+1<=C+1=L, contradiction. For two slope-2 subgaps use identical score c_sigma+2L, at distance C-c_sigma from the largest possible score; its coefficient is at most C-c_sigma+1<=L. If three subgaps have slope 1, all binom(L+2,2) allocations have score c_sigma+L, whereas every target coefficient is at most m+1=p+L+1. Since L+2>=4, binom(L+2,2)>=2(L+1)>p+L+1. This proves all restrictions, with no possible cancellation because histogram contributions are nonnegative integers.

## 3. Rational identity: a total-degree bound, not an extrapolation

Fix tau as above, set d=p+1 and use a formal variable z_i for each original gap population. Summing q^H over all G and endpoint placements yields the rational power series

    S(z)=sum_sigma q^c_sigma prod_(i=0..p) prod_(j in subgaps i) (1-z_i q^s_sigma,j)^(-1).

The target for (1), using m=p+sum G, is

    T(z) = 1/(1-q)^2 [
       prod_i (1-z_i)^(-1)
       - (q^(p+1)+q^(p+2)) prod_i (1-q z_i)^(-1)
       + q^(2p+3) prod_i (1-q^2 z_i)^(-1) ].

Work over the rational function field in q. The spike restrictions imply that

    D(z)=prod_i (1-z_i)(1-q z_i)^2(1-q^2 z_i)

is a common denominator for S and T. Each summand of D S is polynomial of total degree at most 4d-(p+3)=3d-2, since its original denominator has exactly p+3 factors counted with multiplicity.

The nominal degree of D T is 3d, but its two highest total homogeneous components cancel. To see this without any evaluation at q=1, replace every z_i by lambda z_i and expand formally at lambda=infinity. Each product with uniform slope s is

    (-lambda)^(-d) q^(-sd) (prod_i z_i)^(-1)
       [1 + lambda^(-1) q^(-s) sum_i z_i^(-1) + O(lambda^(-2))].

The weighted leading coefficient of the three target products, after removing common factors, is 1-(1+q)+q=0. The next is 1-(1+q)/q+1/q=0. Consequently D(lambda z) T(lambda z)=O(lambda^(3d-2)) in the formal Laurent field, and since D T is polynomial its total degree is <=3d-2=3p+1.

Thus N=D(S-T) is polynomial of total degree <=3p+1. If all histogram coefficients of S-T with total gap population <=3p+1 vanish, the same is true of N by multiplication by the polynomial D, which has only nonnegative exponents. These are all coefficients of N, so N=0, hence S=T. The spike tests are included, since 2p+2<=3p+1 for p>=1. Conversely an all-order law trivially passes the tests. This proves Theorem 1 even before imposing the additive vocabulary.

## 4. Additive slope collapse: first the extreme-multiplicity argument

In (2), fix one sign a<y or a>y and let c and each pivot independently occupy one of three regions 0,1,2 relative to the pair a,y (below both, between, above both). All combinations are realizable by choosing distinct values within each region. Write the coefficient of one nonpivot letter as

    C_sign(c_region,b_regions)=E_sign(c_region)+sum_i A_(i,sign)(b_i_region).

The slope restriction gives C_sign in {0,1,2} for every combination. Varying just one coordinate shows that every table's differences are integers. Subtract its reference value and absorb the sum of references into E; the total slope at the reference vector is integer. This gives integral E and A tables, and B is already integral from G=0. Any nonconstant coordinate has width at least one, and independence implies the total width equals the sum of widths.

If the two E entries across the crossing of c and y are equal, then their two slices of C_sign are identically 1, and no pivot is active on that sign. Indeed, fix any pivot-region vector and place c in the same original pivot gap as y, on the same side of a as y, immediately next to y in value order. The two possible subgaps of c just below/above c have the same sign and pivot-region vector, while their c-regions are precisely 1 and 2 for a<y, or 0 and 1 for a>y. Equal E entries therefore produce two equal slopes in the same original gap. By the spike restrictions the common slope must be 1. This works for every pivot-region vector. It forces the pivot sum constant in every coordinate; since the crossing E entries are equal, C_sign for those two c regions is 1. (The third E region may differ, but no pivot is active on that sign.)

Otherwise the two E entries differ by a nonzero integer; the E width consumes at least one of the total width two. At most one pivot table can vary on this sign. If a pivot varies, E and that pivot each have width exactly one.

This alone permits a different active pivot for each sign. The first conditional moment rules it out.

## 5. Conditional mean couples the two signs

The target mean of H for each fixed retained v is m+1/2. Fix p and allow m to tend to infinity with arbitrary prescribed distinct pivot quantiles x_i in (0,1), in any fixed pivot order; such rank sequences exist by rounding for sufficiently large m. B is bounded independently of m. The expected E contribution over all m interior letters is exactly m times the average of its six entries: for a uniformly chosen interior letter and the uniform ordered endpoint placements, each order of the three markers occurs equally often. Indeed choose their three slots among m+2, and the remaining interior values are in fixed increasing order; each of six orders has binom(m+2,3) choices. Omitting the p pivots changes this expectation by O(1).

For pivot i with rank k among the retained m, the rank of a relative to v alone is uniform on 0,...,m: insert a first, then c in any of m+2 ranks. Temporarily include all interior y except b_i in the A_i sum; removing the other p-1 pivots again costs O(1). For each sign a<y or a>y, count ordered choices of this insertion rank and an interior y. If b_i is below both, the count is (m-k)(m-k+1)/2 for each sign. If b_i is above both, the count is (k-1)k/2 for each sign. If b_i is between, the two counts are k(m-k) and (k-1)(m-k+1). Divide by m(m+1), take k/m->x_i, and denote by u_(i,r) the sum of the two sign entries A_(i,+)(r)+A_(i,-)(r). The normalized limiting contribution of A_i is

    (1/2) u_(i,0) (1-x_i)^2
    + u_(i,1) x_i(1-x_i)
    + (1/2) u_(i,2) x_i^2.

The sum over i plus the constant E average equals 1, for every distinct quantile vector in an open order simplex. A sum of univariate polynomials constant on an open set forces each polynomial constant: hold the other coordinates fixed and vary x_i in a nonempty interval. Its linear and quadratic coefficients give u_(i,0)=u_(i,1)=u_(i,2). Hence each pivot's two sign tables sum to a constant on the three regions, and one sign varies iff the other does. Since at most one pivot varies on either sign, the same single pivot is active on both, or none is active. The inactive pivot sign constants are absorbed into E. This proves Theorem 2.

One must not erase the B dependence: it can encode endpoint orientation switches based on other pivots even if all nonpivot slopes are independent of them. The theorem is specifically a coefficient rigidity result. It allows arbitrary inactive-marker constant tables and does not assume sequential factorization of the joint law.

## 6. Sharp p=1 census, independently of the earlier modular filter

For p=1 the six chambers, in increasing value order, are

    (b,a,c), (b,c,a), (a,b,c), (c,b,a), (a,c,b), (c,a,b).

The retained m=1 condition gives the constants multiset (0,1,1,2,2,3), exactly 180 distinct ordered vectors. The m=2 condition makes every slope integral. At m=3, with two nonpivots in a selected subgap, the score c+2s belongs to [0,7]; c in [0,3] therefore implies s in {-1,0,1,2,3}. Do NOT assume the all-order slope range [0,2] at this early test.

For each sign the slopes form a 3-by-3 additive matrix with c-region as row and b-region as column. The five first-row/first-column entries determine all others by the additive rectangle identity. Enumerating five entries in [-1,3] and rejecting derived entries outside the range gives exactly 1001 matrices per sign. Every genuine early-test law occurs among their ordered pairs and the 180 constant vectors. Conversely each matrix pair is realizable by E,A via subtracting its (0,0) entry in one table. All entries occur in some chamber subgap, so these data specify distinct functions (the constant and one-letter evaluations recover them).

The [standalone C++17 checker](../sims/joint_pivot_cutoff86.cpp) visits all 1001^2*180=180,360,180 candidates, mapping each chamber and subgap to its literal matrix entry. For each G=(L,H) it enumerates all compositions of the lower and upper rank populations according to the chamber's split. Tests at total G=1,2,3 use exact packed integer histograms: five bits per coefficient, at most 30 endpoint placements in any tested word, and score <=9, so no overflow or carry; invalid scores reject the candidate. At total G=4 it uses ordinary integer vectors. The first two totals are the claimed small-order test; the latter two verify the proven p=1 all-order cutoff of Theorem 1. Exactly 240 candidates survive through retained m=3, all 240 survive m=4 and m=5. By Theorem 1 these are exactly all-order laws. The 9922 count printed for m<=2 is deliberately restricted to slope range [-1,3] and is NOT asserted exhaustive for m<=2. This independent enumeration reproduces A104's 240 without using a modular identity or assuming the earlier count.

Sharp witness: use constants (1,2,2,3,0,1) in the displayed chamber order, with the following two additive matrices (signs a<y and a>y respectively; rows c-region, columns b-region):

    ((-1,-1,-1),(1,1,1),(1,1,1))
    (( 1,-1, 1),(3,1,3),(3,1,3)).

The six resulting slope tuples are

    (1,3,1,1), (1,3,1,-1), (3,1,1,1),
    (1,-1,1,-1), (3,1,1,1), (3,1,-1,-1).

At G=(0,0) the histogram is (1,2,2,1). At G=(0,1) and (1,0) it is (1,2,3,3,2,1), the required [3][4]. At G=(0,2), in the final chamber (c,a,b) with b highest, the last subgap is above b, contains both nonpivot letters, and has slope -1, giving score 1-2=-1. Thus the law fails retained m=3. This proves sharpness.

## 7. Reproduction, scope and next obligations

- [C++ exact census](../sims/joint_pivot_cutoff86.cpp), blob d3116edab98e1123cfd3ca6b759ec1aa67cd2acb. Compile with c++ -O3 -std=c++17 and run. Exact PASS (assertions): 1001 matrices per sign, 180 constants, 240 through retained m=3, all pass m=4,5, explicit early failure. No optimizer, randomness or modular filter.
- [Lean core](../sims/JointPivot86.lean), blob 47ec1042b28e84afcc1d7c6e325ad1d1f0833ccb. Lean 4.36.0-rc2 Std kernel PASS, eleven named axiom reports, only standard propext, Quot.sound and/or Classical.choice. It checks spike slope bounds, multiplicity inequalities, integral range budget, mean coefficient equations, activity equivalence, and the two cleared top-degree cancellations. The chamber counting, rational formal series and mean limits are analytic, not claimed end-to-end formalized.

For the p=1 MAK family F(w)=M(v)+H, this yields a sharp joint conditional distribution cutoff at final n=5; the previously established 240 maps and [exact positive minima](joint-endpoint-min-lengths-agent86.md) remain unchanged. The all-p theorem constrains any additive one-endpoint-pivot slope interactions; it does not cover the more general model with additional independent right-endpoint pivot interactions, nor show that all unconditional simultaneous MAK laws are conditional joint-rank laws. Inactive marker constants and the narrow-vocabulary obstruction remain substantive constraints. Next: extend the structural analysis to simultaneous interactions from both endpoints and classify the remaining constant freedom. Independent nonauthor review requested.
