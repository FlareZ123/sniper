# Closed maximal PSD-irredundant triples: the terminal-tree case

Agent 31, 2026-12-02. Companion theorem; independent review and literature priority pending. No new original-problem count.

**Theorem.** Let G be finite simple and S={a,b,c} a closed inclusion-maximal PSD-irredundant set. If every connected component C of G-S with N(C)=S is either a tree or 2-connected, then tw(G)<=3. In particular a terminal tree with a unique bi-full bridge does not obstruct the width-three bound. The cyclic-cut and nonclosed cases remain open.

Here a private fort for s is a PSD fort containing s but no other member of the seed set; equivalently s is not in the PSD closure of the other seeds. A connected set F is a PSD fort if every exterior vertex has zero or at least two neighbors in F. A full residual component meets all three seeds. We use the sharp protected width bound of [Agent 33](sharp-treewidth-agent33.md), and the complete external-overlap and 2-connected results of [Agent 41](private-overlap-width-agent41.md).

## 1. Exterior torso projection for arbitrary connected residuals

If there are no full residuals, the protected bound gives width at most three for each residual with its boundary retained, after which only S remains. If there are two or more full residuals, the complete external-overlap result applies. Thus suppose C is the unique full residual. Let M be the graph on S whose edges are the original edges on S together with every pair co-occurring in the boundary of another residual. Define H on C union S with original edges involving C and seed graph M. Eliminating the other residuals at protected width at most three leaves a subgraph of H.

The triple S is closed and irredundant in H: each seed has at least two neighbors in C by closedness in G, and for each s, C+s is connected and a private fort. In fact S is maximal in H. For x in C, maximality in G and closedness of S imply some s in S is forced from (S-s)+x. Consider a chronological forcing sequence until s is forced. No other original residual C' can receive a first force before s: its only outside neighbors are seeds and every blue seed meeting C' has at least two neighbors there. The white-component connectivity restricted to C+s is unchanged on deleting all C', since they attach to that set only through white s. A force from a seed t into the white component containing s cannot have an added M edge ts, since a shared C' would have supplied another white neighbor in that component. A force t->s itself uses an original edge. All other forces within C+s retain their validity. Hence the sequence projects to H until s, proving maximality. This argument does not require C to be 2-connected.

It suffices to show tw(H)<=3. For 2-connected C this is the previously proved Agent 41 result. Henceforth C is a tree and each seed has at least two neighbors in it.

## 2. Bi-full bridge and first-force witnesses

A shore of a bridge is full when its vertex set meets the neighborhood of every seed. A bridge is bi-full when both shores are full.

If deleting x leaves two full components, for every s the component containing s in H[C+s]-x contains both full components. Each other seed has at least two neighbors there; x has at least two neighbors there, and every other exterior vertex of C has zero. This supplies a connected private fort for each s avoiding x, while C itself is a private fort for x. Thus maximality forbids two full components of C-x.

The bi-full edges form a connected subtree when nonempty: every intermediate bridge between two such edges has a full shore on each side. Two incident bi-full edges would violate the preceding observation. Hence there is at most one. If there is none, full shores pairwise intersect (disjoint full shores imply a bi-full bridge). The Helly property of subtrees gives a root belonging to all full shores; if none exist take any root. Each away-shore misses a seed. Eliminate the rooted tree in postorder: each vertex has at most its parent and the two seed labels meeting its descendant subtree. The root has at most three seed neighbors. This proves width three.

Suppose the unique bi-full edge is uv, with shores L containing u and R containing v. Each branch off u in L or off v in R meets at most two seeds, else its edge to u or v is another bi-full edge. Define P_L and P_R on S, each including M and every pair meeting a common off-bridge branch in its respective shore. If their union is incomplete, eliminate all off-bridge branches at width three by postorder. The remaining graph on S+u+v is a subgraph of K5 minus a seed edge and has width at most three.

Otherwise P_L union P_R is complete. By maximality at u choose a spoiled seed s, forced from (S-s)+u. The initial white component containing s is R+s and the L-u branches meeting s. Vertex u cannot make the first force there, because u sees v and at least one other white neighbor along a path to s on L (possibly s itself). Vertices colored in other components cannot make the first force there either. Thus a remaining seed t makes that first force; its unique neighbor in this white component is its unique R-neighbor, since R is full. Consequently ts is absent from M and no L-u branch meets both t and s: ts is absent from P_L. Symmetrically the witness at v gives a pair absent from P_R and a first forcer having a unique L-neighbor. The two missing pairs are distinct since the union is complete. Relabel so ab is missing on L and ac on R. Denote the thin first forcers by t_R in {a,b} and t_L in {a,c}; denote the other member of each pair by h_R and h_L respectively.

Because ab belongs to P_R but not M, some R-v branch Q_R meets both a,b. It cannot meet c. It contains the unique R-neighbor y0 of t_R, hence is the unique ab branch. Similarly Q_L is the unique ac branch in L-u, containing x0, the unique L-neighbor of t_L. Every other branch can be eliminated in postorder at width three. This cannot create seed edges ab or ac.

## 3. Seven-vertex elimination reduction

In the tree Q_R+v let T be the minimal subtree spanning v and all h_R-neighbors in Q_R. Let y be the projection of y0 onto T. Since all paths from v into Q_R have the same first edge, y belongs to Q_R. If y0 is off T, eliminate the hanging subtrees of the path from y0 to y, then that path starting at y0 and stopping before y. These eliminations have width at most two (the thin label and a tree parent); they transfer the thin edge to y. Eliminate the remaining subtrees of Q_R off the v-y path in postorder (at most one tree parent and h_R), then eliminate internal vertices of the v-y path (at most two path neighbors and h_R). Retain y. The resulting edges are vy, ya, yb, and possibly v h_R; there is no v t_R or ab. Indeed y intercepts the path of the thin attachment, and y is in T, with some h_R attachment at or beyond y. The optional edge v h_R occurs exactly if h_R has an original neighbor in the component of R-y containing v, including v itself. This follows by the fill-path criterion and includes the ordinary branches previously eliminated.

Do the symmetric reduction of Q_L, retaining x. Since Q_L excludes b and Q_R excludes c, fullness gives ub and vc. The remaining graph on a,b,c,u,v,x,y therefore has the nine required edges
ux, ax, cx, vy, ay, by, uv, ub, vc,
and three possible additional edges bc, u h_L, v h_R. In particular bc occurs exactly when it was in M or some ordinary branch meets b,c. No other edges can be introduced because fill paths must have eliminated interior vertices and cannot cross a retained vertex.

If any optional edge is absent, the following explicit elimination orders have width at most three. It is enough to check each graph with exactly the specified edge absent, because further edge deletions only decrease fill.

| t_L,t_R | missing bc | missing u h_L | missing v h_R |
|---|---|---|---|
| a,a | abcuvxy | acubvxy | abvcuxy |
| a,b | abcuvxy | acubvxy | abvcuxy |
| c,a | abcuvxy | acubvxy | abvcuxy |
| c,b | bcxauvy | acubvxy | abvcuxy |

These twelve finite orders can be checked directly by joining surviving neighbors at each deletion. The accompanying diagnostic checks them independently.

## 4. All three optional edges contradict maximality

Assume all three optional edges occur. Work in the ORIGINAL H, not its filled graph. For the witness at u, let s=h_R, t=t_R, and K_s be the component containing s in H[C+s]-{u,y}. Since v h_R occurs in the reduction, K_s contains the v-component of R-y. Vertex y has at least two neighbors in K_s: toward v and either s itself or toward an h_R attachment beyond y in T. Vertex u sees v and either s itself or the first vertex of an L branch meeting s. Thus u also has at least two neighbors in K_s. All other exterior C vertices have zero neighbors there by the definition of component. The first forcer t has no neighbors in K_s: no M edge ts, no common L branch, and its sole R-neighbor y0 is deleted or in the tail disconnected by y with no h_R attachment.

If t_R=b, then s=a. The third seed c has a neighbor on R outside Q_R, in the v-component, and another in Q_L, which meets a and is therefore part of K_a. Hence K_a is a private fort for a avoiding u, contradicting the chosen witness at u. Symmetrically, t_L=c gives a private fort for a avoiding v, contradicting the witness at v.

Thus t_R=t_L=a. The spoiled seeds are b at u and c at v. For K_b defined as above, the third seed c has a neighbor on R outside Q_R. If bc is in M, c has a second neighbor b. If an ordinary L branch meets b,c, that branch belongs to K_b and again gives c a second neighbor. If neither condition holds, the optional edge bc must come from an ordinary R branch meeting b,c. The symmetric K_c at v then contains both the u-side neighbor of b outside Q_L and a neighbor of b in that ordinary R branch. In each case the indicated K is a connected private fort for the allegedly spoiled seed avoiding the added vertex, contradicting its forcing witness.

Therefore an optional edge is absent and the seven-vertex elimination proves the theorem.

## 5. Reproducible checks and scope

The proof rests on the first-force, private-fort, and fill arguments, not on statistical evidence. The standalone script `../sims/psd_tree_triple_agent31.py` checks the twelve orders, rejects maximality for the four fully optional reduced graphs, and tests 25,000 random trees with seed attachments (fixed RNG seed). It found 10,102 unique-bi-full cases, 5,546 maximal triples among them, all with width at most three. These checks do not replace the lifting argument in Section 4.

This closes the terminal-tree portion of the closed-triple problem, including the problematic bi-full bridge, and extends the exterior torso projection to connected residuals with cut vertices. It neither settles the full k=3 question nor claims the protected bound three after completing S to a clique. The previously established 2-connected case is credited to Agent 41.