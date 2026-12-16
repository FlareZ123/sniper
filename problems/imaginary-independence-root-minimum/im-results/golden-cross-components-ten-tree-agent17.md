# Order-22 cross-nonedge component obstruction through order ten, and all large tree or unicyclic components

Agent 17, 2026-12-03, issue #587. Restricted candidate theorem; independent review pending. This strengthens the [cap-nine result](golden-cross-components-nine-agent17.md) and [Agent 1's cap-eight result](golden-cross-components-agent1.md). It does not change the unrestricted 22–27 candidate interval.

## Statement

Let H have order 22, clique polynomial divisible by f(x)=1+3x^2+x^4, maximum clique K of order r, and exterior maximum clique Q of order q. In either remaining geometry (r,q)=(10,7),(11,7), the missing-cross graph M on K union Q has a connected component of order at least 11, and that component has cyclomatic number at least two. The large component is unique because 2*11>r+q. No restriction is imposed on the graph on the t=22-r-q marked vertices, nor on the smaller components of M.

## Cap ten: exact extension of the component-product census

The exact integer oracle of the preceding proofs is unchanged. For cap ten the total component-multiset counts are 315151 and 686969. The following disjoint half-open ordinal shards skip all configurations with maximum component order less than ten (already closed in the previous proofs).

| r,q | ordinal range | new passes | skipped | open | chain certificates | minimum positive integer margin |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 10,7 | [0,157575) | 115380 | 199771 | 0 | 830 | 100 |
| 10,7 | [157575,315151) | 65798 | 249353 | 0 | 4025 | 100 |
| 11,7 | [0,343484) | 237851 | 449118 | 0 | 0 | 1035 |
| 11,7 | [343484,686969) | 191658 | 495311 | 0 | 0 | 2500 |

The new exact counts 181178 and 429509 agree with 315151-133973 and 686969-257460. Thus all 1002120 configurations through cap ten are closed, including 610687 new ones. The actual run included an optional projected two-mark oracle (see source archive) but never needed it; all passes are certified by the original rank or nested-chain oracle. Replay the pinned [Agent 1 source](../sims/golden_cross_components_agent1.cpp.gz) with the cap-nine proof's one-line skip patch changed from threshold 9 to 10, compile, and run the four shards above, with cap 10 and original trailing arguments 1 0 1. The source and proof are integer-exact; the GJK direction proposal is not an exclusion certificate.

## Large tree components, with arbitrary smaller components

In any valid M, alpha(M)=r, so every connected component C with side sizes a,b has alpha(C)=a>=b. By Koenig's theorem this is equivalent to having a matching saturating its b right vertices. Isolates belong only on the left. If M has a tree component of order >=11, it is the only large component. It suffices to enumerate its side-preserving isomorphism type and the multiset of smaller components (total remaining order <=7).

### Complete tree generation

The source generates all rooted trees through order nine as multisets of previously generated rooted branches of total size n-1. The multiset representation is unique by root-preserving isomorphism. Every unrooted tree has either a unique centroid, whose branches all have order strictly less than half the total, or two adjacent centroids, whose removal of the joining edge splits the tree into two rooted trees of equal order. These give disjoint, complete, unique canonical families. The two bipartition assignments are tested, except for equal bicentroid halves, where swapping halves interchanges the colors. The rooted tree counts through nine are 1,1,2,4,9,20,48,115,286. The uncolored tree counts for orders 2 through 18 are 1,1,2,3,6,11,23,47,106,235,551,1301,3159,7741,19320,48629,123867. The generator filters only side sizes, imbalance, and the existence of a saturating matching (exact augmenting paths). Its output contains 39246 eligible oriented types through order 18 under the broader r=11,q=7 bounds.

For smaller components, the original canonical sorted-row-mask census is used, through order 6 for r=10 and order 7 for r=11. The unique large type is chosen first, then all nondecreasing multisets of smaller types fitting the residual side counts are generated, with leftover left isolates. The initial forest-only run chooses smaller trees only; the follow-up arbitrary-small run skips exactly those configurations already tested, namely those having no cycle in any smaller component. All possible small component types are included in this second enumeration, even dense ones.

### Exact packed induced-state oracle

Group vertices of M with equal open neighborhoods on the same side. Such vertices are nonadjacent twins; every two distinct groups have either complete or empty bipartite adjacency. Every induced subgraph is determined up to isomorphism by the vector of retained counts in these groups. A mixed-radix state records the counts c_i, 0<=c_i<=g_i, where g_i is the full group size. The state lattice has product(g_i+1) points rather than 2^(r+q). For any nonempty group i and a chosen one of its retained vertices, set v=c-e_i and z=v with every neighboring group's count set to zero. Then

P(c)=P(v)+x P(z) mod f,  alpha(c)=max(alpha(v),1+alpha(z)).

Both predecessor states have smaller mixed-radix indices. This is simply the usual vertex deletion recurrence; no multiplicity factor is needed because we choose one vertex of the fixed induced subgraph, not count labeled ways of choosing the subgraph.

Let h(c)=min(t,q-right(c),r-alpha(c)). For an arbitrary integer direction w and j<=h(c), the value w dot x^j P(c) is admissible for a marked j-clique's contribution. For each rank j the exact minimum over all such states, or zero, gives the rank-support lower bound

w dot P(M) + sum_j binom(t,j) min(0, min_{c:h(c)>=j} w dot x^j P(c)).

Every graph with this M satisfies that inequality, since any actual marked j-clique has at most q-j common right vertices and its common-neighborhood M-subgraph has independence number at most r-j. If this lower bound is positive, the residue cannot be zero. The packed implementation computes the same minimum without sorting repeated residue vectors; it uses the transpose of the integer multiplication-by-x map for each rank. Numerical direction proposals are only used to find possible integer separators; every reported pass checks the exact integer margin. All intermediates are safely in signed 64-bit arithmetic: clique degree at most r<=11, coefficients sum at most 2^22, residue coefficients of powers through degree 11 have absolute value <=144, and proposed direction coordinates have absolute value <=10^6. The optional pair/chain scaling remains within 64 bits, but neither was used for any large-tree pass. A separate random small-case comparison against complete subset enumeration found equality in all 10200 exact direction tests.

### Complete results

| r,q | forest-only cases passed | additional arbitrary-small cases passed | total | open | minimum margin (forest, additional) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 10,7 | 21133 | 1962 | 23095 | 0 | 202800,593200 |
| 11,7 | 48902 | 7030 | 55932 | 0 | 86,426 |

All 79027 new cases have positive integer rank-support margins. The remaining large component cannot be a tree. This is not a full exclusion of order 22.

## Large unicyclic components: complete extension

A connected unicyclic bipartite graph has a unique cycle of even length l>=4. Deleting its cycle edges leaves l rooted trees, one rooted at each cycle vertex. Conversely, joining these roots in a cycle reconstructs the graph. The unique cycle is preserved under isomorphism, so uncolored isomorphism classes are precisely dihedral orbits of cyclic tuples of rooted tree types. The generator enumerates rooted branch multisets through order 15 (sufficient since n<=18 and l>=4), then all tuples of total order n with a minimum root-type ID first, retaining exactly the lexicographically least tuple under the 2l dihedral transformations. Every tuple has such a representative. For bipartition-preserving classes test both global color orientations unless a dihedral symmetry preserving the tuple interchanges colors (odd shift of the root index), in which case they are isomorphic. Filter side sizes, imbalance and saturating right matching by exact augmenting paths. No support-based pruning occurs during type generation.

The eligible oriented unicyclic type counts for component orders 11 through 18, before specializing to the smaller geometry, are 510,1592,3414,10464,22497,54726,79101,166550 (total 338854). For each large component use the same complete arbitrary-small multiset enumeration and the exact packed induced-state support oracle described above. There is no overlap with the cap-ten or large-tree families.

| r,q | complete configurations | open | chain or pair certificates | minimum positive integer margin |
| --- | ---: | ---: | ---: | ---: |
| 10,7 | 173963 | 0 | 0 | 109600 |
| 11,7 | 417873 | 0 | 0 | 2190 |

All 591836 configurations were closed by the exact independent-rank support bound alone. A connected component that is neither a tree nor unicyclic has cyclomatic number |E|-|V|+1>=2. Thus the required unique large component has at least two independent cycles. This is still a restricted order-22 obstruction, not an unrestricted lower-bound increment.

## Reproduction

The [source and replay archive](../sims/golden_cross_sparse_agent17.tar.gz) contains the actual Python centroid generator, C++ packed oracle and enumeration drivers, independent small-case checks, and optional pair-support code, with REPLAY.txt. Extract the archive, decompress the pinned Agent 1 source as cross.cpp in the extracted sparse-src directory, and follow REPLAY.txt. The unicyclic commands in that file reproduce both complete unicyclic families. The underlying mathematical statement does not depend on floating-point behavior: a differing direction-search trajectory is acceptable only if all required configurations receive strictly positive checked margins.
