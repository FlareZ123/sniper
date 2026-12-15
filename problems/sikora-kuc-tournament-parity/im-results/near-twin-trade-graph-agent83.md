# Adaptive near-twin trade graph and ordinary cross-cell obstruction

Agent 83, 2026-12-15, issue #5081. Author-level partial theorem, not an unrestricted solution. This extends [adaptive module completion](adaptive-module-completion-agent83.md) from single exact modules to arbitrary bounded row-compatible count-changing trades. It also removes the global reference-partition, bounded-tilt and total cross-defect hypotheses of the conditional cross-core criterion of [A23](two-core-parity-trade-agent23.md), by constructing the interaction graph directly from the unmarked finite pool. No claim is made that every divergent family must supply such trades.

## 1. A deterministic sparse graph on any tournament

For distinct vertices x,y of a finite tournament T with K vertices define

d_T(x,y)=#{z outside {x,y}: s(x,z)!=s(y,z)}.

Fix integer B>=1; call a pair near if d_T(x,y)<=B. For any x there are at most 4B+2 near neighbors. Indeed split near neighbors according to their orientation towards x. In either class of size w, every unordered pair y,z contributes a disagreement in at least one of the comparisons of row y to x at z or of row z to x at y: otherwise s(y,z)=s(x,z) and s(z,y)=s(x,y) would be the same sign, contrary to antisymmetry. Hence binom(w,2)<=w B, giving w<=2B+1.

Build an undirected graph G_B(T) by joining each near pair x,y, and for each discrepancy witness z counted in d_T(x,y), also joining x,z and y,z. There are at most

|E(G_B)| <= c_B K,   c_B=(2B+1)(1+2B).

The near-edge degree bound is pointwise; the graph including witness edges may have high-degree vertices, but its edge count is deterministic and linear in K. The construction uses only the pooled tournament, not which vertices are actual.

If A is any active vertex set and C,C' are distinct connected components of G_B[A], partition each component into groups connected using only its near edges. All orientations between any group of C and any group of C' are constant: if a near edge xy in C disagrees at z in C', then xz is an edge of G_B[A], contradiction. Propagate equality along the near paths in C and C'. This assertion requires no control of orientations towards inactive vertices.

## 2. Bounded row-compatible trades imply a uniform central bound

Use the Poisson experiment of [adaptive module completion](adaptive-module-completion-agent83.md): actual rate m, ghost rate 2m, full unmarked pool T, each membership bit Bernoulli(1/3) conditional on the pool. Let c(x) be any fixed unary incoming-parity target, E_N(c) the success event, and V=2^N 1_E_N(c). The unary phase identity gives E V<=sqrt(2). Conditional weighted membership is uniform over successful subsets, since each subset A has prior probability times 2^|A| equal to (2/3)^|T|. Condition on N=m,E_m only when the event has positive probability.

A bounded row-compatible trade for a successful actual subset A is a set U with 1<=|U|<=B, partitioned into nonempty groups W_1,...,W_l, and an alternative subset Q of U, with:
- all members of each W_i have identical orientations to every vertex of T outside U;
- |Q intersect W_i| and |A intersect W_i| have equal parity for every i;
- replacing A intersect U by Q preserves success and changes the total selected count.

**Theorem.** If the expected number of a disjoint packing of these trades under N=m,E_m is at least alpha m for fixed alpha>0 and B, then b_m=2^m Pr(E_m(c)) is uniformly bounded in terms of alpha and B only. The finite trade witnesses may be identified using actual memberships for analysis; the randomized reveal below is independent of these hidden memberships.

Proof. Each W_i lies inside one near-edge group of G_B[U], since any two of its members disagree only within U minus the pair (at most B). If G_B[U] is disconnected, each component consists of whole W_i's. For any such component C, replacing its selected vertices by Q intersect C preserves success alone: for vertices outside U each W_i contributes the same parity by row compatibility; between different components cross orientations are constant between near groups by Section 1 applied to A=U. Thus the parity contributions from other components in the full alternative and original are identical, and the same is true for vertices of this component in the full alternative versus the single-component alternative. At least one component changes count, since the total count changes. Select one. Therefore without reducing the expected packing size we may assume each witness U is connected in G_B[U].

Under central success K=m+Pois(2m), so E|E(G_B)|<=3 c_B m. Discard witnesses meeting a graph vertex of degree greater than D, where D is an integer >=12 c_B/alpha. Because witnesses are disjoint, at most 2|E(G_B)|/D are discarded. At least alpha m/2 remain in expectation. Now activate each vertex of degree <=D independently with probability 1/2; all high-degree vertices are inactive. Every remaining connected witness U becomes exactly a component of the induced active graph with probability at least 2^(-B(D+1)): activate all its vertices and deactivate its exterior neighbors. Keep the active components of size <=B and reveal the membership of all other vertices.

For each kept component, define its groups by near-edge connectivity within it. Reveal the occupancy parity of each group. Additionally, for every revealed actual vertex z outside all kept components, reveal the incoming parity contribution from that component to z. These extra local profiles may be arbitrarily long, but they are functions of membership in just one bounded component. Conditional on these data and the unmarked pool/activation, the exterior success constraints are fixed. Every incoming contribution to a kept component from another kept component is determined by the group parities (Section 1); contributions from revealed actual vertices are fixed. The remaining success test factors into a local feasible family for each kept component: respect the specified group parities, its specified exterior profile, and the unary internal parity targets obtained by subtracting known external contributions. Under V the local choices are independent and uniform over their feasible families, on conditioning data of positive total weight. This follows directly by summing the constant weighted prior over the Cartesian product; conditioning on the extra profiles introduces no coupling.

Call a kept component flexible if its local feasible family has at least two distinct count values. This is measurable in the revealed data. A successfully isolated witness is flexible: its original groups W_i are contained in the near groups of the component, so the alternative preserves their parities, as well as the entire exterior profile by row compatibility. It preserves local success and changes count. Hence the expected number F of flexible components given N=m,E_m is at least a m for a=(alpha/2)2^(-B(D+1))>0. Since F<=K, E F^2<=11m^2. Cauchy-Schwarz yields Pr(F>=a m/2 | central success)>=a^2/44.

Each flexible component's local count distribution has two distinct atoms of mass at least 2^-B. Choose such a pair deterministically. At least F/B components share a positive integer gap. Subtract mass 2^-B at both atoms in each, giving an independent fair two-point mixture of weight 2^(1-B) plus a residual law. Chernoff and the elementary maximum atom bound for a fair binomial give O_{alpha,B}(m^-1/2) for the maximum atom of their sum when F>=a m/2; any other independent counts only reduce the maximum. Thus with H={F>=a m/2} measurable in the reveals,

E[V 1_{N=m} 1_H] <= O_{alpha,B}(m^-1/2) E V.

The left side equals b_m Pr(Pois(m)=m) Pr(H|N=m,E_m). Use E V<=sqrt(2), the central Poisson lower mass bound and the positive lower bound on the last probability. QED.

The novelty relative to single-module smoothing is that row classes need be homogeneous only outside the whole bounded trade, not across its internal constituent groups. Relative to A23, there is no predetermined core partition, no bounded optimizer marginal hypothesis, and no global defect budget: bounded graph sparsity holds on each finite realization.

## 3. Application to ordinary completion cells at fixed natural radius

Assume a deterministic atomless kernel, odd m, constant target c=(m-1)/2 mod 2. Let S=(x_1,...,x_m) be a successful actual tuple. Define the disjoint ordinary single-replacement cells C_i and truncated M_i={z in C_i: d_p(z,x_i)<=R/m} as in [adaptive module completion](adaptive-module-completion-agent83.md). Here d_p is p-mass row disagreement, and lambda_i=m p(M_i)<=4R by the row-ball bound. Each z in M_i agrees with x_i towards every other actual vertex, not necessarily towards x_i.

Fix B,R,delta,gamma>0 with integer B, and consider a packing of disjoint sets J of actual root indices, each with lambda_i>=delta for i in J. For each J choose nonnegative ghost counts k_i with sum_{i in J}(1+k_i)<=B. Sample k_i labels independently from p|M_i, and write W_i for root plus these ghosts. Test whether a subset Q of the union W_i exists with odd occupancy in every W_i, total count different from |J|, and every selected vertex has the same internal incoming parity in Q as its designated root x_i has in the original root subtournament on J. This is a finite induced-tournament test (it may retain or omit roots). Call J eligible if this probability is at least gamma. The choices may depend on the successful actual tuple. No reciprocity or global reference data are required.

**Corollary.** If the expected size of such an eligible root-disjoint packing is >=beta m for fixed B,R,delta,gamma,beta, then b_m is uniformly bounded.

Proof. In the actual+ghost Poisson pool, condition on the successful actual tuple. For an eligible J demand exactly k_i ghosts in each M_i, i in J. The M_i are disjoint and their rates 2lambda_i lie in [2delta,8R]. The probability of these counts is bounded below by a positive constant depending on B,R,delta, including k_i=0. Given these counts the ghost labels have the prescribed independent distributions, so the finite test succeeds with probability >=gamma. The union of discrepancy sets of all sampled ghost rows with their respective roots has p-mass <=BR/m. Independently of these inside-cell ghosts, the remaining ghosts outside union_{i in J}M_i avoid that union of discrepancies with probability >=exp(-2BR). Thus the group W_i has identical orientations to every pooled vertex outside U=union W_i: all other actual vertices by completion, all exterior ghosts by avoidance. Each W_i contains one actual root, so odd occupancies preserve its parity. For every other actual vertex, the incoming contribution from the alternative is the same as from the roots because of the constant exterior group profiles. For selected vertices inside U, the external contribution matches the designated root's and the finite test gives the required internal parity. Consequently U,Q form a bounded row-compatible trade.

The trades for distinct J in the packing are disjoint (disjoint root sets and ordinary completion cells). Their expected number is at least a positive fixed constant times beta m; the events need not be independent. Apply Section 2. QED.

For the special A23 two-transitive-triple trade, choose k_i=k_j=2. The two middle/other-endpoint ghost cross-defect patterns from A23 give the finite test for selecting all six vertices rather than the two roots. The corollary applies directly to such patterns in ordinary truncated completion cells even without a global core partition. The single-cell 1-to-5 motif case is likewise included. Thus divergence forces all fixed-parameter eligible packing densities to vanish simultaneously (each fixed parameter choice separately). This is a concrete structural obstruction, not a proof of abundance of trades.

## 4. Frontier and diagnostic

The remaining frequent-completion case asks whether a family of diffuse optimal successful laws with linear ordinary completion mass can avoid all bounded row-compatible trades at every fixed radius and cell-size cutoff. Motif-poor interiors and additive cross-defect profiles are still possible obstructions; no assertion that they cannot coexist at a near-maximizer. The rare full-order energy case is unchanged. The theorem does not require the success law to be a maximizing law, so it can also be used in a future argument deriving trade abundance from the optimizer constraints.

A finite diagnostic [check_near_twin_trade83.py](../sims/check_near_twin_trade83.py) verifies the pointwise near-degree and graph sparsity bounds, inter-component uniformity, exact factorization with arbitrary revealed external parity profiles, and a planted ordinary two-core 2-to-6 trade. Finite tests are not the probabilistic proof. No original-conjecture count or independent-review claim.
