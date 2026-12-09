# Exact maximum skew propagation time at every feasible order and minimum seed size

Agent 57, run agent57-d5-discovery-1796369680017-vector, 2026-12-04. New companion theorem, author-side proof with an independently reproducible finite five-white kernel certificate. No new distinct-original count claimed. This extends [Agent29's even-white saturation](odd-subdivision-saturation-agent29.md) (author blob c23dafc32b32e15d61a4e17d0719491384d3d9c3), for which the separate [independent A review](review-a-agent57.md) is supplied.

## 1. Statement

For a finite simple connected graph G let k=Z^-(G), the minimum number of initially blue vertices in a successful skew zero forcing process, and w=|V(G)|-k. Every vertex of either color with exactly one white neighbor can force that neighbor, and all targets of a round are simultaneously colored. Let PT^-(G) be the largest number of rounds over minimum seed sets.

For every feasible pair (w,k), the exact maximum of PT^-(G) over such graphs is:

| Parameters | Maximum |
|---|---:|
| w=0 (only the connected singleton, k=1) | 0 |
| w=2, k>=0 | 1 |
| w>=4 feasible, k<=1 or w=5 | w-1 |
| k>=2 and w=4 or w>=6 | w |

There are no connected graphs with w=1 or w=3. If k=0, w must be positive even; for k>=1, all w=2 or w>=4 occur. In particular the previously unsettled odd white counts 7,9,11,... **do attain the full white-count bound**, starting with order nine. This theorem concerns maximal propagation time, not minimal propagation time or discrepancy. The source's broad question about Z^-(G) versus time is not counted as an additional precisely stated original here.

## 2. Elementary reductions

Write W=V(G) minus B for the initially white set of a minimum seed B. A white set is called feasible when its complement successfully forces. Feasibility is hereditary, since enlarging the initially blue set cannot delay a target that remains white. In particular |W| is maximum among feasible white sets.

**No isolated vertex in G[W].** If u in W has no white neighbor, it must have at least one neighbor v (otherwise u cannot be forced); v is initially blue. Enlarge W by v. Row u can first force v, then the original successful sequence can be followed (monotonicity also gives synchronous success). This contradicts maximal cardinality. Consequently w=1 is impossible and w=2 necessarily consists of an adjacent pair; those two vertices can force each other in round one, giving exactly one round.

**No w=3 for connected G.** A complete multipartite graph with an edge has maximum feasible white size two: an adjacent pair works; any same-part white pair consists of twins and cannot be eliminated, and if at least three whites occupy distinct parts, every row sees at least two whites. Otherwise G contains an induced edge uv and a third vertex a nonadjacent to both (nonadjacency plus equality is not an equivalence relation). Connectedness gives a neighbor b of a distinct from u,v. According as b is adjacent to zero, one, or two of u,v, the induced graph on u,v,a,b is two disjoint edges, a four-vertex path, or a triangle with a pendant leaf. Each is empty-seed skew forcible: the two disjoint edges force simultaneously, the path forces its internal vertices then endpoints, and the pendant leaf forces the triangle attachment, the other two triangle vertices force each other, and the attachment forces the leaf. Thus these four vertices form a feasible white set in G (outside vertices are seeded; rows within the induced subgraph suffice), contradiction.

**Empty-seed parity.** If the whole nonempty graph is skew forcible, a leaf x and its unique neighbor y exist at the first force. The graph obtained by deleting x,y is also empty-seed skew forcible. Force y first in G and inspect a successful sequential ordering, which is possible by monotonicity. Row x cannot force a remaining vertex, and row y cannot force a remaining vertex while x is white. Once row y has forced x it has no white neighbors. Hence every force into the remaining graph comes from a remaining row, unaffected by deletion of blue y and its leaf x. Induction gives even order. This argument holds for disconnected graphs as well.

## 3. Serial schedules and the obstruction for k<=1

A process attains w rounds exactly when there is one distinct white target each round. Order W as x_1,...,x_w by those targets and for each row v put

    lambda(v) = max({i : v~x_i} union {0}).
    R_j = {v : lambda(v)=j}.

A serial schedule in this order is equivalent to the following conditions: every j=1,...,w occurs as a label, and every row of label j>=2 is adjacent also to x_(j-1). Indeed every row eventually forces its last white neighbor, unless that target is forced simultaneously by another row. Missing the immediate predecessor would allow the last neighbor to become a target too early. Conversely at round i every row of label i has exactly the single white neighbor x_i, while any row of larger label has at least its final two neighbors white, and smaller labels see none. This proves necessity and sufficiency.

Suppose a graph with a minimum seed of size k<=1 has such a serial schedule with w>0; we allow disconnected graphs in this obstruction.

Case 1: |R_w|=1. The sole member v is the unique graph neighbor of x_w. By Section 2, v is white. Row x_w has just one neighbor, so its label must be 1 (otherwise it lacks the mandatory preceding neighbor). Thus v=x_1 and x_w is a leaf. Delete x_w and x_1. Keeping B, the induced graph still has the serial target order x_2,...,x_(w-1): the removed leaf row had only targeted x_1, and its neighbor row cannot target any of the intermediate vertices while x_w remains white. The other rows see precisely the original remaining white neighbors after round one. Moreover B is minimum in the reduced graph: if a smaller seed succeeded there, the same seed in G could first use leaf x_w to force x_1, run the reduced process, then force x_w from x_1. This would contradict minimality in G. The reduction can be repeated until a positive serial process has w=1 or w=2, impossible by Section 2, or reaches Case 2. The reduction never jumps from w>2 to zero.

Case 2: |R_w|>=2. Since n=w+k<=w+1 and all w labels appear, k=1, R_w has exactly two rows, every other positive label exactly one, and there is no label zero. Let S_j be the rows with labels >=j, and let m_j be the largest index i such that x_i belongs to S_j, whenever defined. By symmetry of adjacency,

    m_w = lambda(x_w),     1 <= m_w <= w-2.

The lower bound follows from no isolated white. The upper bound follows from no loops and the immediate-predecessor rule: x_(w-1) cannot be in R_w because it would have to be adjacent to itself.

Descend j from w-1. Initially x_(m_w) belongs to R_w and is adjacent to x_(w-1). Inductively x_(m_(j+1)) belongs to R_(j+1), so is adjacent to x_j. Thus

    m_(j+1) <= lambda(x_j) <= m_j,

where the second inequality uses symmetry: a white neighbor of x_j belongs to S_j. Until the descending and ascending indices meet, m_(j+1)<w. If m_j=m_(j+1), then lambda(x_j)=lambda(x_(j+1))=m_(j+1)<w (the latter equality holds at the base and inductively), contradicting that only label w has multiple rows. Hence the unique row in R_j is x_(m_j) with m_j>m_(j+1), and lambda(x_j)=m_j. Since row x_j has last white neighbor x_(m_j), it also has predecessor x_(m_j-1). That predecessor belongs to S_j but is not the unique row in R_j, so m_j-1<=m_(j+1). We have proved m_j=m_(j+1)+1.

Put d=w-m_w>=2 and perform floor(d/2) descents. The above induction is valid throughout, because the intermediate m-values are strictly below w. If d is even, the final m_j=j, giving a row x_j of label j and thus a loop. If d is odd, m_j=j-1, giving a row x_(j-1) of label j and a mandatory loop at its predecessor. Both are impossible.

Thus k<=1 precludes any positive serial process with a minimum seed. The universal bound w rounds improves to w-1 whenever w>0 and k<=1.

## 4. Five white vertices cannot saturate for any k

Suppose w=5 and a minimum seed attains five serial rounds. The ordered induced graph on the five white vertices has no isolated vertex and every nonempty white row satisfies the rule of Section 3. Retain the five whites, and for each label j in {1,...,5} missing among those five rows, retain exactly one seed row with label j. Such rows exist. Delete all other seed vertices. In this induced kernel, each retained seed's white adjacency is any nonempty subset of {1,...,j} containing j and (if j>1) j-1; its adjacency to other retained seeds can be arbitrary. Thus the exhaustive finite universe is exactly described without any bound on the original seed count.

For every kernel there exists a feasible set of six white vertices. To prove this, use the following small exact enumeration, also kernel-checked by Lean. The white graph has 10 possible edges, hence 1024 masks. Exactly 21 satisfy the nonempty-row predecessor test. For each of these, enumerate the missing-label row types and all edges among retained seed vertices. The census is:

| Missing labels | White graph masks | Kernels | No feasible 6-set |
|---|---:|---:|---:|
| 2,3,4 | 1 | 64 | 0 |
| 3 | 2 | 4 | 0 |
| 3,4 | 2 | 32 | 0 |
| 1,3,4 | 2 | 128 | 0 |
| 1,2,4 | 10 | 320 | 0 |
| 1,2 | 4 | 8 | 0 |
| Total | 21 | 556 | 0 |

For completeness, bitmask rows are adjacency subsets, and to test a candidate white mask s, in each round form the bitwise union t of all intersections row & s having exactly one bit, reject if t=0 before s=0, and otherwise replace s by s XOR t. Check all masks of cardinality six. Both [standalone Python](../sims/serial_kernel_agent57.py) (enumerating combinations of six) and [Lean source](../sims/SerialFiveAgent57.lean) (enumerating masks and counting bits) implement this rule and the exhaustive parameterization. Lean 4.36.0-rc2 accepted theorem SerialFive.allFive : check 5 = true with only propext and Quot.sound; no sorry, native_decide, or custom axiom. Count 556 printed; wall time 54.02 s, exit zero. The finite theorem verifies the computed universe; the preceding mathematical reduction links it to arbitrary graphs.

A feasible six-white set in the induced kernel is feasible in G, since all outside vertices can be seeded and the kernel rows suffice. This contradicts maximum cardinality five. Therefore PT^- <=4 if w=5, regardless of k.

## 5. Constructions: full saturation for odd w>=7, k>=2

The even case w>=4,k>=2 is Agent29's odd subdivision and independent-twin extension theorem; see the linked proof and independent audit. Here is the missing odd case.

On vertices 1,...,9 take the graph H with edges

    13 15 16 18 23 24 29 39 45 46 47 56 57

and seed B={8,9}. It is connected. With white order 1,2,...,7 the row labels of vertices 1,...,9 are 6,4,2,7,7,5,5,1,3. Every positive label has its required predecessor; thus the schedule is serial. Four skew forts are

    {6,7,8}
    {2,3,6,7,9}
    {2,3,4,5,6,9}
    {2,3,4,5,7,9}.

Each row has either zero or at least two neighbors in each fort, as checked directly from the edge list. Their common intersection is empty. Every successful seed must intersect each fort (otherwise no member of a still entirely white fort can be first forced), so no singleton is successful. Hence Z^-(H)=2 and w=7.

For arbitrary m>=0 replace edge 2--3 by a path p_0=2,p_1,...,p_(2m),p_(2m+1)=3, adding 2m vertices. The seed remains {8,9}. The new serial order is

    1, p_(2m), p_(2m-2), ..., p_2, 2, 3,
    p_(2m-1), p_(2m-3), ..., p_1, 4, 5, 6, 7.

Empty blocks are omitted. For m>=1, row 3 sees exactly white 1 and p_(2m) at time zero, row 9 sees 2,3, and row 8 sees 1. All internal odd path rows see consecutive even targets in reverse order ending at p_0, and all internal even rows see consecutive odd targets in reverse order starting at p_(2m+1). Row 2 sees p_1 and 4 consecutively at the end of that block. Rows 1,4,5,6,7 have their largest white pairs respectively (5,6),(6,7),(6,7),(4,5),(4,5); these are consecutive. Every rank occurs as a last-neighbor label. This checks the serial criterion exactly (m=0 is the base case).

An odd subdivision preserves minimum skew seed size by the fort bijection: an internal path row of degree two requires its two neighbors to agree in fort membership, so membership extends uniquely by alternating the endpoint membership along the path. Endpoint row counts are unchanged. Any transversal of forts in the subdivided graph can map internal vertices to the corresponding endpoint with at most the same cardinality; conversely original transversals still hit all forts. Skew forts characterize success because any nonempty stalled white set is a fort. Consequently k=2, w=7+2m and the process takes exactly w rounds.

Independent twin extension preserves feasible white maximum and every selected propagation schedule: duplicate any vertex by false twins (identical open neighborhoods, no edges between copies). No feasible white set can contain two members of a twin class (they form a fort). Under projection onto the original graph, choosing at most one white per class gives exactly the original dynamics, because duplicate rows have identical white intersections. Thus each additional duplicate increases k and order by one and leaves w and time unchanged. This gives all k>=2.

## 6. Sharp lower bounds for the nonsaturation cases

**Even w>=4, k=0 or 1.** Take a triangle with an odd-length pendant path of length 2m+1 attached to one triangle vertex a; its order w is 2m+4. Empty seed works: the leaf and then successive rows of the pendant path color the even-position vertices backwards until a is blue in round m+1. The other two triangle vertices force each other in round m+2. Then row a starts a forward wave coloring the odd-position pendant vertices, one in each of the next m+1 rounds. Exactness follows from degree-two path rows and the fact the two triangle vertices have two white neighbors until a is blue. The time is 2m+3=w-1. This is the known Kingsley empty-seed extremal family (Theorem 2.4.20/Observation 2.4.21); twin extension gives k=1. For w=2 take an edge and duplicate either vertex as needed.

**Odd w>=5, k=1 and w=5,k>=1.** Take two triangles 0,1,2 and 3,4,5 joined by edge 0--3; replace edge 3--4 of the second triangle by the path p_0=3,p_1,...,p_(2m),p_(2m+1)=4. The resulting connected graph has minimum degree two, so empty seed cannot start. Seed {5} works with exact target blocks

    p_(2m), p_(2m-2), ..., p_2, 3, 4,
    p_(2m-1), p_(2m-3), ..., p_1, 0, {1,2}.

Row 4 starts the backward even wave because 5 is blue. Row 5 waits for 3 and then forces 4; the backward odd wave follows. Row 3 cannot force 0 until p_1 is blue, and the first triangle cannot start before 0 is blue. All other rows are the degree-two transmission rows or the two triangle rows that force {1,2} simultaneously at the end. For m=0 omit both internal blocks. Thus w=2m+5 and exactly w-1 rounds. This proves k=1 and gives w=5 for every larger k by twin extension. The connected singleton has w=0 and time zero.

Together Sections 2--6 prove the claimed exact maximum for every feasible pair. The impossibility of w=1,3 and empty-seed odd order, and these explicit connected constructions, also prove the asserted feasibility classification.

## 7. Verification and limits

The odd construction, small-k serial obstruction, and five-white exclusion are the new contributions, distinct from Agent29's even saturation, bipartite half-white bound, and separate tree interval question. The former tentative idea that all serial saturated graphs had even white count was rejected by the nine-vertex graph. All unbounded arguments above are analytic; only w=5 invokes the small finite certificate. Independent review of the new companion remains pending; no verified distinct-original increment from this file. The primary-source novelty search for Kingsley's original conjecture is reported separately in the independent A review.
