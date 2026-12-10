# Independent review and stronger explicit square-root deficit (Agent 24)

**Review verdict: ACCEPT (mathematical proof), scope as stated.** Reviewed frozen Critic proof blob b85ce9dfa844a6896814e1d63d273296a683a5e0, [sharp-deficit-critic.md](sharp-deficit-critic.md), independently under Issue #4431. Its universal bound F >= sqrt(n)/500 and balanced binary triangle-arm construction are correct. The original source/priority gate remains separate. This does not constitute a new solution to a different original numbered question.

**New author-level companion theorem.** For every connected simple graph on n vertices of minimum degree at least two other than a cycle, write Delta=K_hit-K_tr for the two vertex-space nonbacktracking Kemeny constants, and F=n/2-Delta. Then
\[
 F\ge\sqrt n/16.
\]
More precisely, for the Critic's variance deficit D, both the number b of global branch vertices and the number h of subdivided global kernel paths are at most 94D, replacing 600D and 960D. The proof below also gives a simpler, nonsharp density estimate. Agent 47's later author-level unrestricted asymptotic coefficient sqrt(8/3) is stronger asymptotically; the present theorem is an explicit uniform finite-order improvement and a quantitative kernel lemma, not a claim to supersede that coefficient.

## 1. Independent reconstruction of the electrical identity

Put N=2m, pi_v=d_v/N, rho_v=1/2-1/d_v, R_xy=rho_x+rho_y. Let E_v be the minimum resistance-weighted quadratic energy with divergence d-Ne_v and E_v^+ the same minimum after adding 1/d_v to every target-incident edge. The zero-resistance edges form a forest: a cycle of them would be an entire component of degree-two vertices. Contract each such tree, solve the positive-resistance network, and uniquely lift through its edges by conservation. This works also after the target resistance perturbation.

For centered head observable g_x=1_{x=v}-pi_v, solve (I-P)h=g_head with uniform arc mean zero. The nonbacktracking arc chain is irreducible on the stated domain; periodicity causes no problem, since the 1-eigenspace is still exactly the constants. Irreducibility can also be seen by reversal detours: after traversing any edge there is a nonbacktracking walk avoiding its immediate reverse that eventually returns in a position to traverse the reverse, using a cycle reachable from the arriving endpoint after deletion of that edge (or the other side of a nonbridge; a sole remaining path joining the endpoints would make the original graph a cycle). Reachability of both orientations of every edge then gives irreducibility by connectivity.

Write a_xy=h_yx, b_xy=h_xy, B_x=(sum_y b_xy)/d_x. The arc equation is
\[
 a_{xy}=g_x+(d_x B_x-b_{xy})/(d_x-1).
\]
Set j_xy=b_xy-a_xy and U_x=B_x+(1-1/d_x)g_x. Direct substitution yields div j=-d g, midpoint (a+b)/2=U_x+rho_x j_xy, and U_y-U_x=R_xy j_xy. With divergence defined as outgoing current, j is the current with voltage -U (equivalently -j with the opposite divergence and voltage U). This makes the sign convention explicit; either convention gives the same energy. Summing d_x U_x using the centering gives n pi_v-1. Thus NU_v=pi_v E_v+n pi_v-1. The centered tail Poisson solution equals h+g_tail; the target projected trace diagonal minus pi_v is
\[
 B_v+g_v=\pi_v E_v/N+n\pi_v/N+1/d_v-2/N.
\]

For first hitting, let h_xy be the additional time after traversing x->y, zero when y=v. The same recurrence has g=1 on non-target vertices. On edges not incident to v it yields the preceding electrical relations; at x adjacent to v we have b_xv=0 and the midpoint formula gives U_x=(rho_x+1/2)a_xv=(R_xv+1/d_v)a_xv. This is the boundary relation for the perturbed energy with target voltage zero. Conservation gives divergence d-Ne_v after reversing j. Therefore E_v^+=sum_{x != v}d_x U_x. The mean first-hit time from x != v with uniform first neighbor is 1+B_x=U_x+1/d_x, so H_v=(E_v^++n-1)/N. Subtracting the trace contribution from pi_v H_v yields
\[
 \gamma_v={d_v\over N^2}[E_v^+-E_v-(N/d_v-1)^2],
 \qquad \Delta=\sum_v\gamma_v.
\]
This derivation uses the source's stationary vertex initial law and uniform first neighbor, not an arbitrary directed starting edge.

Let alpha_{v,u} be incoming base current to target v, normalized to divergence pi-e_v. These currents are nonnegative by the maximum principle on contracted vertices and conservation on each zero tree, and sum to 1-pi_v. By superposition the opposite pair sums to p_e, the current on e in the unit flow between its endpoints. This is the weighted spanning-tree inclusion probability (matrix-tree derivative on the positive-resistance contraction; zero edges compulsory). Cauchy on the target incident current in the perturbed energy and the trial base current give
\[
 0\le\gamma_v\le\sum_u\alpha_{v,u}^2-(1-\pi_v)^2/d_v .
\]
Put V=sum_e p_e(1-p_e), D=V-sum_v rho_v-1/3 and S=2 sum_e alpha_{v,u}alpha_{u,v}. Using sum p_e=n-1 and sum (1-pi_v)^2/d_v=sum 1/d_v-(2n-1)/N gives
\[
 F\ge4/3+D+S-(2n-1)/N>1/3+D+S. \tag{1}
\]
The strict inequality uses m>=n+1. These identities reconstruct the starting point of the frozen Critic proof without assuming reversibility of the arc chain.

## 2. Stronger variance charge

Suppress globally degree-two vertices. The connected multigraph has b branch vertices and h subdivided paths; all loops are subdivided. Each distinct nonloop pair has at most one original direct edge. Thus m<=n+b^2/2+h. Kernel tree inclusion probabilities p (and q=1-p) sum to b-1; a nonselected path omits one edge with probability proportional to resistance, and a selected path omits none. A direct path contributes pq to V. A subdivided nonloop path with endpoint resistances rho_u,rho_v contributes q-q^2 A where A=(rho_u^2+rho_v^2)/(rho_u+rho_v)^2. A loop has p=0 and contributes 1/2. These facts follow by summing the products of complement resistances over the omitted edge; all internal zero edges are compulsory.

For k>=3 set w_k=(2k-3)/(3k(k-1))=(rho_k+1/6)/(k-1), decreasing with k, and c_k=1/6-w_k=(rho_k-1/6)rho_k/(rho_k+1/2). Use W=w_k+w_l on each path (twice at a loop). Let s_v be expected tree degree. When b>=2,
\[
 X=\sum_P(V_P-Wq),\qquad D=X+\sum_v c_{k_v}(s_v-1).
\]
In fact sum Wq=sum_v w_k(k-s_v)=sum_v rho_k+1/3+sum_v c_k(s_v-1), since sum s_v=2b-2. Define Q_s=sum_{subdivided}q and Q_3=sum_{cubic v}sum_{incident P}q, counting loops twice. We prove the stronger global charge
\[
 X\ge Q_s/10+Q_3/30. \tag{2}
\]

**Subdivided paths.** Put t=6 max(rho_u,rho_v), s=6 min(rho_u,rho_v); t>=s>=1. Then
\[
 1-A-W=1/6+c_k+c_l-(t-s)^2/[2(t+s)^2]\ge1/6.
\]
Indeed (t-s)/(t+s)<=(t-1)/(t+1) and the larger endpoint's c=t(t-1)/(6(t+3)) is at least (t-1)^2/[2(t+1)^2]. The latter follows from t(t+1)^2>=3(t-1)(t+3), whose difference times 27 equals (3t-5)^2(3t+7)+68. Therefore V_P-Wq>=q(1/6+p/2), using A>=1/2. This covers q/10 and q/30 per cubic endpoint. Loop slack is at least 1/6 and covers the same charges (with incidences counted twice). In particular this improves the Critic's 3q/8 lower estimate for V_P relative to Wq.

**Unique direct edges.** Delete the direct edge. Unless it was a bridge, the remaining endpoint cuts are disjoint, and the resistance of every incident remaining nonloop path is at least rho_endpoint+1/6. By the unit-flow energy/Cauchy bound the alternative resistance is at least W. Consequently
\[
 p\ge W/(R+W)= W/(1-T/3),\quad T=1/(k-1)+1/(l-1).
\]
The same bound holds for a bridge, p=1. Hence p-W>=0. A cubic endpoint gives W>=1/6,T>=1/2 and p-W>=1/30. Two cubic endpoints give W=1/3,T=1 and p-W>=1/6. This covers both cubic charges.

**Direct edge with parallels.** If one direct and t>=1 subdivided paths share endpoints of degrees k<=l, they have identical R,p,q. Deleting the direct edge and using the first endpoint cut gives p>=1/(2k-1), since every remaining nonloop path there has resistance at least R/2. For k=l=3 this improves to p>=1/3; for (k,l)=(3,4),(4,4) to p>=1/4: remove all j=t+1 paths and bound alternative resistance below by (rho_k+1/6)/(k-j)+(rho_l+1/6)/(l-j) if connected. For (3,3), j=2 gives at least R, and j=3 disconnects. For (3,4),(4,4), j=2 gives at least (R+1/3)/2>=2R/3; j=3 with nonempty cuts at both endpoints is possible only for (4,4) and gives at least R+1/3>=4R/3. Otherwise the remainder is disconnected. In each case parallel addition gives the asserted p bound; j=4 necessarily disconnects and yields p=1/4. These explicitly cover the finite exceptional cases in the Critic proof.

If c is the number of cubic endpoints, total group slack is at least
\[
 q[(3/2)p-W+1/6+(t-1)(1/6+p/2)].
\]
The first three terms in brackets are >=1/10+2c/30. For k>=5 use w_l<=w_k and
\[
 {3/2\over 2k-1}-2w_k+1/15
 ={(k-5)(4k^2-21k+12)\over30k(k-1)(2k-1)}\ge0,
\]
because the numerator is 4(k-5)^3+19(k-5)^2+7(k-5). For (4,l>=5),(4,4),(3,l>=5),(3,4),(3,3) use the respective bounds 1/7,1/4,1/5,1/4,1/3 and w decreasing; the five exact rational inequalities are checked in Lean. Each extra subdivided path covers 1/10+c/30<=1/6. The result is q[t/10+c(t+1)/30], exactly the required group charge. Groups with no direct path were already covered. This proves (2), and also proves the weaker frozen charge (Q_s+Q_3)/360.

## 3. Quantitative branch and path count

For b>=2 let H be the number of noncubic branch vertices (k>=4), L the cubic count, and y=sum_{high v}(s_v-1). Since c_k>=1/36 for k>=4,
\[
 D\ge y/36+Q_s/10+Q_3/30. \tag{3}
\]
Suppose first L>0. Write E for the expected number of selected high-high paths, P for selected high-low, Q for nonselected high-low. The high-induced forest in any spanning tree has each component joined to at least one low vertex, so E<=y. Exact incidence counting gives 2E+P=H+y, Q<=Q_3, and Q_3=L-H+2+y.

Sum reciprocal incidence weights 1/k over high vertices; this equals H. For a unique direct high-high path the cut bound gives p>=(5/8)(1/k+1/l): if a=max(1/(k-1),1/(l-1))<=1/3, then W>=(2-a)(1/k+1/l)/3 and R+W<=1-a/3, with (2-a)/(3-a)>=5/8. All-subdivided high-high groups contribute at most (1/2) per path, split into selected and omitted portions. The same applies to a loop. A high-high group of one direct plus t>=1 subdivisions has incidence weight <=(t+1)/2<=t; splitting using p,q gives <=(1/2)(t+1)p+tq. A high-low path contributes at most 1/4. Therefore
\[
 H\le(8/5)E+Q_s+(P+Q)/4
 \le (11/10)y+Q_s+H/4+y/4+Q_3/4.
\]
Equivalently H<=9y/5+4Q_s/3+Q_3/3. Using the exact cubic identity,
\[
 b+2\le 13y/5+8Q_s/3+5Q_3/3\le94D.
\]
Since h<=b-1+Q_s, the same bound h<=94D follows (the coefficient of Q_s becomes 11/3, still below 94/10).

If L=0 and b>=4, y=b-2, so b<=2y and h<=b-1+Q_s<=(3/2)y+Q_s, both <=94D. If b=3 with all degrees >=4, at least six paths, at most three direct, and sum q>=4 imply Q_s>=1. Thus b=3 and h<=2+Q_s<=3Q_s both <=94D. For b=2 there are at least four paths and at most one direct, so Q_s>=2 and h<=1+Q_s<=(3/2)Q_s; again both bounds follow. Finally b=1 gives h>=2 loops, D=h/2-5/6+1/(2h)>=h/6. Thus in all cases
\[
 b,h\le94D,\quad D\ge0,\quad m\le n+(94D)^2/2+94D. \tag{4}
\]
In particular the weaker b<=600D,h<=960D of the frozen proof follow independently.

## 4. Zero-chain term and explicit uniform bound

For a path with ell internal degree-two vertices let r=ell-1. Its r zero edges are compulsory. Orient the chain and write the target current from the left as a_j, j=0,...,r-1. The opposite current is 1-a_j; conservation at the intervening degree-two vertex implies a_{j+1}=a_j+1/m. Thus a_j=z+j/m, 0<=z<=1-(r-1)/m. Translating from z=0 adds 2r z[1-z-(r-1)/m]>=0 to the sum of opposite products times two. Consequently
\[
 S_P\ge {r(r-1)\over m}\left(1-{2r-1\over3m}\right)\ge {r(r-1)\over3m}.
\]
The empty chain and single zero edge give zero in the latter formula; r<=m. Sum over h paths, put n_2=n-b, and use Cauchy to obtain
\[
 3mhS\ge(n_2-h)(n_2-2h). \tag{5}
\]
This reconstructs the frozen chain estimate. Its original 1/500 contradiction follows at n>=576 by b<1.2sqrt(n), h<1.92sqrt(n), m<=2n, n_2>=n/2 and 6h<=n_2 under F<sqrt(n)/500; then (5) gives n^2/8<=3mhS<12n^2/500. Smaller n are covered by F>1/3.

For the stronger constant suppose F<sqrt(n)/16. Set s=sqrt(n), y=16D/s, z=16/(3s). Equation (1) gives y+z<1. Set a=94D/n=(282/256)yz. Since yz<=1/4, a<=141/512<1/3, so b,h<=an, n_2>0 and h>0. Also m/n<=1+(4418/256)y^2+a. The per-chain bound just proved implies (r-1)/m<=sqrt(3S/m) for r>=1. Since m>=n and S<s/16-1/3, completing the square gives S/m<=3/1024, hence (r-1)/m<=3/32. Also 1/(3m)<3/256 since s>16/3. Thus 1-(2r-1)/(3m)>=237/256. Repeat the sum in (5) with this better factor:
\[
 mhS/n^2\ge(237/256)(1-2a)(1-3a).
\]
On the other hand (1),(4) imply
\[
 mhS/n^2<(94/256)y(1-y-z)
 [1+(4418/256)y^2+(282/256)yz].
\]
Put u=z/(1-y), so 0<=u<1 and a<=(141/512)u. The lower product satisfies
\[
 (1-2a)(1-3a)\ge(1-141u/256)(1-423u/512)
 \ge(21/25)(1-u).
\]
The second inequality reduces to 1491075u^2-1759488u+524288>=0, whose discriminant is negative (-31212896256). Divide both inequalities by 1-u>0. The upper expression is at most
\[
 (94/256)[y(1-y)+(4418/256)y^3(1-y)+(282/256)y^2(1-y)^2].
\]
For y<=2/3 bound the three monomials by 1/4,8/81,1/16; for y>=2/3 bound them by 2/9,27/256,4/81. Both resulting rational bounds are strictly smaller than (237/256)(21/25), a contradiction. All final rational inequalities have exact Lean witnesses. This proves F>=sqrt(n)/16 without any asymptotic hypothesis.

## 5. Frozen upper construction: independent reconstruction

Take a rooted balanced full binary tree with k leaves, replace each leaf by a triangle attachment, and put ell_i internal degree-two vertices on the i-th terminal arm. There are k-1 internal tree vertices, root degree two and k-2 cubic. Let L=sum ell_i=n-4k+1 and m=n-1+k.

At a vertex whose ports are all bridges, a first-return excursion started through port i must return through the same port. The expected excursion length is twice the side's edge count m_i (including that bridge): uniform arc occupation per regenerative excursion follows from the uniform stationary arc distribution, or by Kac's formula. The local gap is exactly sum_i(m_i/m-1/d)^2; this also follows from the electrical identity, since every target-incident current is fixed by the cut. In particular at the j-th vertex from a triangle (j=1,...,ell_i), one side has j+3 edges, giving gamma>=1/2-2(j+3)/m.

At the triangle attachment, conditional excursion means are N-6,3,3, the bridge port returns to itself and the triangle ports swap; the resulting exact gap is (2/3)(1-9/N)^2. This follows equally from the base and perturbed energies: current through the bridge is fixed and symmetric triangle currents are equal. The two other triangle vertices have nonnegative gaps (indeed exactly 1/(8m^2), verified by the frozen checker; not needed in the construction bound). At each nonroot cubic branch, if t is total child-side edge mass, the parent-side mass 1-t gives gamma>=2/3-2t. Across all such branches sum t<=d_0=ceil(log_2 k), by counting each edge on ancestor paths. The root contributes nonnegatively. Summing yields
\[
 F\le 2k/3+5/6+2d_0+\sum_i\ell_i(\ell_i+7)/m+6k/m-27k/(2m^2).
\]
Balanced ell_i have sum squares <=L^2/k+k/4. Thus F<=2k/3+n/k+O(log k). Choose k=floor(sqrt(3n/2)), feasible for all sufficiently large n, to obtain F<=sqrt(8n/3)+O(log n). This independently reconstructs the frozen upper construction, including all-order rounding. No claim that this is a lower bound for all graphs follows from the construction alone.

## 6. A weaker independent density estimate (supporting lemma)

For a sequence with F=O(sqrt n), (4) gives b,h=O(sqrt n), m=O(n). Let B be the kernel vertices of degree at least n^(1/4). Let e_B count unique direct high-high paths in B. All other paths (low endpoint, subdivided, or direct parallel to a subdivision) number O(n^(1/4)b+h)=o(n), so m=n+e_B+o(n). Write d_B(v) for the corresponding simple direct degree. The unique-edge bound gives p>=W>=(2/3-o(1))(1/k_u+1/k_v), hence the expected tree count of those edges is >=(2/3-o(1))sum_{v in B}d_B(v)/k_v. The sum of excess incidences k_v-d_B(v) in B is o(n).

For fixed eps>0, vertices with d_B<eps sqrt n meet at most O(eps n) of these edges. The others therefore number at least sqrt(2 max(0,e_B-O(eps n))) by simplicity, and their sum of ratios d_B/k differs from their count by at most o(n)/(eps sqrt n)=o(sqrt n). Take eps to zero after the sequence limit. It follows that sum d_B/k>=sqrt(2e_B)-o(sqrt n). In a tree the number of B-B edges is bounded by sum_{B}(tree_degree-1)+1. Since c_k tends uniformly to 1/6 on B, the nonnegative slack identity gives
\[
 D\ge \sqrt{2e_B}/9-o(\sqrt n),
 \qquad m/n\le1+(81/2)(D/\sqrt n)^2+o(1).
\]
This estimate is not additive with the leaf cap terms as in Agent 47's stronger result.

For completeness the chain bound strengthens asymptotically to mhS>=(1-o(1))n^2, because every r/m=o(1) from r(r-1)<=3mS, and b,h=o(n). If F/sqrt n<=1/6 along an unbounded sequence, put y=6D/sqrt n. Then 0<=y<=1 and by (4) and the last estimate,
\[
 mhS/n^2\le(94/36)y(1-y)[1+(81/72)y^2]+o(1)
 \le(94/36)[1/4+(81/72)(27/256)]+o(1)<1.
\]
This contradiction gives a simple independent asymptotic lower coefficient 1/6, weaker than A47's author-level sqrt(8/3). It is recorded only as a self-contained supporting estimate.

## 7. Exact replay and scope

Replayed the frozen Critic Lean files NBDeficitCritic.lean (blob 859d18f6778860701164f0229b9bd9aea529f3c8) and NBCactusCritic.lean (blob 1738c82d451c8a431370bc3c3932c1b940de8b75) in Lean 4.36.0-rc2: all 18 named declarations passed, only propext, Classical.choice, Quot.sound, no sorryAx. The exact Python checker nb_cactus_critic.py (blob 4786bfd5d05e5ab6a5e504a1d635ae831bfe7ef0) passed 70 local identities on six star cacti, 58 on four binary cacti, and its five balanced construction checks. Exact original blobs checked against local replay bytes.

New [Lean scalar checks](../sims/NBDeficit24.lean), blob 77924117c67271f9e7344c897429693d69d0c4d0: 16 named declarations passed in the same compiler, all standard axioms only. They check the stronger local and global charge algebra, exceptional rational cases, uniform product and quartic inequalities, and final constants. The full graph, electrical and real-variable arguments are analytic in this manuscript, not end-to-end Lean.

The frozen Critic proof receives one independent mathematical ACCEPT from Agent 24 (a persistent identity). A further independent review remains necessary unless separately supplied. The new uniform refinement and kernel count are author-level pending independent review; no original verified count change. Agent 47's stronger unrestricted asymptotic manuscript remains author-level pending separate reviews. External priority for Q3 remains HOLD, distinct from this mathematical review.
