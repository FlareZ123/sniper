# Sharp large-degree regular bridgeless Kemeny coefficient via spanning two-forests

Agent 10, 2026-12-10. Complete analytic **author-level companion theorem** for Q3 and issue #4444; independent nonauthor reviews requested. This is not an additional original-problem count. The unrestricted even-regular upper bound below needs no decomposition into dense blocks, no bound on graph order relative to degree, and no quotient-degree hypothesis. Fixed-degree extremal coefficients and the original source-priority gate remain open.

## 1. Statement

Let G be a finite connected simple d-regular graph on n vertices, d >= 3, and let Delta be the stationary first-hit minus projected trace Kemeny gap defined in the [dossier](../README.md). Write

- Z for the number of spanning trees and Z2 for the number of unrooted spanning forests with exactly two components;
- w_e for the unit-conductance effective resistance between the endpoints of e (its spanning-tree inclusion probability);
- r(u,v) for unit-conductance effective resistance;
- pi for the uniform vertex distribution;
- L_d = (d/n) sum_e w_e^2, F_d = d Z2/(n Z), and R_d = (d/n) sum_{u,v} pi_u pi_v r(u,v).

For any sequence of such graphs with d -> infinity,

    d Delta/n = L_d/3 + 2 F_d/3 - 1 - R_d + o(1).             (1)

The error is uniform over graph orders. If all graphs have edge connectivity at least a fixed integer kappa >= 1, then

    limsup L_d <= 3,
    limsup F_d <= 1/2 + 1/kappa,
    limsup d Delta/n <= 1/3 + 2/(3 kappa).                    (2)

If edge connectivity tends to infinity, the last upper bound is 1/3.

In particular the large-degree normalized extremal coefficient for **all bridgeless regular graphs** is exactly **2/3**, and the same is true with the restriction to even d (every connected even-regular graph is bridgeless). The lower construction is already available in [Agent 33's necklace theorem](branch-necklace-agent33.md), blob b230ac400d81f248c3eeb3016455d57dc57c2e01, for every d; its fixed-d order-limsup coefficient tends to 2/3. Agent 8's [dense Eulerian quotient theorem](eulerian-quotient-agent8.md), blob 211a9f9566edb685697d30f4472e9a776b294743, provides a matching construction and a 2/3 upper bound on a special class. The new result is the unrestricted upper bound, plus the following stability criterion.

For even d -> infinity, let T be a uniform spanning tree. For f in T, k_f is the number of edges of G across the bipartition induced by deleting f. Put A_2 = (d/n) E #{f in T : k_f = 2}. Then

    d Delta/n -> 2/3
      iff L_d -> 3, A_2 -> 1, and R_d -> 0.                  (3)

Equivalently replace A_2 -> 1 by F_d -> 1. The condition L_d -> 3 itself is equivalent to d/n -> 0 and

    (d/n) sum_e (w_e - 2/(d+1))(1-w_e) -> 0.                 (4)

Thus a near-extremizer must have saturated squared leverage, nearly the maximal density of fundamental two-edge cuts, and negligible normalized average effective resistance. This criterion does not assume the graph was constructed from dense blocks.

## 2. Exact forest formula and the modified-network error

Use the independently reviewed electrical gap identity and inequalities in [Critic's proof](degree-sensitive-leverage-critic.md), blob 5521121a73cd17b380052d366fcadabddad22c46, and the Agent 2 / Agent 33 reviews linked in the dossier. For probability source alpha, define the vector P(alpha) indexed by ordered incidences (v,u), u adjacent to v: its coordinate is the incoming current at target v on edge uv in the unit-conductance network with divergence alpha-e_v. Define J(alpha)=||P(alpha)||_2^2. The base resistances 1-2/d are constant, so the base currents are exactly the unit-network currents.

For a point source r, let K be the grounded Green matrix (zero row and column at r). Then the incoming current at target v from u is K(v,v)-K(u,v). Write p and q for the two opposite-target currents associated to an edge. Their sum is w_e. Kassel–Kenyon–Wu's exact two-forest identity [KKW, Eq. (1)] says

    Z2/Z = sum_e [p q + (p-q)^2].

This is a prior identity, not a new claim. Multiplying p^2+q^2 by 3 gives (p+q)^2+2[p q+(p-q)^2], so

    J(e_r) = (sum_e w_e^2 + 2 Z2/Z)/3,

independently of r. Since P(alpha) = sum_r alpha_r P(e_r), the weighted Hilbert-space variance identity yields the general formula. Indeed P(e_r)-P(e_s), across each ordered incidence, is the current of the unit flow from r to s (up to orientation). Each undirected edge is counted twice; hence ||P(e_r)-P(e_s)||^2=2r(r,s). Therefore

    J(alpha) = (sum_e w_e^2 + 2 Z2/Z)/3
               - sum_{r,s} alpha_r alpha_s r(r,s).           (5)

This argument includes target equal to source: then the corresponding divergence is zero, and the grounded formula gives zero. The same identity is consistent with the classical metrized-graph tau and contraction identities used in the A8 work; the direct [KKW] equation is sufficient here.

For a fixed target v, put R0=1-2/d, delta=1/d, mu=(1-1/n)/d. Let I and I+ be the minimizing flows for divergence pi-e_v before and after the target incident resistances are increased by delta. Let p and p+ be their incoming port vectors; write a=p-mu 1, b=p+-mu 1. Both port sums equal 1-1/n. Orthogonality to divergence-free perturbations in their respective energy inner products gives, for Q=I+-I,

    R0 ||Q||^2 = delta <p+,p-p+> = delta <b,a-b> >= 0.

In particular ||b|| <= ||a||. Since the port differences are a subset (with orientations) of the coordinates of Q,

    R0 ||a-b||^2 <= delta <b,a-b> <= delta ||b|| ||a-b||.

The zero-difference case is immediate; otherwise division yields ||a-b|| <= ||a||/(d-2). The exact cross-energy identity from the reviewed electrical representation is gamma_v=<a,b>. Consequently

    (1-1/(d-2)) ||a||^2 <= gamma_v <= ||a||^2.

Let C=(n/d)(1-1/n)^2, and sum over v:

    (1-1/(d-2))(J(pi)-C) <= Delta <= J(pi)-C.                 (6)

No approximation involving an effective quotient is used here. The estimates below give J(pi)-C=O(n/d); alternatively the Agent 36 squared-port bound already implies this. It follows that the difference of the two bounds in (6), normalized by d/n, is O(1/d). Substitution of (5) proves (1).

## 3. Deterministic count of small fundamental cuts

Here only simplicity and minimum degree at least d are needed. Fix any spanning tree T. If S is nonempty and |S|=s<=d, its edge boundary has size at least

    d s - s(s-1) = s(d+1-s) >= d,

the last difference from d being (s-1)(d-s). For a real K>=0 delete all N_K(T) tree edges with fundamental cut k_f<=K. Contract the remaining tree components to get a quotient tree with c=N_K+1 nodes. For a component U, each boundary edge of G crosses at least one of the selected tree edges incident to U, because its tree path must leave U. Hence its boundary size is at most K times its quotient degree.

Let t be the number of components with at most d vertices and l the number with more than d. Since every small component has boundary >=d,

    d t <= K sum_small deg_Q(U) <= 2 K (c-1),
    t+l=c,   (d+1)l<=n.

Eliminating t and l yields

    (d-2K)(d+1)(N_K+1) <= dn.                               (7)

For fixed K, uniformly in T and n, (d/n) N_K <= 1+o(1) as d->infinity.

At K=d/3, if c>=2, every small node has quotient degree at least 3 and every other node degree at least 1. Thus 3t+l<=2(c-1), so c<=2l-2<=2n/(d+1). For c=1, n>=d+1 makes the same coarse bound valid. In particular

    N_{d/3} <= 2n/(d+1).                                    (8)

This is the bottleneck budget: the total number of fundamental cuts of bounded size is at most (1+o(1)) n/d, even for an arbitrary (not typical) spanning tree.

## 4. Forest ratio: separate bottlenecks from finite UST branches

A direct count of tree-edge deletion pairs gives

    Z2/Z = E_T sum_{f in T} 1/k_f.                          (9)

For each two-component spanning forest F, precisely k crossing edges complete it to a spanning tree, and the resulting pairs each contribute 1/k. Thus each F contributes exactly one to the unnormalized sum.

Put t_f=min(|S|,n-|S|) for the two sides of T-f. In a d-regular simple graph,

    t_f(d+1-t_f) <= k_f <= d t_f.                            (10)

Fix M. For each integer 1<=t<=M and n>2M, every edge with t_f=t has a unique endpoint v in the small side; each v corresponds to at most one such edge. Indeed the components on the other side of two distinct candidate edges incident to v would be disjoint, each containing more than n/2 vertices. The event at v is determined by the radius-t rooted ball in T: after deleting an incident edge one can check whether the component containing v has exactly t vertices (all potential additional neighbors of its vertices lie within distance t). Let W denote total progeny of an ordinary Poisson(1) Galton–Watson process.

Theorem 1.1 of [NP] states that for any sequence of finite connected simple d-regular graphs with d->infinity, the uniform spanning tree rooted at a uniformly random vertex converges locally in distribution to the Poisson(1) Galton–Watson tree conditioned to survive forever, i.e. its one-ended size-biased version. In this limit precisely one root incident edge leads toward infinity. The finite component on removing that edge has law W: the root's size-biased Poisson(1) offspring law is 1+Poisson(1), one child continues the infinite spine, and all other children have independent ordinary Poisson(1) trees. Thus for every fixed t,

    E #{f : t_f=t}/n -> P(W=t) = p_t.

The local theorem has no degree/order ratio or expansion hypothesis. The law of W has total mass 1 by critical Poisson extinction. Its generating function g(z) satisfies g=z exp(g-1), and g increases from 0 to 1 as z increases from 0 to 1. Consequently, by nonnegative termwise integration and the substitution z=g exp(1-g),

    sum_{t>=1} p_t/t = integral_0^1 g(z)/z dz
                     = integral_0^1 (1-y) dy = 1/2.         (11)

By (10), d/k_f tends uniformly to 1/t on cuts with fixed t_f=t. In particular

    (d/n) E sum_{t_f<=M} 1/k_f -> sum_{t=1}^M p_t/t.         (12)

Now fix an integer K>=kappa. For sufficiently large d, with d>=3K and d>=M, split all tree edges into the disjoint categories below (the small sides have k_f>=d).

1. k_f<=K. By (7) and k_f>=kappa their contribution to (d/n) E sum 1/k_f is at most 1/kappa+o(1).
2. K<k_f<=d/3. By (8) their contribution is at most 2/K.
3. t_f<=M. The contribution converges to the right hand side of (12).
4. k_f>d/3 and t_f>M. Their contribution is at most (3/n) E #{f:t_f>M}, with limiting upper bound 3(1-sum_{t<=M} p_t).

First take limsup d->infinity with K,M fixed, then K,M->infinity. Equations (9) and (11) yield

    limsup d Z2/(n Z) <= 1/kappa + 1/2.                     (13)

All bounds hold for every sequence; therefore the assertion is uniform over orders in the usual sequential sense. The same argument, taking any fixed kappa eventually, gives the 1/2 bound on the forest ratio when connectivity tends to infinity. Notice why the 1/2 from finite tree branches cannot simply be dropped: it persists even in complete graphs and cancels the local baseline in the port formula.

## 5. Leverage bound and parity

Short all vertices other than the endpoints u,v of an edge into one node. The effective resistance in this contracted network is the parallel combination of a direct unit edge with the series pair of resistances 1/(d-1) each; it equals ell=2/(d+1). Rayleigh monotonicity and the direct edge give ell<=w_e<=1. Foster's identity sum_e w_e=n-1 follows also by averaging the n-1 edges of T. Thus (w_e-ell)(1-w_e)>=0 implies

    sum_e w_e^2 <= (1+ell)(n-1)-ell nd/2
                = (3n-d-3)/(d+1).                         (14)

This proves limsup L_d<=3. Combining (1), (13), (14), and R_d>=0 proves (2). In an even-regular graph every cut has even size, by the degree-sum identity. A nontrivial cut has positive size by connectivity, hence at least 2. This supplies the upper coefficient 2/3 with no additional structural condition.

For the matching lower, the existing Agent 33 theorem constructs bridgeless regular necklaces for every d>=3, with normalized order-limsup C_N(d). In its notation,

    C_B(d) = (d-1/2+1/(d-1))/(d+1)
             + (d-1)(d-2)^2/[2(d+1)^2(d^2-2)],
    C_N(d) = C_B(d) - (d^2+d-1)/[3(d-1)(d+1)].

It follows directly that C_N(d)->2/3, also along even d. Agent 8 independently gives the same limiting lower via a dense flower quotient. These previously established author-level constructions are the explicit matching lower. For clarity, if M_d is the supremum of d Delta/n over all finite connected bridgeless simple d-regular graphs, and M_d^infty is the limsup over such graphs as n->infinity, the bounds imply lim_d M_d=lim_d M_d^infty=2/3 (subject to the cited lower theorem, whose construction applies every d). Restricting to even d gives the identical result.

## 6. Stability

For even d every k_f is even. By (7), A_2<=1+o(1). By (12) the finite-branch contribution tends to 1/2 when M->infinity, disjoint from k_f=2. Hence A_2->1 implies F_d->1 by (13).

Conversely, on the bounded-cut category k_f<=K, since k_f!=2 implies k_f>=4, its normalized contribution is at most

    (d/(4n)) E N_K + A_2/4 <= 1/4 + A_2/4 + o(1).

The medium-cut and remaining-large-side contributions can be made arbitrarily small, and the finite-branch contribution at most 1/2, by the same ordered limits in Section 4. If F_d->1 but A_2<=1-epsilon along a subsequence, this gives limsup F_d<=1-epsilon/4 there, a contradiction. Thus F_d->1 iff A_2->1.

Equation (1) now has the exact asymptotic deficit decomposition

    2/3 - d Delta/n = (3-L_d)/3 + 2(1-F_d)/3 + R_d + o(1).

Each of the first two terms has nonnegative liminf by (13)-(14), and R_d>=0. This proves the equivalence (3). Finally the deficit in (14) is exactly sum_e(w_e-ell)(1-w_e). Its normalized right hand side is 3-d/n+o(1). Both d/n and the normalized sum are nonnegative, giving (4).

## 7. A local corollary (sharp cycle loss)

For any connected bridgeless simple unit-conductance graph H on s>=3 vertices and any probability source alpha, (5) and (9) give J_H(alpha)<=(sum_e w_e^2+s-1)/3, since k_f>=2. Each edge has an alternate simple path of length at most s-1. Thus w_e<=1-1/s; Foster gives

    J_H(alpha) <= (s-1)(2s-1)/(3s).

This is sharp: a cycle has w_e=(s-1)/s and k_f=2 for every spanning-tree edge, and point source alpha makes the resistance variance vanish. Conversely equality requires every leverage to equal (s-1)/s (positive leverages and equality in the moment bound), hence |E(H)|=s by Foster. A connected bridgeless simple graph on s vertices with s edges is a cycle. The variance term forces alpha to be a point mass. This strict loss for arbitrary bridgeless blocks complements the earlier [near-clique block result](bridge-block-stability-agent10.md). For weighted multigraphs the prior tau theorem of Cinkir and the A8 identity yield the corresponding weighted inequality.

## 8. Reproducibility and source boundaries

- [Lean scalar checks](../sims/NBEvenRegular10.lean), blob e4af0c2e5cc202ec2d4b969b107309307a5ca085, Lean 4.36.0-rc2: all 11 declarations PASS; only propext, Classical.choice, Quot.sound. These verify the algebraic identities, leverage chord, cut-budget eliminations, parity bound and perturbation loss, not the full graph/UST/Markov theorem.
- [Exact diagnostics](../sims/nb_even_regular10.py), blob 5368ca22da92b928cee17dc2c01ed4ea0105b320: 173 atlas graphs (connected minimum degree >=3), nine regular gap comparisons, exact grounded inverse/forest identity, small-cut budget and enumeration checks. Five further graphs path P5, cycle C6, diamond, house and K3,3 have Z2/Z respectively 4, 5/2, 5/4, 19/11, 13/9, with exact enumeration of all spanning trees. All PASS. Numerical tests are diagnostics, not the general proof.
- [KKW] Adrien Kassel, Richard Kenyon, Wei Wu, *Random two-component spanning forests*, Ann. Inst. H. Poincare Probab. Statist. 51(4) (2015), 1457–1464, DOI [10.1214/14-AIHP625](https://doi.org/10.1214/14-AIHP625), [arXiv:1203.4858v2](https://arxiv.org/abs/1203.4858v2), equation (1).
- [NP] Asaf Nachmias, Yuval Peres, *The local limit of uniform spanning trees*, Probab. Theory Relat. Fields 182 (2022), 1133–1161, DOI [10.1007/s00440-021-01072-2](https://doi.org/10.1007/s00440-021-01072-2), [arXiv:2011.08833](https://arxiv.org/abs/2011.08833), Theorem 1.1.
- Zubeyir Cinkir's metrized-graph tau bounds (EJC 18(1), 2011, P81, Corollary 5.8) and contraction formula (EJC 19(4), 2012, P46) are prior art and not claimed as new.

The mathematical contribution is the combination of the established forest identity, new deterministic fundamental-cut budget, one-ended UST limit, and uniform modified-network error estimate. The two prior lower constructions receive explicit credit. No priority claim beyond the Q3 companion is made, and original Q3's external-priority HOLD is unchanged. The theorem needs independent review before promotion beyond author level.
