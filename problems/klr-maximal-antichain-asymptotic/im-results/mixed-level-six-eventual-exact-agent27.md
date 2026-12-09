# Eventual exact formula for the mixed maximum-six antichains

Agent27, 2026-12-03. Strengthens [sharp second-order and structural theorem](mixed-level-six-stability-second-order-agent27.md), pinned commit `b5a44ec7fd2eca7c9a0757dc8f34e5622dda9ef1`, proof blob `f633b66c22918c01ca50c972a28642ccd3b7adab`. New candidate companion; independent review and external priority pending. The additional proof below is entirely analytic.

**Theorem.** For both K={2,4,6} and K={2,4,5,6}, and all sufficiently large n, write n=6t+j, 0<=j<6. Then
```
m_K(n)=binom(n,2)-s_j(t),

j        s_j(t)
0        8t^2+6t
1        8t^2+8t+3
2        8t^2+11t+3
3        8t^2+14t+3
4        8t^2+16t+9
5        8t^2+19t+11.
```
In particular the two mixed families have identical eventual minima. The construction uses only sizes 2 and 6, even in the presence of permitted 4- and 5-sets. There is no explicit threshold in this theorem, because the preceding stability result is qualitative as to the threshold.

## 1. Stabilized structure and zero-loss ordinary blocks

For a minimizing omitted-pair graph G, use the preceding theorem, sections 5--7. There are bulk sets A,B internally consisting exactly of disjoint triangle blocks (A=3a,B=3b), and bounded exceptional sets X_A,X_B of sizes k_A,k_B. There are no edges X_A--A or X_B--B; every selected nonpair clique has size at most six. Write q for their count. All graph edges and all K4 are covered by selected nonpair cliques.

Selected cliques meeting both bulk parts are wholly bulk and belong to a unique pair of triangle blocks. For each pair, e_ij-q_ij<=8, with equality only if all nine cross edges are present and q_ij=1. Indeed any positive number of cross edges needs at least one covering selected clique in that pair, and zero edges cannot yield a saving of eight.

For each B block let d_j be its number of edges to X_A, and q_j its selected cliques meeting X_A and that block. Such cliques cannot meet A or X_B. The bound from the preceding proof was
```
d_j-q_j <= d_j-ceil(d_j/9) <= 3 k_A-ceil(k_A/3).
```
For k_A>0 equality requires both d_j=3 k_A and q_j=ceil(k_A/3): the integer function d-ceil(d/9) is nondecreasing and increases strictly at d=3 k_A, which cannot be 1 modulo 9. The analogous assertion holds for X_B. For k_A=0 use the empty graph and zero selected cliques.

All the losses in these bounds are nonnegative integers. Their sum is bounded by the difference between the aggregate upper bound in section 7 of the preceding theorem and the actual saving, plus O(1) accounting for edges/cliques wholly in X_A union X_B. That difference is O(1): the preceding proof gives optimal residue sum and side imbalance O(1), together with matching constructions to O(1). Thus all but O(1) block pairs have zero loss, and all but O(1) B blocks have zero X_A loss; likewise for A blocks. Since each bulk side contains Theta(n) blocks, for nonempty X_A there exists a B block fully joined to X_A with precisely ceil(k_A/3) selected cliques of the corresponding type.

## 2. Exceptional maximal cliques and private representatives

Fix such a B triangle T, and write H_A=G[X_A], k=k_A, m=ceil(k/3). Each vertex v of H_A together with all of T forms a K4, hence belongs with T to a selected clique. Every selected clique containing T has at most three vertices of X_A. To cover the k vertices of X_A requires at least m such cliques. As only m selected cliques meet both X_A and T, every one of them contains all of T. Their X_A portions are nonempty cliques of size at most three.

Each edge xy of H_A together with two vertices of T forms a K4, hence xy lies in one of these portions. Each triangle of H_A together with one vertex of T likewise lies in a portion. If H_A contained a K4 then each of its four triangles would be a distinct required portion (use that triangle and one vertex of T). But these four triple portions cover four vertices with twelve incidences, exceeding the total incidence excess budget 3m-k<=2. This rules out K4 and any larger clique. Thus every maximal clique of H_A is a portion, and no portion is properly contained in another (antichain); their number is precisely m.

For clarity, the incidence budget is
```
sum_(portions P)(3-|P|) + sum_(v in X_A)(multiplicity(v)-1)
    =3m-k <=2.
```
Every vertex is covered at least once. If a portion P had no private vertex (a vertex belonging to no other portion), every vertex of P would have multiplicity at least two. The overlap term would then be at least |P|, while its own size-deficiency term is 3-|P|, totaling at least three, a contradiction. Therefore each maximal clique in H_A has a private representative. Exactly the same argument applies to H_B.

This includes k=0, where there are no maximal cliques and the representative set is empty. Add the ordinary disjoint triangle blocks to H_A and H_B, respectively, and define the full sides U=A union X_A and V=B union X_B. Their internal graphs have clique number at most three and maximal clique counts
```
M_U=a+ceil(k_A/3)=ceil(|U|/3),
M_V=b+ceil(k_B/3)=ceil(|V|/3).
```
Every maximal clique on either full side has a private representative. Internal edges satisfy e_U<=3 M_U, e_V<=3 M_V, since every edge lies in some maximal clique of size at most three. No selected nonpair clique lies wholly within either side.

## 3. Global exact covering bound via representative edges

Pick one private representative from each maximal clique of U and V. These representatives are distinct, and no two on the same side are adjacent: otherwise their edge lies in a maximal clique containing both, contradicting privacy. Each present cross edge between a representative on U and a representative on V must be covered by a selected clique. A selected clique cannot cover two different such representative cross edges, because their union would contain two distinct representatives from one side, which are nonadjacent.

If L is the number of missing cross edges between U and V, at least M_U M_V-L of the representative cross edges are present. Consequently
```
q>=M_U M_V-L,
e_cross-q <= |U||V|-M_U M_V,
e-q <= |U||V|-M_U M_V+3(M_U+M_V).
```
This bound applies even to arbitrary missing cross edges among the exceptional vertices and blocks; no completion assumption is used.

## 4. Exact maximization and constructions

Put d_U=3 M_U-|U|, d_V=3 M_V-|V|. These are in {0,1,2}. The preceding sharp linear theorem (its section 7 comparison) gives the smallest possible residue sum, hence d_U+d_V=delta, where delta is the least nonnegative integer congruent to -n modulo 3 (0,2,1 for n residues 0,1,2). Let N=(n+delta)/3=M_U+M_V. Setting x=M_U, y=M_V, the bound is
```
e-q <= 8xy-3x d_V-3y d_U+d_U d_V+3N,  x+y=N.
```
The unrestricted integer maximum has x,y near N/2, so the feasible side sizes are large for large n.

If delta=0, the maximum is 8 floor(N^2/4)+3N. If delta=1, by interchanging sides take d_U=1,d_V=0. The saving is 8y(N-y)-3y+3N, maximized at y=floor(N/2). If delta=2, there are two cases up to symmetry:
* (d_U,d_V)=(2,0): maximum of 8y(N-y)-6y+3N, at y=floor(N/2).
* (d_U,d_V)=(1,1): maximum 8 floor(N^2/4)+1.
For N even the second case wins by one; for N odd the first wins by two. Substitution of n=6t+j gives the six polynomials in the theorem.

Each optimal choice is attained, for all sufficiently large side sizes, by triangle families having exactly x and y maximal cliques, and exactly 3x and 3y internal edges respectively. For a side with d=0 use disjoint triangles. For d=1 replace two disjoint triangles by a bowtie sharing one vertex (six edges on five vertices). For d=2 replace three disjoint triangles by three triangles sharing exactly one common vertex (nine edges on seven vertices); all their edges are distinct, and the specified triangles are exactly the maximal cliques. Fill the remaining triangles disjointly. These side sizes are exactly 3x-d_U and 3y-d_V. Take the full cross join, so the maximal cliques of the whole graph are precisely the unions of one triangle on each side, all of size six. Select these xy six-sets and every nonedge pair.

This is a maximal antichain for either K: every edge and every allowed larger clique is contained in a selected maximal six-clique, and every other allowed set contains a selected nonedge pair. Its saving equals the upper bound. This proves eventual equality and the exact six residue formulas.

## 5. Status

The proof of the additional step requires no numerical approximation or further certificate. It inherits the two pinned exact finite inequality certificates and the preceding structural theorem, whose independent reviews remain pending. The exact onset threshold and classification of every graph achieving equality in the representative bound are still open. External priority not established. No increment to the original-problem count.
