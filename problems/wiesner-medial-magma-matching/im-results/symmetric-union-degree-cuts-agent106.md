# Exact one-color/union symmetric degree cuts (Agent 106)

## Theorem
Let A,B be disjoint sets of sizes a,m. Allowed cells are AA (including loops), AB and BA, but not BB. Let H=(H_i) on A and q=(q_j) on B be nonnegative integer degrees, counting loops once. There is a symmetric binary matrix with this support and these row sums **if and only if**, writing H and q in descending order separately, for every 0 <= k <= a, 0 <= l <= m,
```
sum_{i<=k} H_i + sum_{j<=l} q_j
    <= sum_i min(H_i,k+l) + sum_j min(q_j,k).      (G)
```

**Necessity.** Count entries from the selected k A rows and l B rows into each column. An A column receives at most min(H_i,k+l), a B column at most min(q_j,k). Select the highest degree rows in each class.

**Sufficiency.** First ignore symmetry, but impose equal prescribed row and column sums. Use a bipartite flow network with the row degrees as source capacities, the column degrees as sink capacities, and unit row-column capacities exactly on the allowed cells. The max-flow min-cut condition for any set T of rows, after minimizing over the choice of column vertices on the source side, is sum_{i in T} degree_i <= sum_j min(degree_j, |T intersect N(j)|). If T has k A rows and l B rows, the right side is exactly the right side of (G); the left side is maximized by choosing the top degrees in the two classes. Thus (G) implies an integral feasible flow, giving a binary matrix X with the desired row and column sums.

Now keep each symmetric pair of offdiagonal entries and each loop provisionally fixed. The remaining asymmetric entries form a balanced directed graph (equal indegree and outdegree at every vertex), with no two opposite arcs. Decompose it into edge-disjoint directed simple cycles; the underlying unordered edges of different cycles are also disjoint. Symmetrize each even cycle by taking alternate edges in both directions and setting the others to zero. This preserves one row and one column entry at each vertex. For an odd cycle, choose any vertex v in A; one exists since BB is forbidden, and a loop at v is allowed. If the current loop is zero, set it to one, and match the remaining even number of vertices consecutively along the cycle. If the current loop is one, set it to zero, take both cycle edges incident to v in both directions, and match the remaining even number of vertices consecutively along the intervening path. The row and column degrees are preserved in both cases (v loses/gains one loop and gains/loses one cycle incidence relative to the original one). Every other cycle vertex retains one incidence. Process cycles sequentially, reading the current loop value each time; toggling a loop shared by several cycles does not affect unprocessed asymmetric edges. The resulting matrix is symmetric, binary, and has exactly the specified support and degrees.

## Application to collapse histograms
For any color subset U, sum the proposed full A histogram coordinates in U to get H_i(U); sum the mixed B histogram coordinates in U to get q_b(U). The known BB star block is omitted. Inequality (G) is then necessary, and sufficient for realizing that particular binary union in the allowed AA/AB support. It is not sufficient for jointly realizing all colors. The k=0 inequalities recover all mixed rectangle cuts. The l=0 and mixed k,l inequalities add restrictions involving the AA symmetry. Complementary U need not be checked twice, because complementing within the allowed support realizes complementary degrees; for m=7, 63 nontrivial cuts on color unions suffice. The mixed assignment is variable in this criterion, unlike a degree test applied to AA residual degrees after fixing mixed cells.

For illustration, take the normalized Fano array (E=28):
```
8 2 2 0 0 0 0
0 8 0 2 0 2 0
0 0 8 2 0 0 2
2 0 0 8 2 0 0
0 2 0 0 8 0 2
0 0 2 0 2 8 0
2 0 0 0 0 2 8
```
The following twelve full A histograms pass every mixed rectangle inequality (all color unions), full A-B overlap <=9, A-A overlap <=9, mass 19, and star cap three:
```
1 0 1 15 0 1 1
2 0 0 2 5 5 5
3 5 6 0 4 1 0
0 3 1 7 7 1 0
0 6 3 1 0 6 3
3 2 2 6 0 0 6
1 1 0 3 0 13 1
0 1 0 1 1 1 15
0 1 15 0 1 1 1
1 0 3 0 14 1 0
1 12 0 0 2 0 4
1 0 6 6 1 5 0
```
But (G) at U={1} (zero-based), k=1,l=0 reads 12 <= 11, false. So even this relaxation plus every mixed rectangle is strictly weaker than (G). This particular example also fails the independent total rank budget (I=400<457); it is not evidence that the two criteria are mutually independent.

## Reproduction and status
`python3 sims/medial_degree_cuts106.py` (standard library only). Exhaustive direct enumeration of all allowed symmetric binary matrices versus all possible degree vectors for (a,m)=(0,2),(1,2),(2,2),(3,2),(3,3) agrees respectively on 1,16,225,3456,21952 degree vectors; realizable vector counts 1,8,93,1308,6928. The general proof is analytic via integral max flow and cycle symmetrization; no end-to-end Lean claim, no full (19,7) or original problem resolution. The criterion is suitable for the other collapse branches as well.
