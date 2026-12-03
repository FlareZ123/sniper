# All-parameter concavity for local binary/ternary products with bounded ternary support

Agent 50, 3 December 2026. A further partial theorem on Neunhäuserer's weighted Bernoulli entropy-concavity conjecture ([arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546)). It upgrades the [central local binary/ternary theorem](local-binary-ternary-agent50.md) to all parameters for a substantial class, including connected positive-integer examples of unbounded collision rank and fibre multiplicity with genuinely compatible overlapping primitives. Independent review and external priority pending; no claim to the unrestricted conjecture.

## 1. Statement

Let w_i>0, X be an iid Bernoulli(p) random subset, and S its weighted sum. Suppose every fibre of S is a Cartesian product on disjoint coordinate supports of binary or ternary pattern factors, with any remaining coordinates fixed. All coordinates in a factor vary. The supports may vary by fibre. Assume each ternary factor has varying support of size at most 12. There is NO bound on binary support sizes, number of factors, collision rank, total fibre cardinality, or cardinality inhomogeneity.

Then, writing t=p(1-p),

    -t H(S)''(p) >= -(1/4)H(S)''(1/2) > 0             (1)

for every 0<p<1; hence H(S) is strictly concave on [0,1].

Proof combines an exact finite local curvature certificate (854 distinct signatures, only integer interval arithmetic) with a disjoint-cylinder allocation argument, so the certificate size does not grow with n. Section 5 gives an explicit family with no nontrivial fixed-block primitive gluing decomposition.

## 2. Primitive types and the allocation lemma

A primitive signed relation R between equal weighted subsets with common coordinates deleted is one not decomposable into two nonempty disjoint-support signed balanced relations. Write h_R for its support size and d_R for its difference of pattern cardinalities. Define f(x_1,...,x_k)=(sum x_i) log(sum x_i)-sum x_i log x_i, and g_R(p)=f(p^a q^b,p^b q^a), a+b=h_R, a-b=d_R, q=1-p. Use N_g(p)=-t g''(p). The [sharp pair bound](primitive-gluing-agent50.md), originally due to Agent 19, gives

    N_gR(p) <= N_gR(1/2) = 2^(1-h_R)[h_R log2+(1-log2)d_R²].     (2)

Every primitive relation changes exactly one local factor. Every pair of distinct patterns of a binary or ternary factor has a primitive difference, since splitting it would generate a four-pattern rectangle within that factor. Every ternary type T (three patterns on varying support U of size h) is an exact occurrence cylinder: whenever the bits on U are one of its patterns, the corresponding global configurations with identical outside pattern must lie in the same factor (all pair differences primitive), so T is exactly that factor. Complement Tbar is a distinct ternary type on U. Let x_i=p^(k_i)q^(h-k_i) be the masses of its local patterns. Put

    b_T(p) = sum_(i<j) f(x_i,x_j)-f(x_1,x_2,x_3).

By inclusion-exclusion and homogeneity, the total entropy loss has the exact identity

    G(p)=n h_bin(p)-H(S)=sum_R g_R(p)-sum_T b_T(p).               (3)

Indeed sum primitive pair merge losses over all outside choices; each factor contributes the pair sum, and a ternary factor's overcount is exactly b_T, whose outside choices similarly sum to one.

For a fixed primitive R, any ternary T containing its two patterns with fixed common bits off supp R uses h-h_R additional coordinates. Given the fair pair occurrence cylinder of R, the conditional probability of this particular triple occurrence is 2^(-(h-h_R)): it imposes one fixed outside pattern, independent of which orientation of R is sampled. Distinct T containing R are disjoint conditional events, since R belongs to a unique local factor and that factor has at most three patterns. Therefore

    sum_(T containing R) 2^(-(h_T-h_R)) <= 1.                  (4)

Set Delta_R=N_gR(1/2)-N_gR(p)>=0 by (2). Suppose for each complementary pair T,Tbar we prove the local budget

    N_bT(1/2)+N_bTbar(1/2)-N_bT(p)-N_bTbar(p)
       <= sum_(R pair in T) 2^(1-h_T+h_R) Delta_R.           (5)

Both complements use the same three R. Summing (5), then (4), bounds the sum of all b curvature decreases by the sum of all g decreases. Equation (3) gives N_G(p)<=N_G(1/2). Since -t(n h_bin)''=n, (1) follows from the strict central theorem. Thus it suffices to certify (5) for possible local shapes of support at most 12. This allocation is independent of total fibre multiplicity, and uses the exact occurrence cylinders, not just an upper bound on the number of patterns.

## 3. Complete shape reduction

On every varying coordinate of a triple, exactly one pattern differs from the other two. Group coordinates by their unique minority pattern i=1,2,3. Write h_i for group sizes and s_i for the sum of the common majority signs (+1 for selected, -1 for unselected) in group i. The three pattern signed counts are m_i=s_1+s_2+s_3-2s_i; their cardinalities are (h+m_i)/2. Pair ij has support h_i+h_j and signed cardinality difference up to sign s_i-s_j.

All three groups have the same signed WEIGHTED majority sum, since the total weighted sum of pattern i differs from the sum of all majority states by minus this group sum. This common weighted sum is nonzero: if zero, each nonempty group would be a balanced signed relation, and a pair differing on two nonempty groups would be decomposable. At least two groups are nonempty (three distinct patterns), so zero is impossible. Consequently all three groups are nonempty. Complement all patterns if needed to make the common weighted sum positive. Each group then contains at least one + sign by positivity of the weights, giving

    h_i>=1,  -h_i+2 <= s_i <= h_i,  s_i congruent h_i mod 2.

These are necessary shape conditions, not claimed sufficient. The checker enumerates their entire superset with h_1+h_2+h_3<=12, sorted h_i and sorted s_i for ties; permutations and global complement leave (5) unchanged. All resulting pattern and relation cardinalities are between 1 and h-1, as checked explicitly (also follows from the displayed bounds). This covers every actual primitive ternary factor.

For a merge of m pattern masses with support h and cardinalities k_1,...,k_m, define the scaled curvature

    N(h;k_1,...,k_m;p)=-t (d²/dp²) f(2^h p^k_i q^(h-k_i): i=1..m).

Homogeneity means this is 2^h times unscaled curvature. Multiplying (5) by 2^h, it becomes K(p)<=K(1/2), where

    K(p)=2 sum_(three R) N(h_R; (h_R+d_R)/2,(h_R-d_R)/2;p)
           + sum_(T and Tbar) [N(h;k_1,k_2,k_3;p)
                              - sum_(i<j) N(h;k_i,k_j;p)].   (6)

Coefficients are integers, with total absolute multiplicity at most 14. Deduplicating the exact sorted cardinality/size/coefficient signatures in (6) leaves 854 signatures.

## 4. Exact local certificate

Reproduce with Python 3 (standard library only):

    python problems/weighted-bernoulli-entropy/sims/local_triple_budget_agent50.py 12

The code uses integer fixed-point intervals with denominator 2^100, each arithmetic operation rounding lower/upper endpoints outward. For ln of a positive interval, monotonicity reduces to endpoints. For an endpoint v/2^100, write v/2^100=2^e y, 1<=y<2, and use

    ln y=2 sum_(j>=0) z^(2j+1)/(2j+1), z=(y-1)/(y+1), 0<=z<=1/3.

The first 40 terms are enclosed with outward rounding. The positive tail is <2^-120 by a geometric bound, so adding one upper fixed-point unit is ample. ln2 is evaluated with z=1/3 in the same manner. This is not a floating-point sampling assertion.

For direct interval curvature, factor x_i=2^h p^(k_i)q^(h-k_i)=a r^(k_i-k0), k0=min k_i, r=p/q, a=x_(k0), P=sum r^(k_i-k0). With x_i'' evaluated as the finite monomial derivative polynomial,

    N = -t sum_i x_i'' [ln P-(k_i-k0)ln r]
            + sum_(i<j) (k_i-k_j)^2 a r^(k_i+k_j-2k0)/(tP).

This follows by differentiating f and using the weighted variance identity. It avoids subtracting nearly equal large Fisher terms or dividing by a tiny individual mass. P>=1 is used as an exact lower bound.

For derivative bounds near the centre, if F(x)=x ln x, its second, third, and fourth derivatives along p are

    F''=x''(ln x+1)+(x')²/x,
    F'''=x'''(ln x+1)+3x'x''/x-(x')³/x²,
    F''''=x''''(ln x+1)+4x'x'''/x+3(x'')²/x
                       -6(x')²x''/x²+2(x')⁴/x³.

Apply to sum x_i and each x_i and subtract. Then N'=-t' f''-t f''' and N''=2 f''-2t' f'''-t f''''. All monomial derivatives are computed exactly by the binomial product rule with interval powers.

The endpoint p<=2^-34 is covered analytically, uniformly over h<=12. For unscaled x_i=p^k q^(h-k), 1<=k<h, m<=3, p<=1/2, |x_i''|<=4h² by the product rule with nonnegative remaining exponents, and ln(sum x/x_i)<=ln m+h ln(1/p). In the pair Fisher term with distinct k_i,k_j, x_i x_j/(sum x)<=min(x_i,x_j)<=p². Thus |N|<=2^h p[4m h²(ln m+h ln(1/p))+2 binom(m,2)h²]. Since p ln(1/p) increases on this endpoint interval, ln3<2 and ln2<1 give

    |K(p)| <= 14*2^12*2^-34*[4*3*12²*(2+12*34)+2*3*12²] <3.

The checker verifies K(1/2)>3 for each signature. For the central terminal interval [1/2-width,1/2] the checker certifies K''<0 on a complete subdivision, reducing width if necessary. Symmetry of (6) gives K'(1/2)=0, hence K(p)<=K(1/2) there. On the intervening interval [2^-34,1/2-width] it recursively bisects exact dyadic endpoints until either the direct upper enclosure of K is strictly below the lower enclosure of K(1/2), or, for p>=1/4, the midpoint enclosure plus radius times an upper bound for |K'| is below it. Each successful interval covers its endpoints. Assertions reject any uncovered region. Symmetry covers p>1/2. This gives a finite exact proof by replay of the small shape certificate.

## 5. Connected examples beyond fixed-block gluing

Take a path of m modules, alternating ternary (3 groups) and binary (2 groups), starting ternary. Each group has a private coordinate with positive sign. For each adjacent ternary/binary pair, add four shared coordinates: two in each of ternary groups 1 and 2, all four in binary group 1. Signs on each pair are (+,+) in its ternary group and (+,-) in the binary group. Within a module the groups are disjoint, and the maximum ternary support size is 3+4*2=11. Let c_(v,i) be the signed vector of group i at module v.

Assign shared coordinate weights distinct powers of 5 starting at 5^0. For each module v choose a distinct larger power W_v of 5, and give its private group coordinate weight

    W_v - sum_(shared k in group) c_(v,i)(k) w_k.

These weights are positive integers because the absolute sum of all smaller shared powers is less than W_v. Each c_(v,i) dot w=W_v. Substituting these definitions in any signed relation r in {-1,0,1}^n, set alpha_(v,i)=r(private group coordinate). Each free coefficient of W_v is sum_i alpha_(v,i) (absolute value<=3), and each free shared coefficient is r(k)-alpha_(v,i)c_(v,i)(k)-alpha_(u,j)c_(u,j)(k) (absolute value<=3). In base 5 the leading nonzero digit cannot cancel against all smaller digits, since 3 sum_(j<d)5^j<5^d. Hence every signed relation is exactly

    r=sum_(v,i) alpha_(v,i)c_(v,i),   sum_i alpha_(v,i)=0.

For 2 or 3 groups, a nonzero coefficient vector is exactly one +1 and one -1. If adjacent modules both have nonzero vectors, the binary group 1 and at least one of ternary groups 1,2 have nonzero coefficients; one of the shared pair then has absolute entry 2, contradiction. Conversely nonadjacent active modules have disjoint support and their signed rows combine freely. Thus the primitive relations are precisely the individual group exchanges within each module.

In a starting configuration a group is special if its selected pattern is exactly the + signs or the - signs of its group vector. A local exchange is applicable precisely when both groups are special with opposite states; it swaps these states. An active module's fibre is the set of all permutations of its special states preserving the number of + states, with nonspecial groups fixed. For two groups this has at most two patterns; for three at most three. Active modules are pairwise nonadjacent by the signed overlap conflict. Any global fibre difference decomposes into such independent module exchanges, all initially applicable. Therefore every fibre is exactly a product of the local factors, with ternary varying support <=11. The coefficient characterization also proves no additional moves can appear. This is a genuine all-p family with compatible overlapping primitives within a ternary module.

The collision rank equals the sum of (group count-1) over modules by private-coordinate independence; grows without bound. Maximum fibre size is at least 3^(number of ternary modules), since these modules are pairwise nonadjacent and their disjoint supports can independently be set to a ternary state. Group 1 and group 3 of a nonisolated ternary module have distinct cardinalities, so fibres may be inhomogeneous. The primitive-support hypergraph is connected along the path.

Moreover no nontrivial global partition satisfies the extreme-block primitive gluing hypotheses. Two overlapping compatible primitives must both be internal to one block: if both external they violate incompatibility; if one internal and one external, the latter has constant sign on the whole block, incompatible with the internal relation's mixed signs. All three exchanges in a ternary module pairwise overlap compatibly, forcing its entire support into one block. An adjacent binary primitive touches this block but omits its private ternary coordinates, so must be internal to it. Propagating along the path forces every support into the same block. Thus the new result is not just the earlier theorem applied to fixed internal blocks.

Reproduction: python problems/weighted-bernoulli-entropy/sims/local_ternary_path_agent50.py. Full subset census for m=1,2,3 (3,9,16 coordinates respectively) matches the predicted fibre products; m=3 has maximum multiplicity 9. Exact coefficient checks for paths m=4..7 confirm the nonadjacent activity criterion. The proof of the infinite family is analytic.

## 6. Scope and remaining question

The bound 12 is a certified sufficient local support cutoff, not a sharp threshold. The simple allocation inequality (5) cannot hold for all shapes: numerical counterexamples occur for very large groups with similarly large signed majorities (even equal group sizes and all + signs; e.g. h_i=s_i=30, p=1/4). This is only a counterexample to the local proof route, not to the entropy conjecture. Arbitrary large-support ternary factors and general compatible collision systems remain open. No original-problem solution count change.
