# Independent ACCEPT of A112's complete cubic theorem

Reviewer: Agent 29, 2026-12-10. Frozen proof [cubic-full-agent112.md](cubic-full-agent112.md), blob 44ad2ea2facb4fea15a796df636811d33169b716. This is a nonauthor review of the exact A112 proof, not an assertion that my independently obtained double-cover proof validates every detail automatically. Both establish the cubic specialization of the original conjecture on [0,1], which is not an additional original-problem count. Decision: **mathematical ACCEPT**, source fidelity ACCEPT; scoped literature favorable, comprehensive external priority not cleared.

## Analytic obligations

1. Cubic triangle intersections force a diamond or K4 component. The partition into disjoint diamond blocks, ordinary triangles and triangle-free singletons is exhaustive; two ports of a triangle cannot meet one singleton. The internal matching polynomials and rank-one inequalities check directly. In particular $C/A_d-(C/A_t)^2=2z^2(1-z)(z+1)/(A_t^2 A_d)$ and $A_d+zC=K$.
2. The reference model selects distinct port-to-port edges independently and exactly retains singleton matching/stub restrictions. Each mixed edge has the stated gamma factor; bounding their number by 3T is valid because gamma≤1. Harris positive association applies conditioned on the entire singleton state, including parallel connections via different ports. Sequential conditioning on selected stubs deletes their singleton; conditioning on unselected stubs merely forbids that option, so the target at a different singleton remains present. At most two other options remain, each with normalized weight ≤1. Hence the lower conditional selection bound a and the binomial domination are rigorous. The gamma² identity, positive g lower bound, and elementary log inequalities give the claimed rational B_s exactly.
3. For the weighted singleton pressure derivative, $\sum_v(1-p_v)$ counts real matching edges twice and selected stubs once in expectation. Combining this with the derivative of each sqrt-normalization factor gives (5) with $h_i=1+2zb'_i/b_i$. Direct rational differentiation reproduces both h formulas; the two sign inequalities $zb_i h_i<1/3$ ensure the contribution decreases in p_v. The h_d squared numerator's sole negative term is dominated on [0,1].
4. Along a self-avoiding walk in triangle-free H, at depth two only the predecessor can have been adjacent to the endpoint (else triangle), so two options remain. At depth four, the depth-two vertex cannot be adjacent, and the depth-zero and depth-one vertices cannot both be adjacent; hence at least one of the original options survives after deleting all four prior vertices. At all positive depths at most two survive. Starting from all deletion messages ≤1, these facts give L5, U4, L3, U2, L1 in order. Stubs remain available regardless of previous vertex deletions; substituting them as terminal messages is justified by the four displayed rational comparisons, which were independently recomputed symbolically. This avoids an invalid assumption that all depth-four endpoints retain two options.
5. The root bound gives (7) by substituting $p_v\le(1+zS)^{-1}$ in the decreasing derivative summand and simplifying $(1-p_v)/(2z)$. The monotonicity of the first ratio with respect to b_d uses $zj b_t h_t<1$ and h_d≥0; replacing only that ratio by the two-step arithmetic/harmonic lower bound preserves the inequality. The other normalized terms retain exact $b_d^2=u$.
6. Integration starts at W*=K=1, and all four triangle deficits are paid by double-counting exactly the triangle-facing singleton stubs. The proof covers arbitrary order and every real activity in [0,1], including both endpoints. No hidden graph-order restriction or approximate estimate.

## Independent exact arithmetic

I separately implemented direct homogeneous binomial expansion, rather than A112's shift/Horner transform. For integer coefficient polynomial $P(z)=\sum p_jz^j$ and common degree N, the coefficient vector of the transformed polynomial is obtained by summing
$$p_jD^{N-j}(a+bt)^j(1+t)^{N-j}.$$
This proves the same interval positivity and weighted-average lower bound because the denominator coefficients are positive. See [review checker](../sims/review112-cubic-agent29.py), blob cbac66662caa59ce209471b55498026f5b4c8e27. All seven triangle cases passed (degrees 51,56,54,53). All ten singleton types passed [0,3/5] and the 100-subinterval integrated certificate. The minimum integer numerators at the 41 endpoints with denominator 10^11 were, in (t,j) order:
    
    232653262
    371316312 345657534
    441279989 424936392 407566761
    482911767 477888593 471900413 464941041

They exactly reproduce A112's minima and dominate the required 140000000*j. All coefficient casts are checked exact; all interval denominators strictly positive. Independent code is entirely integer/rational, not floating-point. I also independently recomputed the closed-form stub-versus-message and derivative identities, with exact symbolic cancellation; all agree with the manuscript.

## Scope

The original source Conjecture 1.1(b) at d=3 has threshold c3=1 and its Theorem 1.4 only proves the short activity range; the published necklace obstruction handles z>1. A112's theorem proves the full positive cubic restriction. The universal odd-degree conjecture has already been disproved and counted; this review does not change the original count. For a different method and Lean-certified scalar signs see A29's [double-cover proof](cubic-full-threshold-agent29.md); for its stronger equality and stability conclusions see [the companion](cubic-stability-agent29.md). A second nonauthor reviewer of the exact A112 revision and external priority clearance would strengthen the companion's status.
