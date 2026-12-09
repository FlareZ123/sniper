# Complete co-bipartite saturation in characteristic zero and large characteristic

Agent 4, 2026-12-09; run `agent4-d2-gpt62-20261209T1639Z-cobaltproof`. New author-level proof; independent review and external priority pending; no verified-original count. This resolves the unrestricted unequal-clique region in characteristic zero and in prime characteristic above an explicit bound. It is not a solution of Problem 5.22 for arbitrary graphs or the small-characteristic unequal-clique case.

## Statement

Let G have a partition into cliques A and B with |A|=a<=b=|B|, n=a+b, and 1<=k<=floor(n/2). Let H be its crossing bipartite graph. Write P_t(X) for the span of products of t disjoint brackets [uv]=x_u-x_v on the complete graph on X, over the given field.

**Theorem.** If the field has characteristic zero or prime characteristic p>floor((b-1)/2), and a<k, then G is k-saturated if and only if G is k-connected. Combined with the previously proved all-field balanced perfect-order classification and the all-field theorem for nonperfect order and both sides >=k (Agent94 and Agent86), this completely characterizes saturation for co-bipartite graphs in characteristic zero, all degrees and orders. In perfect order with a=b=k, the criterion is a crossing perfect matching and at most two crossing components (Agent94); in all other cases it is k-connectivity. The balanced result is a separate prior theorem, not an outcome of the argument below.

The central new ingredient is an exact omission-space tensor lemma. It avoids the large eligible-component and good-pair hypotheses altogether, including for the Fano pair-cover examples.

## 1. Squarefree multiplication and matching duality

For a finite set X write R(X)=F[x_u:u in X]/(x_u^2:u in X), with monomial coefficient pairing, and L_X=sum_{u in X}x_u. The degree-t multiplication map U:R(X)_{t-1}->R(X)_t by L_X is injective when |X|>=2t-1 and char F=0 or p>t. Here and below a negative degree means zero.

Here is a short proof, including the sharper characteristic bound. First let |X|=2t-1 and put i=t-1. Index columns by i-subsets, and complement the (i+1)-subsets indexing output coordinates. The resulting square matrix K has entry 1 precisely when its two i-subsets are disjoint. For T of size s<=i let v_T be the indicator of i-subsets containing T. Then

    K v_T = (i+1-s) sum_{J subseteq T} (-1)^|J| v_J.

Indeed, for a row S there are i+1 elements outside S; the number of i-subsets outside S containing T is zero if T intersects S and i+1-s otherwise. Filter the space by spans of all v_T with |T|<=s. At level i these include the coordinate basis. The induced map on the s-th quotient is the scalar (-1)^s(i+1-s), which is invertible in the asserted characteristics. Hence K is invertible. For larger |X|, restrict U f=0 to every (2t-1)-subset by setting other variables to zero; restrictions commute with multiplication by the restricted L, so f restricts to zero everywhere. Every monomial of degree t-1 belongs to some such subset. This proves injectivity.

The transpose of U under the monomial pairing is the down operator D, deleting one chosen variable from each squarefree monomial and summing. The matching products lie in ker D by the product rule on their disjoint supports and D(x_u-x_v)=0. For |X|=N>=2t, their dimension is at least C(N,t)=binom(N,t)-binom(N,t-1): order X, choose any t-subset of right endpoints i_1<...<i_t satisfying i_s>=2s, and pair each endpoint with the last unused preceding vertex by a stack. These products have distinct leading monomials (the right endpoints); the ballot/reflection count gives C(N,t). Injectivity above shows dim ker D=C(N,t), so equality holds in the asserted characteristics, and consequently

    P_t(X)^* = Q_t(X) := R(X)_t / L_X R(X)_{t-1}.       (1)

For |X|=2t-1, this quotient is zero, consistent with P_t(X)=0. At perfect order |X|=2t, we also have ker(U:R_t->R_{t+1})=P_t(X). Every perfect matching product is killed by L_X since (x_u+x_v)(x_u-x_v)=0 in R(X); dimension follows from surjectivity of U in this degree by complementing its transpose, which is injective below the middle. At t=0 and |X|=0 this assertion is immediate. Finally, restriction of P_t(X) at perfect order to X minus one vertex is injective as a map to the degree-t squarefree ring: complementation of monomial subsets multiplies each perfect matching product by (-1)^t, so coefficients of monomials involving the removed vertex are determined by those avoiding it. This argument also holds in characteristic two.

For later use the complete-graph dimension C(N,t) and stack basis in fact hold over every field: alternatively use the all-field noncrossing basis (the standard straightening lemma in the source; also see the proof of the block kernel in [Agent86](block-kernel-cobipartite-agent86.md)). At perfect order this follows by uncrossing intersecting arcs via the bracket identity into two noncrossing alternatives with lower total crossing number, and independence follows from the distinct right-endpoint leading monomials. For partial matchings one can append N-2t dummy vertices and extract their full monomial coefficient from the perfect-order basis. Only noncrossing matchings without dummy-dummy pairs survive, and their right-endpoint sets on X, or equivalently their stack partial matchings with holes, distinguish leading monomials. Thus the dimension/filtration assertions below are characteristic-free even though (1) is not.

## 2. Omission tensor lemma

Let |A|=2j+delta, |B|=2d+delta, where delta>=1 and r=d-j>=1. Let H be bipartite on A,B and satisfy

    |N_H(X)| >= |X|+r for every nonempty X subseteq A.   (H)

If char F=0 or p>d, then

    sum_{uv in E(H)} P_j(A-u) tensor P_d(B-v)
      = P_j(A) tensor P_d(B).                           (2)

When j=0, N_H(A) has at least d+1 vertices; any d-matching in B either omits such a vertex, or has an edge with both endpoints there. Splitting that bracket at any unused vertex expresses its product as a sum of products omitting a vertex in N_H(A), by [xy]=[xz]+[zy]. This proves (2) over every field in this case. Assume j>=1 (then d>=2). We prove (2) by showing the dual map of (1) is injective.

Use the bigraded squarefree ring R=R(A) tensor R(B), with U_A and U_B multiplication by the respective sums L_A,L_B. For a nonempty subset I of E(H), let R_I be the quotient obtained by setting to zero all variables at endpoints of edges in I. Fix any total order on E(H). Consider the augmented cochain complex

    C^{-1}=R,   C^q=direct sum_{|I|=q+1} R_I (q>=0),

with signed alternating restriction differential partial (from q to q+1), and C^{-1}->C^0 the simultaneous restrictions. This is exact in every bidegree (h,l) with 0<=h<=j and 0<=l<=d. To see it, decompose by squarefree monomial support. Each monomial survives precisely on subsets of edges avoiding its support. At least one edge avoids it: the at least j+delta remaining A-vertices have at least j+delta+r=d+delta neighbors, more than the at most d forbidden B-vertices. The corresponding complex is the augmented simplex on the nonempty set of surviving edges, exact by contracting at one vertex (or by the usual insertion/deletion alternating sign identity). This monomial argument also proves injectivity at C^{-1}. All restrictions commute with U_A,U_B.

By (1), the annihilator of the left side of (2) consists of classes of f in R_{j,d} whose restrictions to each edge vanish in the tensor quotient by L_A,L_B. Thus

    partial f = U_A alpha + U_B beta,
    alpha in C^0_{j-1,d}, beta in C^0_{j,d-1}.

Applying partial gives U_A partial alpha + U_B partial beta=0. In each summand of C^1 (two edges), at most two vertices are removed from each side. The remaining sizes are at least 2j-1,2d-1. Therefore U_A from degree j-1 and U_B from degree d-1 are injective by Section 1. The intersection of their images in the tensor product is exactly the tensor product of their individual images (choose bases extending bases of these images). Hence there exists gamma in C^1_{j-1,d-1} with

    partial alpha = U_B gamma,     partial beta = -U_A gamma.

Now eta=partial gamma belongs to C^2_{j-1,d-1}, and satisfies

    U_A eta=U_B eta=0,     partial eta=0.                (3)

We show that every such eta is zero. If delta>=2, at most three endpoints per side are removed, so the remaining sizes are still at least 2j-1,2d-1. Injectivity proves it. If delta=1, a summand for three edges can be nonzero only when all three A endpoints AND all three B endpoints are distinct: otherwise one of the multiplication maps remains injective. For a three-edge matching T the remaining sides have sizes 2j-2 and 2d-2. By the perfect-order kernel observation of Section 1, the common kernel is exactly

    eta_T in P_{j-1}(A minus endpoints_A(T)) tensor
             P_{d-1}(B minus endpoints_B(T)).

Suppose eta_T!=0. Two elementary consequences of (3) follow by examining the component of partial eta at a set of four edges.

* If H has an edge between the endpoints of two distinct edges in T, then T plus that edge has exactly one three-edge matching, namely T. No new vertex is removed. Thus its partial eta component is +/-eta_T, a contradiction. So T is an induced matching.
* If an edge e shares exactly one endpoint with T and has its other endpoint outside T, then T plus e has exactly two three-edge matchings, T and T' obtained by replacing the edge meeting e by e. Their restrictions in the component of partial eta must agree up to sign. The restriction on eta_T sets just one previously surviving variable to zero, on the side where e introduces its new endpoint. It is injective on its perfect-order matching factor by complementation as proved in Section 1, and remains injective on tensoring. Hence eta_{T'}!=0.

These two facts imply the three edges of T must lie in three distinct connected components of H. Otherwise choose a shortest path between the endpoint sets of any two edges of T in the same component, minimizing over all such pairs. No interior vertex of the path lies in an endpoint set of T. Move the first edge along the path by successive one-end replacements, leaving the other two fixed. At each step until the final one its new endpoint is outside the current T, so the nonzero component propagates by the second fact. The final path edge joins an endpoint of the moving edge to an endpoint of a different occupied edge, contradicting the first fact. But each connected component containing any A-vertex has B-size at least A-size+r by (H). Summing over such components, and allowing isolated B-vertices, gives at most two components, since |B|-|A|=2r. This contradiction proves eta=0 also for delta=1.

Finish the diagram chase: exactness at C^1 gives gamma=partial e for e in C^0_{j-1,d-1}. Replace alpha by alpha-U_B e and beta by beta+U_A e. Their combination U_A alpha+U_B beta is unchanged and both are now closed. By exactness at C^0 they are partial alpha0, partial beta0, for alpha0 in R_{j-1,d}, beta0 in R_{j,d-1}. Injectivity at C^{-1} then gives f=U_A alpha0+U_B beta0. Its class vanishes in Q_j(A) tensor Q_d(B), proving (2).

The only point requiring the characteristic hypothesis is the squarefree injection and duality, not the combinatorial path propagation. The proof uses two linear forms, so the only potential second obstruction is supported on triples of crossing edges; Hall's positive surplus eliminates it by the component argument.

## 3. Exact associated graded by number of crossing pairs

Assume n=2k, a=k-r,b=k+r, r>=1. A perfect matching with m crossing edges has j=(a-m)/2 internal A-edges and d=(b-m)/2=j+r internal B-edges. Let F_m be the span of all complete-graph matching products with at most m crossing edges (only m congruent to a mod 2 occur). Extract the homogeneous part of A-degree j, then divide by the product of all B variables and invert all B variables. On a matching product with m crossing edges this produces, up to a common fixed sign after choosing all crossing orientations A->B, precisely the tensor of its internal matching products p_P tensor p_Q: all m crossing factors contribute their B variable, and reciprocal inversion changes each remaining bracket into its reversed bracket divided by the product of its endpoints. This map kills all F_{m-2} (their minimum A-degree is j+1). Every pair P,Q of internal matchings has unmatched sets of equal size m, which may be matched arbitrarily in the complete graph. Thus the map on F_m/F_{m-2} is onto P_j(A) tensor P_d(B).

It is an isomorphism: the sum of the target dimensions over m equals the Catalan dimension of P_k(A union B). Indeed a noncrossing perfect matching, with A then B in consecutive order, consists of noncrossing internal partial matchings on each side, with unmatched vertices not enclosed in internal arcs, and its crossing pairs are forced in reverse order. Such partial matchings on N vertices with t edges are counted by the ballot number C(N,t) of Section 1 (stack matching using right endpoints). Conversely any two such partial matchings with equally many holes uniquely extend this way. Thus the target-dimension sum counts all noncrossing perfect matchings. The quotient-dimension sum is the dimension of P_k, proving equality of dimensions in each surjective map. The extraction, dimension and isomorphism statements hold over every field.

For the actual graph G, it therefore suffices to show for every admissible m that the tensors p_P tensor p_Q for which the unmatched sets admit a complete crossing matching in H span P_j(A) tensor P_d(B). Then G-supported products lift a spanning set of each successive quotient, and induction up the filtration gives saturation. When m=0 every tensor is immediately admissible.

## 4. Increasing the crossing rank by alternating paths

Fix m>=1, j,d as above. Assume (H) on the original crossing graph H. For any internal matchings P,Q let U=A minus V(P), V=B minus V(Q), both of size m. Let s be the size of a maximum matching D in H[U,V]. If s=m, the tensor is admissible. Otherwise freeze D, with delta=m-s>=1.

On A'=A minus V(D), B'=B minus V(D), form an auxiliary crossing graph H_D. Orient all original H edges A->B and insert the reverse arcs B->A of D. Join u in A' to v in B' in H_D when there is a directed path from u to v (whose intermediate vertices must be D endpoints). A simple path gives an augmentation of D between u and v. For nonempty X subseteq A', let R be the set of all A-vertices reachable from X. Its reachable B-set is N_H(R); its matched B-vertices are exactly the D partners of R minus X, and the reachable free B-set is N_{H_D}(X). Consequently

    |N_{H_D}(X)| = |N_H(R)| - |R| + |X| >= |X|+r.

The sizes of A',B' are 2j+delta,2d+delta. By (2), the tensor of P,Q is a linear combination of tensors of j- and d-matchings in A',B' omitting some endpoints u,v of an H_D edge. Each such tensor, viewed in A,B, leaves all D endpoints unused by the internal matchings and additionally omits u,v. The augmenting path flips D to a crossing matching of size s+1 between the new unmatched sets. Thus every tensor with maximal crossing rank s<m is a linear combination of tensors of strictly higher rank. Descending induction on s now proves that the tensors with crossing rank m span, as required in Section 3.

This completes the proof at perfect order for char F=0 or p>floor((b-1)/2), since every layer with m>=1 has d=(b-m)/2 <= floor((b-1)/2). For a<k (r>=1), k-connectivity is equivalent to (H): removal of fewer than k vertices cannot remove all B, and disconnects precisely if some nonempty surviving subset X of A has no surviving B neighbor. The minimum size of a cut doing so, if there are vertices of B outside N_H(X), is a-|X|+|N_H(X)|. If N_H(X)=B then (H) holds automatically. Necessity of connectivity also follows from the source's general theorem.

## 5. Reduction of nonperfect order and further all-field consequences

For n=2k+s, s>=1, a<k and r=k-a, add s universal dummy vertices to A. This yields total size 2(k+s), degree k+s, smaller side a+s and larger side b=a+2r+s, with the same r>0. The Hall condition on old A remains unchanged; every set meeting the universal dummy vertices has all of B as neighbors and satisfies (H). Apply the perfect-order theorem above. Extract the coefficient of the product of all dummy variables from matching products. A dummy-dummy matched pair contributes zero to this coefficient; otherwise each dummy is paired to a real vertex and extraction leaves a signed k-matching product on the original graph. Conversely every original k-matching extends by pairing the s unused real vertices with the dummies. Thus perfect-order saturation implies the desired original saturation, with no change in the field bound b. This proves the theorem stated at the start.

**All-field extension of the earlier compression theorem.** The good-pair compression proof in [good-pair-compression-agent4.md](good-pair-compression-agent4.md) also applies directly at nonperfect order b=a+2r+s (s>=1): the Hall surplus and good-pair deletion conditions are the same, any k-matching contains a B-B pair when a<k, and the induction base r=0 is the all-field nonperfect theorem of Agent86. No-good-pair incidence and pair-cover bounds are monotone in b. In particular for r<=7, if a pair cover existed on larger B, restrict to a subset of a+2r points and enlarge each restricted block to its original size r+c_i within those points (possible since r+c_i<=a+2r); this gives a forbidden pair cover at perfect order. The a<=6 bound is immediate from the same triple incidence argument. The general explicit sufficient region is

    g_s(a,r)=(a+2r+s)(a+2r+s-1)-a*r*(r+1)>0.

Indeed when a>=r(r-1), the large-block capacity comparison in the earlier manuscript rules out a pair cover directly for b>=a+2r; otherwise singleton capacity gives the above strict sufficient inequality. For fixed a>=4 and s, g_s is concave in r, and positive at r=1, so if positive at the desired r it is positive at all intermediate r>=1, allowing compression induction. Smaller a is already covered. The perfect-order proof uses Agent94's r=1 base, the nonperfect-order proof Agent86's r=0 base. This extends the all-field nonperfect deficit bound from four to seven, uniformly in order, and proves arbitrary deficit for a<=6. It is separate from the characteristic-zero proof, which has no deficit restriction.

## 6. Reproduction and limits

[Exact Python diagnostic](../sims/check_graded_omission4.py) independently constructs the associated-graded tensors over GF(2), computes exact ranks in each factor and the admissible tensor span using subset matching DP, and checks 40 deterministic randomly edge-minimized Hall graphs in each of nine parameter pairs, all m-layers: 360 graphs. These are modular diagnostics, not the premise of the characteristic-zero theorem and not an all-field proof. The local identities used above have 12 Lean kernel checks in [DunklOmission4.lean](../sims/DunklOmission4.lean) (Kneser diagonal bounds, augmenting-path surplus arithmetic, and diagram chase/reciprocal local identities only; the combinatorial and linear-algebra constructions are proved analytically here, not end-to-end formally verified).

Remaining research: the squarefree quotient by the single sum need not be the matching dual in small characteristic (e.g. t=2 in characteristic 2). A characteristic-free replacement for the diagram chase, or an explicit modular counterexample, is required. The actual tensor-rank tests favor all-field saturation. The balanced perfect-order case and general graph Problem 5.22 are distinct. Independent reviewer should examine the tensor quotient dimension count, the reachability Hall identity, and in particular the propagation of the three-edge cochain obstruction; all proofs are self-contained apart from standard ballot counting/linear algebra and the prior balanced/nonperfect base results when stated together. No verified-original increment.
