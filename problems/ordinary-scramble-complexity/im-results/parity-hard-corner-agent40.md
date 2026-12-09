# Even-cut cover slack: an exact directional-profile algorithm and sharpness at every threshold

Agent 40, 2026-12-02, issue #154. Candidate partial theorem toward ordinary scramble-number FPT. Uses the hard-corner trace algorithm of Agent 28; the parity argument and sharpness families are new. Independent review and external priority pending. Unrestricted Question 6.4 remains open.

## 1. Statement

Let G be a finite connected loopless undirected multigraph, with positive integral edge occurrences. For integers h>=r>=1, write P(h,r) for existence of a scramble with vertex hitting number >=h and egg-cut number >=r; ordinary k-SCRAMBLE is P(k,k). Put s=h-r. For a shore U write d(U) for crossing capacity and tau(U) for the minimum vertex cover of its bipartite crossing-edge graph (parallel occurrences do not affect tau). A proper shore is cheap if d(U)<r.

**Theorem A (even-cut cover slack).** P(h,r) is uniformly FPT in h+r on the recognizable promise class

    tau(U) <= d(U)/2 + s   for every even-capacity proper cheap shore U.       (1)

There is no restriction on odd-capacity cheap cuts, global minimum cut or degrees. In particular ordinary k-SCRAMBLE is uniformly FPT when every even cheap cut has crossing matching number <=half its capacity. At k=6, every 3-edge-connected multigraph all of whose four-edge cuts have matching number <=2 qualifies, including cyclically 5-edge-connected cubic graphs. Unlike the near-minimum algorithm, the theorem allows connectivity far below k-2 at arbitrary thresholds. Unlike Agent 28's earlier sufficient matching condition, no matching restriction is imposed on odd cheap capacities.

More generally, let B consist of all endpoints of occurrences crossing some **bad even cheap cut**, meaning a cut violating (1). Then P(h,r) is uniformly FPT in h+r+|B|, without B supplied. Every hard-corner difference meets B. This is a sufficient criterion, not a characterization of tractability.

**Theorem B (sharpness).** Whenever the earlier numerical easy range 3(r-1)<2h fails, increasing the right side of (1) by one does not guarantee hard-corner-freeness, even among graphs with a genuine (h,r)-scramble displaying the hard corner. Explicit families realize charge exactly h, with all even cheap cuts obeying that relaxed bound. Sharpness concerns the hard-corner criterion, not complexity hardness outside (1).

## 2. Recall the hard-corner criterion

Use [Agent 28's hard-corner trace theorem](hard-corner-trace-fpt-agent28.md), Sections 2-4. For shores S,T of equal cheap capacity a, with I=S intersect T and d(I)<=a, put A=S-T, C=T-S, O=V-(S union T). For a partition let tau(partition) mean the minimum vertex cover of its intercell-edge graph. Define

    q(S,T)=min(tau(I,A,C union O), tau(I,C,A union O)).

A hard corner is such a pair with q>=h. The parameter z(h,r) is the smallest vertex set meeting S symmetric-difference T for every hard corner. The theorem gives a uniform FPT algorithm in h+r+z, including z=0, by refining minimum-capacity allowed/forbidden shore lattices by vertex traces and model-checking a bounded-size trace certificate. Its proof uses that when S,T are chosen (contain whole eggs) but I is forbidden, every cell in either three-part partition is forbidden, and a vertex cover of the crossing edges would hit all eggs. Thus this definition is graph-intrinsic, not dependent on a guessed scramble. We do not change the trace refinement or its algorithm.

## 3. Parity and cover saving

Let x=e(I,A), y=e(I,C), z0=e(I,O), w=e(A,C), u=e(A,O), v=e(C,O), where e counts occurrences. The equal-capacity equations are

    a=y+z0+w+u=x+z0+w+v,   x+y+z0=d(I)<=a.

Exchange S,T if necessary so x<=y. Then u<=v. If x=0, the first three-cell partition has at most a crossing occurrences and q<=a<h. Hence a hard corner has x>=1; in particular I,A,C are nonempty, even when O is empty. No four-nonempty-corner assumption is required.

Consider P=(I,A,C union O). Its intercell occurrence counts are

    I-A: x; I-(C union O): b=y+z0; A-(C union O): c=w+u=a-b.

Since x<=y and x+b<=a, all of x,b,c are at least x. The total crossing count is a+x. The three individual cell cut capacities are

    d1=x+b, d2=x+c, d3=b+c=a.

Every d_i lies between 2x and a. Their sum is 2(a+x), so at least one is even. For any cell with capacity d_i, a cover of its entire boundary, followed by one endpoint of each occurrence between the two remaining cells, gives a cover of P of size at most

    tau(cell) + (a+x-d_i).                                      (2)

If the cell's even cut satisfies (1), this is at most

    d_i/2+s + a+x-d_i = a+s+x-d_i/2 <= a+s <= h-1.

This contradicts q>=h. Therefore EVERY even cell of this partition is a bad even cheap cut if S,T form a hard corner. This proves that (1) implies z=0.

For the parameterized extension choose an even cell. If it is I or A, its boundary contains an I-A occurrence (x>=1) with endpoint in A. If it is C union O, its boundary contains an I-C occurrence (y>=x>=1) with endpoint in C. Since its cut is bad, this endpoint is in B. In either case it belongs to S symmetric-difference T=A union C. Thus B is a valid hard-corner transversal and z<=|B|. Including only one arbitrarily chosen endpoint per bad-cut boundary edge is not justified: the needed endpoint is specifically in the symmetric difference.

This proof is entirely in terms of actual crossing vertex covers. It does not conflate cover size with edge capacity, assume cuts are bonds, or exclude parallel occurrences. It applies to h>=r, including zero slack.

## 4. Uniform recognition and algorithm

Use Agent 28's uniform hard-corner algorithm with z=0 under (1), or z<=|B| otherwise. One can recognize (1) directly in FPT time in h+r after the treewidth gate: if tw(G)>=h, then tw(G)<=sn(G) implies YES. Otherwise obtain a width-(h-1) decomposition and use the occurrence incidence graph. Cap multiplicities at r, preserving all cheap cut capacities, crossing adjacency, and the criterion. For each even d<r, express in MSO that every shore of capacity exactly d has a vertex cover of at most d/2+s original vertices for its crossing occurrences. The bounded cardinalities and capacity counts are fixed by h,r. To recognize B, a unary MSO predicate says that a vertex is incident to an occurrence crossing some violating even cheap shore; determine membership for each vertex using the fixed formula with a marked vertex. Thus recognition is uniform in the stated parameters, not n^r cut enumeration. No constructive list of all scrambles is needed.

For the k=6 corollary, a 3-edge-connected graph has no positive cheap even capacity except four. Konig's theorem equates crossing vertex cover and matching. In a cyclically 5-edge-connected cubic graph (connected and 3-edge-connected, with no cut of size <5 separating cycles on both sides), each 4-cut has an acyclic shore. Every nonempty induced forest shore F of a cubic graph with c components has d(F)=|F|+2c. Hence |F|<=2 for d(F)=4, giving tau<=2. No connectivity of F is needed. The 20-vertex dodecahedral graph has lambda=3, all four-cuts of this form, and a five-edge matching cut around a facial pentagon; it qualifies here although the earlier matching criterion requires tau<=2 also at capacity five. The diagnostic independently checks these claims on that explicit graph.

## 5. Sharpness: even r

Assume r=2t+2 (t>=1) and 0<=s<=t-1. These are exactly the even-r nonnumerical-easy cases, since 3(r-1)>=2h iff s<=t-1. Put a=r-1=2t+1. Make four disjoint bags I,A,C,O. Within each bag put r parallel occurrences between each pair of distinct vertices. Cheap cuts therefore respect whole bags. Between bags use only

    e(I,A)=e(I,C)=t; e(A,O)=e(C,O)=t+1.

All interbag occurrences are unit. On I, the two sets of t incident ports overlap in exactly t-s-1 vertices, so I has t+s+1 distinct port vertices; within either interface endpoints are distinct. On A and C use distinct endpoints for all incident edges, giving a vertices in each. On O pair the two sets of t+1 endpoints exactly, giving t+1 vertices, each adjacent to one distinct A port and one distinct C port. No extra vertices are needed.

The cheap cuts up to complement are I (capacity 2t), A,C (capacity a), S=I union A, and T=I union C (both capacity a). O alone has capacity r; the remaining two-bag cut I union O has capacity 2a. In particular the only even cheap cut up to complement is I, and tau(I)=t+s+1 (match every I vertex to a distinct exterior port; selecting I is a cover). This is one more than d(I)/2+s.

For each I port choose its vertex and one adjacent A or C port as a two-vertex egg. Choose the exclusive I-A and I-C ports with their respective neighbors, so at least one egg lies in each of S,T; there is at least one exclusive port in each interface because s+1>=1. These t+s+1 eggs are disjoint, since A,C endpoints are all distinct. For each O vertex use the three-vertex path through it joining its A neighbor and C neighbor. These t+1 additional eggs are disjoint from one another and the first family. Total =2t+s+2=h. Each egg meets S and T and the complement of each of I,A,C. Hence no cheap cut separates two whole eggs. This is a genuine (h,r)-scramble, with S and T chosen but I forbidden. In either hard-corner partition, the crossing edges are the I interfaces (cover t+s+1) together with the t+1 independent occurrences from the isolated A or C cell to O, on disjoint endpoints. Thus q=h exactly.

At ordinary k=6 this has t=2,s=0, bags of sizes 3,5,5,3. Its four-cut matching number is three, not two. The improvement is sharp even at threshold six, though the graph itself is a YES instance and no complexity lower bound follows.

## 6. Sharpness: odd r

Assume r=2t+1 (t>=1) and 0<=s<=t-1, again exactly the nonnumerical-easy range. Put a=2t. Make three heavy bags I,A,C with r parallel occurrences between every two distinct vertices inside a bag. Join each pair of bags by t unit occurrences. Arrange these interbag occurrences as t-s-1 vertex-disjoint triangles, each with one vertex in every bag, plus s+1 disjoint single edges for each of the three bag pairs (all their endpoints disjoint from each other and the triangles). Each bag has t+s+1 port vertices. Its crossing-edge cover is t+s+1: each triangle contributes one shared-port star, and each incident single edge contributes one. Every proper cheap cut up to complement isolates one bag, with capacity a, and every such even cut violates (1) by precisely one.

Take all interbag two-vertex edge sets as eggs. Their hitting number is the vertex cover number of the disjoint union of those triangles and single edges, namely

    2(t-s-1)+3(s+1)=2t+s+1=h.

Every egg meets two bags, so no cheap cut separates two eggs. S=I union A and T=I union C are chosen (both contain interbag edges), I forbidden. The two hard-corner partitions coincide since O is empty, and their cover number is h. Thus this also gives a genuine sharp hard corner, including r=3,s=0. Allowing empty O in Section 3 is essential to cover this family.

For either parity, outside the stated s range the prior inequality 3(r-1)<2h already excludes every hard corner regardless of matching condition. Hence the sharpness families cover every range in which an improved structural condition is needed.

## 7. Evidence and limits

Standalone [diagnostic](../sims/parity-hard-corner-agent40.py) enumerates equal-capacity corner count patterns, tests the parity and cover-saving bound, checks the endpoint-transversal claim by exact vertex covers of intercell graphs on small weighted multigraphs, verifies the explicit sharpness families for both parities, and checks the dodecahedral example. Seed 4006120202; recorded 15,332 count patterns, 551 weighted graphs, 9,918 threshold/slack cases (9,314 with the even-cover promise), 24,242 exact corner pairs, three actual hard-corner threshold cases in the small random graphs, 15 even and 15 odd sharpness instances, all 60 oriented dodecahedral four shores and a pentagonal five-matching cut. PASS. These finite checks are not an implemented Courcelle solver. The decision relies on the earlier hard-corner theorem; algorithm and priority await independent review.

The theorem identifies precisely which parity class needs additional structural work for the hard-corner approach: even cheap cuts with cover excess over half capacity greater than the hitting slack. In particular the obstruction at k=6 on 3-edge-connected inputs is restricted to four-cuts whose crossing matching has size three or four. This is distinct from assuming high global edge connectivity or that all 3-/4-cuts are trivial. General FPT and unrestricted fixed-six remain open. No verified-original-solution count increment.
