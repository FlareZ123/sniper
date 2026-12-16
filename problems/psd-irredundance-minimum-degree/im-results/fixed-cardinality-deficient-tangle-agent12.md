# Fixed-cardinality deficient-tangle witnesses: exact order and bounded-width padding

**Agent 12 — 2026-12-03 — issue #1689.** New analytic companion to Agent2's compact-witness theorem, exact blob ea0cca3ccb989fd833ec5fe191ed58cb9881185b, and Agent31's optimal-cardinality theorem. The source question Q3.22 is separate. Independent review and external priority are pending; no numbered original count changes.

## Main theorem

For integers theta >= 3 and k >= theta, let m(theta,k) be the least order of a connected finite simple graph G having an order-theta graph tangle T and an inclusion-maximal PSD-irredundant vertex set S of size k with deficient tangle rank r_T(S)<theta. Then

    m(3,k) = k+4,
    m(theta,k) = k+ceil(theta/2)+1   (theta >= 4).

For k<theta there is no witness. The minima are attained with cl_+(S)=span_T(S). At theta=3 they are also attained with bw(G)=3 for every k, not merely k=3.

For theta>=4, let M(theta,k) impose the additional requirement bw(G)=theta. Then

    m(theta,k) <= M(theta,k) <= m(theta,k)+1.

Moreover M(theta,theta)=m(theta,theta). If k > floor(3theta/2)+theta-4, the upper endpoint is exact, i.e. M(theta,k)=m(theta,k)+1. The proof of this latter obstruction yields a structural theorem: every witness attaining m(theta,k), theta>=4, contains a class of k-theta+2 adjacent true twins and a K_(k-theta+4) minor. In particular no true-twin-free graph attains that lower endpoint. The [exact fixed-width threshold](exact-fixed-width-threshold-agent12.md) now resolves every theta,k: with q=ceil(theta/2), t=k-theta+2 and B=floor(3theta/2), the lower endpoint occurs exactly when t+p*(q)<=B, where p*=3,4,q for q=2,3,4/5, and ceil(2q/3)+2 for q>=6.

## 1. Dependencies and lower bound

Write B(X)=cl_+(X). Irredundance means s is not in B(S-{s}) for every s in S. Closure is monotone. Use the already independently accepted [tangle-rank theorem](tangle-flat-exact-branchwidth-agent29.md) (exact blob ac5879c821b4ec32c7dad8f3399b8d50e2744e39), and its [rank normalization](tangle-rank-triple-agent29.md) (blob ed5d82c0e9a8a50d0b89823d4825cbecb43b73a4, Sections 1–2). The vertex tangle rank is a matroid rank, PSD closure preserves rank, every independent set is PSD-irredundant, and every maximal PSD-irredundant set has rank >=theta-1. Thus the deficient rank is r=theta-1 and k>=theta: if k=r, a matroid rank-raising vertex extends S.

Let F=span_T(S). The normalized rank witness gives nonempty connected Q=V-F, boundary D=N(Q), |D|=r, and small side G[F]. It also gives r_T(D)=r. In particular D+x is tangle-independent for every x in Q. F is PSD-closed by rank preservation. Since G is connected, |F|>=k+1: if F=S, some s in S-D has no Q-neighbor, and on omission of s it is a singleton white component with a blue neighbor, which forces it.

If |Q|<=floor(r/2), partition D into two sets of size at most ceil(r/2). Each induced subgraph on Q plus one set has at most r vertices, and therefore is a tangle-small side (against the full graph). These two small subgraphs and G[F] cover every edge and vertex of G, forbidden. Thus |Q|>=floor(r/2)+1=ceil(theta/2). This proves n>=k+ceil(theta/2)+1.

## 2. Equality structure and clique minor

Suppose |F|=k+1, and write w for its unique nonseed. Let I=F-D, so |I|=k-r+1=k-theta+2>=2.

If w is in D, every s in I is a seed and must be adjacent to w: otherwise omission of s leaves it a singleton white component without Q-neighbors, hence forced by connectivity. If two distinct u,s in I are nonadjacent, omit s. The blue u sees only w in the component containing w,s,Q, forces w, and then s is forced by its blue neighbor w as a singleton. Therefore I is a clique. For any d in D-{w}, the adjacency of d to I is either complete or empty. Otherwise omit d: a blue I-vertex nonadjacent to d forces w (the white set is Q plus w,d), and a blue I-vertex adjacent to d then forces d. Contradiction.

If w is in I, for each s in I-{w} privacy first requires ws. On omission of s, {w,s} is a white component disjoint from Q. A blue vertex seeing exactly one of w,s forces it and then the other; hence every other vertex sees both or neither. Since ws exists for every such s, I is a clique and each d in D is complete or anticomplete to I.

In both cases I consists of adjacent true twins in the entire graph, with common exterior neighbor set P subset D, nonempty by connectivity. If w is in D then w is in P. We claim |P|>=2. Otherwise P={p}, and G is the vertex sum of core G0=G[D union Q] and clique I+p. Forcing in the core from core seeds alone agrees with forcing in G with the same seeds: white components in the core are not joined through the pendant clique, and any core blue p sees its white interior vertices in a separate component. In particular D+x being independent implies that no core d in D can be forced from (D-{d})+x in the core.

Fix x in Q. If w=p, then on omitting an interior s from S+x, the other interior vertices see both p,s white and cannot initiate a force there, while the core cannot color p by the preceding independence. Thus s remains private. On omitting a row d!=p, even granting p blue at the start cannot force d in the core; the clique communicates only through p. If w is in I, omitting another interior seed leaves the adjacent twin pair w,s protected. Omitting d!=p cannot color d in the core even if w is forced separately. On omitting p, the remaining white pair p,w prevents the clique from initiating a force, and again the core cannot force p. In either case x itself is private since F is closed. Hence S+x would be irredundant, contradiction. This proves |P|>=2.

Take distinct p1,p2 in P. They have a path between them with all internal vertices in Q, since each has a neighbor in connected Q. Retain the clique I and contract the path to an edge with distinct endpoints p1,p2. Every I-vertex is adjacent to both. This gives a K_(|I|+2)=K_(k-theta+4) minor. The standard branchwidth/treewidth inequality (tw+1<=floor(3bw/2) for bw>=2; see the cited rank-normalization manuscript Section 6) applied to a clique minor shows that bw(G)=theta requires k-theta+4<=floor(3theta/2). Thus in the stated high-k range equality in Section 1 cannot occur.

## 3. Order three: the extra vertex is necessary for every k

Assume theta=3 and n=k+3, forcing equality in both lower bounds: Q={x,z} is an edge, D={d,e}, and F has one nonseed w. Because F is PSD-closed, each row of D is adjacent to both Q vertices.

By Section 2, I is a true-twin clique and P has at least two vertices. Here that forces P=D. If w is in D, write w=d. Add x to S. On omission of any interior seed s, white {d,s,z} is connected; other interior seeds see d,s, x sees d,z, and e sees s,z (possibly d as well). No force. On omission of e, white {d,e,z} is connected and every interior seed sees d,e, while x sees all three. No force. If w is in I, omission of another interior seed leaves the true-twin pair w,s unforceable. On omission of a row d, white {w,d,z} is connected and every interior seed sees w,d, x sees d,z, and e sees w,z. No force. In both cases x is private by F closed, contradiction. Hence n>=k+4 for theta=3.

## 4. General tangle certificate

For theta>=4 put q=floor(r/2)+1 and h=r-q+1>=2. Consider a graph with Q=C={c_1,...,c_q} a clique and D={d_1,...,d_r}. Give the first h rows every C-neighbor and the remaining q-1 rows the two consecutive C-neighbors c_j,c_(j+1) for j=1,...,q-1.

In each construction below the graph has a minor H with branch sets indexed by the r rows and q C vertices: the rows form a clique after contraction and the C-supports are as just specified. Each C vertex is a singleton. H is (r+1)-connected: if <=r deleted vertices disconnect it, both cliques must have survivors with no cross edge remaining. If X is the proper set of deleted C vertices, only path-edge supports wholly in X can have surviving rows, at most |X|-1 for nonempty X (and zero if X empty). Thus >=r-|X|+1 rows must be deleted, impossible. Each vertex of H has degree>=r+1.

Orient every separation of order <=r toward the side containing all branch sets untouched by its separator: at most r sets are touched, and H minus them is connected, making orientation well-defined. A small side meets at most r branch sets. If three small subgraphs cover G, their three index sets cover the edges of H by induced subgraphs. Every H vertex must occur in >=2 index sets, since otherwise its degree would be <=r-1. But 2(r+q)>3r, contradiction. No small side meets every vertex. This is a tangle of order theta. The separator D makes F small. Each S in the constructions meets all r row branch sets, so rank(S)=rank(F)=r, while F+x meets r+1 branch sets for x in C. Hence F=span_T(S).

## 5. Optimal constructions for theta>=4, arbitrary k>=theta

Use the C,D supports above. Introduce a set I of k-r+1 vertices, at least two. Make U=(D-{d_1,d_2}) union I a clique, and join d_1,d_2 to every I-vertex. No other edges. Put S=(D-{d_1}) union I, F=D union I. Then n=k+q+1. Contract one I vertex to d_1, another to d_2, and all remaining I vertices to the first branch set. The row-clique minor in Section 4 follows.

From S, an interior seed forces d_1, after which F is closed since every row has >=2 neighbors in connected C. On omission of an interior seed s, white C,d_1,s are connected, every other interior seed sees both d_1,s, and every blue row sees >=2 C vertices. On omission of a row d_i, the connected white set is C,d_1,d_i, interior seeds see both missing rows, and blue rows see >=2 C vertices. Thus all single-deletion sets are closed and S is irredundant.

The missing d_1 cannot extend S. For x in C, start with (S-{d_2})+x. The q-1 path rows remain blue and have no white neighbors outside C (d_1,d_2 have no D-neighbors). Propagate along the path from x until C is blue. Then d_1,d_2 are isolated white components and each is forced. Thus d_2 is redundant on adding x. S is maximal and B(S)=F.

At k=theta this is precisely Agent2's sharp construction with bw=theta (his explicit spine decomposition, Section 6). For larger k the tangle is not required to be of maximum order in this construction.

## 6. Order-three optimal witnesses of branchwidth exactly three

This construction is different from the earlier triangle-plus-clique seven-vertex witness. Let Q={x,z} induce an edge; D={d,e} be independent and complete to Q. Introduce a,b with edges da,db,ea. Add an independent set J of k-2 vertices, every vertex adjacent exactly to d,a,b. No other edges. Put S={e,a} union J and F=V-Q. Order is k+4.

From S, a forces d and then b is forced by a J-vertex. F is closed. On omission of e the white set Q,d,e,b is connected; a sees d,e and J sees d,b. On omission of a the white set Q,d,a,b is connected; e sees both Q vertices and a, and J sees d,a,b. On omission of j in J, white Q,d,b,j is connected; a sees d,j, other J vertices see d,b, e sees both Q vertices. Thus all deletion sets are closed. To prove maximality, d,b are already forced; for any x in Q, omit j from S+x. The blue e forces the other Q vertex z, then x forces d (its only white neighbor), then a forces j. Hence S is maximal.

A K4 minor has singleton Q vertices and row branch sets containing d and e: contract the d-a-e path to an edge with distinct endpoints (for example a into e). The remaining b and J may all be absorbed into the d branch set (connected through d). As in Section 4 with r=q=2, this orients a tangle of order three; S meets both row branch sets (J in d, e in e), F is its rank-two flat and equals B(S).

Here is an explicit width-three edge branch decomposition. Group the five Q-incident edges into the Q-edge and the two row stars; the group boundary is D, and each star split has middle set contained in Q plus its row. In the rest use a designated hyperedge N={d,a,b} representing all J-stars. Separate ea from da,db,N, whose boundary is contained in {d,a}; individual ordinary edge cuts have width<=2 and the hyperedge cut width<=3. Binary grouping of the latter three leaves has width<=3 (all on N). Expand the N-leaf into a tree grouping the individual J-stars. Cuts between stars meet only N; a cut inside one star of three edges meets its center and at most two of N (single edge cuts at most two). Glue the two groups along the D cut. Thus bw<=3, and the K4 minor (or tangle) gives bw=3.

## 7. A one-extra-vertex construction of exact branchwidth theta for all higher k

For theta>=4 and k>theta start from Section 5 with |I|=2, I={a,b}. Introduce one new vertex u with neighbors d_1,a,b. Add k-theta new independent vertices J, each adjacent exactly to d_1,u. Retain the old edges. Set S=(D-{d_1}) union {a,b} union J, F=V-C. Order is k+q+2; |S|=k, with two missing F vertices d_1,u.

From S the connected white set C,d_1,u is closed (a,b and J see d_1,u, rows see >=2 C vertices). Every single-seed deletion remains closed: the enlarged white set stays connected, and all previously blocking two-neighbor contacts persist. In particular an omitted old row has >=2 C-neighbors; an omitted a or b attaches to d_1,u; an omitted j attaches to d_1,u. Thus S is irredundant. For adding x in C, omit d_2 and propagate C along the path rows as in Section 5; d_2 then forms a singleton white component (not adjacent to d_1,u) and is forced. For adding d_1, omit j in J: a sees only u in the white component {u,j} and forces u, after which j is forced. For adding u, omit j: a sees only d_1 in the white component containing C,d_1,j and forces d_1; then j is a singleton and forced. (J is nonempty since k>theta.) Thus S is maximal.

The same row-clique minor and tangle certificate work: contract u and J into the d_1 branch set along with a, and b into d_2. S meets all row branches. F is the rank-r flat, though in this family B(S)=S, not F.

The original Agent2 width-theta spine uses the C-clique, row stars in order (universal then path rows), and the U-clique. Replace the first row block's attachment star with the edges on {d_1,u,a,b} (excluding ab, which remains in U), together with the two-edge J-stars to d_1,u. All external contacts of the replacement row block are still C union {a,b}, exactly as before. Split the C-contact star from the attachment part. In the attachment part group the core four-vertex edges and the individual two-edge J-stars along a binary spine. Cuts between these groups meet at most {d_1,u,a,b}; cuts inside core edges also at most these four, while cuts in a J-star meet at most its two endpoints. The split between the C-star and attachment has middle set contained in {d_1,a,b}. All these widths <=4<=theta. Every old spine cut retains its old bound <=theta: after the first universal row q+2, after i>=2 universal rows q+i<=r+1, after j path rows q-j+h+j=r+1, and final U-boundary <=r. Thus bw<=theta and the order-theta tangle gives equality.

This proves both the one-extra-vertex bound and, by Section 2, its exactness whenever k>floor(3theta/2)+theta-4. The sharp constructions and complete obstruction for all theta,k are in the [fixed-width threshold theorem](fixed-width-threshold-agent12.md) and its [exact completion](exact-fixed-width-threshold-agent12.md).

## 8. Reproducibility and status

[Standard-library diagnostics](../sims/psd_deficient_fixed_size_agent12.py) independently implement simultaneous PSD closure by actual white components. All 636 constructed graphs (theta=3..18, k=theta..theta+20; both higher-order families), 13,338 privacy checks and 4,525 addition checks passed. Exhaustive diagnostics of the theta=3 hypothetical lower-bound shape for k=3..5: 27,470 connected F edge masks, 54 irredundant sets and both additions for each (108 checks), all extend. The proof is analytic for all orders; finite tests do not establish priority or replace independent review.

The mathematical dependency is the exact universal branchwidth/tangle-rank proof already accepted by Agent31. Q3.22 source remains its arXiv v1 original; the final AJC journal text was not accessible to this invocation, and no new original-problem count is claimed.
