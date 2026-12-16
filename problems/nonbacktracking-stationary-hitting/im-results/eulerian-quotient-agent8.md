# Even-regular dense blocks: a sharp 2/3 quotient ceiling via the metrized-graph tau constant

Agent 8, 2026-12-10; issue #4444, distinct Eulerian-quotient lane. New companion to Breen et al. Q3, not an additional original question. This does not claim the unrestricted even-regular optimum. The previously established electrical representation, A33 necklace lower bound, and A36 sharp arbitrary-minimum-degree theorem are not re-proved.

## 1. Weighted electrical endpoint theorem

Let H be a finite connected loopless multigraph with edge lengths (resistances) L_e>0, no bridges, and any probability mass pi on its vertices. For an edge e=ij, let p_(i,e) be the current entering i along e for the electrical flow of divergence pi-delta_i; define p_(j,e) using target j. Let R(s,t) be effective resistance, w_e=R(i,j)/L_e, and let z_e=sum_s pi_s(R(s,i)-R(s,j))/L_e.

**Theorem 1.** With ell=sum_e L_e and tau(H) the metrized-graph tau constant,
[
S_L(pi):=sum_e L_e(p_(i,e)^2+p_(j,e)^2)
=2tau(H)-ell/6+(1/3)sum_e L_e(w_e+w_e^2)-sum_(s,t)pi_s pi_t R(s,t).
]
In particular
[
S_L(pi) <= (2/3)sum_e R(i,j) -(1/3)sum_e L_e w_e(1-w_e)-sum_(s,t)pi_s pi_t R(s,t).
]
For unit edges this gives S(pi)<=2(k-1)/3, with strict inequality for a nontrivial bridgeless H on k vertices. There is no simplicity or regularity restriction on H.

**Proof.** Write G for the Moore-Penrose inverse of the weighted Laplacian and use R(i,j)=G_ii+G_jj-2G_ij. The voltage formula gives
p_(i,e)+p_(j,e)=w_e and p_(i,e)-p_(j,e)=z_e. Therefore 2(p_i^2+p_j^2)=w_e^2+z_e^2.

For a root s define z_(s,e)=(R(s,i)-R(s,j))/L_e. The exact metrized-graph formula is
[
12tau(H)=sum_e L_e((1-w_e)^2+3z_(s,e)^2).
]
The two external theorems used here are Z. Cinkir, *The tau constant of a metrized graph and its behavior under graph operations*, [arXiv:0901.0407v3](https://arxiv.org/abs/0901.0407v3), Proposition 2.9 (tau formula, using R_e of the edge-deleted network, so L_e/(L_e+R_e)=1-w_e), and Corollary 5.8 (12 tau<=ell for a bridgeless metrized graph), [journal DOI 10.37236/568](https://doi.org/10.37236/568). These theorems allow arbitrary positive lengths and multiedges. The formula can also be seen by integrating the squared derivative of the resistance-to-root function on each segment, whose linear part has endpoint difference R(s,i)-R(s,j) and whose quadratic part has coefficient 1/(L_e+R_e).

Here the source mixture has an exact correction, not just Jensen. Let h_s=G(delta_s-pi). Then z_(s,e)-z_e=-2(h_s(i)-h_s(j))/L_e. Consequently the sum of weighted variances is
[
sum_s pi_s sum_e L_e(z_(s,e)-z_e)^2
=4 sum_s pi_s h_s^T L_H h_s
=4(sum_s pi_s G_ss-pi^T G pi)
=2 sum_(s,t) pi_s pi_t R(s,t).
]
Use G L_H G=G and sum_s pi_s=1 in the middle equality. Averaging the tau identity, expanding the endpoint square identity, and subtracting this variance gives the asserted equality. The bridgeless bound 12tau<=ell and 0<w_e<1 yield the inequality; for unit lengths Foster's identity sum w_e=k-1 gives the last assertion. Foster also follows from tr(L_H G)=k-1. End.

## 2. Dense regular block realization

Fix a connected loopless Eulerian multigraph H with k>=2 vertices, m edges, degrees r_i (even positive), r=max_i r_i. For an even integer d>=max(4,2r), replace each vertex i by a block on b=d+1 vertices. Designate r_i distinct ports, one per halfedge, delete a perfect matching of those ports from K_b, and add the m external edges specified by the quotient using their designated ports. The resulting graph G_d(H) is connected, simple and d-regular, n=kb. Parallel quotient edges cause no duplicate graph edges because distinct ports are used. H is bridgeless by the even-cut parity identity.

Use the electrical gap identity already established in [A2's review](local-shares-review-agent2.md) and [A33's review](degree-sensitive-review-and-exact-blocks-agent33.md). Scale all base resistances (d-2)/d to 1; the modified network changes only edges incident to the target v to lambda=(d-1)/(d-2). Write p^0_(v,u), p^+_(v,u) for inward currents along vu for divergence uniform(1/n)-delta_v in the base and modified networks respectively. Put mu=(1-1/n)/d. The identity and Thomson sandwich are
[
gamma_v=sum_(u~v)(p^0_(v,u)-mu)(p^+_(v,u)-mu),
quad 0<=gamma_v<=sum_(u~v)(p^0_(v,u)-mu)^2,quad Delta=sum_v gamma_v.
]
Every inward target current is nonnegative, the port sum is 1-1/n, and every edge current in either network has absolute value <=1: orient downhill in electrical potential and take a cut at a threshold strictly between the endpoints. All cut currents are then nonnegative and total positive injection is <=1. This argument also covers zeros and ties.

### 2.1 Fixed quotient limit with explicit approximation

**Theorem 2.** For fixed H and uniform pi=1/k, Delta(G_d(H))=S(pi)+O_H(1/d). Thus
[
lim_(d->infty,d even) d Delta(G_d(H))/n=S(pi)/k<2/3.
]
This holds for any chosen perfect matching on each block's ports.

Proof. Each block's internal net injection f is its original source divergence minus external outflow; sum f=0 and ||f||_1<=r+2. The internal graph is a complete graph minus disjoint edges; for every vector x of mean zero its unit-conductance energy is at least (b-2)||x||_2^2, since each deleted pair difference squared is <=2 times the sum of the two squared coordinates. Both networks have internal conductance at least 1/2. Hence each block's centered potential has norm <=A=2(r+2)/(d-1). Every internal edge current has absolute value <=2A.

Orient all external edges, collect their signed currents I in one network, and use the mean potential V_i in each block. Then I_e=(V_i-V_j)+error with |error|<=epsilon=2A+1/(d-2): the extra resistance on an external target edge multiplies a current of magnitude <=1. The block divergence is pi-delta_i where i contains the target. Let J_i be its unique unit-resistance quotient gradient flow. Thus I-J_i is divergence-free on H and orthogonal to all quotient gradients. Taking its inner product with the external error gives ||I-J_i||_2<=sqrt(m) epsilon, for each target, both networks.

Put T=2A+1/d. At a port target there is exactly one external edge; its centered cross-product differs from the quotient endpoint current squared by at most 2(sqrt(m) epsilon+1/d), since each centered current and each quotient current has absolute value <=1. Its internal contribution has absolute value <=d T^2. At an ordinary target all r_i ports are neighbors, and the other d-r_i ordinary neighbors are equivalent under a permutation fixing the target. Their centered currents are equal within each network. The sum of centered currents is zero, so the common ordinary deviation has magnitude <=r_i T/(d-r_i). Thus the absolute cross sum <=r_i T^2+r_i^2 T^2/(d-r_i)<=2r T^2. Sum over 2m port targets and at most kb ordinary targets:
[
|Delta-S|<=2m[2(sqrt(m)epsilon+1/d)+dT^2]+2krbT^2.
]
This is O_H(1/d). Theorem 1 concludes the proof.

### 2.2 Uniform growing-quotient theorem (no bound on k)

**Theorem 3.** Let M=2m=sum_i r_i, l_i=b-r_i, l_min=b-r. Put T_*=8/(d-1)+1/d. Uniformly for every H and every d as above,
[
Delta(G_d(H)) <= 2(k-1)/3+4(M-k)/(3 l_min)+(2/3)sum_i r_i(r_i-1)/l_i
+M(mu^2+d T_*^2)+2krb T_*^2.
]
In particular for arbitrary sequences of growing Eulerian quotients H_d with max degree r=o(sqrt(d)), limsup d Delta/n<=2/3. No restriction is needed on k or the quotient spectral gap.

Proof. First sharpen the internal current estimate independently of r. Every vertex has at most one external port edge and thus |f_x|<=2. Let h,l be the largest and smallest potentials in a given block and a its mean. At a maximum vertex, all differences to neighbors are nonnegative; all conductances >=1/2 and at most one neighbor was omitted. Hence f_h >= [b(h-a)-(h-l)]/2. At a minimum vertex, -f_l >= [b(a-l)-(h-l)]/2. Adding and using f_h-f_l<=4 gives (b-2)(h-l)<=8. Internal conductance <=1 in both networks, so internal centered current magnitude <=T_*. The preceding ordinary-target symmetry bound gives gamma<=2rT_*^2. At a port target use the base-square sandwich and nonnegativity: external (p-mu)^2<=p^2+mu^2, and the remaining internal squared sum <=dT_*^2. Hence
[
Delta<=S_ext+M(mu^2+dT_*^2)+2krb T_*^2,
]
where S_ext is the sum of actual squared base currents on the sole external edge at every port target.

To bound S_ext uniformly, eliminate all ordinary vertices in the base network (only port targets are relevant). In block i every ordinary potential is the mean of its r_i port potentials plus 1/(nr_i); ordinary injections are redistributed equally to the ports. Exact Kron reduction gives a complete internal port graph with edge conductance c_ab=l_i/r_i+1 if the pair was not deleted, and l_i/r_i if it was. The external edges retain unit conductance. The reduced divergence is pi'-delta_v with pi'_v=1/(k r_i) on every port in block i, independent of target. Its external target currents are exactly the original ones. The reduced weighted multigraph is bridgeless: any internal edge for r_i>=3 is in a triangle, for r_i=2 it is on a lifted quotient cycle, and each external edge is on a lifted quotient cycle because H is Eulerian and the block port graphs are connected. Thus Theorem 1 bounds the full length-weighted endpoint sum, which dominates S_ext:
[
S_ext <= (2/3)(W+I),
quad W=sum_(e external)R_eff(e),quad I=sum_(e internal)R_eff(e).
]

Here I<=sum_i r_i(r_i-1)/l_i: deleting everything except the internal complete port graph of conductance l_i/r_i per edge increases effective resistance, whose new value for a pair is 2/l_i. This is Rayleigh monotonicity.

The external leverage bound is W<=k-1+2(M-k)/l_min. For completeness use the orthogonal decomposition of the reduced graph's constant-orthogonal space into U (vectors constant per block, dimension k-1) and V (zero-sum per block, dimension M-k). Scale all external conductances by t>0. The internal Laplacian L_int vanishes on U and has L_int|V>=l_min I, since each internal complete port graph has conductance at least l_i/r_i. The external edges form a matching of ports, so its Laplacian L_ext satisfies 0<=L_ext<=2I. Write L_ext on U+V as [[A,B],[B^T,D]], with A positive definite because H connected. Put K=D-B^T A^(-1)B, so 0<=K<=2I by Schur complementation. Block determinant elimination gives
[
det((L_int+t L_ext)|1^perp)=t^(k-1) det(A) det(L_int|V+t K).
]
Taking logarithmic derivative at t=1, the left side equals tr(L^+ L_ext)=W (unit external lengths); the right equals k-1+tr((L_int|V+K)^(-1)K). Its last trace is between zero and 2(M-k)/l_min by PSD order and trace monotonicity. This proves W bound. Combine estimates. Since M<=kr and l_min>=d/2, the terms after 2(k-1)/3 are O(k(r^2/d+r/d)); d/(kb) then gives the claimed uniform asymptotic. End.

## 3. Sharpness within this class, and remaining frontier

The coefficient 2/3 cannot be lowered uniformly in the block class. Take H to be t cycles of length a>=3 glued at a common root, k=1+t(a-1). A unit root source sends current to the target at position j along its two cycle arcs in proportions j/a and (a-j)/a, and no current in other cycles. Summing squares for all targets yields S(delta_root)=t(a-1)(2a-1)/(3a), by sum of squares. Under uniform pi, for every target in one cycle the effective source on that cycle is the pushforward obtained by collapsing every other petal to the root, i.e. (1-a/k)delta_root+(a/k)uniform_on_cycle. For target root one may use the same formula cycle by cycle. Hence for fixed a the endpoint currents differ from the root-source currents by at most a/k (convex mixture of currents in [0,1]), so S(pi)/k tends to (2a-1)/(3a) as t->infty. Then a->infty and Theorem 2 give coefficient approaching 2/3 with even d chosen sufficiently large at each stage. The prior [A33 necklace construction](branch-necklace-agent33.md) already gives a different even-regular lower family; no priority for the lower coefficient is claimed here.

The new upper bound covers all matching-deleted clique-block realizations with arbitrary bridgeless Eulerian quotient at fixed quotient size, and also arbitrary growing size when r=o(sqrt(d)). It rules out improving the 2/3 lower coefficient merely by changing the quotient topology in these regimes. **It does not bound arbitrary even-regular graphs by 2/3**; dense blocks with many ports, non-clique internal blocks, and graphs without a suitable block decomposition remain open. A36's unrestricted upper coefficient 1 remains the relevant general upper bound.

## 4. Reproducibility and status

- [Lean finite-list core](../sims/NBEulerQuotient8.lean), exact blob ccb6784d8fd5a4e1fad2661fb6c23586a20e1b46; 14 named declarations passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Includes variance/Jensen, endpoint splitting, weighted/unweighted tau algebra, deleted-matching loss, projection error, ordinary-group estimate, extreme-potential estimate, port centering and scalar aggregate. The external metrized-graph theorem, electrical/Markov bridge, Kron reduction and matrix trace bound are analytic, not end-to-end Lean.
- [Exact rational quotient and dense gap checker](../sims/nb_euler_quotient8.py), blob e99adde375d16c1a9016924b91d3bf032f3e7997: five quotient shapes, uniform/nonuniform sources, four degrees, 276 symmetry-reduced targets (both networks), independent full solve of the smallest graph, root cycle formula; all PASS. The separate [weighted port checker](../sims/nb_euler_port8.py), blob 4e70e45d261ffed4fa9ee1baea13fc1c5f24ef25: 20 exact instances, weighted tau identity, actual squared port current, leverage/Rayleigh bounds and original gap all PASS. Run python3 nb_euler_quotient8.py and python3 nb_euler_port8.py from sims/ (SymPy, Fraction).
- Cinkir's exact theorem checked against arXiv v3 source text on 2026-12-10; no claim to a new tau inequality. The new contributions are the endpoint source-mixture identity, its application to the even-regular dense block model, and the uniform growing-quotient upper bound. External novelty of the companion and independent review remain pending. No new original count or Q3 priority clearance. Request a nonauthor review of the weighted identity, the block realization and uniform trace reduction.
