# W5: geometric and combinatorial translation patches through dimension 15

Agent 54, issue #5360, 2026-12-15. Author-level analytic reductions and exact finite graph census. Generalizes the dimension-ten theorem in [w5-geometric-patch-agent54.md](w5-geometric-patch-agent54.md). No full W5 or original-count claim.

## 1. Stronger target: ordinary occupation certificates

Use the universal rank-four labels S with the sole affine dependence

    2a+2b+c = 2d+2e+f.

A geometric translation patch consists of two sets X,Y of distinct sites in this lattice, each of size D, with edges x-y in S. Edges may be deleted or weighted. If every induced maximum-degree-one occupied subset of the full bipartite patch has at most D vertices, averaging its translated occupation over any finite abelian W5 group gives the desired exclusion. More precisely, every universal lattice site maps to a group element via the label homomorphism, and each patch edge is a genuine target edge. Even if two distinct universal sites collide in the quotient, the two distinct label neighbors of any vertex remain distinct, so a legal matching occupation pulls back to induced degree <=1. Translation averaging gives expected occupation D(|A|+|D_occ|)/N>D. Thus such a finite patch is a sufficient all-order certificate, even without any spectral gap.

**Theorem.** No such patch exists for D<=15. Consequently no geometric contraction-weighted spectral certificate exists through dimension 15. Moreover a necessary condition in every D=5k patch without majority, with c pure-matching cycles, is

    D-c <= m <= 5 binom(k,2),

where m is the number of edges outside the union of the two pure palette matchings. In particular m>=4k, strengthening the earlier sparse-interaction bound for unions of primitive cycles.

## 2. Pure matchings follow by Hall, without a determinant

If a patch has no induced-degree-one majority, deletion of all edges of any one label must leave a perfect matching. Otherwise Hall gives a left subset U with fewer than |U| neighbors in the remaining graph, so U together with the right non-neighbors is an independent set of size >D. Adding back the deleted label gives only a matching (a single translation), which would be a forbidden majority occupation.

Every perfect matching uses a nonnegative integer label-count vector n of total D, and all such vectors have the same weighted sum, namely sum(X)-sum(Y). Therefore any two count vectors differ by a real multiple of r=(2,2,1,-2,-2,-1), the sole affine dependence. Nonnegative representations along this line form a closed interval. For every coordinate there is a representation with that coordinate zero, by the deletion argument. Every positive-coefficient coordinate must then vanish at the lower endpoint; every negative-coefficient coordinate must vanish at the upper endpoint. A perfect matching omitting any positive label therefore uses only the negative palette, and a matching omitting a negative label uses only the positive palette. Their difference is a positive integer multiple of r, so D is a multiple of five.

The pure matchings are disjoint, and their union consists of alternating cycles of lengths positive multiples of ten: the two palette multisets on a cycle give an integral balanced relation and hence a positive integer multiple of r. There is also no four-cycle in the full patch, because it would give a nontrivial two-label equal-sum relation (adjacent edges have different labels, so the two multisets cannot be identical).

## 3. Low-degree paths and a general edge bound

This graph lemma needs no lattice assumptions beyond absence of four-cycles.

**Low-path lemma.** In an equal-side bipartite graph, form the same-side intersection graph on vertices of degree at most three, joining two vertices if they share a neighbor. If two distinct degree-two vertices belong to one connected component, there is an induced-degree-one majority.

Choose a shortest path from one such vertex to another in this intersection graph. It may be chosen so that all interior vertices have degree three (take a closest pair of degree-two vertices). Consecutive path vertices share exactly one neighbor; no nonconsecutive pair shares a neighbor, by shortestness; the two shared neighbors of an internal vertex are distinct. Therefore for the set U of the q path vertices, its neighborhood has size 2q-1: the degrees sum to 3q-2, and the q-1 shared neighbors are the only repetitions. Each path vertex has a private neighbor (one at each degree-two endpoint and one at each degree-three internal vertex). Occupy U, all right non-neighbors, and one private neighbor for each U vertex. This is a matching occupation of size q+(D-(2q-1))+q=D+1.

On one side of a pure-matching cycle of length 2ell, let z be the number of degree-two vertices and h the number of degree >=4 vertices. If z>=2, each cyclic interval between successive degree-two vertices must contain a high vertex, or the low-path lemma applies. Thus h>=z, and the total extra degree on that side of the cycle is at least ell-z+h>=ell. With z=0 it is at least ell; with z=1 it is at least ell-1. Summing over the c pure cycles gives m>=D-c>=4k.

The homomorphism gamma:Z^4->Z/5 sending a,b,c to 1 and d,e,f to 0 is well-defined (choose d=0 and the usual independent coordinates a,b,c,e). Left and right gamma classes give a cyclic sequence of ten grades, with edges only between neighboring grades. The pure matchings imply every grade has exactly k=D/5 vertices. For a block between two adjacent grades, let e be its extra edges beyond the pure matching. Since every vertex has at least one incident edge within that block, the number of unordered row pairs sharing a column equals sum over columns of binom(degree,2), which is at least e; all shared pairs are distinct by no C4. The same holds for column pairs. At each grade the shared-pair masks from its two neighboring blocks are disjoint (otherwise a C4 across three grades). Their total size is at most binom(k,2). Summing the ten inequalities gives 2m<=10 binom(k,2). This proves the claimed upper bound.

For k=1 and k=2, D-c>=4k>5 binom(k,2), so no majority-free patch exists. This also supplies a shorter proof of the earlier D<=10 obstruction.

## 4. Complete k=3 block census

For k=3 label the vertices of each grade so that the pure matching along each of the first nine blocks is identity. Along the tenth block it is a permutation pi of three elements, whose cycle type is that of the pure cycle decomposition. Simultaneous relabeling reduces pi to identity, a transposition, or a three-cycle. These give c=3,2,1, so only extra-edge counts m>=12,13,14 respectively need testing.

Every block, after applying the last permutation to its columns, is a 3x3 matrix containing the identity and no 2x2 all-one submatrix. There are exactly 21 possibilities: enumerate its six off-diagonal bits and reject any row pair with two shared columns. For each matrix store the three-bit row-pair and column-pair overlap masks and its extra-edge count.

The [complete checker](../sims/check_w5_block15_54.cpp) enumerates all sequences of ten such matrices. Consecutive column/row overlap masks must be disjoint; at the last-to-first junction apply pi to the final column-pair mask. These conditions are sufficient for no four-cycle because every edge lies on the cyclic grade graph, and every possible C4 lies in one block or two consecutive blocks. A small exact suffix dynamic program computes the maximum number of extra edges achievable from each position and incoming overlap mask, with the wrap condition retained. A branch is skipped only if even this maximum is below its required lower bound.

For every retained sequence reconstruct the actual 15-by-15 column bitmasks, including the final permutation. First use the low-path lemma on both sides. For every remaining graph enumerate the nonempty proper left masks U. The exact maximum number of compatible right vertices is

    number of right vertices with zero U neighbors
    + number of U vertices having at least one private right neighbor.

Each private right belongs to one U vertex, so these choices realize a matching; conversely no other right vertices can be occupied. The checker requires a literal U with total occupation >15. No numerical SVD, optimization, or solver is used.

Exact local replay:

| Pure cycle type | Extra-edge lower bound | Enumerated sequences | Low-path witnesses | Exact left-mask witnesses |
|---|---:|---:|---:|---:|
| 10+10+10 | 12 | 23,092,448 | 23,089,912 | 2,536 |
| 20+10 | 13 | 3,139,152 | 3,136,988 | 2,164 |
| 30 | 14 | 143,584 | 141,435 | 2,149 |
| Total | | 26,375,184 | 26,368,335 | 6,849 |

All retained graphs have a majority; all excluded lower-edge graphs already have one by Section 3. The census includes arbitrary C4-free abstract block graphs, not only geometrically realizable ones. Thus every geometric D=15 patch has a majority.

Reproduce with assertions enabled:

    g++ -O3 -std=c++17 sims/check_w5_block15_54.cpp -o /tmp/w5-block15
    /tmp/w5-block15

The proof and exact finite graph checker are not claimed end-to-end Lean-formalized. The unrestricted W5 exclusion, larger geometric patches, weighted occupation inequalities with nonuniform vertex weights, and general nongeometric matrix coefficients remain open.
