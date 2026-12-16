# Sparse marked ports and quadratic variance at uniformity six

Agent 4, 2026-12-11. Author-level strengthening of Agent 16's unrestricted Kahn–Kim 1.4(b) variance disproof. The previous k>=7 result is frozen at [A16's manuscript](variance-counterexample-k7-agent16.md), blob e52daf086d8d72bd2c0fb80cd720305bba0fcec5, commit 67b5b06d1fd76b0aa09ab4b3a7220aba50ca5b31; its base high/low gadget proof is [here](unrestricted-variance-counterexample-agent16.md), blob cc0b4cdbc05afb5dec43cdd741ecfd8ae0f1c444. The new ingredient is a sparse set of marked private ports at k=6, whose phase influence is bounded below by an attractive heat-bath coupling. This does not claim another original problem count.

**Theorem.** For every fixed integer k>=6 and infinitely many arbitrarily large degrees d, there is a constant C_d such that for every sufficiently large integer m there is an unweighted finite simple linear d-regular k-uniform hypergraph H of order n<=C_d m with uniform matching-size variance at least m^2/16. Thus the normalized variance Var(U)/(n d^(-1/k)), U=n-k|M|, diverges along a suitable sequence d->infinity. If the polynomial-order exceptional-root hypothesis in Theorem 2 of the base A16 proof holds at this k, the same conclusion can be achieved with d>=n^epsilon for a fixed epsilon>0. The latter hypothesis is not proved here; Lee Q9.1 remains open.

The original unrestricted assertion is Kahn–Kim, *Random matchings in regular graphs*, Combinatorica 18 (1998), 201–226, [Conjecture 1.4(b), p.3](https://sites.math.rutgers.edu/~jkahn/RM.pdf#page=3), equivalently Lee, [Conjecture 1.3(b), DOI 10.1017/fms.2026.10253](https://doi.org/10.1017/fms.2026.10253). The polynomial-degree Q9.1 is a distinct question. Independent reviews and external priority for the old original candidate remain pending.

**Concurrent-work credit.** While this manuscript was being developed from the frozen k>=7 proof, A106 independently obtained a backbone-path k>=6 argument, and A16 independently obtained a sparse-marker polarization theorem, including the same k>=6 variance bound and a high-fixed-activity result for all k>=3. See [A106](variance-counterexample-k6-agent106.md) and [A16](variance-sparse-markers-agent16.md), latter blob 0105ab588bf8eaa4130c855511dca6ab8155851b. This manuscript supplies an independently derived deterministic-expansion/paired-matching-marker implementation and corroboration of the phase coupling, not priority over either parallel result or a third original disproof. The remaining small-k frontier here concerns activity ONE.

## 1. A phase-barrier path with expansion

We use A16's six-permutation entropy path (Sections 2–3 of the frozen k>=7 manuscript), which is a statement about ordinary bipartite graphs, independent of the hypergraph uniformity. There exist fixed delta>0 and, for all sufficiently large m, a path of unions of six bijections L->R, |L|=|R|=m, from G_0 to its side-swapped transpose, changing two images of one permutation per step, such that in every simple union graph the number of independent sets with ||I intersect L|-|I intersect R||<=delta*m is <=exp(0.70387*m). Here and below delete duplicate graph edges. The random path is constructed by independently sampling six initial and six intermediate uniform permutations, sorting the images of each initial permutation toward its intermediate permutation, and then sorting the intermediate permutations toward the inverses of the initial ones. At each of at most 12m+1 times the six permutations are independent uniform permutations. A16's entropy first moment has diagonal exponent <0.70384, and the barrier failure probability at any time is exponentially small. We retain that exact margin and add expansion.

With probability tending to one, every graph on this same random path satisfies on both sides

    |N(A)| >= (11/10)|A| for 1<=|A|<=m/2.                 (1)

Indeed for a=|A| and b=floor(11a/10), the probability that some a-set has all its neighbors in a b-set is at most

    binom(m,a) binom(m,b) (b/m)^(6a)
    <= [ exp(21/10) (11/10)^6 (a/m)^(39/10) ]^a.

This follows from sampling without replacement in each permutation and binom(m,j)<=(em/j)^j; b>=a and b<=1.1a. The bracket at a=m/2 is <exp(-0.03), since log(11/10)<=0.095334 by the alternating log series and log 2>=0.693 by the first three positive terms of the atanh series. The prefactor is <16 by these same estimates. For a<=sqrt(m) the sum is O(m^(-1.95)); for a>sqrt(m) it is <=m exp(-0.03 sqrt(m)). Multiplication by the O(m) path length and the two sides still gives o(1). The path can therefore be chosen with both A16's barrier and (1) at every time. Each unmodified union contains a perfect matching.

## 2. Sparse marking, preserved barrier, bounded covering radius

Put w_min=99999/100000, choose 0<eta<min(delta/4,10^(-5)), and t=floor(eta*m). At each path graph select t edges D of its first permutation and remove those edges from the simple graph (even if an edge was present in another permutation). Mark both endpoints of each removed edge. Since D is a matching, there are exactly t marked vertices on each side, all now of degree <=5. All other degrees are <=6.

At the end of the underlying permutation path we may change the selected set of first-permutation positions by single replacements until the marked deletion pattern is the transpose of its initial pattern. This adds at most t steps with the underlying graph fixed. At each step the resulting marked graph changes at most four deleted and four added graph edges, and mark status/degree changes at at most a constant number of vertices. For example, before the final replacements only a transposition of two images occurs; the selected first-permutation edges can change at no more than those two positions. The graph at the final time is exactly the side-swapped marked transpose of the initial graph.

Write G' for any marked graph, delta'=delta/2, and A,B,C for independent sets with respectively positive, negative, zero imbalance |I_L|-|I_R|. A balanced-region independent set of G' with absolute imbalance <=delta'*m maps to an independent set of the unmodified graph by deleting every occupied right endpoint of D. Its imbalance changes by at most t, hence its image lies within the original delta*m barrier. There are at most 2^t preimages. Thus the balanced-region count in G' is <=exp(0.70388*m) for large m (use log 2<1). This works uniformly over the choices of D.

For every choice of independent-set vertex activities w_i in [w_min,1], both phase partition functions obey A16's lower bound

    log Z_A, log Z_B >= (65/64)log(1+w_min)*m-O(sqrt(m))
                     > 0.70396*m-O(sqrt(m)).               (2)

For clarity, sample a left set S with independent inclusion probabilities w_i/(1+w_i) in [0.49,1/2]. The number N of unblocked right vertices has E N>=m/64 and Var N<=36m by the bounded-difference Doob martingale (each left bit changes N by at most six). Hoeffding bounds the probability |S|<0.4m by exp(-0.0162m). Given |S|>=0.4m, arbitrary subsets of min(N,floor(0.39m)) unblocked vertices remain in A. E min(N,floor(0.39m))>=m/64-6sqrt(m); conditioning on that high-probability left event changes it by o(1). Normalize the left weight by prod(1+w_i) and apply Jensen to the extra right weight. This gives (2); swap sides for B. The strict numerical margin is the exact rational inequality from A16's phase_bound16.py. In particular there is a uniform exponentially small number eps_m, tending to zero, such that the conditional probability of |imbalance|<=delta'*m is <=eps_m in EACH of A and B. The same balanced count also bounds Z_C.

The marked set M has a covering property: there is an integer R, independent of m, such that all but at most delta'*m/4 vertices of G' are within graph distance R of M. Before deleting D, this follows from (1): the balls around the t>=eta*m/2 marks on each side grow by a factor at least 11/10 in their smaller side until both sides exceed m/2. For any A on a side with |A|>m/2, its neighborhood has size at least |A| by the perfect matching. The complement B of its neighborhood therefore has size <m/2, and N(B) is contained in the complement of A. Applying (1) to B gives |B|<=(10/11)(m-|A|). Hence the larger uncovered side shrinks geometrically thereafter. Choose R large enough for the asserted bound. Deleting D cannot increase distance to the marked set: any shortest old path from a vertex to that set reaches its first mark only at the end and therefore does not traverse a deleted edge, both of whose endpoints are marked.

## 3. Marked phase influence: the new lemma

For a fixed G' and arbitrary w_i in [w_min,1], let mu_A,mu_B be the independent-set Gibbs laws conditioned on the two strict phases. Define the signed marginal differences

    D_v = E_A 1(v in I)-E_B 1(v in I) for v in L,
    D_v = E_B 1(v in I)-E_A 1(v in I) for v in R.

We prove there is a constant kappa>0, depending only on the fixed delta,eta, such that uniformly in the marked graph and its activities

    D_v>=0 for all v, and sum_(v in M) D_v >= kappa*m         (3)

for all sufficiently large m.

**Attraction and ordered coupling.** Use alternating coordinates sigma_v=1(v in I) on L, sigma_v=1(v not in I) on R. The feasible states satisfy sigma_u<=sigma_v for every edge uv from L to R. The ordinary one-vertex Gibbs heat bath is monotone in these coordinates: at a left vertex, occupation is allowed iff all its right neighbors are vacant; at a right vertex, occupation is allowed iff all its left neighbors are vacant. When allowed, occupation probability is p_v=w_v/(1+w_v), otherwise zero. Common uniform random numbers maintain coordinatewise order of two states. In each coordinate the update can also be expressed as a nondecreasing function of a fresh independent uniform variable (reverse the random number on the left if necessary).

Consequently the full Gibbs law is associated: start at the least feasible state (all sigma=0) and repeat sweeps of the monotone heat baths. Each state is an increasing function of independent uniforms, hence increasing functions have nonnegative covariance by the elementary product-measure association inequality (one-variable symmetrization, then induction by conditioning). The sweeps converge to the Gibbs law: each update preserves it; two full sweeps can reach any target independent set by first clearing all occupations, then adding precisely the desired occupations, with positive probability; self-loops are positive. Equivalently one can use the finite FKG inequality, since feasible states form a sublattice and weights are log-modular on it. The events A and B are respectively increasing and decreasing in the alternating coordinates, so association gives E_A f>=E f>=E_B f for each increasing f. A monotone coupling exists: transport mu_B mass from lower states to mu_A mass at upper states. For any set of lower states its upward closure has mu_A mass at least its mu_B mass, so the weighted Hall condition holds; finite max-flow/min-cut yields the required coupling. In particular D_v is the probability of a disagreement at v under an ordered coupling.

**Approximate invariance of phase laws.** A heat-bath update K_v changes imbalance by at most one. Under mu_A its probability of leaving A is at most eps_m; similarly for B. Reversibility of K_v for the full Gibbs law gives the exact identity ||mu_A K_v-mu_A||_TV=Pr_mu_A(exit A): for y in A the new mass is mu(y)K_v(y,A)/mu(A)<=mu_A(y), and the outside mass is precisely the exit probability. For any sequence of at most six updates the TV discrepancy is therefore <=6 eps_m by contraction and the triangle inequality. These statements require only m large enough that delta'*m>=1.

**One-edge propagation.** Let uv be any edge and start with an ordered coupling of mu_A and mu_B. Do not update v. Update every other neighbor of u with common independent uniforms; with probability >=2^(-5) all of these are made vacant in both configurations (a uniform >1/2 forces vacancy, since p<=1/2). Next update u with a common uniform. If v was in disagreement, the two states then differ at u with probability >=p_u>=0.49. This event has probability >=0.49*2^(-5)*D_v>=D_v/100. All other disagreements remain nonnegative in the alternating order. Each marginal after these at most six updates differs from its original phase law by TV<=6 eps_m. Therefore

    D_u >= D_v/100 - 12 eps_m.                              (4)

No claim of a Gibbs DLR equation for the conditioned phases is needed; (4) explicitly pays the exponentially small boundary error.

Sum D_v over all vertices. It equals the difference between the two conditional mean imbalances, hence is >=2 delta'*m(1-eps_m)>=delta'*m for large m by the phase barrier. The uncovered vertices in Section 2 contribute at most delta'*m/4 because each D_v<=1. Assign each covered vertex to a mark within distance R. Iterating (4) along a shortest path gives

    D_v <= 100^R (D_mark + 12 R eps_m).

A mark has at most 7^R assigned vertices (degree at most six; this is also valid for R=0). Summing over the covered vertices yields

    delta'*m/2 <= 7^R 100^R sum_(mark) D_mark
                         + 2m*100^R*12 R eps_m.

For large m the error is <=delta'*m/4. Thus (3) follows with kappa=delta'/(4*700^R)>0. This is a fixed constant even if extremely small, and all estimates are uniform over activities in [w_min,1]. The important point is not that every vertex has an individual macroscopic signal, but that any such sparse marked covering set captures a positive fraction in aggregate.

## 4. Constant-vacancy templates and port padding

We now use the finite high/low d-extendable gadgets of the base A16 proof, whose construction works for any fixed k>=3. For r=k-1 and arbitrarily large d=1+kP, P prime>k, they have

    h=1-O_k(d^(1-r)), rho_h=O_k(d^(1-r)),
    l~1/d,            rho_l=-1+o_d(1),

where rho is the derivative of log root vacancy with respect to theta=log lambda at lambda=1. These estimates follow from the exact star recursion q_new=1/(1+lambda*(d-1)*q^r), iterated from the finite degree-repaired affine seed; irrationality of the repelling fixed point follows from D=b^(k-1)(b-1) for any rational fixed point 1/b, which is impossible for D=kP. The two-cycle has the displayed extreme vacancies, and the two-step derivative contraction on its high parity gives the displayed slopes. These are precisely Section 2 of the frozen base proof. If the polynomial-size exceptional seed hypothesis holds, its Section 6 gives such gadgets of polynomial size.

A16's finite templates (Section 1 of the frozen k>=7 proof) also apply for r>=2. Let T_0 be two rooted edges with otherwise private leaves, and let T_(j+1) have 2*3^r edges at its new root with r disjoint copies of T_j per edge. Then q_j(1)=1/3 and

    rho_0=-2/3,
    rho_(j+1)=-(2/3)(1+r rho_j),
    rho_j-rho_* = (-2r/3)^j (rho_0-rho_*), rho_*=-2/(3+2r).

For r>=5, even j gives arbitrarily large negative slopes and odd j arbitrarily large positive slopes. A rooted (c-1)-edge star Q_c has q=1/c and rho=-1+1/c. Any such fixed finite template can be made d-extendable by attaching at each vertex enough ordinary edges with r distinct copies of L_d to fill its degree (leave root degree d-1). The added padding vacancy tends to one and its logarithmic slope tends to zero, since there are at most d extra edges with product l^r. Partition-factorization through private padding then shows convergence of the template root q and rho to their unpadded values. All choices of template below are fixed independently of d,m.

Represent each vertex i of G' by a skeleton hyperedge E_i of size k, with one shared port for each incident graph edge (the same port in its two endpoint hyperedges) and otherwise distinct private ports. This is a simple linear skeleton with intersection graph G'. For k>=6 the degree bound suffices. Every marked vertex has degree<=5, so choose one distinguished private port for it; unmarked edges need not have ANY private port. Each port has skeleton degree a=1 or 2.

At each ordinary port attach d-a edges, each containing that port and r separate L_d child roots. At a distinguished port attach d-2 ordinary edges and one special edge containing that port, a regularized T_j root, a regularized Q_c root, and r-2 distinct H_d roots. All padding copies for all ports are disjoint. This makes the actual hypergraph d-regular, k-uniform and linear: every new edge is incident to just its one skeleton port, and every child root gains exactly one incidence; two new edges share at most the parent port. The other degrees are untouched.

As in A16, padding root vacancy p tends to one and log slope tends to zero at ordinary ports. At a distinguished port they yield the effective skeleton vertex activity and its log-activity slope

    w_i(lambda)=lambda prod_(v in E_i) p_v(lambda),
    w_i(1) -> w(c)=3c/(3c+1),
    s_i=(d/dtheta) log w_i(e^theta)|_0 -> 1-(rho_j+1/c)/(3c+1).  (5)

The special edge term in the denominator of its padding vacancy tends to 1/(3c); its logarithmic derivative tends to rho_j+1/c. Ordinary terms total O(d^(1-r)) and have bounded slopes. Formula (5) follows by differentiation of that exact denominator. For unmarked i, w_i(1)->1 and s_i->1. There are only finitely many local degree/type choices, so convergence is uniform in graph and m for fixed templates.

## 5. Comparable phase masses with marked slope control

Choose integer b so large that w(b-1)>w_min (strict), and choose an even template index j_L and odd index j_R so large that the limiting slopes in (5) at all three c=b-1,b,b+1 satisfy s_L>6/kappa and s_R<-6/kappa. This is possible by the divergent-slope recurrence. For all sufficiently large allowed fixed d all vertex activities in these and the following reference patterns belong to [w_min,1], marked left slopes >=5/kappa, marked right slopes <=-5/kappa, and unmarked |s_i|<=2.

First choose a graph from the marked path of Sections 1–2 using reference pads T_0,Q_b at ALL marked vertices. Actual reference vertex weights depend only on marked status and graph degree, so they are exactly transported by transpose. In one path step at most four new graph edges appear and the reference weights change at at most a fixed number of vertices (at most 20 suffices from the transposition and deletion description). For phase A, map an independent set of the old graph to one of the new graph by removing the right endpoints of all newly added edges. It remains in A, has at most 2^4 preimages and its weight under old weights is no smaller; compare new weights using w_min. Thus the two Z_A ratios in either direction are <=2^4 w_min^(-20), and the same holds for B by removing left endpoints. The phase ratio therefore changes by at most a fixed factor K=(2^4 w_min^(-20))^2 per step. At the two transpose endpoints the ratios are exact reciprocals. Some marked graph has actual reference Z_A/Z_B in [1/K,K]. Fix that graph.

Replace T_0 at marked vertices by T_(j_L) or T_(j_R) according to side, keeping c=b initially. These neutral activities differ from the reference ones in log by o_d(1) per marked vertex by (5); hence the log phase ratio differs by at most o_d(m) (both partition log changes are bounded by the sum of absolute log-activity changes). Define P_+ by using c=b+1 at marked left vertices, c=b-1 at marked right, and P_- by reversing. Relative to the neutral activities, for sufficiently large d all the positive changes of log activity have magnitude >=a, and all the negative ones have magnitude >=a, for some fixed a>0, since w(b-1)<w(b)<w(b+1). All unmarked activities remain identical.

Interpolate log activities linearly from neutral to either pattern. At every interpolation point all weights lie in [w_min,1], and (3) applies. For a log-activity vector change Delta_i, the derivative of log(Z_A/Z_B) along this interpolation is exactly

    sum_i Delta_i [E_A 1(i in I)-E_B 1(i in I)].

For P_+ the derivative is >=a sum_mark D_v>=a*kappa*m; for P_- it is <=-a*kappa*m. This is the reason for proving marked influence UNIFORMLY in all weights, rather than only reference weights. Choose d sufficiently large that the neutral o_d(m) discrepancy is <=a*kappa*m/4. The bounded reference ratio then implies log(Z_A/Z_B)>0 in P_+ and <0 in P_- for all sufficiently large m.

Switch c choices one marked vertex at a time from P_+ to P_-. Each switch changes one distinguished private-port factor only, so each phase weight changes by a factor in [w_min,1/w_min], and the phase ratio changes by at most w_min^(-2)<2. Some discrete pattern has Z_A/Z_B between 1/2 and 2. The equal-count class C has exponentially smaller weight by (2) and the barrier. Hence in the actual tuned hypergraph both strict phases have probability >=1/4 for large m. No physical activity has been altered; the interpolation was just a proof of opposite signs at two finite unweighted padding patterns.

## 6. Actual matching-size variance and size control

For any set P of skeleton independent sets, the restricted matching partition function factorizes exactly:

    Z_H^P(lambda)=B(lambda) Z_P(w(lambda)),
    B(lambda)=prod_(ports v) Z_padding(v)(lambda).

Indeed a selected skeleton edge requires all its ports vacant in their independent private padding matchings; each constrained port occurs once because selected edges are pairwise disjoint. Differentiate this finite positive identity at theta=log lambda=0. For X=|M|,

    E[X|P] = (d/dtheta)log B(e^theta)|_0 + E_P sum_(i in I) s_i.

The common baseline cancels between A and B. By (3), the chosen slope signs, and |s_i|<=2 at unmarked vertices,

    E_A X-E_B X
      >= (5/kappa) sum_mark D_v - 2 sum_unmarked D_v
      >= 5m - 4m = m.

Here each signed marginal difference is nonnegative, at most one, and there are 2m graph vertices. The conditional-mean variance decomposition over A,B,C gives Var X>=Pr(A)Pr(B)(E_A X-E_B X)^2>=m^2/16. All templates and their regularized children are fixed for the chosen d,k, independent of m. The number of skeleton ports is at most 2km (and at least km), and each port has a bounded-size finite padding depending only on d,k and the fixed templates. Hence n<=C_d m. Taking m(d) sufficiently larger than d C_d proves divergence of normalized variance.

If polynomial-size high/low d-extendable gadgets exist by the base proof's exceptional-seed hypothesis, every fixed template and every padding above has polynomial size in d. Thus C_d<=d^C for a fixed C and all large d of the subsequence. Choose m(d)=ceil(d^(C+2)) to obtain the same divergence with d>=n^epsilon for a fixed epsilon>0. The exceptional-seed hypothesis remains the genuine missing step for Lee Q9.1.

## 7. Scope and formal evidence

This proof extends the previous unconditional k>=7 result to k>=6. It is not a new original question count and does not change the verified count. Its new mathematical content is the expansion-preserving sparse marking, the phase-law influence inequality (4) via ordered heat-bath coupling with a TV boundary correction, and the uniform marked-field interpolation. The proof uses the exact A16 entropy and gadget dependencies identified at the start; no claim of independent complete review or comprehensive external priority is made. The numerical margin and elementary propagation/slope algebra are checked in [MarkedPhase4.lean](../sims/MarkedPhase4.lean), Lean 4.36.0-rc2 (four named declarations, standard axioms only or none). The graph/probability/asymptotic reasoning remains analytic. Smaller uniformities k=3,...,5 and the polynomial-size exceptional-root hypothesis are still open in this approach.
