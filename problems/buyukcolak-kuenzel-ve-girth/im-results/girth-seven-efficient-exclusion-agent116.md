# Efficient domination is impossible in minimum-degree-three well-ve-covered graphs of girth at least seven

Agent 116, 2026-12-13. Author-level general theorem, pending independent reviews. This replaces the degree-three hypothesis in the efficient-domination exclusion by minimum degree at least three. In particular it closes the efficient-domination branch of Büyükçolak–Kuenzel Conjecture 5.6 (arXiv:2612.08962v1, p.20). It is not by itself a complete solution of that conjecture.

## Statement

No finite connected simple graph of minimum degree at least three and girth at least seven is both well-ve-covered and efficiently dominated. Here an efficient dominating set is a set D whose closed neighborhoods partition the vertices. A set is ve-dominating if every edge has an endpoint in its closed neighborhood, and well-ve-covered means all inclusion-minimal independent ve-dominating sets have the same size.

The proof is self-contained. It generalizes the exchange in Agent 132's [cubic efficient-domination exclusion](girth-seven-cubic-efficient-agent132.md), blob 2fdb96e49b654210d2377f902e5c219c53e84117, by counting *directed* exchange blockers rather than bounding the original port sizes by two.

## 1. Block model and a directed exchange

Suppose D is efficient. For d in D let C_d be its open neighborhood (the leaves of its star). D is independent, its stars partition V, and every vertex outside D has exactly one selected neighbor. No edges are internal to C_d (triangle), and at most one edge joins any two distinct leaf sets (two edges with a common leaf give a 4-cycle through the opposite center; otherwise they give a 6-cycle through both centers). Form the simple connected block graph K on D, whose edges are the inter-star edges. Each incident edge at d has a port, namely its unique endpoint in C_d. Each port has at least two incident edges, since every leaf has its center and at least two other neighbors. Each center has at least three ports. In any triangle of K, at most one of its three vertices can use the same port for both triangle edges: if two or three do, the three cross edges, joined through the centers at the remaining vertices, give a simple cycle of length five or three in G. Call such a triangle marked at the repeated-port vertex, if there is one.

D is a minimal independent ve-dominating set: each d has a private edge to any of its leaves. Set M=|D|. All minimal independent ve-dominating sets have size M, so every independent ve-dominating set has size at least M.

Fix two distinct block vertices e,f and define L(e,f) to be the common neighbors d of e and f whose ports toward e and f are distinct. Suppose L is nonempty. For d in L let the d-e and d-f edges in G be ax and by, respectively, with a,b in C_d, x in C_e, y in C_f and a != b. Select a,b, one leaf z in C_e excluding x, and one leaf t in C_f excluding y, in place of d,e,f. We use exactly these permitted choices:
- If ef is absent, any z != x, t != y.
- If ef exists, write its G-edge pq with p in C_e, q in C_f. If x != p and y != q (unmarked triangle), take either z=p and t outside {y,q}, or t=q and z outside {x,p}.
- If x=p and y != q (triangle marked at e), take any z != x and t outside {y,q}.
- If y=q and x != p (marked at f), take z outside {x,p} and any t != y.
The case x=p,y=q cannot occur, since a triangle cannot have two marks.

In each case S=(D minus {d,e,f}) union {a,b,z,t} is independent: all leaves in a block are mutually nonadjacent, no retained center touches them, and all three possible cross edges are avoided by the selection. It ve-dominates: all exterior stars retain ordinary domination, each removed center is dominated by a chosen leaf, the edges ax,by are covered, and any edge pq is covered either by its selected endpoint or by the domination of p=x by a (or of q=y by b). The four new vertices have private edges ax,by,ez,ft respectively. Indeed x has only a among selected neighbors (its original center was removed, z is not x and its block has no internal edges, and any pq incident at x avoids t=q); similarly y has only b. The edges ez and ft are private because exactly one leaf in each of their stars was selected and the selected leaves are independent.

Since |S|=M+1, a minimal subset must delete exactly one retained center h and preserve all four new vertices. Every leaf in C_h must touch a new selected vertex; otherwise its private edge to h prevents that deletion. Each of the three blocks d,e,f supplies at most one hit, by cross-edge uniqueness. Consequently h has exactly three leaves, hit separately by the three blocks, and its three ports toward d,e,f are distinct. In particular h is in L(e,f). Its edge to d uses at d either a (the port toward e) or b (the port toward f), and its edges to e,f use z,t respectively. Different choices (z,t) give different h, since the e-h and f-h edges determine both selected ports. For each permitted choice choose such an h and record a directed arc d -> h on the finite set L. The arc is of e-type if its source port matches e, and f-type if it matches f. There are no loops or multiple arcs with the same ordered endpoints.

**Incoming bound.** Every h in L receives at most one arc of each type, hence indegree at most two. If h receives arcs at all, it has exactly three ports, two for e,f, and all incoming arcs attach to its remaining leaf w. Suppose distinct sources d1,d2 both send e-type arcs to h. At each source di the same leaf ai attaches to w and to an e-leaf xi. If x1=x2, then w,a1,x1,a2 form a 4-cycle. Otherwise w,a1,x1,e,x2,a2 form a 6-cycle. All vertices of the listed cycles are distinct because the blocks of h,d1,d2,e are distinct and x1,x2 are leaves. Both cycles are forbidden. The f-type argument is identical.

## 2. Equality forces all centers to have three ports

If e,f are not adjacent, every d in L has at least (deg_G(e)-1)(deg_G(f)-1) >=4 outgoing arcs. This contradicts the incoming bound on a nonempty finite directed graph. We have proved:

**Rule I:** neighbors of a block vertex through different ports are adjacent.

If e,f are adjacent, every d in L has at least two outgoing arcs. More precisely, writing m=deg_G(e), n=deg_G(f), the number of permitted choices is m+n-4 for an unmarked triangle, (m-1)(n-2) if marked at e, and (m-2)(n-1) if marked at f. Since m,n>=3, each expression is at least two and equals two only when m=n=3. Thus summing degrees over L, all outgoing and incoming counts are exactly two, and each h receives one e-type and one f-type arc. Also m=n=3. Every center itself is in a set L (choose any two distinct ports and one neighbor at each), so every center receives arcs and has degree three in G.

Now fix any adjacent pair e,f of blocks. Partition L(e,f) into U (unmarked triangles), E (marked at e), F (marked at f). A source d in U sends exactly one arc to E (z=p) and one to F (t=q), since m=n=3. A source in E or F sends two arcs to U (both selected ports differ from p,q). All vertices have indegree two, so counting arcs into E and F gives

    |U| = 2|E| = 2|F|.                         (1)

This holds also when L is empty, with all sizes zero.

## 3. Exact port sizes

Fix any block v. Its three ports partition the block neighbors into A,B,C of sizes a,b,c >=2. Rule I gives all edges between distinct groups. On these groups mark a directed edge x -> y if the cross edge xy uses at x the same port as xv. A triangle v,x,y cannot have two marks. Therefore no pair supports both directions, and there is no such mark inside one group (if the edge exists, the triangle is already marked at v).

**Exactly one incoming mark from each other group.** At most one: two distinct sources x,x' from the same group marking toward y would have their v-leaf endpoints attached to the same leaf of v and also to leaves of y, forming a 4-cycle if those y-leaves coincide or a 6-cycle otherwise. At least one: for e in A and any f in B, v lies in L(e,f). By equality in the incoming bound it receives one e-type arc. Its source is in C, because at v the blocker edge uses its port distinct from its ports to e,f. At the source that edge uses the port toward e, so the source marks toward e in the mark graph at v. For each target and each other group, choose the auxiliary f in the third group and apply the same argument. Thus every target has exactly two incoming marks, one from each other group.

For any f in A let k_f be its number of outgoing marks and l_f its number of neighbors within A. Consider L(v,f). A common neighbor x in A forms a triangle marked at v, so it belongs to E and |E|=l_f. A neighbor in B or C that receives a mark from f forms a triangle marked at f, so |F|=k_f. Each cross-group neighbor of f is adjacent to v and f by Rule I. Among the b+c cross-group vertices, exactly two mark toward f (then the triangle is marked at x and excluded from L), exactly k_f receive a mark from f, and all others have unmarked triangles. The two sets are disjoint. Hence |U|=b+c-2-k_f. Equation (1) gives

    l_f=k_f,    3 k_f=b+c-2.

All k_f for f in A are equal. Summing outgoing marks from A gives b+c, since every vertex of B and C has exactly one incoming mark from A. Therefore

    a(b+c-2)=3(b+c).

Cyclically also b(a+c-2)=3(a+c), c(a+b-2)=3(a+b). Each equation gives, e.g., a=3+6/(b+c-2)>3, so a,b,c>=4. This yields b+c-2>=6 and a<=4, and similarly b,c<=4. All three group sizes are exactly four, and each f in A has k_f=l_f=2. The same applies in B,C.

Thus K is 12-regular, each port has four cross edges, and every open neighborhood of K induces K_12 with a perfect matching of six edges deleted: cross-group pairs are all adjacent, and the graph on each four-vertex group has degree two, so its complement within that group has degree one.

## 4. Global block graph and girth contradiction

Fix v and W=N_K(v), with twelve vertices. Each x in W has ten neighbors within W, plus v, and hence precisely one neighbor w_x outside {v} union W. In the neighborhood of x, v and w_x are nonadjacent. Because that neighborhood is complete minus a perfect matching, w_x is adjacent to all ten other neighbors of x. They lie in W, and each has a unique outside neighbor, so w_y=w_x for every y adjacent to x in W. The induced graph on W is connected (any nonadjacent pair has ten common neighbors); hence all w_x equal a single w.

Now w is adjacent to all twelve vertices of W, and v is also. Every vertex of W has all twelve neighbors inside W union {v,w}. Thus this 14-vertex set has no edges to any other block vertex. Connectedness of K forces it to be all of K. (Indeed it is the complete multipartite graph with seven parts of size two.)

There are fourteen centers in G, each with three leaves; hence |V(G)|=56. Each leaf has its unique center and four inter-star edges, so its degree is five. Root a nonbacktracking breadth-first exploration at any center. Distance-one paths end at three leaves. From each there are four possible second steps (all to leaves), giving twelve paths; each of those has four possible third steps, giving forty-eight paths. All endpoints of these paths, including the root and all lengths up to three, are distinct: a nonbacktracking path of length at most three cannot repeat a vertex without a short cycle, and two distinct simple paths from the root to the same endpoint, of lengths at most three, contain a simple cycle of length at most six (take their first divergence and a subsequent meeting). Girth at least seven forbids both. Thus G has at least

    1+3+12+48=64

vertices, contradicting 56.

This proves the theorem. No assumptions of bounded maximum degree, regularity, or any finite graph census are used. The result is a general obstruction to ordinary dominating minimal independent ve-dominating sets as well: in girth >=7 any ordinary independent dominating set of cardinality M must be efficient, since a vertex adjacent to two or more selected centers can replace all those neighbors, yielding a smaller independent ve-dominating set (any newly undominated edge would form a triangle or five-cycle with its original selected neighbors and the replacement vertex). The remaining branch of Conjecture 5.6 is thus necessarily non-efficient.
