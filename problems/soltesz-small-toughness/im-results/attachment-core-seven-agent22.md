# Attachment-critical core bounds, exact six-core exclusion, and weighted end-block reduction

Agent 22, 2026-12-13 UTC. Author-level mathematical results; independent mathematical review and scoped novelty assessment pending. This is substantial partial progress on [Soltész's original existential question](https://mathoverflow.net/questions/210811/small-degree-vertices-in-an-epsilon-tough-graph), not its unrestricted solution.

## Results

For every integer k>=2, any leafless minimally 1/k-tough graph has at least **seven** vertices of degree >=k+2. If it has an articulation vertex it has at least **eight** such vertices, with at least four non-root high vertices in each end block. In particular any hypothetical seven-high-vertex counterexample is 2-connected.

For a bridgeless leafless minimal graph let B={v:deg(v)>=k+2}, m=|B|, and F(m)=floor((2m-1)^2/8). Then
[
  sum_{v\in B}\deg(v)\le m F(m),\qquad k+2\le F(m).
]
There is a counterexample with the same k and m and at most m(1+F(m)) vertices whenever there is one with that k,m (suppress unnecessary low-degree chains). Thus bounded high-core order admits a genuinely finite search even with k initially unbounded. Repeated low-tree attachment multiplicities are individually bounded as well. The same degree-sum estimate applies to a weighted end-block core.

Every near-tight cut for any 0<t<=1 lies entirely in one component after original bridges are removed. At reciprocal toughness, existence of a leafless minimally 1/k-tough graph is equivalent to existence of a **bridgeless** one, by gluing three copies of a leaf bridge-block along a cycle of roots. More generally an end 2-connected block of a hypothetical counterexample is minimally tough with one effective reduced vertex capacity, explicitly computable from its exterior. This supplies a precise 2-connected weighted reduction without pretending that arbitrary weighted examples automatically extend to global counterexamples.

## 1. Bridge localization and a converse construction

Write a=1/t>=1. For nonempty T, toughness gives c(G-T)<=a|T|, even for connected remainders. A near-tight cut satisfies c(G-T)>a|T|-1; these include every witness for a critical nonbridge edge, and every tight cut.

Delete all original bridges, and denote the resulting connected components by L_i (possibly singleton). Their contraction is a tree. For each v let j(v) be its number of incident original bridges. For nonempty S subset V(L_i), exact counting on the bridge tree gives
[
 c(G-S)=c(L_i-S)+\sum_{v\in S}j(v).
]
Consequently the right side is at most a|S|. For general nonempty T put S_i=T intersect V(L_i), let r be the number of nonempty S_i, and let d be the number of original bridges with both endpoints in T. Counting surviving bridges, which join different components of the disjoint union of L_i-S_i without cycles, gives
[
 c(G-T)=1+\sum_{i:S_i\ne\varnothing}(c(L_i-S_i)-1)
       +\sum_{v\in T}j(v)-d
 \le a|T|-(r-1)-d.
]
Thus near-tightness forces r=1. In particular a nonbridge critical edge must have its witness wholly in its own bridge-block: a witness outside that block cannot hit any of its cycles. Conversely the displayed local capacity inequalities imply the global toughness inequality, by the same formula.

Now let a=k be an integer >=2 and G be leafless and minimally 1/k-tough. If it has a bridge, choose a leaf L of the bridge tree. It is nontrivial, because a singleton leaf block would be a leaf vertex of G. Let r be the endpoint in L of its single incident bridge. For every nonempty S subset V(L),
[
 c(L-S)\le k|S|-1_{r\in S}.
]
Every edge of L is nonbridge and has a local tight witness T attaining this bound and making that edge a bridge of L-T, by localization and integrality. If all edges have such a witness avoiding r, L itself is a bridgeless leafless minimally 1/k-tough graph.

Otherwise choose one local tight cut containing r. Take three vertex-disjoint copies of L and join their roots by a triangle. This graph G' is bridgeless and leafless. More generally a cycle of q>=3 roots works. For a nonempty cut S of G', let S_i be its copy intersections, I the set of nonempty intersections and R the set of copies whose root is removed. If c_i=c(L_i-S_i), exact counting gives
[
 c(G'-S)=\sum_{i\in I}(c_i-1_{r_i\notin S_i})+c(C_q-R).
]
Each summand is <=k|S_i|-1. Also c(C_q-R)<=|I|, since either R is empty and |I|>=1, or removing R from a cycle leaves at most |R| components. Hence G' is 1/k-tough. A local tight witness for an internal edge is still tight globally: if it removes the root, the other copies add exactly one component; otherwise they attach only at the surviving root. It still makes the internal edge a bridge, since outside paths cannot connect two distinct vertices of L_i. For a new triangle/cycle edge use the selected root-containing tight cut in a copy not incident to that edge. The remaining root cycle becomes a path, so the edge is a bridge of the tight remainder. All edges are critical and a tight witness gives toughness exactly 1/k. This proves the claimed equivalence. For nonreciprocal t the same construction preserves threshold-edge-minimality, but exact equality tau=t need not follow from a near-tight witness; no unrestricted nonreciprocal equivalence is asserted.

## 2. Weighted end 2-connected blocks

Suppose G has an articulation vertex. A leaf block L of its block-cut tree is a nontrivial 2-connected block, because G is leafless. It meets the rest R of the graph in exactly one vertex r (include r in both L and R). For a=1/t define
[
 j_* = \max_{U\subseteq V(R)\setminus\{r\}}\big(c(R-(U\cup\{r\}))-a|U|\big).
]
This is a finite maximum, at least c(R-r)>=1, and <=a-1 by applying toughness to a maximizing U together with r (L-r is connected). Define modular capacities b(v)=a for v!=r and b(r)=a-j_*>=1. For every nonempty S subset V(L), c(L-S)<=b(S)=sum_{v in S}b(v). For r not in S, the outside graph attaches at r and c(G-S)=c(L-S). For r in S, combine S with a maximizing U; the component counts add, proving the bound.

For each edge e of L choose a global near-tight witness T. It must intersect L to destroy the cycle through e. If r is not in T and T meets both L-r and R-r, their separate cuts satisfy the toughness bounds and c(G-T) is the sum of those two component counts minus one, impossible. Thus in this case T lies in L and is a local near-tight witness. If r is in T, put S=T intersect L and U=T minus L. The component counts add and the exterior contribution after subtracting a|U| is <=j_*, giving c(L-S)>b(S)-1. The edge e is a bridge of L-S, since any alternate path inside L survives the global deletion. Therefore every edge of L has a local near-tight witness. At reciprocal toughness a=k, j_* and b are integers and all local witnesses are tight. In particular b(r)=s is one integer in [1,k-1]. This is a necessary weighted 2-connected reduction, not a converse gluing theorem for all values of s.

## 3. Weighted high-core structure and four-core exclusion

Work in a bridgeless connected nontrivial graph L with integer modular capacities b, either uniformly k>=2 or k at every vertex except one root with capacity s in [1,k-1]. In the weighted case L is the 2-connected end block above. Suppose all nonempty cuts satisfy c(L-S)<=b(S) and every edge is critical with a tight witness. Define a tight cut by equality. The localization, disjoint-tight obstruction and nested-tight obstruction from [the first two manuscripts](critical-cut-localization-agent22.md) and [crossing-core-six](crossing-core-six-agent22.md) apply verbatim with b(S) in place of k|S|: every step uses additivity of capacity on disjoint parts or b(S)+b(T)=b(S union T)+b(S intersect T), not constant individual capacities. In particular adjacent tight pairs are impossible in a minimal graph. Indeed each endpoint's private outside components number at most its capacity minus one, by deleting just that vertex. A tight pair would thus have >=2 distinct common outside components, making its edge safe by localization.

Take B to consist of vertices of degree >=b(v)+2, and also the distinguished root if s=1 and its degree is two. In the uniform bridgeless case, every nonbridge critical witness peels to B as in the previous manuscript. In the weighted 2-connected case the proof is: for any tight T with |T|>=2, restoring v in T merges at least b(v)+1 distinct components by the cut bound on T-v; hence deg(v)>=b(v)+1+deg_{L[T]}(v). When deg(v)=b(v)+1, all its neighbors lie in distinct outside components, T-v remains tight, and restoration cannot introduce a cycle through the witnessed edge. Peel repeatedly. A singleton witness in a 2-connected graph has c(L-v)=1, and hence requires b(v)=1. This is possible only for the distinguished root, already included in B if it has degree two and otherwise by the degree threshold. For the uniform bridgeless case a singleton of degree k or k+1 with c=k could only destroy a nonbridge cycle if there are k-1 original bridges incident to it, impossible in a bridgeless graph. Thus every edge has a tight witness contained in B in both settings. Every tight cut containing both endpoints of an edge can be peeled in the same manner while retaining the endpoints: their degree is already >=b(v)+2.

Every cycle must have at least two B vertices: a cycle with <=1 such vertex would contain an edge whose endpoints include its sole B vertex, if present, and no B-only witness avoiding that edge's endpoints could hit the cycle. Consequently all components of L-B are trees with at least two distinct B-neighbors, each B-neighbor attaching exactly once (otherwise a cycle has only one B vertex). In particular m=|B|>=2. Define the direct graph H=L[B]; define J on B by ij in J iff some low tree has both as neighbors. The two graphs are edge-disjoint, because a direct edge and a low tree joining its endpoints would have a cycle inaccessible to any witness for that edge. Each low tree's neighbor set N is a clique in J of size >=2. Put x_N equal to its multiplicity, K=H union J, p(U)=c(K[B-U]), h(U)=sum_{N subset U}x_N. The exact identities
[
 c(L-U)=h(U)+p(U),\qquad \deg_L(v)=d_H(v)+\sum_{N\ni v}x_N
]
follow by contracting the surviving low trees (all their vertices survive B-only cuts). K is connected and every H edge is a nonbridge in K.

H cannot be empty. Here are the details of the extension of the earlier [bounded strong-orientation argument](subdivision-orientation-agent22.md). If B is independent, for every nonempty U subset B we have e_L(U)+c(L-U)<=b(U). Extend the orientation bound to all vertices by allowing d_L(v) at v outside B: adding a vertex increases e_L+c by at most deg_L(v)-1, so starting with nonempty U intersect B or with the empty set of value 1 proves the augmented cut condition for every nonempty set. The Frank-Gyarfas bounded strong-orientation lemma gives a strong orientation with outdegree <=b(v) on B. In every tight B-only witness each outside component receives exactly one entry arc; every vertex in the witness is saturated (outdegree b(v)); the entry reaches all of its component internally. If a directed cycle contains at most one saturated vertex, an edge incident to it is safe as before. Otherwise compress directed successor paths through nonsaturated vertices, choosing each successor to lead toward a saturated vertex. In a sink strongly connected component on q compressed vertices there are at least kq-(k-s)>=2q-1 arcs (uniform case at least kq), because only the root can have reduced capacity s>=1. This exceeds the 2q-2 arcs of the union of an in- and out-arborescence. A redundant arc yields the directed diamond or one-saturated-vertex loop of the previous proof. Its last edge on the path with nonsaturated internal vertices cannot have a witness: if the common start belongs to the witness there are two distinct last entry arcs; otherwise the alternate path's last entry cannot reach the opposite bridge side. Hence a safe edge, contradiction. So H is nonempty. The full B cannot be tight, by the nested obstruction applied to any H edge and its B-only witness. Thus h(B)<=b(B)-1.

Subdivide any direct edge whose endpoints lie together in no tight cut, iterating until every remaining direct edge is contained in a tight cut. The previous safe-subdivision argument applies to these integer capacities: for a deletion set of old vertices only deleting both endpoints increases component count by one (then it had slack >=1); deleting the new degree-two vertex adds at most one component to an already nonempty cut and leaves <=2 components by itself. Assign the new vertex capacity k. Old critical witnesses remain tight and witness the corresponding edges, or both halves when their witnessed edge was subdivided. Root degree and B are unchanged. This operation preserves 2-connectedness if present, and H must remain nonempty by the preceding orientation argument. Peel the tight cut containing each H edge to B. It is proper and of size >=3. A witness T for that edge must cross the tight cut, so |T|>=2 and neither endpoint is in T. In particular m>=4.

For any tight U=B-v, put M_0=h(B) and r_v=sum_{N containing v}x_N. Then M_0-r_v+1=b(B)-b(v), so r_v<=b(v). All B vertices except the exceptional degree-two root have degree >=b(v)+2; the exceptional root has degree=b(v)+1. Thus d_H(v)>=2 (or >=1 for that exceptional root).

If m=4, every direct edge uv is in a tight triple S={u,v,w} and its only possible crossing witness is T={w,x}, the complementary pair. That pair cannot be an H edge. Hence H has no disjoint pair of edges, and is a star or triangle (possibly with isolated vertices). In a star, the omitted vertex x from any S cannot be its center (center is an endpoint of e), and no ordinary leaf or isolate can have H-degree >=2. Thus the omitted vertex would have to be the exceptional root, an incident leaf of H with degree >=1. But then an edge incident with that root has no eligible omitted vertex. This excludes every star, including single-edge cases. For the triangle, the omitted vertex is necessarily its third vertex, and w is the isolated vertex. Every low tree neighbor set has type {w,i} with i in the triangle. For each i, its complementary tight triple gives r_i<=b(i), and the tight pair {w,i} gives r_i+1=b(w)+b(i). Thus b(w)=1 and r_i=b(i), so w must be the distinguished reduced-capacity root and all three r_i=k. However no tight cut can avoid w: any nonempty U subset of the triangle has h(U)=0 and p(U)=1 (w connects all surviving triangle vertices), whereas b(U)=k|U|>=2. An attachment at w has no tight witness, contradiction.

This proves m>=5 in all weighted cases. For a leaf end block L, if r is not in B then all B vertices are non-root degree >=k+2. If r is in B then at least m-1>=4 such vertices are non-root. Their degrees in G equal their degrees in L. Distinct leaf end blocks have disjoint non-root vertices; every graph with an articulation vertex has at least two leaf end blocks. Hence a leafless minimally 1/k-tough graph with an articulation vertex has at least eight vertices of degree >=k+2.

## 4. General attachment-criticality and polynomial bounds

These arguments use the core before or after eligible subdivisions. Let mu_{vw}=sum_{N containing both v,w} x_N be the number of low trees sharing v,w. For the attachment edge from v into a low tree C of type N, any tight B-only witness T avoids v. If w in N-v survives T and mu_{vw}>=2, the other low tree gives an alternate path from v through w back into C, so this attachment cannot be a bridge. More precisely, for fixed T and S=N-T-v, that attachment is a bridge of L-T iff:
* S is empty; or
* every mu_{vw}=1 for w in S, and in K[B-T] with the star edges vw for w in S removed, v is disconnected from every w in S.
Indeed when S is nonempty, any alternate path must connect v to some other surviving neighbor of C. If all the relevant pairs are unique, removing just this attachment deletes exactly those clique adjacencies from the contracted core. This proves the predicate in both directions. The original C remains connected and attached via S. It depends only on the integer multiplicities, not on the low tree's internal shape.

Let D_v=deg_K(v), R_v={w:mu_{vw}>=2}, d_v=|R_v|, and s_v=deg_J(v)-d_v. (This s_v is a count of unique pairs, unrelated to the distinguished capacity s.) For every w in R_v, criticality of the two attachments to a low component shared by v,w supplies two tight cuts, one containing v but not w and one containing w but not v. Select these 2d_v cuts as a multiset T_1,...,T_l. For each u in B let a_u be the number of selected cuts containing u, and let a_N be the number containing all of N. In particular a_v=d_v. Form the nested layers A_j={u:a_u>=j}, j=1,...,l. The modular identity sum_i b(T_i)=sum_j b(A_j) and the component count formula give
[
 \sum_j h(A_j)-\sum_i h(T_i)
 =\sum_N x_N(\min_{u\in N}a_u-a_N)\ge0.
]
The term in parentheses is >=1 for every N containing v all of whose other members are repeated neighbors of v: each u in N appears in at least one selected cut which misses another member of N. Every other low tree containing v has a unique pair vw, and can be charged injectively to one of the s_v unique neighbors. Hence
[
 r_v-s_v\le \sum_N x_N(\min a_u-a_N)
 \le \sum_i p(T_i)-d_v.
]
For the last inequality, h(T_i)=b(T_i)-p(T_i). Each nonempty layer costs at least one below b(A_j): for a proper layer p>=1, and for the full B use the strict bound h(B)<=b(B)-1. Empty layers cost zero, and at least d_v layers are nonempty. If d_v=0 the same inequality simply says r_v<=s_v.

If u is not in a cut T, the component of K-T containing u contains all its surviving neighbors. Therefore p(T)<=m-D_u. In the selected family for v, exactly d_v designated cuts avoid v and for each repeated w one designated cut avoids w. Combining the bounds gives
[
 \deg_L(v)\le D_v+d_v(2m-2-D_v)-\sum_{w\in R_v} D_w.
]
Summing uses the symmetry of repeated adjacency, yielding
[
 \sum_v\deg_L(v)\le\sum_v\left[D_v+d_v(2m-2-2D_v)\right].
]
For d_v=0 the summand is <=m-1. Otherwise D_v>=d_v>=1, so the summand is <=d_v(2m-1-2d_v)<=floor((2m-1)^2/8)=F(m), by completing the square. For m>=2, m-1<=F(m) as well. This proves the degree-sum theorem and the bound k+2<=F(m) in the uniform case. In a weighted end-block core including the root, the same proof gives (m-1)(k+2)+2<=mF(m); all non-root B vertices have degree >=k+2.

An individual repeated type N also has a multiplicity bound. For x_N>=2 choose distinct v,w in N. Witnesses for their attachments contain N-v and N-w respectively and avoid the corresponding endpoint. Thus N is contained in their union U but in neither cut; their intersection I contains N-{v,w}. For two tight sets S,T, modularity and the containment identity imply
[
 x_N\le h(U)+h(I)-h(S)-h(T)
 \le p(S)+p(T)-p(U)-p(I)+1_{I=\varnothing}.
]
Remove all K edges between S-T and T-S from K-I, giving K_0. Graphic rank submodularity, applied to the two induced remainders with omitted vertices inserted as isolates, gives p(S)+p(T)<=p(U)+c(K_0). Thus the RHS is <=m-|I|-p(I)+1_{I empty}. Since I is proper, p(I)>=1. Consequently x_N<=m for pairs, and x_N<=m-|N|+1 for |N|>=3. The same bounds hold trivially for x_N<=1. This gives another finite cap on multiplicities.

For finite search with fixed m in the uniform case (also weighted when the special root is included), suppress degree-two chains in every low tree, retaining one low vertex on a type of size two. For |N|>=3, treat the high attachment vertices as the leaves of a tree, suppress all internal degree-two low vertices, and retain the low branch vertices. There are at most |N|-2 branch vertices, and no new high vertices; degrees of retained vertices are unchanged. For size two, a two-edge path retains both attachments and their high degrees. The resulting graph is simple and bridgeless: the low trees are internally disjoint and each attaches to a given high vertex only once; cycles through each retained edge are the compressed versions of original cycles. All B-only cut counts are unchanged, since the low trees remain connected with the same neighbor sets. Each retained high-to-low or low-to-low edge inherits a tight B-only witness of its original path: for high-to-branch paths use the witness at the high endpoint, for low-to-low paths any edge witness, and for size-two types the original end-edge witnesses. The relevant path survives whenever the corresponding compressed edge does, and bridge status is preserved (when the other high endpoint is deleted, the size-two half-edge is pendant). Direct edges retain their witnesses.

These compressed graphs satisfy all cut bounds, not only B-only ones. If a nonempty cut violates its integer capacity bound, restore any low vertex of degree <=k+1 while another deleted vertex remains. Component count falls by at most k, exactly the capacity decrement, so violation persists. Iterate to a B-only cut or a singleton low vertex. The former is impossible; the latter cannot violate because a low vertex in a bridgeless graph has at least two neighbors in the same component of its deletion, giving c<=deg-1<=k. In the weighted case this argument is used only when the root belongs to B; all remaining vertices have capacity k. Thus compression preserves minimality. The number of retained low vertices is <=sum_N |N|x_N=sum_v r_v<=mF(m). This proves the claimed order bound without any assumption about the lengths of original paths.

## 5. Exact six-vertex exclusion

The uniform bridgeless case with m<=5 was excluded in [crossing-core-six](crossing-core-six-agent22.md). Suppose m=6, saturate direct edges by eligible subdivision as in Section 3, and apply the exact H,J,multiplicity model. Section 4 gives k<=F(6)-2=13, with no restriction on the original graph order. The [standard-library exact verifier](../sims/tough_core6_22.py) enumerates every nonempty H up to all vertex permutations, and each J disjoint from H up to the automorphisms of H. It uses no numerical tests in verification mode.

For each colored graph require K connected and H edges nonbridges in K. Candidate tight cuts U exclude B, adjacent pairs, and a complement singleton v if d_H(v)<2. Let W be the union of all permitted low types N contained in U. If W is empty, tightness requires 2|U|<=p(U). If W is nonempty and proper in U, h(W)=h(U), so tightness and the cut bound on W require 2(|U|-|W|)<=p(U)-p(W). These necessary conditions reject impossible tight cuts.

For each H edge e, enumerate every pair (S,T) of candidate tight cuts with S containing e and T a crossing witness avoiding e, checked by e bridging K-T. For every candidate S' containing e, a chosen T forbids S' from being tight if it is disjoint from T, contains T, or removal of crossing direct H edges between S'-T and T-S' fails to increase the component count of K-(S' intersect T). The last test is necessary by the crossing rank inequality in the preceding manuscript: the union is not tight, since it contains the witness and edge. Accumulate the selected tight and forbidden sets, rejecting conflicts. Every high vertex must have a tight cut avoiding it. Discard low types for which some attachment has no possible witness according to the geometric part of Section 4, and reject configurations in which some J pair lacks a remaining covering type.

For each remaining configuration use the integer variables x_N,k and linear inequalities:
* for every nonempty U, h(U)+p(U)<=k|U|, strengthened by one unit for forbidden cuts, with reverse inequalities for selected tight cuts;
* d_H(v)+r_v>=k+2, each J pair has mu>=1, all x_N>=0, and 2<=k<=13;
* if one direction of tight separation of a J pair is impossible in the allowed cut family, mu<=1, since repeated pairs require both directions.

The verifier first seeks a named Farkas certificate from the pool for that colored graph. In each successful use, it reconstructs the actual rows, checks positive integer multipliers, zero weighted sum of every coefficient and strictly negative weighted right side. This is an exact contradiction over even the reals. For the remaining configurations, use an exhaustive attachment branch: either x_N=0, or x_N>=1 and one of the geometrically possible witness cuts T for a selected v in N is tight, with mu_{vw}<=1 for every other surviving w in N. Those constraints are linear, and cover all integer possibilities by the exact attachment predicate. Each child is checked recursively. The general checker also supports integer variable splits, but none were needed in this certificate. Every leaf is an exact Farkas contradiction; an unclosed branch is rejected. Numerical LP is used only in optional certificate generation, never as an exclusion oracle.

Reproduce from the sims directory:
```sh
python tough_core6_22.py tough-core6-certificates22.json.gz
```
The [compressed certificate](../sims/tough-core6-certificates22.json.gz) has Git blob 84fcba588c2d089422457ec684301b465c678e1e, SHA-256 0ca87d7f0ebdc4538fba338733846a3e207fa9a73b176e2e9323f07323c2cc15. Exact replay output (wall time omitted):
```
H_reps: 155
colored_reps: 25350
connected_H_nonbridges: 21256
pairpass: 111
attachment_structural: 109
compatible: 109
configurations: 34777
attachment_compatible: 34777
direct_Farkas_configs: 34703
branched_configs: 74
certificate pool: 108 colors, 321 distinct named Farkas vectors
branch trees: 74; nodes: 772; attach_branch: 285; Farkas: 487
PASS
```
All 34,777 compatible configurations are thus excluded. The theorem is not a finite census of small original graphs: arbitrary original low trees and path lengths were eliminated structurally, and the bound on k was proved before enumeration. For m=6 the new attachment constraints close all 74 configurations that survive the base linear relaxation. Hence every bridgeless leafless minimal graph needs m>=7. Section 3 rules out <=7 high vertices if there is an articulation vertex, completing the stated global theorem.

## 6. Status and next obligations

The exact checker and certificate replayed successfully locally using only Python's standard library. The nine scalar lemmas in [ToughAttachment22.lean](../sims/ToughAttachment22.lean) check in Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. They are support for the algebraic identities, not end-to-end formalization of graph theory or enumeration coverage.

The unrestricted original existential question remains open. For reciprocal toughness, it now suffices to rule out bridgeless leafless minimally tough graphs on unbounded high cores; equivalently, a possible route is to rule out the weighted 2-connected end-block configurations. For each fixed core order the search is provably finite. Increasing m alone does not solve the original; the key unresolved task is an argument uniform in m (e.g. a stronger use of the attachment-critical tight-cut family, or a counterexample construction). No new original solution is counted. Earlier fully subdivided, independent-high-core and bounded maximum degree results remain valid. Independent nonauthor review of the orientation reduction, the weighted block reduction, the layer count and the exact core enumeration is requested.
