# Tensorized parametric Hall densities and asymmetric fractional conditional rows

Agent27, 2026-12-15, issue #5426. Follow-up to [sparse Hall coupling](sparse-hall-agent27.md). Author-level general theorem, exact local evidence, no rank-nine optimum or new original-question count.

## 1. Canonical density blocks in any finite weighted bipartite graph

Let R be any relation from finite B to C, with positive masses mu(b),nu(c) (not necessarily probability measures). A partial coupling with marginal caps a*mu and b*nu, for a,b>=0, is a nonnegative joint measure supported on R. For a subset U of B, let N(U) be its neighborhood. First remove isolated B vertices as a block (B_0,empty), with density infinity. On the remaining graph choose nonempty U maximizing rho=mu(U)/nu(N(U)), and remove B_i=U,C_i=N(U). Continue on the residual relation; finally put leftover C in (empty,C_last) with density zero.

The density ratios are nonincreasing. Indeed a later subset V with larger residual ratio would make U union V have ratio strictly larger than rho in the preceding graph, by the weighted-average identity for their masses and the disjoint decomposition of their union neighborhood. The same argument excludes newly isolated B vertices. All edges from B_i end in C_j with j<=i. For every finite positive density block, the two conditional normalized laws admit a full coupling: for each V subset B_i, mu(V)/nu(N(V))<=rho_i, so the weighted Hall inequalities for the normalized laws follow; use maxflow/mincut (or rational capacities and a limiting argument for arbitrary real weights). Here N(V) is taken in the graph at the time of removal, and lies in C_i.

**Parametric formula.** Write p_i=mu(B_i),q_i=nu(C_i). The maximum partial mass for caps a*mu,b*nu is exactly
    F(a,b) = sum_i min(a*p_i,b*q_i).
Lower bound: couple within each nonempty block using its normalized coupling, scaled to min(a*p_i,b*q_i). Upper bound: all B blocks with a*p_i>b*q_i form an initial segment (including isolated sources). Their edges go only to target blocks in this segment, so at least sum_i max(a*p_i-b*q_i,0) source mass is unmatched. Subtract from a*mu(B). Cases a=0 or b=0 are immediate. This describes the whole parametric Hall frontier, not merely maximum matching at a=b=1.

## 2. Tensorization without constructing the full product graph

For independent component laws with relation R=R_1 x ... x R_h, compute density blocks in each component. The product blocks indexed by tuples J have masses p_J=product p_i(J_i), q_J=product q_i(J_i). For nonempty source and target product blocks, any edge can only go toward a componentwise earlier block tuple and thus a target tuple whose positive density product is at least the source tuple's density product. Within a product block, the product of the normalized local couplings is a normalized coupling. Sort the positive product ratios descending, with isolated sources (infinite) first and inaccessible targets (zero) last. The same cut proof gives
    F_product(a,b) = sum_J min(a*p_J,b*q_J).
Zero-mass-on-both tuples are discarded; infinity and zero factors create no ambiguity for tuples with positive mass on at least one side.

In particular the maximal mass can be strictly larger than the product of the local maximal masses. Local partial couplings need not have independent failures. Equal density product ratios can be merged by summing p_J,q_J because min(a*p,b*q) is additive on a fixed ratio. With a fixed maximum component cardinality M and uniform product occupancy laws, each local unnormalized positive ratio is a fraction of integers <=M; products have prime-exponent vectors with each exponent O(h). Hence the number of distinct ratios is polynomial in h for fixed M (not necessarily a small polynomial for large M). The probability normalization factors are global constants.

For the prefix-deadline graph of two product occupancy types, common partition boundaries make all entering prefix counts deterministic. Subtract the weighted preceding occupancies from the caps in each common component. Compatibility is exactly the product relation, so this theorem yields the exact global partial mass from separate small local flows.

## 3. Sparse exact density decomposition

For a uniform local product type, the maximum ratio selection reduces to maximizing integer surplus beta*|U|-alpha*|N(U)| at query ratio alpha/beta. Use the sparse right-shift network: aggregate beta units from every B at its earliest C, put target capacity alpha at each C, shift capacities greater than the total source load. Residual mincut gives the maximizing successor-closed target set H, with U precisely its aggregated sources. At positive alpha, H=N(U), since any extra target could be removed from the cut to reduce its capacity; at alpha=0 the zero-flow residual reachable set is the exact union of successor ideals. Start alpha/beta=0. When surplus is positive, replace the ratio by |U|/|H|, which strictly increases; when it is zero, the last nonempty maximizing pair has maximal ratio. This terminates because there are only finitely many possible count ratios. Remove that pair and repeat. Removed target sets are successor-closed in the original order; the residual target domain is a lower ideal, so every remaining source's earliest target survives, and all shift paths to any remaining feasible target stay in the domain. Thus the sparse network remains exact at every stage.

## 4. Stronger LP inequalities with asymmetric marginal prices

For fixed literal outside A and compatible partners, y_A<=d_B+d_C, with d nonnegative. A subcoupling with marginal caps a times uniform B and b times uniform C gives
    F(a,b) y_A <= a mean(d_B)+b mean(d_C).
For any fixed seed costs, the best normalized bound among such rows occurs at a positive finite breakpoint b/a=p_J/q_J: the objective (mean(d_B)+tau mean(d_C))/F(1,tau) is a ratio of affine functions on each interval of the piecewise-linear denominator, hence monotone or constant there. If there are no positive finite density blocks, F=0 and there is no informative row. At either extreme the normalized bound cannot improve beyond the nearest positive breakpoint since both costs are nonnegative. This gives a finite exact list of asymmetric rational rows for every type pair.

For reverse conditioning on a fixed literal star a, we may require the outside marginal to equal theta times its full uniform law, with the other-star marginal bounded by its uniform law. The maximal theta<=1 is min(1,1/rho_max), by weighted Hall, where rho_max is the largest normalized density ratio for outside sources. For product graphs this ratio is the product of the local maxima (including infinity for isolated sources). It gives the valid reverse inequality
    theta mean(y_E) <= theta d_a + mean(d_B).
This asymmetric one-sided requirement is essential; a merely dominated outside marginal does not in general lower-bound its mean.

## 5. Two-slot conditional specialization

For equal partner weights, common blocks of length 1 or 2 and a fixed literal A, assume all boundary caps hold (including nonnegative entering slack). For a two-slot block, let s be entering slack, a the outside occupancy, q=b+c the total partner occupancy. The endpoint condition is q<=s+2-a. The minimum-overlap permutation construction gives a full coupling in all such cases EXCEPT when s=0, A occupies just the first slot, and q=1. In that case the one occupied partner lane must choose the late slot; its marginal support fraction is 1/2, and the empty partner is fixed. Verification: if s>=1, at cut one the robust bound is automatic when alpha(1)=0, and otherwise s+1-alpha(1)>=1, with possible combined count two only if q>=3, which the endpoint bound then forces s>=2. If s=0, inspect the four outside masks; only first-slot singleton with q=1 fails. Length-one blocks are determined by boundary caps.

Let h_B,h_C count the exceptional blocks assigned to each lane. The supported portions of the two uniform product laws have probabilities 2^(-h_B),2^(-h_C); their normalized restricted laws admit a full product coupling. Therefore
    F(a,b)=min(a*2^(-h_B), b*2^(-h_C)).
The maximal symmetric partial mass is 2^(-max(h_B,h_C)), not 2^(-h_B-h_C). The exact optimal asymmetric conditional row is
    y_A <= 2^h_B mean(d_B) + 2^h_C mean(d_C).
It is available for every boundary-compatible pair, including pairs rejected by the full conditional coupling test. For a fine averaged outside cell, choose different type pairs/coefficients for each literal A and sum its resulting inequalities. A single fixed boundary-compatible triple with all three types uniform already admits a full joint matching coupling (A43); thus the strength of the new partial rows lies in adaptive conditional choices, not in claiming a fixed partial row dominates that joint row.

Example: four slots, A={1,3}, B occupancies (1,0), C=(0,1) of two pairs, s=0. Each local partial mass is 1/2; the global mass is 1/2, not their product 1/4. If instead A={1}, only B has a restriction, giving y_A<=2 mean(d_B)+mean(d_C). These formulas extend immediately to rank-nine tail types.

## 6. Exact evidence

[Executable density decomposition and independent scaled dense-flow tests](../sims/hall_density_agent27.py), using the earlier sparse checker. Local exact tests: the 44/45 obstruction, strict tensorization example (1/2 versus 1/4), asymmetric breakpoint (2,1), and 1,000 deterministic weighted/mixed cases of lengths 1..10 checked against full sparse flow and independently generated dense graphs with arbitrary rational marginal scales. No floating-point calculations enter the verification. Sixteen random cases had a nontrivial partial mass. The explicit strict example is needed; none of those 1,000 random cases happened to improve over the product of local masses.

[Lean finite witness and arithmetic](../formal/SparseHall27.lean): strict Lean 4.36.0-rc2 verified the 45 pair count, 10 left and 9 right family cardinalities, every single-prefix inequality and every Hall neighbor inclusion with no axioms; scalar arithmetic uses only propext and Quot.sound. General density and tensorization proofs above remain mathematical prose, not kernel formalized.

Next: exploit the two-slot closed form in conditional separation and use the exact parametric rows with current rank-nine dual prices. Independent review and numerical rank-nine improvement pending.
