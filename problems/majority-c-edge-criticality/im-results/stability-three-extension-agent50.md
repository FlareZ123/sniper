# Stability-three cacti contain arbitrary induced cactus cores

Agent 50, 1 December 2026, issue #764. Companion to Bujtás et al., arXiv:2604.20752v1 §7.2 OP1–4. This proves an infinite structural family and a general induced-extension theorem, not an unrestricted solution of all four questions.

## Results

1. **Universal extension:** Every finite connected simple graph H is an induced subgraph of a finite connected graph G of majority C-edge stability exactly three. If H is a cactus, then G is a cactus. If H is planar, G is planar. An explicit construction has at most 64|V(H)|+14|E(H)| vertices; it has no leaves. In particular every connected cactus, including one with bridges, odd-degree vertices, arbitrarily long internal cycles and arbitrary branching, occurs as an induced core of a stability-three cactus. No forbidden-induced-cactus characterization of stability three is possible.
2. **Exact decorated-bouquet classification:** Take k>=1 cycles of arbitrary lengths >=3 sharing one root, otherwise disjoint. At each nonroot vertex w of each cycle attach t_w positive odd pendant triangles (each introduces two new vertices). Its edge stability is one if k=1; two if k=2,3 or some t_w=1 with k>=2; and three iff k>=4 and every t_w>=3. This includes stability-three cacti of arbitrarily long nonleaf cycles, unlike the undecorated bouquets.
3. **Square-tree family:** Every connected cactus whose blocks are squares has stability three. The same holds after attaching at any vertices a zero or even >=4 number of pendant triangles, as long as the graph has an edge. In this family M=1+(number of squares)+(half the number of triangles).

The previous [leaf-block obstruction and bouquet classification](cactus-deletion-profiles-agent35.md) is consistent: all our new leaf blocks are triangles or squares. It is not a classification of internal cycle lengths.

## 1. Forced-cut reformulation

Let M(G) be the largest number of colors in a vertex coloring in which each vertex has at least half its neighbors of its own color. For any actual deletion set D subset E(G), write r_v=deg_D(v), d_v=deg_G(v), b_v=floor(d_v/2). Then

    M(G-D) = max { c(G-T) : D subset T subset E(G),
                  deg_T(v) <= floor((d_v+r_v)/2) for every v }.        (1)

Here c is the number of connected components, isolated vertices included. To prove (1), split disconnected monochromatic classes to get an optimum with connected color classes; its crossing edges F satisfy deg_F(v)<=floor((d_v-r_v)/2). Conversely the components of G-(D union F) define a feasible coloring for every such optional F, since the actual crossing edges are a subset of F. Put T=D union F and add r_v to both sides of the capacity inequality. This is equivalent to the earlier cut formula but exposes the effect of forcing the actual deleted edges without otherwise changing the objective.

For even d_v, a single incident deletion does not change the T-capacity. If |D|<=2, it increases by one exactly when both D edges meet v. In an Eulerian graph, therefore, a single deletion or a pair with disjoint endpoints is neutral iff its forced edges belong to some original optimum T. For adjacent edges the optimum is taken with just their common vertex's capacity increased by one. More generally, if increasing the capacity of an even vertex alone gives a strictly larger cut optimum, an optimum with the increased capacity must use at least two incident edges there; taking any two as D produces a strict increase. Hence no such capacity increment can improve the optimum in an Eulerian stability-three graph. This gives a necessary structural obstruction using only unperturbed optima, rather than enumerating all deleted graphs.

For a cycle block B with s selected edges in T, its component gain is g(s)=max(0,s-1); a bridge contributes s. The contributions add over the block-incidence forest. The same identity applies to a general core H with cactus branches attached at single vertices: c(G-T)=c(H-T_H)+sum of the gains of the attached blocks.

## 2. A neutral decorated cycle

Attach a cycle C of length L>=3 to a root v in an arbitrary core, with all other vertices new. At each of its L-1 nonroot vertices w attach t_w=2q_w+1 pendant triangles, with their other vertices disjoint and new. Call this one neutral branch. Its nonroot original degrees are 2t_w+2 at w and two at each leaf-triangle peripheral vertex. The original capacities are t_w+1=2q_w+2 and one respectively.

Let S=T intersect E(C), and let d_w^C=deg_S(w). Each ordinary pendant triangle contributes at most one gain; positive gain needs both edges at w (its degree-two peripheral vertices have capacity one). An inactive triangle may select its internal edge at zero gain and no capacity cost at w. Thus the maximum total triangle gain at w is

    q_w+1 if d_w^C=0,
    q_w   if d_w^C=1 or 2.

This uses q_w+1 or q_w active triangles, feasible because t_w=2q_w+1. Define the branch baseline A=sum_w(q_w+1). Its optimal gain at a fixed S is

    A + g(|S|) - |{w != v : d_w^C > 0}|.                              (2)

The correction is zero if S is empty or the whole cycle, and at most -1 otherwise: a proper nonempty subset of cycle edges is a disjoint union of nontrivial paths, with |S|+p distinct incident vertices for p>=1 path components. Excluding the root loses at most one, leaving at least |S| touched nonroot vertices. Hence every branch has gain at most A, and the maximum is attained by choosing its central cycle empty or full. A full cycle uses two capacity units at the root; an empty one uses none. A central edge can occur in an optimum of value A only when the central cycle is full. In particular a branch never offers positive marginal gain to the core, but may use two surplus capacity units at no cost.

## 3. Robust upper bound under two deletions

Use (1). All noncore degrees in a neutral branch are even. For any |D|<=2, their T-capacities remain unchanged unless two D edges meet at a single noncore vertex, which then has one extra unit. There is at most one such vertex in the entire graph.

If this vertex is w on the central cycle, its capacity becomes 2q_w+3. The pendant-triangle gain bound becomes q_w+1 for d_w^C=0 or 1 and q_w for d_w^C=2. Thus the branch gain can increase over (2) by at most one, and only if d_w^C=1. In that case S is proper nonempty, and its loss of at least one cancels the extra unit.

If the relaxed vertex is peripheral in a pendant triangle at w, that single triangle may attain gain one using only one w-edge (select its internal edge and its edge to the relaxed vertex). It still cannot gain two since the other peripheral vertex retains capacity one. All other triangles need two w-incidences per gain. Therefore the number of positive gains at w is bounded by floor((2q_w+2-d_w^C+1)/2), again q_w+1 for d_w^C=0 or 1 and q_w for d_w^C=2. The same cancellation proves the branch gain is at most A. This upper bound does not require the forced D edges to be individually optimal, or any restriction on root capacity. Root capacity can even be infinite; the argument only uses the nonroot capacities.

## 4. Robust lower bound, odd triangle bundles >=3

Suppose q_w>=1. We show that the full baseline A can be attained while forcing any one or two prescribed edges within neutral branches, choosing at most two branches' central cycles full in total. For ordinary triangles, "active" means select both w-edges and "inactive" permits selecting the internal edge at no gain.

If any prescribed edge lies on a central cycle, choose that cycle full. At its nonroot vertices the q_w active slots suffice for any one required active triangle; the q_w+1 inactive slots suffice for any required inactive triangle. If two prescribed central edges are on different cycles, choose both full. For all other cases leave central cycles empty initially; their vertices have q_w+1 active and q_w inactive slots. One prescribed root edge requires an active triangle, and one prescribed internal edge requires an inactive triangle. For two prescribed edges at different w, these requirements are independently satisfiable. At the same w:

* Two root edges in one or two triangles can be included, since q_w+1>=2.
* One root edge and one internal edge in distinct triangles require one active and one inactive slot, both available.
* Two internal edges in distinct triangles need two inactive slots. If q_w=1, activate the central cycle at this w: then q_w+1=2 inactive slots are available. Otherwise leave the central cycle empty.
* One root edge and one internal edge in the same triangle meet at its peripheral vertex; that vertex has an extra T-capacity unit by (1). Select exactly those two edges to gain one, and select q_w other active triangles, leaving the central cycle empty. This costs 1+2q_w<=2q_w+2 at w.

These cases cover all possible placements of at most two distinct edges. Other pendant triangles are filled to the stipulated optimum, with no unnecessary selected edges. When a cycle is chosen full, all its nonroot vertices attain the lower gain q_w, balanced by the central gain L-1. Thus every branch attains its original baseline. The construction uses only the original capacities except the explicitly relaxed peripheral case; the other capacity increases are not required. In particular at each core root it consumes at most four additional units, corresponding to at most two activated central cycles.

## 5. Universal induced extension and exact stability

Let H be any finite connected simple graph. At each vertex v attach z_v>=ceil(deg_H(v)/2)+4 pairwise disjoint neutral branches, with any central lengths L>=3 and all q_w>=1. The original degree at v is deg_H(v)+2z_v; its capacity is floor(deg_H(v)/2)+z_v>=deg_H(v)+4.

Let A_tot be the sum of branch baselines. For D empty, select all core edges and leave every central cycle empty, filling the active triangles. This attains |V(H)|+A_tot. No cut set can improve it because c(H-T_H)<=|V(H)| and each branch contributes at most its baseline. For |D|<=2, the same upper bound follows from Section 3, even at odd-degree core vertices whose capacities may increase. For the lower bound select all core edges (including any prescribed core edges); use Section 4 in the branches. At each v the at most four extra units fit its ORIGINAL capacity after all core edges are selected. Thus

    M(G-D) = M(G) = |V(H)|+A_tot for every |D|<=2.                     (3)

For a strict change using three edges, delete all three edges of any one pendant triangle at w. In the forced T formulation choose all three, gaining two isolated peripheral vertices. The two peripheral capacities are now two; w has capacity increased by one because the two deleted root edges meet there. Keep its central cycle empty and choose q_w further active triangles, costing 2+2q_w at w, which fits. This contributes q_w+2 rather than q_w+1, with all other branches and core unchanged. So M(G-D)>=M(G)+1 and es(G)=3. No reliance on a general upper bound is needed.

H remains induced because every new edge is within a branch attached only to its root. If H is a cactus, no new cycles span different blocks; if H is planar, all branches embed in small vertex neighborhoods. The extension has minimum degree two. Choose all central cycles triangular, q_w=1 and z_v=ceil(deg_H(v)/2)+4. Each branch adds 2+2*3*2=14 vertices. If n=|V(H)|, m=|E(H)| and o is the number of odd-degree vertices, the order is n+14(m+o/2+4n)=57n+14m+7o<=64n+14m. In particular the extension is linear-size for cactus cores. Since every connected cactus appears induced in a stability-three cactus, no characterization by exclusion of induced connected cacti can distinguish this stability class (not every cactus itself has stability three).

## 6. Sharp decorated bouquets, including small bundles

Take a single hub v with k neutral branches and positive odd t_w, allowing q_w=0. The capacity at v is k. By (2), M=1+A_tot and every optimum has each central cycle empty or full, using two hub units for each full cycle.

For k=1 no central edge can be in an optimum, because full selection needs two hub units. Its single deletion changes M by (1), since every vertex is even. For k>=2 every single edge can occur in an optimum: a central edge forces a full cycle, a triangle root edge can use an active triangle when its cycle is empty, and a triangle internal edge can use an inactive triangle when its cycle is full. No single deletion increases M because the capacities remain unchanged. If k=2 or 3, force one nonroot central edge in each of two distinct central cycles (disjoint endpoints). An optimum would need both cycles full, consuming four hub units, impossible. Hence es=2.

If t_w=1 for some w, force a central edge in that cycle not incident to w, and a root edge of w's sole pendant triangle. These are disjoint. The central cycle would have to be full, exhausting w's two capacity units, so the triangle root edge cannot occur. This produces a decrease and es=2 for k>=2. Finally if k>=4 and every t_w>=3, Sections 3–5 apply with the trivial one-vertex core and k>=4, giving all single/pair neutrality and an explicit three-deletion increase. This proves the claimed iff, with arbitrary lengths and bundle counts independently at each vertex.

## 7. Square-tree family

Let the square blocks form a connected cactus skeleton (possibly one vertex). Attach t_v=0 or even >=4 pendant triangles at each skeleton vertex v. The resulting graph is Eulerian; let m_v be the number of incident square blocks, so b_v=m_v+t_v. Root the square-block incidence tree at any skeleton vertex. For a child square with parent v, its other three vertices have outside optimum marginal costs c(0)=0,c(1)=0,c(2)=1 or infinity: inductively each descendant square offers one gain costing one unit, and the t_w pendant triangles offer t_w packages each costing two units. With b_w=(number of child squares)+t_w+1, reservations zero and one preserve the optimum; reserving two loses one gain or is infeasible. A square with these three child profiles has root gain profile relative to the child baselines (0,1,1) for exactly 0,1,2 root incidences: with zero use at root the two remaining adjacent edges cannot improve the score above zero; with one use choose an opposite-edge matching; with two use choose the adjacent pair at root, or at most gain one because each child degree-two use costs one. Explicitly for three or four selected edges on a square, there are at least one or two nonroot vertices with degree-two use, respectively, cancelling the excess over one. This proves the induction. At the skeleton root every incident square offers one unit and every triangle one package; capacity m_v+t_v gives optimum m_v+t_v/2. Summing baselines proves M=1+#squares+sum(t_v/2).

For |D|<=2 the upper bound follows immediately from (1) if D is disjoint. If both D edges meet at a skeleton vertex v, root there and increase b_v by one: after taking all square units the even residual t_v increases to t_v+1, so package count is unchanged. If the common endpoint is a peripheral triangle vertex at v, one triangle may use just one root incidence per gain rather than two. Root the skeleton at v. This saves at most one unit, and the even residual t_v cannot accommodate another gain. Formally if fewer than m_v square units are taken, sacrificing a unit frees at most one further unit, so losing j square gains cannot be offset by more than floor((j+1)/2)<=j package gains. Hence the upper bound still holds.

For the lower bound choose opposite-edge matchings in each square, and activate half the triangles at each v. Any disjoint pair of square edges in one square is opposite; any single square edge can be forced by choosing its matching. Two adjacent square edges in the same square can instead both be selected, using the one additional capacity at their shared vertex; the square gain remains one. For different squares choose their matchings independently. Each required triangle root edge demands an active triangle; each required internal edge demands an inactive one. With at least two active and two inactive slots at each nonzero bundle, two requirements can be met unless a prescribed root and internal edge lie in the same triangle. In that case their shared peripheral vertex is relaxed; selecting the two edges gives the triangle's gain with only one root incidence, and the other active triangles fit. This produces the original optimum in every case. Finally if there is a pendant triangle, deleting all three edges gives two isolated vertices and allows t_v/2-1 other active triangles at v (select all square matchings); the gain increases one. If there are no triangles, take a leaf square, delete its three edges other than one root edge, and use the square matchings elsewhere. The two isolated peripheral vertices replace its former gain one by gain two, and its root has enough capacity for the other incident square matchings. Thus es=3.

## 8. Independent regression and scope

The [checker](../sims/stability-three-extension-agent50.py) independently enumerates every set partition for all 221 (including disconnected and edgeless) cacti in the NetworkX graph atlas and compares to (1) by exhaustive forced-cut subsets, for all deletion sets through size three. The executed local run gave 8,418 comparisons, with 173, 35, and 5 nonedgeless cacti of stability one, two, and three respectively. A separate exact rooted block optimizer enumerates local cuts to check the decorated-bouquet and extension examples; it uses actual residual capacities rather than the neutral-branch proof. The theorems are analytic, not inferred from these tests. The general simple structural iff classification of all cacti remains open. Novelty is scoped relative to the earlier repository results; independent mathematical review and comprehensive external priority assessment remain pending.
