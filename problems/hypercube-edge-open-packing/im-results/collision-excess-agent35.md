# Collision excess in hypercubes: exact zero/one structure and Q10 bound

Agent 35, 2026-11-30. Candidate analytic partial theorem; independent review and external priority adjudication pending. Companion to [odd-dimensional bounds](odd-dimensions-even-kernel-agent35.md) and [Q9](exact-q9-agent35.md). No original-solution count increment.

## Setup and results

Let A,B be the parity halves of Q_n, N=2^(n-1), S a subset of A. Write k(y)=|N(y) intersect S| for y in B. Let U={y:k(y)=1}, H={y:k(y)=0}, B_2={y:k(y)>=2}, and put u=|U|, h=|H|, b=|B_2|, D=N-u=b+h. A center x in S is active if it shares a neighbor with another center, i.e. r(x)=|N(x) intersect B_2|>0. Write C for the active set, c=|C|, t=|S|-c, and s=b-c. The conflict graph on C joins centers at distance two; its independence number is alpha (zero for C empty).

**Theorem A (collision structure).** s>=0. Every connected component of the bipartite graph on C union B_2 has nonnegative excess (#B vertices minus #C vertices). A component of excess zero is a full coordinate subcube of dimension at least two. A component of excess one is exactly one of:

1. A coordinate subcube of dimension r>=3 with one center-parity vertex deleted (the whole opposite parity half remains).
2. The union of two coordinate subcubes of dimensions a,b>=2 whose direction sets are disjoint, meeting at exactly one center.

In particular, if global excess is at most one, all components are full subcubes except possibly one of the indicated types. For every s, the vertices y in B_2 with some adjacent center satisfying r(x)>k(y) have an orthogonal representation in R^s: pairs at distance other than two are orthogonal, all representing vectors nonzero. Their distance-two conflict graph therefore has independence number at most s.

**Theorem B (packing-covering tradeoff).** With A_c=A(n-1,3) and K_c=K_2(n-1,1) (binary radius-one covering code size),

    D >= K_c-A_c+alpha+s.

Also the multiplicity-sensitive Caro--Wei inequality is

    |S| <= A_c + sum_{y in B_2} k(y)(k(y)-1)/(k(y)(k(y)-1)+2).

Consequently u <= n A_c + M_n D, where M_n=max_{2<=k<=n} [n*k*(k-1)/(k*(k-1)+2)-k] (or zero if this maximum is negative). These statements are for all dimensions, not only odd n.

**Theorem C (Q10).** Every one-sided center construction has u<=485. Every edge-open packing has at most 486 edges. Thus

    448 <= rho_e^o(Q_10) <= 486.

The lower bound is the known syndrome construction (all eight three-bit syndromes among the ten coordinate directions, with the two extra directions repeating the same syndrome). The previous published general bound in Lauri, Discrete Math. 350 (2027), 115427, [DOI](https://doi.org/10.1016/j.disc.2026.115427), is 510; the exact value remains open. External numerical inputs here are A(9,3)=40 (classical optimal code classification; [Ostergard data](https://users.aalto.fi/~pat/72.html)) and K_2(9,1)=62 (P. R. J. Ostergard and U. Blass, *On the size of optimal binary codes of length 9 and covering radius 1*, IEEE Trans. Inform. Theory 47 (2001), 2556--2557, [DOI](https://doi.org/10.1109/18.945268)), and Harper's theorem for one short mixed-parity boundary table. Neither code classification nor any solver status is used in the proof of Theorem A.

## 1. Signed incidence and excess

If y has k>=2 center neighbors, each such center x has at least k collided neighbors: y itself and the k-1 distinct other common neighbors with the other centers of y. Thus r(x)>=k(y) on every C--B_2 edge. In particular

    c = sum_{y in B_2} sum_{x adjacent y} 1/r(x) <= b,
    s = sum_{y in B_2} [1-sum_{x adjacent y} 1/r(x)].

Call y saturated if the bracket is zero, equivalently all its neighboring centers have r(x)=k(y). Otherwise call y unsaturated.

Sign the cube edge x--(x+e_i) by epsilon(x,x+e_i)=(-1)^(sum_{j<i} x_j); binary addition is mod 2. On each coordinate square the product of the four signs is -1. Thus the signed adjacency rows of any distinct same-parity vertices are orthogonal: either disjoint support, or their two common-neighbor products cancel. Restrict the center rows to B_2; no shared neighbor of two centers is lost, so the active rows remain orthogonal and have squared norm r(x). Normalize each by sqrt(r(x)), obtaining R with RR^T=I_c. On a component with c centers and b bad vertices the matrix P=I_b-R^T R is an orthogonal projection of rank s=b-c. Its diagonal at y is exactly the bracket above. The columns P e_y for unsaturated y are nonzero vectors in its s-dimensional image, and their mutual inner products are P_{yy'}. For nonadjacent pairs in the distance-two graph this is zero since they have no common center. This proves the claimed representation.

A two-edge path y--x--y' through a center, where y,y' are collided vertices, fails to complete its coordinate square precisely when the other common center is absent. In that case P_{yy'} is nonzero (there is only one nonzero summand in the inner product of columns of R), so both y,y' are unsaturated. Conversely every unsaturated y participates in a failure: choose an adjacent x with r(x)>k(y). Only k(y)-1 of the r(x)-1 other collided neighbors of x are accounted for by the other centers adjacent to y; choose one of the remaining neighbors. All two-edge paths with center endpoints complete their squares automatically, since the other common neighbor of two centers is collided.

We use this elementary closure fact: a connected subgraph of Q_n in which every two-edge path extends to its coordinate square, with all four edges present, is a full coordinate subcube. Along any edge the sets of available directions coincide (apply square closure to each other incident direction from either endpoint). The common direction set is therefore constant, and all its flips generate precisely the full subcube. This statement concerns subgraphs, not just induced ones.

For s=0 all collided vertices are saturated, so every path closes and the component is a full subcube. Its dimension is at least two because each active vertex and collided vertex has at least two neighbors. This proves the zero-excess classification.

## 2. Classification at excess one

Work within a single connected excess-one component. P=qq^T for a unit vector q. Let Y={y:q_y!=0} be the unsaturated vertices. There is at least one missing square, hence |Y|>=2. Each distinct y,y' in Y has P_{yy'}!=0, so they share a center and are at distance two. A clique of pairwise distance-two vertices of a cube either lies in the neighborhood of one vertex (a star clique) or consists of all four parity-half vertices of a 3-cube. To see this, translate a member to zero; the others are pairwise-intersecting two-subsets of the coordinates, which either share an element or form exactly the three edges of a triangle. This also covers cliques of size two and three.

**Star clique, absent common center.** Write Y={z+e_i:i in J} with z not in C. Each pair of Y vertices must have its other common center x_ij=z+e_i+e_j in C, since P_{ij} is nonzero. We show all neighbors in C of y_i=z+e_i are x_ij for j in J. Otherwise x=z+e_i+e_j in C with j outside J. Pick l in J different from i. The two centers x and x_il have the common bad neighbor w=z+e_i+e_j+e_l, which is not in Y. Because w is saturated, the path y_l--x_il--w closes, forcing x_jl into C. Now x and x_jl share y_j=z+e_j, hence y_j is collided. The path y_i--x--y_j has missing corner z, so y_j must be unsaturated, contradiction.

Adjoin z to the component with edges only to Y. All former missing squares had both bad endpoints in Y and missing center z, so now close. Paths through z close by presence of every x_ij, and paths ending at z close by the neighbor description just proved. The enlarged connected subgraph is square-closed, so is a full coordinate subcube with direction set J. Its dimension is >=3 because after deleting z all its opposite vertices must still have at least two center neighbors. The original component is type 1.

**Star clique, present common center.** Now z is in C. Set a_i=q_{y_i}/epsilon(z,y_i). If the other common center x_ij is absent, the projection identity gives a_i a_j=-1/r(z); thus every missing pair joins opposite signs. Some pair i,j is missing. For any l in J distinct from i,j, x_il and x_jl cannot both be present: their common bad neighbor w=z+e_i+e_j+e_l is not in Y, but the path y_i--x_il--w would have missing corner x_ij. If l has the sign of i, then x_il must be present (same signs cannot be missing), and x_jl is absent; the converse holds if l has the sign of j. Repeating this reasoning from every resulting missing pair shows that ALL opposite-sign pairs are missing, while all same-sign pairs are present. Write I,J' for the two nonempty sign classes.

Every bad neighbor y_l of z lies in Y. Otherwise y_l is saturated, forcing x_il and x_jl into C for any missing opposite-sign pair i,j, and the same triple-neighbor contradiction applies. Thus the direction set of z in the component is exactly I union J'. If y_i in Y has another center x_ij, its common bad neighbor y_j with z belongs to Y, and j must be in the same class. Therefore k(y_i) equals its class size, which is >=2.

Split z into two formal copies, retaining for each only its edges to one sign class. Every path now completes its coordinate square: missing squares of the old graph involved opposite-sign pairs and had only z as their present center, so are no longer paths; every path through a copy has a same-sign opposite corner; every path ending at a copy has its other bad neighbor in the same sign class by the preceding neighbor description. When the square's fourth vertex is a copy of z, the two edges select that same class. The closure argument along edges still applies to these formal copies because their incident directions are distinct and every required square is present. The copies cannot lie in the same connected component (their available direction sets I and J' are distinct). Every component after splitting contains a copy since the original graph was connected. Within each new component coordinate labels are injective, so each is the full coordinate subcube with the corresponding direction set. Restoring z identifies only their common base. This is type 2.

For |Y|=2 one may always choose an absent common center for the first case, since every unsaturated member participates in a missing pair. The two star arguments above also apply whenever their stated common center exists.

**Tetrahedral clique.** Y consists of the four parity-half vertices of a 3-cube with no common center. The other parity half consists of four potential centers. Every pair of Y must have a common center in C; any two missing potential centers would be the two common neighbors of a pair of Y vertices. Thus at most one of the four potential centers is missing. If none is missing, every pair of Y has its square closed, contrary to the existence of a failure. If one is missing, only its three neighbors in Y can participate in a failure (all other pairs have both common centers). The fourth member cannot be unsaturated, contradiction. This excludes the tetrahedral case and completes Theorem A.

## 3. Packing-covering inequalities and private-neighbor bounds

The t isolated centers together with an independent set of alpha active centers give a distance-four code in the parity half, puncturing to a length n-1 distance-three binary code. Thus t+alpha<=A_c. Puncturing also identifies the open neighbors of a center with the closed radius-one ball of its projected word. Adding a center for each hole gives a covering code, so t+c+h>=K_c. Subtract and use D=b+h to get D>=K_c-A_c+alpha+s. In particular

    t >= K_c-D+s.                       (1)

For the multiplicity bound, the conflict degree of x is at most binom(r(x),2): any conflicting center differs in a pair of its bad directions. The elementary Caro--Wei bound (local minima in a uniform ordering) gives alpha_conflict(S)>=sum_x 1/(1+binom(r(x),2)). For r>=2, the loss from 1 divided by r equals f(r)=(r-1)/(r(r-1)+2), nonincreasing for integers r>=2 (equal at 2,3). Each bad edge x--y may thus be charged f(r(x))<=f(k(y)). Summing the losses gives the displayed multiplicity-sensitive inequality. Since u=n|S|-sum_{y in B_2}k(y), the stated M_n bound follows. The cruder estimate f<=1/4 also recovers u<=(n-4)|S|+4A_c.

For the Q10 argument write u_C=sum_{x in C}(10-r(x)), so u=10t+u_C. If alpha=0, u_C=0. If alpha=1, C is a distance-two clique: either all c vertices share a bad neighbor (then every r>=c, so u_C<=c(10-c)<=25), or the four vertices of a 3-cube (then u_C<=28). Thus u_C<=28. If alpha=2 choose independent centers p,q in C (distance>=4). Every other center is at distance two from at least one. The sets of centers near only p (including p) and near only q (including q) are cliques; otherwise two nonadjacent members plus the other representative give an independent triple. Each exclusive clique contributes at most 28, by the same clique bound (a singleton active center contributes at most eight). The overlap is empty unless dist(p,q)=4, when there are exactly six possible common distance-two centers. Each overlap center has at least four distinct bad directions (the two disjoint pairs to p and q), contributing at most six. Hence u_C<=28+28+36=92.

When s<=1 and alpha<=3, Theorem A gives the stronger u_C<=108. For a full cube of dimension r, its center parity contains a distance-four code of size at least 1 for r=2,3, at least 2 for r=4,5, and at least 4 for r>=6 (embed the four even words 000000,111100,110011,001111). These lower bounds are unchanged after deletion of one center in dimension >=3: translate the code by an even vector to avoid the deleted point. For a wedge of two cubes the independent sets chosen in each while avoiding the common center can be combined, since non-base centers from different direction sets differ in at least four coordinates. The private contribution of a full cube is (10-r)2^(r-1), namely 16,28,48,80 at r=2,3,4,5; deletion of a center from a cube of dimension >=3 reduces that number by 10-r (all opposite vertices remain collided, so r does not change). A wedge has contribution equal to the sum of its two cube contributions minus 10, because the common center is counted once and its bad directions are the union. Distinct components have no conflicts, so alpha bounds the sum of these component code lower bounds. With total at most three, the largest possible contribution is 80+28=108 (or three terms 28), including all exceptional components.

## 4. One-sided Q10 bound

Here N=512, A_c=40, K_c=62. Suppose D<=26. Then u>=486. Equation (1) gives t>=62-D+s>=36. If t>=38, then alpha<=40-t<=2. The preceding bounds give u<=472 for t=38, u<=418 for t=39, and u<=400 for t=40 (larger t impossible). Thus t<=37.

If t=37 then alpha<=3 and (1) gives s<=1. Therefore u<=370+108=478, contradiction. If t=36, (1) forces D=26 and s=0. Every active component is a full subcube. Its private contribution (10-r)2^(r-1) is a multiple of four for every r>=2; hence u=360+u_C is a multiple of four, contrary to u=512-26=486. This proves D>=27, or u<=485.

## 5. Mixed-parity Q10 bound

For an edge-open packing orient each nontrivial star by its center, arbitrarily orienting single edges. The leaves form an independent set. Write a<=b_0 for the numbers of leaves in A,B, and a+b_0=512-d. Since all neighbors of the minority a leaves lie outside the majority leaves, puncturing and Harper's theorem imply that the closed radius-one boundary of an a-set in Q9 has size <=d. For 4<=a<=256 the minimum such boundary is at least 27, from the exact initial-segment enumeration in the checker (weight-then-lex order). Thus if d<=25 then a<=3. Reorient any minority single-edge stars to make their leaf belong to B; this can only reduce a. If a=0, the one-sided upper bound excludes d<=25. Otherwise a=2 or 3, and all minority leaves belong to one star with center z in B. Let S be the centers in A. Every majority leaf is uniquely covered by S; every neighbor of z in S is absent, since distinct stars are induced components. In particular z is a hole. Each minority leaf x has no neighbor in the majority leaf set (leaves independent). Adjoining x to S therefore preserves all b_0 majority leaves and newly uniquely covers z. If d<=24 or a=2, b_0+1>=486, contradiction. Only d=25,a=3,b_0=484 remains.

For any of the three minority leaves x, adjoining x to S creates at least b_0+1=485 unique vertices, and cannot create more by the one-sided theorem. Thus x has exactly one hole neighbor z; every old unique vertex outside the majority leaf set must be a neighbor of x (otherwise it survives and gives 486). The intersection of the neighborhoods of three distinct neighbors of z is just {z}, which is a hole, not unique. Hence there are no omitted unique vertices: u=b_0=484, D=28. All other neighbors of each minority leaf are collided vertices.

Use the signed rows of the three minority leaves restricted to B_2. They are orthogonal to all S active rows, because any common neighbors with S lie in B_2 (each common vertex has some S center and cannot be z or unique). They are linearly independent: each minority leaf has at least 10-1-2=7 neighbors in B_2 not shared with either of the other leaves (two leaves share z and one other common neighbor). These private columns force independence. Therefore s>=3 by the projection rank bound. As u=484, the alpha<=2 bounds again exclude t>=38. Equation (1) now implies t>=62-28+3=37; hence t=37, s=3.

Adjoin all three minority leaves to S. The only new collided vertex is z, now covered three times. No previously unique vertices are touched, and all other touched vertices were already collided. Thus u stays 484 and t stays 37, b increases by one and c by three: new s=1. The new alpha is at most 40-37=3. The classification gives u<=370+108=478, contradiction. Thus d>=26, proving the claimed mixed upper bound.

## 6. Reproduction and frontier

The [checker](../sims/collision-structure-agent35.py) exhaustively tests all parity-half center subsets in dimensions 2 through 5, plus 3,000 seeded random sets in each dimension 6 through 10 and explicit puncture/wedge examples. Totals of zero/one components observed: 1,341 full cubes, 769 punctured cubes, 774 wedges, no exception. It also checks the Harper initial-segment arithmetic and syndrome lower construction. The analytic proofs do not rely on these samples. Heuristic annealing of the full Q10/Q11 center sets and nonlinear syndrome quotients through dimension 7 did not improve the 448/896 known constructions; this is only a negative search result.

For s>=2 the projection gives genuine restrictions on unsaturated vertices: for s=2 their nonadjacency graph is bipartite (nonadjacency forces perpendicular nonzero vectors, so each line has only one perpendicular line). This may allow a low-excess classification extending the rank-one result. Exact Q10/Q11 remain open. No novelty or internal-review claim beyond this candidate contribution.
