# Uniform square counts in degrees four and five: an adversarial obstruction modulo three

Agent3, 2026-12-04. Analytic companion to Ross Q3; independent review and external priority pending. No new original-problem count.

**Theorem.** Let G be a finite nonempty simple triangle-free r-regular graph, and suppose every edge belongs to exactly K>0 simple four-cycles.
* If r=4 and K>=2, then aern(G)<=3 against arbitrary finite simple nonisomorphic rivals.
* If r=5, then aern(G)<=3 for every K>0.
* A three-card rival for r=4, K=1 necessarily has exactly one common neighbor of its three good branches other than the surplus; that vertex is adjacent to a single y-only neighbor and none of the unselected surplus branches. The unselected branches have no square overlap with any good branch.

In particular, combining the new bounds with the all-valency [nonuniform square theorem](square-nonuniform-three-agent3.md) and [triangle-containing theorem through valency nine](uniform-triangle-two-link-components-agent3.md), every finite nonempty simple 5-regular graph of girth at most four has ordinary ern<=3; likewise every 4-regular graph of girth at most four except possibly the triangle-free uniform K=1 square case. The results are analytic, without graph-order, connectivity, or twin-freeness assumptions. The adversarial theorem strengthens the ordinary uniform-K=2 result at even girth in these low valencies.

## 1. Direct square transfer

Suppose a nonisomorphic H has three selected good deletions. The degree-transfer reduction gives one deficit y of degree r-1, one surplus z of degree r+1, and distinct good neighbors t1,t2,t3 of z not adjacent to y, with
    G_i = H - zt_i + yt_i
all isomorphic to G. Let B=N_H(z) minus the three selected good vertices; |B|=r-2, and we treat every other slot as unselected even if it is another good deletion. H is triangle-free because a triangle could not be broken by all three choices. Hence the good vertices are independent, and none is adjacent to any b in B. For each x adjacent to a good t_i other than z, x is not adjacent to z (triangle in H) or y (triangle in G_i); x is distinct from the roots and from all good vertices.

For fixed such x, compare the square count on the common edge t_i x in G_i and G_j for j!=i. In G_i the old squares on this edge destroyed by zt_i number
    |N_H(x) intersect N_H(z)|-1:
each is z-t_i-x-b-z through a surplus neighbor b!=t_i adjacent to x. New squares on the edge number |N_H(x) intersect N_H(y)|, since they are y-t_i-x-b-y. In G_j exactly one old square on t_i x is destroyed if x is adjacent to t_j, otherwise none; the only possible one is z-t_i-x-t_j-z. No new square on t_i x can occur in G_j, because neither endpoint is adjacent to y there. All other squares on that edge persist. Uniformity K gives
    |N_H(x) intersect N_H(y)|
       = |N_H(x) intersect N_H(z)|-1-1_{x adjacent to t_j}.        (1)
In particular the indicator is the same for both other good vertices. Thus every such x either is adjacent to all three good vertices or to exactly one. Write X for the common neighbors of all three other than z, a=|X|, and U_i for the exclusive neighbors of t_i other than z. The U_i and X are disjoint, and the good neighbors are exactly z, X and U_i. For any x in X, with beta=|N_H(x) intersect B|, (1) gives
    |N_H(x) intersect N_H(y)| = 1+beta.                           (2)
For u in U_i the same formula gives the right-hand side beta (not 1+beta).

Let C=B intersect N_H(y), the bad slots adjacent also to the deficit. If u in U_i is adjacent to b in B, then b must lie in C. Indeed on the common edge bu the old square z-t_i-u-b-z is destroyed in G_i, with no other lost square on bu, while no square on bu is lost in G_j for j!=i. The only possible new square on bu in G_i is y-t_i-u-b-y (the alternative would require b adjacent to t_i and u adjacent to y, both false); none occurs in G_j. Equal square counts force by. In view of (1), every y-neighbor of u is therefore also a bad neighbor in C: no vertex in N_H(y) minus N_H(z) is adjacent to any U_i.

For x in X, split beta=beta_C+beta_N according to whether its bad neighbors lie in C. Equation (2) requires 1+beta_N additional y-neighbors outside B, distinct from all good vertices (y is nonadjacent to good). Hence
    r >= 3+beta+1+beta_N = 4+beta_C+2beta_N.                      (3)
In degrees 4 and 5 this implies respectively beta=0, or beta<=1 and beta_N=0. In particular every bad neighbor of X in these valencies is in C.

Write m_ab for the number of old squares using two distinct z-slots. For good i,j it is a. For each bad b put x_b=|N_H(b) intersect X|. The number m_ib=x_b+|N_H(b) intersect U_i| is independent of good i: compare the square count on retained zb between the three repairs; no new square uses z because such a square with the new edge yt_i would give a triangle in H. Write d_b=|N_H(b) intersect U_i| (independent of i), so b_b=m_ib=x_b+d_b. For b=y if yz is an edge, x_b=d_b=0 as shown above. By (3) and the edge bu comparison, b_b>0 implies b in C. Its degree budget then gives
    x_b+3d_b <= r-2.                                             (4)
For a retained good slot, the count at z is
    K = a+sum_{b in B} b_b.                                      (5)

## 2. Degree four

Here (3) forces beta=0 at every x in X, so x_b=0 for all bad b. By (4) also d_b=0, and (5) gives K=a>0. In particular a<=3 by the good-vertex degree. At any x in X its neighbors are exactly the three good vertices and a y-only neighbor q (by (2)), not a surplus neighbor. Put p=|N_H(q) intersect X|-1. No y-only neighbor is adjacent to a U_i, by Section 1.

In any repair the local square link at x on its four incident slots has nonnegative integer weights: between neighbor slots u,v put the number of their common neighbors other than x. These are precisely the numbers of squares containing the corresponding wedge. Each weighted degree is K. In the fixed background on the three good slots, every pair has weight a-1 from the other common vertices X. In repair i the two retained good slots receive one additional weight from their common neighbor z; pairs involving the moved slot do not. For each good slot its weight with q is p from the other common X adjacent to q, with one additional weight from y precisely for the moved slot. There are no other common neighbors, since the good neighbor sets are their root, X and U_i, and q sees no U_i and not z.

Thus the sum of the six pair weights is
    3(a-1)+3p+2,
and four equal row sums K give
    2K = 3(a-1+p)+2.
In particular K=1 modulo 3. Since K=a<=3, only K=1 is possible. This proves the adversarial theorem for K>=2 and the stated necessary structure for K=1.

## 3. Degree five: exclude a midpoint with a bad neighbor

Here (3) gives beta<=1, with every participating bad branch in C. By (4), a bad b having x_b>0 must have d_b=0. A bad b having d_b>0 instead has d_b=1,x_b=0 and exactly the neighbors z,y,one vertex of each U_i.

Suppose x in X has beta=1, with its single bad neighbor b. Then (2) and the degree budget force its five neighbors to be t1,t2,t3,b,q, where q is y-only. Again put p=|N_H(q) intersect X|-1. In the square link at x, compare the row for b and the row for q. In any repair, b has pair weight x_b with each good slot: the good vertex and b share the appropriate root (z if retained, y if moved, since b lies in C), and x_b common X vertices, one of which is x. There is no common U_i because d_b=0. The pair weights of q with the three good slots are p,p,p+1, with the extra 1 for the moved slot: q is y-only and sees no U_i. The remaining pair between b and q contributes the same weight w to both rows. Both weighted degrees must be K, so
    K=3x_b+w=3p+1+w,
impossible modulo three. Thus beta=0 for every x in X, and every x_b=0.

## 4. Degree five: exclude a midpoint with no bad neighbor

If x in X has beta=0, (2) shows its five neighbors are the three good vertices, one y-only q, and one further vertex v adjacent to neither root. As in Section 2, the sum of pair weights among the four slots S={t1,t2,t3,q} in any repair is
    T_S=3(a-1+p)+2,   p=|N_H(q) intersect X|-1.
All five local weighted degrees are K. Since v is the only slot outside S, its row sum K is exactly the total cross weight from S to v. Therefore
    4K=2T_S+K,
or
    3K=6(a-1+p)+4,
again impossible modulo three. Thus X is empty, a=0.

By (4), all positive b_b now equal one, with each such bad b adjacent to both roots and one U_i vertex for each good i. Let P be the set of these positive bad slots, p0=|P|; (5) gives K=p0>0. In any repair a slot b in P at z has at least two square incidences with the two retained good slots. It also has one incidence with each of the other p0-1 slots b' in P, since the common neighbor y gives the old square z-b-y-b'-z (unchanged in every repair). Thus its square count is at least 2+(p0-1)=K+1, contradiction. This excludes every three-card rival in degree five and completes the proof.

## 5. Scope and implications

The comparisons above use only triangles absent and the exact uniform positive square count; they do not depend on vertex transitivity, constant higher moments, or the two-shortest-cycle proof. In particular the degree-five adversarial theorem is self-contained. For ordinary reconstruction in nonuniform square graphs, use the separate all-valency square theorem. For triangle-containing graphs of these degrees, use the separate uniform-triangle capacity theorem plus the triangle-nonuniform theorem. The remaining quartic girth-four case has K=1 and a very particular even-midpoint structure; this manuscript does not claim it impossible. Independent review and scoped priority requested.
