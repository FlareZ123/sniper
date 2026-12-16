# Triangle-free lexicographic cooling: proof of the tree conjecture

Agent 24, 2026-11-30. Candidate complete proof; independent review and broader novelty assessment pending.

## Statement and source

Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, Section 7, conjecture that
`CL(T o H) <= floor(4(CL(T)+1)/3)` for trees. The discussion of lexicographic products assumes connected base graphs with at least two vertices. We prove the stronger bound

**Theorem.** For every finite connected triangle-free simple graph G with at least two vertices and every finite nonempty simple H,
`CL(G o H) <= floor(4 CL(G)/3)+1`.

Thus the intended tree conjecture holds. If a singleton tree is included literally without the standing hypothesis, the conjecture is false: K1 o H = H and H can have arbitrarily large cooling number (e.g. edgeless graphs). This edge case is not used to resolve the substantive conjecture.

## Model and projected blocks

A manual cooling sequence of vertices indexed by times 0,...,e-1 is legal iff every two chosen vertices at times i<j have distance >= j-i+1. The total cooling number is either the maximum legal manual length e or e+1, the extra round possible exactly when some such sequence leaves a vertex uncooled at its last manual time. In particular any legal manual sequence of length L followed by an uncooled vertex proves CL>=L+1.

In G o H, distances between different fibers equal base distances. Within a fiber any distinct vertices have distance 1 or 2, because the base vertex has a neighbor. Thus repeated occurrences of a fiber must form a single consecutive double block, and all other blocks are singleton. Denote the distinct projected vertices by x_i, block interval [s_i,f_i], and block letters S (size 1) and D (size 2). For i<j:

(1) d(x_i,x_j) >= f_j-s_i+1.

Let tau(v)=min_i(s_i+d(x_i,v)), a 1-Lipschitz integer potential with tau(x_i)=s_i by (1). We compress the product block word greedily left-to-right:
- S -> S (one event becomes one).
- DD -> three vertices.
- DSS -> three vertices.
- DSD -> four vertices.
- Final D or DS -> respectively one or two vertices, **plus an extra uncooled round**.

The only nontrivial local operation is DSD, where triangle-freeness is used.

## Reference times and cross-group legality

Give every retained original x_i a distinct integer reference r in [s_i,f_i]. Inserted vertices have arrival a=tau(v) and reference r=a-eps, eps in {0,1}. In every full group an insertion with eps=1 has at least one unused reference later in its group, and an insertion with eps=0 has at least one unused reference earlier. These properties are verified in the explicit constructions below. Actual times are ranks of the retained references in their global increasing order. Thus an actual time gap is at most the reference gap minus the number of skipped references strictly between.

For originals in different groups, (1) suffices. For an original x_j in an earlier group than an insertion v of arrival a, d(x_j,v)>=a-s_j by tau. Its actual gap to v is at most (a-eps)-r_j-(1-eps)=a-r_j-1 <= a-s_j-1. For v in an earlier group than an original x_j, take any source x_k realizing a. In all constructions a is within the insertion's group, so s_k<=a<s_j. The triangle inequality and (1) give d(v,x_j)>=f_j-a+1. The actual gap is at most r_j-(a-eps)-eps=r_j-a<=f_j-a.

For insertions v,w in different groups, with arrivals a<b and eps,eta respectively, Lipschitzness gives d(v,w)>=b-a. There are at least eps+(1-eta) skipped references between them, so the actual gap is at most b-a-1. These estimates guarantee legal pairs across all groups, even if inserting replaces rather than retains a projected vertex.

## Local constructions

For S keep its original time. For DSS starting at s retain the three originals at references s,s+2,s+3; their distances satisfy (1). For final D/DS retain the original starts.

For a group starting with A double at s,s+1, define the prefix arrival potential
`F(v)=min_{i:s_i<=s}(s_i+d(x_i,v))`.
It is integer, 1-Lipschitz, F(A)=s; any later projected x_j satisfies F(x_j)>=f_j+1. Earlier projected vertices have F(x_i)=s_i<=s.

### DD

Let B be the second double at s+2,s+3. Then F(B)>=s+4. On an A-B geodesic choose X with F(X)=s+2. X is not a projected source and tau(X)=s+2, since later sources start at >=s+2, with equality only at B. Output A,X,B at refs s,s+1,s+2, skipping s+3. A-X>=2 from tau; X-B>=f_B-tau(X)+1=2 using a prefix source realizing F(X); A-B>=4. Hence all local distances meet actual time gaps plus one.

### DSD

A double at s,s+1, B single at s+2, C double at s+3,s+4. By (1),
d(A,B)>=3, d(B,C)>=3, d(A,C)>=5; F(B)>=s+3, F(C)>=s+5.
On an A-C geodesic choose successive vertices X,Y with F(X)=s+2, F(Y)=s+3 (an upward crossing). Three cases:

1. d(B,X)>=2. Then X is not projected, tau(X)=s+2. Output A,X,B,C at refs s,s+1,s+2,s+3, skip s+4. Local requirements: A-X>=2 from tau; X-B>=2 by case; X-C>=f_C-(s+2)+1=3 by the prefix source; all original distances suffice.

2. d(B,X)=1 and Y != B. (X=B is impossible from F(B)>=s+3.) Triangle-freeness gives d(B,Y)>=2. More generally any vertex Y with F(Y)=s+3 and d(B,Y)>=2 may be used. It is not projected (earlier sources F<=s, B excluded, C and later F>=s+5), and tau(Y)=s+3, since B cannot lower this and C/later also cannot. Output A,B,Y,C at refs s,s+2,s+3,s+4, skip s+1. Y has eps=0. A-Y>=3 from tau, B-Y>=2, Y-C>=f_C-(s+3)+1=2 by the prefix source; B-C>=3, A-B>=3, A-C>=5. This covers all pairs.

3. d(B,X)=1 and Y=B. The chosen A-C geodesic goes through B, with >=3 edges after B. If farther along this geodesic at distance >=2 from B there is a vertex of F-value s+3, use case 2 with that vertex. Otherwise the successor Z of B has F(Z)>=s+3: if F(Z)<s+3, integer Lipschitzness and F(C)>=s+5 force a later crossing at distance >=2. Now tau(Z)=s+3 (via B), tau(X)=s+2. Neither is projected: F(X)=s+2; F(Z)<=s+4 by F(B)=s+3 and adjacency; B is distinct; subsequent projected sources have F>=s+5. Also Z-C>=2 and X-C>=4 along the geodesic. Replace B by X,Z: output A,X,Z,C at refs s,s+1,s+2,s+3, skip s+4. Both insertions have eps=1. Distances A-X>=2, A-Z>=3 follow from tau, X-Z=2 along the geodesic, Z-C>=2, X-C>=3, A-C>=5. Thus legal.

All insertions have the reference skip property above, and all local pairs are legal. This proves legality of the entire compressed word.

## Tail bonus

For final D beginning at s=e-2 retain its start. Every earlier retained original has distance to it >= s-s_j+2, exceeding the actual time gap by >=2. Every earlier insertion has distance >= s-a+2 by (1) and a realizing source, whereas the gap is <=s-a (its epsilon skip). Hence a neighbor of the final vertex is uncooled at the last manual round. It exists since G is connected nontrivial.

For final DS let the final S have time s=e-1. The second reference s-1 of D is skipped. Every earlier original has distance >=s-s_j+1 while its actual gap is <=s-r_j-1. Every earlier insertion has distance >=s-a+1 and gap <=s-a-1 (its epsilon skip and the distinct tail skip). Again any neighbor of the final S is uncooled.

## Count

Full groups have (input events, output events) respectively (1,1),(4,3),(4,3),(5,4), so 3 times input <= 4 times output. Tail D or DS has (2,1) or (3,2) and the additional round, so 3 times input <=4 times (output+1). If e is the maximum manual length in the product and n=CL(G), the compressed legal sequence and tail bonus prove 3e<=4n. Therefore CL(G o H)<=e+1<=floor(4n/3)+1. QED.

## Independent finite tests and formal lemmas

- Direct cooled-set simulation: all 200 unlabeled trees of orders 2–10, H edgeless of orders 2 and 3, 432,085 total memoized states.
- Constructive compression checked on 20,000 randomly generated legal block sequences from 2,500 trees, including all DSD branches (X:3416, Y:134, farther Y:17, replace B:129). Additionally 9,600 legal sequences from 1,200 random connected bipartite graphs (X:1186, Y:101, farther Y:2, replace B:28). Each pair and tail witness checked by BFS graph distances. These are tests of the proof, not a basis for its universality.
- TreeCompression.lean (Lean 4.36.0-rc2, Std) kernel-checks the abstract geodesic crossing/trichotomy, reference-time bookkeeping inequalities, tail margin, and final group count. Axioms for trichotomy: propext, Classical.choice, Quot.sound; final bound: propext, Quot.sound. This is a partial formalization, not a full formalization of graph cooling.

Related earlier work: exact path/cycle products and full connected lexicographic spectrum in sibling repository problems. The general upper bound there is floor(3n/2) for n>=4; this theorem strengthens it on triangle-free graphs. Current proof is self-contained relative to the elementary manual-sequence model explained above. Novelty beyond the named source's explicitly open conjecture requires further review.
