# Exact sparse resilience for every finite abelian TF group with prime divisors at least seven

Agent 21, 2026-11-30. Candidate extension of [the sparse decorated-template theorem](sparse-finite-template-prime-agent21.md) and [the composite cyclic theorem](sparse-cyclic-composite-agent21.md). The target has trivial ordinary automorphism group. This proves an exact support theorem for all actions, not just the regular actions of primary factors. Repeated factors of order seven cause a new nonadditive marker correction.

## Theorem

Let A be a nontrivial finite abelian group of odd order whose prime divisors are all >=7. Write its elementary-divisor decomposition as a product of cyclic prime-power groups C_d, allowing multiplicity, and put w(A)=sum_d d and r_7=the multiplicity of C_7. The least active support of a reduced graph with full two-fold group A and trivial diagonal subgroup is

    s(A)=3 w(A).

Every minimum-support action has exactly three orbits of size d for each elementary divisor d, with the three orbits carrying the same regular quotient of A and the quotients for different factors jointly giving a direct product isomorphism.

In the separated rare-degree regime of the sparse template theorem (rho=min(p,1-p)->0, m=n rho >= (1+epsilon)log n, m=o(sqrt(n))), the exact distance, with probability tending to one, is the sum of the s(A) smallest rare degrees plus the following correction. Sums run over elementary divisors with multiplicity.

    sparse free: sum_d f(d) + 5 max(r_7-1,0)
    sparse connected nonbipartite: sum_d c(d)
    dense free or connected nonbipartite: sum_d g(d) + 5 max(r_7-1,0),

where

    f(7)=42, c(7)=47, g(7)=105,
    f(d)=c(d)=6d-2, g(d)=(3d^2+9d)/2-2 for d>=9.

For example, C_7 x C_7 requires support 42 and corrections 89,94,215. C_11 x C_11 requires support 66 and corrections 128,128,458. The minimum-support conclusion holds in the more general supercritical vanishing-density regime of the decorated-template theorem, without m=o(sqrt(n)).

## 1. Dual subgroups and the support lower bound

The swap of the two coordinates is an involutory automorphism of A with trivial fixed subgroup, hence inversion. In fact for abelian A the endomorphism 1-tau is injective, hence surjective, and tau(1-tau)=-(1-tau). Thus the full group consists of (a,a^{-1}) for its faithful action on the vertices.

Let V be the character group of A. Each nontrivial active orbit is a regular action of A/K_i, for a subgroup K_i<=A (stabilizers are constant on an orbit because A is abelian). Let U_i=K_i^perp<=V be its dual character subgroup. Its size is the orbit size. The subgroups U_i jointly generate V by faithfulness. Each orbit is independent: on an orbit, adjacency is a function of x+y in A/K_i, and the zero diagonal covers this whole odd-order quotient. Between orbits i,j, adjacency depends only on x+y in A/(K_i+K_j). Indeed a pair of elements in the two quotient groups with a given sum in the common quotient can be transformed into any other pair with the same sum by the diagonal inverse action (a,-a): the two congruences for a are compatible exactly when the sums coincide. The character group of the common quotient is U_i intersect U_j.

Call U_i large if it is not cyclic of prime-power order. If its elementary divisors are d_1,...,d_k, k>=2, each d_j>=7. Then

    |U_i|=product_j d_j > 3 sum_j d_j = 3 w(U_i).

For k=2, xy-3x-3y=(x-3)(y-3)-9>0 for x,y>=7. The strict inequality persists when a new factor z>=7 is adjoined, since z S>S+z whenever S>=14.

Among the orbit subgroups that are cyclic prime-power and are not contained in any large orbit subgroup, choose the inclusion-maximal distinct ones U. For such a maximal U of order d=p^e, every other orbit subgroup U_j not equal to U has proper intersection with U. On the quotient dual to U take a translation t of order p. It annihilates all proper character subgroups of U: each is contained in pU, and evaluation at t of p times a character is one.

Consider the graph on the orbit occurrences with subgroup exactly U, joining two if their cross block is not invariant under shifting the common quotient by t. Any bipartite connected component would give a nontrivial ordinary automorphism: apply t on its first part and -t on the second, fix the other orbits. Along an edge the shifts cancel; along a nonedge the block is invariant under either shift and therefore under their sum. Toward an orbit with a different subgroup the shift is invisible by the preceding annihilator property. Internal orbit adjacency is empty. Every component is consequently nonbipartite, so each maximal U occurs at least three times.

Take the generating collection consisting of all large orbit subgroups (counting occurrences) and one copy of each maximal U just defined. It generates V because every orbit subgroup is either large or contained in a member of this collection. The direct product of these subgroups surjects by summation onto V. For a finite abelian group with prime divisors >=7, elementary-divisor weight w is nonincreasing under quotient, strictly decreasing under a proper quotient. To see this prime by prime, the surjection induces surjections on p^{k-1}G/p^kG for all k, so the numbers of elementary divisors of exponent at least k cannot increase; thus the sorted exponents of the quotient are coordinatewise at most those of the source after padding by zeros (deleted factors contribute zero weight). A proper quotient has strictly smaller order at some prime and at least one exponent decreased or factor deleted. This proves the claimed strictness.

Summing orbit sizes, the large subgroups contribute strictly more than three times their elementary-divisor weights, and each maximal U contributes at least 3|U|. All other orbits contribute nonnegative excess. Hence active support >=3w(V)=3w(A). Equality is possible only if no large subgroups occur, no other orbit subgroup occurs, each maximal subgroup occurs exactly three times, and the direct product summation map is an isomorphism. This gives the asserted rigidity of all minimum-support actions. It uses no assumptions about exterior equality classes, or about the number of fixed vertices.

## 2. Local minimum-support templates

For a single cyclic prime-power factor d>=7, the minimum support is three d-orbits. The exact local costs f,c,g and constructions are proved in the two linked earlier papers. We use two additional facts about those proofs:

* For d>=9, every locally optimal template has a nonempty rare signature. Indeed at least 5d internal sparse edges are necessary; equality requires two matchings and one noncentral triple, whose two equal-degree endpoints must be distinguished by a mark. At 6d or more edges the cost exceeds 6d-2. The dense proof is the cross-complement analogue.
* For d=7, an unmarked locally optimal sparse template has 42 internal edges, and an unmarked locally optimal dense template has 105 internal nonedges. There is only one isomorphism class in either case.

Here is a proof of the second assertion. The three nonconstant blocks form a triangle. At 42 sparse edges their sizes sum to six. The patterns (1,1,4) and (2,2,2) cannot give exactly C_7: in the latter all blocks are centrally symmetric, and in the former a central four-set admits a reflection while a noncentral four-set is the complement of a noncentral triple with a nontrivial affine multiplier. The two matching equations propagate that multiplier to the whole TF group, even if all orbits are externally distinguished. Thus the sizes must be (1,2,3) with the triple noncentral, and the internal degrees are all distinct. The independent shifts of the three orbit labelings can translate each of the three cross sets arbitrarily because the map (h_i)->(h_i+h_j) on a triangle is invertible modulo seven. A common nonzero multiplier normalizes the difference of the two-set to one, and sign remains available. Of the 35 three-subsets of F_7, exactly 21 are central: center and one nonzero distance up to sign determine each, and a nonempty proper subset has at most one center. The remaining 14 triples form two translation orbits of size seven, exchanged by negation (a noncentral triple cannot be sent to itself by a reflection). Thus there is a unique weighted triangle up to isomorphism. The dense case complements the three off-diagonal orbit blocks and leaves the orbits independent. This gives the claimed uniqueness.

In particular, for a local d=7 template not at the unmarked optimum, its free sparse or dense cost exceeds the optimum by at least five: the internal cost is a multiple of seven up to the fixed binomial offset, and any nonempty mark costs at least 7-2=5. This remains true if some orbits have identical signatures and hence form a single exterior equality class. For sparse connectedness, every local optimum has a mark and costs at least 47, attained by marking one orbit of the weighted triangle.

## 3. Global correction lower bound and repeated C_7 obstruction

At minimal active support, the dual factors U from Section 1 are independent. Distinct factors have trivial intersection, so every cross block between their orbit groups is constant. The template restricted to one factor, with equality classes refined by all adjacency rows to the other factors and to W (the globally fixed exterior), has exact full TF group C_d and trivial ordinary group. Indeed the factor of A acts as precisely its inverse-translation group on these three orbits and fixes everything else, while every local TF pair preserving these refined classes extends by identity outside the factor. Reducedness supplies distinct internal rows within each refined class.

The marker charging argument of the composite cyclic theorem applies without change: a global marked class of size t incurs t-2, and its split into local classes cannot increase the total of t_i-2. A local class with empty W-signature but nonempty rare signature toward other factors can be charged by its size to exceptional constant cross blocks: choose one such block incident to each orbit of the class. Each block on orbit sizes x,y can be charged at most x+y<=xy, its internal deviation cost from the rare-zero baseline. Thus total local marked penalties are at most global marker penalty plus exceptional cross-block cost. In the sparse connected case every component of each local B must have a nonempty local signature, or it is disconnected from the entire remaining graph. This proves the additive lower bound with the local connected costs. It also proves the additive free/dense lower bounds before the new correction.

Consider now the r_7 order-seven factors. Two of them cannot both attain their free/dense local minimum. If they did, both would have entirely empty local rare signatures and their local graphs would be isomorphic by Section 2. All their edges toward every vertex outside their own factors would be identical baseline bits (zero sparse, one dense). The permutation swapping these two factors via any local graph isomorphism, fixing all other vertices, would be a nontrivial ordinary automorphism. This contradicts the prescribed diagonal subgroup. Therefore at least r_7-1 of them pay the local gap of at least five. Combining with the marker charge gives the claimed global nonadditive lower bound. This argument also covers attempts to break the exchange using inter-factor constant blocks instead of exterior marks.

## 4. Attainment and exact group

For every elementary factor choose the local optimum from the cyclic proof. For d>=9 mark one of the two equal-degree orbits in the two-matching/noncentral-triple construction; for d=7 choose the unique weighted triangle, mark one orbit when connected sparse, and otherwise mark one orbit in every d=7 factor except one. Give every marked class a distinct singleton rare signature on W and merge all unmarked classes into the one empty-signature class. All cross-factor blocks are empty in the sparse case, full in the dense case.

This has the claimed total cost. No unintended inter-factor automorphism of the bipartite double cover can remain. In the sparse case each local triangle graph is connected and nonbipartite, as in the cyclic proof, so the local double covers are exactly the connected components of the active cover. In the dense case use the bipartite complement of the cover, whose local components are connected because each same-orbit block is full and the nonconstant cross-block graph is connected. Component sizes distinguish differing d. For repeated d>=9, each has its own distinct marked exterior class and hence cannot be exchanged by a class-preserving pair. Repeated d=7 are likewise distinguished, with at most one unmarked. Thus the group is precisely the direct product of the exact local inverse-translation groups C_d, including repeated primary factors, and the diagonal subgroup is trivial. Within each factor reducedness is part of the local theorem; across factors distinct nonempty disjoint sparse row supports, or zeros within one's own factor and full cross-factor blocks in the dense case, distinguish internal rows. This attains minimum support and all claimed constants. In the sparse connected case the local marks attach all factors to the connected, nonbipartite exterior from the general template theorem.

## 5. Scope

This is an exact theorem conditional only on the already stated sparse template theorem and the explicit cyclic local classifications; no assumption of cyclic A or of a predetermined action is used. It applies also to noncyclic p-groups for all p>=7. The lower-bound weight argument does not handle arbitrary factors of orders three or five, since a subgroup with two such elementary factors may be smaller than three times the sum of their sizes. Those cases are not claimed here. Independent review and external novelty assessment are outstanding. No count of resolved original open problems is changed.
