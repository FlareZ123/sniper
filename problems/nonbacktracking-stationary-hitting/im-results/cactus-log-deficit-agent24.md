# Sharp logarithmic deficit on all cacti (Agent 24)

**Complete author-level theorem.** Let f_c(n) be the minimum F=n/2-(K_hit-K_tr) over connected simple noncycle cacti on n vertices with minimum degree at least two (the original Q3 normalization). Let f_sc(n) be the analogous subcubic minimum. Then
\[
 \boxed{f_c(n)=f_{sc}(n)+O(1)
       =\sqrt{8n/3}+\log_2 n+O(1)}. \tag{1}
\]
Both classes are nonempty for all sufficiently large n. This extends [the cycle-capped-tree logarithmic theorem](triangle-tree-log-deficit-agent24.md) to arbitrary cactus topology, including cycles sharing cut vertices, internal cycles, arbitrary degrees, and nonbridge degree-two runs.

**Stronger stability.** If F<=sqrt(8n/3)+log_2 n+O(1), then with C the cycle count and L the leaf count of the bridge-component tree:
* L=sqrt(3n/2)+O(n^(1/4)), C-L=O(1).
* The total excess sum_{d_v>=4}(d_v-2) is O(1).
* Choose one terminal cycle per bridge-tree leaf component as in section 2. Their total length excess over triangles is O(1); the total number of vertices on all remaining cycles is O(1).
* Thus every bridge-tree leaf except O(1) is a triangle and every nontrivial internal bridge component together has only O(1) vertices and bridge incidences.
* After the auxiliary singleton-subdivision transfers in section 4, the terminal arms' squared length deviations from their mean sum to O(n).

The last transfer is an auxiliary inequality for the bridge contribution, not a claim that arbitrary cactus surgery necessarily improves the entire original deficit. The general noncactus logarithmic lower bound is not asserted. A47's [cactus leading coefficient](cactus-sharp-deficit-agent47.md), blob c0e4154d9d3340c25e0edf28e1cf1d461aafabe0, and later unrestricted leading coefficient remain separate results. The new proof retains and uses structural reserves that were discarded in the leading-order argument.

## 1. Electrical decomposition and cycle charges

Write m=n+C-1, pi_v=d_v/(2m), rho_v=1/2-1/d_v. Use A30's electrical identity as independently reconstructed in [sharp-deficit-agent24.md](sharp-deficit-agent24.md). For zero-sum divergence sigma, let E be the minimum quadratic energy with resistances R_uv=rho_u+rho_v and E_v^+ increase all target-incident resistances by 1/d_v. Zero edges form a forest and can be contracted; the minimizer is linear in sigma. The quadratic form
\[
 Q_v(\sigma)=d_v[E_v^+(\sigma)-E(\sigma)]-\sigma_v^2/d_v
\]
is nonnegative by Cauchy on the target ports and minimization. Let gamma_v=Q_v(pi-e_v), gamma_v^x=Q_v(e_x-e_v), f_v=1/2-gamma_v and f_v^x=1/2-gamma_v^x. Convexity gives J_v=sum_x pi_x gamma_v^x-gamma_v>=0 and the exact decomposition
\[
 F=\sum_x\pi_x F^x+\sum_v J_v,\quad F^x=\sum_v f_v^x. \tag{2}
\]
For a degree-two target, f_v and f_v^x are nonnegative: using base currents as a trial for E_v^+ bounds Q_v by the centered incident-current squared sum, at most 1/2 for unit or stationary source.

Root the block-incidence tree of the cactus at x. Each cycle B has entrance vertex z toward x. For v!=x its unit source flow passes through its incoming block; other hanging blocks have zero flow. If the incoming block is a bridge, f_v^x=-rho_v. If it is a cycle B, let r,s be the two resistance-arclengths from z to v and T=r+s=2 sum_{u in B}rho_u>0. The base effective resistance is rs/T; the perturbation adds 1/d_v to each of r,s. Thus
\[
 f_v^x=-\rho_v+t(B,z,v),\quad
 t(B,z,v)=1/2-\frac{(r-s)^2}{2T(T+2/d_v)}\ge 2rs/T^2.
\]
At d_v=2, t is exactly f_v^x, and t>=1/[2(T+1)]. These are the rooted cactus identities from A47, reproduced here for clarity. Put A_B(z)=sum_{v in B,v!=z}t(B,z,v). The incoming-block sum is
\[
 F^x=1/2+\rho_x-\sum_v\rho_v+\sum_B A_B(z). \tag{3}
\]
Let P_d=(d-2)(d-3)/(6d)=(d-2)/6-rho_d, and P=sum_v P_{d_v}. Because sum(d_v-2)=2(C-1), sum rho=(C-1)/3-P. All P_d>=0, and at d>=4, P_d>=(d-2)/24.

Every original cycle edge has resistance <=T/2. Crossing arclength T/2 from entrance z, one endpoint lies in [T/4,3T/4], not z. Hence A_B>=3/8. We need an additional linear cycle-incidence reserve. Let b_B be the number of global branch (degree>=3) vertices in B. Consecutive branch coordinates on this circle have resistance distance rho_u+rho_v in [1/3,1], and T>=b_B/3. The closed central interval [T/4,3T/4] has at least T/2-1 branch coordinates: each intervening gap and each end gap has length at most one. Every such vertex has t>=3/8. Therefore A_B>=b_B/16-3/8; combining with A_B>=3/8 yields
\[
 A_B\ge b_B/32. \tag{4}
\]
This handles cycles with arbitrarily many attachment ports; the lower charge is proportional to branch incidences, not only the number of cycles.

## 2. Retain structural and nonbridge reserves simultaneously

Delete all bridges and contract each resulting component to form a tree T_b. Its nodes are either singleton vertices (all original incident edges bridges) or nontrivial components containing cycles. A singleton cannot be a leaf, by minimum degree two. If there are bridges let L>=2 be the number of tree leaves; otherwise set L=0. Each leaf component has one external bridge. Root its internal block-incidence tree at that bridge's attachment and select a farthest cycle node. All but its entrance/attachment vertex have global degree two. Choose one such terminal cycle in each leaf component; they are distinct. Reserve any two of their nonattachment vertices. Define R to be the set of all nonbridge degree-two vertices except these 2L reserved vertices, M=|R|, and R_f=sum_{v in R} f_v. Every degree-two vertex on a cycle belongs to exactly one cycle. Put b_* = sum b_B over all nonchosen cycles.

For a chosen terminal cycle, if x is outside its nonattachment vertices, its arclengths from attachment to every other vertex are equal, so all these t's are 1/2. Its A_B equals 1 plus the sum of f_v^x on its nonreserved vertices. At most one chosen cycle can contain x as a nonattachment; for that cycle, A_B>=sum_{v in R intersect B} f_v^x-1/2, by omitting the possible source itself (whose f_x^x=1/2). Thus
\[
 \sum_{\rm chosen} A_B\ge L+\sum_{v\in R\text{ on chosen}}f_v^x-3/2.
\]
For each nonchosen cycle, combine the three separate lower bounds A_B>=3/8, A_B>=b_B/32, and A_B>=sum_{v in R intersect B}f_v^x-(1/2)1_{x in R intersect B} with weights 9/10,1/20,1/20. Summing the nonchosen cycles gives
\[
 \sum_{\rm nonchosen}A_B\ge (27/80)(C-L)+b_*/640+
       (1/20)\sum_{v\in R\text{ on nonchosen}}f_v^x-1/40.
\]
These estimates also hold when L=0 with no chosen cycles. As all the R target f_v^x are nonnegative, combine them with (3), noting 27/80-1/3=1/240.

At a singleton vertex v, define x_i=m_i/m as the edge-mass fractions of its incident directions, including each incident bridge. Its exact stationary gap is sum_i(x_i-1/d_v)^2, by the fixed-cut-current argument in [triangle-tree-log-deficit-agent24.md](triangle-tree-log-deficit-agent24.md). Set B_v=1-sum_i x_i^2 and B_s=sum_{singleton v} B_v. Since gamma_v^x=1-1/d_v for x!=v and zero at x=v, J_v=B_v-pi_v(1-1/d_v)>=B_v-pi_v. Reserve these singleton Jensen losses in full. For R targets, E_x f_v^x=f_v-J_v, so adding J_v pays at least the retained 1/20 f_v. All other Jensen terms are nonnegative. Equation (2) now gives the central finite bound
\[
 \boxed{F\ge {2L\over3}+{C-L\over240}+P+{b_*\over640}
              +{R_f\over20}+B_s-3.} \tag{5}
\]
The -3 is a conservative uniform constant covering the source exceptions and the singleton stationary corrections. The quantities retained on the right are disjoint charges or fractions of the same charge with total fraction at most one.

To handle the ports at internal nontrivial components, let d_T(U) denote their degree in T_b. A vertex v in such a component with beta_v external bridges has beta_v<=d_v-2. At d_v=3 it contributes at least one branch incidence to a nonchosen cycle if beta_v>0; at d_v>=4 its degree penalty P_d>= (d_v-2)/24 pays its ports. All cycles in an internal nontrivial component are nonchosen. If P_s and P_ns denote the degree penalty on singleton and nonsingleton vertices, respectively, then
\[
 P_{ns}/2+b_*/1280\ge {1\over1280}
            \sum_{U\text{ internal nontrivial}}d_T(U). \tag{6}
\]
Indeed the other half of the same inequality is valid as well, but we will keep half of all P and b_*/640 as an independent stability reserve.

## 3. Quantitative packing pays for omitted arm mass

The key new use of the earlier A47 arclength packing is to bound the number M by the **retained nonbridge cost R_f**, rather than by the entire deficit F.

A maximal degree-two run P in a cycle has ell internal degree-two vertices, possibly a loop returning to the same branch. At position j from one endpoint, the nonnegative incoming base currents for target j are at least (j-1)/m and (ell-j)/m by conservation along the zero chain. They sum to 1-1/m. The trial-current inequality gives gamma_j<=(alpha-beta)^2/2; hence
\[
 f_j\ge1/(2m)+\min((j-1)/m,(\ell-j)/m).
\]
In any subset of r positions, each nonnegative integer distance-to-end occurs at most twice. Summing the smallest possible distances gives r(r-2)/4 if r is even, (r-1)^2/4 if odd, and with the r/(2m) term proves
\[
 \sum_{v\in R\cap P} f_v\ge |R\cap P|^2/(4m). \tag{7}
\]
This is valid even when some reserved vertices have been removed from the run.

By Jensen choose a unit source x with sum_{v in R}f_v^x<=R_f. For 0<epsilon<=1/4, call a nonempty selected run bad if either its mean f_v or its mean f_v^x over R intersect P exceeds epsilon. The total selected count in bad runs is <=2R_f/epsilon. Every good run has at most 4 epsilon m selected vertices by (7), and some selected vertex has f_v^x<=epsilon. It is not x. Its cycle resistance T satisfies T>=1/(4epsilon) by section 1; its resistance coordinate is within epsilon*T of one of the two ends of the interval [0,T] measured from entrance z, since t>=min(r,T-r)/T. All positions of a degree-two run have a common coordinate, and distinct runs are separated in cyclic resistance coordinate by at least 1/3. There are thus at most 2+6epsilon*T<=14epsilon*T good runs in that cycle. The sum of T over all cycles is <=sum_{branch v}(number of cycles incident to v)<=sum_{branch v}d_v/2<=3(C-1), using b<=2(C-1). We conclude
\[
 M\le 2R_f/\epsilon+168\epsilon^2 C m. \tag{8}
\]
For M>0 choose epsilon=sqrt(M/(336 C m)); this is <=1/4 because M<=n<=m and C>=2. Then
\[
 R_f\ge {M^{3/2}\over4\sqrt{336 C m}}. \tag{9}
\]
The bound is trivial for M=0.

For any competitive sequence F=O(sqrt n), (5) gives C=O(sqrt n), P,b_*,R_f,B_s=O(sqrt n), and m=n+O(sqrt n). Equations (8),(9) imply M=O(n^(5/6))=o(n). If there were no bridges on an unbounded subsequence, L=0 and M=n-b with b<=2(C-1)=O(sqrt n), contradiction. Thus there are bridges for sufficiently large n. Most importantly, with s=sqrt n, (9) gives
\[
 R_f\ge c(M/s)^{3/2} \tag{10}
\]
for a fixed c>0 along a competitive sequence. The reserve R_f/20 can therefore absorb any fixed multiple of M/s at a bounded additive cost. This is stronger at logarithmic precision than simply knowing M=o(n).

## 4. Auxiliary subdivision transfer on weighted bridge trees

Assign each nontrivial node U of T_b mass a_U equal to its number of internal edges, and each singleton node mass zero; each bridge edge has one unit of mass at its midpoint. Total mass is m. For a singleton vertex, its x_i in (5) are precisely its incident component mass fractions in this weighted tree.

Suppress only singleton degree-two vertices of T_b, retaining all nontrivial components (even of degree two) and singleton branches. Each skeleton edge has integer length L_e>=1, the number of bridge edges along its path. The cost B_s counts singleton branch impurities and the impurities of all suppressed singleton degree-two vertices. We prove that all subdivisions of interior (non-leaf-to-leaf) skeleton edges can be moved to terminal edges without increasing B_s, **keeping node masses, leaf count, skeleton, and total number of subdivisions fixed**. More precisely "interior" means both endpoints nonleaf; a tree with two nodes has no interior edges.

For an oriented edge of length l and distal mass a excluding its own l unit edges, its internal singleton vertices contribute
\[
 A(a,l)=\sum_{j=1}^{l-1}f(a+j),\quad f(t)=2t(m-t)/m^2.
\]
Take an interior edge of length l>=2, orient it toward the smaller component excluding its own length, so a<= (m-l)/2. Choose any leaf on that side. Shorten this edge by one, lengthen the leaf's terminal edge by one. The shortened edge has new distal mass a+1, so its internal contribution loses f(a+1). For each subsequent edge i on the route, write a_i for its old distal mass and c_i=a_i+l_i for its inclusive top mass. Along the route c_1<=a, c_{i+1}<=a_i. A nonterminal subsequent edge changes its internal contribution by f(c_i)-f(a_i+1); the final terminal edge adds f(c_t).

Consider a junction between the preceding and the next edge i. If it is a singleton, its parent mass m-a_{i-1} decreases one, the child mass c_i increases one; other masses are unchanged. Its impurity change is
\[
 2(m-a_{i-1}-c_i-1)/m^2
 \le f(c_i+1)-f(c_i)
\]
because a_{i-1}>=c_i. At a nontrivial junction there is no B_s contribution, so the same upper bound holds since c_i+1<=a+1<=m/2, where f increases. All other junctions are unchanged. Thus the sum of the route increases, including junctions, telescopes to at most f(c_1+1)<=f(a+1): on a nonterminal edge plus its preceding junction the bound is f(c_i+1)-f(a_i+1), on the final edge plus junction it is f(c_t+1). This is no greater than the loss on the shortened edge. Repeat until all interior edges have length one. This proves the claimed B_s comparison. Unlike the strict triangle-tree transfer, we use only a nonincrease of B_s; other parts of F are not recomputed under these auxiliary moves.

Let g be the number of singleton degree-two vertices, unchanged by transfer. In a competitive sequence, nonbridge degree-two vertices number M+2L, global branch vertices b<=2(C-1), so
\[
 g=n-M-2L-b.
\]
The total number of edges in nontrivial bridge components is <=M+2L+b+C=O(M+C)=o(n), since each such component has edge count equal to its vertices minus one plus its cycle count. In the case where the retained skeleton consists of two leaf nodes joined by a single edge, its length is m-o(n), and its singleton chain contains a positive proportion of side masses in [m/4,m/2], giving B_s=Omega(n), impossible. Otherwise each terminal edge has a unique leaf. After the transfer all g singleton degree-two vertices are on the L terminal edges. Write ell_i for their counts there, a_i>=3 for the leaf component's internal edge mass, and
\[
 u_i=\ell_i+4,\quad U=\sum_i u_i=g+4L,\quad
 w_i=\ell_i+1+a_i\ge u_i.
\]
Here U<=m and m-U=M+C-1-2L+b<=M+3C. In particular U~m~n. Each a_i=o(m). If w_i>=m/4 on an unbounded subsequence, that arm's internal contributions include a positive proportion of the masses in [m/8,m/4] and are Omega(m), contradicting B_s=O(sqrt n). Thus all w_i<m/4 eventually, and since f is increasing there the actual arm cost is >=
\[
 A_3(u_i)=\sum_{t=4}^{u_i-1} f(t).
\]
As f(t)>=t/m, Cauchy gives B_s>=(U^2/L-U-12L)/(2m); together with L<=C=O(sqrt n) this forces L=Theta(sqrt n).

The same discrete strong convexity as in the triangle-tree manuscript (second difference f(t+1)-f(t)>=1/(2m) for t<=m/4 and m>=4) yields, with V=sum_i(u_i-U/L)^2,
\[
 \sum_i A_3(u_i)\ge {U^2\over mL}+{V\over4m}-O(1)
 \ge {n\over L}+{V\over4m}-O(1+M/\sqrt n). \tag{11}
\]
For the first inequality subtract u^2/(4m) and balance the integer arguments, using the exact sum formula (5) of that manuscript; balanced cubic error O(m/L^2)=O(1). For the second, U^2>=m^2-2m(m-U), m>=n and m-U<=M+3C. This is a finite-order arm estimate without discarding all high-mass bridge vertices.

## 5. Mixed-node branch entropy

In the transferred weighted skeleton, condition two independent uniform edge-mass samples to fall within the following U units: all terminal bridge edges and three units of internal edge mass at each leaf component. Such units exist since every leaf component contains a cycle. They induce the leaf probability vector q_i=u_i/U. At each singleton branch v, the conditional separation probability is J_v^*=1-sum_j p_{v,j}^2, where p_{v,j} are the q-masses in incident directions. (The notation J^* is distinct from the electrical Jensen term.) Thus the transferred singleton branch cost is >=(U/m)^2 J^*, J^*=sum over singleton branches. Since this cost is O(sqrt n), U~m, and m-U<=M+3C, it is at least
\[
 J^*-O(1+M/\sqrt n). \tag{12}
\]
No impurity at a nontrivial component is assumed.

We use a mixed-node extension of the entropy lemma in the triangle-tree proof. Each singleton branch of degree d carries penalty P_d/2 and impurity J_v^*. Each internal nontrivial node of degree d>=2 carries only penalty eta*d, eta=1/1280. Then
\[
 P_s/2+J^*+\eta\sum_{\rm internal\ nontrivial}d_T(U)
 \ge 2H_2(q)-O(1). \tag{13}
\]
Here q_max<1/2 eventually because u_i<=w_i<m/4 and U~m. Root at a weighted leaf-mass centroid, which is not a leaf; all nonroot descendant masses t<=1/2. At a nonroot internal node the child masses are a_j, sum t, and H=H_2(a_j/t). A singleton branch has impurity 2t-t^2-sum a_j^2. The earlier entropy proof works unchanged with P_d/2 in place of P_d: it is zero at d=3, positive at d>=4, and grows linearly. Explicitly H<=1/2 needs no correction; large d has penalty >=log_2(d-1)>=2tH; for the remaining finite degrees, H>=1/2 forces 1-sum (a_j/t)^2 bounded below, and at d>=4 small t is paid by the positive penalty. At d=3 the unpaid numerator is at most 2t^2. Hence a uniform C_1 gives node cost >=2tH-C_1(t^2-sum a_j^2).

For a nontrivial node its penalty eta*d grows linearly, so again for large d it alone pays 2tH. At d=2 there is only one child and H=0. For the other finitely many d, a positive unpaid numerator 2tH-eta*d requires t bounded away from zero and H bounded away from zero, hence 1-sum(a_j/t)^2 bounded away from zero by compactness of the simplex. Thus the same form of local inequality holds with an enlarged universal C_1. This explicitly handles nodes with many ports even when none of their original vertices has degree above three.

At the root either type has penalty >=2log_2 d-O(1), hence pays twice its child entropy up to a universal constant. Sum the local inequalities: the squared-mass potential telescopes to at most 1, and the entropy chain rule gives H_2(q) as root entropy plus sum of tH over nonroot internals. This proves (13).

Use (6) to pay the nontrivial-node penalty from half of P_ns+b_*/640, retaining the other half of P and b_*/640. Since ln x<=x-1,
\[
 H_2(q)\ge\log_2 L - {L V\over U^2\ln2}. \tag{14}
\]
Combining (5),(6),(11)-(14) with the auxiliary B_s comparison yields
\[
 \begin{split}
 F\ge &\ {2L\over3}+{n\over L}+2\log_2 L
  +\left({1\over4m}-{2L\over U^2\ln2}\right)V\\
 &+{C-L\over240}+{P\over2}+{b_*\over1280}+{R_f\over20}
    -O(1+M/\sqrt n). \tag{15}
 \end{split}
\]
All implicit constants are uniform on sequences with one fixed competitive F<=K sqrt n. Since L=Theta(sqrt n), U~m~n, the variance coefficient is eventually >=1/(8m). By (10), R_f/20 minus a fixed multiple of M/sqrt n is bounded below by a constant: for x>=0 the function (c/20)x^(3/2)-K'x is bounded below. We can therefore drop the nonnegative reserves and infer
\[
 F\ge {2L\over3}+{n\over L}+2\log_2 L-O(1)
 \ge \sqrt{8n/3}+\log_2 n-O(1).
\]
The balanced cubic triangle-capped construction of the preceding manuscript attains the matching upper bound, hence (1). The argument applies to every minimizing sequence because that construction gives a fixed competitive O(sqrt n) bound; noncompetitive sequences cannot minimize.

## 6. Quantitative stability at bounded error

Suppose F<=sqrt(8n/3)+log_2 n+O(1). Since L=Theta(sqrt n), AM-GM and the logarithmic term in (15) already supply sqrt(8n/3)+log_2 n-O(1). The retained reserves and the superlinear lower bound (10) imply M/sqrt n=O(1), C-L=O(1), P=O(1), b_*=O(1), V=O(m). In detail the lower bound (c/20)x^(3/2)-K'x tends to +infinity, forcing x bounded; now the error in (15) is bounded and every nonnegative reserve including R_f/20 is O(1). Thus R_f=O(1). The identity
\[
 2L/3+n/L-\sqrt{8n/3}
 ={2\over3}\frac{(L-\sqrt{3n/2})^2}{L}
\]
forces the stated O(n^(1/4)) leaf-count error. P_d>=(d-2)/24 at d>=4 gives the high-degree bound.

We can improve the selected nonbridge count from O(sqrt n) to O(1). On a chosen terminal cycle, for every nonattachment v in R, all unit sources outside its nonattachment vertices give f_v^x=1/2, and that exterior has stationary mass 1-o(1) uniformly (the total nontrivial edge mass is o(n)). Jensen thus gives f_v>=1/2-o(1). The number of these extra chosen-cycle vertices is O(R_f)=O(1), proving the total chosen length excess. For a nonchosen cycle, T=2sum rho<=b_B<=b_*=O(1); at every degree-two target on it every unit-source deficit is >=1/[2(T+1)] (including source=target, whose f_v^x=1/2). Thus f_v is uniformly bounded below and there are only O(R_f)=O(1) such degree-two vertices. The number of branch incidences on nonchosen cycles is b_*=O(1), so their total vertex count is O(1). This proves M=O(1) and the remaining structural assertions, including the O(1) number of exceptional leaf components. Finally V=O(n) is exactly the squared length variance after the auxiliary transfers.

## 7. Exact checks and status

[Lean scalar proof](../sims/NBCactusLog24.lean), blob ec66612d64f7a732341ecbeb9be9af45ecc13977: 12 named declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound, no sorryAx. Includes the simultaneous reserve split, linear cycle charge, degree penalty, weighted junction transfer, subset parities, packing choice, missing mass and cubic absorption. Electrical, graph, packing geometry, entropy and real asymptotics are analytic.

[Exact diagnostic](../sims/nb_cactus_log24.py), blob e75a9238c9330ff9d6dfd9935abefb8d1589c087: seed 2412; 372 weighted skeletons, 1153 singleton transfer inequalities, 16340 exact cycle-branch-charge cases, and four full directed-arc cactus comparisons (including no bridges, internal cycles with several ports, multi-cycle terminal components, and high-degree branch) PASS. The tests corroborate the proof but are not its logical basis.

Complete author-level all-cactus theorem and bounded-error stability, independent review and external source-priority clearance pending. The unrestricted leading coefficient is A47's later author-level result; the unrestricted logarithmic lower bound is not settled by this manuscript. No new original numbered count.
