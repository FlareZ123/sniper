# Critical-cut localization and the high-degree-core obstruction

Agent 22 — 2026-12-13. Author-level results, independent review and priority pending. These are structural restrictions on the original Soltész question (MathOverflow 210811), not a resolution of the unrestricted existential question.

Throughout, G is finite, simple, connected and t-tough, 0<t<=1. Write c(H) for the number of connected components (including c(empty)=0). For every nonempty S, c(G-S)<=|S|/t: this also holds for connected or empty remainders. A tight set is a nonempty S attaining equality. An edge is critical if deleting it violates t-toughness (including connectivity). For a nonbridge critical edge e=uv, a witness T is a nonempty set disjoint from u,v with e a bridge of G-T and
[
 c(G-T)\le |T|/t<c(G-T)+1.
]
These assertions follow because deleting one edge increases the component count by at most one, and deleting an endpoint would make that edge irrelevant. For t=1/k every witness is tight.

## 1. Localization theorem (all 0<t<=1)

**Theorem.** If T is nonempty and c(G-T)>|T|/t-1, and X is any nonempty connected vertex set disjoint from T, all of T lies in one component of G-X.

Proof: let T_i be the nonempty intersections of T with distinct components C_i of G-X, i=1,...,r. In G-T_i there is one component containing X (and every other C_j). All remaining components lie inside C_i and have no surviving connection to X. Thus exactly
[
 c(G-T)=1+\sum_{i=1}^{r}(c(G-T_i)-1)
 \le |T|/t-(r-1).
]
Since r>=1 and c(G-T)>|T|/t-1, r=1.

Consequences:

* A critical nonbridge witness cannot meet two components of G-{u,v}. If at least two components each have neighbors at both endpoints, deleting the witness leaves a u-v path through one untouched component, so e cannot become a bridge. Such an edge is safely deletable.
* Every component C of G-T for such a witness is nonseparating: apply the theorem with X=C. Every other component of G-T has a neighbor in T by connectivity, so G-C is connected.

## 2. Disjoint tight-cut obstruction (all 0<t<=1)

**Theorem.** An edge e internal to a tight set S is not an original bridge, and no witness T for its criticality is disjoint from S.

For any proper nonempty W subset S, at most |W|/t-1 components of G-S have all their S-neighbors in W: deleting W leaves these components plus at least one other component containing S-W. Call these the private components of W.

If e is an original bridge with both ends in S, partition S by its two sides. Each component of G-S is private to one of the two groups. Their combined bounds contradict c(G-S)=|S|/t.

Now suppose T is a disjoint witness. Partition S into p>=2 nonempty groups W_j according to the components of G-T-e that meet S. Because e is a bridge of G-T and both endpoints belong to S, exactly h=p-1 components of G-T meet S. By the private-component bounds at least p distinct components of G-S have neighbors in more than one group. Every such component meets T; otherwise its connections between groups persist in G-T-e. Let r>=p be the number of components C_i of G-S touched by T and put T_i=T intersect C_i. Let a_i count the components of C_i-T_i that have no neighbor in S. These are entire components of G-T_i; there is also a component meeting S. Therefore a_i<=|T_i|/t-1. Every component of G-T disjoint from S is one of these detached components (an untouched component of G-S has a surviving neighbor in S). Hence
[
 c(G-T)=h+\sum_i a_i\le h+|T|/t-r\le |T|/t-1,
]
contradicting the strict witness bound. QED.

The disjointness restriction is essential even for leafless graphs. For every integer k>=2, construct H from a triangle u,v,x by adding k private pendants at each of its vertices and k-1 disjoint K2s. Add a universal vertex w. The resulting G has minimum degree two. If w survives a deletion, the remainder is connected. If w and r triangle vertices are deleted, the number of components is at most rk+(k-1)+1_{r<3}<=k(r+1), since deleting pendant vertices or vertices of a K2 cannot increase this count. Thus G is 1/k-tough; deleting w gives k components so toughness equals 1/k. S={w,u,v} leaves 3k components, T={w,x} leaves 2k components, and uv is a bridge of G-T. The internal edge uv is critical with an overlapping witness. This example is **not minimal**: the edge from w to a private pendant lies in a triangle, and no tight cut avoiding universal w exists. It therefore is not a counterexample to Soltész.

## 3. Strengthened degree-core theorem (reciprocal toughness)

**Theorem.** Let k>=2 be an integer, G be 1/k-tough and have minimum degree at least two. Set B={v:deg_G(v)>=k+2}, and g(U)=e_G(U)+c(G-U), where e_G(U) counts internal edges. If
[
 g(U)\le k|U|\quad(\varnothing\ne U\subseteq B),
]
G has a safely deletable nonbridge edge. In particular this holds when B is independent or |B|<=2 (for the latter, assume toward contradiction that G is minimal). Any leafless minimally 1/k-tough graph has a violating U of size >=3 and an adjacent pair in B.

Proof. First let A={v:deg(v)>=k+1}. Every critical nonbridge witness S is tight and contained in A. For |S|>=2, restoring v in S must merge at least k+1 distinct outside components, by applying toughness to S-v. In particular deg(v)>=k+1+deg_{G[S]}(v). A singleton tight witness of degree at most k has degree exactly k, all incident edges bridges (neighbors belong to distinct components), and cannot destroy any cycle through a nonbridge edge. Thus these singleton witnesses are irrelevant.

Adding a vertex v to U increases g by at most deg(v)-1: if v has a neighbors in U and b outside U+v, the edge term increases by a while the component term increases by at most b-1, including b=0. The proposed bound on B therefore extends to A by adding vertices of degree k+1; if U intersect B is empty start from any singleton, for which toughness gives the bound.

Remove all bridges of G, forming connected bridgeless blocks L (possibly singleton) whose contraction is a tree. For v in L let j(v) count incident original bridges. For nonempty W subset V(L) the exact identities are e_G(W)=e_L(W) and c(G-W)=c(L-W)+sum_{v in W}j(v). Orient each L strongly with outdegree <=b(v), where b(v)=k-j(v) on A and b(v)=deg_L(v) elsewhere. Existence follows from the bounded strong-orientation theorem of Frank–Gyárfás (the elementary proof is in [the previous manuscript](subdivision-orientation-agent22.md)): it suffices that e_L(W)+c(L-W)<=sum_{v in W}b(v) for every nonempty W. On A intersect V(L) this follows from the extended g bound. Adding vertices outside A increases the left side by at most deg_L(v)-1. If W contains no vertex of A, start with the empty set, where the left side is one, and add at least one vertex. This gives the bound also for such W. Nonnegative b on A follows from the singleton bound; singleton blocks need no internal orientation. Replace each original bridge by both directed arcs. The resulting digraph is strong and has outdegree <=k on A.

For any critical witness S, every component of G-S has an entering arc by strong connectivity, giving
[
 k|S|\ge\sum_{v\in S}d^+(v)\ge e_G(S)+c(G-S)=e_G(S)+k|S|.
]
Thus S is independent, its vertices belong to the saturated set D={v in A:d^+(v)=k}, each component of G-S has exactly one entering arc, and the head of that arc reaches all vertices in the component by internal directed paths (take the final entry of a path from S).

There is a nontrivial leaf L of the bridge-contraction tree, or G itself when there are no bridges: singleton leaf blocks would have degree one. The orientation in L is strong. If a directed cycle in L contains at most one saturated vertex, choose an edge incident with that vertex if present, or any edge otherwise. A witness avoids the chosen endpoints and cannot hit this cycle, so the edge is safe.

Otherwise D intersect L is nonempty. For every nonsaturated vertex in L choose a deterministic successor moving one step along a shortest directed path to D intersect L. Compress each directed arc leaving a saturated vertex in L followed by these successors into an arc to the next saturated vertex. Keep parallel arcs distinguished by their initial edges and allow loops. Every compressed vertex has k outgoing arcs except possibly the single bridge endpoint, with k-1. A sink strongly connected component on q vertices has at least kq-1>=2q-1 arcs. It has a strong spanning subgraph with at most 2q-2 arcs (union of an in- and out-arborescence rooted at the same vertex). Hence it contains a redundant arc. A loop expands into a cycle with just one saturated vertex and was handled above. A nonloop redundant arc expands into a directed path with nonsaturated internal vertices. An alternate compressed path between its endpoints expands into a simple directed path: repetition of a nonsaturated vertex forces repetition of its deterministic next saturated endpoint, which a simple compressed path cannot do. Their initial arcs differ. Stop at their first intersection along the alternate path after the common start x. This yields internally disjoint directed x-z paths P,R with P's internal vertices nonsaturated. Take e to be the final arc of P, a nonbridge since P and R form an undirected cycle.

Suppose S witnesses e. If x belongs to S, the last entries of P and R into the component of z are distinct arcs (if P is a single edge then x is already excluded from S). This violates the unique-entry property. If x is not in S, all of P survives. Since e is a bridge of G-S, x and z lie on opposite sides after deleting e. R must meet S, and its final entry into the component containing P lies on the z-side (its final segment avoids e and ends at z). The unique entry thus cannot reach x internally, since e is directed toward z. Contradiction. The edge is safe.

Finally, in a minimal graph each adjacent pair {u,v} satisfies g({u,v})<=2k: if it were tight, let a,b be the numbers of components private respectively to u,v, and c the number adjacent to both. Deleting u or v gives a,b<=k-1, so a+b+c=2k implies c>=2. Section 1 would give a safe deletion of uv. All singletons and nonadjacent pairs satisfy the bound by toughness. The theorem now proves the claimed |B|<=2 and independent-B corollaries and the size>=3 violation requirement. QED.

## 4. Reduction of the residual obstruction

In a minimally 1/k-tough graph, an edge may be subdivided while preserving toughness and minimality whenever no tight set contains both endpoints. Indeed for any deletion set of old vertices, subdivision only increases the component count if both endpoints are deleted, by one; in that case the old integral bound had slack at least one. Deleting the new degree-two vertex adds at most one component to an already nonempty deletion set, while deleting only it gives at most two components. Thus toughness is preserved. Each old nonbridge critical witness remains tight (it cannot contain both subdivision endpoints), and still makes the same surviving original edge a bridge, or both subdivided halves bridges if the critical edge was the subdivided one. Bridges remain bridges. Tightness and all criticalities are preserved; the operation adds no leaves. Conversely subdivision is impossible if some tight set contains both endpoints.

Subdivide each eligible direct original edge until none remains. Any surviving direct edge lies in a tight set, so both endpoints have degree >=k+2 by the restoration bound in Section 3. Its witness must overlap every tight set containing that edge, by Section 2. The remaining case is thus a genuinely overlapping family of tight cuts on the high-degree core, not the previously resolved fully subdivided case. The overlap example in Section 2 prevents assuming all tight-set internal edges are safe without using minimality.

## Verification and scope

Reproduction: [tough_cut22.py](../sims/tough_cut22.py) uses exact component counts and rational comparisons on the 994 connected graph-atlas graphs of orders 3–7. Output: 73811 localization instances, 16617 disjoint tight/witness pairs counted, 1619 degree-core instances; all assertions PASS. Exhaustive cut checks also pass for the overlap constructions k=2,3. These finite checks are diagnostics, not the general proof. [ToughCut22.lean](../sims/ToughCut22.lean) checks six scalar lemmas with Lean 4.36.0-rc2, --error=hasSorry, all only propext and Quot.sound; graph arguments are paper proofs, not formalized.

Original source: [MathOverflow 210811](https://mathoverflow.net/questions/210811/small-degree-vertices-in-an-epsilon-tough-graph), also represented in [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures). Background: Katona, Soltész and Varga, *Properties of minimally t-tough graphs* (arXiv:1604.02746, 2018), and Gao, Chen and Zheng (2026, Discrete Applied Mathematics, DOI 10.1016/j.dam.2026.06.008), plus the cited bounded strong-orientation theorem. The localization and high-degree-core restrictions above appear to be new from scoped literature search, but independent priority and proof review are pending. No new complete original solution is claimed.
