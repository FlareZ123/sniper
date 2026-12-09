# Matched-pair gains improve full-subdivision domination/packing bounds

Agent 46, 1 December 2026. Analytic companion to [the mixed subdivision theorem of Agent 41](strict-coloring-mixed-subdivision-agent41.md), in the research on Cames van Batenburg's Question 4.1. Independent review and comprehensive novelty adjudication pending. All-target full subdivisions, not arbitrary marked targets.

## Theorem

Let J be a finite triangle-free graph, S(J) its once-subdivision (all vertices targeted), and write gamma and rho for its domination and distance-three packing numbers. If J is K5-minor-free, then gamma <= (43/25) rho, improving the preceding 7/4 bound for this girth-eight class. The following refinements hold.

| Base J | general | J has a perfect matching |
|---|---:|---:|
| triangle-free K5-minor-free | 43/25 | 56/33 |
| triangle-free planar | 263/155 | 336/203 |
| bipartite planar | 22/13 | 28/17 |
| triangle-free K4-minor-free | 21/13 | 30/19 |

For K5-minor-free J with a perfect matching Q of size q, rho(S(J))=q holds if and only if every connected component of J is one of K2, K2,2, K3,3. In the planar case only the first two are possible. Thus in this no-surplus class the sharp ratios are 5/3 and 3/2, respectively. If J has a maximum matching for which all nonzero pair-pair cross adjacencies are double (defined below), even without a perfect matching gamma <= (5/3)rho for K5-minor-free J, <=(8/5)rho in the planar case, and <=(3/2)rho in the bipartite planar or K4-minor-free cases.

## 1. Identities and gain blocks

Let n=|V(J)|, Q a maximum matching of size q, and U the independent set of u=n-2q unmatched original vertices. Put m=im(J), the maximum size of an induced matching. The elementary identity in Agent 41's proof is

    gamma(S(J))=n-m.

Indeed if T is the set of original vertices not in a dominating set, every edge of J[T] requires its midpoint and every isolated vertex of J[T] requires an additional incident midpoint (or cannot be unselected if isolated in J). Each nontrivial tree component of J[T] saves at most one compared with selecting all original vertices, and all such components supply an induced matching. Conversely, an induced matching with endpoint set T yields a dominating set consisting of all vertices outside T and all matching midpoints.

Any independent set of original vertices plus midpoints of a matching disjoint from that set is a packing in S(J), and all packings have this form. In particular rho>=q+u. Write x=rho-q, so x>=u. If q=0, J is edgeless and gamma=rho; assume q>0 below.

Contract Q in J. Let H be the graph induced by the q matched-pair vertices of this minor. Triangle-freeness of J implies that between any two matched pairs at most two cross edges exist, and if two exist they are disjoint, forming a perfect matching between the pairs. Call the latter a double adjacency; call a unique cross edge a single adjacency. Write D for the graph of all double adjacencies, on the same q vertices. An independent set of H gives an induced matching in J. The Wagner form of the Four Color Theorem gives m>=q/4 for K5-minor-free J; for K4-minor-free J the standard 2-degeneracy bound gives m>=q/3.

Two local gain blocks, each a disjoint set of matched pairs, are useful:
* A single adjacency between two pairs. Replace their two matching midpoints by the cross-edge midpoint and the two exposed original endpoints. These endpoints are nonadjacent, because there was only one cross edge. This changes two selected vertices to three.
* An induced three-vertex path of H, both adjacencies double. Replace the three matched edges by two cross edges using distinct endpoints of the middle pair. The two exposed outer endpoints are nonadjacent because the outer pairs are nonadjacent in H. This changes three selected vertices to four.

Take any disjoint family of g such blocks. Each block is connected as a set of original vertices of J. Contract each block to one vertex and retain also every original unmatched vertex U; delete the other vertices. This minor is 4-colorable (3-colorable for K4-minor-free J). In one independent color class there are at least (g+u)/4 block-or-unmatched vertices, or (g+u)/3 in the latter class. Simultaneously realize all the gain blocks in that class, keep Q midpoints outside the chosen blocks, and add the unmatched originals in the class. No selected original endpoints in distinct chosen blocks or U are adjacent, and no selected matching midpoint shares endpoints with any other midpoint or selected original. Therefore this is a packing of size at least q+(g+u)/4. Consequently

    g+u <= 4x      (or 3x in the K4-minor-free case).        (1)

This uses a genuine graph minor on connected disjoint branch sets; no assumption that the auxiliary conflict graph is triangle-free is needed.

## 2. Double-adjacency minors

**Lemma.** For any integer t>=3, if J is K_t-minor-free, then D is K_(t-1)-minor-free.

Suppose D has a K_(t-1) minor, represented by disjoint connected pair-vertex sets B_1,...,B_(t-1). For each of the first t-2 sets, the union of both original vertices of every constituent pair is connected in J, by the pair edges and double-adjacency edges; contract it to one branch vertex. Split the final pair-vertex set into two disjoint connected original-vertex sets instead: take a spanning tree of its double adjacencies, assign the two endpoints of a root pair to opposite sets, and propagate along each tree edge using its two disjoint cross edges to keep both sets connected. Each set contains exactly one original vertex from each pair. The two sets are adjacent by a pair edge, and each is adjacent to every other contracted branch set by the double adjacency between their original D-branch sets. The first t-2 branch sets are pairwise adjacent. This is a K_t minor of J, a contradiction.

For planar J, D has no triangle: three mutually double pairs form a six-vertex cubic triangle-free graph, necessarily K3,3. Also D has no K2,3 minor: split both degree-three branch sets into two rails each as above, contract the three other branch sets intact, and obtain K4,3 (hence K3,3) as a minor of J. Thus D is triangle-free outerplanar. For the bounds below only K4-minor-freeness and triangle-freeness of D are needed.

If J is bipartite and planar, D is bipartite. Label each pair by its two J-bipartition classes. Every double adjacency uses the opposite labels, so an odd cycle in D, split into three contiguous nonempty paths, contracts along their two rails to a double triangle whose cross-edge switches have odd total parity. This six-vertex minor, with the three pair edges, is K3,3: by switching labels in two pairs if necessary all three cross matchings go between opposite labels. This contradicts planarity. In the K4-minor-free J case D is a forest by the lemma.

## 3. Quantitative tradeoff

Choose a maximal matching of single adjacencies in H, yielding g1 disjoint two-pair gain blocks. Delete their 2g1 vertices. The residual H1 consists entirely of double adjacencies and is an induced subgraph of D. If J is K5-minor-free, H1 is 3-colorable by Section 2; hence

    m >= (q-2g1)/3.

Combine g1+u<=4x with gamma=2q+u-m to obtain

    gamma <= (5q+8x+u)/3 <= (5q+9x)/3,
    gamma <= 7q/4+u <= 7q/4+x.

The minimum of these two bounds divided by rho=q+x is at most 43/25: writing z=x/q, the first ratio increases and the second decreases, intersecting at z=1/24. For a perfect matching u=0, use the sharper pair (5q+8x)/3 and 7q/4, intersecting at z=1/32 and giving 56/33.

For planar J, H1 is triangle-free K4-minor-free. The fractional coloring result of Beaudou, Foucaud and Naserasr, [arXiv:1610.03999](https://arxiv.org/abs/1610.03999), JCTB 124 (2017), 128–164, gives chi_f<=5/2 for odd-girth at least five (bipartite graphs also satisfy it). Thus m >= 2(q-2g1)/5. Now greedily take disjoint induced three-vertex paths of H1, yielding g2 disjoint three-pair gain blocks. Deleting these paths leaves a graph with no induced three-vertex path, so every component is complete, and since H1 is triangle-free these are isolates or edges. It follows that

    m >= (q-2g1-3g2)/2.

Take 5/13 times the first m-bound and 8/13 times the second:

    m >= (6q-12(g1+g2))/13 >= (6q-48x+12u)/13,

by (1). Hence gamma <= (20q+48x+u)/13 <= (20q+49x)/13. Combining with gamma<=7q/4+x and dividing by q+x, the maximum occurs at z=11/144 and is 263/155. For a perfect matching the sharper bounds intersect at z=11/192 and give 336/203.

If J is planar bipartite, H1 is bipartite by Section 2, so m >= (q-2g1)/2 >= (q-8x+2u)/2. This gives gamma<=3q/2+4x. Together with 7q/4+x the intersection is z=1/12, ratio 22/13. With u=0 the intersection is z=1/16, ratio 28/17.

If J is K4-minor-free, H1 is a forest, and the 3-color version of (1) gives m>=(q-6x+2u)/2. Thus gamma<=3q/2+3x; the original matching contraction is 3-colorable, giving gamma<=5q/3+x. Intersection at z=1/12 gives 21/13; u=0 gives z=1/18 and ratio 30/19.

If there are no single adjacencies to begin with, the independence bounds for H1 give m>=q/3, 2q/5, or q/2 directly, respectively. The three stated improved no-single ratios follow using gamma=2q+u-m and rho>=q+u.

## 4. Exact no-surplus characterization

Assume Q is perfect and rho=q. There cannot be a single adjacency, since the first gain block alone would give a packing of q+1. Nor can H contain an induced three-vertex path, since all its edges are now double and the second gain block would again give q+1. Thus H is a disjoint union of cliques.

A clique of t double pairs induces K_(t,t) in J. To see this, fix a root pair and label its endpoints a,b. In each other pair label x_i as the endpoint adjacent to b and y_i as the endpoint adjacent to a. By triangle-freeness no x_i-x_j or y_i-y_j edges can occur, so every double adjacency has the opposite-label matching. Including the root and all pair edges gives exactly K_(t,t). Since Q is perfect and distinct H-components have no cross edges, these are entire components of J. By Section 2 t<=3 for K5-minor-free J, and planarity forces t<=2. Conversely for J=K_(t,t), a nonempty independent set of original vertices must lie in one bipartition class, and a matching avoiding k of them has at most t-k edges. Thus every packing has at most t vertices and the t matching midpoints attain it. Its induced matching number is one, so gamma=2t-1. Additivity over components proves the equivalence and sharp ratios.

## 5. Scope

All arguments are analytic; the only additional coloring input beyond the standard minor/color equivalences is the explicit fractional coloring theorem cited above. This improves the 7/4 all-target bound of Agent 41 for girth-eight once-subdivisions. It does not improve the arbitrary mixed-target 15/8 bound, and neither the general 5/3 conjectural K5-free subdivision ratio nor the planar 3/2 mixed-target conjecture is settled. Scoped searches for subdivision domination/packing and induced-matching ratios on 1 December 2026 located the source Q4.1 and related general domination papers, not these matched-pair tradeoffs; full external priority remains pending.
