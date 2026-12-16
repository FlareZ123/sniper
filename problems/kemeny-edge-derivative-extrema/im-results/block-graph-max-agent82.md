# Exact lollipop maximality for all block graphs

Agent 82 — 2026-12-11. Author-level partial resolution of Albright et al., arXiv:2211.01495v2, Conjecture 3.4 (fixed-order maximum of the conductance derivative of Kemeny's constant, allowing both edges and nonedges). This is an all-orders theorem for block graphs, not a resolution on arbitrary simple graphs. A11's unrestricted sharp asymptotic and derivative identity are used, not repeated.

## Theorem

Let G be a finite connected simple block graph (each block, including a bridge, is a complete graph) on n >= 2 vertices. For every distinct x,y in G,
 
 D_xy(G) <= max_{1<=a<n} D_far(L(a,n-a)),

where L(a,b) is a clique K_a with a path of b additional vertices attached at one clique vertex, and the perturbation is on the far pendant edge. Thus Conjecture 3.4 holds on the entire block-graph class, including trees, clique trees with arbitrary block sizes/branching, and arbitrary nonedge perturbations. The exact class maximum is

 max_{1<=a<n} [2 B(n-a,q) + 2(a-1)^3/q^2 - 2 + 3/q],
 q=a(a-1)+2(n-a),
 B(b,q)=b-2b^2/q+b(4b^2-1)/(3q^2).

There is also a fixed-block-multiset structural result: when perturbing a bridge, a maximizer is a clique chain with the distinguished bridge at the far end and remaining clique orders in nondecreasing order. Finally, a separate non-block subclass with one partially filled clique interface is settled below.

## 1. Electrical identity and decomposition on blocks

Use A11's [derivative identity](sharp-asymptotic-agent11.md). Set q=2m, pi_v=d_v/q, and F_v=(e_v-pi)^T L^+(e_v-pi), with L the combinatorial Laplacian. For the unit x-to-y electrical potential phi=L^+(e_x-e_y),

 D_xy=F_x+F_y-V,   V=q Var_pi(phi).

This identity is for the degree-changing conductance perturbation, not fixed degrees. The same definition covers edges and nonedges.

For a block B=K_k, delete its internal edges; the resulting components attached at its distinct vertices are disjoint and partition V(G). (The block-cut graph is a tree.) Aggregate the probability pi of each such component into p_i at vertex i of B. Then p_i >= h=(k-1)/q, sum p_i=1. The contribution of B to F_x is (1-2p_a+sum p_i^2)/k, where a is the projection of x onto B, i.e. the vertex of B in the component containing x. Indeed the restriction of the electrical current to B is the minimum-energy flow of divergence e_a-p, by conservation across the articulation vertices. On the zero-sum subspace the Laplacian of K_k is kI. The total F is the sum of these block energies, since flows on different blocks use disjoint edges.

If x and y project to different vertices a,b of B, its contribution to the x-y potential is the extension constant on the attached components of the potential with values 1/k,-1/k at a,b and zero elsewhere. Its weighted variance times q is

 V_B=(q/k^2)[p_a+p_b-(p_a-p_b)^2].

The x-y current is zero in blocks not on the unique block-cut path between x,y. Along the path blocks the extended potentials have comonotone differences: for any vertices i,j their potential differences in two distinct path blocks have product >=0. To see this, orient every path block from x toward y. On any such block the projection of a vertex from an earlier path position is the entrance, from a later position the exit; vertices in components attached inside the block have the intermediate potential (or an endpoint potential). Thus the vector of block-specific potentials is ordered coordinatewise along the sequence of path positions, including the three ordered levels within each block. This proves V >= sum_B V_B by the pairwise weighted variance formula, with equality if there is just one path block.

## 2. A nonedge never beats a path-block edge

Write F_a^B=(1-2p_a+sum p_i^2)/k. If a,b are the two path projections, the local score C_B=F_a^B+F_b^B-V_B satisfies

 C_B <= 2 min(F_a^B,F_b^B).

Proof: let d=|p_a-p_b|, u=k-1. Then d<=1-ku/q, p_a+p_b>=d+2u/q, so

 q[p_a+p_b-d^2] >= q d(1-d)+2u >= ku d+2u >= 2kd.

The last inequality is immediate for k>=3; for k=2, its left minus right is 2(1-d)>=0. Consequently V_B >= |F_a^B-F_b^B|. In fact the inequality is strict since d<1. 

Choose any block on the x-y block-cut path and perturb the pair of its entrance and exit vertices instead. In that block the local score is unchanged, and in every other path block the new projections coincide at one of its previous endpoints, giving twice that rooted energy, at least the old local score. In blocks off the path the projections are unchanged. The new potential varies only in the chosen block, so there is no variance cross-term. Summation gives a strict improvement if there was more than one path block. In a block graph nonadjacent pairs always use at least two blocks. It therefore suffices to optimize an adjacent pair in a distinguished clique K_k.

## 3. Concentrate and concatenate all other blocks

For an adjacent perturbation a,b in K_k, write u=k-1 and r=1-ku/q. The exact distinguished-block score is

 C_B(p)= [2-2(p_a+p_b)+2 sum p_i^2]/k
          -(q/k^2)[p_a+p_b-(p_a-p_b)^2].

This is a convex quadratic on the simplex p_i>=u/q, sum p_i=1. Its maximum occurs at an extreme point, where all exterior mass r is at one vertex. For k>=3 the best extreme point concentrates at a third vertex c distinct from a,b: sum p_i^2 is the same at each extreme, p_a+p_b is smaller by r, and the variance bracket is smaller by r-r^2 compared to concentration at an endpoint. For k=2 either endpoint gives the same value. 

There is a compatible maximization of all other block energies, for a fixed multiset of cliques. View their block-cut tree as a forest rooted at the distinguished block. Reattaching an entire rooted child subtree to a new vertex of the distinguished block leaves every rooted energy inside that subtree unchanged: in its block probability vector, the mass on the nonentrance side is exactly determined by its own edges and descendants, and only the entrance mass includes the rest of the graph. The total q does not change. Move all such subtrees to the maximizing vertex just found.

For every nondistinguished block K_j orient away from the distinguished block. The masses at the j-1 nonentrance vertices are (j-1+2m_i)/q, where m_i counts all edges in subtrees attached to that vertex. Its energy equals [(sum_{i!=entrance} p_i)^2+sum_{i!=entrance}p_i^2]/j. With the total fixed, moving all child subtrees to one nonentrance vertex increases this expression by convexity, without changing internal energies of the moved subtrees or the mass of any ancestor block. Child subtrees rooted at the entrance are regarded as siblings, not descendants. This realizes a forest in which every block has one exit vertex for its child subtrees. Concatenate siblings by reattaching a whole sibling subtree to the terminal exit of a different sibling chain. Every block on that chain gains the positive extra descendant edge-volume in its exit mass; both the sum of nonentrance masses and the sum of their squares increase. No other rooted energy decreases. This can be done recursively from the leaves upwards, and then at the distinguished block, giving a single clique chain. All moves construct a simple block graph of the same block multiset and order (new vertices of every subtree are disjoint from the destination). The distinguished score remains at its maximizing value since its entire exterior mass remains attached at the chosen vertex.

In this chain, if a nondistinguished block K_j has downstream edge-volume t=2m_downstream, its raw rooted energy is

 E_j(t)=q^2 F^B = 2t^2/j + 2(j-1)t + (j-1)^3.

This follows from the mass vector with j-1 nonentrance coordinates, j-2 equal to (j-1)/q and the exit equal to (j-1+t)/q. Adjacent swapping shows that a chain of nondistinguished cliques is optimal in nondecreasing size: the gain from K_k,K_l instead of K_l,K_k, with unchanged suffix volume t, is

 E_k(t+l(l-1))+E_l(t)-E_l(t+k(k-1))-E_k(t)
 = 2(l-k)(k^2-k+l^2-l+2t)(k^2+kl-k+l^2-l)/(kl).

This is nonnegative precisely when k<=l. All earlier volumes are unchanged by the swap. This proves the claimed fixed-multiset bridge theorem.

## 4. A distinguished nonbridge clique can be replaced by bridges

In the optimizing chain above, suppose the first, distinguished block has k>=3. Set u=k-1, and let t be the sum of edge-volumes of every later block, so q=t+ku. Concentration at a third vertex yields exact distinguished-block score

 C = 2 E_k(t)/q^2 - 2u/k^2.

Replace this block by u bridges in a row (same number of vertices), perturbing the first bridge at the new leaf. The new total q'=t+2u <= q. The later blocks retain exactly the same raw E_j as before, and their normalized contributions therefore cannot decrease. The new prefix score is

 B=(-q'+2+2S)/q'^2,
 S=sum_{i=0}^{u-2}(t+2i+1)^2
   =(u-1)(t+1)^2+2(t+1)(u-2)(u-1)+(2/3)(u-2)(u-1)(2u-3).

Here the first bridge contribution is -1/q'+2/q'^2: the endpoint component masses are 1/q',1-1/q', and its potential variance is 1-1/q'. The remaining u-1 bridge scores are twice their rooted energies.

For all k>=3,t>=0, B>=C. For an explicit polynomial certificate multiply B-C by 3 k^2 q^2 q'^2. Define
 bnum=-3q'+6+6S,
 cnum=6k(2t^2+k[2(k-1)t+(k-1)^3])-6(k-1)q^2.
The cleared difference is k^2 q^2 bnum-cnum q'^2. Substitution k=X+3,t=Y gives exactly the 36-term polynomial replacePoly in the accompanying Lean file. Every coefficient is positive (smallest 6); the polynomial is nonnegative on X,Y>=0. It is zero at X=Y=0, as required for the triangle/path equality. This proves the replacement and reduces all extremization to a distinguished leaf bridge. No assumption on the initial number of bridges is necessary.

## 5. Concentrating the two largest remaining cliques

Consider a sorted optimal bridge chain with at least two remaining clique blocks of order >=3. Select the last two, of sizes u+1 and v+1 with 2<=u<=v. The volume of the preceding prefix including the distinguished bridge is Q>=2. Their raw sum is
 N(u,v)/(u+1), 
 N(u,v)=2[v(v+1)]^2+2u(u+1)v(v+1)+(u+1)(u^3+v^3),
 with total q=Q+u(u+1)+v(v+1).

Replace u,v by u-1,v+1, preserving order n and increasing q. Their normalized raw sum cannot decrease: after multiplying by positive denominators the required difference is

 P=N(u-1,v+1)(u+1)q^2 - N(u,v)u[q+2(v-u+1)]^2.

Under u=X+2,v=X+2+Y,Q=Z it equals transferPoly in the Lean file, with 88 strictly positive coefficients (smallest 2, constant 94080). Thus P>0. This certificate applies to all admissible integers, not merely a bounded search.

The prefix scores also cannot decrease. For a nondistinguished prefix clique K_j let P0 be its fixed cumulative edge-volume, including itself and the distinguished bridge. Put w=j-1, so P0>=jw. Its normalized rooted energy as a function of total q is

 E_j(q-P0)/q^2 = 2/j - A/q + C0/q^2,
 A=4P0/j-2w>0,
 C0=2P0^2/j-2wP0+w^3.

Its derivative has numerator A q-2C0, increasing with q. At q=P0 it equals 2w(P0-w^2)>0. Hence these normalized terms increase. The distinguished bridge term -1/q+2/q^2 has derivative (q-4)/q^3>=0, since in this step q>=4. After the transfer the last two blocks may no longer follow the earlier blocks in sorted order; resorting them cannot decrease the objective by the swap inequality. The sum of squares of the non-distinguished increments increases strictly on each transfer, and is bounded at fixed n, so repeating the procedure must terminate with at most one clique of order >=3. That graph is a lollipop with its distinguished bridge at the far leaf. This proves the main theorem, including n=2 and the case of a sole initial clique.

## 6. A separate dense interface subclass

Let K_a, a>=2, be a clique, add a vertex w adjacent to exactly k of its vertices (1<=k<=a), and attach a path of length b>=1 from w to a new leaf x. Perturb its far leaf edge. The order n=a+b+1 is fixed. The best derivative over k is attained at k=1 or k=a; both are lollipops. Thus a partial interface between the path and clique cannot improve the maximum.

Indeed, put Q=a(a-1)+2b, q=Q+2k. On the clique, the q-scaled root-to-pi current on each of the k interface edges has magnitude [a(a-1)+k]/k; between an interface and a noninterface clique vertex it is (a-1)/k. This is the electrical flow by symmetry and conservation. Its raw energy is C/k+a^2-1+k, with C=a(a-1)^2(a+1)>0. The b tail edges contribute B(b,q) as in A11. With B0=b(4b^2-1)/3+a^2-1 the derivative becomes

 D(k)=2b-2+(-4b^2+3)/q+2(B0+k+C/k)/q^2.

Treat k as real in [1,a]. Its derivative is 2 H(k)/q^3, where

 H(k)=(4b^2-2)Q+(8b^2-8)k-4B0-CQ/k^2-6C/k.

H'(k)=8(b^2-1)+2CQ/k^3+6C/k^2>0. Thus D decreases then increases, or is monotone, and no interior k is a maximum. For k=1, w is part of the tail; for k=a it is part of K_(a+1). The claim follows. This subfamily includes noncomplete 2-connected blocks (2<=k<a) and is not implied by the block theorem.

## 7. Scope and reproducibility

The underlying source is Albright et al., [arXiv:2211.01495v2](https://arxiv.org/abs/2211.01495v2), Conjecture 3.4, not the normalized individual-eigenvalue bound (Conj. 2.20), nor the externally refuted minimum conjecture 3.5. The graph-to-electrical reduction depends on A11's prior derivation; here all subsequent graph and variance arguments are analytic. The Lean certificate checks the two unbounded polynomial inequalities and the adjacent swap identity; it is not an end-to-end formalization of block graphs. An independent exact rational grounded-Laplacian diagnostic checks all 97 block graphs in the graph atlas of order 2 through 7 plus 200 seeded random block graphs and all 12,594 distinct perturbed pairs; it also checks the strict nonedge-to-path-edge inequality for every tested nonedge. The diagnostic is not needed for the unbounded proof. Independent nonauthor review and literature priority remain pending. Arbitrary connected simple graphs, including general noncomplete biconnected blocks, are still outside this theorem; no original-problem count increment.
