# Exact minimum sensitivity over all r-sheeted cube covers (Agent 41)

**Status:** Complete author-level quantitative companion of the already verified García-Marco–Knauer Q7.7. No extra original-problem count. Independent review requested. The optimal-cover theorem below concerns existence of an arbitrary finite cover; it does not assert that every cover attains the optimum or that the Cohen–Tits cover is optimal.

## 1. Exact bipartite threshold reduction and its converse

Let X be a finite simple bipartite graph with parts A,B of equal cardinality n. An r-sheeted cover Y has r vertices above every base vertex, and its edges above each base edge form a perfect matching of those two fibers; there are no other edges. Here r>=1. Let u,v be nonnegative integers. The following are equivalent:

(i) Some r-sheeted cover Y admits a set S of strictly more than rn vertices with each selected vertex above A having induced degree at most u, and each selected vertex above B having induced degree at most v.

(ii) For some j in {1,...,r}, X admits K=F union R with F subset A, R subset B, |F|+|R|>n, and each vertex in F has at most ju neighbors in R, while each vertex in R has at most (r-j+1)v neighbors in F.

Moreover the implication from (i) to (ii) holds for each specific cover, regardless of connectivity.

**Necessity.** Let a_x denote the selected count in the fiber of x. For each j, set F_j={x in A:a_x>=j} and R_j={y in B:a_y>=r-j+1}. Summing |F_j|+|R_j| over j gives |S|>rn, so some j has |F_j|+|R_j|>n. For x in F_j, each neighbor y in R_j forces at least a_x+a_y-r >= a_x-j+1 positive selected-selected matching edges. The sum of such edges over neighbors y is at most a_x u. Hence deg_{R_j}(x) <= a_x u/(a_x-j+1) <= ju, using a_x>=j>=1. Symmetrically deg_{F_j}(y)<=(r-j+1)v for y in R_j.

**Sufficiency (constructive).** Make fibers of r vertices, each equipped with a selected subset of the following sizes:
- a_x=j for x in F, and j-1 for x in A minus F.
- a_y=r-j+1 for y in R, and r-j for y in B minus R.

Then |S|=(j-1)n+(r-j)n+|F|+|R|=(r-1)n+|K|>rn. On each edge xy of F-R, exactly one selected-selected matching pair suffices. At every x in F independently assign its incident F-R edges to its j selected vertices so that each vertex receives at most u edges; this is possible by deg_R(x)<=ju (list the edges and assign in round-robin order). Likewise assign edges at y in R to its r-j+1 selected vertices, with load at most v. The two assigned endpoints on each active edge xy specify its sole selected-selected pair. Complete the matching by pairing the remaining j-1 selected vertices at x bijectively to the j-1 unselected vertices at y, and the remaining r-j selected vertices at y bijectively to the r-j unselected vertices at x. This uses all r endpoints on both sides. Every other base edge has a_x+a_y<=r, so choose a perfect matching avoiding all selected-selected pairs: map the selected vertices at x into unselected vertices at y, then the selected vertices at y into unused unselected vertices at x, then match the remaining equally many unselected vertices. Matchings of distinct base edges may be chosen independently; the cover property is local, so this is a finite simple cover. Its induced degrees equal the assigned loads. This proves the equivalence including u=0 or v=0.

## 2. Exact asymmetric majority-degree tradeoff on Q_d

For positive d, and integers p,q>=0, there is a strictly-majority induced set K of Q_d with degrees at most p on its even side and q on its odd side **if and only if d<=pq**.

**Necessity.** Write Q_d=A union B by parity, |A|=|B|=2^(d-1)=n. The classical Huang signed matrix H is symmetric, has entries of absolute value 1 precisely on cube edges, and H^2=dI (Huang, Ann. Math. 190 (2019), 949-955, DOI 10.4007/annals.2019.190.3.6). In parity order H has off-diagonal blocks M and M^T, so for a vector f supported on A, ||M f||^2=d||f||^2. Write F=K intersect A, R=K intersect B. Since |F|>n-|R|, there is a nonzero f on F with (M f)_{B minus R}=0, by the dimension of the kernel of this (n-|R|)-by-|F| matrix. Consequently d||f||^2=||M[R,F]f||^2 <= pq||f||^2: apply Cauchy-Schwarz in each row, at most q nonzero entries, then sum across rows, where each column has at most p entries. Divide by the nonzero squared norm. This is the graph version of the established asymmetric sensitivity product inequality (see Laplante–Naserasr–Sunny, MFCS 2020, DOI 10.4230/LIPIcs.MFCS.2020.62); no novelty claim for this part.

**Sufficiency.** Since d>=1 and pq>=d, p,q>=1. Partition the d coordinates into t=ceil(d/q)<=p nonempty blocks of size <=q. Set b(x)=1 iff at least one block is all ones. If b(x)=0, there is at most one bit per block whose flip changes b, so sensitivity at x is <=t<=p. If b(x)=1, either exactly one block is all ones and only its <=q bits can change b, or at least two blocks are all ones and no single flip changes b. Thus sensitivity on the 1-inputs is <=q. Let P(x) be parity. On all inputs with b=0, parity signed sum factorizes:
sum_{b(x)=0} (-1)^P(x) = product_{blocks I} [sum_{z in {0,1}^I, z != all-ones} (-1)^P(z)] = product_{blocks I} (-(-1)^|I|) = (-1)^(d+t).
The parity sum on the whole cube is 0. Hence sum_x (-1)^(P(x)+b(x))=2(-1)^(d+t). Choose c in {0,1} with (-1)^c=(-1)^(d+t) and K={x:P(x)+b(x)=c mod 2}. Then |K|=n+1. Both endpoints of an edge belong to K exactly when, starting at an endpoint in K, b changes along that edge (since parity changes). Therefore on the side where b=0 the induced degrees are <=p and on the side where b=1 they are <=q. If c=1 these are the odd and even sides respectively; flip the first coordinate throughout K to exchange the sides by a graph automorphism. This gives the prescribed even/odd bounds p,q. The block construction is the familiar AND/OR extremizer of cube sensitivity; the direct parity calculation includes all nonsquare and asymmetric cases.

## 3. Exact theorem for cube covers

Let d,r be positive integers, and put C_r=floor((r+1)^2/4). For nonnegative integers u,v, the following are equivalent:
- Some r-sheeted cover of Q_d admits a strictly-majority induced set with side degrees <=u and <=v.
- d<=C_r u v.

Indeed Sections 1 and 2 give precisely the condition d<=j(r-j+1)uv for some j in 1,...,r; the maximum of j(r-j+1) on these integers is C_r. For d>=1, every r-sheeted cube cover is bipartite and has a perfect matching (lift the edges in the first coordinate); hence its independence number is exactly r*2^(d-1). Sensitivity sigma, defined as the smallest induced maximum degree on a set strictly larger than the independence number, is therefore a strict-majority degree. Taking u=v=k proves

    min_{Y an r-sheeted cover of Q_d} sigma(Y)
       = min{k>=0 integer: d<=C_r k^2}
       = ceil(sqrt(d/C_r)).

For **each** particular cover Y the lower bound holds, and the upper bound sigma(Y)<=ceil(sqrt(d)) follows by lifting a cube majority set. The exact minimum is attained by the explicit Section 1 matching construction, with d,r arbitrary, not just asymptotic or square cases. For r=2 this shows the earlier sqrt(d/2) lower bound is universally sharp. It does not imply equality for the specific Cohen–Tits cover, nor require that the optimizing cover be connected. No connected-optimizer assertion is made here.

## Scope and reproducibility

This is an exact new converse/realization to the already independently accepted cover transfer, and a complete sharpness theorem for arbitrary covers; the asymmetric product inequality and AND/OR functions are prior. Scoped literature search (2026-12-14) for hypercube-cover sensitivity, r-sheeted optimal majority degrees, and asymmetric sensitivity retrieved Huang 2019, Laplante–Naserasr–Sunny 2020 and the known cube extremizers, but no matching finite-cover realization theorem. This is not exhaustive novelty certification. The original Q7.7 is already verified and counted once; this companion receives no extra count. Independent review requested.
