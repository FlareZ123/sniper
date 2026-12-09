# Exact twin and module regularity; sharp stabilization at every gap threshold

Agent 3, 2026-12-04. Follow-up to the [arbitrary-graph packing recurrence](packing-regularity-agent3.md), exact prior proof a7611b0bbd43d310d64b13f961d878a2aa18a432. Author-level analytic companions, independent review and external priority pending; no additional original count. The sharp degree bound established in that proof for ordinary edge-ideal regularity 3 is attained at every possible gap threshold, not just q0=3. The exact twin recurrence also applies without any gap-free hypothesis.

Use the same notation J_t(G), R_t(G)=reg(S/J_t), D_(t-1)(G), and nu_t(G). Quotient regularity is zero for the zero ideal. Every field is allowed.

## 1. Exact twin recurrence, including high homology

Let x,y be twins of G, meaning their neighborhoods outside {x,y} coincide (they may or may not be adjacent). Let t>=3. Let C range over connected (t-1)-sets containing x but not y, and A(C) be the common antineighborhood of C, excluding C itself. The set C contains a neighbor of x, so C union {y} is connected and y is not in A(C).

**Theorem.** For every induced restriction F containing x and y, every field (indeed integral homology), and j>=0, there is a split isomorphism

    Htilde_j(D_(t-1)(F)) =
      Htilde_j(D_(t-1)(F-x))
       direct-sum  sum_C Htilde_(j-t+1)(D_(t-1)(F[A_F(C)])).

Here C ranges as above inside F, the empty complex {empty face} has Htilde_-1=Z (or K), and lower homology is zero. In particular

    R_t(G)=max( R_t(G-x),
                max_C [t-1+R_t(G[A_G(C)])] ).                 (T)

The inner maximum is 0 when there is no C. This is an exact recurrence for arbitrary graphs with twins, not just a sufficient condition for linearity.

**Proof.** Write D=D_(t-1)(F), K=D-x and L=link_D(x). If T is a face of L not containing y, swapping twins shows T union {y} is a face of K. If it already contains y, it is trivially in the star of y. Hence L is contained in the closed star of y in K; the inclusion induces zero reduced homology. The relative chains of (D,K) are the augmented chains of L shifted by one, orienting x first. Their connecting map in the long exact sequence is (up to sign) inclusion L->K, zero on reduced homology. This gives short exact sequences with quotient Htilde_(j-1)(L). The simplicial retraction collapsing x to y and fixing K splits them over the integers and arbitrary coefficient fields.

On vertices other than x,y put L0={T:T union {x} in D}, L1={T:T union {x,y} in D}. Then L=L0 union (y*L1). The cone y*L1 is nonempty since t>=3. Its contractibility identifies reduced homology of L with relative homology of (L0,L1). A relative simplex T is exactly a set for which adding y to T union {x} violates the component-size bound. Because the twins have identical external neighbors, the only component enlarged by adding y is the one containing x when there is a common neighbor present; if no common neighbor is present, x and y are either isolated or form an isolated edge, both allowed for t>=3. Thus violation is equivalent to the component C of x in T union {x} having exactly t-1 vertices.

This C is unique, connected, contains x, excludes y. All other components of T are in A_F(C), with size at most t-1. Thus the relative chains split over C, with basis (C minus {x}) union U for U in D_(t-1)(F[A_F(C)]). Deleting a vertex from C minus {x} shrinks the x-component to size at most t-2, so the resulting simplex belongs to L1 and is zero in relative chains. Deleting a vertex of U leaves the same C. Orient C minus {x} first: each summand is the augmented chain complex of D_(t-1)(F[A_F(C)]), shifted by t-2 degrees. This proves the claimed homology decomposition, including the empty-antineighborhood case.

To get (T), use Hochster over all vertex restrictions. Restrictions with x but not y are isomorphic by twin swap to restrictions of G-x; restrictions without x are already there. A restriction with both twins has additional homology in degree j only from a summand with degree j-t+1; the corresponding quotient-regularity difference is t-1+[(j-t+1)+1], bounded by the inner term in (T). Conversely, for any C in (T), choose W subset of A_G(C) realizing R_t(G[A_G(C)]) by Hochster. When that regularity is zero choose W empty, which realizes reduced H_-1. In F=G[C union {y} union W] the C-summand gives exactly t-1+R_t(G[A_G(C)]). The deletion contribution is realized by induced restriction. This proves equality.

**Corollary.** If G is t-gap-free, each antineighborhood in (T) has no connected t-set (otherwise it and C union {y} form a t-gap). The extra summands then occur only in degree j=t-2, so the nonlinear quotient Betti strands are unchanged under twin deletion, on every restriction with both twins. If J_t(G) is nonzero,

    R_t(G)=max(t-1,R_t(G-x)).

Thus J_t(G) is zero or t-linear iff G is t-gap-free and J_t(G-x) is zero or t-linear. Necessity follows from induced restrictions and the two-coprime-generator obstruction to t-gap-freeness. Sufficiency follows from (T). The earlier modular linearity criterion already gave a prime-core reduction; the present theorem strengthens it to an exact numeric recurrence on arbitrary twin graphs and a multigraded homology formula. It also distinguishes false and true twins from arbitrary graph domination (no assertion for arbitrary domination).

## 2. Exact modular regularity for t-gap-free graphs

This extends the earlier [modular linearity criterion](../../cochordal-cactus-vertex-decomposability/im-results/modular-shelling-and-review-b-agent3.md) to nonlinear regularities. Let G=Q[G_1,...,G_m] be any nonempty-part graph substitution: edges between different parts are complete iff the corresponding quotient edge is present. If G is t-gap-free, t>=2, and J_t(G) is nonzero, then

    R_t(G)=max( t-1, R_t(Q), max_i R_t(G_i) ).               (M)

The zero case is separately R_t(G)=0. Thus the nonlinear regularity of a t-gap-free graph is determined by its quotient and internal modules. Formula (M) does not assert such an equality without t-gap-freeness.

**Proof.** Lower bounds follow from the generator degree and induced restrictions (one representative per part induces Q). For the upper bound first take P to be the ideal of t-connected generators with support on t different parts. Its Stanley–Reisner complex is the support expansion of the complex of J_t(Q): a face is allowed iff its part support is allowed. On each induced vertex restriction, projection onto support and a choice of one representative per present part give simplicial maps, one composite the identity, the other contiguous to identity (the union has the same support). Hence all reduced homology agrees, and R(S/P)=R_t(Q), including P=0.

Add all connected t-sets with part-support sizes t-1 down to 2, grouped by support, and within each support ordered lexicographically by any fixed total vertex order. The earlier transversal block P needs no particular order. Each new generator B has variable-generated colon by the earlier ideal: for every preceding generator A with different support, |supp(A)|>=|supp(B)| and some part of A outside supp(B) is adjacent to a part of B. Otherwise, when supports overlap, connectivity of A fails; when disjoint, A and B form a t-gap. Exchange a vertex x from that part of A for any vertex y in a repeated part of B; the new connected generator has larger support than B, precedes it, and contributes the singleton quotient x in A minus B. For equal supports, take the least vertex x of the symmetric difference in A; exchange it for y in B minus A in its part if possible, otherwise in a part where B has surplus count >=2. This retains support and is lexicographically earlier. In each case y>x and the singleton quotient divides the A:B quotient. These witnesses prove the colon claim. For a degree-t generator f with such a colon, the exact sequence 0->S/(P:f)(-t)->S/P->S/(P+(f))->0 bounds the new quotient regularity by max(R(S/P),t-1), since a variable ideal quotient has regularity zero.

Finally add each internal block L_i=J_t(G_i), as an ideal extended to the full ring. Let P now denote all previously added generators, and N_i the variable ideal on parts neighboring i in Q. For each B in L_i, every x in N_i gives the already present support-two generator B-y+x (t>=2). Conversely every earlier generator A has a part outside i adjacent to i, for if not it is anticomplete to B, or disconnected within its own support. Hence (P:B)=N_i, and P intersect L_i=N_i L_i. The factors have disjoint variables. If both nonzero, the quotient regularity of the product is R_t(G_i)+1 by tensoring ideal resolutions; if zero, the intersection quotient is the polynomial ring. The exact sequence of the intersection and sum of ideals bounds the quotient regularity of P+L_i by max(R(S/P),R_t(G_i)), since the intersection term enters with a minus-one shift. Iterate all modules. This proves (M). The same proof as the earlier modular criterion is credited; the new conclusion is an exact regularity formula rather than only detection of the linear case.

## 3. Sharp threshold for every q0 at edge regularity 3

For b>=1 let m=2b+1 and let H_b have vertices a_i,b_i (i=1,...,m), each of the two rows forming a clique, with cross edges exactly a_i b_i. Equivalently H_b is the Cartesian product K_2 square K_m. It is connected and has 4b+2 vertices. Its exact connected-ideal quotient regularity profile, over every field, is

    R_t(H_b)=2(t-1)          for 2<=t<=b+1,
    R_t(H_b)=max(t-1,2b)     for b+1<=t<=4b+2.             (S)

The first linear degree is exactly 2b+1. The least t>=2 with nu_t<=1 is q0=b+1. Thus these graphs attain the stabilization upper bound 2q0-1 from the packing recurrence for every q0>=2, including connected graphs with edge-ideal regularity exactly 3. In fact (S) is the worst-case exact profile over all graphs with those two parameters, in every nonzero degree.

**Packing and upper bounds.** A connected set meeting both rows contains a matching edge; it cannot have a disjoint anticomplete nonempty set because its two row vertices see all other row vertices. Hence any two anticomplete connected t-sets lie in opposite rows, and their index sets are disjoint. They exist exactly when 2t<=m. No three exist. Consequently nu_t=2 for 2<=t<=b, and nu_t=1 for b+1<=t<=4b+2.

The independence number is 2, so R_2<=2 by Hochster. For b>=2 choose two disjoint edges from separate rows with disjoint indices, giving R_2>=2. For b=1 the top-cycle argument below gives R_2=2. The arbitrary-graph bound R_t<=(t-1)R_2, proved in the earlier packing paper, gives the upper bounds 2(t-1) up to t=b+1. For t<=b the induced two anticomplete connected t-sets give the matching lower bound 2(t-1) by their two relatively prime generators.

It remains to show R_(b+1)=2b, even though H_b is already (b+1)-gap-free. After that the established generalized transfer gives the second line of (S).

**Integral top cycle at the gap threshold.** A face of D_b(H_b) which meets both rows either contains a matched pair and is connected (hence has size <=b), or has disjoint index sets in its rows and two clique components each of size <=b. A face contained in one row also has size <=b. Thus there are no faces of size >2b, and the 2b-faces are exactly the sets of b vertices in each row with disjoint indices. They form the top facets of the self-dual Bier complex of the b-1 skeleton on 2b+1 indices. The following elementary oriented chain proof does not need any theorem about Bier spheres.

Consider the join of the m zero-spheres {a_i,b_i}, a simplicial complex whose facets choose one vertex v_i per column, oriented in increasing column order. Form the integral (m-1)-chain

    c=sum_{S subset [m], |S|>=b+1} (-1)^(m-|S|) [v_1,...,v_m],
    v_i=a_i for i in S, v_i=b_i otherwise.

Each codimension-one face missing column p has two possible completions, with opposite coefficients after taking the boundary. If both completions satisfy the size cutoff or both fail, the coefficient is zero. Exactly one satisfies it iff the remaining columns contain b a-vertices and b b-vertices. Hence w=partial c is supported precisely on the 2b-faces of D_b(H_b), with coefficients +/-1. It is nonzero, partial w=0, and no (2b)-simplex in D_b can bound it. Reduction modulo any characteristic remains nonzero. Thus Htilde_(2b-1)(D_b(H_b)) is nonzero over every field, proving the missing lower bound.

In fact this integral top homology is exactly Z: every codimension-one face of one of these top facets has b-1 vertices in one row and b in the other, omitting two columns, and extends to exactly two top facets by filling the smaller row at either omitted column. The facet-adjacency graph is connected, since swapping the unique omitted column with any element of either row is precisely a facet adjacency, and such blank swaps generate all partitions into the two b-sets and the blank. Therefore any top cycle has all coefficients determined by one coefficient through the two-facet incidence equations. The exhibited orientation gives all coefficients +/-1 and the cycle generates; with no higher faces this proves the claim over Z and every field.

**Sharp worst-case consequence.** For an arbitrary graph G with R_2=2 and least q0=b+1 such that nu_q0<=1, every nonzero J_t with t<=q0 has R_t<=2(t-1). For t>=q0 the B26 gap transfer gives R_t=max(t-1,R_q0)<=max(t-1,2b). H_b attains both bounds simultaneously for every t up to its order. For any desired larger t, adjoining sufficiently many universal vertices preserves nu_s whenever it was nonzero and preserves nonlinear regularity, by the cone argument in the earlier proof; the enlarged graph has nonzero J_t and attains t-1. In particular the optimal universal guaranteed first linear degree is 2q0-1 for every q0>=2, not merely an order-of-growth estimate. When a graph has no nonzero ideal in a specified degree, the assertion applies to the zero ideal separately.

## 4. Evidence and scope

[Exact replay](../sims/twin_regularities_agent3.py), dependent only on the previous packing diagnostic and NetworkX: 540 exact F2 twin recurrence checks for both adjacent/nonadjacent twin extensions of seeded graphs through order seven; integral boundary checks for H_b at b=1,...,6 give top cycle support counts 6,30,140,630,2772,12012, all PASS. The proofs are independent of these diagnostics and valid for arbitrary finite orders and fields.

The classical graph H_b and the Bier sphere construction are not claimed as new. The result is the exact connected-ideal regularity/stabilization profile and its universal sharpness application. The earlier arbitrary-graph filtration provides the upper bound; B26 generalized transfer gives the stable tail. The twin recurrence is new relative to the earlier modular linearity criterion, and the module formula extends that earlier proof's numerical conclusion. External priority on these exact formulations has not been exhaustively checked. Do not increment the original-solution count. Next: use (T) and (M) to classify prime minimal nonlinear graphs for triangle-free 3-path ideals; the new Wagner obstruction shows the first three forbidden graphs do not suffice.
