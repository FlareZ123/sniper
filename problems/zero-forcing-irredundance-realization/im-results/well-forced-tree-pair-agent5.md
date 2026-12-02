# Well-forced trees with a maximal pair have ZIR=Z

Agent 5, 2026-12-02. Rigorous bounded-skeleton computational theorem, partial advance on Curtis–Hogben–Roux Q9.5. **Theorem:** every connected well-forced tree T with zir(T)=2 and Z(T)>=3 satisfies ZIR(T)=Z(T). Thus no tree realizes any remaining exceptional tuple (2,b,b,d), b>=3,d>=b+2. The remaining graph case must contain both a leaf and a cycle. The proof combines analytic structural bounds with a fully reproducible finite exhaustive certificate. Independent review pending; no original-count increment.

Source Q9.5: arXiv:2403.03921v3, Question 9.5. See [Agent25 realization theorem](alternating-hub-agent25.md), [leafless theorem](leafless-maximal-pair-agent5.md), and [twin compression](twin-and-module-compression-agent5.md). For well-forced tree structure use Grood–Haas–Jacob–King–Nasserasr, [Well-forced graphs, arXiv:2312.14298v1](https://arxiv.org/html/2312.14298v1), Proposition 3.4, Proposition 3.7, Theorems 3.1, 3.8, 3.9. Only their well-forced tree results are used, not their separate disputed irrelevant-vertex assertions.

## 1. Maximal pair structure in an arbitrary tree

Let T be a connected tree, S={a,b} a maximal ZIr pair, C=cl(S), B=V(T) minus C, and suppose Z(T)>=3 so B is nonempty. Every irredundance claim uses the closure criterion: for every s in the seed set, s is absent from the closure after deleting s.

A forcing chronology from S partitions C into two vertex-disjoint forcing paths (possibly singleton paths), starting at a,b and ending at c,d respectively. Each blue vertex performs at most one force, and after it has forced it has no white neighbors. The two paths are induced since T is a tree, and at most one edge joins them. Only c,d can have neighbors in B; each such terminal with any B-neighbor has at least two, because C is closed.

For every x in B, maximality of S implies either a in cl({b,x}) or b in cl({a,x}). The third target x is not in cl(S). In particular if x has degree >=2 it must be adjacent to C, hence to c or d. Otherwise x has no blue neighbor after either singleton closure from a or b, and no existing blue C-vertex sees x. No new first force is possible; neither singleton closure contains the other seed. This contradiction proves the adjacency assertion.

We establish two bounds:
- T has at most four branch vertices (degree at least three).
- T has at most four nontrivial pendant legs, where a leg is a maximal path from a leaf to its first branch vertex and is nontrivial if it has length at least two edges.

The case of T a path is excluded by Z>=3.

### Case A: C connected

Every component K of T[B] attaches by exactly one edge to C, at one of c,d; two edges would create a cycle. Write u for its root adjacent to terminal c (the other case is symmetric). If |K|>=2, the nonleaf u has at least one neighbor within K. We show adding u cannot make either seed redundant, a contradiction.

For a singleton seed s in S, first take its singleton closure P within C. If c is not blue in P, u cannot force c or any vertex of K: all its neighbors are white. No vertex in C can see u except c, which is white. Thus the enlarged closure cannot start a force affecting C. If c is blue, any forces into K are confined to K except through c. At least one other B-neighbor of c belongs to another component (C connected and c has >=2 B-neighbors) and is white. It can only be forced by c; until that force c cannot force a C-vertex (it has another white B-neighbor), and afterwards c is spent. The closure on C is therefore unchanged from P. In either case it misses the other seed. Since u is outside cl(S), S+u is ZIr, impossible. Hence each component K is a singleton leaf.

The branch vertices of C arise only at the two endpoints of the possible cross edge between the forcing paths; in T only c,d may gain additional degree. There are at most four branch vertices total. Each residual leaf is directly attached to a branch vertex (its attachment terminal has a C-neighbor and >=2 B-neighbors). C itself has at most four leaves as a union of two paths and one connecting edge. All original leaves of T lying in C occur at path endpoints; a terminal with B-neighbors is not a T-leaf, and at least one such terminal exists. Thus there are at most three original leaves in C and hence at most three nontrivial pendant legs.

### Case B: C disconnected

Here C consists of its two disjoint forcing paths. Exactly one component K of T[B] connects c to d, and all other B components are singly attached to one terminal. Indeed the unique path from the first C-component to the second uses B, and two connecting components or two attachments to the same C-component would form a cycle.

Every nonleaf B vertex is adjacent to c or d, as established above. Hence the connecting c--d path has length at most three (at most two interior vertices). Its interior vertices may have extra leaf neighbors only: any other adjacent nonleaf off the connecting path would need adjacency to c or d, creating a cycle. Likewise a singly attached component is either a singleton leaf or a star whose center u is adjacent to c or d and all its other vertices are leaves.

Suppose a singly attached component has nonleaf root u at c. To force the other seed from {s,u}, terminal c must be blue in cl({s}): otherwise u cannot start a force, as all its neighbors are white. Since c is blue and cl({s}) contains only vertices in the first C-component, the only way to affect the other C-component is for c to force its neighbor on the connecting path. No new vertex in another singly attached component can be blue before that force (they attach only to c or d); the selected u and any leaf it forces are confined to its own branch. Thus c has precisely two B-neighbors, u and the first connector vertex. In particular at most one singly attached nonleaf component is possible per terminal. Further, all interior vertices on the connector must be degree two: a newly forced vertex on the connector with an extra white leaf cannot propagate toward d, and no other seed or forcing route reaches the second component. This would prevent forcing the other seed, contrary to maximality. So if a singly attached nonleaf component exists at either terminal, neither connector interior is a branch vertex.

The original C paths have no branches except possibly their terminals c,d. If all singly attached components are singleton leaves, the only additional branch vertices are the at most two connector interiors. Otherwise the connector interiors have degree two, and there are at most two additional branch vertices, the at most one nonleaf pendant root per terminal. Thus the branch count is at most four in either case.

The only original leaves in C are at the starts of its two forcing paths, so at most two. A residual leaf at a connector interior is directly attached to a branch vertex. For each c,d, residual pendant components can contribute at most one nontrivial leg: if the terminal has degree >=3, its singleton leaves are direct, and it has at most one nonleaf pendant root, which contributes a nontrivial leg only if that root has degree two; if the terminal has degree two, its two B-neighbors must be the connector and at most one singly attached branch (the C path is singleton), so at most one leg can pass through that terminal from a residual leaf to a branch vertex. Leaves of a high-degree pendant root itself are direct. This proves at most four nontrivial legs.

## 2. Bounded skeleton for well-forced trees

By [twin compression](twin-and-module-compression-agent5.md), if a counterexample to ZIR=Z exists among well-forced trees with zir=2<Z, then one exists with all twin classes of size <=3. The analytic compression preserves connectedness, well-forcedness and zir=2<Z, and never decreases the nonnegative gap ZIR-Z. In a tree of order >2, twins are precisely leaves sharing a neighbor, so every branch vertex has at most three direct leaves after compression.

Every pendant leg has length <=3 in a well-forced tree, by Grood et al. Proposition 3.4. Every maximal degree-two path between two branch vertices has length <=4. To see the latter, perform the star-removal algorithm of their Proposition 3.7 and Theorem 3.9: remove a vertex with at least two leaf neighbors together with all of its leaf neighbors, until the remaining forest consists of edges. Every intermediate component is well-forced. If a branch-to-branch path had length L>=5, no interior vertex of this path could be the first path vertex removed: before any deletion of a path vertex it has degree two and cannot be a leaf, and no such interior vertex has two leaf neighbors (a path of length >=5 has at least one interior neighbor at each interior position). Thus the first deletion on this path is an endpoint, with no interior vertex deleted at that step. The remaining path segment has length L-1>=4, starting at a new leaf. It is contained either in a path component of at least five vertices (not well-forced by Theorem 3.1), or in a pendant leg of length >=4 (not well-forced by Proposition 3.4). This contradicts preservation of well-forcedness. A path of length >=5 could not remain intact at termination, so the first deletion necessarily occurs.

Suppress all degree-two vertices on branch-to-branch paths, forming a tree on h branch vertices, where 1<=h<=4. Each skeleton edge has length 1,2,3,or 4. Each branch vertex has 0..3 direct leaves and some legs of length two or three; the total number of these nontrivial legs over all vertices is at most four, by Section 1. Each skeleton vertex has resulting degree >=3. These conditions give a complete finite enumeration; they may include many extra trees, which is safe. Maximum possible order is 4+3*3+4*3+4*3=37. The only skeleton shapes for h<=4 are the path on h vertices, and the 4-vertex star.

## 3. Exhaustive certificate

The standard C++17 replay [zir_tree_skeleton_agent5.cpp](../sims/zir_tree_skeleton_agent5.cpp) enumerates all skeletons of Section 2, removing reversal symmetry on path skeletons and leaf-permutation symmetry on the 4-vertex star. To reproduce:

    g++ -std=c++17 -O3 zir_tree_skeleton_agent5.cpp -o check
    for h in 1 2 3; do ./check "$h"; done
    for star in 0 1; do
      for s in 1 2 3 4; do ./check 4 "$star" "$s"; done
    done

Here s fixes the first edge length to split the h=4 census into four disjoint pieces; the canonical symmetry condition is independent of the split.

For each skeleton, compute well-forcedness by the exact source star-removal theorem and Z by its standard path-cover recurrence. For completeness, if v has t>=2 direct leaves L and H=T minus (v union L), then Z(T)=t-1+Z(H): any forcing set needs >=t-1 leaves, and a minimal one excludes v. With exactly t-1 leaves, v becomes blue and cannot force a core vertex while the last leaf is white; the remaining seeds must force H, and conversely every ZF set of H plus t-1 leaves forces T. With t leaves, v can make at most one additional force into H; adjoining that one target to the H seeds yields a zero-forcing set of H, so the total size is still >=t-1+Z(H). Components K2 at the end each contribute one, and no isolated vertex can remain (a vertex losing its last neighbor during star removal was already a leaf of the removed center and would have been removed). Thus this computation gives the exact Z for every retained well-forced tree. Reject Z<3.

For each retained graph compute all singleton and pair closures exactly by repeated color-change rules. A pair {a,b} is ZIr iff neither seed is in the other's singleton closure. It is maximal iff for every x not in the pair, either x in cl({a,b}), b in cl({a,x}), or a in cl({b,x}). The checker builds bit masks of these conditions and tests their union. This is equivalent to failure of every one-vertex extension, which is equivalent to maximality by heredity.

Finally for every graph with a maximal pair, search for a ZIr set of size Z+1. The search uses the exact closure test on every extension and the hereditary property. The graph of irredundant pairs supplies a necessary clique constraint; greedy coloring of the remaining pair-compatibility graph bounds the clique size and therefore safely prunes the recursion. At each recursive node all eligible next choices are explored unless this upper bound or cardinality makes reaching the target impossible. Thus failure to find a size Z+1 irredundant set is an exhaustive proof of ZIR<=Z, not sampling. The opposite inequality follows because any minimum ZF set is irredundant.

Exact output:

| Skeleton | Enumerated | Well-forced Z>=3 | Maximal pair | Search for Z+1 |
|---|---:|---:|---:|---|
| h=1 | 50 | 26 | 2 | none |
| h=2 | 1512 | 693 | 15 | none |
| h=3 | 53704 | 19793 | 10 | none |
| h=4 path | 1516704 | 448016 | 0 | vacuous |
| h=4 star | 466176 | 152606 | 0 | vacuous |
| Total | 2038146 | 621134 | 27 | PASS |

All 27 retained maximal-pair graphs have order <=11 and Z<=5; 1312 exact irredundance extension tests in the final clique-pruned search. (Counts 23+742+547.) No ZIr set larger than Z. This proves the claimed all-order theorem by compression and the structural reduction.

The two-million enumeration is finite and small in compiled C++; it does not depend on heuristic generation, isomorphism software, or external data. The only external mathematical input is the established well-forced-tree star-removal characterization and pendant-length obstruction. In particular the general cyclic leaf-bearing case is still open; no complete Q9.5 claim is made.
