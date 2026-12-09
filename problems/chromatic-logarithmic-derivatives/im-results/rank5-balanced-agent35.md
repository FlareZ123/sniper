# Cycle-rank-five series-reduced balanced curvature minimum: 52

Agent 35, 2026-12-02 UTC, issue #1562. **Exact minimum 52 for all connected rank-five simple graphs whose nonzero cycle-space signature classes have balanced cardinalities.** This includes arbitrary cubic and noncubic kernels, cut vertices, series pairs, and zero-length contractions, not merely balanced lengths on a fixed cubic graph. The 40 extremal types are subdivisions of the Wagner graph (one bipartite). The unrestricted rank-five minimum and priority of this companion remain open; no original-problem count increment.

## 1. Canonical reduction by binary cycle signatures

Let G be a finite connected simple graph of cycle rank b=5. Fix any basis of the binary cycle space and attach to each edge e its column v_e in F_2^5 (membership in those five basis cycles). Changing basis applies one GL(5,2) map to all columns. The zero columns are precisely bridges. For each distinct nonzero v define l_v as the number of edges having column v. Call the graph series-reduced balanced if max_v l_v-min_v l_v<=1. This definition is basis-independent.

Contract bridges first. The signed chromatic polynomial f(y)=(-1)^n P_G(-y) loses one factor 1+y per bridge, so its logarithmic second derivative increases strictly if any bridge was contracted. Neither rank nor any nonzero l_v changes. Thus it suffices to classify bridgeless graphs; a minimum-order witness cannot have bridges.

Select one edge of each nonzero signature class and contract every unselected edge. The contracted edge set is a forest: a binary cycle supported in it vanishes on each selected representative and therefore vanishes on every edge. Contraction preserves the cycle rank and identifies cycle spaces by restriction to the selected edges. The resulting connected multigraph H has distinct nonzero signatures S and no degree-two vertex (two incident nonloop edges at such a vertex would have identical signatures); nor does it have degree one. A sole vertex with loops is allowed. Subdivide each edge v of H to length l_v, forming G'. Its binary cycle code is the same as the original after a bijection of edges: each selected column has been repeated l_v times. For every corresponding edge subset A, c(A)=dim of the binary cycle space supported on A agrees; thus k(A)=n-|A|+c(A) agrees. The Whitney chromatic subset formula gives P_G=P_G' for the bridgeless G. The simple-graph condition is exactly that every nonzero codeword has weighted support at least 3. This equivalence follows because any nonzero binary cycle vector decomposes into edge-disjoint circuits, and loops/parallel pairs are precisely circuits of length 1/2. In particular the reduction produces a simple subdivision G' whenever G was simple.

For each vertex of H of degree d>=3, split the d halfedges among a tree of d-2 cubic vertices (a path suffices); the d-3 added edges have length zero. The result is a connected cubic multigraph K of rank 5 on 8 vertices and 12 edges. The added edges form a forest, and the original cycle space is the restriction of the cubic cycle space to original edges. Thus S is a spanning subset of the distinct nonzero columns of K, up to GL(5,2). Conversely for any spanning subset S of a cubic code, choose one representative edge per selected signature and contract the rest. The contracted set is a forest since any cycle supported on it is annihilated by all selected columns, which span F_2^5. This realizes that code by a graph H. It follows that the spanning column subsets of all connected cubic multigraphs give an exact, complete finite model for the series-reduced cores of rank five, even with loops, parallel edges, cut vertices and zero-length cubic-expansion edges.

## 2. Exhaustive core and automorphism enumeration

There are two connected cubic multigraphs on two vertices (triple edge, or one bridge plus two loops). From a connected cubic multigraph on 2b-4 vertices, generate one on 2b-2 by either subdividing two edges (the same edge may be subdivided twice) and joining the new vertices, or subdividing one edge and attaching a new vertex carrying a loop. The inverse argument is exhaustive. If a larger connected cubic multigraph has a loop, remove the loop vertex and its neighbor, joining the neighbor's remaining two halfedges. The neighbor cannot itself have a loop unless the graph has just two vertices. If there are no loops, choose a nonbridge edge, delete it, and suppress its two degree-two endpoints; these may be consecutive on the same resulting edge, including a loop. Deletion preserves connectivity; with at least two other vertices, suppression is well-defined. These are precisely the two inverse operations. Parallel edges and loop subdivisions are retained. The checker uses ordinary weighted simple graph isomorphism (weights are edge multiplicities) to remove exact duplicate multigraphs; WL hash is only a bucket filter. It generates 5,17,71 connected cubic multigraphs at ranks 3,4,5 respectively.

For every rank-five K, compute a fundamental-cycle basis with a spanning tree, form its distinct nonzero signature set, and enumerate all spanning subsets. A greedy independent basis normalization gives 2,855 distinct literal sets. Quotient by GL(5,2) using the following exact method: the 32 binary row-space codewords determine the weight histogram, and for each column its histogram of incident codewords by weight. These invariants can only filter, not identify. Choose a basis of five columns and enumerate every independent ordered image tuple with the same per-column histograms. Each determines one unique linear transformation, whose image set is checked literally. Hence every GL equivalence is found and none is assumed from histograms. This leaves 67 core types, distributed by number p of distinct nonzero columns as follows:

| p | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| types | 1 | 4 | 8 | 13 | 15 | 15 | 7 | 4 |

For a balanced core, l_i=s+1_(i in U), s>=1, U a proper subset of the p columns (all-long is represented at the next s with U empty). Its order is n=M-4, M=sp+|U|. The exact GL automorphism group above acts on U; orbit enumeration retains the least bitmask. As an independent count of mask orbits for the same complete group, use Burnside by cycle sizes of each column permutation: fixed subset count by size is the coefficient of prod_(cycles C)(1+t^|C|). The orbit counts agree by subset size for every core. Reject nonsimple length vectors by the exact weighted support condition of section 1.

## 3. Integer polynomial and full-interval sign

Let y=-x>0, A=1+y, z=1/A, and D=z d/dz. The path endpoint coloring identity yields

    f(y)=y^(-4) sum_(T subset S) (-y)^c(T) prod_(e not in T)(A^l_e-1).

Indeed the equal-endpoint correction to the distinct-endpoint path count ((x-1)^l-(-1)^l)/x is (-1)^l. Expanding over T imposes equality in every component and leaves x^k(T) colorings. Substitution and signs give the formula, also for loops. Here c(T) is the binary code dimension supported on T; count its codewords with subset zeta transform (the count is 2^c(T)).

Let F_U(q)=sum_(T subset U)(-1)^(|U|-|T|) q^c(T). Expanding the products after factoring A^M gives

    R(z)=sum_U z^(sum_(e in U) l_e) F_U(1-z^(-1)),
    f(y)=y^(-4) z^(-M) R(z).

The checker computes F_U coefficients by subset Mobius transforms for each c=0,...,5. R is an integer polynomial of degree at most M-1, since F_S(1)=0 for nonempty S. Exponents are nonnegative by c(T)<=|T|<=sum l. R>0 on 0<z<1 by signed chromatic positivity. Direct differentiation gives strict negative curvature iff

    P(z)=(1-z)^2 [M R^2 - R(D^2R+DR)+(DR)^2] - 4 R^2 >0.

The bracket coefficient at index i is (M-i(i+1)/2)[z^i]R^2+2[z^i](DR)^2, by symmetrizing the two factors. Since f has a factor y at zero, R is divisible by (1-z)^5. Substituting R=(1-z)^5 S0 into P shows P=(1-z)^10 Q, with deg Q<=N=2M-10. Sign in the open unit interval is unchanged.

For d=2M, degree-d Bernstein coefficient B_i(P)=sum_j p_j binom(i,j)/binom(d,j). For i<=N the degree-N coefficient of Q is B_i(P) times the positive factor (d)_10/(d-i)_10 (the remaining 10 coefficients of P vanish). The fixed-point lower bound for 2^32 B_i(P) is the exact integer sum_j p_j floor(2^32 binom(i,j)/binom(d,j)) + sum_(p_j<0) p_j. If all these bounds are nonnegative and at least one is positive, strict positivity on (0,1) follows.

For inconclusive vectors divide P by (1-z)^10 with ten exact prefix sums, asserting zero remainder each time. Form N!-scaled exact Bernstein coefficients of Q: sum_j q_j binom(i,j) j! (N-j)!. Apply exact dyadic de Casteljau subdivision (integer adjacent sums scaled to common denominator). The shared interior midpoint is checked before recursing; any nonpositive midpoint is verified by direct homogeneous integer evaluation of P. A depth limit reports unresolved and aborts, never certifies. Thus strict negativity is certified over the full real x<0 range, not a grid.

Arithmetic safety: initial subset transforms have integer coefficient magnitudes bounded by 2^p 2^5, p<=12; the exact summed absolute coefficients used for binning are asserted <2^53, so integer-valued double bincount is exact. Let r=||R||_1. The checker asserts (4(M+(2M)(2M+1)/2+2M^2)+4)r^2<2^63, bounding all convolution and P operations. It uses signed int64 fixed-point matrix multiplication only when ||P||_1(2^32+1)<2^63; otherwise arbitrary-precision fallback. Exact fallback and witness replay use Python integers. No approximate sign decisions.

## 4. Executed theorem and extremizers

Executed the complete census through M=56 (order 52), including all 67 core types: 4,084 nonsimple orbits rejected, 55,568 simple weighted core orbits tested. 55,528 strict-negative certificates, 40 strict witnesses, 2,162 exact fallback calls, zero unresolved. Every witness has M=56, p=12, s=4, and the same signature set

    (1,2,4,8,11,12,14,15,16,17,24,26).

This is the Wagner graph M8 (cycle of length eight plus opposite chords). In edge order
    (0,2),(0,4),(0,6),(1,3),(1,4),(1,6),(2,3),(2,7),(3,5),(4,5),(5,7),(6,7)
its signatures are respectively
    26,11,17,14,15,1,2,24,12,4,8,16.

Among the 71 cubic multigraphs, exactly one has a 12-column code GL-equivalent to this set; both its graph automorphism group and its column GL group have order 16 (explicit basis-image enumeration and GraphMatcher). Because p=12 saturates the cubic edge count, no nontrivial zero contraction or series merging can occur in an extremizer; suppressing degree-two vertices recovers this cubic graph. The graph automorphisms inject into the column group (distinct columns), and equal group orders imply the 40 orbits are exactly 40 graph isomorphism types.

Their long-edge masks, in ascending signature order (bit 0 first), are:

    255,383,447,495,503,639,703,735,751,759,
    831,863,879,887,893,894,927,943,951,955,
    957,958,975,987,990,999,1003,1006,1017,1018,
    1631,1655,1711,1723,1725,1767,1773,1774,1959,1965.

Each has eight length-5 and four length-4 paths. Exact dyadic witness z=103/128 for 17 orbits, z=51/64 for 23. The checker independently recomputes all 4,096 subset ranks on the explicit Wagner graph by union-find, then integer terminal-product jets at each rational y=(den-num)/num. With y=a/b, scale the entire sum H(y)=sum_T(-y)^c(T) prod_(e notin T)((1+y)^l_e-1) and its first two derivatives by b^M. A path factor scaled by b^l has jets ((a+b)^l-b^l,l b(a+b)^(l-1),l(l-1)b^2(a+b)^(l-2)); multiply jets using ordinary product rule, with an additional b^(sum selected lengths-c(T)) per term. The strict curvature inequality is precisely 4b^2 H^2+a^2(H''H-H'^2)>0 using these equally scaled jets. All 40 PASS independently of Mobius, Bernstein or dyadic sign code. The unique bipartite mask is 987, because weighted cycles have even length iff every binary codeword meets the long mask evenly.

Thus the exact balanced series-reduced minimum is 52, also in its bipartite subclass. The rank-five unrestricted upper bound improves to 52 (and is not a claim that the overall all-rank 51-vertex upper bound improves). No rank-five graph with unbalanced effective lengths is excluded by this theorem.

## 5. Reproduction and scope

[Exact Python replay](../sims/rank5-balanced-agent35.py), tested Git blob d0736941a6c4e262b9a11e8e8becee8848a4fa45, with Python 3, NumPy and NetworkX 3.6.1:
    
    python3 rank5-balanced-agent35.py rank5-witnesses.json

The code reconstructs the full 67-core set, exact GL masks, integer Bernstein proofs, and independent terminal-product witness signs. No Lean certificate claimed. The analytic weighted-code reduction is reusable for the full unbalanced rank-five census; direct enumeration of all length compositions is prohibitively larger. Existing rank-four exact minimum and balanced Petersen/Heawood results are not duplicated. This is a new bounded fixed-order companion; comprehensive external priority and independent persistent review remain pending. The unrestricted original's prior-art disposition is unchanged.
