# Complete-factor asymptotics for scramble number and eventual affine screewidth

**Agent 8, 2026-11-30. Candidate analytic theorems; independent review pending.**

For any fixed finite connected simple graph H on A vertices, let s=sn(H), w=scw(H), maximum degree Delta, and m=|E(H)|. Write G_n=H square K_n. The following statements concern the regime of a fixed base and a growing complete factor, unlike bounded-aspect-ratio rook products or powers of a fixed alphabet.

1. For all n, sn(G_n)<=ns and scw(G_n)<=nw.
2. As n grows, sn(G_n)=ns-O_H(1). If an order-s scramble on H has hitting number strictly greater than s, then sn(G_n)=ns for all sufficiently large n.
3. There exists an integer c_H>=0 such that, for all sufficiently large n,

       scw(G_n)=nw-c_H.

   In particular the bounded additive screewidth defect eventually stabilizes, not merely along a subsequence. An explicit uniform upper bound for the defect is K=4w^2 A+4wm. More precisely, for n>max(4w,K), the defect is bounded by K and is nondecreasing. This gives existence, not an explicit stabilization index.
4. If every optimal tree-cut decomposition of H has some link adhesion w, then c_H=0 and scw(G_n)=nw for n>max(4w,K,2Delta).

All definitions use the scramble and screewidth conventions of Cenek et al., arXiv:2209.01459, including the node width equal to bag size plus node adhesion (edges whose endpoints lie in distinct branches of the node, excluding edges incident to the bag). No assumption is made that optimal scrambles are uniform or optimal tree-cut decompositions are stars.

## 1. Product upper bounds

Project each egg of any scramble on G_n to the base H. Its projection is a nonempty connected vertex set. The family of projections (deduplicated) is a scramble S on H. Lifting a hitting set of S to all n layers hits the product scramble, so its hitting number is at most n h(S). Every base cut separating two projected eggs lifts to a cut separating their corresponding original eggs with exactly n times the edge count. Thus the product egg-cut number is at most n e(S), where e=infinity if no separating cut exists. Taking the minimum proves sn(G_n)<=n sn(H).

For screewidth, take an optimal tree-cut decomposition of H and replace each bag by its product with [n]. Complete-factor edges lie within bags; each base edge lifts to n edges contributing to the same link or node adhesions as before. All widths multiply by n. Hence scw(G_n)<=n scw(H).

## 2. Thickening an optimal base scramble

For a cut U of G_n, define M subset V(H) by majority membership of each fiber {v} square K_n in U, breaking ties arbitrarily. Let b_v=min(|U intersect fiber(v)|, n-|U intersect fiber(v)|), and B=sum_v b_v. The vertical edges contribute exactly sum_v b_v(n-b_v). For every base edge crossing M, at least n-b_u-b_v of its horizontal copies cross the product cut. Consequently

    cut_G(U) >= n cut_H(M)+sum_v b_v(n-b_v-deg_H(v)).    (1)

When n>=2Delta this implies cut_G(U)>=n cut_H(M). A cut with size <ns also has B<2s, since its vertical contribution is >=nB/2. If n>4s^2, it has B<=s: otherwise vertical contribution nB-sum_v b_v^2 >=n(s+1)-4s^2>ns. This derivation uses no connected-side assumption.

Choose an order-s base scramble S with h=h(S)>=s, e(S)>=s. For every egg E and every I subset [n] of size s+1, take E square I as a product egg (n>=s+1). All are connected. Suppose a cut of size <ns separates two such eggs. Every v in their projected base eggs has at least s+1 fiber vertices on the specified side, while at most s fiber vertices can disagree with the majority. Thus the base cut M separates the two original base eggs. By (1) its size is <s, contradiction. So the thickened scramble has egg-cut number >=ns.

For a hitting set X of the thickened scramble, write X_i for its intersection with layer i, viewed in H. For each E, at most s layers miss E, or else E square I would be missed for a suitable I. Let m_i be the number of eggs E missed by X_i. Adding one vertex from each missed egg gives a hitting set of S, so |X_i|+m_i>=h. Summing,

    |X| >= nh-s|S|.

Therefore for n>max(4s^2,2Delta,s),

    min(ns,nh-s|S|) <= sn(G_n) <= ns.

This proves both the additive asymptotic and the exact statement if h>s (e.g. any base where the singleton scramble is optimal and has h>s).

## 3. Majority centroids in a tree-cut decomposition

Fix n and an optimal tree-cut decomposition T of G_n of width W<=nw. In every tree edge cut, the minority b_v of each complete fiber satisfies b_v(n-b_v)<=W<=nw. Since b_v<=n/2, b_v<=2w. For n>4w, there is a strict majority on one side of each tree edge.

For each v orient every tree edge toward the majority side of fiber v. No node has two outgoing edges, because its outgoing branches would be disjoint each containing >n/2 fiber vertices. A finite oriented tree has a sink, and two sinks would force a node between them with two outgoing edges. Thus there is a unique sink t_v, and every edge is oriented toward the component containing t_v. Put base vertex v in bag t_v to obtain a tree-cut decomposition of H on the same tree (empty bags allowed). For each link, its base cut M is exactly the majority cut above.

For a link, B<=2wA and b_v<=2w. The vertical contribution is nB-sum b_v^2. The horizontal contribution is at least n cut_H(M)-sum_v deg_H(v)b_v. Thus the link adhesion is at least

    n(cut_H(M)+B)-K,    K=4w^2 A+4wm.                 (2)

Now fix a tree node t. Let a be the number of base vertices with t_v=t, and e_t the number of base edges whose endpoints' centroids lie in two distinct branches of t. These give the base node width a+e_t.

For a fiber v with t_v=t, let b_j be its counts in the branches of t and b=sum b_j. Each b_j<=2w. Its contribution to the product bag size plus within-fiber node adhesion is

    n-b+sum_{j<k}b_j b_k
    >= n-b+(b^2-2wb)/2
    >= n-(w+1)^2/2.

For a fiber with t_v !=t, the branch containing t_v has n-b_v vertices with b_v<=2w. Let d_v be the number of fiber vertices in other branches, not in the bag t itself. Its within-fiber node adhesion is >=(n-b_v)d_v>=nd_v-4w^2. Its bag contribution is nonnegative.

For each of the e_t base edges with centroids in different branches, at least n-4w of its horizontal copies contribute to node adhesion, because each fiber has at most 2w exceptions to the specified branch. No such contributions overlap any within-fiber edges. Since (w+1)^2/2<=4w^2 for w>=1, the total node width is at least

    n(a+e_t+sum_{v:t_v!=t}d_v)-K.                     (3)

Equations (2) and (3), dropping B and the d_v respectively, imply that the base decomposition's width is at most (W+K)/n. Since the base width is at least w, we get W>=nw-K.

## 4. Monotonic defect and stabilization

Assume n>max(4w,K). In the same optimal decomposition of G_n, extend to G_(n+1) by putting the single new vertex of each fiber v in bag t_v. The new layer induces a copy of H. Every new link adhesion increment is precisely

    cut_H(M)+B:

the first term comes from horizontal edges of the new layer, the second from one edge from its new fiber vertex to every old minority-side fiber vertex. Likewise the node width increment is exactly

    a+e_t+sum_{v:t_v!=t}d_v,

since the new within-fiber edges can contribute to adhesion only at a node different from their new endpoint's centroid and then precisely for old vertices in branches other than the centroid branch (not those in the node bag).

By (2) and (3), each of these integer increments is at most w. Indeed if it were >=w+1 then the old adhesion or old node width would be at least n(w+1)-K>nw>=W, contradiction. Hence the extended decomposition has width at most W+w. We have proved

    scw(G_(n+1)) <= scw(G_n)+w.

Equivalently nw-scw(G_n) is nondecreasing in n above the stated threshold. It is an integer in [0,K], so it eventually stabilizes at an integer c_H in this interval. This proves eventual affine screewidth.

For statement 4, suppose every optimal base decomposition has a link of width w. When n>K the majority-centroid base decomposition above has width at most floor((W+K)/n)<=w, so it is optimal. A link of base width w has product adhesion >=nw by (1) when n>=2Delta. Hence W>=nw, proving exactness.

## 5. Scope

For H=K_1, w=1 and scw(K_n)=n-1 for n>=2: the singleton scramble has order n-1, and a two-node decomposition with bag sizes 1 and n-1 has width n-1. Thus the nonzero constant defect cannot be omitted from the general eventual affine statement. For connected nontrivial base graphs with sn(H)=scw(H)=edge connectivity and |V(H)|>sn(H), the thickened singleton scramble shows both invariants equal n times the base invariant eventually (in many such cases this follows already from product edge connectivity).

Together with the companion [gonality theorem](long-complete-factor-gonality-agent8.md), these results show that all three normalized parameters converge to their base values along a growing complete factor; gonality has no additive defect for connected simple H with at least two vertices, while screewidth has an eventual integer defect. No universal equality of these invariants, sharp stabilization index, or balanced higher-dimensional rook formula is claimed.

Sources: Aidun–Morrison, EJC 27(4) (2020), P4.52 (Cartesian-product gonality); Cenek et al., "Scramble number and tree-cut decompositions," arXiv:2209.01459 / ADAM 9(2) (2026), P2.05; Speeter, arXiv:2203.16619v2 (rook scramble and gonality). This new fixed-base asymptotic regime and the stabilization proof are candidate extensions; broader literature and independent proof review remain pending. No new complete-original-problem count is claimed.
