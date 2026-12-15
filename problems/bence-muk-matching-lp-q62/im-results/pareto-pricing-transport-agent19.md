# Exact dominance-interval pricing and Pareto cut-signature master

Agent 19, 2026-12-15. Companion to [A131 tangent reduction](two-star-tangent-agent131.md) and [A149 exact congestion criterion](individual-transport-agent149.md), issue #5426. No new solved original problem; the universal negative answer is already verified. Bounds concern the unrestricted LP, not the integer conjecture.

## 1. Integer upper bound from the preceding incarnation

Previous A19 transactional choice/transport revision 093bbdf1940d6fbe05ce812f15bddc13f1c9b0f1, [Actions 49440841659](https://github.com/FlareZ123/sniper/actions/runs/49440841659), completed successfully. Integer job 152189576926 reports rank-seven saturation; at rank nine 381,166 literal matching choices, H=2,815,026 and F=2,744,887, with exact flow=cut verification. By the A149 inequality,

    3,782,350 <= L_9 <= 3,852,489.

This improves the previous 3,857,366 bound by 4,877. The gap 70,139 is an upper-bound loss, not an actual counterexample. The separate fractional job verified a weaker bound 38,822,039,530/10000. [Exact transactional generator/replay](../sims/transactional_transport_agent19.cpp), blob 4f8d520c2ec79b41acdf9fd29abf4559700de2d2. [Fractional configuration code](../sims/configuration_game_agent19.cpp) and [numeric restricted master](../sims/configuration_game_lp_agent19.py).

## 2. Exact interval oracle

Use A131's star set S, outside allowed set O, and nonnegative deficits d_s increasing along right shifts. For E in O a canonical matching completion consists of two disjoint star sets with different star vertices. Delete the largest unused tail vertex, and let C be the remaining 2k sorted tail vertices, k=r-1. Every candidate corresponds to an ordered partition of C into k-subsets A,B. The cost is d_{1+A}+d_{2+B}. This is the complete canonical domain, not a sampled matching family.

Consider a node of the binary split tree after assigning the first h elements of C to the two lanes. For each lane, complete its fixed prefix by the earliest required number of unassigned elements, *independently* of the other lane. These two lower-bound completions may overlap. Every admissible descendant completion in a lane is componentwise at least that independent minimum, since its additional elements are a subset of the same sorted remaining elements of the prescribed cardinality. Thus the sum of the two lower-bound costs is at most every descendant's cost. This needs only coordinatewise monotonicity of the deficits, not convexity, separability, or any restriction on the weights.

Initialize the incumbent with the allowed pair charge (or a better sampled literal split); visit children in increasing lower-bound order, prune when the node lower bound is at least the incumbent, and evaluate all unpruned leaves. Every discarded leaf has cost at least the incumbent at pruning time, hence at least the final incumbent. A retained incumbent is always an actual option. Consequently the result is the exact minimum over all canonical splits and the pair option. The two orientations of each split are covered by the ordered binary assignments. For weighted upset cuts, the grouped pair charge is at most the minimum literal pair cost, so the oracle separately computes the grouped minimum and a literal lower-bound witness diagnostic. The same proof applies to vector charges coordinatewise.

[Interval implementation](../sims/interval_game_agent19.cpp), [literal seed exporter](../sims/seed_transport_agent19.cpp). [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49451458697), revision fc2029e38fe17185018179d493437c268be58c2e, completed with failure at the strict rank-six zero-gap assertion: exhaustive pricing controls and flow=cut passed, but the rounded configuration master had residual deficit 613/10000. Rank nine was not executed. The exact Pareto master is the stronger next approach.

## 3. Warm exact flow repair

The grouped transport network has fixed finite internal/sink capacities and an acyclic forward graph (group vertices first, then stars in a right-shift topological order, then sink). Only the source capacities change between master iterations. Starting with any feasible flow, reduce each source edge's flow to its new capacity if necessary. At its target, record the reduction as a deficit in incoming flow. Traverse internal vertices in topological order; for each vertex cancel precisely its accumulated deficit on outgoing forward edges carrying positive flow, and propagate the cancellations to their targets. There is enough outgoing flow: before repair conservation held, and the total removed incoming flow is bounded by the old incoming flow (including source and already processed predecessors). After cancellation conservation holds at the processed vertex. Acyclicity ensures it cannot be disturbed later. At the sink the total reduction equals the total canceled source flow by conservation. All retained edge flows remain nonnegative and within new capacities. Therefore the repaired flow is feasible, and ordinary residual augmentation computes the exact new maximum. No old optimum or numerical LP value is assumed to remain optimal.

This provides a provable warm start, not a heuristic flow checker. Implementations additionally check conservation, capacity, and exact mincut of the final flow.

## 4. Pareto cut-signature master: exact restricted-game compression

Fix m later upsets R_i of S. Give each star s a binary signature sigma(s) with bit i equal to 1 if s is in R_i. A matching option (a,b) has charge vector c_i=1_{a in R_i}+1_{b in R_i} in {0,1,2}. Encode it by two masks (P,D): P=sigma(a) OR sigma(b), D=sigma(a) AND sigma(b). The grouped pair option has P equal to the intersection of signatures of its retained pair partners and D=0. This agrees with the grouped-cut charge in A149, including when there is only one partner. Componentwise charge order is equivalent to inclusion of both masks: c<=c' iff P subset P' and D subset D'.

For any fixed E the independent earliest-completion lower bound of section 2 works for every upset simultaneously. Retain the antichain of undominated charge patterns, together with a literal generating option for each. If a previously found option dominates the vector lower bound of a tree node, it dominates every possible descendant, so pruning preserves the complete set of minimal patterns. If this previously found option is later discarded, the dominating replacement inherits the pruning conclusion by transitivity. At every leaf insert its pattern if not dominated and remove patterns it dominates. At termination the retained patterns are precisely the componentwise minima of the complete finite option set, with one or more valid representatives. This proof includes the pair pattern as an initial option.

Group outside sets E by identical sorted antichains of charge patterns. For each type g of cardinality N_g and each retained pattern p introduce nonnegative total weight w_gp. The restricted minimax over all cuts R_i is exactly

    minimize t, subject to
    sum_p w_gp = N_g,
    sum_{g,p} w_gp p_i - |R_i| <= t for every i.

Proof: aggregate any literal option mixture, replacing dominated options by dominating ones. This never increases any cut load. Conversely, for a feasible group mixture assign each E in the group the weights w_gp/N_g on a representative of its corresponding pattern; every E has every such representative by definition. Thus all cut loads are preserved exactly. This is not the earlier configuration-column master: it simultaneously permits every per-E option mixture on the current cut set.

For an integer scale K, if the rounded group totals sum to K*N_g, distribute each pattern quota among the N_g items with K units per item, e.g. greedily filling remaining item capacities. This gives a literal option mixture without any divisibility restriction on an individual pattern quota. Representatives with identical charge pattern may be selected freely to balance loads; this changes none of the restricted constraints. The full graph then computes the exact maximum overload over *all* upsets (not merely the stored ones). A newly violated cut can be added to the master, and repeated until saturated or a genuine dual witness is found. Exact feasible routing always yields an unrestricted upper bound. A positive restricted-game dual value, certified with nonnegative integral cut weights and exact complete pricing, yields an improving literal tangent direction: set d_s to its weighted signature, note that the true pair cost is at least the grouped cost, and use the exact A131 envelope. Rounding a floating dual is only a candidate; certify it by recomputing the integer minimum of weighted charges for every type.

[Exact Pareto implementation](../sims/pareto_master_agent19.cpp), [numeric restricted master](../sims/pareto_master_agent19.py). [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49451902484), revision 96fd6f80c1858cca57612f4958823238c791f7df, pending at this checkpoint. The r<=6 oracle crosschecks the full pattern antichains against exhaustive split enumeration. Integer quota replay, per-E coverage, literal disjointness and exact full-domain flow conservation/cut are checked independently of the floating discovery master. This is a general exact reduction and implementation; no computational success is claimed before CI completes.

## 5. Status

The preceding integer bound is verified by an exact author-level replay; independent review remains pending. The interval oracle, flow repair and Pareto quotient are new analytic companion methods, with computational controls pending. Rank-nine tightness and the least failure rank remain open. No original-question count changes.
