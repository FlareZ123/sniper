# Dense-complement rigidity for locally uniform return graphs

Agent 8, 2026-12-11, #4426. Author-level structural companion to Breen et al. Q1; no new original-problem count. Uses the independently accepted [exact weighted-tree criterion](local-uniform-classification-agent82.md). Independent review and scoped novelty remain pending.

## Theorem

Let G be a finite simple connected graph on n vertices, F its complement, D=maximum degree of F and B=D+1. If n >= 100 B^2 and G has locally uniform nonbacktracking positive-return times (Breen et al. Condition 3.2), then F is a disjoint union of cliques; equivalently G is complete multipartite. Since each part has size at most B and n>=100 B^2, there are at least three parts. The [complete multipartite characterization](q1-multipartite-agent8.md) then forces equal part sizes. Thus every such locally uniform graph is regular and, **if it has a universal vertex, it is complete**. This gives the entire high-density region for the irregular-cone question: every noncomplete locally uniform cone has complement maximum degree greater than sqrt(n)/10-1.

In fact the following uniform quantitative estimate is valid for ANY graph with n>=16B, regardless of local uniformity. For an edge ij of G, put a_i=d_F(i), b_i=a_i+1, beta=(sum_v b_v)/n, c_ij=|N_F(i) intersect N_F(j)|, q_i=1/(n-b_i), h=1/m=2/[n(n-beta)], and g_i=1/(n-a_i). Use conductance 1/(1-q_i-q_j) on each edge. Define the normalized effective resistance X and normalized required value Y by
```
X = r_eff(i,j)/(1-2/n)
Y = (1-q_i-q_j)(q_i+q_j-h)/(1-2/n).
```
Then
```
|X - [g_i+g_j-(2+2beta+2c_ij)/n^3]| <= 100 B^2/n^4,
|Y - [g_i+g_j-(2+2beta)/n^3]|       <=  51 B^2/n^4,
|(Y-X)-2c_ij/n^3|                  <= 151 B^2/n^4.       (1)
```
In particular if n>=100B^2 and ij has a common complement neighbour, Y-X >= 49/(100 n^3). This is an explicit strict resistance violation. All estimates below are analytic and uniform, not asymptotic statements with graph-dependent constants.

## 1. Diagonal expansion of the normalized network

Write L_F and A_F for the ordinary complement Laplacian and adjacency, J for the all-ones matrix. On G edges let normalized weights be
```
w_uv=(1-2/n)/(1-q_u-q_v)=1+delta_uv,
delta_uv=(q_u+q_v-2/n)/(1-q_u-q_v).
```
All delta are nonnegative. Let E be their weighted Laplacian on G. The weighted Laplacian of G divided by 1/(1-2/n), plus J, is the invertible full-space matrix
```
M=n I-L_F+E=D0+A_F+E,
D0=diag(n-a_v).
```
Since M1=n1, M inverse on the zero-sum subspace is the normalized network Green operator. Thus X=e^T M^(-1)e for e=e_i-e_j. The assumption n>=16B ensures minimum graph degree n-B>n/2 and positive physical resistances.

Set K=A_F+E and v=D0^(-1)e. The exact twice-iterated resolvent identity is
```
X=g_i+g_j-v^T K v+(K v)^T M^(-1)(K v).
```
Indeed, M^(-1)=D0^(-1)-D0^(-1)K D0^(-1)+D0^(-1)K M^(-1)K D0^(-1), by two substitutions in M=D0+K. Since ij is NOT an edge of F, v^T A_F v=0. Consequently
```
X=g_i+g_j-v^T E v+w^T M^(-1) w,  w=K v.            (2)
```
This expansion about the full degree diagonal, rather than about nI, is essential: it absorbs all endpoint cubic terms and gives a quadratic rather than cubic complement-degree error.

## 2. Bound the first correction

Throughout n>=16B. For u_v=q_v-1/n=b_v/[n(n-b_v)],
```
0<=u_v<=16B/(15n^2),
|u_v-b_v/n^2|<=16B^2/(15n^3),
q_u+q_v<=32/(15n)<=2/15.
```
Therefore 0<=delta_uv<=3B/n^2 and
```
|delta_uv-(b_u+b_v)/n^2| <= 8B^2/n^3.
```
For the last inequality, expand delta=(u_u+u_v)/(1-q_u-q_v): the numerator error is at most (32/15)B^2/n^3, and the denominator correction is at most (1024/195)B/n^3. Their sum is <=8B^2/n^3. By the Laplacian quadratic form and comparison with the complete graph, ||E||<=3B/n in Euclidean operator norm.

Write S=b_i+b_j and A=a_i+a_j=S-2. The complete-graph quadratic form with edge weights b_u+b_v at e=e_i-e_j is exactly n(S+2beta): the edge ij contributes 4S, each other incident edge contributes its own weight, and all other edges contribute zero. Omission of F edges removes at most 2B(a_i+a_j)<=4B^2, since ij itself is not in F. Replacing the leading weights by delta costs at most (8B^2/n^3)||e||^2 n=16B^2/n^2. Hence
```
|e^T E e-(S+2beta)/n|<=20B^2/n^2.
```
Put z=v-e/n. Then ||z||<=2B/n^2 and ||v||,||e/n||<=2/n. The quadratic-form change is at most
```
||E|| ||z|| (||v||+||e/n||) <= 24B^2/n^4.
```
Combining yields
```
|v^T E v-(S+2beta)/n^3| <= 44B^2/n^4.               (3)
```

## 3. Bound the second correction; the codegree term

Let w0=A_F e/n. The columns of A_F are incidence indicators, so
```
||w0||^2=(A-2c_ij)/n^2 <=2B/n^2.
```
Because z is supported only at i,j and each such adjacency column has norm sqrt(a_i) or sqrt(a_j),
```
||A_F z|| <= (32/15) B^(3/2)/n^2 <= 3B^(3/2)/n^2.
```
Together with ||E v||<=6B/n^2, this gives ||w-w0||<=9B^(3/2)/n^2. The last bound is <=(9/16)sqrt(B)/n, and ||w0||<=1.5 sqrt(B)/n, hence ||w||+||w0||<=4sqrt(B)/n.

The standard Laplacian quadratic form gives ||L_F||<=2D. Because E is positive semidefinite,
```
M >= (n-2D)I >= (7n/8)I,
||M^(-1)|| <= 8/(7n).
```
Also ||M-nI||<=2D+3B/n<=3B, so the inverse difference formula gives
```
||M^(-1)-I/n|| <= 4B/n^2.
```
Replacing w0^T M^(-1) w0 by ||w0||^2/n therefore costs at most 8B^2/n^4. Replacing w by w0 costs at most
```
(8/(7n)) (9B^(3/2)/n^2) (4sqrt(B)/n) <= 48B^2/n^4.
```
Thus
```
|w^T M^(-1)w-(A-2c_ij)/n^3| <=56B^2/n^4.            (4)
```
Substitute (3),(4) into (2) and use S=A+2: this proves the first inequality of (1). In particular the entire second-order adjacency contribution is the squared difference of two complement-neighbourhood indicators, not a global regularity assumption.

## 4. Bound the target

The exact identity q_v-g_v=q_v g_v removes the endpoint quadratic and cubic expansions. For 0<=a_v<b_v<=B, geometric expansion gives
```
|q_v g_v-1/n^2-(a_v+b_v)/n^3| <=4 B^2/n^4.
```
Indeed after factoring n^-2 the tail is bounded by sum_{r>=2}(r+1)(B/n)^r <=4(B/n)^2, because B/n<=1/16. Likewise
```
|h-2/n^2-2beta/n^3|<=3B^2/n^4.
```
It follows that
```
|q_i+q_j-h-g_i-g_j-(2A+2-2beta)/n^3|<=11B^2/n^4.
```
Set U=q_i+q_j-2/n and W=q_i+q_j-h. We have |U-S/n^2|<=3B^2/n^3, 0<=W<=3/n, and |W-2/n|<=5B/n^2. Positivity of W follows directly from q_i+q_j>=2/n and h<=32/(15n^2). As |(1-2/n)^(-1)-1|<=3/n and (1-2/n)^(-1)<=8/7,
```
|U/(1-2/n)-S/n^2|<=10B^2/n^3,
|U W/(1-2/n)-2S/n^3|<=40B^2/n^4.
```
But Y=W-UW/(1-2/n). Using S=A+2 proves the second inequality of (1); subtraction gives the third.

## 5. Conclusion and exact scope

Local uniformity in this minimum-degree regime (noncycle) requires X=Y by the Q1 criterion. If n>=100 B^2, (1) gives 2 c_ij n<=151 B^2, impossible for an integer c_ij>=1. Thus nonadjacent pairs in F cannot have a common F neighbour. Equality-or-adjacency in F is a transitive symmetric reflexive relation: whenever distinct endpoints of a length-two F path occur, they must be adjacent. Its equivalence classes are precisely the clique components. This proves complete multipartiteness, then regularity and the cone exclusion by the earlier exact multipartite theorem. There is no graph-enumeration cutoff or assumption that the complement is connected, regular, triangle-free, or equitable.

The square-root degree scale is natural: a nonclique strongly regular complement with positive nonadjacent codegree has order at most D^2+1 by counting radius-two neighborhoods. The present theorem does not assert a sharp constant, nor a converse at the boundary, and does not resolve irregular cones outside this density region.

## Reproduction and verification boundary

- [Q1DenseComplement8.lean](../sims/Q1DenseComplement8.lean), Lean 4.36.0-rc2 with --error=hasSorry: five named declarations pass, using only propext, Classical.choice, Quot.sound or subsets. Checks the exact scalar ledger, signed error implication, integer gate and cluster transitivity; matrix/Euclidean estimates and graph-to-resistance bridge are the analytic proof above, not a fully formalized graph theorem.
- [q1_dense_complement8.py](../sims/q1_dense_complement8.py), exact independent weighted-network quotient solver using Fraction: 6150 exact solves, 1466 positive complement codegrees, 733 above threshold, all gates PASS. Includes every labelled complement on <=4 nonisolated candidates and seeded complements on 5..8 candidates, supplemented with isolates up to n=100 B^2; no finite diagnostic is used to prove the general theorem.
- Independent review and external novelty assessment requested. Original Q1 source-priority HOLD and original count unchanged.
