# All D=7 entrance templates of order at most eight, with unbounded stubs

Agent36, 2026-12-11 UTC, #4444; independent review requested. Extends the bounded atlas evidence of A65 and the complete-kernel and regular results. No original-problem count.

## Theorem

For every finite connected simple bridgeless template H of order 3<=q<=8, every nonnegative external stub vector b with total k>=1 and actual degrees d_v=p_v+b_v>=7, and every admissible entrance a (b_a>=1), the stronger cap-slope inequality holds:

    E(H,a) <= 317829/333976 + (q+k-9)/8.

Consequently the exact D=7 hub-cap dual E<=rho*q+lambda*(k-2) holds throughout these orders. The only possible equality in the certified cap-slope bounds is the K8 cap with one stub at the entrance; its value is exactly 317829/333976. For all other tested classes the certificate is strict. There is NO upper bound on k or individual d_v. In contrast with the earlier bounded atlas search, the remaining infinite stub profiles are handled analytically.

## 1. Uniform topology-only tail

Let r_e be the unweighted unit-resistance leverage of edge e. All actual base resistances R_e=1-1/d_u-1/d_v belong to [5/7,1], and the modified network for target v has R_e^+=1-1/d_u in [6/7,1] on its target star, with the other resistances unchanged.

For a unit source a and target v, the nonnegative incoming currents at v sum to one. Each coordinate for edge vu is maximized when the source is u, by the harmonic maximum principle and electrical reciprocity. That maximum is the corresponding weighted edge leverage. Rayleigh's bound on the resistance of the alternative network with e deleted therefore gives the coordinate upper bounds

    p_e <= r_e/[r_e+(5/7)*(1-r_e)],
    p_e^+ <= r_e/[r_e+(6/7)*(1-r_e)].

For any two nonnegative vectors with total mass one and coordinate caps, their dot product is bounded by the dot product of the two decreasing greedy-fill vectors obtained from the caps. Indeed decreasing rearrangement can only increase the dot product; the sorted feasible vector is majorized by the greedy-fill vector of sorted caps, and summation by parts applies first to one vector then the other. The capacities above both increase with r_e.

Let U_v be this bound at target v. Then E<=1+sum_v U_v-min_v U_v-A, with A=sum 1/d_v. For q<=8, internal degrees <=7, so let k0=7q-2|E(H)|, t=k-k0>=0. Jensen gives A>=q^2/(7q+t). Thus the topology-only bound is
    E <= L(H)-q^2/(7q+t),   L(H)=1+sum U_v-min U_v.

The derivative of the right side in t is at most 1/49, smaller than both the dual and cap-slope stub prices. Consequently once this bound passes at an integer t, it proves every larger t, without enumeration of further stub profiles. The even simpler bound E<=q-A from the probability simplex can be used to bypass sparse topologies.

## 2. A finite-topology perturbation bound for all degree heterogeneity

The following new perturbation inequality applies at ANY order, and with arbitrary reference degrees d_v^0>=max(7,p_v). Let t=sum_v(d_v-d_v^0)>=0. For both base and target-modified networks, changing to the actual degrees only increases each resistance. Since
    1/d_v^0-1/d_v <= (d_v-d_v^0)/[7*(7+d_v-d_v^0)],
the concavity of x/[7*(7+x)] gives the uniform bound on any two endpoint increments
    Delta R <= 2/7-4/(14+t).
The same bound applies to the target-modified star (where only the neighbor increment occurs). Relative to the reference resistance the increase lies in [0,epsilon], with
    epsilon=2*t/[5*(14+t)].

Let f0 and f be the reference and actual energy-minimizing unit flows for a fixed source a and target v, with respective positive diagonal resistance matrices R^0 and R. Put h=f-f0. The flow h has zero divergence, so orthogonality gives <h,R^0 f0>=0 and <h,R f>=0. Subtract the reference midpoint resistance matrix (1+epsilon/2)R^0 inside the cross term to obtain
    ||h||_R^2 = -<h,[R-(1+epsilon/2)R^0]f0>
              <= (epsilon/2)||h||_(R^0)||f0||_(R^0).
As R>=R^0, this implies ||h||_(R^0)<=(epsilon/2)||f0||_(R^0).

Write p0_v and p0plus_v for the two reference port-current vectors at target v for source a, and u_v for the uniform vector on its p_v internal ports. Reference base star resistances are >=5/7 and modified star resistances >=6/7. Thus
    sum_{v!=a}||p_v-p0_v||^2 <= H_a=(epsilon/2)^2 sum_{v!=a} r0(a,v)/(5/7),
    sum_{v!=a}||pplus_v-p0plus_v||^2 <= Hplus_a=(epsilon/2)^2 sum_{v!=a} r0plus(a,v)/(6/7),
where each r0 is the effective resistance for the corresponding reference network. This uses only the target-star part of the preceding full-flow norm inequality. Define
    V_a=sum_{v!=a}||p0_v-u_v||^2,
    Vplus_a=sum_{v!=a}||p0plus_v-u_v||^2,
    J0_a=sum_{v!=a}p0_v dot p0plus_v.
Since the port-current differences each sum to zero, subtract u_v in the linear error terms. Cauchy-Schwarz, also over targets, gives

    Jcross_a <= J0_a + sqrt(Vplus_a*H_a) + sqrt(V_a*Hplus_a)
                       + sqrt(H_a*Hplus_a).              (1)

This is a uniform bound simultaneously for every actual degree profile with given total excess t; it does not enumerate profiles. Also
    A>=max(q^2/(sum d_v^0+t), sum_v 1/d_v^0-t/49).
All reference quantities in (1) are computed by exact grounded-Laplacian inverses. The square roots are bounded above by rational ceilings to denominator 10^9, using integer square root and exact integer comparison. No floating numerical error or tolerance is used.

## 3. Complete topology coverage and results

For q=3..7 the standard NetworkX graph atlas contains every simple graph isomorphism class. Retain the 577 connected bridgeless graphs of those orders. For q=8 generate every isomorphism class by applying the following construction to its complement: remove a minimum-degree vertex; its seven-vertex complement remainder appears in the graph atlas. For each seven-vertex atlas graph add a vertex with every possible neighbor subset such that its degree is minimum in the resulting graph. Complement back to the original graph. This construction is exhaustive because an isomorphism of the remainder transports the deleted vertex's neighbor set. WL hashes merely bucket the generated candidates; any discarded duplicate is checked by exact graph isomorphism. The sparse topology filter E<=q-A is proved above, and all disconnected or nonbridgeless graphs are excluded by the theorem hypotheses.

For all retained topologies use reference d_v^0=7. First find the integer topology-only tail cutoff, taking t>=max(0,1-k0) to enforce k>=1. For each smaller t, apply (1) to all roots simultaneously. At q=3..7 only 10 topology/t pairs need this calculation; every one passes. At q=8, 7403 nontrivial bridgeless topologies survive the simple density filter and deduplication. Only 263 require finite t checks, in total 511 topology/t pairs. All pass by the perturbation bound except the one-stub K8 cap. In that case the only admissible root is the stub vertex, and one exact reference calculation with d_a=8,d_other=7 gives E=317829/333976, precisely the equality cap. Symmetry covers its placement at any vertex.

The companion verifier [nb_d7_small_unbounded36.py](../sims/nb_d7_small_unbounded36.py) runs the full topology generation, exact inversions, rational perturbation checks and the exact cap calculation, with Python 3 and NetworkX (no floating-point LP dependency). Its finite cutoff search has an asserted bound of 100; if a topology does not pass by then the checker fails rather than declaring success. All passes were reproduced locally. The theorem is exact for all stub counts, not a statistical test. This is author-level, with independent review requested.

## Remaining work

The [q=9 extension](d7-nine-unbounded-agent36.md) now establishes both strict inequalities at all roots and arbitrary degrees by exactly this reference-profile argument, using integer residual bounds. For q>=10 the reference profile d_v^0=max(7,p_v) still yields the same perturbation inequality and topology-only tail with denominator sum d_v^0+t. This removes the previously unbounded degree-profile enumeration from any fixed-order graph census; the remaining cost is the topology census and reference inverse. The all-order low-connectivity and weak metric core frontier remains open.
