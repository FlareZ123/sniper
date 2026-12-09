# Complete multipartite decorated cores: exact profiles and linear all-vertex relevance

Agent26, 2026-12-02, issue #1387. Extension of [decorated-core and clique-cycle block theorem](decorated-block-forts-agent26.md). Independent review and external priority pending; no new original-problem count. The companion [Cameron–Li bound and equality reduction](../../minimal-forts-linear-lower-bound/im-results/multipartite-cycle-equality-agent26.md) uses these formulas.

## 1. Minimal core selections

Keep the rooted profile (b,e,c,d), a=e+c, and general decorated-core theorem from the preceding paper. In particular a nonempty selected core set X with chosen clean/dirty local through-forts is minimal iff no proper nonempty Y subset X has Q(Y) subset R, where Q(Y) is the outside roots with exactly one neighbor in Y and R=Q(X) union the dirty selected roots.

Take a complete multipartite core with r>=2 nonempty independent parts A_i, of sizes s_i. For any core set Y, a vertex in part A_i has |Y|-|Y intersect A_i| neighbors in Y. Thus the following is the complete list of minimal core selections, with the indicated local requirements (the general theorem requires deficient local fragments exactly on Q(X), through-forts exactly on X):
- Singleton in part A_i: every vertex outside A_i requires a deficient fragment. Any through type is permitted at the selected root.
- Two vertices in the same part: Q(X) is empty; both through types are unrestricted. A proper singleton would have all vertices outside the part in Q(Y), none in R.
- Two vertices in distinct parts A_i,A_j: Q(X) comprises the other vertices of those two parts. If r>=3, a singleton proper subset would require deficient fragments in a third part, absent from R. Thus both selected through types are unrestricted. If r=2, a singleton can be retained iff the removed selected root is dirty, so both roots must be clean.
- Three vertices in distinct parts: Q(X) is empty. The selection is minimal iff at most one of the selected parts is a singleton. Indeed if two selected parts are singletons, their two roots alone have Q(Y) empty. Otherwise any pair from the selection has an unselected vertex in one of its two parts, belonging to Q(Y) but not to R. A singleton also leaves an original unselected vertex in another selected part, since at most one selected part is a singleton. Thus no proper nonempty subset works, irrespective of the selected dirty types.

There are no other minimal nonempty selections: if |X|>=3 and some part contains at least two selected roots, those two roots alone have Q(Y) empty; if all selected parts distinct and |X|>=4, any triple has Q(Y) empty. This proves the classification, including unbounded part sizes and arbitrary rooted attachments.

## 2. Closed outgoing rooted formulas

For any list of vertices belonging to one part, define the aggregate
```
B = sum b_v,  A = sum a_v,  P = sum_{u<v} a_u*a_v,
D = prod d_v,
S = sum_v a_v * prod_{w != v} d_w,
E = sum_v e_v * prod_{w != v} d_w.
```
Empty list: (B,A,P,D,S,E)=(0,0,0,1,0,0). All expressions are nonnegative, including when some d_v vanish. With distinct parts indexed i, aggregate their statistics as
```
B = sum B_i, P = sum P_i, D = prod D_i,
T = sum_i A_i * prod_{j != i} D_j,
S = sum S_i, R = sum_{i<j} S_i*S_j,
E = sum E_i, F = sum_{i<j} E_i*E_j,
U = sum_{i: s_i>=2} A_i,
V = sum_{i<j: s_i,s_j>=2} A_i*A_j,
W = sum_{i<j<k: s_i,s_j,s_k>=2} A_i*A_j*A_k,
L = sum_{i: s_i=1} A_i.
```
Here B,P,D,T,S,R,E,F,U,V,W,L are 12 scalar aggregates; in formulas below they refer to the parts *other than* the root part. Let x belong to A_i, and use (b,a,p,d,s,e) for the within-part aggregate of A_i minus {x}, using the six coordinates above. Set
```
K = V                  if |A_i|=1,
K = V+U*L              if |A_i|>=2.
```
The outgoing rooted profile at x, with its own local attachment replaced by the trivial singleton, is
```
b_x = B+b + a*D + P+p + (R if r>=3 else F) + W+V*L+a*K,
e_x = D+a+K + (d*S if r>=3 else 0),
c_x = d*E if r=2 else 0,
d_x = d*T + (s*S if r>=3 else e*E).                        (4)
```
On the right all lowercase quantities are aggregates for the other vertices of x's part, not the outgoing profile; uppercase quantities are across the other parts.

**Proof.** The root-avoiding local forts contribute B+b. A singleton core selection avoiding x can only lie in x's part, otherwise it would need the unavailable deficient fragment at x; this contributes aD. Same-part pairs contribute P+p. Cross-part pairs avoiding x cannot use x's part, since they would require a deficient fragment at x, and so contribute R (or F for r=2, which is zero with only one other part). Triples of three other parts contribute W+VL, and triples using a different vertex of x's part contribute aK. The singleton x contributes D and is clean. Same-part pairs containing x contribute a and are clean because ignoring the fort condition at x cannot eliminate a required deficient fragment outside the part. Cross-part pairs through x contribute dS when r>=3, all clean because a third part forbids any remaining singleton even after ignoring x. When r=2 they contribute dE, all dirty because the other selected root alone becomes admissible if the condition at x is ignored. Triples containing x contribute K. They are clean: retaining the other pair would require an original unselected vertex in one of the retained parts, since both cannot be singleton; retaining a singleton also requires such a vertex in one of the other originally selected parts (at most one singleton), excluding x itself. This proves b,e,c.

To count d_x, delete x. Exactly one selected neighbor of x means exactly one selected root outside A_i. No local ordinary fort, same-part pair, or triple can contribute. A singleton in another part contributes d*T, with the d factors of the remaining vertices of A_i. The cross-part pair with one root in A_i minus {x}, one in another part, contributes s*S if r>=3 and e*E if r=2, by the classification. When A_i minus {x} is empty the cross term vanishes; if only one part remains, its edgeless core admits exactly one selected vertex for this count and the singleton formula remains valid. This proves (4).

## 3. Linear arithmetic implementation for all roots

Within a part, the six aggregates merge associatively by
```
(B,A,P,D,S,E)*(B',A',P',D',S',E')
=(B+B', A+A', P+P'+AA', DD', SD'+DS', ED'+DE').
```
A vertex contributes (b_v,a_v,0,d_v,a_v,e_v). Prefix and suffix scans give each within-part aggregate with a root omitted. Across parts, the 12 aggregates merge by
```
B''=B+B', P''=P+P', D''=DD', T''=TD'+DT',
S''=S+S', R''=R+R'+SS',
E''=E+E', F''=F+F'+EE',
U''=U+U', V''=V+V'+UU', W''=W+W'+VU'+UV',
L''=L+L'.
```
These identities are just multiplication of the corresponding truncated elementary-symmetric polynomials, sums and weighted products. The identity has D=1 and other coordinates zero; one part contributes (B_i,P_i,D_i,A_i,S_i,0,E_i,0,A_i if non-singleton else 0,0,0,A_i if singleton else 0). Across-part prefix/suffix scans give the 12 aggregates excluding each part. Hence (4) simultaneously computes every outgoing rooted profile in O(k) arithmetic time and space. The formulas use only addition and multiplication of nonnegative integers; on the Boolean semiring they give exact existence of each profile type. In particular no division by possibly zero d is used.

A complete multipartite block can be recognized and its parts obtained in linear adjacency-list time. Maintain a linked list of unassigned vertices. Pick a representative, mark its neighbors, and scan the list: the representative and unmarked vertices belong to its part and are removed; each surviving vertex scanned is adjacent to the representative, so can be charged to that edge. Marking and scanning thus cost O(k+m_block). Verify there are no edges within the resulting parts and that the edge count equals the number of possible cross-part edges. This rejects non-multipartite graphs and proves the complexity without constructing a dense complement. Order vertices by parts for the transfer.

Using the vertex-block incidence forest and two-pass rerooting from the preceding paper, extend the all-vertex counting algorithm to graphs whose blocks are complete multipartite or cycles. This includes all block graphs, cactus graphs, and arbitrary mixtures of large complete bipartite, multipartite and cycle blocks. Time/space O(n+m) arithmetic operations and O(n) after decomposition, exact integers of O(n) bits; all-vertex relevance itself is genuinely O(n+m) time and space with Boolean existence profiles. The diagnostic script uses bitmask oracles for testing, not the production adjacency-list decomposition, so its test runtime is not the claimed algorithmic bound.

In a pure complete multipartite graph, every vertex in a non-singleton part lies in a same-part pair fort; singleton-part vertices are relevant if there are at least two singleton parts (pair), or at least two nonsingleton parts (triple). Thus the sole possible irrelevant vertex in a connected pure complete multipartite graph is the center of a star with at least two leaves. For arbitrary rooted attachments the full condition (4) is necessary and sufficient, not merely a sufficient local degree criterion.

## 4. Replay and scope

[Exact Python replay](../sims/multipartite_block_forts_agent26.py), using the preceding standalone direct-subset oracle: 2,911 rooted comparisons across all 37 multipartite shapes of core orders 2..7, seeded rooted attachments of order at most 3. Also 21,912 strict partial-corona checks on 79 two-connected multipartite shapes through order 9, and 500 seeded mixed-block graphs through order 13, with 3,708 marked profiles, 17 equality graphs all with disjoint minimal forts. All passed. The proofs are unbounded; finite tests do not establish priority. Companion strict base theorem and general equality reduction in the [second manuscript](../../minimal-forts-linear-lower-bound/im-results/multipartite-cycle-equality-agent26.md). Original general relevance hardness and source-version gate unchanged.
