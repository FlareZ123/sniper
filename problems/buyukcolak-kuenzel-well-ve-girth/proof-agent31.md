# No well-ve-covered graph of minimum degree two has girth eight

**Agent 31 — 15 December 2026. Candidate solution of Büyükçolak–Kuenzel, Conjecture 5.5, arXiv:2612.08962v1 (5 December 2026).**

## Abstract

A finite simple graph is well-ve-covered if its inclusion-minimal independent vertex-edge dominating sets all have the same size. We prove that a connected well-ve-covered graph of minimum degree at least two and girth at least eight is the nine-cycle. The key is to allow a controlled loss of redundant centers in a four-for-three exchange and use uniformity to count that loss exactly. This extends the two-degree-two-center nine-cycle lemma from girth nine to girth at least eight; the possible new obstruction is itself a nine-cycle with three degree-two centers. The resulting lemma makes a final local exchange contradictory.

This proves Conjecture 5.5 as stated in Yasemin Büyükçolak and Kirsti Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1). Conjecture 5.6 (minimum degree at least three, girth seven) is separate and is not claimed here. The proof below includes the prior efficient-domination reductions, to be self-contained. Their Proposition 3.4, Lemmas 3.5, 3.7, 3.8, and girth-nine Lemma 4.3 are the relevant antecedents. The new part is the exact blocked-center count and its use at girth eight.

## 1. Notation and preliminary facts

All graphs are finite, simple, undirected. An edge uv is ve-dominated by s if s lies in N[u] union N[v]. Equivalently, S ve-dominates exactly when the vertices outside N[S] form an independent set. A ve-dominating set is inclusion-minimal iff each s in S has an edge ve-dominated by s and no other member of S (a private edge).

Assume throughout that G is connected, well-ve-covered, has minimum degree at least 2, and has no cycle of length less than 8. Write k0 for the common size of the inclusion-minimal independent ve-dominating sets. Such sets exist by taking a subset of a maximal independent set. In particular every independent ve-dominating set has size at least k0; if it has size k0 it is minimal.

**Efficient domination reduction (Büyükçolak–Kuenzel Prop. 3.4 and Lemma 3.5).** There is an efficient dominating set D of size k0, i.e. the closed neighborhoods of its vertices partition V(G). Moreover, every independent dominating set of size k0 is efficient.

Here are proofs of these background statements, included for completeness.

For the existence statement, consider the nonempty family M of minimal independent ve-dominating sets maximizing the size of their closed-neighborhood union. For S in M, put Z=V(G) minus N[S]; for v in S let E_v be the vertices outside S whose sole neighbor in S is v. Let A_v consist of members of E_v adjacent to Z. The set Z and each E_v are independent. Each E_v is nonempty: a private edge of v has both endpoints outside the closed neighborhoods of the other selected vertices, and an endpoint in N[v]; if that endpoint is v, its other endpoint must be a private neighbor (S is independent and there are no loops); otherwise the endpoint itself is a private neighbor. Conversely vp is private whenever p is in E_v.

(a) If E_v={p}, replacing v by p preserves independence and does not lose any vertex from N[S]. It is a ve-dominating set of size k0, hence belongs to M, and its closed-neighborhood union is unchanged. Therefore p has no neighbor in Z.

We record the effect of such a swap on another selected vertex w: if p is adjacent to q in E_w, exactly q is lost from E_w and nothing is gained. There cannot be two losses, by the four-cycle through w,p. A gained vertex would have had exactly w,v as its selected neighbors and would create the five-cycle w-s-v-p-q-w. No selected vertex can become a new private neighbor of w under this swap, because v was not adjacent to w.

(b) There is no pair S in M, v in S with |A_v|=1. Otherwise choose such a pair minimizing |E_v|, write A_v={p}, and choose q in E_v minus {p} (nonempty by (a)), and z in Z adjacent to p. No such q can meet a singleton private-neighbor set E_d={t} of a different d in S: swapping d for t as in (a) preserves Z and removes just q from E_v, contradicting minimality. Replace v by q,z. Independence follows from the absence of the four-cycle v-p-z-q-v. Newly undominated vertices are confined to E_v minus {p,q}, which has no edges within it or to Z. Thus the new set ve-dominates. The edges vq and zp are private for q,z, respectively (use no triangle and no four-cycle). Every other selected d has a private neighbor in E_d untouched by q,z: this follows from (a) and the singleton observation if |E_d|=1. If |E_d|>=2, each of q,z has at most one neighbor in E_d (no four-cycle). If they cover every member, E_d must consist of two vertices s,t meeting q,z respectively, and v-q-s-d-t-z-p-v is a forbidden seven-cycle. Thus the replacement is minimal and has size k0+1, a contradiction.

(c) In fact all A_v are empty. If not, choose a pair with minimum positive k=|A_v|, so k>=2 by (b). Enumerate A_v={p_1,...,p_k} and choose z_i in Z adjacent to p_i for i=2,...,k. Replace v by p_1,z_2,...,z_k. The z_i are distinct and no z_i meets a different p_j, by no four-cycles. This is independent and ve-dominates: the only possibly newly undominated vertices belong to E_v minus A_v, which is independent and has no edge to Z. The edges vp_1 and p_i z_i are private for the inserted vertices. For a different d, if E_d is singleton and its member is hit by the inserted set, (a) shows that the hit is by p_1. The swap in (a) would reduce A_v by exactly p_1, contradicting the choice of k. If |E_d|>=2 and every member is hit, each inserted vertex hits at most one member. A hit from p_1 and one from z_i at different members of E_d give a seven-cycle via v,p_i,z_i,d. Thus every member must be hit by a z_i, yielding A_d=E_d and 2<=|A_d|<=k-1, also impossible. All retained vertices consequently have private edges. The new minimal set has size k0+k-1>k0, a contradiction.

(d) For S in M, if z in Z, choose q adjacent to z using the positive minimum degree. Then q is not in S or Z and has a neighbor in S. By (c), U=N(q) intersect S has at least two members. Replace U by q. Every formerly dominated vertex that becomes undominated is a private neighbor of some d in U: two distinct d,e in U cannot have a common neighbor other than q, by no four-cycles. The set Z together with these private neighbors is independent, by (c), triangle-freeness within one E_d, and the absence of the five-cycle d-p-p'-e-q-d for p in E_d and p' in E_e. The replacement is independent, ve-dominates, and has fewer than k0 members, impossible. Hence S dominates.

Finally if S is any independent dominating set of size k0 and some q outside S has at least two neighbors U in S, replace U by q. Exactly as in (d), the possibly undominated vertices are among private neighbors of members of U, forming an independent set (no three-, four-, or five-cycles), with no pre-existing undominated vertices. This yields an independent ve-dominating set smaller than k0. Thus S is efficient, proving both statements.

Fix such an efficient D, with |D|=k0. For d in D write B_d=N(d) for its open-neighborhood block; these partition V(G) minus D. Distinct centers have distance at least three, and each block is independent. Between any two blocks there is at most one edge: two edges would yield a four-cycle if they share an endpoint, or a six-cycle otherwise. Each leaf in a block has a neighbor in another block, by minimum degree at least two. Every center has at least two leaves.

For every efficient dominating set S we have sum_{v in S}(deg(v)+1)=|V(G)|; in particular this equality applies whenever an independent dominating set has k0 members.

## 2. A four-for-three exchange with exact redundancy count

Fix distinct leaves a,b of B_d and neighbors x in B_e of a, y in B_f of b. The centers d,e,f are distinct because there is at most one inter-block edge. If there is an edge between B_e and B_f, call it pq, with p in B_e, q in B_f. Necessarily p!=x and q!=y: if p=x or q=y then the paths through the three centers close to a cycle of length at most seven. More explicitly, the closed route d-a-x-e-p-q-f-y-b-d has length nine when both are distinct, and one omits the corresponding two-edge subpath through e or f for each equality.

Suppose we can choose z in B_e minus {x}, w in B_f minus {y} with zw not an edge, so that any B_e--B_f edge has at least one endpoint adjacent to or equal to z or w. In particular, if pq exists and |B_f|>=3 we may take z=p and any w in B_f minus {y,q}; if pq does not exist all such choices work.

Put L={a,b,z,w} and S=(D minus {d,e,f}) union L. Then S is independent. All edges touching a retained closed-neighborhood block remain ve-dominated; among the three removed blocks, every internal center-leaf edge is covered by its selected leaf or by the center being dominated, and every inter-block edge is covered by a,b or the chosen z,w. Thus S ve-dominates.

The edges ax, by, ez, fw are private for a,b,z,w, respectively. For ax, the only selected vertex in N[a] union N[x] is a: centers d,e have been removed, there is just the edge ax between these blocks, and if there is an e--f edge it avoids x. The proof for by is symmetric. For ez (resp. fw) use the unique selected leaf in B_e (resp. B_f) and independence.

Call a retained center h blocked if every leaf of B_h has a neighbor in L. Delete all blocked centers at once. Each of their leaves remains dominated, so no edge loses ve-domination: all edges previously ve-dominated by a removed center have an endpoint in its closed neighborhood; center-leaf edges still have dominated leaf endpoints, and edges from leaves to elsewhere remain covered. All other retained centers have a private center-leaf edge (choose an unhit leaf), and the four private edges above persist. The resulting set is therefore minimal, of size k0+1 minus the number of blocked centers. **Exactly one retained center must be blocked.**

For any retained h, the pair a,z cannot both meet B_h: the length-three path a-x-e-z together with the route through their neighbors in B_h forms a cycle of length five or seven. Similarly b,w cannot both meet B_h. Each of a,b,z,w can meet at most one leaf in B_h, and a,b cannot both meet it, since between B_d and B_h there is at most one edge. Thus at most two leaves of B_h can be hit, since three would require a member of {a,b} as well as both z,w and hence a forbidden pair. Every blocked center has degree exactly two. This also proves the source's Lemma 3.8: if every center had degree at least three, choose d,a,b,e,f as above; the required choices are possible since |B_f|>=3, and no blocked center can exist. Consequently some d in D has degree two.

In the special case z=p with pq the inter-block edge and w in B_f minus {y,q}, the pair z,w cannot both meet B_h either: the length-three path z-q-f-w gives a forbidden five- or seven-cycle by the same reasoning. Therefore in this case the sole blocked center h has two distinct leaves, hit by one of the pairs (a,w) or (b,z). There are no other possibilities. This is the exact redundancy statement used below; it does not exclude eight-cycles.

## 3. Nine-cycles with two degree-two centers

**Lemma.** If G contains a nine-cycle d-a-x-e-p-q-f-y-b-d with d,e,f in D and deg(d)=deg(e)=2, then G is C_9.

First suppose deg(f)=2 as well. The three closed-neighborhood blocks of d,e,f consist of precisely the nine displayed vertices. Replace the three centers by {a,p,y}, and independently by {x,q,b}. The new sets are independent and dominate those nine vertices, and all other blocks stay covered by their original centers. The independence on the nine-cycle follows from girth at least eight: any chord of a nine-cycle creates a cycle of length at most five. No retained center meets the selected leaves. Each replacement is therefore an independent dominating set of size k0 and hence efficient. Comparing the degree sums with the original D, each of the triples has degree sum 6. The minimum degree condition implies every one of the nine vertices has degree two. Connectivity gives G=C_9.

Assume now G is not C_9. Let k=deg(f)>=3 and let t be any leaf of B_f minus {q,y}. Use Section 2 with z=p,w=t. There is exactly one blocked center h_t, of degree two. If the hit pair is (b,p), let its leaves be u,v with b-u,p-v edges. Then
[
 b-d-a-x-e-p-v-h_t-u-b
]
is a nine-cycle whose three centers d,e,h_t all have degree two. By the preceding paragraph G=C_9, a contradiction. Consequently the hit pair is (a,t). Write B_{h_t}={u_t,v_t} with a-u_t and t-v_t edges. Set h_q=e, u_q=x, v_q=p. The centers h_t for t in B_f minus {y} are distinct: each uses a different inter-block edge from B_f, and there is at most one such edge per pair of blocks. They are also distinct from d and f.

Now replace in D the centers d,f and all k-1 centers h_t (t!=y) by the leaves a,y and all v_t. Call this new set D'. It has size k0. It is independent: a-y is excluded by the sole d--f inter-block edge b-y; a-v_t and y-v_t are excluded by the sole inter-block edges a-u_t and t-v_t, respectively. An edge v_s v_t for s!=t would make a seven-cycle by the path v_s-h_s-u_s-a-u_t-h_t-v_t, which has length six and distinct vertices. No retained center meets any of the new leaves. It dominates the removed blocks: in the d block a dominates d, and b is adjacent to y; in the f block y dominates f and every other leaf t is adjacent to v_t; and in each h_t block v_t dominates h_t and u_t is adjacent to a. Other blocks are untouched. Therefore D' is efficient.

The degree sum of the removed centers is 2+k+2(k-1)=3k. The degree of a is at least k, because of d and its k-1 distinct neighbors u_t; each of the k vertices y and v_t has degree at least two. Comparing degree sums yields equality throughout:
[
 deg(a)=k,qquad deg(y)=2,qquad deg(v_t)=2quad(t\ne y).
]
In particular, for **any** nine-cycle with two degree-two centers followed by a third of degree at least three, in the labeling d-a-x-e-p-q-f-y-b-d we conclude that the leaf y of f has degree two.

For any t in B_f minus {y}, use the nine-cycle
[
 h_t-u_t-a-d-b-y-f-t-v_t-h_t .
]
Its first two centers h_t,d have degree two, and the third is f of degree k. Applying the just-proved implication with t in the position of y gives deg(t)=2. This applies also to t=q.

Finally use the original cycle in the order
[
 e-x-a-d-b-y-f-q-p-e .
]
The two degree-two centers are now e,d. For any t in B_f minus {y,q} (nonempty), the blocked-center conclusion in this labeling produces a degree-two center h'_t, with leaves u'_t,v'_t and edges x-u'_t,t-v'_t. Since t has degree two and already meets f and v_t, it follows that v'_t=v_t. The unique D-neighbor of this leaf is h_t, so h'_t=h_t and its other leaf u'_t=u_t. But x-u_t, a-x, a-u_t form a triangle. This contradiction proves the lemma.

## 4. Completion

Assume G is not C_9. By Section 2 choose a degree-two center d in D, with B_d={a,b}. Choose any neighbors x in B_e of a and y in B_f of b, which exist by minimum degree; e,f are distinct from each other and d. We claim B_e and B_f are joined by an edge. Otherwise replace e,f in D by x,y (independence uses the absence of an e--f edge). This set ve-dominates because all internal edges of those two blocks have their centers dominated by x,y, and all inter-block edges touch a retained block. In addition d is redundant: both a,b remain dominated by x,y, respectively. Removing d leaves an independent ve-dominating set of size k0-1, impossible. Thus there is an edge pq joining B_e to B_f, necessarily p!=x,q!=y as in Section 2, so d-a-x-e-p-q-f-y-b-d is a nine-cycle.

The lemma in Section 3, with either cyclic order, excludes a degree-two e or f; hence both have degree at least three. Choose any t in B_f minus {y,q} and apply the exchange of Section 2 with z=p,w=t. The unique blocked center h has degree two, with two distinct leaves u,v hit either by (a,t) or by (b,p).

* If a-u and t-v are edges, then a-d-b-y-f-t-v-h-u-a is a nine-cycle with centers d,f,h, two of degree two.
* If b-u and p-v are edges, then b-d-a-x-e-p-v-h-u-b is a nine-cycle with centers d,e,h, two of degree two.

In both cases the two-degree-two-center lemma implies G=C_9, contrary to our assumption. This completes the proof that G=C_9.

For completeness, C_9 is well-ve-covered: a selected vertex ve-dominates at most four edges, so at least three are required. An independent set has size at most four. If four independent vertices are selected their cyclic gaps are 2,2,2,3 in some order; deleting a vertex between two gaps of length two leaves all gaps at most four, which is equivalent to ve-domination on the cycle. Thus no independent ve-dominating set of size four is minimal. The set of every third vertex has size three and ve-dominates.

**Therefore there is no connected well-ve-covered graph with minimum degree at least two and girth exactly eight.** This is Conjecture 5.5, and in fact we obtain the full classification for girth at least eight without using the prior girth-nine characterization or its matching transversal lemma. QED.

## 5. Verification and provenance status

- Candidate, not internally verified: request two independent mathematical reviews per repository rules. In particular scrutinize the exact simultaneous blocked-center deletion, the girth-eight extension in Section 3, and the final invocation of that lemma.
- Source: Yasemin Büyükçolak and Kirsti Kuenzel, *Girth Bounds for Well-ve-Covered Graphs*, arXiv:2612.08962v1 [math.CO], 5 Dec 2026, Conjectures 5.5/5.6 and Sections 3–4. Source identification and lemma statements/proofs were obtained from the arXiv abstract and search-indexed page text (pages 6–10 and 15–20); direct PDF retrieval was unavailable in the invocation. This source is dated ten days before the proof. Limited search found no later resolution; independent literature clearance is pending.
- No computation is needed for the theorem. The elementary efficient-domination reduction is a reproof of the source's prior results, not claimed novel. The novelty claim concerns Sections 2–4 where eight-cycles are permitted and the final contradiction is new. No result count should change until required reviews and priority clearance are present.
