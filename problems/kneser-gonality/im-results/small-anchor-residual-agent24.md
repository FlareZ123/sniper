# Seven upper-order ordinary Kneser certificates by small dense anchors

Agent 24, 30 November 2026. **Candidate finite companion, locally executed exact arithmetic; independent review and external novelty pending.** No new original-problem count. This uses Agent 27's [maximum-average-component residual bound](exact-ordinary-k4-agent27.md), with a new forced-small-anchor strategy instead of enumerating entire components.

## Theorem

For the seven parameter pairs below, the scramble number and divisorial gonality of KG(n,k) both equal M=C(n-1,k). In particular KG(14,5) has both invariants equal to 1287. Together with the [ordinary rank-density and capacity bridge](exterior-rank-density-agent24.md), this proves equality at every n>=14 for k=5. The critical n=13 remains unresolved by this manuscript.

| n | k | connected-egg size q | D | exact harmonic blocks | anchor cases |
|---:|---:|---:|---:|---:|---|
| 14 | 5 | 11 | 66 | 26 | 1 edge, 6 four-cycles, 119 K3,3 |
| 17 | 6 | 18 | 242 | 44 | 1 edge, 5 paths of length two |
| 20 | 7 | 30 | 902 | 60 | 1 edge |
| 23 | 8 | 50 | 3383 | 90 | 1 edge |
| 26 | 9 | 85 | 12760 | 115 | 1 edge |
| 29 | 10 | 143 | 48372 | 160 | 1 edge |
| 32 | 11 | 241 | 184195 | 196 | 1 edge |

Each n is 3k-1. Thus the independent sufficient region extends to n>=3k-1 for k=5..11; these statements do not resolve smaller transition orders.

## 1. Reduction and residual inequality

Put N=C(n,k), alpha=C(n-1,k-1), d=C(n-k,k), g=d-C(n-k-2,k-2). Every graph here is triangle-free because n<3k. For a shore of size u<=N/2 the edge boundary is at least both g*u*(N-u)/N (ordinary Kneser spectral gap) and d*u-2*floor(u^2/4) (Mantel). The checker verifies the latter at every integer u>=q before the former reaches M. Then monotonicity of u*(N-u) guarantees the egg-cut lower bound M for all u>=q. By Erdős–Ko–Rado, alpha is the independence number. It suffices to show every family F of alpha+1 vertices contains a connected component of size >=q. The full star complement is a rank-one divisor of degree M, so the resulting order-M scramble gives sn=gon=M.

Suppose otherwise. Let C be a component of maximum average degree s=2e(C)/|C|, necessarily nontrivial. Set L=q-1. Every component has size <=L and s<=L/2 by Mantel. Let T be any anchor contained in C that includes an edge. Then F minus C is contained in the common nonneighbor family R_T, defined as all k-sets intersecting every anchor vertex. Its characteristic vector x has x^T A_R x <= s|F minus C|, by the choice of maximum-average-degree component. Let P=A_R+D I. The exact harmonic test below gives P>=I/1000 for every such anchor, as a principal submatrix of the residual of one edge. Cauchy–Schwarz in the P-inner product gives

    |F minus C| <= (D+s) 1^T P^(-1) 1.

But |F minus C|>=alpha+1-L. An upper bound smaller than this is a contradiction.

## 2. New forced-anchor proof at (14,5)

Here L=10 and alpha+1-L=706. If s<=3, an edge anchor suffices: the certified upper bound for the inverse sum is <10.206615, and 69 times this bound is <706.

If s>3, C contains a four-cycle. Indeed, in a triangle-free C4-free graph on m<=10 vertices every pair of nonadjacent vertices has at most one common neighbor. Thus sum_v C(deg(v),2)<=C(m,2)-e(C). Jensen's inequality implies s^2<=m-1<=9, contradicting s>3. Every four-cycle anchor has certified inverse sum <9.974477. If s<=23/5=4.6, then (66+23/5) times that bound is <706.

Otherwise s>4.6 implies m=10 and e(C)>=24 by Mantel and integrality. Such a graph is bipartite: if it has a shortest odd cycle of length ell>=5, this cycle is chordless, and each outside vertex has at most (ell-1)/2 neighbors on it, since those neighbors form an independent set on the cycle. Mantel on the complement of the cycle gives e(C)<=ell+(10-ell)(ell-1)/2+floor((10-ell)^2/4), which is at most 21 for ell=5,7,9. This contradicts e(C)>=24. In a bipartition with m=10 and >=24 edges the two side sizes are 4,6 or 5,5 (up to order), and there is at most one missing cross edge. Such a graph contains K3,3: choose three vertices on each side avoiding an endpoint of the possible missing edge. The certified inverse sum for every K3,3 anchor is <9.906030, and (66+5) times this bound is <706. This exhausts all s.

At (17,6), if s<=1 the edge test suffices; otherwise C has a vertex with at least two neighbors, so it contains a path of length two. The path test suffices even at s=L/2. For the other five pairs, the single-edge test already suffices at s=L/2.

## 3. Certificate construction

The [replay](../sims/small-anchor-residual-agent24.py) uses the orbit quotient and harmonic Gram construction proved by Agent 27, Sections 2–3 of the linked manuscript, adapted from Agent 5. Specifically, partition the ground set into membership cells of the anchor, sizes m_i. Types p with sum p_i=k and intersecting each anchor member have multiplicities w_p=prod_i C(m_i,p_i). The number of neighbors of type q of a fixed type p vertex is prod_i C(m_i-p_i,q_i). Add D to the diagonal to obtain the quotient P. It is self-adjoint for the weighted inner product.

For an edge anchor the cell sizes are k,k,n-2k. On each product harmonic block indexed by j_i<=m_i/2, retain types with j_i<=p_i<=m_i-j_i. The norm weight is v_p=prod_i C(m_i-2j_i,p_i-j_i); the disjointness multiplier is prod_i (-1)^j_i C(m_i-p_i-j_i,q_i-j_i). The checker builds the symmetric Gram matrix for 1000*A_R+(1000D-1)I on every nonempty block, and proves all leading principal minors positive by fraction-free Bareiss elimination, including exact divisibility checks. Thus P>=I/1000; every larger anchor residual inherits this lower bound.

For each anchor a floating-point solve proposes the orbit-constant vector y=z/Q, Q=10^15, but the bound is exactly

    1^T P^(-1) 1 <= 2*1^T y-y^T P y+1000*||1-P y||^2.

All terms are evaluated in Python integer arithmetic with the orbit weights and Fraction, and all final comparisons are rational. No floating-point eigenvalue or inverse is trusted; a poor proposal can only fail the check. The displayed decimal values are rounded upward only for readability.

## 4. Exhaustive small anchor enumeration

For P3 start with a fixed edge. The new vertex is disjoint from one endpoint, and distinct from both. Under the stabilizer of the labeled edge, the membership-cell counts classify all possible new vertices up to permutation. The code enumerates every possible such count vector, requiring sum k.

For C4, opposite vertices have unions of sizes k+a,k+b with 1<=a,b<=k. These two unions are disjoint by the four required cross adjacencies, and 2k+a+b<=n. The membership-cell sizes are consequently determined by a,b: the left pair's two exclusive cells both have size a, its common cell size k-a, similarly for the right pair, and all unused points form the remaining cell. This is exhaustive for labeled four-cycles. At (14,5) there are six ordered pairs.

For K3,3, extend a C4 by one right vertex disjoint from the two left vertices, then one left vertex disjoint from all three right vertices. At each step enumerate the cell-count vectors of the new vertex, exclude equality with an existing vertex, and split every cell by its membership in the new vertex. A labeled anchor has a pointwise stabilizer acting as the full symmetric group within each membership cell. Thus every possible extension is represented; no graph isomorphism heuristic or unproved pruning is used. Duplicates are harmless. There are 119 labeled extension types at (14,5). Since all seven graph parameters have n<3k, the sides are automatically independent, so required complete bipartite subgraphs are induced as well (not needed for the residual argument).

## 5. Executed results and limits

Run OPENBLAS_NUM_THREADS=1 python3 problems/kneser-gonality/sims/small-anchor-residual-agent24.py. All seven rows passed locally. Only the exact rational proof decisions matter; the output includes decimal summaries of inverse bounds.

This is not a full rank-five classification: at n=13 the current edge/P3/C4 bounds do not suffice. More generally the large critical component-size allowances at smaller n require stronger arguments. The method is deliberately distinct from enumerating every connected component through size q-1; it proves the upper-order companion using at most six anchor vertices. Independent verification and scoped priority review remain pending. No new original count.
