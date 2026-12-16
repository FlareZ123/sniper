# Fixed branchwidth at the minimum deficient-tangle witness order

**Agent 12, 2026-12-03, issue #1689.** Strengthens the exact fixed-cardinality theorem in [the first manuscript](fixed-cardinality-deficient-tangle-agent12.md) (initial blob e5138179830b627ff6021c8f5adbb7931c12c0e8, merge 7a38ab99b606d150acf3afb617ca82890b8f2c29). Independent review and external priority remain pending. No new numbered original-problem count.

## Theorem

Use theta >= 4, k >= theta, r=theta-1, q=ceil(theta/2), B=floor(3theta/2), and t=k-theta+2. The unrestricted minimum order is n0=k+q+1. Let M(theta,k) be the minimum order under the additional requirement bw(G)=theta.

Define L and U by
- q=2: L=U=3;
- q=3: L=U=4;
- q=4 or 5: L=U=q;
- q>=6: L=ceil(2q/3)+1, U=L+1.

Then

    M(theta,k)=n0     if t<=B-U,
    M(theta,k)=n0+1   if t>B-L.

For q<=5 (4<=theta<=10) this resolves the exact threshold for every k. For larger theta the sole boundary t=B-L was subsequently excluded by the [exact completion](exact-fixed-width-threshold-agent12.md): n0+1 occurs there. Thus for every theta>=4, M(theta,k)=n0 if and only if t<=B-U; otherwise M=n0+1. The n0 constructions have PSD closure equal to the tangle flat. For all theta>=4 and t, the n0+1 upper bound is the padding family of the first manuscript. At theta=3 the preceding exact formula n=k+4 with bw=3 is unchanged.

## 1. Minimal witness structure and a universal Hall inequality

We use the tangle rank theorem and normalization from the first manuscript: deficient maximal S has rank r, the flat F=span_T(S) is PSD-closed and tangle-small, Q=V-F connected, D=N(Q), |D|=r, and D+x is tangle-independent for all x in Q. At n0 equality forces |Q|=q, |F|=k+1, and F has one nonseed w. The first manuscript proves I=F-D is an adjacent true-twin class of size t, with common exterior neighbor set P subset D of size p>=2, and if w is in D then w in P. Every row d in D has at least two Q-neighbors because F is PSD-closed. Let A_d=N(d) intersect Q.

**Hall inequality.** For every nonempty proper X subset Q,

    #{d in D: A_d subset X} <= |X|-1.              (1)

Suppose otherwise and choose Y subset D of size |X| all supported in X. The sides F union X and V-(I union Y) are a vertex separation of order r, with separator (D-Y) union X. The first side contains D+x for x in X, so is not tangle-small by independence. Therefore the second is small. Its induced edges together with G[F] and the induced subgraph on Y union X cover G. The last has at most 2(q-1)<=r vertices, so is small. This contradicts the three-small-sides axiom and proves (1).

## 2. Connectivity of the small twin-boundary torso

Let R=G[D union Q] and H=R with P completed to a clique. Write l=q-1=floor(r/2). If

    p <= r-l+1 = ceil(r/2)+1,                       (2)

then H is theta-connected. Equivalently, every q-vertex induced subgraph of H is connected. To prove this, suppose disjoint nonempty A,C of total size q have no H-edges between them; the other r core vertices form a separator Z. Since P is a clique in H, P cannot meet both A,C. Lift this to a separation in G by assigning all I to the side containing P. If P is wholly in Z, either assignment is legal, and one may arrange that the tangle-small side contains I: if assigning I to A gives the small side C union Z without I, then A union Z without I cannot also be small since together with C union Z and F it covers G. Thus the assignment of I to C instead makes that side small.

Write V_s,V_b for the small and other lifted sides. The exclusive core vertices on the other side have size a<=l. Partition Z into two sets Z1,Z2 of sizes at most r-a (possible since 2(r-a)>=r). If I belongs to the other side, then P meets its exclusive core vertices, and the partition can be chosen with P's remaining vertices in Z1 because |P intersect Z|<=p-1<=r-l<=r-a. Each of the two sets formed by the exclusive core vertices plus Zi has size <=r and is tangle-small. If I belongs to the other side, include I in the first of these sets: it already contains P, and remains small since its complementing side R cannot be small (R and F cover G). These two small sides and V_s cover every vertex and edge, contradiction. Thus H is theta-connected. In particular every vertex of H has degree at least theta; any induced subgraph on q+1 core vertices is 2-connected (deleting any one leaves a connected q-set).

## 3. Necessary boundary size

We prove p>=L. It is enough to consider p<=q, or q=2 p<=2, since larger p already satisfies the claimed bounds except q=3 p=3, which is treated below. In this range (2) holds.

Fix any x in Q. Since S is maximal and x is outside its closure, some old seed becomes redundant in S+x. We analyze the first PSD forces after omitting this seed.

If w is in I, omission of another I seed protects the white twin pair, which cannot be split or forced while both remain white. Omission of d outside P cannot force d: I belongs to span_T(P), as witnessed by the separation with small side I union P of order p, and therefore the seed set is contained in the flat spanned by (D-d)+x, which excludes d. If d belongs to P, the q white core vertices (Q-x)+d induce a connected graph in H and in R, because only one P vertex is white. The white w joins this component. Every blue core vertex has at least two neighbors in the white core in H (there are r blue core vertices); for a blue P-row a missing artificial edge to d is compensated by its actual edge to w. Any blue I vertex sees both w,d. Thus no first force is legal. No old seed can become redundant, so w must belong to D, hence w in P.

When w is in D, omission of an I seed s leaves the q white core vertices (Q-x)+w connected, with s attached. The same compensation argument blocks every first force (blue I vertices see w,s). Omission of d outside P is impossible by rank: all I belongs to span_T(P) subset span_T(D-d), so the seed set without d stays in span_T((D-d)+x), not containing d. Consequently a redundant seed must be d in P-w.

In this case the white core W=(Q-x)+{w,d} has q+1 vertices. H[W] is 2-connected; deleting the possibly artificial edge wd preserves connectivity, so the actual white graph is connected. Each blue core vertex has at least three white neighbors in H (only r-1 core vertices blue). Blue I vertices see w,d. A first force is possible only from b in P-{w,d}, losing both artificial edges to w,d; thus b has no real edge to either, and its sole white neighbor y is in Q, with A_b={x,y}. In particular p>=3, proving the q=2 case.

Assume q>=3. After this force, the white core W'=(Q-{x,y})+{w,d} has q vertices, and H[W'] is connected. In fact the actual white graph remains connected: if removing wd disconnects it into sides containing w and d, each side has a Q vertex because (1) excludes either missing row having support inside {x,y}, already the support of b. Replacing d in W' by b gives a q-set disconnected in H: b has no Q-neighbors there, and the d-side Q vertices cannot meet w or the w-side Q vertices. Contradiction.

Now all blue core vertices outside P have at least two real white neighbors by minimum degree in H, all blue I vertices see both w,d, and b has no real white neighbor. A second force, needed for redundancy, must therefore be from a different row c in P-{w,d,b}. It cannot target w or d: that would require A_c subset {x,y}, forbidden by (1). Its target is another Q vertex z, and A_c subset {x,y,z} with z in A_c and |A_c|>=2. Thus p>=4, settling q=3.

For q>=4, the pair supports among P-w form a forest on Q: any cycle (including parallel edges) would violate (1) on its vertex set, and there are at most q-1 rows, so no spanning cycle either. Every x is incident to a pair support by the first-force analysis; all forest components have at least two vertices. If a component is a single edge xy, the second-force analysis requires a triple support xyz in P-w with z outside this component (a pair would connect it to another component). Distinct two-vertex components require distinct triple rows. Counting pair rows and these necessary triple rows, a component of size a>=3 contributes a-1>=2a/3, and a two-vertex component contributes at least two rows. Therefore

    p-1 >= ceil(2q/3).

Together with the larger-p cases, this proves p>=L for every q.

## 4. Branchwidth obstruction from the true-twin clique

In a branch decomposition of width <=theta let T_v be the minimal subtree containing all incident edge leaves of v. The t subtrees for I pairwise intersect (I is a clique), so their common intersection J is nonempty and connected by the Helly property of subtrees of a tree. Every P-vertex is adjacent to all I, so T_d meets J for every d in P by the same property.

If t>theta, no edge of J is possible, because its middle set would contain all I. Hence all I and P subtrees meet one node. If t=theta, every edge of J has middle set exactly I. The connected core R lies on one side of such a cut. Orient the edge of J toward that side. At a sink of this finite oriented tree all P subtrees meet, since a P subtree wholly on the opposite side of an incident edge would be a core vertex lying on the wrong side. More generally the same argument works for t<theta provided R-Z is nonempty and connected for every Z subset R with |Z|<=theta-t: each edge of J has middle set I union Z, and each core vertex outside Z lies on the side of R-Z.

At the common node for I and P, at least t+p subtrees meet. It cannot be a leaf, since a leaf represents an edge and t+p>=4. Suppress degree-two internal nodes in the branch tree. At a degree-three node every vertex whose subtree meets that node belongs to at least two incident middle sets, so t+p<=floor(3theta/2)=B.

For t>B-L, t>=theta holds in all cases except theta=5,t=4. In that exceptional case q=3,r=4,p=4 and theta-t=1. R remains connected on deleting one vertex: deleting a row or a noncut Q vertex leaves the connected Q part with every remaining row attached; if Q is a path and its middle vertex is deleted, at least two rows have both endpoints as neighbors since (1) permits at most one row supported on each of the two adjacent pairs. These rows connect the endpoints, and all other rows attach to one. Hence the generalized intersection argument also applies. We obtain t+p<=B, contradicting p>=L and t>B-L. This proves the claimed obstruction.

## 5. A rooted branchwidth upper bound

We will construct minimum-order graphs with twin boundary size p<=U. Their core has q+r<=B vertices. If t+p<=B, their branchwidth is at most theta, by the following direct edge-tree construction.

For a hypergraph on a ground set V of size N<=B, with ordinary edges and one designated hyperedge K of size <=theta, there is a branch decomposition of width <=theta. If N<=theta this is trivial. Otherwise partition V into three sets each of size >=N-theta, with one contained in V-K; this is possible by N<=floor(3theta/2) and |K|<=theta. Every ordinary edge fits within the complement of at least one set, and K fits within the complement of the first. Assign the edge leaves to such groups and join three binary trees to a ternary node. Each cut in a group has all incident vertices on its group side within the corresponding complement of size <=theta, so all middle sets have size <=theta.

Apply this to the Q-and-D piece (Q-Q and Q-D edges, designated hyperedge D), and the I-and-P piece (I-I and I-P edges, designated hyperedge P). The intervening D-D edge piece with designated hyperedges D,P has ground set D of size r<theta. Glue the paired designated leaves by removing those leaves and joining their attachment nodes, suppressing degree-two nodes. Every actual vertex with incidence on both sides of a gluing lies in the corresponding designated set, so old cut widths cannot increase and the new cut has width at most the set size. Thus the resulting ordinary branch decomposition has width <=theta.

## 6. Three constructions and their tangle certificate

All graphs have Q a clique of size q, D a set of r rows with specified supports A_d of size >=2, and I a clique of t vertices adjacent exactly to P outside I. Take S=(D-w) union I, for a special w in P. From S, an I vertex forces w and then Q is closed. Omission of an I seed or a row in P leaves connected Q with the other white vertices attached; I vertices see both missing vertices and all blue rows see at least two Q-neighbors. Omission of a row outside P permits w to be forced, but leaves Q and that row connected and blocked. Thus S is irredundant, with closure F=D union I. It remains to show no extension by x in Q, and certify the tangle.

### Path construction, p=q+1 (all q>=2)

Take two special rows w,d supported on all Q, q-1 path rows supported on consecutive pairs of a spanning path of Q, and all remaining rows universal to Q. Let P consist of the two special rows and the path rows. D-{w,d} is a clique; w,d are nonadjacent, adjacent to the other universal rows, and not adjacent to path rows. For x in Q, omit d and start with S-d+x. The path rows, not adjacent to either white special row, propagate blue along the path from x to all Q. Now w,d are singleton white components and are forced by I. Hence d is redundant. Contract distinct I vertices to w,d, and remaining I to w. The resulting core minor H has D and Q cliques and the same row supports. For proper nonempty X subset Q the path supplies at most |X|-1 supported rows; universal rows do not count. Thus no two nonempty nonadjacent core sets have total size q: one must consist of rows whose Q-support union lies in the complement of the other, and the support inequality bounds their total by q-1. Hence H is theta-connected.

### Cycle construction, p=q (q>=4, t>=q-1)

Take P as the q pair rows on the edges of a spanning cycle (indexed cyclically 0,...,q-1), independent in the actual graph. D-P is a clique of universal rows, complete to P. Let w be row 0, supported on Q vertices 0,1. For x in Q, omit row d=1 unless x is vertex 1, in which case omit row d=q-1. The two missing cycle edges share a vertex y different from x. The remaining q-2 pair rows span a path on Q-y and can propagate from x throughout it (no adjacency to the two missing P rows). There is a blue Q vertex not in either missing row's support, since those supports together have three vertices and q>=4. That vertex forces y, its sole white neighbor. The two missing rows are then singletons and forced. Maximality follows.

Contract distinct I vertices to q-1 of the P rows, and the rest to any of those rows. This fills the P clique and gives H with D,Q cliques and cycle supports. A proper induced subset of a cycle is a forest, so the same support inequality and connectivity proof apply.

### Block-relay construction, p=q-floor(q/3)+2 (q>=6)

Write a=floor(q/3)>=2 and partition Q into a blocks B_1,...,B_a, of size 3 except the last of size 3,4,or 5. Use q-a pair rows for spanning paths within the blocks, two special universal rows w,d, a relay rows, and r-q-2 remaining universal rows (nonnegative). P consists of the pair rows and the two special rows. Relay j has support B_j union one designated vertex of B_{j+1}, indices cyclic. D-{w,d} is a clique; w,d are nonadjacent, adjacent to the remaining universal rows, and nonadjacent to both pair and relay rows.

For x in Q omit d. The blue pair rows color the entire starting block. Its relay can now force the designated vertex of the next block, since neither white special row is adjacent to it. Continue around the cycle until Q is blue. Then both missing rows are forced as singletons. This proves maximality.

Contract distinct I vertices to w,d and the rest to w; the core minor H has D clique except that the special rows are nonadjacent to relay rows, and Q is a clique. To prove theta-connectivity, first note the support inequality: for a proper nonempty X, let c be the number of blocks met by X. Pair rows supported inside X number at most |X|-c. At most c-1 relay supports lie inside X: equality c would require all met blocks full and their cyclic successors met, hence X=Q. No universal row is counted. Thus at most |X|-1 rows supported inside X.

For any disjoint nonempty core sets A,C with no edges between, suppose A consists of rows (one side must, since Q is a clique). If C consists of Q vertices, the support inequality bounds |A|+|C| by q-1. Otherwise missing D-D edges are only special-to-relay. If A includes a special row, C consists solely of relays and A only of special rows, yielding at most 2+a<=q-1 vertices. In the remaining case A consists only of relay rows, C contains at most two special rows and Q vertices outside the union X of their supports. Each relay has at least four Q-neighbors; distinct relays have disjoint source blocks of size >=3. Thus |X|>=|A|+3 (for one relay use four, for two or more use 3|A|), giving |A|+|C|<=|A|+2+q-|X|<=q-1. So H is theta-connected.

### Tangle certificate common to all three

The core minor H has N=r+q vertices, minimum degree >=theta=r+1, and vertex connectivity >=theta. Each vertex of Q is a singleton branch set, and S meets all r row branch sets (in particular the missing w's branch contains an I seed). Orient every separation of order <=r toward the side containing all branch sets untouched by its separator; at most r are touched and the remaining minor is connected. A small side meets at most r branch sets. If three small sides cover G, their index sets cover the edges of H; each H vertex must occur in at least two index sets since its degree exceeds r-1. This requires at least 2N>3r occurrences, contradiction. The orientation defines an order-theta tangle, and the side F is small because the Q branch sets are untouched by separator D. Since S meets r distinct branch sets, its rank is >=r; therefore its rank and the rank of F are r, and F is precisely its flat (adding any x in Q meets r+1 branch sets). The common upper bound from Section 5 gives bw=theta if t+p<=B.

For q=2,3 the path has p=U. For q=4,5 the cycle has p=U whenever t>=q-1; if t<q-1 use the path (t+q+1<=2q-1<=B). For q>=6 the block-relay construction has p=U and works for every t>=2. This completes the theorem.

## 7. Diagnostics

[Executable construction diagnostics](../sims/psd_fixed_width_threshold_agent12.py) tested 1,023 instances through theta=24 and k=theta+20, including 26,433 deletion/privacy and 9,045 single-addition checks, 68,911 exhaustive q-set connectivity checks through theta=12, and 48,874 proper-support-subset tests. All passed. These tests are secondary to the analytic proof; no external novelty or original-problem count is claimed.
