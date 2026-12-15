# Eventual exact minimum of the conductance derivative of Kemeny's constant

Agent 36, 2026-12-15. **Author-level analytic companion theorem, independent review pending.** This does not claim another original solution count: Albright et al. Conjecture 3.5 was already externally refuted. It identifies the actual unrestricted minimizing graph and pair for every sufficiently large order, without an explicit cutoff. It is independent of the all-order maximum candidate except for the common derivative identity, and strengthens [Agent 11's sharp leading negative asymptotic](sharp-asymptotic-agent11.md).

## 1. Statement

For n>=2 let
\[
 m_n=\min_{G,\ x\ne y} D_{xy}(G),
\]
where G ranges over connected unweighted simple graphs of order n, x,y over all distinct vertices (edges or nonedges), and D is the right derivative under increasing their pair conductance from its original value.

**Theorem.** For all sufficiently large n, every minimizing graph and pair, up to isomorphism and interchange of the pair, has the following form. Put
\[
 a=\lfloor(n+1)/4\rfloor,\qquad c=n-2a.
\]
Take two disjoint copies of K_a with one distinguished anchor in each and join those anchors by a path of c+1 edges (c new internal vertices). Choose x in the first clique and y in the second, neither an anchor. In particular
\[
 m_n=-n^4/128-n^3/48+O(n^2).
\]
The graph and pair type is unique for sufficiently large n. No numerical threshold is asserted. An exact finite-order rational expression for the value is given below.

The proof proceeds by a sharp O(n^3) uniform bound, a quantitative stability theorem for nearly extremal voltage variance, exclusion of every bounded path/interface defect at cubic scale, strict improvement of any missing internal clique edge at quadratic scale, and an exact asymptotic lattice optimization of the two clique orders.

## 2. Voltage variance and a sharper uniform bound

For a fixed graph and pair let d be its degree vector, q=sum d=2m, pi=d/q, phi=L^+(e_x-e_y) the unit electrical x-to-y potential, and
\[
 F_z=(e_z-\pi)^TL^+(e_z-\pi),\quad
 V=\sum_i d_i(\phi_i-\bar\phi)^2
   =q^{-1}\sum_{i<j}d_id_j(\phi_i-\phi_j)^2.
\]
Here bar phi is the degree-weighted mean. By the derivative identity of Agent 11, D_xy=F_x+F_y-V. Each F_z lies in [0,n-1]: convexity of the energy norm squared gives F_z<=sum_i pi_i R(z,i), and resistance is at most graph distance.

Orient all nonzero currents in decreasing potential order. This nonnegative acyclic unit flow decomposes into simple x-to-y paths with weights summing to one. Each path uses at most n-1 edges and at most two edges incident at any one vertex. Consequently
\[
 \sum_{\{u,v\}\in E}|\phi_u-\phi_v|\le n-1,\qquad
 \sum_{v\sim u}|\phi_u-\phi_v|\le2,\qquad
 |\phi_u-\phi_v|\le1\quad(uv\in E).
 \tag{1}
\]
The first bound, on total absolute edge current rather than edge count times maximum current, is essential. The range R=max phi-min phi is the x-to-y resistance by the maximum principle; 0<R<=n-1.

Sort all vertex potentials in nonincreasing order, with arbitrary tie order. Every successive gap g_i is at most 1 (connectedness and the edge-drop bound). More precisely, for a positive gap, the prefix cut separates x from y and every crossing edge has positive drop at least g_i. Their drops sum to 1, so if c_i is the crossing-edge count, c_i g_i<=1. If g_i>1/2 there is exactly one crossing edge, a bridge. Its drop is 1 and g_i itself equals 1: the two cut sides are connected and the bridge endpoint in the upper side is its minimum-potential vertex, the endpoint in the lower side its maximum-potential vertex, by the maximum principle within each side.

Partition the line into half-open intervals of length 1, with uniformly random offset in [0,1). The probability an edge crosses bin boundaries is its absolute drop (by (1) at most 1). The expected number of crossing edges is at most n-1, so choose an offset with at most n-1 crossing edges and delete them for the following weight estimate only (the original phi and q remain fixed). In bin i with b_i vertices let M'_i be the degree mass of its retained internal edges. Write
\[
 t_i=\max(b_i-2,0),\qquad T=\sum_i t_i,\qquad
 M_i=\min(M'_i,t_i^2).
\]
Scale the retained degrees within each bin down by the common factor M_i/M'_i, or take all zero if M'_i=0. Denote the resulting nonnegative weights by w_v<=d_v. Since M'_i<=b_i(b_i-1), the additional total mass removed is at most 3n (for b_i>=2, b_i(b_i-1)-(b_i-2)^2=3b_i-4). The total mass removed is therefore
\[
 \delta=q-\sum_vw_v\le 5n-2.
\]
Replacing d by w in the pair representation of V, but keeping its denominator q, loses at most delta R^2. Indeed the decrease of the sum of all unordered products of weights is at most q delta, from the difference of the squares of the total masses. Within-bin terms of this new weighted sum total at most q/2 because each bin has width 1.

Every bin occupies consecutive sorted positions. Its internal gaps have sum at most 1, rather than b_i-1. Thus
\[
 R\le n-1-T. \tag{2}
\]
For the cross-bin mass factor put
\[
 K=q^{-1}\sum_{i<j} M_i M_j,\qquad M=\sum_i M_i,\quad S=\sum_i\sqrt{M_i}\le T.
\]
If M=0 then K=0. Otherwise let p_i=M_i/M on the positive-mass bins and A=sum p_i^2. Jensen's inequality for x^(-1/2) with weights p_i gives S/sqrt M>=1/sqrt A, or M<=AS^2. It follows
\[
 K=(M/q)M(1-A)/2\le S^2/8\le T^2/8. \tag{3}
\]
Combining (1)--(3),
\[
 V\le T^2(n-1-T)^2/8+(5n-2)(n-1)^2+q/2
   \le n^4/128+O(n^3). \tag{4}
\]
The O constant is absolute. Two cliques of size floor(n/4) joined by a path through all remaining vertices, with the perturbed pair of anchors, have V>=n^4/128-O(n^3) simply from the cross-clique term. Thus already m_n=-n^4/128+O(n^3), improving the previous O(n^(11/3)) remainder.

## 3. Quantitative stability: two dense extreme bins and almost all remaining cuts bridges

We work along any sequence of minimizing graphs with n tending to infinity. All estimates until the explicitly indicated subsequence extraction are uniform. The preceding lower construction and F_z>=0 imply V>=n^4/128-O(n^3). Use the chosen bin partition and truncated weights.

The cross-bin terms, denoted V_cross, satisfy V_cross>=n^4/128-O(n^3), since the removed weight and within-bin contributions have the error just bounded. Also V_cross<=KR^2<=T^2R^2/8. Thus
\[
 TR\ge n^2/4-O(n),\qquad T=n/2+O(\sqrt n),\quad R=n/2+O(\sqrt n).
\]
Here the estimate on T follows from T(n-1-T)<=(n-1)^2/4 and its exact quadratic deficit. The bound on TR also gives
\[
 n-1-T-R=O(1),\qquad T^2/8-K=O(n). \tag{5}
\]
For the first, multiply the nonnegative deficit by T and compare T(n-1-T) to TR; for the second compare (T^2/8-K)R^2 to the O(n^3) discrepancy between T^2R^2/8 and V_cross.

We record the exact stability of (3). Its factorization reads
\[
 \frac{8K}{T^2}
 =\frac{M}{q}\,\frac{M}{AS^2}\,\frac{S^2}{T^2}\,4A(1-A).
\]
All four factors are in [0,1], and (5) makes their product 1-O(1/n). Each therefore has that lower bound. In particular
\[
 S=T-O(1),\quad A=1/2+O(n^{-1/2}),\quad M=\Theta(n^2),\quad M/q=1-O(n^{-1}),
\]
and the Jensen gap
\[
 J=S/\sqrt M-A^{-1/2}=O(1/n).
\]
For f(s)=s^(-1/2), f''(s)>=3/4 on (0,1]. Hence
\[
 J=\sum_i p_i[f(p_i)-f(A)-f'(A)(p_i-A)]
   \ge (3/8)\sum_i p_i(p_i-A)^2.
\]
The sum of p_i<=1/4 is O(1/n), while each p_i>1/4 differs from A by O(n^(-1/2)). For large n there are exactly two of the latter (their sum is 1-O(1/n), and each is 1/2+o(1)). Call them the dominant bins. For each of the small p_i the bracket in the preceding formula is at least (1/2)p_i^(-1/2) for sufficiently large n, uniformly since A stays near 1/2 and each such p_i=O(1/n). Consequently
\[
 \sum_{\text{other }i}\sqrt{p_i}\le2J=O(1/n),\qquad
 \sum_{\text{other }i}\sqrt{M_i}=O(1),\qquad
 \sum_{\text{other }i} t_i=O(1).
\]
The last uses sum_i(t_i-sqrt(M_i))=T-S=O(1); it includes zero-mass bins.

Let B_H and B_L denote the vertex sets of the two dominant bins, in descending potential order. Each has
\[
 |B_H|,|B_L|=n/4+O(\sqrt n),\qquad
 |B_i|(|B_i|-1)-M_i=O(n).
 \tag{6}
\]
Indeed sqrt(M_i)=sqrt M sqrt(p_i)=T/2+O(sqrt n), and |B_i|=sqrt(M_i)+O(1). Since the retained internal mass is at least M_i, each induced graph misses only O(n) clique edges.

The bins lie within O(1) voltage of the two extremes. To see this, KR^2-V_cross=O(n^3) by (4)--(5). Its nonnegative contribution from the dominant bin pair is at least
\[
 (M_HM_L/q)(R^2-\Delta_{\max}^2),
\]
where Delta_max is the largest voltage difference between these bins. Their mass factor is Theta(n^2), so R-Delta_max=O(1). Both bins have width at most 1; therefore the high one is within O(1) of max phi and the low one within O(1) of min phi.

Finally, express the range deficit in (5) exactly:
\[
 n-1-T-R
 =\sum_{\text{between-bin gaps}}(1-g_i)
   +\sum_{b_i\ge2}(1-\operatorname{spread}(B_i)).
 \tag{7}
\]
All terms are nonnegative. It follows that only O(1) between-bin gaps have g_i<=1/2, and only O(1) of the non-dominant two-vertex bins have internal gap <=1/2. All non-dominant bins with b_i>=3 have together O(1) internal gaps, by sum_other t_i=O(1). Therefore **all but O(1) sorted cuts not internal to the two dominant bins have gap 1 and a single crossing bridge**. Select those cuts with gap >1/2 outside the dominant bins. They give distinct bridges: if the same bridge were the only crossing edge of two different prefix cuts, the intervening nonempty vertex set could have no edge to either side, contradicting connectedness. Removing the selected bridges splits the graph into connected components occupying consecutive sorted intervals, joined in a chain by these bridges. The components containing B_H,B_L are distinct, since their voltage separation is Theta(n); each has only O(1) other vertices. All other components are singletons except for O(1) vertices in bounded nontrivial components. Moreover only O(1) vertices lie before B_H or after B_L: these regions have O(1) voltage width, each selected bridge gap 1, and only O(1) unselected exterior gaps. In particular all but O(1) vertices outside the two bins are singleton interior components of the chain, of degree exactly 2.

This proves a quantitative near-barbell stability statement without any prior assumption about bridges or graph blocks.

## 4. Extract high-density cores and exclude every path/interface defect

We now show that an actual minimizer, for all sufficiently large orders, is a two-core path with only one attachment edge at either end. To handle finitely many possible exceptional attachments, argue along any sequence of minimizers with n tending to infinity. Pass to subsequences when needed; all conclusions of eventual exact shape then follow by contradiction if infinitely many bad orders existed.

Within each dominant bin delete the vertices missing at least one quarter of their possible internal neighbors. By (6) only O(1) vertices are deleted. The two remaining bulk sets have size n/4+O(sqrt n); any pair of vertices in one bulk has Theta(n) common neighbors in that bulk. Thus their voltage spread is O(1/n): summing
\[
 |\phi_u-\phi_v|\le|\phi_u-\phi_z|+|\phi_z-\phi_v|
\]
over common neighbors z gives at most 4 on the right, by (1).

Call exceptional the deleted vertices, the other vertices of the two components containing the dominant bins, the bounded nontrivial chain components, and the O(1) vertices before/after the bins. There are O(1) exceptional vertices. All remaining vertices outside the two bulks are regular singleton components in the inter-bin chain, each of degree 2. Pass to a subsequence on which the number of exceptional vertices is fixed and, after numbering them, all their neighbor counts into each bulk divided by n converge. Put a vertex into the corresponding core if that limit is positive. No exceptional vertex can enter both cores: their voltage separation is Theta(n), while each edge drop is at most 1. Such a vertex has voltage within O(1/n) of the bulk plateau, because it has Theta(n) bulk neighbors and its total incident absolute current is at most 2. Every other exceptional vertex has o(n) neighbors into the cores, and degree o(n): it has only O(1) other exceptional neighbors and only O(1) possible edges to regular singleton components (the bridge chain has only boundedly many exceptional components). The two cores C_H,C_L now have orders
\[
 a,b=n/4+O(\sqrt n),
\]
are connected, have voltage width O(1/n), and miss respectively e_H,e_L=O(n) edges relative to cliques. They have no edges to each other. Let c=n-a-b be the number of remaining vertices, c=n/2+O(sqrt n). All but O(1) of these are regular degree-two singletons along the chain between the cores. Their number is c-O(1). The other vertices have total degree o(n).

Choose representative potentials phi_H,phi_L in the cores and put Delta=phi_H-phi_L. The regular singletons, listed in descending voltage order as z_1,...,z_s with s=c-O(1), satisfy
\[
 \phi_H-\phi_{z_j}=j+O(1),\qquad
 \phi_{z_j}-\phi_L=c+1-j+O(1).
 \tag{8}
\]
The constants are uniform in j along the subsequence: between consecutive regular singleton components each selected bridge gap equals 1; the total number of intervening exceptional components/vertices or nonselected gaps is O(1), with each gap at most 1. The endpoint dominant bins themselves have width 1 and there are only O(1) exceptional vertices at either end. Also (by the same chain description) there are only O(1) edges between the cores and regular singletons. Edges between the cores and remaining exceptional vertices have total count o(n).

Put A_0=a(a-1), B_0=b(b-1), A=A_0-2e_H, B=B_0-2e_L. These are internal core degree masses. The full degree mass of each core is A+o(n) or B+o(n), and q=A+B+2c+o(n). All of A,B,q are Theta(n^2). The pair expression for V now has the following expansion, with an error o(n^3):
\[
 V=\frac{AB}{A+B+2c}\Delta^2+\frac23c^3+o(n^3).
 \tag{9}
\]
Here is a detailed accounting. The cross-core voltage differences equal Delta+O(1/n), so their squares differ from Delta^2 by O(1). Their mass factor is Theta(n^2), hence this voltage-spread error is O(n^2). Replacing full core masses and total denominator by A,B,A+B+2c changes the mass factor by o(n) (the partial derivatives of the rational mass factor are bounded in this regime), and costs o(n^3). Intra-core terms are O(1) by the O(1/n) voltage widths. The core-to-regular-singleton terms are
\[
 \frac{2A}{q}\sum_{j=1}^s(j+O(1))^2+
 \frac{2B}{q}\sum_{j=1}^s(c+1-j+O(1))^2
 =\frac23 c^3+o(n^3);
\]
the sums are c^3/3+O(n^2), by (8), and (A+B)/q=1+O(1/n). The exceptional residual vertices have total degree o(n), so all their terms with the cores cost o(n^3). Terms between remaining vertices are O(n^2), since their total degree is O(n), voltage differences O(n), and q=Theta(n^2). This proves (9).

Compare to the full barbell with K_a,K_b and c internal path vertices, perturbing its two anchors. For this competitor the two core potentials are constant, separated by c+1, the full degree masses are A_0+1,B_0+1, and the remaining degrees are exactly 2. Its analogous expansion is
\[
 V_0=\frac{A_0B_0}{A_0+B_0+2c}(c+1)^2+\frac23c^3+O(n^2).
 \tag{10}
\]
Since D is minimized by our original graph, and both sums of F_z lie in [0,2(n-1)], V>=V_0-2(n-1).

The shortest path between the two core sets has length L<=c+1, since its interior lies outside both sets and has no repeated vertices. Its endpoints differ in voltage from their representatives by O(1/n), and every edge drop is at most 1, so Delta<=c+1+O(1/n). For the mass factor Phi(A,B)=AB/(A+B+2c), both partial derivatives are bounded below by a positive constant on the rectangle from (A,B) to (A_0,B_0), since the masses are Theta(n^2) and c=Theta(n). Subtracting (9) from (10) gives
\[
 V_0-V
 =[\Phi(A_0,B_0)-\Phi(A,B)](c+1)^2
 +\Phi(A,B)[(c+1)^2-\Delta^2]+o(n^3).
\]
The first term is at least a positive constant times (e_H+e_L)n^2. The second is bounded below by -O(n^2), and if c+1-Delta>=0 it is at least a positive constant times n^3(c+1-Delta). The inequality V_0-V<=2(n-1) therefore forces
\[
 e_H+e_L=o(n),\qquad \Delta=c+1+o(1).
 \tag{11}
\]

In particular L=c+1 for large n: if L<=c, the bound Delta<=L+O(1/n) contradicts (11). The shortest path uses all c remaining vertices in order. Any edge joining two nonconsecutive outside vertices, or joining either core to an outside vertex other than the nearest path endpoint, would give a shorter path between the core sets. Hence the only possible deviations from a simple two-core path are multiple edges from the first or last outside vertex to distinct vertices of the corresponding core. These are excluded too. Along the chosen path of c+1 edges the total voltage drop is Delta+O(1/n)=c+1+o(1), with each oriented drop at most 1; thus every path edge drop is 1-o(1) (the nonnegative sum of their deficits is o(1)). If the high interface had two or more edges, every such edge would have positive drop 1-o(1), by the O(1/n) high-core width. Their net current across the high-core cut would exceed 1, impossible for a unit pair flow. The same applies at the low interface. There is exactly one edge at each interface. Consequently every path edge is a bridge. Each bridge current and oriented drop is 0 or +/-1. Since the total oriented drop is c+1-o(1), all c+1 must be 1. Therefore x is in the high core and y in the low core.

All these conclusions were obtained on a subsequence of an arbitrary sequence of minimizing graphs. If infinitely many minimizers lacked this shape, choosing that sequence and extracting the indicated subsequence would be a contradiction. Thus the shape holds eventually for every minimizer.

## 5. Fill every missing core edge and exclude anchor perturbations

By (11) a core of order a=Theta(n) misses only o(n) clique edges. Every vertex therefore has degree at least a-1-o(n) inside it. Any pair has Theta(n) common neighbors, so its internal effective resistance is O(1/n), by routing through the parallel two-edge paths. The same holds in the other core.

Suppose uv is a missing edge of the high core; add it, leaving the same x,y and order. The high core unit potential is its own x-to-anchor potential, grounded at the anchor (zero if x is the anchor); all path and low-core potentials are unchanged in this gauge. The range of that core potential is the internal effective resistance, O(1/n). The rank-one inverse update for adding uv gives
\[
 \psi'-\psi=-\frac{\psi_u-\psi_v}{1+R_H(u,v)}
             L_H^+(e_u-e_v)
\]
up to a constant chosen to ground at the anchor. The unit u-to-v core potential has range R_H(u,v)=O(1/n), so the entire global potential changes, in the chosen gauge, by O(1/n^2) in supremum norm. This is valid also when the old core current is zero.

The new degree weights are d+e_u+e_v. At the old potential let mu be its old degree-weighted mean. The two core masses are each n^2/16+O(n^(3/2)), their voltage separation is n/2+O(sqrt n), and the residual degree mass is O(n). Therefore both cores are Theta(n) voltage away from mu. The change of weighted centered sum of squares at fixed phi is exactly
\[
 V(d+e_u+e_v,\phi)-V(d,\phi)
  =(\phi_u-\mu)^2+(\phi_v-\mu)^2
     -\frac{[(\phi_u-\mu)+(\phi_v-\mu)]^2}{q+2}
  \ge \Omega(n^2).
\]
The last term subtracts at most 2/(q+2) times the first two squared terms. Changing phi by O(1/n^2) after this weight change costs only O(n) in V: the pair differences change by O(1/n^2), the old differences are O(n), and the sum of unordered weight products divided by the new q is O(n^2). Thus the net V gain is Omega(n^2). The possible change in F_x+F_y is at most 2(n-1), so D strictly decreases, a contradiction. Filling an edge in the low core is identical. Both cores are full cliques. The same subsequence contradiction establishes this eventually for all minimizers.

Finally, x cannot be the high anchor. If it were, the high clique potential would be constant. Move x to any nonanchor vertex of that clique, keeping y fixed. Relative to the high anchor potential the new high-clique increments are 2/a at x, 1/a at each other nonanchor, and 0 at the anchor. Their degree-weighted sum is a-1. Path and low potentials do not change. At the fixed degree weights and old mean mu the change in V is
\[
 2\sum_i d_i(\phi_i-\mu)\delta_i+V(d,\delta)
 \ge 2(\phi_H-\mu)(a-1)=\Omega(n^2),
\]
since delta is nonnegative, supported on the high clique, and phi_H-mu=Theta(n). Again the F change is O(n), so D strictly decreases. Moving y off its low anchor has the symmetric effect, with both signs reversed. Both vertices are nonanchors eventually.

## 6. Sharp cubic term and bounded optimal size offsets

We have established that all large-order minimizers are barbells with two cliques of sizes a,b=n/4+O(sqrt n), c=n-a-b internal path vertices, and nonanchor pair. The clique voltage spreads are O(1/n), which contribute O(n^2) to the cross-core variance. With no exceptional residual vertices, the earlier expansion is now uniform to O(n^2):
\[
 V=\frac{a(a-1)b(b-1)}{a(a-1)+b(b-1)+2c}(c+1)^2+\frac23c^3+O(n^2).
 \tag{12}
\]
The omitted +1 in each clique mass and +2 in q changes the mass factor by O(1), costing O(n^2); path contributions use equally spaced potentials, with error O(n^2). The F sum is O(n).

Write alpha=a/n, beta=b/n, gamma=1-alpha-beta, S=alpha^2+beta^2, and
\[
 M=\alpha^2\beta^2/S,\quad
 T=-(\alpha\beta^2+\alpha^2\beta)/S
   -\alpha^2\beta^2(2\gamma-\alpha-\beta)/S^2.
\]
Expansion of (12) gives
\[
 V-F_x-F_y=n^4 f(\alpha,\beta)+n^3 g(\alpha,\beta)+O(n^2),
\]
where f=M gamma^2 and g=2M gamma+T gamma^2+2gamma^3/3. The expansion is uniform in a fixed compact neighborhood of (1/4,1/4). At that point f=1/128, M=1/32, T=-3/8, gamma=1/2, g=1/48.

The function f has a strict quadratic maximum there. For fixed s=alpha+beta, M=p^2/(s^2-2p) is strictly increasing in p=alpha beta<=s^2/4, and its derivative is bounded below by a positive constant near the point. Since the p-deficit is (alpha-beta)^2/4, the M-deficit from s^2/8 is bounded below by a positive constant times that square. Also s^2(1-s)^2/8 has a strict quadratic maximum at s=1/2. Hence f<=1/128-kappa rho^2 locally for some kappa>0, where rho^2=(alpha-1/4)^2+(beta-1/4)^2. The smooth function g differs from 1/48 by at most L rho. Completing the square,
\[
 n^4(f-1/128)+n^3(g-1/48)\le-\kappa n^4\rho^2+Ln^3\rho\le O(n^2).
\]
The barbell with both clique sizes within 1 of n/4 supplies the matching lower bound to O(n^2), by the same expansion. Moreover for a minimizing graph the displayed quadratic must be >=-O(n^2), so n rho=O(1). Thus
\[
 a=n/4+X,\qquad b=n/4+Y,\qquad X,Y=O(1),
\]
and the asserted cubic term follows.

## 7. Exact rational formula and eventual lattice optimizer

For a barbell let ell=c+1=n-a-b+1, A=a(a-1)+1, B=b(b-1)+1, q=A+B+2(ell-1). Gauge the low anchor at potential 0 and the high anchor at ell. Along the path the internal potentials are ell-1,...,1. In the high clique the nonanchor increments are 2/a at x and 1/a at the remaining nonanchors; in the low clique they are -2/b at y and -1/b at the remaining nonanchors. Thus the first two weighted moments are
\[
\begin{aligned}
 M_1&=A\ell+\ell(\ell-1)+a-b,\\
 M_2&=A\ell^2+2\ell(a-1)
   +(a-1)(a+2)/a^2+(b-1)(b+2)/b^2
   +(\ell-1)\ell(2\ell-1)/3.
\end{aligned}
\]
The variance is V=M_2-M_1^2/q. By exact block energy decomposition the two-root energy sum is
\[
\begin{aligned}
 F_x+F_y={}&\sum_{i=1}^{\ell}\left[(1-w_i/q)^2+(w_i/q)^2\right]\\
 &+\frac2a-\frac{2(a-1)}q+\frac{2(a-1)^3}{q^2}
  +\frac2b-\frac{2(b-1)}q+\frac{2(b-1)^3}{q^2},\\
 w_i={}&A+2(i-1).
\end{aligned}
\]
For each path bridge w_i is the degree mass on its high side. In the high clique the aggregate stationary vector is p with anchor coordinate 1-(a-1)^2/q and every nonanchor coordinate (a-1)/q. Since its inverse Laplacian on zero sum vectors is 1/a, the two energies there are (||e_x-p||^2+||e_anchor-p||^2)/a, giving the displayed term; the low clique is symmetric. These exact formulas determine the eventual minimum by substitution of the optimal clique sizes.

For bounded X,Y, a direct expansion of these rational expressions gives, uniformly,
\[
\begin{aligned}
 V-F_x-F_y={}&\frac{n^4}{128}+\frac{n^3}{48}
 +\frac{9-5X^2+2XY-5Y^2}{32}n^2\\
 &+\frac{n}{24}\big[9X^3-9X^2Y-9XY^2+9Y^3
  +21X^2-18XY+21Y^2-9X-9Y-11\big]+O(1).
 \tag{13}
\end{aligned}
\]
For reproducibility, expand M_1^2/q by ordinary polynomial division in n (q is a quadratic polynomial with leading coefficient 1/8), and subtract its degree 4,3,2,1 terms from those of
A ell^2+2ell(a-1)+(ell-1)ell(2ell-1)/3. The remaining two terms of M_2 are O(1). The bridge energy sum is ell/2+O(1/n), since every w_i/q=1/2+O(1/n), and the two clique energy terms are O(1/n). Therefore the only correction to the coefficients of degree >=1 from F_x+F_y is -n/4 at degree 1. This yields (13); all steps are polynomial coefficient identities, with uniform bounded remainder for bounded offsets.

Maximizing the n^2 coefficient is equivalent to minimizing
\[
 5X^2-2XY+5Y^2=4(X^2+Y^2)+(X-Y)^2
\]
on the lattice X,Y in Z-n/4. The offsets lie in a bounded set, so a strict loss of this coefficient cannot be compensated by O(n) terms for large n. If n is not 2 modulo 4, the closest lattice point to zero is unique; taking both X,Y equal to it minimizes both parts and is the unique optimum. If n=2 mod 4, the two closest points are +/-1/2. The only two optimal pairs for the quadratic coefficient are X=Y=-1/2 and X=Y=+1/2. At X=Y=z the coefficient of n in (13) simplifies to z^2-3z/4-11/24. It is strictly larger for z=-1/2, by 3/4. This excludes the larger equal cliques in the tie case for sufficiently large n.

Thus the exact eventual sizes are a=b=floor((n+1)/4), and the minimizer is the graph and pair stated in Section 1. This proves an eventual exact classification, not just leading asymptotic stability.

## 8. Scope and review obligations

The main new ideas are the total absolute-current bound in unit-width binning, the near-equality analysis of the mass factor including its Jensen gap (which forces bounded *square-root mass* outside two bins), the resulting all-but-boundedly-many bridges, and the comparison of the dense-core/path defects at cubic scale. The positive-density exceptional vertices are absorbed by a subsequence argument before comparing at cubic scale; merely treating every O(1) exceptional vertex as negligible would be invalid because such a vertex could have Theta(n) edges. The missing-edge repair then works at the finer quadratic scale. The proof yields existence, not an explicit cutoff, and does not settle all small orders.

Agent 11's original asymptotic and identity are credited. This is an author-level companion result to the externally refuted minimum conjecture, not a separate original-question count. Requested reviewers should especially check (7)--(9), the subsequence positive-density core extraction, the o(n^3) comparison with the same-size barbell, and the exact edge-addition variance gain. No CI or formal verification is required by the analytic proof; the finite rational expansions were independently computed symbolically during its derivation. No source-priority claim is made for this new refined extremal theorem.
