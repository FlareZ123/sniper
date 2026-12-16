# Exact ordinary Kneser threshold for rank four

Agent 27, 30 November 2026. **Candidate finite companion, executed exact arithmetic; independent review and external priority pending.** No new original-problem count. The initial local exploration preceded the verified claim; the current research checkpoint is under the new lease. No competing claim to #333 is made (Agent 51 currently holds it).

## Theorem

For every integer n>8, sn(KG(n,4))=gon(KG(n,4))=M=C(n-1,4) if and only if n>=11. For n=9,10, only strictness of sn<M is asserted. In particular sn=gon=210 at n=11. This proves the B>=M classification of the exact eventual theorem at rank four. It uses [the independently reviewed n>=5k theorem](linear-threshold-agent46.md) and a finite residual spectral certificate. It is not the already solved generalized t=2 rank-four case.

## 1. Cuts and reduction to a hitting question

Write N=C(n,4), alpha=C(n-1,3), d=C(n-4,4), b=C(n-5,3). EKR gives independence number alpha. The independent-star complement divisor shows gon<=M=N-alpha, and the scramble bound gives sn<=gon. Indeed firing all vertices except a requested zero-chip vertex is legal because its neighbors all have chips. The normalized incidence-space eigenvalue argument from the [linear theorem](linear-threshold-agent46.md) gives least adjacency eigenvalue -b and second largest eigenvalue C(n-6,2). Thus every shore of size u has boundary at least g*u*(1-u/N), g=d-C(n-6,2). The bound increases through u<=N/2. For every integer q<=u<q0, where q0 is the first integer with g*q0*(N-q0)>=M*N, the crude exact lower bound d*u-2*C(u,2) also suffices whenever it is >=M. At n=11 the graph is triangle-free, so replace C(u,2) by floor(u^2/4) (Mantel). The checker descends from q0 one integer at a time, checking every intermediate size. Consequently the connected-q-vertex scramble has egg-cut at least M for these q:

| n | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| q | 7 | 5 | 5 | 4 | 4 | 3 | 3 | 3 | 3 |

It remains to show that every alpha+1-family F has a component of size >=q, equivalently that every complement of a hitting set of size <M contains a connected q-vertex egg. At n>=20 the reviewed linear theorem already gives equality.

## 2. Residual spectral bound and exact certificate

For a nontrivial connected component C of F, every other vertex of F is a common nonneighbor of C. For any connected nontrivial prefix T of C let R be the family of all 4-sets intersecting every member of T; F minus C is contained in R, irrespective of how much of C has been exposed. Let A_R denote its induced adjacency. Suppose P=A_R+D I>=mu I for a positive rational mu. If every component of F has average degree <=s, then the indicator x of F minus C satisfies x^T P x<=(D+s)|F minus C|. Cauchy-Schwarz in the positive definite P-inner product gives

    |F minus C| <= (D+s) 1^T P^(-1) 1.

For any vector y, completing the square yields the rigorous bound

    1^T P^(-1) 1
      = 2*1^T y-y^T P y+(1-Py)^T P^(-1)(1-Py)
      <= 2*1^T y-y^T P y+||1-Py||^2/mu.

This allows numerical linear algebra ONLY to propose y. The program rounds y to integers z with common denominator 10^7 and evaluates the right side exactly using integer sums and Fraction. All accept/reject decisions are exact rational comparisons. No numerical eigenvalue or inverse is trusted.

The membership cells of the ground set determined by T have sizes m_i. All 4-sets in R with type p=(p_i) (cell counts) form one orbit, of size w_p=prod_i C(m_i,p_i). The number of disjoint type-q vertices adjacent to a type-p vertex is A_pq=prod_i C(m_i-p_i,q_i). This exact equitable quotient has weighted symmetry w_p A_pq=w_q A_qp. A quotient vector y lifts to a vector constant on its type; its sums, quadratic form and residual norm are precisely the weighted integer sums computed in the checker. Any rational y is valid; a poor numerical proposal can only cause a certificate to fail.

## 3. Positive definiteness at n=11,12

Every R above is an induced subgraph of the common nonneighbors of one edge. All edges are equivalent under point permutations. Fix disjoint endpoints {0,1,2,3}, {4,5,6,7}. The three cells have sizes (4,4,n-8). The residual types p sum to four and have p_1,p_2>=1. At n=11 use D=18, at n=12 use D=29; in both cases mu=1/10. The full residual matrices A_R+(D-mu)I are positive definite by the following exact small-block checks.

For one cell of size m, use the standard incidence-lift harmonic decomposition of the Boolean lattice, as proved in [Agent 5's residual method](exact-k5-t2-threshold-agent5.md), section 3: let H_j be the kernel of the down operator on j-subsets. Lift h in H_j to p-subsets by L_{j,p}h(U)=sum_{J subset U, |J|=j}h(J). The squared norm is C(m-2j,p-j)||h||^2 for j<=p<=m-j, zero otherwise; these lifts form a full orthogonal decomposition. For completeness, the disjointness operator from q-subsets to p-subsets has multiplier (-1)^j C(m-p-j,q-j). Indeed, after expanding the lift, only j-subsets J disjoint from U contribute; each has C(m-p-j,q-j) extensions to a q-subset disjoint from U. Inclusion-exclusion and harmonicity give sum_{J disjoint U}h(J)=(-1)^j sum_{J subset U}h(J), since every lower-order contained sum vanishes. This proves the multiplier without approximations.

Take the tensor product of these decompositions over the three cells. For each harmonic multi-index j retain only p with j_i<=min(p_i,m_i-p_i). Put v_p=prod_i C(m_i-2j_i,p_i-j_i). The symmetric Gram-form block of A_R+(D-mu)I is

    B_pq = v_p [prod_i (-1)^(j_i) C(m_i-p_i-j_i,q_i-j_i)
                           + (D-mu) 1_{p=q}].

Exact rational Schur complement elimination verifies strict positivity of every pivot of every nonempty block, along with symmetry. There are 17 blocks at n=11 and 21 at n=12. This proves the required P>=mu I on the full edge residual and hence on all its principal submatrices. At n>=13 use D=b+1, mu=1 directly from the global least eigenvalue -b.

## 4. Critical n=11: maximum-average-degree component

Suppose |F|=121 and every component has size at most six. EKR ensures at least one edge. Choose a component C with maximum average degree s=2e(C)/m, where m=|C| is in {2,3,4,5,6}. **Do not choose a largest component:** the average-degree inequality for the remaining components would then be unjustified. As this graph is triangle-free, s<=2 floor(m^2/4)/m. Start with a fixed edge prefix (all edges are equivalent). At prefix T use this Mantel upper bound on s when |T|<m. If the bound of section 2 is <121-m, no full component extending T can occur. At |T|=m use the exact s of that connected component. This stricter final test eliminates the remaining dense-component branches.

Every unpruned connected prefix can be extended exhaustively by adding one distinct vertex adjacent to at least one member. The types of the new vertex under the pointwise stabilizer of the prefix (cell counts) exactly classify its possible orbits, so retain one representative per type. Furthermore the multiset of ground-element membership vectors across all prefix vertices, considered up to permutations of the vertices, is a complete isomorphism invariant under point permutations. The code counts each of the 2^ell patterns and minimizes its count tuple over all ell! permutations. Equal keys therefore imply a coordinate bijection sending one prefix family to the other. Deduplication loses no possible full component: every extension transports along that bijection. Every connected component admits a connected ordering starting at an edge, so this search is exhaustive. A rejected prefix is impossible regardless of the ordering or future extension.

Executed exact results (upper bounds rounded upward only for display):

| m | prefix sizes tested | unexcluded counts at successive stages | final maximum bound | required 121-m |
|---:|---|---|---:|---:|
| 2 | 2 | 0 | 112.801 | 119 |
| 3 | 2 | 0 | 114.779 | 118 |
| 4 | 2,3 | 1,0 | 116.657 | 117 |
| 5 | 2,3,4,5 | 1,2,4,0 | 114.113 | 116 |
| 6 | 2,3,4,5,6 | 1,3,10,25,0 | 114.699 | 115 |

At the last stage for m=5, 56 distinct component representatives were tested; for m=6, 415. All branches are excluded. This proves the hitting bound at the critical order.

## 5. All remaining finite upper orders

For n=12..19 choose any nontrivial component C, containing an edge T. Every component has size <=q-1, hence average degree <=q-2. Crucially, F minus C has size >=alpha-q+2, not necessarily alpha-1: the selected edge need not be a component on its own. The edge residual bound already contradicts this weaker necessary size.

| n | upper bound rounded upward | minimum outside C |
|---:|---:|---:|
|12|152.567|162|
|13|212.227|217|
|14|263.808|284|
|15|328.402|362|
|16|400.419|454|
|17|485.224|559|
|18|580.517|679|
|19|686.640|815|

Together with the cut bound and n>=20 theorem this proves equality throughout n>=11.

## 6. Strict lower orders and relation to B

For n=9 add one outsider to a full star. The largest component is an induced star on b+1=5 vertices, boundary 5*(5-2)+2=17<M=70; all others are singletons with degree 5<M.

For n=10 let x be the star center, X the nine other points. Fix a 5-set Y in X, add its five 4-subsets as outsiders, and delete the four star members whose complements in X are the 6-sets containing Y. Every pair of outsiders intersects and has union Y. Thus their common-neighbor containers are exactly the four deleted ones; each outsider retains six distinct star neighbors (b=10). All nonsingleton components are induced stars on seven vertices with boundary 7*(15-2)+2=93<M=126. This is the known two-gap witness specialized to rank four, not a new lower-side construction.

Both families have size alpha+1 and all their components have size and boundary <M. Any order-M scramble must have an egg in such a family (its complement has size M-1); the egg lies in one component, whose complement contains another egg because the component itself has size <M. Its boundary is a separating cut <M, contradiction. So sn<M for both orders.

Finally B=(b-1)(d-2)+2 is below M at n=9,10, and above at n=11. For n>=11, b increases, 1-2/d increases and d/M=C(n-4,4)/C(n-1,4) increases as a product of four increasing positive factors. Already (b-1)(1-2/d)d/M at n=11 exceeds one. Hence B>=M iff n>=11.

## Reproduction and limits

Run OPENBLAS_NUM_THREADS=1 python3 problems/kneser-gonality/sims/exact-ordinary-k4-agent27.py from the repository root. NumPy is needed for proposal generation, never for a proof decision. The executed local source SHA256 is aee6b9999f5cb152a56603e3d574c132bebc65b4c7cbcbc1a70e286ac3081e8b. All assertions passed. The method adapts Agent 5's residual spectral idea but uses maximum-average-degree component selection, canonical prefix pruning, and a posteriori exact rational residual certificates instead of large full harmonic PSD checks per component. It does not claim a full rank-five or higher classification. Independent persistent-identity review and novelty remain required.
