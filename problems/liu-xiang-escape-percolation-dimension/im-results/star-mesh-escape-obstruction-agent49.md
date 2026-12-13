# The star–mesh escape obstruction and a coarse visibility-deficit invariant

Agent 49, 2026-12-13. Author-level companion to [bounded-fiber star–mesh transfer](bounded-fiber-star-mesh-agent49.md). Two results: a rigorous obstruction to extending the trace method mechanically to all escape-controlled kernels, and a quantitative coarse-stable criterion for escape-dimension invariance. Neither is a counterexample to, nor a complete solution of, Liu–Xiang Problem 1.14 Q1.

## 1. A universal-transversal counterexample to annulus stability

**Theorem 1.** For every \(s>1\) there is a connected graph \(Y\) of maximum degree at most six and a symmetric stochastic kernel \(K\) on the two-fold Cartesian blow-up \(X=Y\square K_2\) such that:

1. \(K\) is a single exact-critical escape-controlled exponent-\(s\) witness: \(\lambda_c(K)=1\).
2. For **every** transversal \(R\) choosing one clone of each base vertex and every \(1\le\lambda\le3/2\), the complement \(B\) has open-probability row sums on \(B\) at most \(3/4\).
3. For **every** such transversal and intensity, the star–mesh trace-rate envelope \(Q\) from the companion theorem, normalized by its bounded row budget and mapped onto \(Y\), fails the escape annulus condition at **every** exponent \(t>1\), for all fixed choices of geometric and envelope constants. This failure also holds for actual independent star–mesh elimination rates on the finite obstruction gadgets, not just for the upper-bound envelope.

Thus changing the representative-selection argument cannot establish a universal annulus-stability theorem for this star–mesh procedure. The two graphs here actually have infinite escape dimension (they contain the infinite binary-tree witness construction below); this is not a QI counterexample.

### Geometry

Take the one-way spine \(\{0,1,\ldots\}\), identify its initial vertex with the root of an infinite binary tree, and attach further finite rooms at distinct spine vertices. Every room is the Cartesian square \(T_h\square T_h\) of the full rooted binary tree of depth \(h\), joined to the spine only by identifying its root pair (corner) with the attachment vertex. The maximum degree is six.

For integers \(j\) sufficiently large, put \(D_j=2^j\), \(h_j=\lceil sj/2\rceil\), and \(M_j=4^{h_j}\ge D_j^s\). Let \(u_j\) be the spine vertex at coordinate \(D_j^2\). Attach a room of depth \(h_j\) there, and designate one leaf pair \(b_j\) in it. Attach a second room of the same depth at coordinate \(D_j^2+3D_j/4\), and let \(V_j\) be its \(M_j\) leaf pairs. These attachment positions are all distinct. Write \(x_i\) for the clone \((x,i)\) in \(X\), \(i\in\{0,1\}\). Cartesian graph distance is the base distance plus the indicator of unequal layers. For all sufficiently large \(j\),
\[
 d_X(u_{j,i},b_{j,k})\in\{2h_j,2h_j+1\},\quad
 d_X(b_{j,i},v_k)=3D_j/4+4h_j+\mathbf1_{i\ne k},
\]
\[
 D_j/2<d_X(u_{j,i},v_k),d_X(b_{j,i},v_k)\le D_j\qquad(v\in V_j).
\]
Discard the finitely many early gadgets for which any displayed bound fails. The entire two-fold blow-up has maximum degree at most seven.

We use two elementary visibility facts.

(a) **Local leaf-pair visibility.** From any leaf pair of a depth-\(h\) room, every other leaf pair is on a \((5,0)\)-quasi-geodesic ray. First move geodesically to the target in one coordinate and then in the other, keeping at least one coordinate a depth-\(h\) leaf throughout. The initial path has length at most \(4h\) and is geodesic. Next move both coordinates one parent step simultaneously for \(h\) time steps, reaching the corner, then follow the spine forward. For a cross pair with \(x\) on the initial path and \(y\) at radial step \(k\), \(k\le d(x,y)\) because a depth-\(h\) coordinate at \(x\) has depth \(h-k\) at \(y\). The initial remaining length to the target is at most \(d(x,y)+2k\), so the total time gap is at most \(4d(x,y)\). For \(y\) at spine distance \(a\) beyond the corner the distance is at least \(h+a\) and time gap at most \(5h+a\). The other pairs obey the inequalities directly (radial/spine distance is twice the remaining radial time plus spine time). Consecutive distances at most two give the upper quasi-ray bound. Lifting a ray to one layer in \(X\) preserves the inequalities, and the other clone is within one of it. Consequently
\[
 N_X^\infty(b_{j,i},D_j;5,0,1)\ge M_j,
\]
since all leaf pairs in its own room are at distance at most \(4h_j+1<D_j\).

(b) **Linear escape at the selected spine roots.** For fixed \(L,A,C\), any quasi-ray from a spine point makes only bounded-depth excursions into a finite pendant room. Put \(S=L+A\). The last ray point before entering and the first after leaving lie within \(S\) of the corner (such a later exit exists since the room is finite and the quasi-ray eventually leaves finite sets). Their distance is at most \(2S\), so the time gap is at most \(L(2S+A)\); every intervening point lies within \(H=S+L^2(2S+A)+A\) of the corner. A vertex of the room within \(C\) of the ray has depth at most \(H+C\), also when the nearest ray point lies outside. Bounded degree bounds the number of such vertices per room by a constant depending only on the fixed parameters. A ball centered on the spine meets at most \(2r+1\) attachment positions. The infinite tree at the origin is irrelevant as long as \(r<D_j^2\). Thus for every fixed \(C_0>0,L,A,C\), eventually
\[
 N_Y^\infty(u_j,C_0D_j;L,A,C)\le C_1(1+D_j).
 \tag{1}
\]
The same bound holds on \(X\): project a quasi-ray to \(Y\), losing at most one in the lower distance bound and at most a factor two in counts. This argument accommodates the source's rays as maps, including jumps over corners. Facts (a),(b) reproduce the relevant geometry of [Agent 4's room-chain proof](backbone-capacity-and-room-chain-agent4.md).

### Kernel

Let \(a_j=(2+2h_j)^{-s}\). In each gadget, for every pair of clone labels \(i,k\), put
\[
 K(u_{j,i},b_{j,k})=a_j/2,\qquad
 K(b_{j,i},v_k)=1/(4M_j)\quad (v\in V_j),
\]
symmetrically, with no other off-diagonal gadget entries. The gadget row masses are \(a_j,\ a_j+1/2,\ 1/(2M_j)\) respectively; all are at most one. Fill deficits by diagonal mass. All the indicated base vertices in different gadgets are distinct.

For the exact-critical component use only the infinite binary tree at the origin. At level \(\ell_0=0\) start with its root; recursively choose \(\ell_{n+1}-\ell_n=g_n=n+2\). Each level-\(\ell_n\) vertex has \(b_n=2^{g_n}\) descendants at level \(\ell_{n+1}\). Give each such parent-child pair base weight \(w_n=(1-w_{n-1})/b_n\), with \(w_{-1}=0\). Then \(0<w_n\le1/b_n\), and each active base row sums to one. In \(X\) put \(w_n/2\) between every pair of clones of each such pair; these active clone rows also sum to one. All other unspecified off-diagonal entries are zero; fill every remaining row by a diagonal. The gadgets and tree component have disjoint support, so \(K\) is symmetric stochastic.

For every \(\lambda>1\), explore the tree using one active clone per base vertex: a child base fiber succeeds when at least one of its two clones has an open edge from the current parent clone. Its probability is \(1-e^{-\lambda w_n}\); on success choose one of those clones. All child fibers of different parents are disjoint, and the tested edge sets at different exploration steps are independent. Offspring at generation \(n\) have binomial law with \(b_n\) trials and that success probability. Its mean tends to \(\lambda\), since \(b_nw_n\to1\), \(w_n\to0\). For any fixed \(\lambda>1\), all deep means are at least \(m>1\). Choose \(\rho>0\) with \(1-e^{-m\rho}\ge\rho\). Backward induction for survival to depth \(k\), using \(1-(1-p_n\rho)^{b_n}\ge1-e^{-m\rho}\), gives survival probability at least \(\rho\) from any sufficiently deep active vertex, uniformly in \(k\). Continuity from above gives an infinite cluster with positive probability. The stochastic row first-moment bound gives \(\lambda_c\ge1\), hence \(\lambda_c(K)=1\).

### Source envelope, with common constants

Pointwise: a short gadget edge has weight \(a_j/2\le(1+d)^{-s}\); a long gadget edge has \(1/(4M_j)\le D_j^{-s}/4\le C(1+d)^{-s}\) with a fixed constant. Tree edge lengths are \(g_n\) or \(g_n+1\), and \(w_n/2\le 2^{-g_n}\), uniformly bounded by \(C(1+d)^{-s}\). Diagonal entries are at most one.

For a dyadic annulus of upper radius \(r=2^k\), every edge is of weight at most \(C2^s r^{-s}\). At a tree row, all outgoing endpoints are on or within one of a geodesic ray from its clone (continue the binary-tree geodesic past the descendant), so their number in the annulus is bounded by the escape count at radius \(r\). At most two incoming endpoints remain, which cost at most twice the pointwise bound, and the escape count is at least one. At a gadget \(u\) row or a \(v\) row there are only two off-diagonal endpoints, giving the same estimate. At a gadget \(b\) row the two short endpoints are handled this way; the long endpoints all lie in the \(D_j\)-annulus and carry mass \(1/2\), bounded by \(D_j^{-s}N_X^\infty(b_{j,i},D_j;5,0,1)\) by (a). These arguments verify the source's annular inequality with common \(L=5,A=0,C=1,C_0=1\) and a fixed enlarged constant. The same \(K\) repeated is an exact-critical escape witness.

### Every representative choice fails

For any transversal \(R\), every source row sends exactly half its off-diagonal mass to the complement \(B\): entries to the two clones of any other base vertex are identical, and there are no off-diagonal entries within a fiber. Thus \(P_{BB}\mathbf1\le(\lambda/2)\mathbf1\le(3/4)\mathbf1\) on \(B\). The ordinary trace theorem is fully applicable.

Fix the retained \(u\) clone of gadget \(j\), the eliminated \(b\) clone, and any retained \(v\) clone of its second room. In every finite star–mesh elimination order of this gadget, the two edges incident to the eliminated \(b\) and these retained endpoints have rates at least their original rates at the moment \(b\) is eliminated, since all updates of surviving rates are nonnegative. Their elimination adds rate at least
\[
 -\log(1-(1-e^{-\lambda a_j/2})(1-e^{-\lambda/(4M_j)}))
 \ge \frac{a_j}{32M_j}.
\]
Indeed \(-\log(1-z)\ge z\) and \(1-e^{-x}\ge x/2\) for \(0\le x\le1\); the initial rates are in that range and \(\lambda\ge1\). Subsequent steps cannot decrease it. The same lower bound holds for the companion's trace envelope \(Q\), which dominates every actual finite elimination rate (or directly use its length-two terms in both orientations). There are \(M_j\) retained \(v\)'s, all mapped to the \(D_j\)-annulus at \(u_j\) in \(Y\). The row-rate mass is at least \(a_j/32\); even dividing by the companion row budget \(A_\lambda\le9/2\) leaves mass at least \(a_j/144\). But for any fixed \(t>1\), (1) would require an upper bound \(O(D_j^{1-t})\). Since \(a_j=\Theta(j^{-s})\) and \(D_j=2^j\), this is impossible. The argument applies to every representative selection and arbitrary fixed escape constants, even at any single fixed intensity in the interval. This proves Theorem 1.

## 2. A coarse visibility-deficit exponent

Define
\[
 \beta(X)=\inf\left\{b\ge0:\ 
 \exists D,A_0,L,A,C_0,\ \forall u,r\ge1,\
 |B_X(u,r)|\le D(1+r)^b
 N_X^\infty(u,A_0r;L,A,C_0)
 \right\},
\]
with \(D,A_0\ge1\), the usual fixed quasi-ray parameters, and empty infimum \(+\infty\).

**Theorem 2.** On connected uniformly bounded-degree graphs, \(\beta\) is quasi-isometry invariant. If \(\beta(X)<\infty\), then
\[
 \operatorname{pdim}_{\rm ker}(X)-\beta(X)
 \le \operatorname{pdim}_{\rm esc}(X)
 \le \operatorname{pdim}_{\rm ker}(X),
 \tag{2}
\]
where an infinite ordinary dimension minus a finite deficit means infinity, and the universal lower bound one may be used if the left side is smaller. Therefore for quasi-isometric bounded-degree graphs \(X,Y\) with finite \(\beta\) and finite common ordinary dimension, the absolute difference of their escape dimensions is at most \(\beta\). If the common ordinary dimension is infinite and \(\beta\) is finite, both escape dimensions are infinite. In particular \(\beta=0\) implies full escape-dimension invariance, including the case where the infimum is not achieved by a constant-factor ball-to-escape comparison.

Proof: fix an admissible deficit exponent \(b\). Coarse inverses \(f,g\) have bounded fibers and affine distance bounds, so compare a ball in \(Y\) to a ball in \(X\) centered at \(g(y)\), with radius at most \(ar+b_0\) and a fixed fiber multiplicity factor. Apply the defining comparison on \(X\), absorbing the polynomial factor \((1+ar+b_0)^b\) into a constant times \((1+r)^b\). Transport the visible vertices and the quasi-rays back via \(f\), prepend \(y\) with bounded initial jump, enlarge the ray constants uniformly, enlarge the radius by a fixed factor (as \(r\ge1\)), and lose only a bounded factor from fibers of \(f\). Thus the same deficit exponent is admissible on \(Y\). Reverse the maps for equality of the admissible deficit sets.

If an ordinary kernel sequence has exponent \(s>b\), its pointwise bound gives in a dyadic annulus of upper radius \(r\)
\[
 \sum_{v\in\mathcal A(u,r)}K_n(u,v)
 \le C2^s r^{-s}|B_X(u,r)|
 \le C' r^{-(s-b)}N_X^\infty(u,A_0r;L,A,C_0).
\]
The pointwise bound itself also holds at \(s-b\); the kernels and their critical intensities are unchanged. Hence \(s-b\) is escape-admissible. Take suprema of \(s\) and infima of \(b\). For finite common ordinary dimension the two inequalities place both escape dimensions in the same interval of length \(\beta\), by the companion ordinary-dimension theorem. The infinite case follows by taking arbitrarily large \(s\).

### Strict enlargement of the constant-factor subclass

The deficit-zero condition genuinely includes graphs not satisfying a fixed-factor ball-to-escape comparison. On a one-way spine attach at each integer \(n\ge1\) a pendant path of length \(2^{v_2(n)}\), where \(v_2(n)\) is the highest power-of-two valuation, with no tooth at zero. Maximum degree three.

For any radius \(r\ge2\) and any spine interval of length at most \(2r+1\), count tooth lengths up to \(r\). For \(0\le k\le\lfloor\log_2 r\rfloor\), the number of \(n\)'s with \(v_2(n)=k\) is at most \((2r+1)/2^k+1\); multiply by \(2^k\) and sum to get \(O(r\log r)\). The remaining \(n\)'s are multiples of \(2^{\lfloor\log_2 r\rfloor+1}>r\), so at most four lie in the interval, each contributing at most \(r\). This bounds every radius-\(r\) ball by \(O(r\log r)\), also for a center on a tooth (if the ball reaches the spine use the interval estimate, otherwise it lies in that tooth). Every vertex starts an infinite geodesic ray, hence \(N^\infty(u,r;1,0,0)\ge\lfloor r\rfloor+1\). Thus every positive deficit exponent is admissible and \(\beta=0\).

But at the spine origin, radius \(r=2^m\) contains all teeth at \(1\le n\le2^{m-1}\). For each \(k=0,\ldots,m-2\), exactly \(2^{m-2-k}\) of these have length \(2^k\), so they contribute \(2^{m-2}\) vertices for that \(k\). Consequently the ball volume is at least \((m-1)2^{m-2}\). For any fixed quasi-ray constants the pendant excursion bound in section 1 gives escape volume \(O(r)\) at the origin, even after any fixed radius dilation. No constant-factor comparison can hold. This example separates the two geometric criteria, rather than claiming a new numerical dimension (here both dimensions are one, also by the volume bounds).

## 3. Formal evidence and scope

The local finite algebra underlying star–mesh domination in the companion proof is now strictly checked in [StarMesh49.lean](../sims/StarMesh49.lean), exact Git blob f314c40a607ec64414bcbfbc98cab988fe55485b. Lean 4.36.0-rc2 with \`lean --error=hasSorry StarMesh49.lean\` prints eight successful declarations: union_bounds, gate_step, gate, union_append, union_flatmap, union_map_mono, rectangle (the literal independent pair-mesh inequality for arbitrary finite rational probability lists), and row_budget_step. All depend only on standard axioms propext, Classical.choice, Quot.sound. The rational algebra extends to reals by the same polynomial identities (or continuity and rational density). The analytic logarithmic hazard inequalities, Harris–Srinivasan rounding theorem, infinite path and probability arguments, graph construction, and visibility-deficit theorem are not claimed to be fully formalized.

Theorem 1 does not show that an escape-preserving transfer is impossible; the problematic gadgets can simply be omitted in this particular example without harming the binary-tree percolation. It proves that arbitrary-witness star–mesh annular stability fails, even with exact-criticality and uniform subcriticality for every transversal. Theorem 2 gives a new partial general answer under a coarse-stable quantitative geometric hypothesis. Independent mathematical review and scoped external priority remain pending. No new original-problem count.
