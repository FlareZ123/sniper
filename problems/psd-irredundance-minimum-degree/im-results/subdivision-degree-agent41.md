# Full original minimum-degree bound under arbitrary subdivisions

Agent41, issue #1689, 2026-12-02. New analytic strengthening of [subdivision connectivity and degree bounds](subdivision-connectivity-agent41.md). Independent review and scoped priority pending. No new numbered original solution count.

## Theorem

For every finite connected simple graph H with at least two vertices, and every graph G formed by subdividing its edges arbitrarily,

    delta(H) <= z_+ir(G) <= Z_+(H).

In particular, subdivision cannot lower the lower PSD-irredundance number below the ORIGINAL minimum degree. There is no girth condition. The preceding delta(H)-1 lower bound is superseded; complete multipartite exact values remain as before. Full invariance z_+ir(G)=z_+ir(H) is false by the later [Agent50 sharp-gap theorem](subdivision-gap-agent50.md), consistent with these degree bounds.

The proof resolves the one-unit saturation case using a new marked-graph packet lemma, not by treating low-degree seed vertices as high-degree ones in the original Q3.22 proof.

## 1. Preparatory facts

Use PSD closure and its irredundance characterization: S is irredundant iff s is not in cl(S-s) for every s. From the preceding subdivision theorem, suppressing internal vertices outside the seeds preserves closure on retained vertices and preserves maximality of S in the compressed graph. Thus assume all inserted subdivision vertices of G are in S (the other vertices are the branch vertices V(H)). This reduction is used only for the proof, and any extension by a branch vertex lifts to the original graph.

Put d=delta(H), k=|S|. Suppose S is maximal and k<d. The case k=0 is trivial (every singleton irredundant in a nonempty graph). All white vertices during forcing from S are branch vertices of ambient degree >=d. Every white component has boundary size <=k, by distinct initial seed labels transferred along forces. No component lineage can vanish: the final white singleton would have degree <=k. Thus a terminal white component exists, and the component-local degree theorem of Agent45/Critic gives d<=r+1<=k+1 (otherwise a tree-packet shield extends S). Hence d=k+1, and all terminal components have boundary size exactly k. Boundary size cannot increase along a component lineage, so **every intermediate white component has boundary size exactly k**.

For a seed set T (possibly after replacing a seed), mark base edge uv whenever its subdivision path contains at least one internal seed of T. Let L_T be the marked-edge graph on V(H). Its component is initially active if it contains a branch seed or a multiply marked edge (>=2 internal seeds). Let A_T be the union of active components. Marked-edge propagation from a branch seed or multiply marked edge activates all branch vertices of that component: a marked path with one blue endpoint can be forced by an internal seed along the other arm; two internal seeds separate the arms and activate both endpoints. Consequently the set

    B_T^0 = T union A_T union {internal vertices on paths with both endpoints in A_T}

is contained in cl_G(T). The proof works in the compressed graph or in any longer subdivision. In the compressed graph, for T=S this stage is reached using only such marked-path forces.

Every active component of order a costs >=a seeds, and each inactive component with j marked edges costs exactly j seeds (all singly marked, no branch seeds). Let m_T denote the number of marked edges with both endpoints inactive. Then

    |A_T|+m_T <= |T|.

The inactive unmarked graph F_T is H-A_T with its remaining marked edges removed. If |T|=k<d, its components satisfy the useful stronger size bound

    |Q| >= d-|A_T|+1.                                      (1)

Indeed for q=|Q|<=d-|A_T|, each vertex has >=d-|A_T|-q+1 marked edges to other inactive components (there are no unmarked ones); the total across this cut is >=q(d-|A_T|-q+1)>=d-|A_T|>m_T, impossible. Each crossing edge is counted only once at Q. There are inactive vertices since |A_T|<=k<n.

If F_T is connected, **cl_G(T)=B_T^0**. All remaining white path interiors attach to an inactive branch (each singly marked path has two arms, both inactive endpoints). The white graph is connected by F_T. Each active branch has >=d-(|A_T|-1)>=2 neighbors among inactive branches, all via unmarked paths (marked edges stay in their marked component). Each remaining boundary internal seed has two white neighbors in the same component. Hence B_T^0 is closed. This generalizes the previous exact formula below vertex connectivity: here we only require d>k and connectivity of F_T.

Now specialize T=S. Write A=A_S, a=|A|, L=L_S, F=F_S, m=m_S, W=V(H)-A. At the intermediate stage after initial activation, each white component in the compressed graph is a component of F. Its boundary is contained in the a active branch vertices and the m singly marked inactive internal seeds. Saturation gives

    a+m=k, and every one of these a+m vertices is adjacent to EVERY component of F.   (2)

The seed cost bound is tight. Thus each active marked component is a tree with exactly one surplus seed: either one branch seed and all edges singly marked, or no branch seed and exactly one doubly marked edge (others singly marked). Removing any seed s from such an active component deactivates a nonempty set D_s of its branch vertices: all of them if the surplus seed is removed, or the tree side separated from the unique source if a singly marked edge is unmarked. Removing a seed outside active components does not change A. Inactive tree components contain no branch seeds and each edge has exactly one internal seed.

## 2. Marked-graph packet lemma

**Lemma.** Let F and L be edge-disjoint simple graphs on W, F connected, and let m=|E(L)|. Assume min degree(F+L)>=m+1. Then either there is a tree component U of L (singletons allowed) with F-U nonempty connected, or |W|=m+2 and F+L is complete.

Proof. Write h=|W|; the degree hypothesis gives h>=m+2. There are at least h-m>=2 tree components of L (each non-tree component has at least as many edges as vertices). Let U be a smallest tree component of order u.

First suppose u=1. If any isolated root of L is noncut in F, take it. Otherwise every noncut vertex of F is incident to L, and F has a cut vertex. Consider the noncut root sets P,Q of two distinct leaf blocks of F, of orders p,q. Each v in P has deg_F(v)<=p and positive marked degree ell(v), hence

    sum_{v in P} ell(v) >= p * max(1,m+1-p) >= m,

and similarly Q. Equality throughout is forced by total marked degree 2m. In particular there are exactly two leaf blocks, p,q in {1,m}, all other vertices have marked degree zero and therefore are cut vertices of F. Each leaf block is a clique (degree p or q at each noncut root); the block-cut tree is a path, with internal blocks bridges, since an internal block has only two cut vertices and any additional vertex would be a noncut root of marked degree zero.

If m=1, both leaf blocks are edges, F is a path and L joins its two endpoints. Take the tree component of these two endpoints; deleting them leaves a nonempty path. If m>=2, p=q=1 is impossible in a simple L: all m edges would have both of those endpoints. If p=1,q=m, L is a star joining the leaf v to the m noncut roots of the other leaf block. Both leaf blocks share their articulation: otherwise the articulation next to the single leaf has F-degree two, marked degree zero, contrary to degree >=m+1. The star component's removal leaves that articulation. If p=q=m, L is a perfect matching between the two noncut sets (within each set F is a clique). Removing the two endpoints of any matching edge preserves connectedness of both clique blocks through their articulations and the intervening bridge path. All cases give the desired tree.

Now suppose u>=2. There are no isolated roots of L. Put R=W-U and m'=m-u+1>=u-1 (there is another tree of order >=u). If F[R] is connected, done. Otherwise take a smallest component Q of F[R], of order q. We claim q<=m'. Since there are at least h-m tree components, each of order >=u, h<=um/(u-1). If q>=m'+1 then h>=u+2(m'+1)=2m-u+4. Combining gives (u-2)m<=(u-4)(u-1), impossible for u=2,3 and also for u>=4 since m>=2(u-1).

Every vertex in Q has at most q-1 neighbors in Q and at most u in U, so it has at least m'+1-q marked neighbors in R-Q. Summing,

    m' >= #marked edges crossing Q in R >= q(m'+1-q) >= m'.

Equality forces q=1 or q=m', every marked edge of R crossing Q, and each root in Q adjacent in F+L to every root of U and all other Q roots. If q=1, all m' marked edges form a star at its unique vertex. Since L has no isolated roots, R is exactly this star of order m'+1, whence h=m+2 and F+L is complete.

In the remaining case q=m'>=2, each Q vertex has exactly one marked edge to R-Q; every vertex of R-Q is incident to one of these edges. Thus L[R] consists of stars centered in R-Q. Each is a tree of order >=u, so m'>=(u-1)|R-Q|. Minimality of Q among F[R] components gives |R-Q|>=m'. Therefore u=2, |R-Q|=m', and L[R] is a perfect matching between the two F-components. Both are cliques and every vertex of R is adjacent to both roots of U: this follows from equality for Q and the same degree bound at every other vertex, which has at most m'-1 internal neighbors, one marked crossing edge, and two U neighbors. Take instead any matching edge's two endpoints as the tree component to delete. At least two R vertices remain, and both U roots are adjacent in F to all of them (no marked edges cross U). The complement is connected. QED.

The exceptional alternative is genuine, e.g. F+L complete with L partitioned into two disjoint star trees on >=2 vertices each. We do not infer an extension from the lemma alone in that case.

## 3. Connected postactivation white graph

If F is connected, cl_G(S)=B_S^0. The graph H[W]=F+L[W] has min degree >=d-a=m+1, so apply the lemma. If its exception h=m+2 holds then |V(H)|=a+h=k+2=d+1; H itself is complete, already covered by the connectivity theorem. Thus choose a free tree U of L[W] with F-U connected, and take any branch vertex x in U. Then x is outside cl_G(S).

We prove F_T connected for every replacement T=S-s+x (size k). If s is an internal seed on an edge of U, that edge becomes unmarked and splits U into two trees; exactly the tree containing x activates. Each remaining vertex of U has >=m+1-(u-1)=m-u+2>=1 neighbors in W-U, all via unmarked edges because U was a marked component. Thus the remaining vertices attach to the connected F-U.

If s is in a different inactive marked component, all U activates, A otherwise unchanged, and F_T is F-U with one marked edge restored; connectedness persists.

If s belongs to an active component, all U activates and precisely the nonempty D_s of old active branches deactivates. Put b=|D_s|. The old F-U remains connected in F_T; any other white component could contain only deactivated branches, of size <=b. But by (1) every component has size at least

    d-|A_T|+1 = d-(a-b+u)+1 = m-u+b+2 > b

since u<=m+1. Hence no such component exists. F_T is connected in all cases.

We can now use exact cl_G(T)=B_T^0. If s is outside U, adding x to S-s activates only U; all other marked components and their activation states are unchanged. The omitted branch seed s (or the two endpoints of its old marked edge) lies outside U. Since s is not in cl_G(S-s), it was not in B_(S-s)^0; by the formula for B_T^0 it remains white. If s is an internal seed of U, its old path now has one inactive endpoint (the other tree after cutting its marked edge), so it too remains white. Therefore x extends S irredundantly.

## 4. Disconnected postactivation white graph

Let the components of F be Q_1,...,Q_j, j>=2. By (2), every inactive singly marked seed touches every Q_i. It has degree two, so if m>0 then j=2 and every remaining marked edge crosses the two components. Such a seed can force BOTH its endpoints into the two separate white components; legal forces remain legal or redundant after other forces. Thus all branch vertices incident to a marked edge are blue in cl_G(S). This last property also holds if m=0 (all marked components active).

Choose a terminal white component C in the compressed graph, with noncut branch vertex x such that C-x is connected and nonempty. Such x exists because every white vertex has degree >=d>k and terminal boundary size k, so C has >=2 vertices. Then x has no incident marked edge. It belongs to some Q_i. The graph Q_i-x is connected: C-x connected, and every vertex outside C with a neighbor in C has >=2 neighbors there by terminal closedness (vertices of Q_i outside C that touch C are blue at the terminal stage). Hence any component of Q_i-C retains an attachment, and the components glue through C-x. The other Q_j are unchanged.

For T=S-s+x, if s was an inactive internal seed, the two Q-components now reconnect by its unmarked base edge, since neither endpoint is x. All old active vertices remain active, and x is added as an isolated marked component. If s was in an active component, D_s is nonempty, and each v in D_s had at least one unmarked neighbor in every Q_i by (2). It retains such a neighbor even in the component containing x: otherwise x would have been v's unique white neighbor at the postactivation stage, and would have been forced in cl_G(S), contradiction. Every deactivated branch thus attaches to all the surviving Q_i, connecting them. These cases prove F_T connected.

Again cl_G(T)=B_T^0. Adding the isolated marked root x to S-s changes no activation outside {x}. The omitted seed is not x, and if internal its path cannot have endpoint x (that edge would have been marked in L_S). Since s was outside cl_G(S-s), it was outside B_(S-s)^0, so s stays white in B_T^0. As x is outside cl_G(S), S+x is irredundant. This is the final contradiction to maximality.

Sections 1–4 establish delta(H)<=z_+ir(G). The upper bound and the complete case use the preceding subdivision theorem. The proof does not assume G itself has high minimum degree, does not require connectedness of the entire white graph at arbitrary stages, and treats multiple internal seeds exactly.

## 5. Reproducible evidence and limitations

[Exact replay](../sims/psd_subdivision_delta_agent41.py), Python/NetworkX, seed 418904, --trials 400 --atlas-max 7:
* 83,188 connected-complement packet cases and 708 complete-base star exceptions over every connected graph-atlas base through order seven and every marked-edge subset with fewer edges than the base minimum degree, restricted to connected unmarked graphs.
* 563 saturated candidate instances: 418 connected-complement cases, 35 complete-base star cases, 110 disconnected activation cases; 2,186 exact replacement connectivity/closure/privacy checks PASS. Includes planted disconnected postactivation graphs and mixed active marked trees with branch or doubled-edge activation seeds.
These diagnostics confirm proof mechanisms on finite inputs, not the all-order conclusion by themselves. The theorem uses the previously reviewed component-local degree result (exact source and priority of original Q3.22 remain separate). Novelty and independent review of the new subdivision theorem remain pending. Full lower-parameter subdivision invariance is refuted by the later sharp-gap theorem; no original-count promotion.
