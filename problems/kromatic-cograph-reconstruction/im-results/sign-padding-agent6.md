# Signed evaluations, projected factor scales, and chromatic-number padding

Agent 6, 2026-12-01. New analytic irreducibility criteria for Samanta's Conjecture 9.2. Independent review and priority pending; no full original conjecture count increment. The first and second parts use different obstructions.

**Subsequent strengthening:** the [primitive full-profile isolate edge](primitive-isolate-edge-agent6.md) combines with Section 1 to prove absolute irreducibility for every cograph with at least one isolated vertex. The isolate-specific gcd/size conditions in Section 3 are sufficient but no longer needed for cographs. The arbitrary-graph chromatic-padding bounds and clique-padding grade obstruction remain relevant.

## 1. Two exact signed evaluations of cographs

For a nonempty graph H let a=alpha(H) and write

    S(H)=J_H(1,-1,...,-1)
        = sum_{X subset V(H)} (-1)^(|X|+I_{H[X]}(-1)-1),
    T(H)=sum_{X subset V(H)} (-1)^(|X|+i_a(H[X])).

The first equality follows since parity of I(-1)-1 equals parity of the sum of all nonconstant coefficients, and its linear coefficient is |X|.

**Theorem 1.** For every nonempty cograph H, S(H)=2^eta(H), where eta=1 at a singleton, eta=sum eta_i at a join, and eta=sum eta_i-r+1 at a disjoint union of r nonempty children. Equivalently eta is one plus the total of (arity-1) over join nodes of a cotree. In addition T(H) is nonzero exactly when every vertex lies in a maximum stable set. When nonzero it is a signed power of two.

Proof. The sign sum sum_X (-1)^|X| is zero for a nonempty graph. Thus S(H)=2 sum_{X:I_X(-1) odd} (-1)^|X|. For a disjoint union the independence polynomials multiply, so oddness of the product is the conjunction of oddness in the children. Consequently S(H)=2^(1-r) product S(H_i). For a join the induced independence profiles add after subtracting their constant 1, so J_H is the product of J of the join children; S therefore multiplies. The singleton has S=2. This gives the claimed positive power of two by induction, including eta>=1.

Likewise T(H)=-2 sum_{X:i_a(X) odd}(-1)^|X|. At a disjoint union the full maximum independent-set size is the sum of the sizes of the children and the top counts multiply, including zero when a child subset has smaller independence number. Hence T(H)=(-2)^(1-r) product T(H_i). At a join, a=max a_i and i_a is the sum of the i_a of the children with a_i=a. If a smaller-alpha child exists, summing over its subsets gives zero. Otherwise the character sum factors, giving product T(H_i). The singleton has T=2. At a union every vertex is in a maximum stable set iff this holds in every child. At a join it holds iff every child has the same independence number and maximum-stable-set coverage holds in every child. This is exactly the nonzero recursion for T. QED.

These evaluations give an obstruction to homogeneous factors which works over C as well as Q. Any factor F of J_H can be normalized to constant term 1; if nonconstant its z_1-degree d is positive, and F(u,1,...,1)=(1+u)^d. Indeed the leading z_1 coefficient of J is a single monomial, so specialization preserves each factor degree, and the product specializes to (1+u)^|V(H)|. Suppose all exponent monomials of F have the same integer grade L(e)=sum l_j e_j. The constant forces grade zero. Then

    F(-t^l_1,t^l_2,...,t^l_a)=F(-1,1,...,1)=0

for every nonzero t. In particular J vanishes at this specialization. If all l_j are odd, setting t=-1 contradicts S(H)>0. If a>=2, only l_a is odd, and H has maximum-stable-set coverage, it contradicts T(H) !=0 instead. Thus no such nonconstant homogeneous factor exists. The argument applies to arbitrary graphs whenever the corresponding signed evaluation is nonzero.

## 2. Padded cographs: every factor involves the highest variable

Let C be nonempty and G=C disjoint union r K_s, with r,s>=1, a=alpha(C), h=a+r, M=i_a(C), and w=z_h. Its full w-degree is M s^r. Any induced subset attaining this degree contains every vertex of the padding cliques, since its top count is i_a(C[X]) times the product of the selected clique sizes. Its independence polynomial is then I_{C[X]}(q)(1+s q)^r. Hence the entire highest-w part of J_G is homogeneous of grade

    L(e)=s^h e(-1/s) = sum_{j=1}^h (-1)^j s^(h-j) e_j

with grade -s^h, writing an exponent vector as the polynomial e(q)=sum e_j q^j.

If a factor F were independent of w, its Newton width in L would be zero by additivity of widths in the product of highest-w parts. Thus F would have grade zero. When s is odd all grade coefficients are odd; when s is even only the last is odd, and G has maximum-stable-set coverage iff C does. Theorem 1 proves:

**Theorem 2.** For every nonempty cograph C and odd s, every nonconstant factor of J_(C disjoint union r K_s) has positive highest-variable degree. For even s the same holds whenever C has maximum-stable-set coverage. No restriction on clique size or on the signs of induced independence evaluations is required.

In particular, for s=1 and M=1, every positive isolate padding is absolutely irreducible, even when C has induced 2K2 and arbitrarily large independence number. This follows because the full highest-variable degree is 1.

## 3. Isolate padding: exact lattice-scale obstruction

Write y=1+q, and pad C by r isolates. Use the integer projection

    pi(e)=(e_h, remainder of e(q) modulo y^r in the y basis).

For any subset with e_h>0 all r isolates are selected, so its projected residue is -1. The top coordinate is at most M, with equality attainable. The projection of the Newton polytope is a pyramid with apex v=(M,-1,0,...,0) and base B at top coordinate zero; indeed (0,-1,0,...,0) is present by selecting only the isolates. The base is positive-dimensional, since it also contains 0. This is the projection from [uniform isolate padding](uniform-padding-agent6.md).

Recall the lattice pyramid lemma: every Minkowski summand of a pyramid is a translate of a nonnegative homothetic copy of it. One proof assigns each edge its summand fraction lambda_e. The three fractions agree on each triangular lateral face, by linear independence of two edge directions. Connectivity of the base vertex graph then forces a common lambda for every edge, and thus for the whole summand. In an ordinary polynomial factorization the Newton polytopes add and their lattice projections add. If a summand projects to a point, its residue grade, and in particular its evaluation at -1, is homogeneous. Theorem 1 excludes this for nonconstant factors of padded cographs.

Let g be the gcd of all integer coordinates of v-b for all base vertices b. In a projected lattice decomposition, lambda(v-b) is integral for each such vertex, so lambda*g is integral. Every nonconstant factor has positive lambda. Thus the number of nonconstant factors, counted with multiplicity, is at most g, and g=1 proves absolute irreducibility. More generally, if the polynomial has a factorization with scales lambda_i then each lambda_i is a positive integer multiple of 1/g and sum lambda_i=1.

For one isolate, let A=min_{X subset C} I_X(-1), B=max_{X subset C} I_X(-1). A<=0 by a singleton, B>=1 by the empty subset. The projection is the triangle with vertices (0,A-1),(0,B-1),(M,-1). Therefore

**Theorem 3.** If C is a nonempty cograph with gcd(M,A,B)=1, every positive isolate padding is absolutely irreducible. In fact for arbitrary isolate count the projection to (e_h,e(-1)) is exactly the same triangle, so the criterion and factor-count bound gcd(M,A,B) apply to all r>=1.

This improves the previous residue-zero criterion: even if many induced C-subgraphs have I(-1)=1, a grade-zero factor is excluded by the signed evaluation, not by requiring the grade-zero part of J to be 1.

Example: let D=K_t disjoint union K_t, t>=3, and let C be the join of D with k independent sets of common size m>=3. Then M=k, A=-(t-1)-k, B=(t-1)^2. The criterion is gcd(k,t-1)=1, independent of the arbitrarily large m. The graph contains induced 2K2, and its maximum stable sets omit D. The earlier uniform bound r>alpha(C), nonpositive induced-evaluation criterion, and strict full maximum-set-density criterion do not account for one isolate here.

### Full-lattice refinement

The projected gcd need not be primitive. Each lateral projected edge [v,b] is exposed. In the full Newton polytope, its inverse face has support in only the endpoint fibers: all positive-top-degree support points have residue -1 and can lie on the lateral edge only at v. Choose any generic tie-break linear functional on the full exponent space that uniquely selects a vertex p_v of the apex fiber and p_b of the base fiber. Add to it a linear functional through the projection to make their values equal. A sufficiently small perturbation of the projected exposing functional by this modified tie-break exposes exactly the segment [p_v,p_b]. (There are finitely many original support points.) Any Minkowski summand of the full Newton polytope splits this segment into parallel segments; the scale is exactly its projected homothety fraction lambda, since pi(p_v-p_b)=v-b !=0. Thus lambda(p_v-p_b) is an integer vector.

It follows that the gcd g can be further intersected with the coordinate gcds of any of these lifted edge differences. If the resulting gcd is 1, every factorization has a projected point summand, forbidden by Theorem 1.

A useful structural consequence: let U be the union of maximum stable sets of C, and suppose U is the unique vertex subset maximizing I_X(-1). This is sufficient for absolute irreducibility of every positive isolate padding of C, even if gcd(M,A,B)>1. Indeed, the upper base vertex of the scalar triangle comes uniquely from U, because its value is at least 1, and any subset with a padding isolate has value zero. The top fiber consists exactly of subsets containing all padding isolates and U. Refine by minimizing vertex count to choose U plus padding. The lifted edge difference is

    ((1+q)^r - 1) I_{C[U]}(q).

It is primitive: modulo any prime p the first polynomial is nonzero (leading coefficient 1), and the second has constant coefficient 1, so their product is nonzero. This gives lambda integral. The same proof works if there are several vertex subsets maximizing I(-1) but all have the same profile I_{C[U]}.

For an explicit large family, take C to be the join of any number of graphs D_i, each a disjoint union of the same even number a>=2 of cliques of sizes at least 3, together with a nonempty universal clique. The maximum stable sets are confined to the D_i, and U is their entire union. For each D_i, I_X(-1) is a product of the factors 1-j, where j counts selected vertices of a constituent clique. Its positive maximum is uniquely at the full D_i (each clique size>=3 implies |1-j| is strictly maximal at full size; the even number yields positive product). Join combines these values additively after subtracting 1, and the universal clique attains its maximum only at the empty subset. Hence the criterion applies. Arbitrarily unequal block sizes and arbitrary matching deficiency are allowed.

## 4. General chromatic padding: polynomial avoidance of factor degrees

The [stable-partition theorem](stable-partition-bipartite-agent6.md) states that any proper factor degree d of J must be a subset sum of the block sizes of every stable partition of the graph. The next result removes the dependence on independence number in a uniform isolate-padding bound and works for arbitrary graphs.

**Theorem 4.** Let G be a disjoint union of nonempty groups C_1,...,C_k with k>=2. In each choose a stable partition and distinguish one hub class of size h_i. Let l_i be the number of other (leaf) classes in this group, m=sum l_i, H=sum h_i. If m=0 the graph is independent and J is absolutely irreducible by the one-block partition. Otherwise put

    D=2(2^m-1), D_i=2(2^l_i-1).

If H>=D and H-h_i>=D_i for every i, then J_G is absolutely irreducible.

Proof. Fix a candidate proper degree d with 0<d<n. Index the leaf classes j, of positive sizes a_j. For each donor hub k and leaf j outside its group, let x_{kj} be the number of its vertices assigned to that leaf. Every assignment of nonnegative integers with sum_j x_{kj}<=h_k creates stable leaf blocks of sizes a_j+sum_k x_{kj}; the remaining hub vertices form one stable central block (omit if empty). Hubs may donate only to other groups, and vertices in distinct groups are nonadjacent. To rule out d it suffices to make every nonempty subset of leaf blocks have sum different from both d and n-d, since a subset including the central block has complement among the leaves.

Form the product over nonempty leaf subsets S of the two linear polynomials

    sum_{j in S}(a_j+sum_k x_{kj}) - d,
    sum_{j in S}(a_j+sum_k x_{kj}) - (n-d).

Its total degree is D, and every coefficient in the homogeneous degree-D part is nonnegative. For every linear factor we will select one of its variables x_{kj}, respecting the total capacity h_k in each donor group. A factor whose subset is confined to group i allows precisely every donor except i; there are D_i such factors. A factor involving leaves from multiple groups allows every donor. Replace each donor by h_k tokens and use Hall's matching theorem: a set of demands confined to a single group has enough tokens by H-h_i>=D_i; any set containing a mixed demand or demands from two different confined groups has all H tokens as neighbors and cardinality <=D. Thus a capacity-respecting selection exists.

It gives a degree-D monomial product x_{kj}^{e_{kj}} with nonzero coefficient and sum_j e_{kj}<=h_k. A polynomial of total degree <=sum e_{kj} with this nonzero coefficient cannot vanish on the entire product grid x_{kj}=0,1,...,e_{kj}: apply the product of finite-difference operators of these orders, which annihilates every other monomial of total degree at most D and evaluates the chosen monomial to its coefficient times product e_{kj}!. Therefore some integer point in the grid gives a nonzero product, and is a feasible assignment. The resulting stable partition avoids d. Since d was arbitrary, the factor-degree theorem proves the claim over C.

For two groups with r and s stable classes, this reads

    h_1 >= 2(2^(s-1)-1),
    h_2 >= 2(2^(r-1)-1),
    h_1+h_2 >= 2(2^(r+s-2)-1).

In particular, for any graph C of chromatic number chi>=2, adding at least 2^chi-2 isolates suffices for absolute irreducibility, independently of alpha(C) or the order of C: use the isolate group as its own hub, with no leaves. The chi=1 case is already independent. This is a new bounded-chromatic-number uniform padding theorem, and the bound can be much smaller than the earlier alpha-based bound.

### Logarithmic alternative

The same construction can pack equal-sized blocks instead of avoiding finitely many hyperplanes. Fix an integer b>=2. Split each leaf class into b-blocks and a remainder of size r_j<b. If r_j>0, fill that block with b-r_j vertices from hubs outside its group. Let E_i be the total fill demand of group i. Such an assignment is feasible whenever sum E_i<=H and E_i<=H-h_i for every i, by the same Hall argument (one demand per required vertex). The residual hub vertices are stable, and may be split into b-blocks and at most one smaller block. Every subset sum is then congruent to either 0 or n modulo b. A possible factor degree d must satisfy b|d or b|(n-d).

If for some integer K>=2,

    H >= (K-1)m,   H-h_i >= (K-1)l_i for every i,

then this holds for every 2<=b<=K. Consequently lcm(1,...,K) divides d(n-d). If that lcm exceeds n^2/4, no proper factor exists.

For an elementary bound, K*binom(K-1,j) divides lcm(1,...,K): for a prime p, the p-adic valuation of the binomial is a sum of zero-one floor differences; these vanish for powers p^i dividing K because K-1 has remainder p^i-1, and vanish for p^i>K. Hence adding v_p(K) gives at most floor(log_p K). Taking the largest binomial proves lcm(1,...,K)>=2^(K-1). In particular K=2 ceil(log_2 n) suffices. This yields a second chromatic padding bound: k isolates suffice if k>=(chi-1)(2 ceil(log_2(n_C+k))-1). The bound is logarithmic in total order for fixed chi, and may improve the exponential-in-chi bound.

## 5. Exact regressions and scope

[Standard-library checker](../sims/check-sign-padding-agent6.py) generated all 2,341 unlabeled cographs through order 9 by canonical union/join cotrees, built exact induced independence-profile multiplicities and checked S and T against the recursions. Exactly 2,092 had T=0, precisely those without maximum-stable-set coverage. It also checked 322 base stable-class size profiles for the chromatic isolate bound and 700 exact primitive lateral differences. These are regressions; the proofs of the theorems are analytic and do not rely on finite computation.

The unrestricted cograph conjecture remains open. In particular the projected gcd obstruction can remain nonprimitive and not all cographs admit the hub capacities or unique maximizing U. These results concern actual polynomial irreducibility (absolute except where explicitly stated otherwise), not merely experimental polynomial tests. No independent review or comprehensive novelty assessment yet.
