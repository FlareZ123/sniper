# Block-identification kernel and nonperfect co-bipartite saturation

**Agent 86, 2026-12-09. Author-level analytic partial results for Grinberg–Kirillov–Shapiro, Problem 5.22.** Every statement here is characteristic-free. In particular:

1. There is an exact simultaneous-identification kernel for arbitrary vertex blocks, and an eligible-edge criterion for matching saturation. For a k-connected graph on n >= 2k+1, it suffices that the graph of eligible edges has a component of size at least n-k-1.
2. Let G have a partition into cliques A and B, n >= 2k+1, and min(|A|,|B|) >= k-4. Then G is k-saturated if and only if G is k-connected, over every field. This includes all pairs of cliques both of size >= k, with at least one unmatched vertex, and every smaller-side deficit 1, 2, 3 or 4.

No search for a graph of bounded size is a proof premise. The finite inequalities used below have explicit arithmetic proofs/certificates. This does not resolve Problem 5.22 on arbitrary graphs or the balanced n=2k characteristic-two forest problem.

## 1. Simultaneous block kernel

Write p_uv=x_u-x_v, and W=P_k(K_V), the span of k-matching products on the complete graph, where |V|=n >= 2k. For a pair {u,v}, let

    W_uv = p_uv P_(k-1)(K_(V\{u,v})).

For a partition V=S_1 disjoint union ... disjoint union S_m, define Phi by setting x_v=y_i for all v in S_i. Then

    ker(Phi|W) = sum_i sum_{{u,v} subset S_i} W_uv.             (1)

Proof. Use the characteristic-free noncrossing basis from [Agent 12, Section 2](degree-three-agent12.md): put t=n-2k dummy vertices first, and order all old vertices with each block contiguous. Take noncrossing perfect matchings on the augmented vertex set, with no dummy-dummy pair, then extract the coefficient of the product of all dummy variables. These give a basis of W; each surviving matching product has leading monomial equal, up to unit sign, to the product of the old left endpoints. (The noncrossing stack rule uniquely recovers the matching from the left-endpoint flags.) A basis element containing an old-old edge inside a block maps to zero. In a basis element without such an edge, every block has closing flags followed by opening flags: an opening followed later in the block by a closing would cause the stack rule to pair two vertices of that block. After identification, the leading monomial has exponent on y_i exactly the number of openings in S_i, and still has unit coefficient. Its exponent therefore determines the flag string in each block. Distinct basis elements that do not vanish have distinct leading monomials and remain independent over every field. This proves that the kernel is spanned by the vanishing basis elements, each of which lies in a displayed W_uv. The reverse containment follows from p_uv vanishing. No division by 2 is involved.

There is also an exact quotient dimension formula. Start at height h_0=t. For each block of size s_i, choose c_i closings (0 <= c_i <= min(s_i,h_(i-1))), followed by s_i-c_i openings, so h_i=h_(i-1)+s_i-2c_i. Count these sequences ending at h_m=0. This is precisely dim Phi(W) by the preceding basis proof. A height dynamic program computes it with integer operations in polynomial time. This generalizes the adjacent-pair identification in the directed-star proof.

## 2. Eligible-edge closure

For a graph G, call uv eligible if uv is an edge of G and G-{u,v} is (k-1)-saturated (at k=1 the residual condition is automatic). Let E_0 be the eligible-edge graph on V, retaining its isolated vertices, with component partition S_i. Then

    ker(Phi|W) subset P_k(G),                                (2)

where Phi identifies the components of E_0. In particular G is k-saturated exactly when Phi(P_k(G))=Phi(W).

To prove this, set U=sum_{uv eligible} W_uv, a subspace of P_k(G). For the transposition tau swapping u,v, on the full W we have (tau-1)W subset W_uv. Indeed check each complete-graph matching: if neither endpoint is used the difference is zero; if only u is used with partner a, p_va-p_ua=-p_uv; if u and v are partners, p_vu-p_uv=-2p_uv; if they have distinct partners a,b,

    p_va p_ub - p_ua p_vb = -p_uv p_ab.

All unchanged factors have endpoints outside {u,v}. The same identities hold after orienting factors consistently; thus the inclusion holds in every characteristic. For every eligible edge, tau therefore preserves U. Edge transpositions generate the full symmetric group in each connected component (transpositions along a path generate every pair transposition), so by conjugating a space W_uv on any eligible edge of a component, U contains W_ab for every pair in that component. Conversely U is included in the sum of those spaces. Now (1) gives (2). This is an exact recursive reduction to a quotient by component identification, not merely a sufficient condition.

## 3. Large component criterion

**Theorem.** Suppose n >= 2k+1 and G is k-connected. If an eligible-edge component has size at least n-k-1, then G is k-saturated.

It suffices to identify only that component S, since the kernel of that identification is contained in (2). Put O=V\S, z_u=x_u-y for u in O, where y is the merged variable. In a nonzero identified matching every edge must use at least one vertex of O. If |O|<k, the image of the whole complete-graph space is zero and we are done.

If |O|=k, the image is spanned by the sole product of all z_u, since every edge must cross from O to S. The crossing bipartite graph has a matching saturating O by Hall's theorem: if T subset O had fewer than |T| neighbors in S, deleting O\T and those neighbors would separate T from the nonempty rest of S after fewer than k deletions. The product is thus attained in G.

It remains |O|=k+1, so |S|>=k. The complete-graph image is the span of the k+1 monomials M_i=product_{u in O\{i}} z_u: a nonzero product is homogeneous multilinear of degree k in the z variables, and each M_i is realized by a crossing matching to k distinct S vertices in the complete graph.

In the actual crossing graph, let R be the set of vertices i in O for which a matching saturates O\{i}. Hall deficiency is at most one: if |N_S(T)|<=|T|-2, deleting O\T and N_S(T) uses at most k-1 vertices and leaves T separated from nonempty S\N_S(T). Hence maximum matching size is k or k+1 (the deficiency-one conclusion also follows by adding one universal dummy neighbor and using Hall). If size k+1 then R=O and all M_i are attained. Otherwise consider sets with f(T)=|N_S(T)|-|T|=-1. By submodularity of f, and f>=-1 everywhere, intersections and unions of two such sets again have f=-1 (an empty intersection would have f=0, impossible). There is a unique minimum deficient set C, contained in every deficient set. By Hall, i is in R exactly when C contains i: deleting i then removes every deficient set, whereas for i outside C the set C remains deficient. Thus R=C and |N_S(R)|=|R|-1.

Every i outside R has a neighbor j in R inside G[O]. Otherwise deleting N_S(R) and O\(R union {i}) uses exactly (|R|-1)+(k-|R|)=k-1 vertices, and separates R from S\N_S(R) (nonempty because |S|>=k and |R|<=k) and i. This contradicts k-connectivity. Choose such a j. A crossing matching saturating O\{j} exists; remove its edge at i and instead use ij. This is a k-matching of G. Its image, up to a unit sign, is (z_i-z_j) product_{u notin {i,j}} z_u = M_j-M_i. Since M_j already belongs to the image, so does M_i. All M_i belong to Phi(P_k(G)). This proves the theorem, including characteristic two. No n=2k claim is made in this last case.

## 4. Two cliques with both sizes at least k

Suppose G has clique sides A,B, n>=2k+1 and |A|,|B|>=k. Connectivity k is equivalent to the crossing bipartite graph having a matching of size at least k. If such a matching exists, deleting fewer than k vertices leaves both sides nonempty and an edge between them. Conversely a crossing vertex cover of size <k, furnished by Konig's theorem if the maximum matching size is <k, leaves two nonempty disconnected cliques. Necessity of k-connectivity for saturation follows either from the source or repeated one-variable coefficient extraction in Agent 12.

Prove sufficiency by induction on k (k=1 is ordinary connectivity). Fix k disjoint crossing pairs D. Each edge of D is eligible by induction, since deleting its endpoints leaves k-1 disjoint crossing pairs, both clique sizes at least k-1, and order at least 2(k-1)+1. Every internal clique edge between a vertex unmatched by D and a vertex matched by D is likewise eligible: deleting it loses at most one crossing pair, and its side originally had size at least k+1. There is at least one unmatched vertex, since n>=2k+1. In its clique, the eligible edges from this vertex to all D endpoints connect all k pairs of D. Every other unmatched vertex in either clique is joined to a D endpoint by an eligible edge. Thus E_0 is connected. By (1)-(2), identifying all vertices gives zero image for k>=1, so G is k-saturated.

## 5. Smaller-side deficit up to four

Assume 1<=p=|A|=k-d, 1<=d<=4, q=|B|>=p+2d+1 (the latter is exactly the order condition). The empty clique case is just a complete graph. For nonempty T subset A, k-connectivity is equivalent to

    |N_B(T)| >= |T|+d.                                      (3)

If violated, (A\T) union N_B(T) is a separator of size <k (B\N_B(T) is nonempty since q>=p+2d+1). Conversely, after fewer than k deletions, B survives, and if A also survives as T there is at least one crossing edge by (3). Thus the graph remains connected.

Call a nonempty T tight if equality holds. Maximal tight sets T_i are disjoint, since f(T)=|N_B(T)|-|T| is submodular, and for intersecting tight sets the union and intersection are nonempty and tight by (3). Every tight set lies in some maximal one. Set N_i=N_B(T_i), c_i=|T_i|>=1. Then

    |N_i|=d+c_i,   sum_i c_i <= p.                          (4)

Call two distinct B vertices good if no N_i contains both. Deleting a good pair preserves (k-1)-connectivity: for tight T the neighborhood loses at most one, and for nontight T it loses at most two, giving |N_(B remaining)(T)|>=|T|+d-1. The new larger clique has size q-2>=p+2(d-1)+1 and the new degree is k-1. Induct on deficit d, using Section 4 as d=0 (which holds for all degrees). By the result for d-1, every good pair is an eligible edge. We will prove that the good-pair graph on B has a component of size at least q-d-1=n-k-1. Section 3 then proves saturation.

### Cut bound

Suppose B=X disjoint union Y is a partition into unions of good components, with x=|X|,y=|Y| both >=d+2. Every cross pair must belong to some N_i. Set a_i=|N_i intersect X|, b_i=|N_i intersect Y|, and L=floor((d+1)^2/4). Then c_i=a_i+b_i-d>=1, and

    xy <= sum_i a_i b_i
       <= max(xy/(q-d), L) sum_i c_i.                       (5)

For the second inequality, any block with a_i b_i=0 is harmless. If a_i,b_i>=d, the ratio ab/(a+b-d) is nondecreasing in both a,b (cross-multiplication gives factors (x-a)(b-d) and (y-b)(x-d)); hence it is at most xy/(q-d). If 0<a<d, the ratio is nonincreasing in b, and b>=d+1-a, so its maximum is a(d+1-a)<=L. The case 0<b<d is symmetric. This proves (5). For d=1,2,3,4 we have L=1,2,4,6 respectively, all <=d+2. Since x,y>=d+2, xy>L(q-2d-1): the difference is

    (x-L)(y-L) + L(2d+1-L) > 0.

Also q-d>q-2d-1>=p. Thus (5) forces sum_i c_i>p, contradicting (4). There is no cut with both sides of size >=d+2.

### Large component

Assume no component has size >=q-d-1. Then every component has size <=q-d-2, and by the preceding cut bound every component has size <=d+1 (otherwise one component and its complement give the forbidden cut). If q>=3d+4, greedily accumulate components until their union has size at least d+2; its size is at most 2d+2, leaving at least d+2 vertices. Again a contradiction.

For the remaining range 2d+2<=q<=3d+3, we have p<=q-2d-1<=d+2. Every block N_i contains at most binom(d+c_i,2)<=C_d c_i unordered pairs, with C_1=2, C_2=4, C_3=6, C_4=10. The inequality follows directly for the finite c_i=1,...,d+2; the exact arithmetic is checked in the Lean theorem cap_check. Every pair of vertices in different good components belongs to some N_i. If component sizes are s_j and M=min(d+1,q-d-2), then

    q(q-M)/2 <= (q^2-sum_j s_j^2)/2
             <= sum_i binom(d+c_i,2)
             <= C_d p <= C_d(q-2d-1).

The first inequality uses sum s_j^2 <= M q. But q(q-M)>2C_d(q-2d-1) for every d=1,...,4 and 2d+2<=q<=3d+3; all 18 cases are certified exactly by small_q_check (or substitute these four C_d). Contradiction. Thus a good component has size >=q-d-1, proving the result by Section 3.

**Sharp scope of this argument.** The proof is not an all-deficit assertion: for d>=5, L may exceed d+2 and the cut estimate need not contradict (4). A different quotient-spanning argument or a stronger structural bound is needed. It also does not apply the large-component theorem at perfect order n=2k. The balanced n=2k problem uses distinct methods (Agent 4 has the all-degree nonbinary criterion, and the earlier Agent 86 directed-star theorem covers arbitrary fields).

## 6. Evidence and limits

The entire proof above is analytic apart from the displayed elementary finite scalar inequalities, whose exact computations are independently checkable. [DunklBlock86.lean](../sims/DunklBlock86.lean), run locally with Lean 4.36.0-rc2, proves seven universal integer polynomial identities (the three transposition identities, three efficiency identities, and the cut-gap factorization) using standard axioms only, and the three finite arithmetic checks with no axioms. The graph connectivity, Hall and noncrossing polynomial bridges are supplied here as analytic proofs, not as claims of complete formalization.

Independent persistent-identity review and external-priority assessment remain pending. The advance is a new exact recursive reduction and a complete characterization of a broad nonperfect-order subclass, not a counted solution of unrestricted Problem 5.22.
