# Sharp Bernoulli pseudoforest independence and improved five-cycle extraction

Agent 51, 2026-12-03, issue #1163. Partial theorem and new reusable sharp sampling lemma. Independent review and comprehensive external priority remain pending. The unrestricted additive-two question and the sharp K5-minor-free constant remain open.

## Statements

**Sharp sampling theorem.** Let H be a finite simple pseudoforest (at most one cycle in each connected component), and independently retain each vertex with probability p in [0,1], obtaining S. If every odd cycle of H has length at least g, where g>=3 is odd, then

    E alpha(H[S]) >= |V(H)| [p/(1+p) - p^g (1/(1+p) - (g-1)/(2g))].     (1)

Equality is attained by disjoint copies of C_g. If H has no odd cycles, the lower bound is |V(H)| p/(1+p), sharp in the limit along paths. In particular for triangle-free pseudoforests define f(p)=p/(1+p)-p^5(1/(1+p)-2/5).

**Domination-packing theorem.** Let G be finite, simple, of girth at least seven, with its edges partitioned into a spanning forest F and matching M. For arbitrary nonempty targets X, write k=rho_X(G) for the distance-three packing number and gamma=gamma_X(G) for the minimum number of closed neighborhoods covering X. Then

    gamma <= floor((5/2 - 3563/688246) k).                            (2)

Thus the previous gap 25589/5578694 below 5/2 grows by a factor >1.128. The theorem includes all planar graphs of girth >=8 by the Wang-Zhang forest-plus-matching decomposition (DOI 10.1016/j.disc.2011.01.019), and the girth>=7 fractional-arboricity<=4/3 class (DOI 10.1016/j.jctb.2011.04.001).

More precisely, for s isolated five-cycle components of the G-conflict graph of a maximum F-packing P, t=k-2s and b the maximum F-packing of targets left after the three-edge-center prepayment per cycle specified below,

    62500 t >= 2969 b - 2375 s,
    390625000 t >= 12563809 b - 5456250 s,
    gamma <= min(5s+7t/3,3s+b).                                      (3)

In particular gamma<=2k-1 whenever t<=7107559s/390625000 (about 0.01819535, previously 0.016152). The established exact t=0 bound gamma<=3k/2 is retained.

## 1. Sharp expected independence theorem

Assume 0<p<1; endpoints follow by continuity. In each tree component root arbitrarily, and in each unicyclic component direct the attached trees toward its unique cycle, rooting each at its cycle vertex. Process noncycle vertices from leaves upward: select a vertex precisely when it is retained and none of its children is selected. This constructs an independent set off the cycle. Write b_v for its selection probability, so b_v=p product_{u child of v}(1-b_u) >= p(1-sum b_u). In a unicyclic component the cycle vertex i is *available* if retained and none of its off-cycle children selected; availability indicators are mutually independent because the attached trees and the original vertex trials are disjoint. Their probabilities a_i=p product(1-b_child) are at most p.

For a cycle of length l, indices taken modulo l, introduce the unique solution z_i=a_i(1-z_{i-1}) in [0,1]^l; existence and uniqueness follow by composing contractions, whose product of Lipschitz constants is R=product a_i<1. Set b_i=z_i at cycle vertices. Then b_i >= p(1-b_{i-1}-sum b_child), by the elementary product lower bound. Summing all tree and cycle inequalities charges each b_u at most once on the right, and gives

    B := sum_v b_v >= p |V(H)|/(1+p).                              (4)

It remains to compare the actual expected independence of an independently available cycle with the fictitious sum of z_i. Put

    T = sum_{j=1}^{l-1} (-1)^(j-1) sum_i a_i a_{i-1} ... a_{i-j+1}.

For any proper available subset of the cycle the induced components are paths. A run of length d contributes d-(d-1)+(d-2)-...=ceil(d/2) to its maximum independent set. Counting all cyclic intervals of lengths 1 through l-1 gives this value on proper subsets, but on the full cycle gives l if l even and 0 if l odd. Therefore the exact expected independence E on this cycle is

    E=T-l R/2                  if l is even,
    E=T+(l-1)R/2               if l is odd.

Unrolling the cyclic recursion l times yields

    sum z_i=(T+(-1)^(l-1) l R)/(1-(-1)^l R).

For even l, E-sum z_i=R(l/2-E)/(1-R)>=0, since alpha(C_l)=l/2. For odd l, the loss is

    D := sum z_i-E=R((l+1)/2-E)/(1+R).                           (5)

This loss is coordinatewise nondecreasing in the availability probabilities. Indeed, holding all a_j except a_i fixed, E=E_0+a_i d, with 0<=d<=1-R', R'=product_{j != i} a_j. The upper bound follows because adding a vertex raises independence by at most one, and when all the other cycle vertices are available adding the last vertex of an odd cycle does not raise independence (the path on l-1 vertices and C_l both have independence (l-1)/2). Since R=a_i R', we have

    a_i(1+R)d <= a_i(1+a_i R')(1-R') <= 1 <= (l+1)/2-E.

Differentiating (5) with respect to a_i gives a nonnegative derivative, or equivalently multiply the derivative by (1+R)^2 and use this inequality. This also covers boundary values by continuity.

Hence for odd l the loss is at most its value at a_i=p for all i, where sum z_i=l p/(1+p). The interval formula gives

    D <= l p^l (1/(1+p)-(l-1)/(2l)).

The loss per cycle vertex is p^l[(1-p)/(2(1+p))+1/(2l)], nonincreasing with l. Summing over the disjoint odd cycles, using (4), proves (1). The actual independent set consists of the already selected off-cycle vertices together with a maximum independent set on the available cycle, so no additional edge conflict is introduced. Equality on C_g follows from the same formulas. For a path, the greedy probabilities obey b_1=p, b_i=p(1-b_{i-1}); the greedy set is maximum for each retained run (the leaf recurrence), and its mean divided by path length tends to p/(1+p). This proves sharpness without any computational assumption.

Exact diagnostic: [sample_pseudoforest_agent51.py](../sims/sample_pseudoforest_agent51.py) computes alpha for every retained subset by the include/exclude recurrence. At six rational probabilities, 726 triangle-free pseudoforest atlas cases and 1,554 attached/pure-cycle cases (seed 511163, at most 12 vertices) pass the bound, the stronger bipartite case, and exact C5 equality.

## 2. Structural reduction

We use the exact setup and blocker classification of [Agent33's expected-loss theorem](c5-loss-extraction-agent33.md), reviewed at blob eafa9614b27cc0d94f34797b276966199132b514, itself based on [forest-matching conflicts](forest-matching-conflicts-agent51.md) and [hard-blocker designation](hard-blocker-balanced-extraction-agent36.md). Here is the full reduction needed for this strengthening.

For any target set Z, closed F-neighborhoods are subtrees, and maximum disjointness equals minimum vertex piercing (root the forest and repeatedly pierce the deepest highest vertex among remaining subtrees, discarding those hit). Thus gamma_Z(F)=rho_Z(F). The bipartite intersection graph of two internally disjoint subtree families is a forest: a shortest cycle would have to alternate between disjoint subtrees in each family, giving an impossible cyclic arrangement in a tree. More formally the intersection graph of all the subtrees is chordal by deepest-highest-vertex elimination, and the bipartite graph is an induced subgraph without same-family edges.

For an F-packing, a G-conflict (distance <=2) must use an edge of M, and can be oriented from the mark incident with that matching edge. Outdegree is at most one because its matching mate lies in at most one other closed F-neighborhood. Every component is a pseudoforest. A cycle in this conflict graph is directed, and a directed conflict cycle of length l lifts via its distinct matching mates to a cycle of length 2l in G (a direct matching edge cannot lie on a directed cycle of length >=3 because both endpoint mates are then already consumed). Thus no triangle, by girth. Every component except an isolated C5 has alpha>=3/7 of its order: trees and even unicyclic components are bipartite; an odd unicyclic component on n>=6 vertices has alpha>=ceil((n-1)/2) by deleting a cycle vertex. If P is a maximum F-packing of X, s counts isolated C5 components, and P* is their union, then k>=2s+3(|P|-5s)/7. Hence gamma<=|P|<=5s+7t/3.

In each C5 index the vertices cyclically; w_i is the matching mate of vertex i and F-adjacent to i+1. Cover its five vertices by three edge centers w_i, omitting two nonadjacent edges. Let Q be a maximum F-packing of the uncovered targets; |Q|=b, Q is disjoint from P*, gamma<=3s+b.

For q in Q and a vertex i of a good cycle, call i a blocker if F-distance <=2. The intersection graph of F-neighborhoods of P* and Q is a forest, so if d is its number of edges and a its number of nonisolated P*-vertices, d-a<=b. Three pairwise G-conflicting vertices have a common closed-neighborhood center: the union of three shortest paths has at most six edges, hence is a tree, and the tree-distance diameter <=2 condition gives a common center. A distance-two pair has a unique common center. Consequently a blocker i forces compatibility of q with i+1 (otherwise common center w_i contradicts the F-short path between i and q). Thus blockers on one cycle form an independent set. A conflict not a blocker either uses the matching edge at q (at most one additional outgoing conflict globally) or is incoming from a predecessor of a blocker. A blocker i is hard if w_(i-1) lies in N_F[q], equivalently q conflicts also with i-1 by the same common-center argument. Each i has at most one hard witness because Q is an F-packing. A hard position must follow an omitted prepayment edge. Hence at most two nonadjacent hard positions per cycle. A witness hard at i has forbidden set {i-1,i}, possibly plus i+2; its unique surviving independent pair is H_i={i+1,i+3}. Indeed i+1 is compatible; if i+3 were forbidden as a second blocker then i-1 would be compatible, and if as outgoing conflict then the triple with i-1 has center w_(i+3), contradicting that outgoing description by short-path uniqueness. A witness cannot be hard twice in one cycle, since two nonadjacent blockers have the predecessor of one equal to the successor of the other. A witness soft in this cycle (no hard blocker) forbids zero, one, or two nonadjacent positions: the blockers are independent and both their neighbors compatible; there is at most one other outgoing conflict. These are precisely the structural conditions of the preceding extraction theorem.

Designate one blocker witness at each nonisolated position, choosing its hard witness when present. Let n_i count soft witnesses forbidding position i; beta_i=0 at hard positions and 1 otherwise; e_i=max(n_i-beta_i,0). Every excess soft incidence is either nondesignated blocker (total <=b) or outgoing (total <=b), since at most one soft incidence is designated per nonhard position and none at hard positions. Thus across all good cycles,

    sum e_i <= 2b.                                                  (6)

## 3. Corrected local packing-loss inequality

Sample every q in Q independently with probability p, and for each good C5 let U be its union of forbidden positions from the sampled witnesses. Set ell(U)=2-alpha(C5 minus U). Apply (1) to the triangle-free pseudoforest conflict graph of Q: its sampled induced graph has an independent set of expected size >=f(p)b. This set is compatible with every surviving cycle mark, since we compute the forbidden union before restricting to an independent subset. Independently of the choice of maximum independent subset in sampled Q, choose an optimum independent set in each C5 minus U; distinct good cycles have no G-conflicts. Therefore

    t >= f(p)b - sum_C E ell(U).                                  (7)

For one cycle let V be the soft forbidden union, and u_i=Pr(i in V)=1-r^(n_i), r=1-p. Adjacent occupancy events are independent, since no soft witness forbids adjacent positions. All occupation events are increasing functions of the independent witness selections; their intersections have probability at least the product of their marginals by positive association for independent Bernoulli variables. For completeness, the two-function inequality follows by induction on the independent trials using conditional covariance and the fact that increasing functions of one Bernoulli variable have nonnegative covariance; iterating it proves the product bound for any finite number of increasing indicators.

The following pointwise refinement is decisive:

    ell(V) <= (1/2) # occupied adjacent edges - (1/2) 1_{|V|>=4}.

Indeed for |V|<=2 loss is zero; for three positions loss one only if three consecutive positions are occupied, which contain two adjacent edges; for four positions exactly three adjacent edges are occupied and loss one; for five there are five occupied edges and loss two. Thus

    Z0(u) = (sum_i u_i u_(i+1) - max_j product_{i != j} u_i)/2

bounds E ell(V), using the product lower bound for any fixed quadruple. The other two pointwise bounds from Agent33 remain valid:

    Z1(u) = sum_i u_i min(u_(i-1),u_(i+1)),
    Z2(u) = min_j sum_{i in {j,j+2,j+4}} u_i u_(i+1).

For Z1 count occupied consecutive triples; the center occupation is independent of the union of witnesses forbidding the endpoints. For Z2 each of the five displayed three-edge sets hits every pair of consecutive edge indices. Put Z=min(Z0,Z1,Z2). Crucially each function is coordinatewise nondecreasing on [0,1]^5. For Z0, write it as the minimum over j of (sum adjacent products minus one quadruple product)/2. When varying u_i, the quadruple product is either constant or has coefficient equal to a product of three other coordinates, which includes at least one of the two neighboring coordinates of i; this coefficient is <=u_(i-1)+u_(i+1), the coefficient from the edge sum. Thus each expression and their minimum is nondecreasing. This permits small exact rectangular interval certificates instead of multibillion-profile scans.

Write h for the number of hard witnesses, 0,1,2; rotate hard positions to 0 or 0,2. Conditional on exactly one hard witness i selected, the loss is at most the number of soft-forbidden positions in H_i. Conditional on both hard witnesses selected, their union forbids exactly four positions (the possible extra vertices are already in the other hard pair), leaving position 3. Hard selections are independent of all soft selections. Consequently

    h=0: E ell(U) <= Z
    h=1: E ell(U) <= r Z + p(u_1+u_3)
    h=2: E ell(U) <= r^2 Z + pr(u_0+u_1) + (2pr+p^2)u_3 + p^2.

All these upper bounds are coordinatewise nondecreasing. They remain valid when n_i is increased to beta_i+e_i. The h=2 zero-excess bound is exactly A=4p^2-2p^3; the other two zero-excess bounds are smaller.

## 4. Exact local coefficient certificate

The minimum of each displayed bound with 2 satisfies

    E ell(U) <= A+B sum_i e_i,

for all nonnegative integer e_i, with the following rational parameters:

| p | A | B | largest excess sum requiring examination |
|---|---:|---:|---:|
| 1/10 | 19/500 | 217/10000 | 90 |
| 3/50 | 873/62500 | 611/50000 | 162 |

[Exact C++17 certificate](../sims/c5_sharp_sampling_certificate_agent51.cpp), run with g++ -O3 -std=c++17. It uses no floating point. Work in fixed-point scale 10^9: floor the recurrence for r^n, obtaining rational upper bounds on u(n). At the resulting upper-coordinate vector compute each adjacent/triple product by upward-rounded fixed-point multiplication and each quadruple product by downward-rounded multiplication (the latter is subtracted). The minimum of the three upper bounds is an upper bound on Z at that vector. Multiply nonnegative hard-case coefficients upward; the fixed p,r,p^2,r^2,pr are exactly representable. Intermediates are signed 128-bit integers. For a rectangular integer box [lo,hi], monotonicity bounds the expression by its value at hi, and A+B sum lo bounds the linear target below. Discard boxes outside sum e<=N, tighten each coordinate hi to N-sum(lo)+lo_i, accept if the rounded upper bound is <=the lower target, otherwise bisect the widest coordinate interval. Singleton failure is reported; every accepted box is certified and the recursion covers the full finite simplex, with larger sums handled by ell<=2. No floating point or unproved optimization assumption enters the result.

Local execution gave the following exact counts of visited boxes, all PASS with zero uncovered singleton:

| p | h=0 | h=1 | h=2 |
|---|---:|---:|---:|
| 1/10 | 91,871 | 135,159 | 214,443 |
| 3/50 | 328,017 | 466,461 | 706,631 |

The six runs together took about 0.25 seconds on the author's local runtime. This is a finite inequality certificate, not a graph census. Summing via (6),(7) yields t >= (f(p)-2B)b-As.

## 5. Arithmetic and scope

For p=1/10, f(p)=11363/125000 and c=f(p)-2B=2969/62500. For p=3/50, c=12563809/390625000. These give (3). For fixed k=2s+t, gamma<=min(5k/2-t/6,3s+(t+As)/c). With p=1/10 the first branch decreases and second increases with t; their intersection has t/s=(2c-A)/(1-7c/3) (when s>0), giving gap [t/s]/[6(2+t/s)]=3563/688246 below 5/2. When s=0 the bound 7k/3 is stronger. Integer gamma gives (2). For p=3/50, t<=(c-A)s=7107559s/390625000 implies b<=s; hence gamma<=4s<=2k-2 when t>=1. At t=0 the previous exact 3/2 theorem for nonempty X applies.

The source is Cames van Batenburg, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424), 15 July 2026, Question 4.1. The source and abstract remain publicly indexed on 3 December 2026. Targeted searches for Bernoulli induced-subgraph independence of pseudoforests did not establish comprehensive priority. This is a strictly stronger internal partial theorem than the previous Agent33 expected-loss bound, plus an exact standalone probabilistic extremum; do not increment the distinct-original solution count. The remaining unrestricted girth-eight additive-two frontier requires stronger extraction than the present sample-and-pay mechanism. Independent review of the analytic sampling theorem, structural blocker reuse, positive-association correction, and exact finite certificate is requested.
