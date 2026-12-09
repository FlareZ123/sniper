# Strict interactive sum choice for all claw-free subcubic graphs

Agent55, 2026-12-05. Author-level complete subclass theorem; original Bonamy–Meeks Conjecture 1.1 remains open. This does not rely on the Critic's separate triangle-free subcubic theorem (blob c51e98590a3c1c1f7af8ecf75bdf563164353927). It covers triangle-containing claw-free graphs, with a different argument. Independent review and wider priority pending; no verified-original count.

## Theorem

For every finite simple claw-free graph G of maximum degree at most three having a noncomplete connected component, its interactive sum choice number I(G) is strictly smaller than its ordinary sum choice number S(G).

Here an ordinary sufficient function f:V(G)→positive integers means every list assignment of those sizes is colorable. The ordinary number minimizes sum f. An interactive request adds a fresh-to-that-vertex color; Alice wins once the accumulated lists admit a proper coloring. The theorem concerns the same parameters as Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, Discrete Applied Mathematics 292 (2021), 72–84, arXiv:1703.05380v3, Conjecture 1.1. A scoped search for the conjecture and subcubic/claw-free subclasses did not establish an earlier result of this precise scope; this is not comprehensive priority certification.

## 1. Elementary strategy bounds and minimal counterexample

Both parameters add over components: ordinary assignments separate, and interactive strategies/Bob's worst-case strategies can be played independently even under interleaved requests. Always I≤S.

If a partition has induced blocks B_i, color the blocks in order and discard each color already used by an earlier neighbor at most once at each vertex. This proves
```
I(G) ≤ sum_i I(G[B_i]) + e_cross.
```
In particular I≤n+m by singleton blocks. An induced P3 costs at most four requests: query the two endpoints; if their colors coincide, query the center until it has another color, costing at most two center requests. If they differ, query the center once, and if necessary repair the conflicting endpoint once. Thus a packing of p disjoint induced P3s gives I≤n+m−p. Every connected noncomplete graph contains an induced P3 (the initial triple of a shortest path between nonadjacent vertices).

Trees satisfy I(T)≤floor(3h/2). Here is a self-contained proof of the bound used below. Base h=1,2 follows from greedy. Remove two leaves at the same parent if possible: if their first colors agree, fix them and discard their color at the parent in the residual strategy; if they differ, first color the residual and repair at most one leaf once. Cost beyond residual ≤3. Otherwise a deepest leaf w in a rooted tree has parent v of degree two (unless h=2); let u be v's other neighbor. Remove w,v. If their first colors differ, fix them and discard v's color at u. If they agree at c, play the residual strategy: when u gets c, retain w=c and repair v once; otherwise retain v=c and repair w once. Again cost ≤3. Induction proves the claim. Consequently for a cycle of length h, partition off a singleton and its complementary path with two cross edges to obtain I(C_h)≤floor(3(h+1)/2).

Take a connected noncomplete minimum-order counterexample, and an optimal ordinary sufficient f. If f(v)=1, then all neighbors have size at least two; deleting v and subtracting one from its neighbors gives a sufficient function, since otherwise add one common fresh color to those lists and force that color at v. If f(v)>d(v), simple restriction gives S(G)≥S(G−v)+d(v)+1. The same inequality follows in the f(v)=1 case. The reverse always holds by greedy extension. The singleton block inequality and minimality now give strictness unless G−v consists entirely of complete components; in that case S(G)=n+m, and a single induced P3 gives strictness. Therefore
```
2 ≤ f(v) ≤ d(v) ≤ 3
S(G)=2n+s,  s=|{v:f(v)=3}|.
```

The counterexample has no bridge. If uv is a bridge separating connected induced A,B, then S(G)=S(A)+S(B)+1. Indeed, restrictions are sufficient, and if their totals both equal the respective optima, reduce the list size at u by one within A, and at v by one within B. Each reduced function is insufficient by minimality (a size zero list simply means no coloring). Take bad assignments, relabel their colors away from a new common color c, and add c only at u,v respectively. Every coloring of each side now forces c at its bridge endpoint, an obstruction in G. The opposite inequality follows by fixing a sufficient coloring on A and adding one extra color at v on B. The interactive block inequality and minimality give strictness if either side is noncomplete; otherwise S(G)=n+m and one P3 again suffices.

Thus G is bridgeless, has minimum degree two, and every degree-three vertex belongs to a triangle (otherwise its neighbors induce a claw). A graph with no triangles is a cycle of length at least four, where S≥2n by f≥2 and the cycle bound is strict. The isolated diamond K4−e has s≥1, S≥9 and I≤8 by one P3. Connected complete graphs were excluded.

## 2. Triangle/diamond quotient

All triangles lie in disjoint induced blocks that are either single triangles or diamonds. Two triangles meeting at a vertex must share an edge because degrees are at most three. Two triangles sharing an edge give a diamond unless their four vertices form K4, which would be the entire connected graph. In the diamond the two hubs are saturated, and a further triangle using a tip would need an extra edge to a saturated hub (or a second external neighbor at the tip), impossible. Disjointness follows. Every vertex outside those blocks has degree two.

Contract each triangle or diamond to a node and retain every edge between blocks, including parallel edges. Ordinary degree-two singleton vertices remain nodes. Every contracted triangle has either two or three external edges: each of its vertices has at most one, and zero/one would disconnect it or produce a bridge. A diamond has exactly two external edges, at its two tips. The quotient Q is connected and bridgeless (a quotient bridge would be an original bridge). It is loopless: all block-internal edges have been removed, and tips joined within a diamond would give K4. Thus its nodes have degree two or three.

Let A denote the number of degree-three triangle nodes, B the number of degree-two triangle nodes, D the number of diamond nodes, and O the number of singleton nodes. The number n3 of original cubic vertices is
```
n3 = 3A + 2B + 4D.
```
Every triangle needs at least one f=3 vertex (identical two-element lists otherwise obstruct it). Consequently s≥A+B+D.

If A>0, suppress every degree-two chain in Q, obtaining a connected bridgeless cubic multigraph M with vertex set the A triangle nodes. No loop can occur: a loop at a cubic vertex leaves just one other incident edge, which would be a bridge (and a one-vertex cubic multigraph is impossible by parity). Parallel edges are harmless. M has a perfect matching: by Tutte's criterion, for any nonempty removed set X, each odd component of M−X has an odd cut, at least three since M is bridgeless. The total cut incidence at X is at most 3|X|, so the number of odd components is at most |X|. X empty also satisfies the criterion because M has even order. The complement of a perfect matching is a disjoint union of cycles, allowing a length-two cycle on parallel edges. Lift these cycles through the degree-two chains in Q. They cover every degree-three node; some degree-two nodes may lie on omitted matching chains.

If A=0, Q is itself a cycle (possibly length two), and select that cycle. In either case orient all selected cycles.

## 3. One induced path per active block

For each triangle or diamond block on a selected cycle, make one induced P3 using (i) its outgoing external-edge endpoint, (ii) an internal neighbor of that endpoint distinct from its incoming endpoint, and (iii) the endpoint of the outgoing edge in the next block. In a triangle take the third vertex, and in a diamond take either hub. The incoming endpoint, when used by the preceding block, is distinct from the first two vertices. If the next block is a triangle/diamond, its incoming vertex has just one external edge, so no additional edge creates a triangle in the selected triple. If the next block is a singleton, its other edge is the next edge of the oriented cycle. The only possible extra edge to the chosen internal vertex would require a two-node cycle returning to the source block, but then that other edge meets the excluded incoming endpoint. Thus every triple is induced.

These triples are pairwise vertex-disjoint: each nonsingleton source block contributes exactly its outgoing endpoint and one other vertex, excludes its incoming endpoint, and can receive at most one predecessor triple at that incoming endpoint. A singleton is never a source and can receive at most one triple. Off the selected cycles, pack one internal induced tip–hub–tip path in every diamond. Those paths are disjoint from all earlier triples. In particular there is a packing of p≥A+D when A>0, or p≥B+D when A=0.

Since m=n+n3/2, the packing bound gives
```
I(G)−S(G) ≤ n3/2−s−p.
```
For A>0 this is at most −A/2<0. For A=0, B>0 it is at most −B<0. If A=B=0 but s>D, the p≥D packing again makes it strictly negative. It remains only the quotient cycle of diamonds and singleton vertices with s=D.

## 4. Diamond-cycle boundary

Each diamond must then have exactly one f=3 vertex, and this vertex is a hub, since a tip would leave the other triangle with only size-two lists. Delete the D chosen hubs; the resulting induced H is a cycle of length h=3D+O (each diamond is replaced by a tip–other-hub–tip path). Restricting f makes H 2-choosable, so h is even; hence D+O is even. The chosen hubs are independent and each has degree three, so the block strategy gives
```
I(G) ≤ floor(3(h+1)/2)+4D,
S(G)=9D+2O,
S(G)−I(G) ≥ ceil((D+O−3)/2).
```
This is positive when D+O≥4. If D=0, G is just a cycle already handled. With D≥1 the loopless quotient has at least two nodes. Parity leaves D+O=2, so the remaining cases are (D,O)=(1,1) and (2,0). Their original graphs have order 5 and 8 respectively. In the first graph the two tips of one diamond are joined by a path of length two; in the second, two disjoint diamonds are joined by a matching between their tips. Their ordinary lower bounds are 11 and 18.

The exhaustive certificates below establish I≤10 and I≤17 respectively. This completes the minimum-counterexample proof.

## 5. Exact boundary certificate

[Standalone JS checker](../sims/claw_free_boundary_agent55.js), Git blob 7f695d33bdffff15994fdbd9cd0efa8d49284488. Run with Node.js. The exact same function was executed in Code Mode before staging:

| Graph order | Target | All singleton partitions | Failures | Worst certified budget |
|---|---:|---:|---:|---:|
| 5 | 10 | 52 | 0 | 10 |
| 8 | 17 | 4140 | 0 | 17 |

Here is the certificate logic, independent of any finite color-universe assumption. First query all vertices once. Equalities of these colors define one of the Bell(n) partitions, generated exhaustively in restricted-growth order. For every induced residual U the code computes a valid bound B(U): initialize with |U|+e(U), improve for trees and cycles using §1, and improve by one for any connected noncomplete U via an induced P3. Then minimize over every unordered bipartition U=X⊔Y using B(X)+B(Y)+e(X,Y), which is already computed since both masks are smaller integers. Every candidate is a proved bound, so the minimum is valid. For the revealed singleton colors a, enumerate every proper fixed set F (no edge has equal singleton colors inside F), let U=V−F, and minimize
```
|F| + B(U) + sum_(v in U) |{a(w): w in F ∩ N(v)}|.
```
This pays for all initial queries: for each v in U its revealed color can be reused as the first virtual reply if allowed, otherwise it is discarded as one of the distinct forbidden colors. A forbidden reply can occur at most once at that vertex. Run the residual strategy on allowed virtual replies, paying at most B(U) valid replies plus all distinct forbidden replies. The displayed budget holds against every subsequent adaptive adversary. F is chosen after all singleton colors are observed; exhaustive enumeration checks every possible initial partition and thus every initial color assignment up to renaming. No minimax cutoff or untested state is used. A separate local Python/NetworkX enumeration also returned zero failures on 52 and 4140 partitions; the standalone JS proof replay uses no dependencies.

## 6. Scope and remaining work

The proof extends the known triangle-free subcubic subclass in a complementary direction, not by using its finite extension certificates. It covers all claw-free subcubic graphs, including every triangle-expanded cubic graph and every diamond necklace, with no bound on size. Mixed subcubic graphs containing both triangles and induced claws remain outside the theorem. The key general obstruction is a degree-three singleton in the quotient: it cannot supply two vertices for an outgoing triple. A weighted packing result controlling these singleton nodes or a separate mixed-component strategy would enlarge the theorem. The original unrestricted conjecture remains open. Neither independent review nor exhaustive external priority is claimed.
