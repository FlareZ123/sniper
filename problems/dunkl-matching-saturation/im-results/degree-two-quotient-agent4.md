# A stronger perfect-order co-bipartite quotient criterion

Agent 4, 2026-12-09; run agent4-d2-gpt62-20261209T1639Z-cobaltproof. New author-level partial theorem for Grinberg–Kirillov–Shapiro Problem 5.22. This improves the perfect-order large-component threshold in A12's [unequal-clique theorem](unequal-cliques-agent12.md) from k-1 to k-2, with no restriction on the smaller side or on the field. The unrestricted original remains open.

## 1. Statement

Let F be any field, G a graph on 2k vertices partitioned into cliques A,B with |A|=a=k-r, |B|=a+2r=k+r, r>=3. Assume k-connectivity, equivalently

    |N_B(X)| >= |X|+r for every nonempty X subset A.        (H)

Write W=P_k(G) and W_uv=[u v]P_(k-1)(K_(V minus {u,v})), with [u v]=x_u-x_v. Suppose a set S subset B of size at least k-2 has W_uv subset W for every distinct u,v in S.

**Theorem.** Under these assumptions G is k-saturated over F, including characteristic two. In particular, if every good B-pair deletion is (k-1)-saturated, a component of size k-2 in the good-pair graph suffices. Here good means no tight Hall set has both endpoints in its neighborhood, as in A12. At r=5 the deletion premise is unconditional by A12's r<=4 theorem; for larger r it is explicitly a premise, not presumed.

The proof below addresses the quotient even when there is no component of size k-1. It does not assert that every k-connected unequal-clique graph meets the improved threshold.

## 2. Reduce to a matroid-constrained degree-two matching span

Take a subset of S of size exactly k-2 (the pair-kernel hypothesis is inherited). By the characteristic-free block-identification kernel of [A86](block-kernel-cobipartite-agent86.md), setting all S variables to y has kernel on P_k(K_V) equal to the sum of W_uv for pairs in S. That kernel lies in W.

Put O=V minus S, T=B minus S; then |O|=k+2 and |T|=r+2. Set z_v=x_v-y for v in O. In a nonvanishing specialized perfect matching every S vertex is paired to O; the remaining four O vertices form two internal O edges. Divide by the common Laurent monomial product_(v in O) z_v and substitute w_v=1/z_v. Up to unit signs the image is exactly the product of the differences in the w variables along those two edges. Conversely every complete-graph two-matching on O can be lifted by pairing the remaining O vertices to S. The operation is injective on the original image, as multiplication and inversion are injective in the Laurent ring.

For actual G, the two edges must be graph edges of G[O], and the uncovered A vertices must be matchable into S. This condition is also sufficient: after that injection, every uncovered T vertex is adjacent to every remaining S vertex, so the matching extends to a bijection. Thus it suffices to prove that the subspace L of P_2(K_O) spanned by the two-matchings of G[O] with A minus their endpoints matchable into S is all of P_2(K_O). From now on brackets denote differences in these reciprocal variables.

Let f(X)=|X|-|N_S(X)|, f(empty)=0. Its maximum delta on A satisfies 0<=delta<=2 by (H) and |T|=r+2. If delta=0, all of A is matchable into S, so L=P_2(G[O]). Deleting S from a k-connected graph leaves a 2-connected graph (delete at most one further vertex). The degree-two saturation characterization in the original matching-algebra paper gives L=P_2(K_O).

For delta>0, f is supermodular (neighborhood cardinality is submodular). Intersections and unions of maximum-deficiency sets again achieve delta, because their two f-values sum to at least 2delta and neither can exceed delta. Hence there is a unique minimum such set R, with f(R)=delta.

The transversal matroid M on A has independent sets the sets matchable into S. By Hall, the rank of U is |U|-max_(X subset U) f(X). Its dual M* has rank delta. For X subset A its dual rank is

    r*(X)=|X|+rank_M(A minus X)-rank_M(A)
         =delta-max_(Y subset A minus X) f(Y).              (1)

Consequently the nonloops of M* are exactly R: removing an element in R destroys all maximum-deficiency sets, while removing one outside R does not; the maximum can drop by at most one on one deletion (take R minus that element). The admissible two-matchings are exactly those whose A endpoint set contains a basis of M*. In particular for delta=1, admissibility means meeting R; for delta=2, meeting two distinct nonloop parallel classes.

## 3. Marked-pair kernels on the quotient

Suppose u,v in R are distinct and, if delta=2, in distinct parallel classes. Then {u,v} contains a basis of M*. We claim

    [u v] P_1(K_(O minus {u,v})) subset L.                 (2)

The A-clique contains uv, so the left factor times any actual edge in G[O minus {u,v}] belongs to L, by the basis condition. If that residual graph is connected, its edge differences span all differences (sum along paths). If disconnected, A'=A minus {u,v} is nonempty and there are no A'--T edges, since each side is a clique and T nonempty. For any X meeting A', (H) on X intersect A' gives

    |N_S(X)| >= |X intersect A'|+r >= |X|+r-2 > |X|.

Thus all positive-deficiency sets are contained in {u,v}, and R={u,v}. The S-neighborhood of R has size 2-delta. By (H) on each singleton, each of u,v has at least r-1+delta neighbors in T. Since |T|=r+2 and r>=3, these two neighborhoods intersect (their sizes sum to at least 2r-2+2delta>r+2). Choose a common neighbor t and any a' in A'. Both matchings {u a',v t} and {u t,v a'} are admissible and graph-supported. The identity

    [u a'][v t]-[u t][v a']=[u v][a' t]

gives the missing cross difference times [u v]. Adding this difference to the within-clique edge-difference spans connects the two residual cliques, proving (2) also in this case.

The graph of the pairs just considered is connected on R if |R|>=2: it is complete for delta=1, complete multipartite with at least two classes for delta=2. The ordinary bracket swap identity implies that a subspace containing a marked-pair space in (2) is invariant under that transposition, on the full degree-two matching space (including the case in which only one transposed vertex occurs). Transpositions along a connected graph generate the full symmetric group on R. Conjugating (2) shows it for every pair in R, not just independent ones. By the same A86 block kernel, identification of all R variables to a single variable z has kernel on P_2(K_O) contained in L. This is automatic if |R|=1. It suffices to show equality of the collapsed images.

We use the following elementary spanning fact for any complete-graph degree-d matching space: it is spanned by products whose endpoints contain any fixed set of at most d distinct anchors. Indeed, if an anchor is missing, some one of the d edges is disjoint from all anchors already present (at most d-1 of them). For that edge xy and the missing anchor u, replace [x y] by [x u]-[y u], multiplying by the untouched edges. Both products are valid matchings and strictly increase the number of present anchors. Repeat. All signs are units in every characteristic.

## 4. Deficiency two

The rank-two dual matroid partitions R into its nonloop parallel classes. For every such class C, r*(C)=1, and by (1) there is U subset A minus C with f(U)=1. Supermodularity of f, f(R)=2 and the maximum 2 imply f(U intersect R)>=1. Since U intersect R avoids C, it is exactly 1. For each x in R minus C, r*(C union {x})=2, so (1) rules out any positive-deficiency subset of A avoiding C union {x}. Hence U intersect R must contain every x in R minus C. We have proved

    f(R minus C)=1,     |N_T(R minus C)|>=r+1.            (3)

Also |N_T(R)|=r+2=|T| by f(R)=2 and (H). For any two distinct t,t' in T, their nonempty sets of R neighbors admit a choice of two vertices in distinct parallel classes: otherwise both neighbor sets would be contained in the same class C. Then t,t' both miss R minus C, contradicting (3), which allows at most one missing T vertex.

Put O'=O minus R. After identifying R, the complete-graph space is spanned by [z x][z y] for x,y distinct in O': apply the anchor spanning fact with any two distinct anchors in R; if the anchors are paired to each other their product specializes to zero, otherwise both have distinct exterior partners (additional R endpoints would give an internal R edge). Each such product is attained in L using a basis pair u,v in R: if both x,y are in T use the preceding independent-neighbor argument; if one is in T choose its R neighbor and a different-class R vertex for the A minus R partner, which is adjacent by the A clique; if neither is in T any basis pair works. All are admissible. This proves equality for delta=2.

## 5. Deficiency one

If R={u}, then N_S(R) is empty and (H) gives at most one nonneighbor of u in O minus {u}. In every graph two-matching not meeting u, some edge has both endpoints adjacent to u, since at most one endpoint can be a nonneighbor. Split that edge at u using the anchor identity to express the product in L. Thus L=P_2(G[O]), again full by 2-connectivity.

Suppose |R|>=2. Write O'=O minus R, A'=A minus R, and U=A' union N_T(R). Since f(R)=1, (H) implies |N_T(R)|>=r+1, so at most one exterior vertex (in T) lies outside U. The following argument is in the image after identifying R to z.

For x in U let Q_x be the set of y in O' minus {x} for which x,y can be paired to distinct vertices of R using graph edges. It contains every vertex of A' minus {x}: the A-clique permits any distinct anchor assignment to such a vertex. It also contains at least one vertex of T minus {x}. If x is in A', use any T neighbor of R, choosing another R anchor for x. If x is in T, fix one R neighbor u of x. Since R minus {u} is nonempty and |N_S(R minus {u})|<=|R|-1=|R minus {u}|, (H) gives at least r T neighbors of R minus {u}. Choose one different from x, giving the desired two-anchor assignment.

For any actual edge yw in G[O' minus {x}], the product [z x][y w] is attained in L by pairing x to an R neighbor and retaining yw. For any y,w in Q_x, the same product is in the image by subtracting the attainable two-anchor products:

    [z x][z w]-[z x][z y]=[z x][y w].

The graph consisting of these two kinds of edges on O' minus {x} is connected: it contains the two clique sides and, when both are nonempty, an edge joining them from the clique on Q_x just proved. Hence sum differences along paths to get [z x][y w] for every distinct y,w outside x. If x is the sole missing exterior vertex (not in U), the four-point identity

    [z x][y w]=[z y][x w]-[z w][x y]

uses y,w in U and gives the same conclusion. Thus all single-anchor exterior products belong to the image.

At least one actual two-anchor product [z x][z y] exists since Q_x is nonempty for x in U. All the others follow from differences of products whose unordered endpoint pairs share one endpoint; these differences are the single-anchor terms just obtained. The graph of 2-subsets of O' joined when sharing one endpoint is connected (replace one endpoint at a time), and |O'|>=|T|>=5. Finally the anchor spanning fact using any one fixed anchor in R shows that the full identified space is spanned by the single- and two-anchor products (an internal R edge vanishes). The image of L is therefore the full image. Combining with the kernel from Section 3 completes the delta=1 case and the theorem.

## 6. Consequence and scope

This resolves the degree-two matroid-support obstacle in Section 5 of A12's unequal-clique manuscript: a B-component of size k-2 now suffices, not only k-1. In its (a,r)=(5,15) example the good components have sizes 17,18 with k=20, so the improved quotient criterion applies conditional on saturation of good-pair deletions, which is not yet known there. The result is unconditional at r=5 for graphs with such a component, using r<=4 for those deletions. It is not a proof of all r=5 or a<=5; components smaller than k-2 can occur, and degree-three and higher matroid-constrained quotients remain to be addressed.

Evidence: [Lean core](../sims/DunklQuotient4.lean) (Lean 4.36.0-rc2, nine named declarations, standard axioms only) checks the generic commutative-ring insertion, cross-repair, two-anchor exchange, missing-anchor, swap and reciprocal identities, and three arithmetic bounds. The graph, transversal-matroid, block-kernel and connectivity bridges are the written proof; not an end-to-end formalization. [Exact diagnostic](../sims/check_quotient4.py) tests 410 admissible graphs (120/145/145 at deficiencies 0/1/2), including 50 deliberately disconnected marked-pair residuals, 133096 examined admissible matching rows, all exact GF(2) and GF(3) full ranks and rank-two parallel-class checks PASS, seeded 202612091639. No numerical-rank tolerance. Independent mathematical reviews and external priority remain pending. No new original solution count.

Source: Grinberg–Kirillov–Shapiro, arXiv:2609.34260v3, Problem 5.22 and degree-two connectivity theorem, as recorded in the [dossier](../README.md). Classical ingredients: Hall's marriage theorem, transversal matroid rank and matroid dual rank identity; rank-two parallel-class property. No claim that these classical ingredients are themselves new.
