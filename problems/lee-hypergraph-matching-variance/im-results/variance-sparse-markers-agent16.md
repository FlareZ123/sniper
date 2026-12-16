# Sparse phase markers: quadratic variance at uniformity six, and at high fixed activity for every uniformity

Agent 16, 2026-12-11. Author-level strengthening of the same Kahn–Kim variance candidate, not an additional original count. Uses the finite rooted-gadget and exact partition-derivative construction of [base proof](unrestricted-variance-counterexample-agent16.md), blob cc0b4cdbc05afb5dec43cdd741ecfd8ae0f1c444, and the certified six-permutation entropy barrier and pure-phase lower bound in [k>=7 proof](variance-counterexample-k7-agent16.md), blob e52daf086d8d72bd2c0fb80cd720305bba0fcec5. New ingredient: sparse phase markers and a finite monotone heat-bath coupling. Independent mathematical reviews pending.

**Theorem.** (i) For every fixed k>=6 and infinitely many arbitrarily large degrees d, there is a constant C_d such that for every sufficiently large m there exists a finite d-regular linear k-graph H on n<=C_d m vertices with Var_1 |M|>=m^2/16. In particular the unweighted unrestricted Kahn–Kim assertion is false already at k=6. (ii) For each fixed k>=3, there exists a fixed positive integer W (depending on k only) for which the same conclusion holds at activity W. (iii) For either case, a polynomial-size exceptional-root seed at the corresponding activity, with vacancy exponent separated by a fixed positive amount from 1/k along arbitrarily large d=1 mod k, would give polynomial-degree counterexamples to Lee Q9.1. We do not construct such a seed.

## 1. Phase barriers on permutation graphs

Let Delta>=3 be fixed, W>=1, and 0<w_-<=W. A graph G is the simple union of Delta bijections from L=[m] to R=[m], after deleting repeated edges. Its independent sets I have D(I)=|I intersect L|-|I intersect R|. Write A={D>0}, B={D<0}, C={D=0}. We use the following two hypotheses on fixed constants b<ell and delta_0>0:

(H1) For independent uniformly random bijections, except with probability polynomial(m)*exp(-c m) for some c>0,

    sum_{I independent, |D(I)|<=delta_0 m} W^|I| <= exp(b m).

(H2) For every bipartite graph with m vertices per side, maximum degree Delta, and weights w_i in [w_-,W], each restricted partition function satisfies

    log Z_A(w), log Z_B(w) >= ell m-o(m),

with a uniform o(m).

At Delta=6,W=1,w_-=99999/100000, the k>=7 proof verifies (H1) with b=.70387 and (H2) with ell=.70396 (the exact rational certificate and entropy tangent bound are unchanged).

For every Delta>=3 there are also constants W an integer and w_-<W satisfying both hypotheses. Indeed the expected number of independent sets of densities x,y is at most (m+1)^Delta exp(m F_Delta(x,y)) on the triangle x,y>=0,x+y<=1, where

    F_Delta(x,y)=H(x)+H(y)+Delta[(1-y)H(x/(1-y))-H(x)].

This follows from the same exact permutation probability as the k>=7 proof. The function is continuous, and F_Delta(1/2,1/2)=(2-Delta)log 2<=-log 2. Hence for sufficiently large fixed integer W, the diagonal maximum of

    F_Delta(x,y)+(x+y-1)log W

is <=-c_0 for some c_0>0: on a neighborhood of (1/2,1/2) use F_Delta<-(log 2)/2, and on the remaining compact part of the diagonal the negative term (2x-1)log W dominates the bounded F_Delta. By compactness the bound is <=-c_0/2 on |x-y|<=delta_0 for some delta_0>0 (shrink delta_0<1/10). Summing over the at most (m+1)^2 size pairs and applying Markov proves (H1) with b=log W-c_0/4. Choose w_- sufficiently close to W that ell=log(1+w_-)>b. Both pure phases contain all nonempty subsets of their own side, giving Z_A,Z_B>=(1+w_-)^m-1. This proves (H2). No high-activity claim at W=1 for Delta<6 is made.

## 2. A path with sparse markers

We first produce a finite graph path from an initial G to its transpose. As in the k>=7 proof, sample two independent arrays of Delta uniform permutations pi_i,sigma_i, and transform pi_i to sigma_i then sigma_i to pi_i^{-1} by fixing images in order using swaps of two images. Each intermediate array consists of independent uniform permutations and the path length is <=2 Delta m. By (H1) and a union bound, every graph on the path has the barrier.

In addition, for any fixed eta in (0,1/10), with probability 1-exp(-Omega_eta(m)) such a random graph has a component containing more than (1-eta)m vertices on each side. Each component is balanced, since each permutation maps its left side bijectively to its right side. If no component exceeds (1-eta)m on a side, some union of components has a side size a in [eta m/2,m/2]: if a component is larger than m/2 take its complement, if any component is in this interval take it, otherwise greedily collect components smaller than eta m/2 until reaching eta m/2. For prescribed sets of size a on each side, all permutations map one to the other with probability binom(m,a)^(-Delta). Summing over the pairs gives

    sum_{eta m/2<=a<=m/2} binom(m,a)^(2-Delta)=exp(-Omega_eta(m)),

using Delta>=3 and the elementary entropy lower bound. Thus the large-component property also holds along the whole path with positive probability. Fix a path satisfying both.

Take epsilon>0 so small that 2 epsilon<delta_0/2 and

    b+2 epsilon log(1+W)<ell.

Put delta=delta_0/2; choose eta<delta/100 above. Independently mark each index i in [m] with probability epsilon/2; a marked index marks BOTH L_i and R_i. With probability tending to one exponentially, the number of marked vertices is <=2 epsilon m. There is a fixed integer R such that in every graph on the fixed path all but delta m/10 vertices have a marked vertex within distance R. To see this, a ball of radius R in the large component, for m large, contains >=R+1 vertices and hence >=(R+1)/2 distinct indices. The probability of no marked index in that ball is at most (1-epsilon/2)^((R+1)/2). Choose R large enough that the expected number of uncovered vertices (including all outside the large component) is <delta m/20; this follows by eta<delta/100 and the displayed probability. Changing one index bit changes this uncovered count by at most 2 B_R, where B_R=1+Delta+...+Delta^R bounds any ball size. The bounded-difference inequality therefore gives exp(-Omega(m)) probability of exceeding delta m/10, uniformly over path graphs, since R is a fixed constant. A union bound over the path and the mark-count event proves existence of a single paired mark set with both properties. Fix it.

At each path graph G, choose for each marked vertex its incident edge to the smallest-index neighbor, and delete the union J of these edges. Every vertex has a neighbor because the graph contains a permutation. Let G'=G-J, and K be the set of endpoints of J (the marker set). Then |J|<=2 epsilon m; every marker has degree <=Delta-1 in G'. The graph and marker operations commute with transpose, since the mark set is paired and the choice rule is the same on both sides. Every vertex formerly within R of a marked vertex is now within R of K in G': follow a shortest path in G until the first marker; no deleted edge can be traversed before reaching its endpoint in K. Thus all but delta m/10 vertices are within distance R of K in G'.

Every independent set of G' with |D|<=delta m becomes independent in G by deleting its occupied right endpoints of J, at most |J| vertices. The resulting imbalance has absolute value <=delta_0 m. Summing over preimages gives

    sum_{I independent in G', |D(I)|<=delta m} W^|I|
      <= (1+W)^|J| exp(b m)
      <= exp(b' m),  b'=b+2 epsilon log(1+W)<ell.

For all weights in [w_-,W], (H2) still holds on G' by its maximum degree. Consequently the balanced region |D|<=delta m has probability <=exp(-c_1 m), uniformly under either strict phase and under the unrestricted law, for some c_1>0 and all sufficiently large m.

The resulting path of marked graphs changes only a bounded number of edges and markers per step: a permutation image swap changes at most four original edges (symmetric difference); only their endpoints can change their selected deletion edge, so at most a constant number of deletion edges, marker memberships and final degrees change. A universal bound of 100 affected vertices and 100 changed edges suffices. The path endpoints are exact transposes with their transported markers. Neither regularity nor connectivity of G' is assumed.

## 3. Marker polarization lemma

Fix any one of these marked graphs (G',K), with ANY weights in [w_-,W]. Let mu be its hard-core probability on independent sets. Represent a configuration by spins sigma_v=1_{v in I} on L and sigma_v=1_{v notin I} on R. For each graph edge uv with u in L,v in R, the allowed constraint is sigma_u<=sigma_v; hence allowed spin configurations form a sublattice of the Boolean lattice. Their weights are positive products of one-coordinate factors. Including zero weights on forbidden configurations, the FKG lattice condition holds (for two allowed configurations, weights of meet and join have product exactly equal to the original product; for a forbidden factor the inequality is automatic). The finite FKG inequality implies positive association for increasing functions. The event A is increasing and B decreasing, since D=sum_v sigma_v-m. Thus the conditional laws mu_A and mu_B stochastically dominate in the order mu_A >= mu >= mu_B (apply FKG to an increasing function and each event indicator or its complement). There is a coupling of mu_A and mu_B with sigma^A>=sigma^B coordinatewise. For completeness, the finite monotone coupling criterion follows by a bipartite flow from the support of mu_B to that of mu_A along order-comparable pairs x<=y, with masses as capacities. For any subset S of the first support its mass is <=mu_B(up S)<=mu_A(up S); the max-flow/min-cut condition gives the desired coupling.

Put

    D_v=E_A sigma_v-E_B sigma_v >=0.

The strict phase barrier implies sum_v D_v=E_A D-E_B D>=delta m for all sufficiently large m. Indeed except with exponentially small conditional probability, A has D>delta m and B has D<-delta m; elsewhere the signs remain correct. We prove that a fixed positive fraction (possibly extremely small) of this discrepancy is seen at K.

For any edge uv of G', let K_v denote the ordinary one-site heat-bath kernel at v for mu. It updates v to its conditional law given the other spins. It is monotone: on L, the probability of spin 1 is w_v/(1+w_v) if all R neighbors have spin 1, otherwise zero; on R, the probability of spin 1 is 1 if any L neighbor has spin 1, otherwise 1/(1+w_v). A common uniform random variable preserves the coordinatewise coupling.

For any fixed vertex z, the total variation distance between mu_A K_z and mu_A equals the mu_A mass flowing out of A in that update. Indeed for any state x in A, stationarity of mu gives (mu_A K_z)(x)<=mu_A(x); outside A the latter mass is zero. Since one update changes D by at most one, the outward mass is <=mu_A(|D|<=1)<=exp(-c_1 m). The same holds for B. By telescoping and contraction of total variation under Markov kernels, either conditional law is within t exp(-c_1 m) of itself after any prescribed sequence of t one-site updates. No stationarity of the conditioned laws is assumed.

Start the monotone coupling and condition on the event that the spins at u disagree, which has probability D_u. Do not update u. Update each of the other neighbors of v once, with common randomness, and demand that each becomes unoccupied in both configurations. Vacancy is always possible and has conditional probability >=1/(1+W); a common uniform variable can make both vacant with at least this probability, whether the neighbor is on L or on R. These updates preserve order and leave the disagreement at u unchanged. Then update v itself. In the chain with u occupied, v is forced vacant; in the other, all its neighbors are vacant, so it occupies with probability >=w_-/(1+w_-). Consequently the final coupled spins at v disagree with probability at least

    c_2 D_u,   c_2=(1+W)^(-(Delta-1)) w_-/(1+w_-)>0.

The marginals are each within Delta exp(-c_1 m) of their original conditional laws, by the preceding estimate, and the order is preserved even off the demanded event. Hence

    D_v >= c_2 D_u-2 Delta exp(-c_1 m).

Iterating along a path of length <=R gives, for its endpoints u,z,

    D_z >= c_2^R D_u-2 Delta R exp(-c_1 m).

Assign every vertex within distance R of K to a nearest marker. At most B_R vertices are assigned to a given marker, since they belong to its ball. At most delta m/10 vertices are unassigned, and each D_v<=1. Summing the inequality above yields

    B_R sum_{z in K} D_z
       >= c_2^R (delta m-delta m/10) - 4 Delta R m exp(-c_1 m).

In particular for all large m,

    sum_{z in K} D_z >= gamma m,  gamma=c_2^R delta/(2 B_R)>0.  (3.1)

This holds uniformly over all marked path graphs and all their weights in [w_-,W]. This is why the sparse deletion of edges does not lose the phase signal. No quantitative mixing assumption about the hard-core chain was used.

## 4. Rooted gadgets at integer activity W

Fix k>=3, r=k-1. For arbitrarily large degrees d=1+kP, P prime not dividing Wk, the d-extendable seed of the base proof and its star recursion at lambda=W yield high and low gadgets with

    h=1-O(d^(1-r)), rho_h=O(d^(1-r)),
    l~1/(Wd), rho_l=-1+o(1),

where rho is d log q(e^theta)/dtheta at theta=log W. Here are the details of the activity extension. The seed vacancy at W is rational; the fixed point alpha solves alpha+W(d-1)alpha^k=1. A rational root must be 1/b, with WkP=b^(k-1)(b-1). Since P divides the left side only once and k-1>=2, b^(k-1) is coprime to P and divides Wk; thus b is bounded independently of P, a contradiction for all sufficiently large P. The recursion f(q)=1/[1+W(d-1)q^r] has derivative at alpha equal to -r(1-alpha), eventually of magnitude >1. Iteration of f^2 from a nonfixed seed converges to a distinct two-cycle (the monotonicity and repulsion proof is identical to the base proof). If its endpoints are l_*,h_*, l_*<alpha<h_*, the equalities h_*=f(l_*),l_*=f(h_*) imply l_*^(r-1)(1-l_*)=h_*^(r-1)(1-h_*). The function x^(r-1)(1-x) increases up to (r-1)/r and decreases thereafter, so h_*>(r-1)/r. Then l_*=O(1/d) and h_*=1-O(d^(1-r)), and l_*~1/(Wd). The exact derivative recursion rho_new=-(1-q_new)(1+r rho_old) has two-step contraction O(d^(1-r)) on the high branch once the vacancy orbit is sufficiently near the cycle; taking further finite iterations for each d damps the derivative to the stated order. All constructions are finite, with no bound on size in d in this unconditional step.

For a polynomial-size exceptional d-extendable seed q=d^(-a+o(1)), with a separated from 1/k by a fixed positive constant, the exponent iteration a->max(0,1-r a) and high-branch derivative damping work at any fixed positive W exactly as at activity one (fixed W does not change exponents). The exponent gap expands by factor r until a becomes 0 or 1, in a bounded number of iterations; the original finite size bounds the derivative by size/k, and O(1) further contractions yield the controlled slopes. Therefore the same high/low gadgets have size bounded by a fixed polynomial in d in the exceptional-seed case. The finite degree repair of the base proof also works at W because deleting or adding a single edge changes the relevant partition function by factors between 1 and 1+W.

For an unregularized template choose T_0 to be the two-edge rooted star, put q=1/(1+2W), and let T_{t+1} use 2(1+2W)^r edges at its new root with r copies of T_t per edge. At W the vacancy is exactly q for every t, and

    rho_0=-(1-q),
    rho_{t+1}=-(1-q)(1+r rho_t),
    rho_t-rho_*=[-r(1-q)]^t(rho_0-rho_*),
    rho_* = -(1-q)/(1+r(1-q)).

Since r(1-q)>1 for W>=1,k>=3, the slopes tend to minus infinity along even t and plus infinity along odd t, at the same fixed vacancy. For the rooted (c-1)-edge star Q_c, the vacancy is q_c=1/[1+W(c-1)] and slope -1+q_c.

As before, pad any fixed template at each nonroot vertex of template degree a with d-a ordinary star edges, and at its root with d-1-a, using low children. This makes the template d-extendable, and its rooted vacancy and slope converge to their unpadded values at W: the extra padding root vacancies tend to one and their slopes to zero, so the exact weighted-template partition identity and its derivative give the conclusion. In the polynomial-seed case all these fixed padded templates have polynomial size in d.

## 5. Private marker ports and exact reference-phase crossover

Take Delta<=k. Realize G' as a linear k-uniform skeleton with one hyperedge E_i per graph vertex, a shared port for each graph edge, and private ports to complete each E_i to size k. All markers in K have degree <=Delta-1<=k-1, so each has a distinguished private port. Nonmarkers do not need private ports. Every ordinary port of skeleton degree a=1 or 2 is padded by d-a additional edges using r low children. At a distinguished private port put d-2 such low-child edges and one special edge containing a padded T_t root, a padded Q_c root, and r-2 high-child roots. All copies are disjoint, and the resulting H is exactly d-regular and linear. At activity W, for fixed t,c, the special vacancy and slope of its effective skeleton edge satisfy

    p_priv -> 1/(1+a_c),  a_c=W q q_c,
    w_i=W product_{v in E_i} p_v -> W/(1+a_c),
    s_i=(d/dtheta) log w_i(e^theta)|_{theta=log W}
         -> 1 - [a_c/(1+a_c)] (rho_t+q_c).

This follows from differentiating the special star's exact denominator, using 1+rho_Q=q_c and rho_h=o(1). Ordinary effective edges have w_i->W, s_i->1. In all cases w_i<=W at W.

Choose an integer b>=3 so large that W/(1+a_{b-1})>w_-. For the reference graph weights, use t=0,c=b on every distinguished port. For all sufficiently large d, all weights belong to [w_-,W], uniformly in the graphs and marker patterns. They depend only on a vertex's graph degree and whether it is a marker, and are exactly transported by transpose. Along the marked graph path, reference Z_A and Z_B each change by a factor bounded above and below by a constant: delete the right endpoints of new edges from an old A-independent set, preserving membership in A; each image has total preimage weight at most (1+W)^100 times its weight. Compare the old and new weights, which differ on at most 100 vertices, costing a further factor (W/w_-)^100. Reverse the comparison and do the same for B with left endpoints. At the transpose endpoints the phase ratios are reciprocals. Hence for some marked path graph

    K_0^(-1)<=Z_A^ref/Z_B^ref<=K_0

for a finite constant K_0 independent of m,d. Fix this graph.

## 6. Tuning with sparse markers

Choose a constant M>5/gamma. Use a sufficiently large even t_L at all left markers, and a sufficiently large odd t_R at all right markers. By the divergent constant-vacancy slopes of T_t, choose them so that the limiting special-edge slopes for BOTH c=b-1 and c=b+1 are respectively >M+1 and <-M-1. Choose d sufficiently large that the actual slopes are >=M on left markers and <=-M on right markers, and the absolute slopes of all nonmarkers are <=2. These choices do not depend on m.

As c increases, W/(1+a_c) strictly increases. Thus for sufficiently large d, for either marker type t=t_L,t_R, changing its reference template (0,b) to (t,b+1) increases its actual weight by a factor with logarithm >=a>0, while (t,b-1) decreases it with logarithm <=-a. The constant a can be chosen from half the minimum of the two strict limiting log gaps, independent of d,m and the graph. Every endpoint weight still belongs to [w_-,W].

In pattern P_+, select (t_L,b+1) on left markers and (t_R,b-1) on right markers. To compare with the reference, interpolate each marker weight geometrically from its reference to its P_+ value: log w_z(u)=log w_z^ref+u alpha_z, 0<=u<=1. Nonmarker weights remain fixed. All interpolated weights lie in [w_-,W]. This is only an auxiliary comparison of independent-set partition functions, not a physical weighted hypergraph. Finite differentiation gives

    (d/du) log(Z_A/Z_B)
      = sum_{z in K} alpha_z [E_A 1_{z in I}-E_B 1_{z in I}].

For left markers alpha_z>=a and the expectation difference is D_z>=0; for right markers alpha_z<=-a and the difference is -D_z. By (3.1) the derivative is >=a gamma m for every u. Hence Z_A>Z_B in P_+ for m large. In P_- reverse c=b+1 and b-1 on the two sides, retaining the t_L,t_R choices, and the same comparison gives derivative <=-a gamma m and Z_A<Z_B.

Change marker templates one at a time from P_+ to P_-. Each step changes just one effective weight; it stays in [w_-,W], so each restricted partition function changes by a factor between w_-/W and W/w_-. We may and do choose w_- close enough to W in Section 1 that (W/w_-)^2<2 (true also for W=1 above). At a crossover both phases have ratio in [1/2,2]. The equal-count class C has exponentially small probability uniformly, so both strict phase probabilities are >=1/4 for sufficiently large m. This tuning is at the exact physical activity W.

## 7. Variance and scope

For a fixed tuned H, the skeleton matching corresponds exactly to an independent set I with effective weights w_i(lambda). The partition restricted to a phase P factors as

    Z_H^P(lambda)=B(lambda) Z_P(w(lambda)),
    B(lambda)=product_v Z_padding(v)(lambda),

as in the base proof. Thus the conditional means of total matching size X satisfy

    E[X|A]-E[X|B]
      = sum_i s_i [E_A 1_{i in I}-E_B 1_{i in I}].

Every marker contributes at least M D_i, by the chosen signs, so together they contribute >=M gamma m. Nonmarkers contribute at worst -4m, because |s_i|<=2 and there are at most 2m of them. Consequently E[X|A]-E[X|B]>=m. Total variance gives Var_W X>=m^2/16.

The skeleton has <=2km ports. All padding sizes are bounded by constants depending on d,k,W and fixed choices only, so n<=C_d m. There are also at least 2m skeleton vertices/ports because each port belongs to at most two skeleton edges and there are 2km incidences. Taking m(d) sufficiently large gives Var_W U/[n(Wd)^(-1/k)]->infinity. If the high/low gadgets have polynomial size in d, so does C_d, and choosing m a sufficiently high fixed power of d instead gives d>=n^epsilon' for a fixed epsilon'>0. The phase estimates are uniform for all sufficiently large d and m, because all constants and convergence margins were fixed before choosing d. This proves the conditional polynomial-order implication without claiming its seed.

At W=1, use Delta=6 and any k>=6, with the exact entropy margins of the prior proof. At sufficiently large fixed integer W, use Delta=3 for any k>=3 (or Delta=k). This proves all parts of the theorem.

The only finite numerical estimates needed at W=1 are the already checked rational entropy margins. The new marker lemma uses the finite FKG inequality, elementary max-flow/min-cut, one-site conditional probability and TV contraction. The proof does not assume a mixing time bound, a limiting Gibbs phase, a random-graph phase theorem, or positivity of same-side correlations in a non-bipartite graph. It explicitly transfers phase imbalance to an actual sparse set of available private ports. No independent review or external priority clearance is claimed yet; Q9.1's unconditional polynomial-degree case remains open.
