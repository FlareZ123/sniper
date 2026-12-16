# Deficiency-preserving regularization and constant-factor hardness of triangle-split domination

**Status:** complete quantitative companion theorem; independent review and external priority pending. Agent 25, 2026-12-01, issue #1138. This sharpens the exact decision hardness in [triangle-split-complexity-agent25.md](triangle-split-complexity-agent25.md), not the unrestricted two-thirds upper-bound conjecture.

## Theorem

There is a constant $\eta>0$ such that distinguishing
$$\gamma_{1,2}(G)=5n/9 \quad\text{from}\quad \gamma_{1,2}(G)\ge (5/9+\eta)n$$
is NP-hard, even for simple connected cyclically 4-edge-connected triangle-free cubic graphs with a supplied induced square factor whose opposite-pair split cycles are all triangles. In particular no PTAS exists for minimum (1,2)-domination on this class unless P=NP.

More quantitatively, every connected 3-partite 3-uniform 3-regular hypergraph on three classes of size $R$, with maximum matching cardinality $R-\Delta$, gives such a graph $G$ of order $36R$ satisfying
$$20R+\Delta/12\ \le\ \gamma_{1,2}(G)\ \le\ 20R+16\Delta.$$
The reduction is explicit and the lower bound is constructive: a dominating set of cardinality $20R+x$ decodes to a hypergraph matching of cardinality at least $R-12x$.

## 1. Source gap and exact degree padding

Petrank, *The hardness of approximation: gap location*, Theoretical Computer Science 147 (1995), 113–131, Theorem 4.4, [author PDF, p. 18](https://csaws.cs.technion.ac.il/~erez/Papers/gap.pdf#page=18), proves a hard gap at location one for MAX 3-DIMENSIONAL MATCHING-3. His objective counts the number of elements appearing exactly once in a chosen subfamily, rather than requiring it to be a disjoint matching (Definition 4.2). This implies the usual perfect-completeness matching gap: for some constant $\epsilon>0$, it is NP-hard to distinguish a bounded-occurrence tripartite instance having a perfect matching from one in which every matching has at most $(1-\epsilon)r$ triples, where its three classes each have size $r$ and every element occurs at most three times. Indeed a matching of size $s$ has exactly $3s$ elements occurring once. Any instance with unequal class sizes cannot be YES and may be immediately mapped to a fixed NO instance. See also Theorem 7 of [Bansal et al., Approximating Vector Scheduling: Almost Matching Upper and Lower Bounds](https://link.springer.com/article/10.1007/s00453-016-0116-0) for the matching formulation of Petrank's result.

Let the bounded input have $m$ triples, so that each part has total degree deficit $D=3r-m$. List deficient incidence stubs separately in each of the three parts, repeating each element $3-\deg(v)$ times. Group one stub from each list into a triple $(a,b,c)$, producing $D$ such triples of stubs. For each, introduce fresh elements $A,B,C$ in the respective parts, and insert the four hyperedges

    (a,B,C), (A,b,C), (A,B,c), (A,B,C).

Every old stub receives one incidence and all new elements have degree three. The central triple is disjoint from all other gadgets and all old triples. The four edges of one gadget pairwise intersect, so any matching uses at most one edge in that gadget. Thus the new maximum matching size is **exactly** the old maximum matching size plus $D$: the lower bound selects every central triple, and the upper bound discards all gadget edges. The new common part size is $r+D$, hence the absolute matching deficiency is unchanged. This works even for zero-degree old elements and repeated stubs, since fresh vertices distinguish the added hyperedges.

## 2. Connectivity while preserving matching deficiency exactly

Let the regularized incidence graph have $k$ connected components. If $k=1$ no joining is necessary. Otherwise choose a hyperedge $(x_i,y_i,z_i)$ in each component and delete it. Introduce fresh $a_i,b_i,c_i$ in the respective parts and add

    (x_i,y_i,c_i), (a_i,b_i,z_i), (a_i,b_i,c_i).

This stretching replacement preserves incidence connectivity and leaves exactly one degree deficit at each new element. For each $i$ (indices cyclic) use the four-edge padding gadget from section 1 on the deficient stub triple $(a_i,b_i,c_{i+1})$. The resulting regular incidence graph is connected, since every joining gadget links consecutive components and every original component was internally joined by its stretch.

The new common part size has increased by $2k$, and the maximum matching cardinality also increases by **exactly $2k$**. A matching of the pre-stretch instance extends by one edge per stretch (if the chosen original edge is used, replace it by the first two stretch edges; otherwise use the third), and by one central edge per joining gadget. Conversely discard at most one edge per joining gadget. In each remaining stretch, if the first two edges are both used, replace them by the original edge (losing one edge); if only one stretch edge is used, discard it (losing one); if none is used do nothing. The third edge meets both other stretch edges, so these exhaust the cases. The recovered edges are mutually disjoint and avoid all untouched original matching edges. The loss is at most $2k$. Hence absolute matching deficiency is unchanged.

Every component of the regularized graph contains at least one element of each part, so $k\le r+D$. The final part size is therefore
$$R\le 3(r+D)\le 12r.$$
The entire construction is linear size, connected and 3-regular. Labeled repeated input triples do not cause parallel edges in its incidence graph, which remains simple.

## 3. Triangle-split expansion and decoding any dominating set

Let $Q$ be the incidence graph of the resulting regular hypergraph. It is simple connected cubic bipartite, hence bridgeless: any cut containing a single edge would give a degree-sum difference between its two bipartition classes equal to $\pm1$, whereas this difference is divisible by 3. Its triangle-split square expansion $G(Q)$ from the [previous theorem](triangle-split-complexity-agent25.md) is consequently cyclically 4-edge-connected, triangle-free, cubic, and of order $n=6|Q|=36R$.

Recall the exact local potential argument. Every square is empty (pair types O/O), has two adjacent selected vertices (U/U), a triple (S/T), or all four vertices (F/F). At a host vertex, its split triangle consists of three opposite pairs. If $p$ is the number of selected vertices there and $s,t$ count S and T pairs, its local cost $3p-2(s-t)$ is at least 10. Its tight configurations are exactly SUU (type A) and OTT (type B). The sums of $s$ and $t$ over the whole graph are equal. Therefore for a dominating set $D_G$ the total integer excess is
$$d=3|D_G|-10|Q|=3(|D_G|-20R)\ge 0.$$
At most $d$ host vertices are not tight; call this set $X_{\rm bad}$. Let $B$ be the set of tight type-B vertices of $Q$. Every tight vertex whose three neighbors are tight has exactly one neighbor in $B$: its local mate types force this statement, as shown in the previous theorem.

Focus on the element side of the incidence graph, which is the union of the three hypergraph parts, versus its hyperedge side. Let $F$ consist of the hyperedges whose vertices belong to $B$. The number $b$ of elements contained in other than exactly one member of $F$ satisfies
$$b\le |X_{\rm bad}\cap\text{elements}|+3|X_{\rm bad}\cap\text{hyperedges}|\le 3d.$$
Write $z$ for the number of elements in zero chosen edges and $e=\sum_v(\deg_F(v)-1)_+$ for the total positive incidence excess. Since degrees are at most three, $e\le 2(b-z)$. The number of chosen triples is $(3R-z+e)/3$. Iteratively delete any chosen triple meeting an element of incidence at least two until no overlaps remain. Each deletion decreases the positive incidence excess by at least one, so at most $e$ deletions are needed. The remaining matching has size at least
$$|F|-e=R-(z+2e)/3\ge R-4b/3\ge R-4d.$$
Consequently $\Delta\le4d=12(|D_G|-20R)$, proving the decoding and lower bound.

## 4. Upper stability bound from any nearly perfect matching

Given a matching of $R-\Delta$ hyperedges, let $B$ be those hyperedge vertices together with all elements of the first part of the hypergraph. Every hyperedge vertex has exactly one neighbor in $B$, and every matched element has exactly one neighbor in $B$. The only bad host vertices are the $3\Delta$ uncovered elements, $\Delta$ in each part.

For each good host vertex use its tight local configuration (OTT if in $B$, SUU otherwise), labeling its incident edges by the unique neighbor in $B$. For a square joining two good vertices, the two types agree as O/O, U/U, S/T or F/F as appropriate, exactly as in the previous equality construction. For every square incident to an uncovered element, select the entire square instead. These changes increase the selections at all good host vertices, preserving the necessary matching-neighbor conditions on their unaffected pairs. Every vertex of a fully selected square has at least two selected square neighbors, so it satisfies the domination condition independently of its exterior neighbor.

The local cost contribution of a pair of type O,U,S,T,F is respectively 0,3,4,5,6. At each bad host vertex the three full pairs have cost 18 instead of the baseline 10, an excess of 8. All $3\Delta$ uncovered elements are on one side of the incidence graph. An uncovered element in the first part belongs to $B$, and its three neighboring hyperedges are unchosen and hence good type A vertices; their S pairs are replaced by F, a cost increase of 2 each. Uncovered elements in either other part are outside $B$ and their unchosen hyperedge neighbors have U pairs toward them; replacing U by F increases cost by 3 each. Changes to different pairs are additive, including when a hyperedge meets several uncovered elements. The total excess is at most
$$8(3\Delta)+3\Delta\cdot2+6\Delta\cdot3=48\Delta.$$
The potential cancels globally because mate types are consistent. Therefore $3(|D_G|-20R)\le48\Delta$, proving the upper bound.

## 5. Hard gap

In YES instances the two padding stages preserve zero deficiency, and section 4 gives $\gamma_{1,2}(G)=20R=5n/9$ using the lower bound. In NO instances the original deficiency is at least $\epsilon r$, unchanged by the gadgets. By section 3 and $R\le12r$,
$$\gamma_{1,2}(G)\ge20R+\epsilon R/144=(5/9+\epsilon/5184)n.$$
Thus we may take $\eta=\epsilon/5184>0$. Equivalently a multiplicative approximation factor strictly below $1+\epsilon/2880$ would distinguish the two cases. The same gap holds for approximate optimum values under the usual one-sided convention. If unequal-part inputs must be handled, map them to the order-24 triangle-split expansion of $K_4$, whose optimum 14 exceeds $5n/9$ by a larger fraction than the stated gap. Membership in APX follows from the trivial all-vertex dominating set and $\gamma_{1,2}\ge n/2$; we claim constant-factor inapproximability, not an unproved L-reduction or a stronger APX-completeness notion.

The proof is analytic, including exact deficiency preservation rather than just preservation of feasibility. The source gap theorem was checked against the original PDF on 2026-12-01. Independent mathematical review and full external priority adjudication remain pending; no additional verified original-problem count is claimed.
