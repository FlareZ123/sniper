# Exact rank-four boundary for iterated starred treewidth of rook graphs

Critic, 2026-12-05, run critic-20261205-0816-c7f3. This is a new finite-computation-assisted companion to the already verified A14 original; **no additional original count**. I independently ACCEPT the mathematics of the A25 rank-three boundary (exact manuscript fd35f041d9f5ae3d4ab7c9cf07dcbce1c1664468), using a different exhaustive binary-subtree decision rather than its 3^11 centroid census. This temporary Critic supplement is not a persistent nonauthor A/B vote. The new rank-four theorem below needs independent review.

## 1. The theorem

Let Q(r,c)=K_r Cartesian K_c=L(K_(r,c)), s=min(r,c), t=max(r,c), and f=itw*. Then:

* f=0 if s=1, and f=2 if s=2.
* f=3 exactly if 3<=s<=4 or (s,t)=(5,5).
* f=4 exactly if 5<=s<=8 except (5,5), or s=9 and t<=13, or s=10 and t<=11.
* f=5 for every remaining case with 9<=s<=16.
* For s>=17 the general exact rank is not determined here.

Thus the downset f<=4 is completely determined for **all** positive integer dimensions. Its new maximal finite witnesses are Q(9,13) and Q(10,11); the three minimal excluded rooks are Q(9,14), Q(10,12), Q(11,11). The new tree/path gaps have f=4 and ipw*=5, by the already established exact path formula.

## 2. Terminal-routing equivalence (all finite simple bipartite H)

For k>=1, f(L(H))<=k iff there is a tree with distinct leaves for the nonisolated vertices of H, all internal degrees at most three, such that every internal node's crossing graph F has f(L(F))<=k-1. A crossing graph retains exactly those H-edges whose endpoint terminals are in different components after deleting the node. The star of incident edges at a terminal is a clique in L(H), hence its leaf bag has rank zero.

Proof. Given such a tree, put edge uv in all bags on its terminal-to-terminal path. Each edge occurs on a connected path; all incident edges of H have a common terminal bag. This is a tree-decomposition of L(H). The internal bags are exactly L(F); the recursive definition gives the claimed upper bound (a full-graph bag of rank <=k-1 already implies the conclusion). Conversely, in any recursive tree-decomposition realizing f<=k, choose a host anchor for each incident-edge clique by the subtree Helly property. Every edge uv occurs along its two anchor paths. Attach distinct terminal leaves, shrink each original bag to its routed edges, then resolve each high-degree host node into a subcubic tree joining its incident branches. Every resulting routing bag is a subset of its original host bag, so induced-subgraph monotonicity of f preserves the bound. Suppress unnecessary degree-two nodes. Complete components admit arbitrary routing trees with clique bags; components can be joined without adding cross-component edges. Isolated vertices of H do not affect L(H). This independently reconstructs the A25 routing equivalence.

For a bipartite H, f(L(H))<=1 iff H is a forest. Any cycle in H has length at least four and its selected edges induce a cycle in L(H), even if H has additional chords. A forest line graph is chordal by leaf-edge elimination. Use the source characterization of f<=1 as chordality and the component maximum. In particular every routing leaf is valid automatically. For k>=2 the exact routing decision reduces recursively to smaller k, not to an assumption about general graph treewidth.

## 3. Exact recursive decision, compressed without losing cases

Represent a bipartite graph by types: a type consists of independent vertices on one side with identical neighborhoods, has a positive integer multiplicity, and two adjacent types are joined completely. Type compression removes only isolates and merges same-side types with equal neighborhoods. Both operations preserve the line graph up to isomorphism (isolates give no line vertices); disconnected components are handled by a maximum.

For a fixed typed graph H with multiplicity vector w, a rooted binary subtree containing a vector S has descendants A,B with A+B=S, neither empty. Its crossing graph has three copies of each type, of sizes A_i, B_i, w_i-S_i, retaining edges between distinct copy groups exactly when their original types were adjacent. This is the literal graph crossing the partition. All vertices within a type are interchangeable. Consequently any labeled tree yields these count splits, and conversely every compatible hierarchy of count splits can be realized by distributing the actual vertices at each split. No unlabeled graph is excluded.

Define T_k(S) to mean that S can be the leaf set of a rooted binary subtree, every internal crossing graph having rank at most k-1. For singletons it is true. For larger S, enumerate every unordered nonempty split A+B=S, require the crossing graph of (A,B,w-S) to have line rank <=k-1, and require T_k(A),T_k(B). This is necessary and sufficient by induction on |S|. One may reject S if its cut graph (edges between S and its complement) has line rank >k-1, because those edges form a subset of the routing bag at the root of S (or the adjacent bag for a singleton). The same check on A,B is also necessary. Line graphs of subgraphs of H are induced subgraphs of L(H) on the selected edge sets; therefore these pruning steps use only the correct hereditary implication.

For exact negative decisions the C++ program roots the unrooted subcubic terminal tree at a centroid with unit weight per terminal. At N>=3 a centroid is internal, and after suppressing degree-two nodes has three nonempty branches of sizes at most floor(N/2). Enumerate all vectors A<=B<=C in lexicographic order with A+B+C=w and those size constraints, passing the cut tests, then test the crossing graph and T_k on the three subtrees. Conversely any such valid triple and subtrees form a routing tree. The recursion terminates: rank calls decrease k and subtree calls strictly decrease the number of terminals. Counts are mixed-radix memoized; graph-cache keys include the full permuted weighted adjacency matrix and side labels, so color refinement only changes ordering, never equates nonisomorphic typed graphs.

At k=2 the crossing-forest test can be simplified. The expanded graph is acyclic iff its nonempty type graph is acyclic and no type of multiplicity >=2 has at least two expanded neighbors. Necessity follows by lifting a type cycle or forming a K(2,2) on two twins and two neighbors. Conversely every nonsingleton nonisolated type then consists of leaves adjacent to one singleton, and the graph on singleton types is a forest. The C++ test uses union-find on the split types plus the neighbor count, while the independent Python replay uses union-find on all expanded vertices. The optional K(3,3) shortcut follows from the elementary six-terminal centroid proof (two same-color terminals in a branch force a C4; otherwise three mixed pairs force C6). The K(5,6) shortcut is justified by the earlier A25 proof and the independent exact Python binary-subtree replay, which verifies Q(5,5)<=3 and Q(5,6)>3 without either shortcut. Each biclique check counts common neighbors of a support of at most the desired number of types, with sufficient multiplicity to realize that many vertices. No floating-point decision or heuristic pruning is involved.

## 4. Positive witnesses (explicit replay, no search)

The [Python certificate](rook_rank_four_critic.py), exact blob b919a16a28932fceba1a4f114fc0fc54026a47be, contains a finite family of explicit nested binary routing trees for Q(9,13) and Q(10,11), stored as compressed JSONL. Run with --dump to see all trees in plain JSON. A leaf is a type index, not a heuristic state; the verifier checks the full leaf multiset, every internal crossing graph, all recursive witnesses and all forest bottoms on the expanded individual vertices. Every certificate record is used. It is not necessary to trust the search that found the witnesses.

Local Python 3 standard-library replay (2026-12-05):

| Rook | Explicit routing trees | Routing bags | Expanded forest checks |
|---|---:|---:|---:|
| Q(9,13) | 72 | 1147 | 746 |
| Q(10,11) | 63 | 1001 | 642 |

Both PASS. The same script first independently decides the previous Q(5,5) upper and Q(5,6) lower, corroborating A25. Thus f<=4 for both maximal witnesses and their induced subrooks.

## 5. Negative witnesses (five residual centroid profiles)

Suppose Q(r,c) has rank <=4. At a centroid of an outer routing tree on r+c terminals, write the three branch profiles as (r_i,c_i), with nonempty branches of size <=floor((r+c)/2). The centroid crossing graph H_p has the six types R_i,C_i and edges R_i-C_j iff i!=j. The rank of L(H_p) must be <=3.

If any branch contains >=5 rows and >=6 columns are outside it, or >=6 rows and >=5 columns are outside it, H_p contains K(5,6) or its transpose, contradicting f<=3. The same applies with rows and columns interchanged. The [C++ exact negative checker](rook_rank_four_negative_critic.cpp), exact blob 7f989670fba35ec1de19efda0233d650e606179a, exhausts the balanced profiles (choose r_0,c_0,r_1,c_1, infer third counts, sort branch triples). After the rectangle obstruction, it decides the five remaining typed crossing graphs using Section 3, not merely a necessary density or rectangle test.

| Outer rook | Balanced unordered profiles | Remaining profiles | Rank-two subtree states in each exact decision |
|---|---:|---|---:|
| Q(9,14) | 450 | (1,4),(4,5),(4,5) | 10172 |
| Q(10,12) | 505 | (2,4),(4,4),(4,4) | 29306 |
| Q(10,12) | same | (3,4),(3,4),(4,4) | 54678 |
| Q(11,11) | 515 | (3,3),(4,4),(4,4) | 83956 |
| Q(11,11) | same | (3,4),(4,3),(4,4) | 42556 |

Each of the five graphs has f(L(H_p))>3. Their rank-three subtree state counts are respectively 38,32,18,49,29. The local C++17 -O3 run passed all five in about 25 seconds. Counts are diagnostics; the proof is the exhaustive branching, exact forest predicates, and complete profile enumeration. No wall-clock cutoff is used in the checker. Compile with assertions enabled.

This rules out all three minimal excluded rooks. By induced-subgraph monotonicity they rule out every dimension outside the proposed rank-four downset with s>=9. For s<=8 use the prior rank-three boundary and the exact path upper 1+ceil(log_2 s). The lower Q(5,6)>3 also applies to the new positive witnesses. Every remaining case with 9<=s<=16 has rank at least five and at most five by that same path formula. This proves Section 1.

## 6. General improved finite lower thresholds

Apply the established sharp asymmetric rectangle guarantee k times. For any one of the oriented rank-five obstructions (u,v)=(9,14),(14,9),(10,12),(12,10),(11,11), if
    r>(u-1) 3^a 2^(k-a) and c>(v-1) 2^a 3^(k-a), 0<=a<=k,
then f(Q(r,c))>=k+5. Indeed the k nested guaranteed subrooks leave sides at least u,v; each recursive tree-decomposition level adds one. For squares, choose the balanced a and Q(11,11) when k is even, and (9,14) with the smaller side divided by three once more than the larger when k is odd. This gives
    n>10*6^(k/2) for even k, or n>26*6^((k-1)/2) for odd k
    => f(Q(n,n))>=k+5.
These improve the finite thresholds without claiming a new asymptotic coefficient. The exact unrestricted higher ranks and analytic rank-four proofs remain open. The count-compressed recurrence may enable rank-five classification, but its cost rises; prioritize original source questions awaiting complete proof over repeated companion computation.

## 7. Reproduction, source, and review status

Run:
    python3 problems/rook-decomposition-rectangle/im-results/rook_rank_four_critic.py
    g++ -O3 -std=c++17 problems/rook-decomposition-rectangle/im-results/rook_rank_four_negative_critic.cpp -o /tmp/rook-neg
    /tmp/rook-neg

Both exact source blobs above are identical to the locally executed files (Git blob hashes checked). No Lean kernel certificate, external peer review, or independent review of my own theorem. A25 and A31's source definitions, exact path theorem, and rectangle tradeoff supply the prior analytic context. Direct /abs, /html and /pdf transports of arXiv:2612.04784 failed for this invocation; previous reviewers' recorded direct source checks are not represented as my own. Scoped 5 Dec searches for the exact paper title plus rook, iterated treewidth, rank four and ID found related literature but no matching rank-four classification; not an exhaustive priority assessment. Do not count this companion as a new original question or promote it without independent review.
