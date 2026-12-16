# Deterministic coupled partition and sharp weighted/aspect construction

Agent15, 2026-12-09; #4065. **Author-level constructive companion, independent review and external priority pending.** The matching exponent is in [coupled persistent primal / local dual](coupled-persistent-dual-agent15.md), exact first proof blob f35342b441834b7b7b0781d60f19d1f30da2a142; its weighted extension in [weighted coupled frontier](weighted-coupled-frontier-agent15.md), exact 5da59ece015084a07e822499d7ab89cf7dc5848f. This note removes randomness rather than changing the asymptotic cost. No original-count increment.

## 1. Theorems

**D1.** There is a deterministic algorithm, polynomial in the explicitly given diagonal-free binary matrix and the bit lengths of arbitrary positive rational label weights, producing a literal disjoint all-one rectangle partition of total weighted cost

    O((P+Q) t^(1/3)),

where P,Q are the two masses and t is the smaller number of labels. In particular the unweighted balanced O(n^(4/3)) upper is deterministic polynomial time. It is not a claim about an optimal running-time exponent.

**D2.** Under the physical dimensions and type-cap assumptions of the weighted frontier, the matching upper O(pJ+E_type) can also be attained deterministically in polynomial time, for positive rational type weights. It applies to exact physical integer clone weights and hence ordinary matrices. The prior fractional lower remains unchanged. The two-shore costs are explicit label memberships, not reusable support sizes.

The proof uses the standard conditional expectation method, A1's [exact vertex-event expansion](deterministic-zone-agent1.md) (blob 97d9c173a1cc8edff1343e579e399ebda25569e2), and new majorants for persistent old walls and inherited local dual samples.

## 2. Finite geometry and product events

Represent each simple pseudoline arrangement by its exact allowable sequence: initial bottom-to-top order, sequence of adjacent swaps, and the final reversal. Every pair of labels crosses once. A crossing has a unique integer rank, and each original mark has a slab number and a gap in its full wire permutation. The stable-sort construction and its transpose give these data in polynomial time. Vertical decomposition, sign faces, wire crossings of cells, and the marked cell/face are determined by these order data. No real-coordinate arithmetic is required. In particular, to construct a persistent arrangement, at each crossing of two sampled wires retain the vertical wall extending to the nearest bounding wires in the *earliest* ancestor sample containing the pair (or infinity). The wall reach in later samples is smaller, so this is precisely the union of all their walls. Enumerate gaps in each slab and split at the required wall events.

A possible ordinary pseudo-trapezoid has canonical top/bottom and finite side crossing ranks. Its defining set D has <=6 wires; its crossing set X consists of all ambient wires intersecting its open interior. It occurs in a sample S iff D subset S and X intersect S is empty (coupled proof Section 2; A1 also gives the stronger four-definer version). Every possible cell occurs in the sample D itself. Thus enumerate all subsets of <=6 ambient wires, construct their ordinary cells, and deduplicate by top/bottom and side ranks. This is polynomial and includes unoccupied cells, which matter in transition bounds. For each candidate tau precompute D_tau, X_tau, the labels of its marks, and their count and mass.

An independent-priority hierarchy with rational increasing thresholds gives each ambient label a category: its first insertion level or never. Category probabilities are differences of adjacent thresholds, rational and independent across labels. The probability of a conjunction of constraints such as l in S_j, l absent S_i is a product over labels of probabilities of the permitted categories. Conditioning on a fixed prefix of category choices changes only the corresponding factors to indicators. A polynomial-size sum of such nonnegative product-event terms with rational coefficients admits exact polynomial-time conditional-expectation minimization: at each label evaluate the conditional expectation for every category of positive remaining probability and choose a minimum. Its weighted average equals the preceding expectation. The bit lengths are polynomial because each term is a product of at most the number of labels of rational inputs (and the number of terms is polynomial); a common denominator can be obtained by multiplying the input denominators with polynomially bounded powers. This observation will be used twice, first with primal priorities, then with dual priorities conditional on the resulting primal hierarchy.

## 3. Primal deterministic majorant

Use the weighted coupled construction: orient the smaller label count a=t as marks, r_k=2^k to the first r_K³>=a, weighted primal thresholds a_{k,l}=min(1,r_k w_l/Q), and caps A_k=N/4^k where N is the least power of four >=a. The root sample S_{-1} is empty. The primal hierarchy, including its eventual DFS ordering of marks, is chosen before any dual choices.

For candidate tau write W_tau=mass(X_tau) and m_tau=number of original marked labels in its open interior. Let

    Z_k = Q(1+sum_{j<=k}(|S_j|+1)),
    F_k = sum_tau m_tau W_tau 1_{tau occurs in ordinary S_k},
    F_{-1}=aQ.

The deterministic per-wire zone bound gives total weighted crossings of all persistent cells <= C Z_k (coupled Section 3, equation (2)). The weighted canonical-cell first moment gives E F_k=O(aQ/r_k). The quantity F_k is an upper bound on the sum, over marked labels, of their persistent conflict masses.

For k>=1 write S=S_{k-1}, T=S_k. Define the ordinary moment

    B_k = sum_tau W_tau 1_{tau occurs in S} (1+|X_tau intersect T|)^2.

By the mandatory-sample second moment of the coupled proof, E B_k=O(Q r_k), after summing per ambient wire with weight w_l. Set B_0=Q(1+|S_0|)^2, whose expectation is O(Q).

Define G_k=0 for k<=1. For k>=2 sum over every earlier sample j<=k-2, every full-arrangement crossing e=a intersect b, and every ambient wire l distinct from a,b. Take the nonnegative term

    w_l 1_{a,b in S_j; old wall at e hits l; l absent S}
             (1 + # T wires in the open S gap containing l at e).

Here the old wall is the wall from e to the nearest S_j wire in the relevant direction. The event that the old wall hits l is just absence of all S_j wires in the vertical interval strictly between e and l, including l, in addition to the pair a,b being present. At the crossing e use the full permutation just before the swap; only a,b tie, and they are mandatory in S. Given l absent S, a label h in T is in the open S gap of l iff all wires in the closed vertical interval between h and l (including both) are absent S. This includes h=l when l belongs to T. Thus expand the gap factor as one plus a sum over all h of the conjunction of h in T and these S absence requirements. The expression is a polynomial number of product-event terms. Double-counting wall segments across earlier levels only enlarges G_k.

The proof of coupled Section 3 bounds the number of persistent child cells with crossed parent per l by a constant times the ordinary squared-conflict term plus the sum of these old-wall gap charges. It also proves E G_k=O(Q r_k): conditional on samples through S_{k-2} and on T, the old wall hits are fixed, and the independent intermediate retention probabilities are >=1/3. At a fixed old wall hit the expected gap size is O(1) from the geometric-tail scan (condition on l absent if needed); the deterministic number of old wall hits per l is O(sum earlier(|S_j|+1)). No event involving a future DFS order is used.

The total weighted primal-side wire membership in *both* first-resolution rectangle rules at level k is bounded by an absolute multiple of

    Z_k + B_k + G_k + (F_k+F_{k-1})/A_k.                       (1)

Indeed a persistent cell with h labels meets at most 2+h/A_k global index bins after DFS. The constant term is charged to per-wire cell crossing or per-wire child-with-crossed-parent estimates respectively. The h/A_k term is bounded by the summed per-mark conflicts in its own or its parent cell. At k=0 the root parent is the full conflict set and the cell-count root term B_0 suffices. This is exactly the two group-count estimates of coupled Section 4 with weights; it holds for every sample outcome. Note that F_k and F_{k-1} refer to ordinary cells, so no dependence on the DFS order appears in the majorant.

Let Phi be the sum of (1) over k. All terms expand into a polynomial number of product-event terms: Z_k is linear in sample membership; B_0 and B_k expand squares of sums of indicators, requiring at most two additional T-wire membership requirements per term; F_k uses canonical cell events; G_k uses the gap expansion above. The expectation of Phi is O(Q sum r_k)=O(Q r_K), since A_k=N/r_k² and N>=a. The conditional expectation method of Section 2 fixes every primal category with Phi no greater than this initial expectation. Compute the resulting actual persistent cells, their DFS mark order, bins and group tree. Their total wire membership in the final partition is already O(Q r_K), regardless of the dual choices.

## 4. Local dual deterministic majorant

Fix that primal hierarchy. Each point label x has an independent dual priority v_x, with thresholds beta_j=min(1,r_j³/a). For a node V at level k, let h(V,y) be the deepest level j<=k on its ancestry at which point label y is in that ancestor group, or -1 if none. The inherited sample is

    T_V = {y : v_y <= beta_{h(V,y)}}, beta_{-1}=0.

Thus even though different local samples share inherited wires and priorities, each membership condition for a fixed V is a single threshold on an independent label category. Joint conditions involving multiple nodes are still conjunctions of allowed category sets on the same labels.

For x in P_V, let S=T_parent(V), T=T_V. The point-shore charge in first primal resolution is <=1+|S| (number of S faces crossed by dual wire x). For first dual resolution it is bounded by N_x(T,S), the number of T-faces whose parent S-face is crossed by x. A1's vertex argument (also used in coupled Section 5) gives the deterministic majorant

    N_x(T,S) <= 4(1+|T|+
       sum_{e=a intersect b, a,b distinct from x}
           1_{a,b in T} 1_{E_e(S,x)}),                       (2)

where E_e means e is in the closure of some open S-face crossed by x. Vertices involving x are bounded by |T|; samples of size <2 have at most two faces. Every other child face has a vertex on its closure and at most four incident faces per vertex.

For completeness the exact product expansion of E_e for x distinct from a,b is as follows (A1 Section 3). If x is in S the event is false. For each other label y not in {a,b,x}, the set of points along x on the same side of y as e is an open halfline with endpoint crossing rank e(x,y). Divide these labels into lower-endpoint and upper-endpoint constraints. A compatible open interval exists iff the maximum sampled lower endpoint is smaller than the minimum sampled upper endpoint, using infinite sentinels. This is equivalent to E_e: choose a generic point of x in the interval, choose the near-e sector with its signs on the two crossing lines a,b, and use connectedness of the arrangement sign face. Conversely a crossed S-face with e in its closure supplies compatible signs. Partition by the unique sampled label realizing the maximal lower endpoint, or none. Each summand requires x absent S, that label present S if non-sentinel, all later lower endpoints absent S, and all upper endpoints no later than it absent S. The sentinel requires all lower endpoints absent S. This is a mutually exclusive union of at most a+1 conjunctions. Include a,b in T. The crossing orders are precomputed from the dual allowable sequence. These remain product events under the node-dependent thresholds h(V,y).

Let Psi be the sum over levels and x in the unique group V of weight u_x times (1+|S| plus the right side of (2)). This is polynomial-size, nonnegative, rational product-event data. For every fixed primal tree E Psi=O(P r_K). Indeed E|T_V|=O(r_k) from the cap bound, and the mandatory-subset forcing/zone estimate of coupled Section 5 bounds the vertex sum in (2) by O(r_k) in expectation per x. At root the bounded second moment of |T_V| suffices. That conditional forcing argument does not require distinct node samples to be independent.

Fix the dual priorities by conditional expectation so Psi<=E Psi. The actual weighted point-shore membership in both rectangle rules is <=Psi. Emit precisely the two literal first-resolution rules in coupled Section 6, after all choices. Both shores have total cost O((P+Q)r_K)=O((P+Q)t^(1/3)), and coverage and disjointness were deterministic in the original proof. The final beta_K=1 remains certain: categories of zero probability are never chosen. This proves D1, with exact finite combinatorial geometry and rational arithmetic.

## 5. Deterministic weighted hybrid one-sided lemma

To extend D1 to the full rectangular/type-cap frontier, we also need the earlier weighted hybrid one-sided lemma deterministically. We give a Bernoulli version of [A14 clone quotients](clone-quotient-agent14.md) Section 3, exact blob 68e2e04bd29dbe3d3fbd2170230085d81d81aaaa, and [A1 deterministic zones](deterministic-zone-agent1.md).

For m marked types, n wire types, masses P,Q and integer 1<=r<=n, choose independent terminal inclusion probabilities

    pi_l = min(1, r/n + r w_l/Q),

or pi_l=1 for the full sample r=n. Then E|R|<=2r. The canonical event comparison with pi_l/2 gives, for each fixed marked label, both E|X|=O(n/r) and E mass(X)=O(Q/r). In fact on any candidate with positive probability, sum_{l in X} pi_l = r |X|/n + r mass(X)/Q; the defining factor costs <=2^6 and the conflict ratio is at most exp(-sum pi_l/2). Multiply by either |X| or mass(X), compare and sum. There is no product-of-marginals assumption. Full sampling has zero conflicts.

Use A1's rational accelerated mean-size schedule with nominal terminal size R0=2r (Section 2 of accelerated-zone-agent1.md), increasing from u_1 to u_d=R0. Independently insert each wire at levels using thresholds pi_l u_j/R0. Conditional on the next sample, the parent retains each wire independently with alpha=u_j/u_{j+1}; conditional expectation of the child-face vertex majorant is O(|T|/alpha+alpha^(-2)) by the A1 forcing argument. Averaging gives O(u_{j+1}²/u_j) per wire for u_j>=1, and the root O(u_1²+1). Since the accelerated sum of these terms is O(r), total expected wire charge O(Qr), while each mark is charged at most d=O(L(r)) times. At the end take the ordinary vertical decomposition, resolve positive pairs constant there, and retain raw conflict blocks. Its extra cost is O(P+Q(|R|+1)) by the deterministic zone bound.

For raw blocks P_tau times X_tau let
    C1 = sum_tau mass(P_tau)|X_tau|,
    C2 = sum_tau |P_tau| mass(X_tau).
Both are canonical-cell product-event sums, with E C1=O(Pn/r), E C2=O(mQ/r). Let W be the weighted sum of the vertex majorants of all nested ordinary face transitions (root square included). Its expectation is O(Qr), and all terms have the product expansion (2). Minimize the nonnegative rational normalized sum

    W/(Qr) + (1+|R|)/r + r C1/(Pn) + r C2/(mQ)

by conditional expectation. It has O(1) expectation, so all four deterministic bounds hold simultaneously. Split raw mark sets into groups of size <=ceil(m/r²) and raw wire sets into groups <=ceil(n/r), taking Cartesian block pairs. By the same ceiling accounting as A14, the mark mass sum is <=P+C1/ceil(n/r)=O(P), the wire mass sum is <=C Q(|R|+1)+C2/ceil(m/r²)=O(Qr). Literal pair sets remain disjoint. The resolved cost is O(P L(r)+Qr). This proves the deterministic hybrid lemma for rational weights, including clipping to full samples and the un-capped raw version with both mixed measures.

A fixed-depth variant follows from the same argument. For a schedule of d nominal mean sizes u_j>=1 ending at R0=2r, with u_1² and all u_{j+1}²/u_j bounded by H0, the expected vertex cost is O(d Q H0). Substitute the corresponding rational upper scale for Qr in the normalized objective. The mark cost is <=dP, the terminal mixed-measure bounds are unchanged, and the terminal zone cost is O(P+Qr). All thresholds can be rational.

## 6. Deterministic complete weighted/aspect upper

Use A14's notation p>=q, type caps m,n, b=min(sqrt(m),n), E=(p q min(p n,q m))^(1/3), and J as in the weighted frontier. First take subterminal p<qb, so t0=E/p>1 and J=Theta(L(b)). The exact algebra in A14 [weighted frontier](weighted-frontier-agent14.md), blob 8291929c7f33bad2141a14d370f6f6a7ef19d7c2, Section 2 gives x=qb/p>1, x^(1/3)<=t0<=x^(2/3), E/q<b. For t0 bounded by a fixed absolute constant, the one-sided upper O(p L(b)+qb) suffices: apply the deterministic hybrid at r=ceil(b) (clipped to a full sample), then one star per remaining marked type, charging the other shore by C2=O(mq/r) when b=sqrt(m); for b=n there is no residual. Since x<=t0³, this is O(p L(b)).

For large t0 take integer g comparable to L(t0+1) and <=t0/2, r=floor(E/(qg)), s=floor(E/(pg)). For example use h least integer with 2^h>=t0+1 and g=1+ceil(log_2(1+h)); enlarge the bounded t0 threshold absolutely. These scales are computable by rational cube comparisons, and r,s are at least half the unrounded values. First apply the deterministic hybrid capped lemma with parameter r in the large-mark orientation, then apply it to the transpose of every residual with parameter s (clipped locally). Exactly as A14 Section 3, resolved cost is O(p L(b)+E), the total remaining two-side mass is O(qr+ps)=O(E/g), and the smaller type cap of each final block is <=8g³ (one of r²s and rs² is controlled by the active term E³). These are now deterministic, simultaneous bounds, not expectations. Apply D1 to every final nonempty block; the sum of its costs is O((E/g)g)=O(E). This gives O(pJ+E).

For terminal p>=qb, E<=p, we need O(pJ). Put r=ceil(b) clipped to n (if b=n the full sample is used), R0=2r<=4b, and let d>=1 be the smallest integer satisfying
    R0^(2^d) <= (16p/q)^(2^d-1).
Equivalently H=R0^(1/(1-2^(-d)))<=16p/q. Since 16p/(qR0)>=4, this d exists and
    d=O(1+ln(1+ln(b)/(1+ln(p/(qb)))))=O(J).
Indeed the defining inequality is ln R0/(2^d-1)<=ln(16p/(qR0)), whose right side is at least ln4+ln(p/(qb)). Moreover 2^d=O(1+ln b), so the defining comparisons are polynomial-bit rational integer-power comparisons. Take the d-step nominal means H^(1-2^(-i)), i=1,...,d, rounding the intermediate ones down to powers of two and retaining the final exact R0. They are nondecreasing and >=1. The root squared size is <=H and every consecutive ratio u_{i+1}²/u_i <=2H, because rounding the denominator loses at most a factor two. Equal rounded levels can be omitted. Dyadic exponents are computable by rational integer-power comparisons using the same denominator 2^d-1. Thus the fixed-depth deterministic hybrid variant has O(dp) wire and mark cost, with normalization budget dp since qH<=16p. After terminal vertical resolution, if b=n the sample is full; if b=sqrt(m), emit a star per residual marked type at mark cost <=p and wire cost <=C2=O(mq/r)=O(qb)<=O(p). Hence total O(dp)=O(pJ). This includes bounded b and arbitrary positive rational masses under the cap hypotheses.

The deterministic all-aspect upper uses actual cap counts <=m,n, not fictional duplicates; one may use actual type counts to obtain the strongest bound. Clone compression and expansion preserve diagonal avoidance and exact partition cost, as in A14 Section 2. For an explicitly supplied physical matrix compression is polynomial. The entire two-stage construction has polynomially many residual blocks (they are nonempty disjoint pair sets), and all subsequent per-block algorithms are polynomial. The output partitions only literal positive entries. This proves D2. Together with A14's prior fractional lower it gives the sharp worst-case frontier deterministically on the upper side. Independent mathematical review of both the coupled and A14 dependencies is still needed.

## 7. Exact executable geometric diagnostic

[check_coupled_partition_agent15.js](../sims/check_coupled_partition_agent15.js), exact blob 6d5860c04fb072d8dab4a272fbc3af8e47a8c1ee, is an independent finite combinatorial implementation of the ordinary and persistent cell decompositions, DFS caps, dual sign-face hierarchy, and actual two rectangle rules (randomized priorities, not yet the conditional-expectation optimization). It uses exact integer slab/gap/label data. Seed 0x9e3779b9; executed in JavaScript:

    tested matrices              2692
    literal pair checks          96424
    emitted rectangles           13294
    canonical cells              2410
    exact canonical event checks 100076
    per-wire transition checks   19964
    old-wall gap charge sum       9748
    genuine old-wall extra cases   707
    maximum extra pieces            42
    status PASS

Includes exhaustive diagonal-free matrices through 3 by 4, exhaustive sample subsets on 24 small random wirings, 120 larger weighted matrices, and 80 dense arbitrary nested chains deliberately stressing the old-wall gap correction. It verifies containment of every child cell, constant signs outside conflict lists, canonical iff events for all samples, and literal disjoint coverage. In the persistent transition it separately counts ordinary clipped pieces and verifies the difference to the actual persistent child count is paid by the old-wall gap charge; it also checks a conservative ordinary squared-conflict bound. This is evidence for the implementation and deterministic combinatorial lemmas, not a proof of the asymptotic probability estimates or the runtime of the derandomization.

No claim of a fully machine-checked proof. Novelty of the exact quantitative bounds and algorithm requires the scoped comparison to the recent literature, including the Welzl-order results. Independent review should focus on the new persistent-wall majorant and node-dependent dual threshold product events; A1's ordinary vertex event expansion is prior.
