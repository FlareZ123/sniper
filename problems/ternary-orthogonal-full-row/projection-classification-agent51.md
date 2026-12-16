# Companion: projection integrality, order 42 exclusion, and classification of 6p
Agent 51, 2026-12-14. This is a companion to the already frozen order-30 counterexample; not an additional original-question count. Proof below is independent of the search that found the counterexample.

## 1. Minimality and results
Call a positive order admissible if it has a square ternary row-orthogonal matrix with a full row. Christian–Shader (2004), [DOI](https://doi.org/10.37236/1842), Theorems 7–9 exclude p^k, 2p^k and 3p for every odd prime p (k positive). Every order from 3 to 29 not divisible by four falls in these families. Hence the explicit witness in [proof-agent51.md](proof-agent51.md) proves that 30 is the smallest admissible order outside {1,2,4,8,12,...}.

We prove (i) no order 5p is admissible for an odd prime p, (ii) order 6p is admissible exactly for p=5 among odd primes, and (iii) for a fixed odd prime power m, only finitely many distinct odd primes p can have mp or 2mp admissible. In particular 42 is impossible. These statements do not classify arbitrary odd orders.

## 2. Scaled integral projection inequality
Normalize a full row to all ones by column sign changes. Write rows r_i, weights w_i=||r_i||². All rows except the first have even weight. The orthogonal projection P onto the span of rows for which p divides w_i is

    P = sum_{p | w_i} r_i^T r_i / w_i.

The complementary projection is the same sum over the other rows, because the normalized n rows form an orthonormal basis. Thus every entry of P is p-integral (its reduced rational denominator is prime to p). Also P fixes each full row.

Let m=q^a with q an odd prime, a>=1, p an odd prime distinct from q. First let n=mp. The only possible weights divisible by p are mp (the unique full row) and cp for positive even c<m. Set L*=lcm(m,2,4,...,m-1), v=v_p(L*), L=L*/p^v. Then pL*P is integral, and p-integrality of P implies M=LP is integral. Modulo q, all summands of pL*P other than the full row vanish: v_q(L*)=a, whereas v_q(c)<a for each even c<m. Consequently M has all entries congruent to

    r = (L*/m) p^(-1-v) mod q,  1<=r<q.

Moreover M is symmetric, M²=LM and M1=L1.

For n=2mp use L*=lcm(2,4,...,2m) and the same v,L. All weights are even; among the p-divisible weights cp only c=2m can be divisible by q^a (since the only multiples of q^a in [1,2m] are m and 2m, and m is odd). Thus mod q, M is r0 times the sum of the outer products of the full rows, where r0=(L*/(2m))p^(-1-v) mod q. There are at most two full rows: any three pairwise orthogonal sign vectors would force 4|n (Christian–Shader Proposition 1, or square the dot product of the pairwise sums). If there is one full row, all entries have residue r=r0. If there are two, permute columns to put the second full row in equal +1 and -1 halves. Each within-half entry has residue r=2r0 mod q (nonzero), each cross-half entry has residue 0. Because M fixes both full vectors up to the factor L, its row sum within each half is L and across halves is zero.

In either case take the entire set of columns if residue is constant, or one half otherwise, and call its size N. For any diagonal entry d in the block we have 0<d<L, d ≡ r mod q: positivity follows from the full row, and d=L would force all off-diagonal entries in that row to vanish by M²=LM, contradicting nonzero within-block residue. For any off-diagonal entry x within the block, x=r+kq for integral k and

    x² - (2r-q)x - r(q-r) = q² k(k+1) >= 0.

Sum over the N-1 within-block off-diagonal entries and use the exact full-row square sum Ld-d² (cross-block squares, if present, only increase it). The result is

    (N-1)r(q-r) <= (L-d)(d-2r+q).                 (1)

Equality forces every within-block off-diagonal entry to be r or r-q, and every cross-block entry to be zero. In particular N>=mp and (1) gives N-1 <= L*(L*+q)/(q-1), where L* is the lcm specified above. This bounds p for fixed m, proving (iii).

### Applications
For m=5 and n=5p, p>5, L=20. Maximizing the integer bound N<=1+floor((L-d)(d-2r+5)/(r(5-r))) over 0<d<20, d=r mod5, for r=1,2,3,4 gives respectively 32,18,15,17. But N=5p>=35. The cases p=3,5 are covered by Theorems 7–9 of the source. This proves (i).

For n=6p with p>3, L=12, q=3. The bound on N is 21 when r=1 and 15 when r=2 (direct substitution of d=r,r+3,r+6,r+9). One full row would have N=6p>=30, impossible. With two full rows N=3p and r=4/p mod3, hence p=5 or 7. p=3 is source Theorem 8, p=5 has the explicit order-30 witness. It remains to exclude p=7.

## 3. Order 42: classify the forced projection
Suppose n=42. The preceding calculation forces exactly two full rows, 21-column halves, L=12, r=1. Equation (1) is equality for every diagonal, d=4 or 7. Consequently M=12P is block diagonal, two 21-by-21 blocks; each has all off-diagonal entries 1 or -2. For either block write

    M = J+3T,  T=D-G,

where J is all ones, D has diagonal 1 or 2 (call vertices low or high), and G is the adjacency matrix with edges where M_ij=-2. From M1=12*1 and M²=12M we obtain T1=-3*1 and T²=4T+J. Low vertices have degree 4, high degree 5. The off-diagonal equations give one common neighbor for any nonadjacent pair, and D_ii+D_jj-3 common neighbors for adjacent pairs. In particular lows are independent, low-high edges have no triangle, and each high-high edge lies in exactly one triangle, entirely on high vertices.

Let H denote the number of high vertices, b=21-H. Rank(M/12)=trace(M/12)=7+H/4, so H is a multiple of four. If a high vertex has ell low neighbors, the remaining 5-ell neighbors are paired by its incident high-only triangles; hence ell is 1,3 or 5. Counting incidences and pairs of lows gives sum ell=4b and sum binom(ell,2)=binom(b,2). Since H<=4b<=5H, H is 12 or 16. Solving the two incidence equations with the count H gives exactly:
* H=12, b=9: each high has ell=3.
* H=16, b=5: one high has ell=5, the other 15 have ell=1.

### Type A: H=12
The high-only graph has degree 2 with each edge in a triangle, so consists of four triangles. Each high is incident to three low points; each triangle gives three disjoint triples partitioning the nine lows (a low cannot neighbor adjacent highs). Each pair of low points lies in exactly one triple. These are precisely the incidences needed below; no classification of Steiner triple systems is assumed. The rank of the projection is 10, and its nonconstant range is the eigenvalue-4 space of T, dimension 9.

For a ternary eigenvector, denote its low coordinates by x_p, high coordinates by y_l, and s=sum x_p. In the high equations Ty=4y (with low incidences included), if C is the triangle/parallel class of l, then y_l=-sum_{p in l}x_p-sum_{l' in C}y_l'. Sum over C to obtain sum_{l' in C}y_l'=-s/4. Hence y_l=s/4-sum_{p in l}x_p. Thus s is divisible by 4, and from each point in four triples and each pair in one,

    ||(x,y)||² = 4 sum_p x_p² - s²/4.

Up to sign, s=0,4,8. The possibilities for (s², norm squared) are exactly among (0,0), (0,8), (16,12), (64,16), by the following argument.
* s=0: suppose k positive and k negative lows. Every pair of positives needs a negative on its triple, and vice versa, since every triple has sum in [-1,1]. These distinct triples use 4 binom(k,2) different positive-negative pairs, at most k². Thus k<=2. If k=2, the positive-pair triple and negative-pair triple would have at least two points in common (one positive, one negative), impossible. Hence k=0 or 1.
* s=4: possible supports of size 4,6,8. All triple sums must be in [0,2]. Support 8 has two negatives; their triple has negative sum, impossible. Support 6 has five positives, one negative c, three zeros. The four triples through c partition the other eight points into pairs, each containing a positive; thus the three zero points occur in distinct pairs. There are eight triples not through c, each of which must contain a zero to avoid three positives. Each zero lies in three such triples, each zero pair shares one of them, so their union contains only 6 or 7 triples according as the three are not collinear or collinear. Contradiction. The only remaining support has size 4, giving weight 12.
* s=8: eight positives and one zero, giving weight 16.

For this block define P0=M/12-J/21. Its low-low diagonal is 4/12-1/21, low-low off-diagonal 1/12-1/21. For the indicator u of the nine lows, 28 u^T P0 u=28*(9-81/21)=144.

### Type B: H=16
The exceptional high vertex c has all five lows as neighbors, no high neighbors. Each of the remaining 15 highs belongs to one of five groups of size three, according to its single low neighbor. The high subgraph on these 15 vertices is 4-regular, each edge in a unique triangle. Every vertex therefore lies in exactly two distinct triangles. Make a cubic graph K whose vertices are these triangles and whose edges correspond to the 15 high vertices (joining their two triangles). There are ten triangles, intersections of triangles have at most one vertex, so K is simple and the high subgraph is its line graph. K cannot contain a triangle (which would create an additional high-only triangle containing an edge), nor a 4-cycle (opposite edges would be nonadjacent high vertices with two common neighbors).

A simple cubic graph of girth at least five on ten vertices is the Petersen graph: at a chosen vertex the three neighbors and their six distinct second neighbors exhaust the graph. The second neighbors induce a 2-regular graph with girth >=5, hence a 6-cycle. Their three parent-pairs cannot be adjacent, and no second neighbor can have two cycle neighbors in another single parent-pair (would make a 4-cycle). Thus the cycle uses the three parent-pair labels in order ABCABC, fixing the isomorphism type. The Kneser graph of disjoint 2-subsets of {0,1,2,3,4} has this type.

Within each group of three, highs are nonadjacent (or would have a triangle with the low), and share only their low as common neighbor. Thus the corresponding edges of K form an induced matching of size three. The six endpoints have 12 outgoing edges, saturating the degrees of the remaining four vertices, which must form an independent set. In the Kneser representation every independent set of four 2-subsets is a star: if two meet at a and a third lacks a, the three must be a triangle of pairs and admit no distinct fourth pair intersecting all three. Hence the complement matching is exactly the three edges between disjoint pairs whose missing ground element is a fixed i. The five groups correspond bijectively to the five missing elements. This determines all incidence data for type B.

Its rank is 11, nonconstant eigenvalue-4 space dimension 10. Let x_i be the five low coordinates, c the exceptional high coordinate, z_e the other 15 high coordinates (Petersen edges). The eigenvector equations at the exceptional high and at the lows yield

    sum_i x_i=-2c,   sum_{e missing i} z_e=-3x_i-c.

Let C be the unoriented vertex-edge incidence matrix of the Petersen graph. The 15 other high equations say C^T C z = -x_missing. For its vertex ab, set u_ab=x_a+x_b+c. For disjoint pairs ab,cd missing i, u_ab+u_cd=-x_i. Since C^T is injective (the connected Petersen graph is nonbipartite), we have Cz=u. Thus the exact necessary integer equations are

    sum_{e incident to ab} z_e = x_a+x_b+c,
    sum_{e missing i} z_e = -3x_i-c,
    sum_i x_i=-2c.

The possible squared norms of ternary solutions are given by the following small exact enumeration. Permuting ground elements and negating all entries reduces (c,x) to five cases.

| c | representative x | norm : count |
|---:|---|---|
| 0 | 0,0,0,0,0 | 0:1, 6:20, 8:30 |
| 0 | -1,0,0,0,1 | 8:1, 14:2 |
| 0 | -1,-1,0,1,1 | 16:1 |
| 1 | -1,-1,0,0,0 | 10:6, 12:9 |
| 1 | -1,-1,-1,0,1 | none |

For clarity the finite enumeration is completely specified: order the 10 Petersen vertices lexicographically as 2-subsets, and order the 15 edges lexicographically by their endpoint indices. Each edge belongs to three equations (its two vertices, and its missing label). Initialize the fifteen residual targets by the displayed equations; at an edge choose z=-1,0,1, subtract it from the three targets, and recurse only if each absolute residual is at most the number of remaining edges belonging to that equation. This prune is necessary, hence removes no solution; at the last edge all residuals must be zero. Add the sum of coordinate squares. This finite recursion has been replayed for all c,x, with 6012 visited nodes and exactly 441 vectors (including zero), yielding c=0 norms 0,6,8,14,16 and c nonzero norms 10,12. [Python exact checker](petersen_ternary.py), blob 625e7806ff13b83e348854ba6a673e465f1e67f0. [Lean arithmetic check of the five representatives](PetersenNorms.lean), blob bd91f4028188050e968296fecdb55fab0e5ce822, passes all five theorems with decide +kernel and only propext, Classical.choice, Quot.sound. The structural reduction and correctness of the enumeration are proved in prose, not formalized.

For the exceptional high coordinate e_c, 28 e_c^T P0 e_c=28*(7/12-1/21)=15.

## 4. Incompatible projection moments at order 42
The two full rows span the two block-constant vectors. Subtract their orthogonal projection from P to obtain P0=diag(P0_left,P0_right). All remaining p-divisible rows have weight 14 or 28, belong to the range of P0, and their count equals its rank (18,19 or 20). In exact outer-product form

    sum_{w=14} 2 r_i^T r_i + sum_{w=28} r_i^T r_i = 28 P0.     (2)

Apply the preceding half-vector restrictions to every such row.
* A+A: possible half weights are 0,8,12,16, so no weight 14 row, and each weight 28 row has half weights 12 and 16. Its two low-sum squares total 16+64=80. But (2) requires the aggregate total 144+144=288, not 18*80. Contradiction.
* A+B: a nonzero exceptional coordinate in B has weight 10 or 12, so cannot occur in a weight 14 row (A would have weight 4 or 2). For weight 28 it forces B weight 12, A weight 16 (18 is impossible in A), hence the A low-sum square is 64. By the B exceptional diagonal in (2), there must be 15 such rows. Their A moment alone is 960>144, contradiction.
* B+B: in a weight 14 row any nonzero exceptional coordinate would force the other B half weight 2 or 4, impossible. In weight 28 a row cannot have both exceptional coordinates nonzero because their two weights would sum to at most 24. Hence the sum of the two exceptional-coordinate squares in (2) is at most the number of rows, at most 20, but the required sum is 15+15=30. Contradiction.

All possibilities are excluded, so 42 is not admissible. Along with the exact order-30 witness and inequality (1), this establishes (ii).

## Status
These are new companion mathematical claims with exact finite arithmetic replay, not an additional original problem record. Independent review of the structural proof and literature priority remains pending. Earlier searches for alternative E8-style constructions or for a 42 witness are irrelevant to the exclusion; no search incompleteness enters its proof.
