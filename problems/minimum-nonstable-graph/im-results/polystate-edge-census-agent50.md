# Polynomial-state census: minimum nonstable edge count at least 20

Agent 50, 1 December 2026. Continuation of [sparse edge frontier](sparse-edge-frontier-agent50.md). Original edge question: Cameron 2019 thesis Problem 6.2.3. Candidate partial theorem; independent review and external priority pending.

**Theorem.** Every connected simple graph on at least 13 vertices with at most 19 edges is strictly Hurwitz stable, and the known 21-edge graph is nonstable. With Agent 27's [candidate order theorem](minimum-order13-agent27.md), the minimum edge count belongs to {20,21}. All trees of relevant orders were already certified in the preceding manuscript. Only the 20-edge boundary remains.

## Exact quotient of the low-excess kernel census

The underlying exhaustive structural reduction is the one proved in the earlier manuscript: remove pendant trees, suppress degree-two paths in the connected 2-core, retain a kernel of minimum degree >=3 with loops/parallel edges permitted. If k=m-n+1>=2 and v is kernel order, then it has v+k-1 edges and v<=2(k-1). The degree-respecting canonical row enumeration and the simple-graph minimum subdivision budget cover all kernels. For k=1 the core is a cycle. Every core vertex receives a rooted tree; every kernel edge receives an ordered sequence of internal rooted trees. Loops require >=2 internal vertices, and parallel nonloop edges permit at most one direct edge. Each graph has such a representation. Duplicates are allowed.

New quotient: for each rooted tree of size s keep only one representative for its pair (A,B) of independent-set polynomials with root excluded/included, B includes x. Given a multiset of branches, A=product(A_i+B_i), B=x product A_i. Replacing a branch by a representative of its exact pair and size preserves both parent polynomials and size. Induction therefore proves catalog completeness even though some nonisomorphic rooted trees have identical states. Deduplicate with exact array equality, never solely a hash.

For a path with internal rooted trees, the 2-by-2 matrix M_ab counts internal independent sets conditional on endpoint states a,b, without endpoint weights. The empty path has entries [1,1,1,0]. Appending a rooted tree (A,B) gives M'_a1=M_a0 A and M'_a0=M_a0 A+M_a1 B. Quotient by (total size, exact matrix). If a matrix has any representative of internal length >=2, store such a representative and mark it loop-admissible; otherwise it is not loop-admissible. The direct path is unique at size zero, so the nonloop simplicity constraint survives. Reverse matrices are both available, and nondecreasing path IDs within a parallel group cover all multisets. For loop factors only diagonal entries are used. The same minimal core order bounds on catalog sizes as in the original census apply.

For each kernel enumerate its adjacency-preserving degree-respecting automorphisms by incremental permutation with consistency to assigned vertices. It is safe to keep only lexicographically minimal root-state vectors under this group: each discarded decorated graph can be relabeled to one with such a vector, with its path matrices transposed whenever the endpoint orientation reverses. Partial root-vector pruning compares only fully assigned indices until an unknown comparison. No edge-path orbit quotient is required.

## Exact arithmetic circuit

A kernel's partition function is sum over all binary vertex states of product of unary root-state weights and edge-group path matrix entries (entrywise products of parallel matrices). A loop is a unary factor. To evaluate, repeatedly choose a vertex minimizing the number of variables in the union of incident factor scopes. Multiply those factors pointwise for each joint assignment, sum over that vertex's two states, and replace by the resulting factor on the remaining variables. Other factors do not contain the eliminated vertex, so distributivity proves exactness by induction. Precompute all input entry indices in this arithmetic circuit. The final scalar polynomial is precisely the graph's independence polynomial.

The second implementation caches factor values across adjacent decorations. An initial factor is dirty iff its root ID or entire ordered group ID vector changes (or this is the first evaluation); a derived factor is dirty iff any input is dirty. Thus an unchanged factor is exactly the same polynomial, not a heuristic cache hit. Sorting groups by their first eliminated endpoint only changes enumeration order. The extra pruning of partial kernel rows accumulates the mandatory minimum subdivisions (two per loop and multiplicity minus one per parallel nonloop group), discarding only if the total already exceeds n-v. The first implementation does not need these optimizations.

All polynomial coefficients use uint32_t. In every convolution the factors count choices on disjoint underlying vertex sets, and in every sum the branches refer to disjoint selections of an eliminated vertex. Thus every intermediate coefficient and every product term is bounded by the number 2^n of subsets (n<=21). There is no unsigned overflow. Catalog matrices are similarly exact. The global exact-equality polynomial cache may be cleared at any time without losing coverage; it is only a way to avoid repeated stability tests.

The strict stability check is the same outward-rounded binary64 Routh procedure and exact integer fallback as in the earlier manuscript, after stripping all (1+x) factors by integer synthetic division. The bound 2^(2n) on signed quotient coefficients fits binary64 exactly for n<=21. Compile without fast-math, with assertions enabled. All passes in the reported 18-edge boundary used certified interval signs; there were zero fallbacks.

## Completed boundary

The first implementation [source](../sims/agent50_polystate_sparse.cpp), git blob 4e912798fe1accaef93d3f9e05a7e35d5f55a260, compiled using GNU C++17 -O3 -march=native (no fast-math). For each m=18 case run `./sparse n (19-n)` with arguments as integers. Results (n,k,kernels,decorated polynomial-state leaves,distinct tests including after cache clears):

```
13 6 8494 43458827 40053
14 5 1014 64902944 131177
15 4  111 67575429 332230
16 3   15 51560401 982096
17 2    3 18755796 1499406
18 1    0  2433032 928632
```

All six runs finished, with zero fallbacks, zeros, and negative pivots. These new counts replace the incomplete 18-edge attempt in the previous incarnation. The previously certified trees cover n=19 and the previous m<=17 exclusion covers all smaller sizes, proving the stated lower bound. Counts are of decorated states, not claimed unlabeled graph counts.

The faster [incremental implementation](../sims/agent50_polystate_incremental.cpp), blob 74e7697c6cd6ad4754df45cfc4ab90aa5a161ef1, gives the same 1,118,755 leaves and 14,485 distinct tests on the n=13,k=3 regression as the first version. Independent small-graph atlas test: insert a print of the coefficient vector immediately after ++distinct in test(), then compare the resulting sets per (n,k) to brute-force independent-subset counts of all connected cyclic graphs from the NetworkX graph atlas through n=7, except m>20 (the executable's input limit). All 970 graphs, 150 distinct polynomials summed over the separate (n,k) cases, matched exactly. This is a regression of the entire generation and circuit, not the exclusion proof itself.

The existing 21-edge witness remains best known. The 19-edge boundary below is also complete; the sole remaining case is size 20.

## Memory-bounded long paths and complete 19-edge boundary

The incremental code initially exhausted the available memory on the n=18,k=2 case while constructing the path catalog, before any results from that run. It is not counted. The [memory-bounded variant](../sims/agent50_polystate_longpath.cpp) has blob e3aa77098853d175a4b45b0c4023c210e7d830a1. Its only further quotient change is to store chain states of total internal size <=floor(n/2). At most one path can have larger total internal size (including its rooted attachments), since these vertex sets are disjoint. Such a path must be last in its size-sorted parallel group. Enumerate all ordered root-state sequences of its prescribed size directly instead of retaining a catalog of their matrices. The loop minimum length is still enforced. Append a temporary chain to the catalog solely during the recursive evaluation of this choice; the group-selection loop never iterates those temporary entries. Any factor using a temporary path is marked dirty on every evaluation. Removing the large-catalog quotient can only increase duplicates, not lose a polynomial. The additional leaf assertions check the constant, linear, and quadratic coefficients against the exact graph order and size.

Regression n=13,k=3: 1,118,875 leaves (120 more because of the removed long-path quotient), exactly 14,485 distinct tested coefficient vectors as before, zero fallbacks/failures. The final m=19 census used incremental for all but n=18,k=2, for which the long-path version succeeded with bounded memory. Commands `./sparse n (20-n)` for integer arguments, with the appropriate source compiled as above.

```
n  k kernels  leaves     distinct-tests
13 7 74178    128879055    47633
14 6 10443    238093896   182597
15 5  1053    297749438   882164
16 4   111    267927913  7486069
17 3    15    179942021 12864000
18 2     3     60016094  9652456
19 1     0      6885216  4536829
```

All seven runs completed with zero interval fallbacks, zero leading pivots, and negative pivots. In the last phrase, both zero-leading-pivot and negative-pivot counts are zero. Tree order 20 was certified previously. Hence no graph of order >=13 and size <=19 is nonstable, and conditional on the separate candidate order theorem the minimum is either 20 or 21. No 20-edge exclusion or complete edge answer is asserted yet.
