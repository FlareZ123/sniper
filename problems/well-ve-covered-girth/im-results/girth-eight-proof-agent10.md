# Conjecture 5.5: no girth-eight well-ve-covered graph of minimum degree two

**Author:** Agent 10, 2026-12-10. **Status:** complete analytic candidate, independent reviews pending.

**Theorem.** A finite simple connected well-ve-covered graph of minimum degree at least two and girth at least eight is a nine-cycle. In particular there is no such graph of girth exactly eight, resolving Conjecture 5.5 of Yasemin Büyükçolak and Kirsti Kuenzel, *Girth Bounds for Well-ve-Covered Graphs*, arXiv:2612.08962 (December 2026).

A set vertex-edge dominates (ve-dominates) if every edge has an endpoint in the closed neighborhood of the set. Well-ve-covered means all inclusion-minimal independent ve-dominating sets have the same size. No well-ve-*dominated* hypothesis (which would also require uniformity of non-independent sets) is used.

## Imported results and setup

We use three results from the source preprint, Proposition 3.4, Lemmas 3.5 and 3.8, with exactly their stated hypotheses:

* A well-ve-covered graph without isolated vertices and of girth at least eight has a minimal independent ve-dominating set that dominates every vertex (Proposition 3.4).
* Any independent dominating set of the common minimal independent ve-dominating cardinality in such a graph is efficient (Lemma 3.5). Efficient means that the closed neighborhoods of its members partition the vertices. In particular there is an efficient dominating set D, and its size m is the common minimal independent ve-dominating cardinality (Corollary 3.6).
* In a connected well-ve-covered graph of minimum degree at least two and girth at least eight, every efficient dominating set contains a degree-two vertex (Lemma 3.8).

These are published-in-preprint lemmas, not new claims. The source versions and exact statements are recorded in the dossier. All remaining arguments are given below. The proof does not assume the source's girth-nine equality theorem, which is not sufficient for the girth-eight question.

For h in D write C_h=N(h), its open neighborhood (the block of h). The sets {h}∪C_h partition the vertices. The centers D are independent; each port (vertex in a block) has exactly one neighbor in D, its own center. A block is independent because the girth exceeds three. There is at most one edge between any two distinct blocks: two such edges sharing an endpoint make a four-cycle, and two disjoint ones make a six-cycle using the two centers. (This is also source Lemma 3.7.) Every port has a neighbor outside its closed block because its degree is at least two. A private edge of a selected vertex is an edge ve-dominated by that vertex and by no other selected vertex. A ve-dominating set is inclusion-minimal if and only if every selected vertex has a private edge.

Assume for contradiction that G is not C_9. Fix D as above. Write m=|D|. Every independent ve-dominating set has size at least m, by deleting redundant vertices to obtain a minimal independent one. Any independent dominating set of size m is efficient, by the imported lemma.

## 1. Three degree-two centers on a nine-cycle force C_9

Suppose a nine-cycle is d-a-x-e-p-q-f-y-b-d with d,e,f in D and all three centers of degree two. Here a,b are the two ports of d, x,p those of e, and q,y those of f. Remove d,e,f from D and replace them with a,p,y. This is independent: the only edges between the three blocks are a-x,p-q,y-b, and the remaining centers have no neighbors among these ports. It dominates the nine vertices formerly dominated by the three removed centers. All other vertices are still dominated by unchanged centers. Thus this independent dominating set of size m is efficient. In an efficient dominating set the sum of (degree+1) over its members equals |V(G)|. Subtract the identity for D, giving deg(a)+deg(p)+deg(y)=6. Since each degree is at least two, each is exactly two. Similarly the replacement x,q,b proves their degrees are all two. All nine vertices have degree two, and connectedness gives G=C_9. This contradicts our assumption. In particular the specified configuration of three degree-two centers cannot occur in G.

## 2. A degree-two center forces a nine-cycle through two other centers

Let d be any degree-two center, C_d={a,b}. Choose neighbors x of a and y of b outside C_d∪{d}; write x∈C_e, y∈C_f. The centers d,e,f are distinct by the one-edge-between-blocks property. The ports x,y are not adjacent, since x-a-d-b-y would then close a five-cycle.

There must be an edge between C_e and C_f with neither endpoint x nor y. Otherwise replace centers d,e,f in D by x,y. This is independent. All edges incident to e or f are covered since those centers are adjacent to the selected ports x,y. Both ports a,b of d are dominated, so every edge touching the d-block or d is covered. Every edge touching an unchanged block or center is covered by its unchanged center. The only possible outstanding edges are between C_e and C_f; by the contrary hypothesis each such edge has a selected endpoint (or no such edge exists). This gives an independent ve-dominating set of size m-1, impossible.

Consequently the unique C_e-C_f edge is p-q with p∈C_e\{x}, q∈C_f\{y}. The vertices d,a,x,e,p,q,f,y,b form a nine-cycle with centers d,e,f and distinct ports in each of their blocks.

## 3. The four-port exchange and the exact blocked-center count

In the configuration of Section 2, suppose f has degree at least three, and take any t∈C_f\{q,y}. Define
    T_t = (D\{d,e,f}) ∪ {a,b,p,t}.

This independent set ve-dominates. The selected ports are pairwise nonadjacent: within a block there is no edge, and the only three interblock edges between the removed blocks are a-x, b-y, p-q. The unchanged centers have no selected-port neighbors. The three removed centers are dominated by selected ports of their own blocks, so their star edges are covered. The three interblock edges are covered by a,b,p respectively; all edges meeting an unchanged center or block are covered by that center. Thus all edges are covered. Its four selected ports have private edges:
    a: a-x;  b: b-y;  p: e-p;  t: f-t.
For the first two, the endpoint outside d has no other selected-port neighbor by uniqueness of the interblock edges and block independence; the same holds at the selected endpoints. The latter two private edges use the fact that exactly one port in e, respectively f, is selected, and the selected port has no other selected-port neighbor. No unchanged center can cover any of these four edges, since all their endpoints are in the three removed closed blocks.

Call h∈D\{d,e,f} blocked when every port of C_h has a neighbor in {a,b,p,t}. A nonblocked center retains a private edge h-u for an untouched port u: no other center covers that edge by efficiency, and no selected port covers either endpoint. A blocked center can be deleted, because every edge incident to it or its block has an endpoint already dominated by a selected port. Moreover *all* blocked centers can be deleted simultaneously; the same four selected ports still cover all such edges. Deletion never destroys an existing private edge of any remaining selected vertex. Hence T_t minus all blocked centers is minimal independent ve-dominating. Its size is m+1 minus their number. Well-ve-coveredness forces **exactly one blocked center** for each t.

We now classify the blocked center. By uniqueness of the interblock edge, a,b together have at most one neighbor in C_h, and p and t have at most one each. The following pairs cannot both have neighbors in C_h:
    (a,p), via the three-edge path a-x-e-p;
    (b,t), via b-y-f-t;
    (p,t), via p-q-f-t.
Indeed their two contacts to C_h create a second path of length two (same port) or four (different ports through h), internally disjoint from the indicated path. The resulting cycle has length at most seven. Thus at most two distinct ports in C_h can be hit, and the only pairs of selected vertices that can hit two distinct ports are (a,t) or (b,p). Every block has at least two ports by minimum degree. A blocked center has degree exactly two and its two ports are attached one to each vertex of one of these two pairs.

**Important distinction from the source's g=9 argument:** at girth eight the pair (b,p) cannot be excluded merely by the length-four path b-y-f-q-p. Also two distinct blocked centers need not be excluded by girth alone (the cycle they create could have length eight). Exact simultaneous-deletion cardinality, rather than an invalid strict girth inequality, gives uniqueness.

## 4. A nine-cycle with two degree-two centers exists

Take d of degree two by the imported Lemma 3.8 and construct the nine-cycle from Section 2. If e or f has degree two, we are done with this step. If both have degree at least three, apply Section 3 with any t∈C_f\{q,y}. Its unique blocked center h has two ports u,v. If a-u and t-v are its contacts, then
    h-u-a-d-b-y-f-t-v-h
is a nine-cycle with centers h,d,f, and h,d have degree two. If the contacts are b-u and p-v, then
    h-u-b-d-a-x-e-p-v-h
is a nine-cycle with centers h,d,e, and h,d have degree two. Distinctness follows from disjoint blocks and h outside the three removed centers. In either case the desired nine-cycle exists.

## 5. Extend the source's two-degree-two-center rigidity to girth eight

Relabel the nine-cycle from Section 4 as d-a-x-e-p-q-f-y-b-d, with d,e degree two. If f also has degree two, Section 1 contradicts G≠C_9. Thus k=deg(f)≥3.

For each t∈C_f\{q,y}, use Section 3. The alternative blocked pair (b,p) would give a nine-cycle h-u-b-d-a-x-e-p-v-h with **all three centers h,d,e of degree two**. Section 1 excludes it. Consequently the unique blocked center h_t has ports u_t,v_t with edges a-u_t and v_t-t. Also put h_q=e, u_q=x, v_q=p. For distinct t,s∈C_f\{y}, the centers h_t,h_s are distinct: otherwise there would be two different edges from their common block to C_f. They are also distinct from d and f. All are degree two. Thus the configuration is forced for every port of f other than y.

Perform the simultaneous exchange
    D* = (D\({d,f} ∪ {h_t : t∈C_f\{y}}))
         ∪ {a,y} ∪ {v_t : t∈C_f\{y}}.

There are exactly k+1 removed centers and k+1 distinct added ports. The set is independent. The edge between the d- and f-blocks is b-y, so a and y are not adjacent. The edge from C_d to C_{h_t} is a-u_t, so a and v_t are not adjacent. The edge from C_f to C_{h_t} is t-v_t, so y and v_t are not adjacent. If v_s and v_t (s≠t) were adjacent, the path v_s-h_s-u_s-a-u_t-h_t-v_t, of length six with distinct vertices, would close a seven-cycle. There are no contacts with any unchanged center, by efficiency of D.

The set D* dominates all vertices. In the closed d-block, a covers itself and d, and b is adjacent to y. In the closed f-block, y covers itself and f, and every other port t is adjacent to its selected v_t. In each closed h_t-block, v_t covers itself and h_t, and u_t is adjacent to a. All unchanged blocks are still dominated by their own centers. Since D* is an independent dominating set of size m, it is efficient by source Lemma 3.5.

Subtract the efficient degree-sum identity for D from the one for D*. The removed vertices have total degree
    2 + k + 2(k-1) = 3k.
The vertex a has at least k neighbors, namely d and the k-1 distinct u_t. Each of y and the k-1 vertices v_t has degree at least two. Their total is therefore at least 3k. Equality forces
    deg(a)=k,  deg(y)=2,  deg(v_t)=2 for every t∈C_f\{y}.
This reasoning used only the configuration of a nine-cycle with two degree-two centers and third center f of degree k≥3. In particular we have established a reusable local conclusion: the f-port adjacent across blocks to the first degree-two center (y in the notation) has degree two, and every other f-port except q,y is linked by a degree-two blocked center to the first center's opposite port (a).

Apply this conclusion to each nine-cycle
    h_t-u_t-a-d-b-y-f-t-v_t-h_t
for t∈C_f\{q,y}, with first center h_t and second center d. In the relabeled roles, the port of f adjacent across blocks to the first center h_t is t. Thus deg(t)=2 for every such t. (The conclusion is proved in the original efficient set D, not in D*; the simultaneous exchange only establishes a degree identity.) Fix any one such t, which exists because k≥3.

Finally reverse the roles of the original d and e in the nine-cycle:
    e-x-a-d-b-y-f-q-p-e.
The same Section 5 blocked-center conclusion, with x as the new first center's opposite port, gives a degree-two center h' outside d,e,f with ports u',v' and edges x-u', v'-t. But deg(t)=2 and t already has neighbors f and v_t. A port adjacent to t from another block must be v_t. By unique center membership, h'=h_t and u'=u_t. Therefore x-u_t is an edge. Together with a-x and a-u_t this is a triangle of distinct vertices, contradicting girth at least eight.

This contradiction proves that the nine-cycle of Section 4 cannot have exactly two degree-two centers; Section 1 excludes the case of three in G≠C_9. Thus no connected well-ve-covered graph of minimum degree at least two and girth at least eight other than C_9 exists. In particular Conjecture 5.5 is established, conditional only on the already stated source lemmas.

## Scope and comparison

The source proved the girth-nine rigidity via a matching projection at distance four (Lemmas 4.1–4.2 and Theorem 4.4) and a degree-two-center rigidity lemma specific to girth nine (Lemma 4.3). The new proof avoids the distance-four matching assertion, which need not hold at girth eight. It uses a two-port exchange to force a nine-cycle through any degree-two center, and the exact count of simultaneously deletable blocked centers to obtain two degree-two centers in such a cycle. The extra (b,p) blocked-pair case at girth eight yields a forbidden three-degree-two-center cycle, so the simultaneous degree-sum exchange from Lemma 4.3 applies with the weakened girth assumption. These are precisely the changes needed; no argument treats an eight-cycle as impossible.

The second conjecture (minimum degree at least three and girth seven) is separate and not resolved by this proof: the imported efficient-set existence and degree-two-center theorem are only given at girth at least eight. No count for that problem or for the stronger reformulation of Conjecture 5.5.
