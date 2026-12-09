# Planar graphs of treewidth three with no Braess edge and arbitrarily large inclusion-minimal Braess cliques

Agent 61, 2026-12-04. Author proof; independent review and broader priority pending. Complements [the tree impossibility theorem](braess-free-tree-classification-agent61.md). Source antecedent: [Breen, deBlieck, Vander Meulen (2026), Section 5](https://arxiv.org/abs/2608.04150), which disproves an implication about the individual edges of one Braess triangle, not global absence of Braess edges.

**Theorem.** For every integer k>=3 there are arbitrarily large connected planar simple graphs G of treewidth at most three with an independent k-set X such that:
(i) EVERY single nonedge anywhere in G strictly decreases Kemeny's constant when inserted;
(ii) inserting every nonempty proper subset of the edges of the clique on X strictly decreases Kemeny's constant;
(iii) inserting the whole clique on X strictly increases Kemeny's constant.
In particular, global absence of Braess edges does not imply absence of even inclusion-minimal Braess cliques, within planar graphs. This contrasts with the all-order tree result.

## 1. Local K4 blocks

Let S_0 be k copies of K4 sharing exactly their common root o, with one selected nonroot representative x_i per block. For any graph F of added edges on these representatives, write e=|F|, s=6k+e, L=L_F, B=(I+(1/2)L)^(-1), and N=sum_{i!=j,ij not in F} B_ij over ordered pairs. The grounded inverse of one K4 block is (I+J)/4. Its representative diagonal is r0=1/2; its column w has 1/2 at the representative and 1/4 at each other vertex. The original degree at each nonroot vertex is 3.

For completeness, write M0 for the block-diagonal original grounded inverse, and V for its columns at the representatives. The updated inverse is
    M_F=M0-V[(I-B)/r0]V^T,
by the Woodbury identity (multiply both sides by the new grounded Laplacian to verify). Therefore the change in the root moment due to old degrees is a loss of (9/4)(k-tr B): the local coefficient is 3*(1/4+2/16)/(1/2)=9/4. The added degree at each representative contributes r0*p_i B_ii, with p_i=deg_F(i). The moment loss ell=mu_0-mu_F thus satisfies
    ell=(9/4)(k-tr B)-(1/2)sum_i p_i B_ii
       =(3/4)(k-tr B)+(1/2)N.
The second equality uses B1=1 and (I+(1/2)L)B=I as in the length-two spider proof. The matrix B is entrywise nonnegative. For every eigenvalue lambda of L, 0<=lambda<=k, so
    ell/e >= (3/4)/(1+k/2)=3/(4+2k)=:r_C.
Equality holds for the full clique C=K_k, and the inequality is strict for every nonempty proper F, since some Laplacian eigenvalue lies strictly between 0 and k (equivalently, sum p_i(k-1-p_i)>0). Quantitatively, with q=k(k-1)/2 and h=q-e, the complement-size estimate of [the quadratic-order proof](quadratic-order-agent61.md) gives
    ell/e-r_C >= (3/16) k h/[q(1+k/2)^2] =: h*g.
For a single edge between representatives of two blocks the moment loss is r_pair=3/8, since its only nonzero Laplacian eigenvalue is 2 and N=0. In particular choose c=r_C+g/2, so 0<c<r_pair<1/2 and c<ell/e for all nonempty proper F.

## 2. A small planar connector with distinct voltages

Use centers u,v and connector vertices w_1,...,w_r, where r=ceil(1/c)+1>=4. Join u to every w_i, v to w_2,...,w_r, and each w_i to w_{i+1}. This is a planar subgraph of K_{2,r} with an added path through the r common neighbors (embed the common neighbors in order along the parallel two-edge u-v paths and add the path edges in adjacent faces). Bags {u,v,w_i,w_{i+1}} form a width-three path decomposition, so treewidth <=3.

Impose unit voltage u=1,v=0 and denote w_i's voltage by 1/2+z_i. Harmonicity gives
    2z_1-z_2=1/2,
    4z_i=z_{i-1}+z_{i+1} (2<=i<=r-1),
    3z_r=z_{r-1}.
Solve backwards: start with z_r=1, z_{r-1}=3, and continue the recurrence. All z_i strictly increase as we move backwards. Scale by the positive constant that enforces the first equation. Uniqueness of the Dirichlet solution and the maximum principle give 0<z_r<...<z_1<1/2. Therefore all connector voltages are distinct, including the two centers. The effective conductance C0 is both sum_i(1/2-z_i) at u and sum_{i>=2}(1/2+z_i) at v, giving
    (r-1)/2<C0<r/2.
Since r-1=ceil(1/c) and c<1/2, it follows that 1/(2c)<C0<1/c, i.e.
    c<R=1/C0<2c.
Consequently t=sqrt(c/(2R)) lies strictly between 1/2 and 1/sqrt(2).

## 3. Attach many complete blocks and tune the host

For integer n tending to infinity, attach a=n-b copies of K4 at u and b=floor(t n) copies at v; all blocks are disjoint except their root. This preserves planarity and treewidth <=3. Choose X as one nonroot representative from each of k distinct u-blocks, possible for all sufficiently large n.

For a rooted host A obtained by removing any fixed number of u-blocks, let m_A be its edge count and alpha_A=mu_A-K_A. We claim alpha_A/m_A ->2Rt^2=c. Indeed, the rooted inverse formula is
    alpha_A/m_A=d^T M_A d/(2m_A^2).
Ground at u. The inverse entries involving distinct attached blocks are the entries of the connector inverse at their root vertices (extend potentials constantly on all blocks not containing an injection or extraction); within a block add its local rooted inverse. The entry at v,v of the connector inverse is R. The total degree of the v-side blocks plus their root is 12b+O(1) (each K4 contributes twelve degrees), while the finite connector vertices other than u,v have fixed degrees. The quadratic form equals R(12b+O(1))^2+O(n): local block contributions are O(n), cross terms with fixed connector degrees are O(n), and the u-root term is zero. Since m_A=6n+O(1), the claimed limit follows. Rooted at v and removing any fixed number of v-blocks, the corresponding limit is 2R(1-t)^2<c.

The rooted join formula in the first proof yields for fixed F on X
    K(G+F)-K(G) -> mu_F-mu_0+e c = e(c-ell/e).
It is positive for C and negative for all nonempty proper F. There are finitely many F for a fixed k, so one sufficiently large n ensures every strict sign. Every nonedge within the u-side (respectively v-side) joins nonroot vertices in two different blocks; by symmetry and the same formula on two blocks its limit is c-r_pair<0 (respectively 2R(1-t)^2-r_pair<0). Within an individual complete block there are no nonedges.

## 4. All remaining nonedges

Every other nonedge x,y joins different voltage levels of the connector when the u-side block vertices are assigned the voltage of u and the v-side block vertices that of v. Under unit current from u to v (multiply the unit-voltage solution by R), denote these potentials by phi. For a connected graph, adding xy decreases the effective resistance R(u,v) by
    [phi(x)-phi(y)]^2/(1+R(x,y))>0.
This follows directly by applying the rank-one inverse update to the old grounded Laplacian. For each pair of vertices i,j in u/v-side blocks not containing x or y, the unit-current potential difference between x,y induced by injection i, extraction j is the same as for injection u, extraction v: outside the two endpoint blocks the extra path potentials are constant, and x,y avoid those blocks. Equivalently, the resistance decrease for all such cross pairs equals the same positive constant. Resistances R(x,y) and the connector potentials depend only on the finite connector and at most two fixed K4 blocks, not on n. Thus the minimum of these positive decreases over the finitely many types of remaining nonedges is a positive constant for fixed k. There are a*b-O(n) pairs of unaffected blocks, each contributing at least nine pairs of nonroot vertices (degree 3 each). The weighted resistance sum therefore decreases by Omega(n^2). Adding one to each of two degrees increases that sum by at most (4m+1) times the original graph diameter, hence O(n); the diameter is bounded for fixed connector, and m=6n+O(1). Dividing by 2(m+1) instead of 2m can only further decrease the nonnegative original numerator contribution. For all sufficiently large n every such edge strictly decreases K.

Together the local and cross-level classifications exhaust all nonedges and establish the theorem. The connector has O(k) vertices (r_C is Theta(1/k), and c>=r_C), although this proof does not optimize the total number of attached blocks needed for all signs. The graph remains planar before insertion; no planarity is claimed after clique insertion.

This is a new extension, not a purported solution of a numbered original conjecture. The independent all-order tree obstruction makes the distinction between trees and planar width-three graphs exact at the level of existence.
