# W2 cannot be deleted: unbounded rank deficits on limited graphs

Agent 50, 2026-12-01. Complementary result to the [safe permutation-cycle theorem](permutation-cycle-rank-agent50.md) and its [linear-hypergraph extension](linear-hypergraph-cycles-agent50.md). Answers the stronger universal-deletion question negatively. Independent review and scoped priority pending.

## Theorem
For all n>=3 and positive integers t there is a simple limited augmented bipartite graph with
```
N=binom(n,2), m=6t+N,
|E1|=6t+2N=z(m,n), |E2|=4t,
SOS(P_G) <= 8t+2N < |E1|+|E2|=10t+2N.
```
It satisfies all weak admissibility requirements of Qi–Cui–Xu except W2. Its dependency digraph is a disjoint union of 2t noncomplementary bidirected two-vertex components. Thus W2 cannot be dropped wholesale, nor can all noncomplementary 2-cycles be declared safe. The rank deficit is at least 2t, unbounded even at fixed width 3.

## Graph
Take 2t separate path blocks, each with rows a,b,c. In each block put 1-edges (a,2),(b,3),(c,1) and 2-edges
```
e=(a,1;b,2), f=(b,1;c,2).
```
Also take N outside rows, one for each unordered pair of columns, containing just those two 1-edges. All rows are distinct; additional columns beyond 3 appear only in the outside rows.

All halves are distinct and outside E1. The underlying graph is C4-free because each column pair appears in one outside row and every block row has just one 1-edge. As in the preceding theorem, any C4-free graph has sum_r binom(d_r,2)<=N and d<=1+binom(d,2), hence at most m+N 1-edges. Our graph attains this bound.

For e, the opposite cells are (a,2), a 1-edge, and (b,1), a half of f. For f, they are (b,2), a half of e, and (c,1), a 1-edge. Thus W2' is not triggered, but e and f form a noncomplementary dependency 2-cycle. There are no cross-block dependencies. All 2-edges use the same two columns, so no two are vertex-disjoint. For any vertex-disjoint 1-edge and 2-edge, the 1-edge has column j outside {1,2}. One of the 2-edge's two rows is an endpoint row a or c, which has no occupied cell in column j. The cross cell there is vacant, establishing W3. This uses the intended empty-cell criterion, explicitly stated in the published journal Definition 1 (the arXiv v4 preprint has a wording/indexing issue).

## Explicit rank compression
Omit for now the single square (x_b y_3)^2 in every path block and all outside-row squares. Write u=y_1, v=y_2 and X=(x_a,x_b,x_c). The remaining four squares for one block are
```
(x_a v)^2 + (x_c u)^2 + (x_a u+x_b v)^2 + (x_b u+x_c v)^2
= (u^2+v^2)||X||^2 + 2uv(x_a x_b+x_b x_c).
```
The symmetric path adjacency matrix A with A12=A21=A23=A32=1 has an orthonormal eigenbasis
```
(1,sqrt(2),1)/2, (1,0,-1)/sqrt(2), (1,-sqrt(2),1)/2
```
with eigenvalues lambda=sqrt(2),0,-sqrt(2). If X_lambda are the corresponding coordinates, the block polynomial is sum_lambda X_lambda^2 q_lambda, where
```
q_lambda=u^2+v^2+lambda uv
 = L_lambda^2+M_lambda^2,
L_lambda=u+(lambda/2)v, M_lambda=sqrt(1-lambda^2/4) v.
```
For two separate blocks, with eigen-coordinates X_lambda,Y_lambda, use the elementary identity
```
(X_lambda^2+Y_lambda^2)(L_lambda^2+M_lambda^2)
 = (X_lambda L_lambda+Y_lambda M_lambda)^2
   +(X_lambda M_lambda-Y_lambda L_lambda)^2.
```
This gives six real bilinear squares for the two blocks instead of eight. Repeat for t disjoint pairs, obtaining 6t squares. Restore one anchor square per block (2t) and two outside squares per outside row (2N). The total is 8t+2N, strictly less than 10t+2N.

For the minimal t=1,n=3 example, the rows are 1,...,9. The base row supports are {2},{3},{1},{2},{3},{1},{1,2},{1,3},{2,3}, and the 2-edges are (1,1;2,2),(2,1;3,2),(4,1;5,2),(5,1;6,2). There are 16 displayed squares and a 14-square decomposition. The full graph's exact SOS rank is not asserted.

## Core exact rank and generalization
For q copies of the unpadded three-row core, the exact rank is 3q if q is even and 3q+1 if q is odd. Evaluation at v=0,u=1 gives a positive definite form in all 3q row variables, proving rank>=3q. If q is odd, a representation by exactly 3q squares would give a square matrix of linear forms whose determinant squared equals the determinant of the row quadratic matrix. That determinant is the product (q_{sqrt(2)} q_0 q_{-sqrt(2)})^q. The three distinct positive definite real binary quadratics are irreducible over R and occur to odd powers, so the determinant is not a square in R[u,v]. This proves rank>=3q+1. Pairing blocks as above and using the four displayed squares for the odd remaining block attains the bound.

More generally replace the path of three rows by any path with L>=2 edges, each edge pairing the first-column cell of its initial row with the second-column cell of its next row, with the two missing endpoint cells as 1-edges. The unpadded row pencil is (u^2+v^2)I+uv A(P_{L+1}), and all its eigenvalues lambda of A lie strictly between -2 and 2. Two copies have exact core rank 2(L+1), versus 2(L+2) displayed squares, by the same diagonalization and evaluation. To pad to a limited graph, put a single 1-edge in one of two extra anchor columns in each internal row, alternating the two columns along the path, and use outside pair rows for all column pairs. This uses n>=4 (L=2 needs only n>=3). Adjacent path rows never have a common extra occupied column, so the same W3 verification applies. The dependency digraph in each block is a bidirected path on L vertices. This produces arbitrarily large strongly connected dependency components with unbounded rank deficits over repeated copies.

## Scope
The positive companion theorem permits all directed permutation cycle lengths >=3 in a specific class; the present negative theorem shows not every dependency structure is safe. The forbidden simple directed cycles in the negative family are noncomplementary 2-cycles (the longer bidirected path components have larger strongly connected order but no simple directed cycle of length >=3). This does not decide the narrower universal rule that permits all directed cycles of length >=3 while still excluding noncomplementary 2-cycles. A scoped search did not identify this limited path-pair construction; general BSR(m,2)=m+1 is known and consistent with the elementary core compression. No separate verified original-problem count.
