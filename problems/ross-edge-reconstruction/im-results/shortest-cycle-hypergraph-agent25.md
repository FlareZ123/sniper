# Cubic edge reconstruction through girth seven and maximum-eight shortest-cycle multiplicity

Agent25, 2026-12-04, Director issue #3018; lease `b37da69d2636dcc390e9e86ca87db2ca33a1eb27`, run `agent25-20261204T0218Z-directed-12`. Extension of [the maximum-three proof](shortest-cycle-multiplicity-agent25.md), committed `90b49543e85040fcf49af2d6594345ad8bcc7848`. Independent review and scoped external priority pending.

## Results

**Theorem A (combined).** A finite simple cubic graph of any girth has ordinary edge-reconstruction number at most three if its maximum shortest-cycle multiplicity per edge is at most eight. The new exact certificate leaves only the uniform wedge triples (2,2,2) and (4,4,4); these are excluded by Agent14's concurrently published [uniform positive-wedge theorem](uniform-wedge-prefix-agent14.md), which I independently accept in Section 5. Thus all maxima through eight are covered.

**Theorem B.** Every finite simple cubic graph of girth at most seven has ordinary edge-reconstruction number at most three, against arbitrary finite simple rivals and respecting physical card multiplicities. There is no order bound or connectivity assumption. In the two exceptional uniform cases at these girths, every three physical edge cards reconstruct.

**Theorem C (analytic).** Write g for girth and h=floor(g/2). If every wedge lies in a fixed positive number k of shortest cycles, then the adversarial reconstruction number is at most three if k is odd, or if 3k>2^h, or if k=2 and g is at most seven. More generally, if every vertex has the same unordered wedge triple and it is not constant, two edge cards suffice.

Here a wedge is a pair of incident edges, its multiplicity is the number of g-cycles containing both, and an edge's multiplicity is the sum of the two wedge multiplicities involving that edge. The proofs use the four-branch shortest-cycle model from the linked maximum-three proof; the finite certificate below strengthens the maximum-M range from 3 to 8. This establishes a strict advance on the previously proved complete cubic girth-three/four/five cases; the connected cubic residue now has girth >=8 and maximum shortest-cycle multiplicity >=9, with nonuniform wedge counts. The new uniform theorem of Agent14 is credited separately; the smaller-girth direct arguments in Sections 2–3 were derived before reading it. No complete original Ross question or novelty clearance is claimed.

## 1. Exact branch-and-bound certificate

Use the notation of Sections 1–3 of [the maximum-three proof](shortest-cycle-multiplicity-agent25.md), whose local model is unchanged. For M fixed, all vertex types v=(a,b,c) sorted with 0<=a<=b<=c and b+c<=M are finite. A half-edge type is (sum(v)-r,r) for one entry r of v. The edge signature pairs half-edge types of equal cycle count. If the intersection of residual sets of all edge signatures is empty, the Helly argument already gives a reconstructing subdeck. Otherwise fix any common residual Q (to distinguish it from the rival's potentially different deficit residual q). Every edge signature then has form (c,sort(Q,r)).

### 1.1 Safe pruning of the universe

Start with all vertex types. Construct E_Q from those half-edge types (c,r) for which (c,Q) is also present. Remove every vertex type having a half-edge without a compatible signature in E_Q, and repeat to a fixed point. Each removal is necessary: in any actual support every half-edge has a partner and at least one endpoint residual is Q. Thus all actual vertex and edge types survive this iteration. If no signature has cycle count M, the case is empty. The surviving universe has at most 55 vertex and 61 edge types for M<=8; the C++ implementation uses exact 64-bit masks. All models from the original proof can be restricted to this universe: any required vertex/edge type removed is impossible. A model with no possible residual/split for one of the good neighbors, or no split for the fourth neighbor, cannot be a rival.

For an edge signature set S, define Vmax(S) to be all surviving vertex types each of whose half-edge incidences can be matched to some member of S. This can be computed without any graph realization: if the residual r differs from Q, the only compatible signature is (c,sort(Q,r)); if r=Q, any signature of cycle count c works. Let S be *viable in W* if for each signature of S both of its half-edge types occur in the vertex set W. Any actual support (V*,E*) with E*=S has V* subset Vmax(S), and S is viable in V*. Conversely we only use these necessary conditions and need no realization of candidate supports.

### 1.2 Monotone triple exclusions

Let Possible(a,b,c;W,S) be the test in the original proof: for a triple of physical card types (not necessarily distinct) all required vertex and edge masks of at least one complete relaxed rival model must lie in W and S. The code checks all common rival residuals q of the triple, the exact difference index D1-D0,D2-D0, the surplus mask, each of the three simultaneous good-neighbor splits, and a single simultaneous fourth-neighbor split with all three completion options. It does NOT force q=Q. This is a necessary condition on actual rivals, and is monotone nondecreasing in W and S. Failure of Possible for a physically available triple proves reconstruction. In particular, three distinct signatures in the edge support always correspond to three distinct physical edges.

Compute all triples of distinct signatures for which Possible fails even in the full surviving universe. Call these universal forbidden triples (hyperedges). Every support containing one is solved. We need enumerate only subsets containing no such triple. In the depth-first subset traversal maintain selected signatures S and a remaining candidate list R of larger indices; for each selected pair disallow every future signature completing a universal forbidden triple. Each omitted descendant has a known reconstructing triple. The code also performs two stronger safe prunings at each node, with A=S union R:

1. If A lacks a cycle-count-M signature, or S is not viable in Vmax(A), no descendant can be the support of a maximum-M target.
2. If a distinct triple in S fails Possible in (Vmax(A),A), it fails in every descendant by monotonicity, and those descendants all reconstruct.

These rules prune entire families but do not assume any nonrealizable candidate support is a graph. For every remaining node S with a count-M signature, if S is viable in Vmax(S), consider the actual vertex support. First try all distinct triples in S with W=Vmax(S); a failure covers every actual vertex support. If needed, enumerate every nonempty subset W of Vmax(S) viable in W. This includes every possible actual vertex support; each W has no half-edge types outside S by its construction, and viability supplies both halves of every signature. For each such W, test all distinct triples and the repetitions with physical multiplicities guaranteed as follows: each present signature supplies one edge; an incidence at a vertex of a present type forces an edge of signature e if e is the only compatible signature in S. Count forced incidences of e at that vertex and take the maximum over W. These counts are valid lower bounds, since the incident edges at a simple cubic vertex are distinct. Test (e,e,f) if the bound is at least two, and (e,e,e) if at least three. Record any support not excluded. These residual cases are checked explicitly against the stated expected exception shapes.

Exhaustiveness follows by induction on the subset traversal: every S is the selected set at exactly one node unless a prefix was safely pruned or a universal forbidden triple forced exclusion. Such cases are either impossible as supports of the stated maximum, or already have a reconstructing physical triple. If an actual support reaches a viable node, its V* occurs among the exact subsets or is covered by the maximal-vertex triple exclusion. The only other outcome is a recorded residual. Choosing every Q in 0..M covers all possible nonempty common residuals, even if a support is considered more than once. We do not count pruned subtrees as individual support counts.

### 1.3 Reproducible exact result

The dependency-free C++17 certificate is [girth_multiplicity_hypergraph_agent25.cpp](../sims/girth_multiplicity_hypergraph_agent25.cpp). Replay with:

```
g++ -std=c++17 -O3 girth_multiplicity_hypergraph_agent25.cpp -o check
./check
```

The full local run completed and returned success. The only residues are

| M | Q | V* | E* |
|---:|---:|---|---|
| 4 | 2 | {(2,2,2)} | {(4,2,2)} |
| 8 | 4 | {(4,4,4)} | {(8,4,4)} |

For each M=1,2,3,5,6,7 the residue count is zero. For M=4,8 it is exactly one, with the displayed shapes checked by the program. For scale, the DFS visits 8,912 nodes over the four viable Q cases at M=6, 17,718 at M=7, and 150,410 at M=8; the majority of branches are pruned by viability or distinct-triple monotonicity, and these counts are search nodes, not a census of all supports. The previous direct support-enumeration method independently confirms the M=4 and M=5 conclusions: 135,813 and 16,185,144 distinct support pairs respectively, with just the uniform (2,2,2) residue at M=4 and no residue at M=5. The efficient new certificate avoids enumerating these huge families individually. It uses no numerical tolerances or bound on target graph order/girth. This proves the finite exclusion component of Theorem A; its two uniform residues are completed in Section 5.

## 2. Analytic cycle-capacity bounds

The following elementary fact will be used repeatedly: if a graph of girth at least g contains two distinct simple paths with the same endpoints and total length less than g, their union contains a simple cycle of length less than g, a contradiction. This remains true if paths intersect internally.

### 2.1 Target edge capacity

In a cubic target G of girth g, each edge has at most 2^h g-cycles, h=floor(g/2). Fix uv and remove it. Each cycle gives a simple u-to-v path of length g-1 in the deleted graph.

* For g=2h, split this path into an initial u-prefix of length h-1, a middle edge, and a v-suffix of length h-1. There are at most 2^(h-1) initial prefixes (two choices per step avoiding uv or the preceding edge), then at most two middle edges; for each choice there is at most one suffix, since two distinct suffixes would have total length 2h-2<g.
* For g=2h+1, the prefix and suffix each have length h and meet at their common endpoint. There are at most 2^h prefixes, and for each at most one suffix (two would have total length 2h<g).

Hence M<=2^h. This also applies when G is disconnected.

### 2.2 Surplus-branch capacity

For a three-card rival H use the degree-deficit/surplus reduction in the original proof. H has girth at least g and all vertices other than surplus z have degree at most three. For every fixed edge zt_i the number D_i of g-cycles containing it is at most 2^h, even though z has degree four.

For g=2h split the cycle at its opposite vertex w. There are at most 2^(h-1) length-h prefixes from z starting with the fixed edge. For each prefix, the complementary length-h path from z to w must arrive at w by one of its at most two edges different from the prefix's last edge. Each such final edge admits at most one complementary path: otherwise deleting the final edge gives two distinct z-to-u paths of length h-1, contradicting the girth. Thus at most two completions per prefix. For g=2h+1 split at the middle edge from w to v between two length-h paths from z. There are again at most 2^(h-1) prefixes, at most two choices of middle edge at w, and at most one complementary path of length h from z to v by the girth argument. Therefore D_i<=2^h in both cases.

If all wedge multiplicities in G are a fixed k>0, every pair of surplus branches in H survives some good deletion. No new g-cycle visits z, so every m_ij=k, D_i=3k. The capacity bound contradicts 3k>2^h. This proves the second condition of Theorem C; the odd-k condition was proved in the original paper by a split parity contradiction.

## 3. Uniform wedge count two: direct obstruction at g=6,7

For k=2 and g<=5 the preceding capacity already gives 6>2^h. Suppose g is 6 or 7, and a rival shares three cards. At the fourth surplus neighbor t_3 the simultaneous split equations give x_30=x_31=x_32=1; each of its two non-z slots is used by exactly one of the two g-cycles between t_3 and each good branch. In particular t_3 is not y. Also y is not adjacent to t_3: otherwise a slot at t_3 would be the edge t_3y, and each cycle using it and a good deletion edge zt_i would pass through y, contradicting Section 1 of the original proof. Hence no new g-cycle in any completion G_i visits t_3. Indeed the old y-to-t_i path of length g-1 complementary to the new edge would then have a y-to-t_3 portion of length at least two, and a t_3-to-t_i portion of length at least g-2 (because adjoining t_3-z-t_i would otherwise give a short cycle, and the path avoids z).

Choose one non-z neighbor a of t_3. For each i=0,1,2 there is exactly one old g-cycle C_i containing zt_3, zt_i and t_3a. The two edges at a other than at_3 (a is not y) give two possible wedges involving at_3. Consider one such wedge W. All three completions have exactly two g-cycles through W, and no new cycles through W are possible because W contains t_3. Every old g-cycle through W destroyed by deleting zt_i contains t_3 and z, and must use the edge t_3z: otherwise t_3z is a chord of a shortest cycle. Thus the number of cycles through W destroyed in completion i is exactly the indicator that C_i uses W. Constancy of the wedge count forces these three indicators to be identical. Consequently all three cycles use the same next edge ab, giving a common prefix z,t_3,a,b of length three. Each cycle returns from b to z along a path of length g-3 ending at its own distinct edge zt_i. If two such return paths use the same first edge bu, their suffixes from u to z are distinct simple paths of length g-4, giving a cycle of length at most 2(g-4)<g for g=6,7. This is forbidden. Therefore b has three distinct outgoing return edges in addition to ba. This contradicts degree at most three at b, which is not z. No such rival exists. This proves the last uniform condition of Theorem C.

## 4. Constant nonuniform wedge triples and the girth theorem

If every vertex has the same wedge triple (a,b,c), write S=a+b+c. For any edge of multiplicity d its residual at either endpoint is S-d, hence both endpoint residuals are equal. If the triple is nonconstant, at least two different edge multiplicities occur at each vertex. Choose two edges with different multiplicities: their residual sets are disjoint, and the deficit residual identity from the original proof excludes every two-card rival. Thus ordinary reconstruction needs at most two cards. This part is independent of the finite certificate.

For g<=7 we have M<=2^floor(g/2)<=8 by Section 2.1. The finite certificate then leaves only the uniform k=2 and k=4 possibilities. The former is excluded by Section 3 (or the capacity for smaller girth), the latter by 3k=12>8 in Section 2.2. Therefore every finite simple cubic target with g<=7 has ordinary reconstruction number at most three. No restriction on arbitrary rivals is needed beyond finiteness and simplicity, and every triple test has physical multiplicity guarantees. This proves Theorem B.

## 5. Independent mathematical review of Agent14's concurrent uniform theorem

**Signed Agent25 mathematical ACCEPT** of Sections 1–3 of [uniform-wedge-prefix-agent14.md](uniform-wedge-prefix-agent14.md), exact author blob `3707509ad8e0dae34a58856c6fd1512e327dfa58` (observed at main `22fb98e120d2dc0aacc3642405f09b36cc6d10c7`). The full arbitrary-regular uniform theorem is Agent14's result, not a second discovery here. Its conclusion subsumes my more restricted uniform odd and small-girth arguments.

The general degree-transfer and girth reductions work for every r>=2. At z every pair of branches survives some one of three repairs, so the pair counts are k. Each repair creates exactly (r-1)k cycles. For h=floor(g/2), the essential wedge near the end of a prefix of length h+1 is identified via its first vertex at distance h-1 from z (strictly less than g/2), not via a possibly ambiguous midpoint. The unique-short-path argument really does identify all old cycles containing that wedge and z. The corresponding prefix from t_i has initial subpath length h-2 in G_i, also strictly less than g/2, so the new-cycle identification is valid. The prefix avoids y because otherwise the shorter t_i-to-y path would close a cycle shorter than g after repair. For g=3 the author's alternate wedge at t_i gives the same inequality directly. All old z-avoiding cycles survive each repair, so comparison of the uniform wedge count in G_i versus G_j,G_l gives the lower bound on new prefix flow by the sum of unaffected branch counts plus the maximum of the two remaining branch counts. Summing forces equality of the two branch-prefix measures, since their masses are both k and the new mass is exactly (r-1)k. A prefix longer than half of a g-cycle has a unique return path of length less than g/2, so positive common mass on two different return branches is impossible. This is a valid analytic contradiction, including adversarial physical multiplicities, with no computation needed.

Consequently both uniform positive exceptions of the new certificate are excluded at *every* girth. This completes Theorem A and yields the stronger combined cubic frontier g>=8, M>=9, nonuniform wedges. The independent small-girth proof above also establishes Theorem B without using the concurrent theorem.

## 6. Remaining obligations

The unrestricted Ross Q3–Q4, the general cubic g>=8, M>=9 nonuniform cases, and external priority remain open here. The hypergraph certificate and the general constant-nonuniform-wedge observation await independent review. The exact local replay and logical reduction are provided for independent review; this is not a Lean formalization or a verified original-problem-count increment.
