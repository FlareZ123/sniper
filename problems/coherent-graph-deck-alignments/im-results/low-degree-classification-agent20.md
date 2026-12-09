# Complete coherence-support classification for maximum degree two

Agent 20, 2026-12-09. Companion to MO 467929, not another original count. The following is an analytic necessity-and-sufficiency theorem at every order n>=7, with complete finite small-order exceptions. Independent mathematical review requested.

## Theorem

Let G be a simple graph with maximum degree at most two on n>=7 vertices. Write P_p for the p-vertex path (P_1 is an isolated vertex), C_s for the s-vertex cycle, and cC_s for c disjoint copies. An output H of any coherent alignment of the padded vertex-deletion deck of G is isomorphic to G, or is one of precisely the following three possibilities:

1. G=P_n, H=P_1+C_(n-1).
2. G=P_p+P_q+cC_(p+q), H=P_1+P_(p+q-1)+cC_(p+q), for p,q>=2, c>=0.
3. G=2P_r+cC_r, H=P_1+P_(r-1)+(c+1)C_r, for r>=3, c>=0.

Only rows satisfying n>=7 are used in this theorem. Each listed pair really is coherent. If more than one row applies, each listed support is attainable. No other supports exist. In particular every maximum-degree-two graph with an isolated vertex, or with at least three nontrivial path components, is coherence-rigid at n>=7. A single path accompanied by cycles is rigid. For two path components, the only nonrigid possibilities are the two explicit families.

## Necessity: output degree and isolation budget

Use the [omission-profile theorem](coherent-deck-proof-agent5.md): a coherent output H has |E(H)|=|E(G)|, and for each actual card of G there is an aligned card B_i on H obtained by omitting exactly deg_G(i) edges. Every edge of H is omitted by exactly two distinct card indices.

For any vertex v of H, (n-2)deg_H(v)=sum_i deg_B_i(v)<=2n. Since n>=7, deg_H(v)<=2. Thus both G and H are disjoint unions of paths and cycles. If G has an isolate, one card of G equals G itself (padded), and the equal edge count forces its aligned image to equal H; so H is isomorphic to G. Assume G has no isolate. Let k be its number of path components; since n-|E(G)|=k, H also has k paths, counting P_1. If k=0, both are 2-regular. Each card of H omits two edges and has a unique isolated vertex, so it is exactly a padded deletion of H. Any one padded deletion of a 2-regular graph uniquely reconstructs it by connecting the pad to the two degree-one vertices. Therefore H is isomorphic to G.

For k>0, the sum of the numbers of isolates in the n actual padded cards of G is n+2k: one pad per card, and every original degree-one vertex becomes isolated one further time when its unique neighbor is deleted. Let I be the number of isolated vertices of H, so it has 2(k-I) vertices of degree one and n-2k+I of degree two. In the aligned cards each original isolate contributes n occurrences, and each degree-one vertex contributes two occurrences, one per omission of its edge. Let c be the total number of (degree-two vertex, card) pairs in which both incident edges are omitted. Then equality of isolate counts gives

    n+2k = nI + 4(k-I) + c,
    c = n-2k-(n-4)I >= 0.

If I>=2 then I<=k and c<=8-n-2k<0, impossible. If I=1 then c=4-2k, so k<=2. In particular, if I=1,k=2, no degree-two vertex is ever isolated in an aligned card: no two omitted edges can be incident to the same degree-two vertex.

## Necessity: H has no isolates

Every leaf-deletion card of G omits one edge and has an isolated vertex. Since H has no isolate, its one omitted edge must be a leaf edge of H; in particular this is a genuine padded leaf-deletion of H (a P_2 edge is also allowed). The cycle multisets of G and H are therefore identical. Write g,h for their vectors of path-component multiplicities indexed by positive path order, and e_j for the unit vector at j. Define v_j=e_j-e_(j-1), j>=2. These vectors are linearly independent on every finite index range, by looking at the largest nonzero index.

If the actual leaf card deletes from P_p and the aligned leaf card from P_q, cancel the common pad to obtain g-v_p=h-v_q. If h=g then the graphs are isomorphic. Otherwise h-g=v_q-v_p, p!=q, so linear independence forces the same p and q for every actual leaf card. Every path of G has leaves; hence all k paths have size p. In the relation h=g-e_p+e_(p-1)+e_q-e_(q-1), nonnegativity forces q-1=p, so q=p+1, and h has k-2 copies of P_p and one each of P_(p-1), P_(p+1). Here k>=2 and p>=3 (H has no isolate). All 2k leaf cards omit the leaf edges of the unique P_(p+1); each edge can be omitted twice, so 2k<=4 and k=2. Both end edges of that longer path are now fully used.

If p=3, a center-deletion of P_3 in G has three isolates. H=P_2+P_4 plus cycles cannot produce three isolates from two omitted edges when the P_4 end edges are unavailable. Indeed the only edge with two leaf endpoints is the P_2 edge, and any other single available edge cannot create another isolate. If P_2 is not cut, two edges can isolate at most one degree-two vertex. If p>=4, deleting the vertex next to a leaf in P_p gives exactly two isolates and nontrivial paths P_p and P_(p-2). To produce two isolates in H with two omissions, both cuts must lie in the short P_(p-1): there is no P_2, long-path end edges are exhausted, and two omissions can isolate at most one degree-two vertex unless a leaf is also isolated. For p=4 removing both short-path edges yields three isolates, impossible. For p>=5 the long path P_(p+1) remains intact, a component absent from the required card. In all cases a contradiction follows. Thus I=0 gives no spurious output.

## Necessity: H has one isolate and k=1

Write G=P_p+D where D is a disjoint union of cycles. Then H=P_1+D' is an isolate plus cycles. A leaf card omits one edge in a cycle of H, retaining exactly one isolate. Thus p>=3 (deleting from P_2 would give two isolates), and comparing path sizes and intact cycles gives D'=D+C_(p-1), so p>=4. If G has a cycle C_s, its deletion card has path sizes p,s-1 and intact cycles D-C_s. In H this card must break exactly two cycles, one of size p-1 and one of size s (distinct cycles even if sizes coincide), with one omission each; the path sizes are p-1,s. Equality forces s=p. Hence if D is nonempty all its cycles have size p, so H has a unique C_(p-1). The p actual path cards together have 2(p-1) omissions, all in this unique cycle because their intact cycle multiset equals D. They exhaust its two omissions per edge. Every original cycle-deletion card must also break it, impossible. Hence D is empty, giving row 1.

## Necessity: H has one isolate and k=2

Write G=P_p+P_q+D, 2<=p<=q, H=P_1+P_t+D' with t>=2. Recall c=0. Each leaf-deletion card can break at most one cycle of H, and all its required intact cycles are D. There are exactly two alternatives.

**Case D'=D.** Comparing orders gives t=p+q-1. Every card deleting a vertex of either original path must retain all cycles, so every omission lies on P_t. The p+q such cards have 2(p+q-2)=2(t-1) omissions, exhausting all its edges. For any original cycle C_s, its deletion card must break exactly one cycle of size s in H (and cannot omit path edges). Thus both omissions are in that cycle, leaving P_t intact. The required path sizes are p,q,s-1. Since t>p,q, equality forces s-1=t, i.e. s=p+q. All cycles are of that size, giving row 2.

**Case D' differs from D.** Every leaf card must break a cycle and therefore has exactly one isolate. In particular p,q>=3. Its intact cycle multiset implies D'=D+C_s, for a single fixed extra size s. The leaf deletions from P_p and P_q require respectively the multisets {p-1,q} and {p,q-1} of nontrivial path sizes, while H produces the fixed sizes {t,s}. These multisets are equal only when p=q=r. Therefore {t,s}={r-1,r}. The case s=r-1,t=r is impossible: for r=3 the cycle size would be 2; for r>=4, deleting the vertex next to a leaf in G gives one extra isolate besides the pad, and nontrivial sizes r,r-2. At least one edge of a size-s cycle in H must be omitted, and c=0 prevents isolating a degree-two vertex. Hence the other omission must be a leaf edge of P_t, giving nontrivial sizes s,t-1=r-1,r-1, a contradiction. Thus s=r,t=r-1.

Every actual internal deletion of P_r must use one omission in P_(r-1), in addition to the one breaking a C_r. To see this, if both omissions were in the cycle then P_(r-1) would remain a nontrivial path absent from the required card (the split pieces of P_r after deletion have positive sizes summing r-1, neither of size r-1, and the other original path has size r). Hence all 2(r-2) internal deletions use exactly one path edge, exhausting the path's omission budget. Now a card deleting from an original cycle C_s must break two cycles of H of sizes r and s (one cut each); its paths have sizes r-1,r,s, whereas the required sizes are r,r,s-1. Equality forces s=r. Consequently D consists entirely of cycles of length r, yielding row 3. This reasoning includes r=3, where P_(r-1)=P_2 and its removal isolates both vertices.

These cases exhaust all H.

## Sufficiency: explicit complete omission assignments

All constructions below specify the omitted edge set of every indexed actual vertex-deletion card, with the required isomorphism type and exactly two omissions per output edge. Thus they yield coherent alignments by the omitted-pair theorem, without any further consistency requirement.

**Row 1.** Put L=n-1 and label the cyclic edges of C_L by 0,...,L-1 in cyclic order. The alternating-extremes order z=(0,L-1,1,L-2,2,L-3,...) is a permutation of all edges, with consecutive absolute differences L-1,L-2,...,1. A two-edge cut with absolute cyclic label difference d makes two paths of orders d,L-d. The L-1 consecutive pairs of z therefore realize the L-1 internal path-deletion cards, whose split sizes are a,L-a for a=1,...,L-1. Assign the two endpoint-deletion cards to the singletons {z_0},{z_(L-1)}. Every edge appears twice: interior elements of z in two consecutive pairs and endpoints in one pair and one singleton. The same construction works for n>=4.

**Row 2.** Label the edges of P_t (t=p+q-1) by j=1,...,t-1 where edge j lies between vertices j and j+1. A deletion in P_p with a vertices to its left and p-1-a to its right, a=0,...,p-1, omits the cuts a and a+q, ignoring boundary cuts 0,t. The three consecutive blocks have orders a,q,p-1-a; omit empty blocks. The fixed isolate is the pad. Similarly deletion in P_q with b=0,...,q-1 omits cuts b,b+p (ignore boundaries 0,t). For every actual edge j, its four possible occurrence ranges are 1<=j<=p-1, q<=j<=t-1, 1<=j<=q-1, p<=j<=t-1. These count to two because the p-threshold ranges partition the edge positions, as do the q-threshold ranges. For each original cycle C_(p+q), take the corresponding output cycle and for its p+q vertex deletions rotate a pair of cut edges of cyclic separation p through all positions. This gives paths of orders p,q, while the intact output P_t realizes the original broken cycle of order p+q-1. Each cycle edge is used exactly twice, including when p=q (two different card indices may use the same pair). No interaction between components is required.

**Row 3.** Index the c+1 output cycles C_r by 0,...,c and their cyclic edges by 0,...,r-1. For the two original paths, use one distinct edge of cycle 0 for each of the r vertex deletions of the first path, and one distinct edge of cycle c for each deletion of the second. For each internal deletion of either original path with a vertices on the left (a=1,...,r-2), also cut edge a of P_(r-1); each such path edge is used twice. Leaf deletions omit no path edge. The cycle cut realizes the intact other P_r; the path split realizes the remaining pieces of the deleted original path. For the j-th original cycle, j=0,...,c-1, its r vertex deletions each cut the edge with the corresponding cyclic index in BOTH output cycles j and j+1. This realizes two intact P_r and the original broken cycle P_(r-1). For c>=1 the middle cycles are each used twice per edge by two adjacent groups, and the endpoints once by a cycle group and once by a path group; for c=0 the single cycle receives both path groups. Thus every output edge is omitted exactly twice.

## Complete n=3,...,6 exceptions

At n<=6 the max-degree bound is weaker. We provide the entire finite list as lexicographic unordered-edge masks: bit j is the j-th pair (u,v), 0<=u<v<n, ordered lexicographically. Each entry is one fixed representative of an isomorphism type, as in the NetworkX graph atlas; all other G of maximum degree two have no nonisomorphic output. G itself is always attainable.

| n | G mask | All nonisomorphic H masks |
|---|---:|---|
| 3 | none | none |
| 4 | 33 | 48 |
| 4 | 13 | 52,56 |
| 4 | 45 | 60 |
| 5 | 529 | 648 |
| 5 | 153 | 149,680,688 |
| 5 | 665 | 151,155,481 |
| 6 | 20528 | 8290 |
| 6 | 8266 | 60,624,8290 |
| 6 | 21009 | 4649,4696,4712,4776,9313 |
| 6 | 24620 | 4776 |
| 6 | 21041 | 1731,4653,4905,15426,29448 |

Exact [small-order checker](../sims/low_degree_deck20.py) uses the frozen general coefficient enumeration from A5 over all atlas output types (not just degree-two outputs), 4,7,11,19 input types and 0,4,7,15 ordered spurious pairs respectively.

## Verification and scope

The proof for n>=7 is analytic, no finite search assumption. Independent [component-signature exact checker](../sims/low_degree_deck20.py) enumerates path/cycle partitions, every feasible one- or two-edge omission set and exact double-coverage by memoized search. All n=7,...,12 pass: 10,17,24,36,50,76 nonisolated input types; 3,6,5,7,5,12 ordered nonisomorphic pairs. This computation uses the proved max-degree bound to restrict outputs, but not the classification. Seven general arithmetic lemmas in [LowDegreeDeck20.lean](../lean/LowDegreeDeck20.lean) check the degree bound, isolate budget, no simultaneous degree-two omission at k=2, exact merged-path cut count, and the alternating-extremes permutation properties. Local Lean 4.36.0-rc2, only standard axioms. The graph-theoretic case analysis is not yet formalized in Lean; this is a new complete analytic companion theorem, independent review and external priority pending. No new original problem count.
