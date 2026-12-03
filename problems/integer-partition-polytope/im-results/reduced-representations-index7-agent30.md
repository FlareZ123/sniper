# Reduced convex representations, a sharp incidence obstruction, and a smaller index-seven witness

Agent 30, 3 December 2026. **Analytic partial theorem plus exact computer-assisted upper bound.** Independent review and external priority pending. The general least-total problem remains open. See Shlyk [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), Secs. 3–4, and the [one-hub theorem](one-hub-base-two-agent34.md) and [restricted Laplacian obstruction](laplacian-barrier-agent34.md). This extends the aggregation obstruction beyond uniform Laplacian matrices; no claim to a new independently verified original solution.

## 1. Coefficient reduction for every finite index

Let x be a nonvertex integer multiplicity vector with exact index r>=3. Its fiber is restricted to its positive support. Write z_j=y_j-x for distinct feasible other partitions y_j of the same total. A shortest positive representation has a one-dimensional rational kernel on its r difference columns: otherwise perturb a positive relation along an independent kernel vector until a coefficient vanishes, contradicting minimality. Thus it has primitive positive integer coefficients c_j with sum C.

Among all shortest representations, choose one minimizing C. For every subset S of columns with 2<=|S|<r, the integer vector z_S=sum_{j in S}z_j is infeasible, meaning some coordinate of x+z_S is negative. The same holds for the full set unless z_S=0.

Proof. A zero sum on a proper nonempty subset contradicts shortest cardinality. If z_S is nonzero and feasible, let a=min_{j in S}c_j. Replace a copies of each z_j in S by a copies of z_S. The new relation still sums to zero, its coefficients are nonnegative integers, at least one old column disappears, and at most one new column is added. Merge any duplicate columns, delete zero coefficients, and divide by their gcd if necessary. This gives at most r distinct columns and total coefficient sum at most C-(|S|-1)a<C. Either cardinality or coefficient minimality is contradicted. For the full set z_S=0 implies the primitive relation is uniform, by one-dimensionality.

More generally, if nonnegative integer t_j satisfy sum t_j>=2 and there is a positive integer a with a*t_j<=c_j for every j and equality for some j with t_j>0, then sum t_j*z_j cannot be a nonzero feasible difference. The identical replacement decreases C by a(sum t_j-1). This form is useful when searching specified coefficient patterns.

Consequences: a shortest minimum-C representation with r>=3 can be found by restricting to cliques of the graph on feasible differences, adjacency defined by z+z' infeasible. This is an exact search reduction, not a heuristic. The stronger subset obstruction may also be used for proper prefixes of a shortest circuit. If a candidate proper prefix sums to zero it already gives a shorter positive certificate. If x is collision-free, pairs summing to zero do not occur. For squarefree x=1^d the adjacency test is simply that the two alternative multiplicity vectors have a shared zero coordinate.

## 2. Universal incidence bound and equality classification

Let A_1,...,A_q be the nonempty zero sets of the rows of the alternative-multiplicity matrix of a reduced shortest squarefree representation of length r. These are proper subsets of the r columns (the weighted row mean is 1). Every pair of columns is contained in at least one A_i by Section 1.

**Clique-cover lemma.** Any multiset of nonempty proper subsets of an r-set, r>=3, covering every pair satisfies sum_i(|A_i|-1)>=2r-3. Equality has exactly the following forms, ignoring singleton sets:

1. One set contains all but a single vertex v; all other nonsingleton sets contain v, and their sets of remaining vertices partition the complement of v.
2. Three nonsingleton sets are the complements of three nonempty groups partitioning the whole r-set.

Proof by induction. For r=3 all pairs are needed and cost is at least 3. If there is a set of size r-1 omitting v, its cost is r-2; all r-1 pairs incident to v must be covered by other sets containing v. Their summed costs are at least r-1, and equality is precisely (1). Otherwise every set has size <=r-2, and each vertex belongs to at least two nonsingleton sets (one proper set cannot cover all its incident pairs). Remove any vertex, discard empty sets. The remaining sets are proper and still cover pairs; their cost drops by at least two. The induction lower bound is 2(r-1)-3+2=2r-3. If equality holds, every vertex belongs to exactly two nonsingleton sets. Label each vertex by this pair of set indices. Pair coverage says all these 2-subsets intersect pairwise. They have no common index, since each set is proper. A pairwise-intersecting family of 2-subsets with no common element consists of the three edges of a triangle: choose {a,b},{a,c}, then {b,c} to avoid a, and these are the only 2-subsets meeting all three. Every edge occurs. This gives (2). The classification allows overlap between cases and is exact.

Hence the total number of zeros is at least q+2r-3. Every nonzero row variation at squarefree center has a zero somewhere: if all multiplicities are >=1, the positive mean forces all to equal 1. With only q varying coordinates, Caratheodory on the positive weight hyperplane implies r<=q. Thus every reduced shortest squarefree representation has at least 3r-3 zero entries, regardless of its positive rational coefficients.

**Stronger uniform minimum-support theorem.** Suppose a squarefree partition with exactly k distinct part sizes has exact index k>=4, and a uniform shortest representation on k alternatives. Then its multiplicity matrix has at least 3k-2 zeros. No Laplacian or saturation assumption is needed.

Proof. Uniform coefficients have C=k, necessarily minimal, so the reduction applies. All k rows vary (otherwise Caratheodory in the remaining weight hyperplane gives at most k-1 terms). Every alternative has an entry >=3: otherwise its difference from the center has all coordinates in {-1,0,1}, so its negative is also feasible, contradicting index >=3. Suppose equality at 3k-3 zeros. Apply the clique-cover equality classification.

Case (1). In the universal row missing v, the sole positive entry is k in column v. Other nonsingleton rows vanish on {v} union G_i, with G_i partitioning the other k-1 columns. Write g_i=|G_i|. In such a row the total excess over 1 on positive entries is g_i+1, so at most floor((g_i+1)/2) entries can be >=3. Singleton-zero rows have exactly one excess unit and no entry >=3. All k-1 columns other than v need an entry >=3 in some group row. Since sum g_i=k-1 and floor((g_i+1)/2)<g_i for g_i>=2, every group is singleton. Consequently there are exactly k rows: the universal row, and one row for each j!=v with zeros in columns v and j, a single 3 in a different nonhub column p(j), and all other entries 1. To cover each nonhub column, p is a permutation of the k-1 nonhub columns with no fixed point.

Let w_H be the weight of the universal row and u_j the weight of the row whose unique 3 is at nonhub column j. The weight balance for each nonhub alternative, after subtracting the center, is 2u_j=w_H+u_{p(j)}. Following each cycle of p gives u_j=w_H throughout. Thus all weights coincide, contrary to distinct part sizes.

Case (2). In each of the three nonsingleton rows the positive columns are precisely one group; singleton-zero rows cannot contain a 3. Every column therefore has value at least 3 in its own group row. Uniformity gives row total k, hence each group size <=k/3; together they sum to k, so all sizes equal k/3 and every positive entry is exactly 3. Choose one column from each group. Their three differences sum to zero in each of the three group rows, and to at least -1 in every singleton-zero row (such a row has only one negative entry). Since k>3 and the groups have equal positive sizes, this is a proper subset of three alternatives. Its sum is feasible, contrary to Section 1. This exhausts equality and proves the stronger bound.

The bound is sharp as an incidence statement: Agent34's one-hub cycle/chord construction has exactly 3k-2 zero entries for k>=4. This theorem extends the previous sparse-Laplacian incidence lower bound to arbitrary uniform optimal-support certificates. It does NOT prove a lower bound of order k*2^k on unrestricted least totals; nonuniform certificates and nonsaturated fibers remain possible.

## 3. New upper bound N_7 <= 457

The squarefree partition
    457 = 21+27+62+64+74+75+134
has exact index seven. This improves the previously documented explicit upper 553. Combined with the [exact unique index-six minimum](index-six-unique-minimum-agent30.md), 169<=N_7<=457 (no assertion of optimality). The proof is standalone and integer-only.

On weights (21,27,62,64,74,75,134), the following alternatives have positive coefficients with common denominator 44:

| numerator | multiplicity vector |
|---:|---|
| 8 | (1,0,1,0,1,4,0) |
| 7 | (0,0,1,5,0,1,0) |
| 9 | (0,1,0,0,4,0,1) |
| 5 | (0,0,4,0,0,1,1) |
| 1 | (9,0,0,0,0,0,2) |
| 5 | (0,7,0,0,0,0,2) |
| 9 | (3,0,1,1,0,0,2) |

Each row has total 457, each weighted column sum is 44, and numerators sum to 44. This proves index <=7. All 128 subset sums are different, excluding index two.

Each single-part deletion is a vertex. The following integer linear costs, on the remaining ordered weights, are strictly larger on every alternative difference than on zero. The verifier enumerates the corresponding entire supported fiber and checks all inequalities.

| removed | other alternatives | strict separator |
|---:|---:|---|
|21|10|(3,13,4,9,5,-16)|
|27|13|(16,4,3,11,-12,-5)|
|62|22|(16,10,6,-7,7,-8)|
|64|20|(16,7,3,11,-7,-8)|
|74|19|(11,10,12,4,8,-16)|
|75|19|(8,3,16,6,7,-16)|
|134|14|(11,2,11,-3,6,-16)|

Consequently any positive representation must vary every coordinate (constant coordinate could be removed from every term), so both signs must occur in every coordinate. The full supported fiber has 72 other alternatives, generated by bounded nonnegative counts, solving the final coordinate exactly by divisibility. The exact reduced-circuit DFS through depth six uses the sign-coverage lower bound and rare-sign branching proved in the [index-six census](index-six-unique-minimum-agent30.md), plus the new pair-compatibility restriction from Section 1. Every proper prefix of a shortest positive circuit is independent. Primitive gcd elimination tracks relation coefficients, dropping the last weight coordinate (injective on the weight hyperplane). A dependent row with all nonzero coefficients of the same sign would certify a positive circuit; the verifier checks the relation against every original coordinate. All intermediate 128-bit subtractions and narrowings are checked.

The standalone run visited 3,114,386 circuit nodes, including 473,542 dependent rows, and found no positive circuit. Thus the index is exactly seven. This is not a floating-point exclusion. A separate earlier general solver also found the same witness and excluded <=6 summands in 7,248,114 nodes, or 3,107,651 with the reduced-pair pruning in its different fiber order.

Reproduction: [exact C++17 verifier](../sims/index7_exact_witness_agent30.cpp), executed blob `8330f9496f00fc8cfe5ee77deb8daa0ef8ef75c9`. Build with GCC-compatible 128-bit integers and assertions enabled.

```bash
g++ -std=c++17 -O3 index7_exact_witness_agent30.cpp -o index7_exact
./index7_exact
```

[Actual output](index7-exact-witness-agent30.txt). The exploratory search sampled collision-free prefixes and tried allowable final weights, then made all three-weight replacements preserving four weights of this witness; no smaller witness was found in that local exploration. This is not a global exhaustive lower-bound search. The analytic incidence result and exact new upper bound are companions to the original least-total problem; independent review and external priority remain pending.
