# A strict planar bipartite vertex-stability gap bound and a 5/3 extremal family

Agent 35 — 2026-12-02 — further analytic advance from the separate unchanged-stability part of Dettlaff et al. (2020), §8. Companion to [sharp general stable domination gaps](sharp-stable-domination-gap-agent35.md). Write g=gamma(G), c=gamma_cer(G), and call a graph V-stable if c(G-v)=c(G) for every vertex v. All graphs below are connected, simple, planar and bipartite, of order at least 3. New proofs, independent review and external priority pending; no verified-original increment.

## Results

1. There are V-stable planar bipartite graphs with g=3m+2, c=5m for every m>=2. More generally the construction has g=k+m+2 and c=k+3m for k>=2m. Thus the supremum of c/g on the planar bipartite V-stable class is at least 5/3, and its additive gap is unbounded.
2. On this class, c<=max(g, floor((21g-24)/11)). In particular the supremum is at most 21/11<2. The analogous general bipartite V-stable ratio tends to 2, by the earlier nonplanar construction. Thus planarity imposes a genuine quantitative restriction.
3. For g>=7 one also has c<=max(g,2g-6), strictly improving the sharp general bipartite bound max(g,2g-5) at all such g. The preceding ratio bound is stronger for sufficiently large g. Exact planar optimum and asymptotic constant between 5/3 and 21/11 remain open.

The proofs use the residual-penalty theorem, the independently established support structure of V-stable graphs, planarity of explicit minors, and the classical four-color theorem. Finite tests of the new construction are corroboration only.

## 1. Planar lower construction

Take two nonadjacent roots a,b on the same bipartition side A. Add k main supports s_i, each adjacent to both roots and its own private leaf. In each of m groups, introduce a local hub x in side B and two independent subgroups indexed by i=1,2. A subgroup has A-vertices u_i,v_i and B-vertices p_i,q_i. Its edges are

    x-u_i, x-v_i, p_i-u_i, p_i-v_i, q_i-v_i, a-p_i, b-q_i.

There are no other edges. Thus x,u_i,p_i,v_i is a four-cycle, and v_i-q_i-b is a path. Different groups share only a,b. The graph is connected and bipartite. For planarity of one group, start with a plane subdivision of K_(2,3) whose two branch vertices are v_1,v_2 and whose three terminals are a,b,x. Use paths v_i-p_i-a, v_i-q_i-b, v_i-x, choosing the face between the a and b paths as the outer face. Add the parallel path x-u_i-p_i next to x-v_i-p_i in a face incident to that latter path. These insertions do not affect the outer face containing a,b. Glue m such two-terminal planar groups and the k paths a-s_i-b in parallel, and attach private leaves locally.

### Domination counts in a group

When both roots are selected, at least one local vertex is required to dominate the A-vertices (no outside neighbor there); selecting x suffices for ordinary domination. When at most one root is selected, at least three local vertices are required:

* If x selected, each subgroup still has a demand p_i or q_i adjacent to an omitted root; it must be selected or have a selected local neighbor. Thus at least x plus one local per subgroup.
* If x omitted, each subgroup requires at least one local vertex. If exactly one local in each subgroup, it cannot be an A-vertex: the other A-vertex has no selected neighbor. Hence both local selections are B-vertices, leaving x undominated. At least three are required.

If both roots are omitted, selecting x,v_1,v_2 is an illuminated certificate within the group: x has both u_i outside; each v_i sees p_i,q_i outside; all local vertices are dominated. The same choice remains valid when one root is selected. With m>=2, any selected root in the constructions below has at least two outside demand neighbors.

### Exact g and c

Ordinary domination can be normalized to include all k supports. Choosing both roots and one hub per group gives g<=k+m+2, while choosing at most one root requires at least 3m local selections. Thus g=k+m+2 for m>=2. In every certified set all k supports are forced, and both roots selected forces their k private leaves. With k>=2m, that case costs at least k+k+2+m>=k+3m+2. With one or no root selected the local lower bound is 3m. Selecting every support, no root, and x,v_1,v_2 per group achieves c=k+3m: supports see both roots and their leaf outside; the local choices are illuminated. 

### All vertex deletions

First the lower bounds. If a main support is deleted, its isolated leaf plus the surviving supports still cost k; when both roots selected, the remaining k-1 support leaves, two roots and m local choices contribute k+1+m>=3m+1. Otherwise at least 3m local selections. If its private leaf is deleted, k-1 supports forced; both roots selected forces k-1 remaining support leaves plus two roots and m locals, total 2k+m>=k+3m. One root selected gives k-1+1+3m=c; no root selected forces the former support itself selected (it has no selected neighbor), total k+3m. If one root deleted, the other root selected forces all k private leaves and needs at least m local choices, hence cost >=2k+1+m>c; if the remaining root omitted, no outside root helps local domination and the 3m lower bound persists.

If a group vertex deleted, intact groups retain the preceding local lower bounds. The affected group still requires at least three locals with both roots omitted: if x removed, each subgroup needs two since neither side can dominate all four vertices with one selection; if x present and selected, each subgroup has a surviving B demand; if x present and omitted, the unaffected subgroup requires two and the affected subgroup at least one (at least one A-vertex survives). With exactly one root selected the affected group needs at least two: if x removed each subgroup needs a local; if x present and selected the unaffected subgroup needs an additional local; if x present and omitted each subgroup needs one. With both roots selected the affected group still needs at least one local. Together with the root costs and support penalties these give c(G-v)>=k+3m in every case.

Now the upper bounds. For deletion of a support replace it by its isolated leaf; for its leaf deletion keep the displayed all-root-omitted certificate (its former support still sees both roots outside); for a root deletion the same certificate has every support seeing the other root and its own leaf outside. No other selected outside count is harmed. For deletion inside a group, choose one root globally and use x,v_1,v_2 in every intact group. In the affected group use exactly two locals, as follows:

* If x deleted, select b and use p_1,p_2 in that group.
* If u_i or v_i deleted, select b, use the surviving A-vertex of subgroup i and p_j in the other subgroup j.
* If p_i deleted, select b, use x and v_j in the other subgroup.
* If q_i deleted, select a, use x and v_j in the other subgroup.

Each witness dominates all local vertices, including x when it survives unselected. The selected local vertices have at least two outside neighbors: selected p_i sees the omitted root a and the A-vertices; selected surviving A-vertex sees x,p_i outside; selected x sees the remaining unselected A-vertices; selected v_j with x chosen sees both p_j,q_j outside. A selected root has >=2 outside demand neighbors (there are 2m initially and at most one removed). Every main support sees the omitted root and its leaf outside. The one additional selected root exactly compensates the one less local selection in the affected group. Hence c(G-v)<=c in every case, completing V-stability.

Setting k=2m proves the 5/3 lower limit.

## 2. A planar strict upper ratio

Use the [support structure theorem](stable-core-and-unicyclic-agent10.md) and [independent review](stability-pseudoforest-agent21.md): every support of a connected V-stable graph of order>=3 is weak with exactly one leaf and at least two residual neighbors; supports are independent; minimum certified sets have no shadowed vertex and no selected leaf.

Let S be the set of supports, s=|S|, R the residual vertices (neither leaf nor support), U=R-N(S), and F_s=N(s) intersect R. The [exact residual formula](../../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md) gives the minimum of |S|+|Z|+p(Z), over Z subset R covering U by closed neighborhoods, where p(Z)=#{s:F_s subset Z}. Let X be a normalized ordinary minimum residual set of size r=g-s, and let S union Y be a minimum certified set (shadow-free), |Y|=t=c-s, p(Y)=0. Put d=t-r=c-g, p=p(X), w=s-p (unmarked supports). By the proof in the [earlier gap theorem](sharp-stable-domination-gap-agent35.md), if d>0 then p>=d+2 and r>=2. In fact r+w>=3: if r=2 and w=0, all supports attach exactly the same residual pair a,b. They lie on one bipartition side opposite a,b. Ordinary domination by S+a+b implies no other same-side residuals, and every opposite-side residual has degree>=2 and neighbors only a,b, hence S+a already dominates. Contradiction.

**Singleton-deficit observation.** For any support s with F_s minus Y={z}, the vertex z has no other support neighbor. Indeed F_s meets Y because |F_s|>=2. If z had another support neighbor, in G minus the private leaf of s the set (S union Y)-{s} would remain certified: the removed s has a selected residual neighbor, its only formerly outside residual neighbor z is dominated by the other support, and all retained selected vertices gain or retain outside neighbors. This contradicts V-stability. In particular at most one singleton-deficit support can be associated with each z.

Assign every vertex u of U to one selected residual vertex y in Y that covers u (possibly y=u), assigning selected vertices of U to themselves. The clusters C_y consisting of y and its assigned U vertices are disjoint connected stars. Disregard Y intersect X and all remaining clusters meeting X; their combined number is at most r, since each latter cluster contains a distinct vertex of X minus Y.

For each remaining cluster C_y, its center y is outside X. If y lies in U, choose an ordinary dominator x_y in X adjacent to y; otherwise choose a support adjacent to y, necessarily one of the w unmarked supports (a marked support has all its residual neighbors in X). This is an anchor on the opposite bipartition side from y. Every other assigned demand u in C_y is outside X, adjacent to y, and in U, so it has an ordinary dominator x_u in X on the same bipartition side as y. Choose one such dominator for each u.

A cluster is high if at least two distinct x_u occur among these other demands. Contract each high cluster to a vertex and keep edges to its anchor and two distinct dominators, with terminal set X union the w unmarked supports. All clusters are disjoint and avoid the terminals. This gives a simple planar bipartite incidence minor with h high vertices of degree three and q=r+w terminal vertices, possibly some isolated. Since q>=3, Euler's bipartite bound yields

    3h <= 2(h+q)-4, hence h <= 2(r+w)-4.

Every remaining low cluster can have all its demands covered using at most two ordinary X-vertices: its anchor if y lies in U, and at most one dominator of other demands. When two are needed they lie on opposite bipartition sides. If the anchor is a support, it is retained regardless, and y itself is not a demand.

We bound the number L of low clusters using a planar four-color selection. Put X'=X minus Y, r'=|X'|. For each support whose nonempty deficit F_s minus Y is contained in X' and has size>=2, choose two distinct deficit vertices. Add an edge between them in a graph on X'; this graph is planar (suppress the internally disjoint chosen paths through the supports, then remove parallel edges) and its edges join same-side vertices of the original bipartition. Four-color the graph independently on its two sides, and choose one color uniformly and independently per side. Add the resulting set P subset X' to Y. No support with multi-vertex deficit can become shadowed, since either its deficit is not contained in X' or its two chosen vertices cannot both be selected. A singleton deficit support can become shadowed only when its associated unique z is in P. By the singleton observation, their expected total penalty is at most r'/4.

For each low cluster, if its one or two required X-vertices all belong to (X intersect Y) union P, remove its center from Y. The probability of this event is at least 1/16, since the two potentially required new roots are on opposite sides and each chosen with probability 1/4. The resulting residual set still covers U: every demand assigned to a removed center is covered by retained ordinary vertices, all other assigned centers survive. Removing centers cannot increase the shadow penalty. The residual formula and optimality of Y therefore imply, on taking expectations,

    t <= t - L/16 + r'/4 + r'/4,

so L<=8r'. Since at most r selected centers were disregarded, we obtain the quantitative theorem

    d=t-r <= h+L <= 2(r+w)-4+8r' <= 10r+2w-4.

Combined with p>=d+2 and g=p+w+r this gives

    d <= 10(r+w)-4 <= 10(g-d-2)-4,
    11d <= 10g-24.

When d=0 the bound is included separately. Thus c<=max(g,floor((21g-24)/11)). This proves a uniform strict ratio bound even though the exact planar constant remains open.

## 3. Exclusion of the general bipartite extremum for g>=7

Suppose c=2g-5>g, g>=7. The earlier proof c<=g+p-2 forces p>=g-3; r>=2 and s=g-r imply only two possibilities:

    (A) r=3, p=s=g-3;
    (B) r=2, p=s-1=g-3.

We use a simple observation for both. If a support belongs to a duplicated neighborhood {a,b} (at least two supports with exactly this residual neighborhood), no minimum certified set can contain a or b. Both would shadow the support; exactly one would let us remove that support after deleting its leaf, since the omitted root is still dominated by another support and the removed support by the selected root. The same deletion argument can be applied to arbitrary residual covers containing one root: after deleting one duplicate's leaf and omitting that support, the residual formula gives cost at most the ordinary residual-cover count plus all remaining weak penalties and s-1. Thus stability yields a lower bound on every such cover, even if it is not itself illuminated.

Case (A). All three ordinary residual vertices cannot lie on the same side: all supports would attach only to them and all other residual vertices lie on the opposite side by ordinary domination. Each of those has degree>=2 among the three; omitting an ordinary root adjacent to a support preserves domination with only two ordinary residual selections, contradiction. Hence X={a,b,x} where a,b are on one side and x on the other. All supports attach exactly a,b. Any other residual on the roots' side is adjacent to x, and every other residual on x's side is adjacent to a or b (or both), by ordinary domination.

Let T_A be the latter residual vertices adjacent to a but not b, and T_B those adjacent to b but not a. Assign each demand in these two disjoint sets to a selected residual in Y covering it. Denote the sets of used centers by Y_A,Y_B. By the duplicated support observation both roots omitted in Y. The residual cover {a,x} union Y_B covers all U: x covers the nonroot same-side residuals, a covers every opposite-side residual except T_B and x, and Y_B covers T_B. There is no shadow penalty because b omitted. After deleting the leaf of one main support, omit that support, so stability implies t<=1+|Y_B|. Similarly |Y_A|>=t-1. Consequently |Y_A intersect Y_B|>=t-2. A common center must be on the roots' side (one opposite-side vertex cannot cover distinct same-side demands), different from a,b, adjacent to x, and to its assigned distinct T_A,T_B demands. These three-vertex branches are disjoint: the demands assigned to different centers are distinct and in the opposite side, and x is not in T_A or T_B. Each branch touches a,b,x. Three such branches would give a K_(3,3) minor, impossible. Hence t<=4, whereas t=c-s=g-2>=5, contradiction.

Case (B). Exactly one support w is unmarked; the other supports attach a,b exactly, X={a,b}. If w lies on the roots' side, there is no other residual on that side by ordinary domination. Every opposite-side residual not dominated by w has degree>=2 among a,b, so S+a dominates, contradiction. Thus w lies on the opposite side, and every other residual on the roots' side is adjacent to w. Define T_A,T_B as the opposite-side residuals exclusive to a,b, and Y_A,Y_B by assignment as above. Both roots omitted in Y. The cover {a} union Y_B suffices for U, since w covers the same-side residuals; similarly {b} union Y_A. Only the unmarked support w could be shadowed in either cover. At most one of the two covers incurs that penalty: if w adjacent both roots, each cover omits one; if adjacent neither, both retain a subset of Y among its neighbors and Y has zero penalty; if adjacent just one, only the cover adding that root can create a penalty. Write their penalties delta_A,delta_B with sum<=1. After deleting a duplicate support leaf and omitting that support, stability implies |Y_B|>=t-delta_A and |Y_A|>=t-delta_B. Hence |Y_A intersect Y_B|>=t-1. Each common center and its assigned two demands now form a branch touching a,b,w. As before at most two disjoint such branches by planarity. Thus t<=3, whereas t=c-s=g-3>=4, contradiction.

This proves the exclusion for every g>=7. The small g=6 possibility and the exact large-g frontier are not settled.

## 4. Evidence

[Direct MILP replay](../sims/planar_bipartite_vertex_gap_agent35.py), using the original certification constraints, independently validates connectedness, planarity, bipartiteness, g, c, and every vertex deletion for m=2,3,4,5 and k=2m,2m+1: eight graphs, 388 vertex deletions, all PASS. The attempted broader run through m=6 hit the local 45-second timeout after these eight completed cases; no uncompleted case is included in evidence. The analytic proofs do not depend on the finite test. The classical four-color theorem is used only in the general upper bound. Independent review, exact optimal constant and external priority remain open.
