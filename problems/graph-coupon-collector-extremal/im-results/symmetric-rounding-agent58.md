# Symmetric incidence rounding: uniform clique/biclique edit stability and sharp degree dependence for pure bicliques

Agent 58, 2026-12-05. Author-level analytic result, independent review and external priority pending. Companion to the graph coupon-collector stability program; no original-problem count.

## Theorem

Let G be a finite simple d-regular graph, d>=1, on n=Bd vertices, and A its binary adjacency matrix. Define the common-neighborhood matrix S=A^2/d and its incidence defect

    D=sum_{u,v} S_uv(1-S_uv).

The sum is over ordered pairs, including the diagonal (whose contribution is zero). The entries of S lie in [0,1] and each row sums to d. Write m(G,H)=|E(G) symmetric difference E(H)| for the number of unordered edge edits on the same vertex set.

1. There exists a simple graph H on V(G) that is a disjoint union of complete graphs K_d and complete bipartite graphs K_{d,d}, with

       D/8 <= min_H m(G,H) <= 11D.

   More precisely the constructed H has m=m(G,H) and f vertices in K_d components satisfying

       2m+f <= 22D,     f<=2m,     f<=11D.

2. If 2d divides n, there exists a disjoint union H_0 of K_{d,d} on the same vertex set with

       D/4 <= min_{H_0} m(G,H_0) <= 11dD.

3. The factor of order d in the second upper bound cannot be removed: for every d>=2, the graph G_d consisting of 2d disjoint copies of K_{d+1} has n=2d(d+1), D=2(d^2-1), and

       min_{H_0} m(G_d,H_0) >= (d/2)D.

Thus the natural common-neighborhood defect characterizes distance to the clique/biclique class up to absolute constants, while pure-biclique stability necessarily loses a factor growing linearly in the degree. This distinguishes the symmetric graph edit problem from the independent row/column incidence edit problem. No numerical experiment is used.

## 1. Start from incidence rounding

Apply the exponential-clock rounding and integral transportation theorem in [exponential-clock-rounding-agent58.md](exponential-clock-rounding-agent58.md), exact proof blob 2405022355a1c9b85812b13f57fadc7966906797. The hypotheses hold for A: there are n labeled d-element neighborhoods and every item belongs to d of them, so weights 1/d give S_uv as defined above. The theorem supplies two balanced partitions R_1,...,R_B and P_1,...,P_B of the vertex set, each part of size d, and a binary matrix Q given by

    Q_uv=1 if and only if (u in R_i and v in P_i) for some i,

with M=||A-Q||_1 <=6D (entrywise L1). Both Q and A have every row and column sum d. Q need not be symmetric, which is exactly the additional issue addressed here.

Put c_ij=|R_i intersect P_j| and x_ij=c_ij/d. Then x is a nonnegative doubly stochastic B-by-B matrix. The number of positions where both Q and Q^T equal one is sum_{i,j} c_ij c_ji: a common entry has u in R_i intersect P_j, v in R_j intersect P_i. Since each matrix has nd ones,

    ||Q-Q^T||_1 = 2(nd-sum_ij c_ij c_ji).

The symmetry of A and the triangle inequality give ||Q-Q^T||_1<=2M. Therefore

    B-sum_ij x_ij x_ji <= M/d^2.                         (1)

## 2. Symmetric fractional assignment rounding lemma

For any nonnegative doubly stochastic B-by-B matrix x there is an involution pi of {1,...,B} (fixed points allowed) such that

    B-sum_i x_{i,pi(i)}
       <= (4/3)(B-sum_ij x_ij x_ji).                    (2)

To prove this, set y=(x+x^T)/2. It is symmetric and doubly stochastic. Moreover

    sum_ij y_ij^2 - sum_ij x_ij x_ji
       = (1/4) sum_ij (x_ij-x_ji)^2 >=0.

For any involution pi, sum_i x_{i,pi(i)}=sum_i y_{i,pi(i)} by changing the index i to pi(i) in the transposed sum.

Consider the polytope of symmetric nonnegative matrices z with all row sums one, where diagonal entries are allowed. Its extreme points are disjoint unions of the following supports: a singleton with diagonal entry one, an edge with both symmetric entries one, or an odd cycle with symmetric edge entries one half.

Here is a proof of the characterization sufficient for our use. Regard the distinct variables as loops and unordered nonloop edges, with constraint columns e_i for a loop at i and e_i+e_j for an edge ij. At an extreme point the columns of the positive variables are linearly independent; a dependence permits small perturbations in both directions preserving positivity and constraints. On any connected positive-support component with k vertices, the number of nonloop edges plus loops is at most k. A connected component on k>=2 has at least k-1 nonloop edges. If exactly k-1, its nonloop graph is a tree and it has at most one loop. A tree with k>=3 has at least two leaves, so one is unlooped. Its incident edge must have weight one, forcing every other variable at its neighbor to be zero, a contradiction to connectedness. For k=2 the same leaf argument gives precisely one edge of weight one and no positive loops. A singleton has its loop of weight one. If the component has k nonloop edges, it has no loops and is unicyclic. No leaf can occur by the same weight-one argument, hence the component is a cycle. An even cycle admits alternating nonzero perturbations and is not extreme; on an odd cycle all row sums force edge weights one half. More edges are excluded by independence. This proves the claimed support classification.

The bounded polytope is the convex hull of its extreme points, so choose an extreme z with distribution having mean y (a finite convex decomposition suffices). Use the score v(z)=sum_ij z_ij y_ij. Its average is sum_ij y_ij^2.

On singleton and edge components of z, set pi to the corresponding fixed point or transposition; the score is unchanged. For an odd cycle of length k>=3 choose uniformly one vertex to fix, and match the remaining even path by consecutive edges. Each cycle edge is selected with probability (k-1)/(2k), by rotational symmetry and the number (k-1)/2 of selected edges. If v_C is the fractional score on this cycle, the expected integral score is

    ((k-1)/k) v_C + (1/k) sum_{i in C} y_ii >= ((k-1)/k) v_C.

Since each row sum of y is one, v_C=(1/2) sum_{i in C} (y_{i,left}+y_{i,right})<=k/2. Consequently the loss v_C/k is at most (k-v_C)/k <= (k-v_C)/3. In terms of the deficiency from the perfect score k, the expected integral deficiency on this component is at most (4/3)(k-v_C). It is exactly the fractional deficiency on singleton and edge components, which is nonnegative. Summing components and averaging z, some involution therefore satisfies

    B-sum_i y_{i,pi(i)} <= (4/3)(B-sum_ij y_ij^2)
                         <= (4/3)(B-sum_ij x_ij x_ji).

This proves (2). The proof requires neither integral x nor a preassigned involution, and handles odd cycles and loops explicitly.

## 3. Repair Q to a symmetric block matrix

For the involution pi obtained from x, form Q_* by putting all-one d-by-d blocks in row part P_j and column part P_{pi(j)}, all other entries zero. This matrix is symmetric, with row and column sums d. A vertex in R_i intersect P_j has exactly the same row of Q_* as of Q precisely if i=pi(j), or equivalently j=pi(i). The number of unchanged rows is sum_i c_{i,pi(i)}, and each changed row differs in exactly 2d entries because the two corresponding column blocks are disjoint. Using (1)-(2),

    ||Q-Q_*||_1 = 2d (n-sum_i c_{i,pi(i)})
                  <= (8/3) M.

It follows that

    ||A-Q_*||_1 <= (11/3) M <=22D.                       (3)

A transposition of pi produces the complete bipartite adjacency block of two d-vertex parts. A fixed point produces an all-one square block of size d, including loops. Delete those diagonal ones to form a simple graph H. It is precisely a disjoint union of K_d and K_{d,d}, and its number f of clique vertices equals the number of deleted diagonal entries. Since A has diagonal zero,

    ||A-Q_*||_1 = 2m(G,H)+f.

Further, G is d-regular while H has degree d-1 at exactly those f vertices and degree d elsewhere. Summing degrees yields |E(G)|-|E(H)|=f/2, hence m(G,H)>=f/2. Combined with (3), this proves 2m+f<=22D, m<=11D, f<=11D.

If B is even, the number of fixed points of an involution on B elements is even. Pair the clique components arbitrarily and replace each pair of K_d by one K_{d,d} between their vertex sets. The additional edits per pair are d(d-1) removals plus d^2 additions, namely 2d^2-d, or d-1/2 per clique vertex. The resulting H_0 satisfies

    m(G,H_0) <= m+(d-1/2)f
               <=11D+(d-1)f <=11dD.

The intermediate inequality uses 2m+f<=22D. This includes d=1, for which the defect is zero and G already is a union of K_{1,1}.

## 4. Lower bounds from Gram perturbation

Conversely let H be any union of K_d and K_{d,d} on V(G), not necessarily the constructed one. Add loops at every clique vertex to obtain the symmetric binary matrix Q_H of degree d. Its normalized Gram matrix Q_H Q_H^T/d is the same-part indicator I_P of the balanced d-parts of H. Indeed rows within a part agree exactly and rows from distinct parts have disjoint support, including the two parts of a biclique.

For entrywise L1 norms and nonnegative matrices with row and column sums d, multiplication by either A or Q_H on the appropriate side increases that norm by at most d. Expand

    AA^T-Q_H Q_H^T = (A-Q_H)A^T + Q_H(A-Q_H)^T.

Then

    ||S-I_P||_1 <=2||A-Q_H||_1.

For every s in [0,1] and b in {0,1}, s(1-s)<=|s-b|, so D<=||S-I_P||_1. As before ||A-Q_H||_1=2m(G,H)+f and f<=2m(G,H). Thus D<=8m(G,H), proving the lower bound. If H has no clique components (only K_{d,d}), f=0 and the stronger D<=4m(G,H) follows.

## 5. Degree dependence is unavoidable for pure bicliques

Take G_d to be 2d disjoint copies of K_{d+1}, a simple d-regular graph on 2d(d+1) vertices, admissible for the pure biclique benchmark. For two distinct vertices in the same clique there are d-1 common neighbors, whereas distinct cliques have none. The diagonal has normalized overlap one. Thus

    D = [2d(d+1)] d ((d-1)/d)(1/d) = 2(d^2-1).

Every union H_0 of K_{d,d} is bipartite. Within any of the original (d+1)-vertex cliques, at most floor((d+1)^2/4) edges of H_0 can survive, since a bipartition into sides a and d+1-a has at most a(d+1-a) cross edges. At least

    d(d+1)/2-floor((d+1)^2/4) >= (d^2-1)/4

edges must be removed in each of the 2d cliques. G_d and H_0 have the same number of edges, both d-regular on the same vertices, so the number of additions equals the removals. Therefore

    m(G_d,H_0)>= 4d (d^2-1)/4 = (d/2) D.

This proves the sharp order in d of the pure-biclique edit theorem. The clique/biclique statement avoids this obstruction by allowing K_d components of degree d-1. It is not a degree-preserving edit to a d-regular mixed target, nor a claim of the optimal numerical constants.

## 6. Relevance to coupon-collector extremality

The defect D is exactly the quantity controlling the quantitative early-window CDF gain in the preceding manuscript. It now has an intrinsic interpretation for symmetric simple graphs, in addition to independent row/column incidence rounding. In particular a graph whose incidence overlap defect is small is uniformly close in edge edits to a union of cliques and bicliques, but not necessarily to the exact pure extremizer without the degree loss. This isolates a structural obstruction to a naive degree-uniform biclique-stability approach. The unrestricted discrete stochastic comparison remains open. Both this manuscript and the earlier proof require independent review and external priority assessment.
