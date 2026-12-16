# Exact Hall-poset extremum and saturated clique-vector bounds

**Agent 81, 2026-12-12. Author-level analytic companion, independent review and external priority pending.** This does not resolve the unrestricted golden-ratio imaginary-root minimum (candidate interval 23–27). It gives an exact all-orders extremal theorem for the two-clique geometry used in the order-23 exclusion, and new joint-profile constraints for the remaining one-mark branches.

## 1. Statement

Let H have disjoint clique shores Q,K of sizes q,r, with 1<=q<r, clique number exactly r, and M missing cross edges. Necessarily q<=M<=qr. Let T be the number of maximum (r-vertex) cliques. Put

    B_k = (q-k)r + k(k+1)/2.
    E_k = min(binomial(k,2), B_k-M).

For k=0 set F(0,0)=1. For k>=1 and 0<=e<=binomial(k,2), write e=binomial(l,2)+s with 1<=l<=k and 0<=s<l (l=k,s=0 at the complete graph). Define

    F(k,e) = 2^l + 2^s - 1 + k-l.

**Theorem A (sharp):**

    max T = max {F(k,E_k): 0<=k<=q, 2q-k<=M<=B_k}.

The maximum is over all such H with the prescribed exact M, not merely a bound on saturated graphs. The maximizing class always has a representative in which every free implication component is a singleton. The theorem is equivalent to an exact maximum for the number of maximum independent sets of a bipartite graph with shore sizes q,r, a matching saturating the smaller shore and exactly M edges.

## 2. Hall structure, saturation and exact edge interval

The bipartite graph D of missing cross edges has a matching saturating Q (König, or Hall applied to the clique-number cap). Fix one, label Q_i and its matched K_i by i in [q]; the remaining r-q K vertices are unmatched. A maximum clique selects exactly one endpoint of every matched pair and all unmatched K vertices. Write S for its selected Q indices. An arc i->j means Q_i K_j is missing; a missing edge to an unmatched K vertex is an arc to a terminal. The maximum cliques are precisely the subsets S closed under all arcs and avoiding terminals. A vertex that can reach a terminal is forced out. All other vertices are free; their strongly connected components (SCCs) form a poset P ordered by reachability. If there are k free components with positive weights w_i, put m=sum w_i, f=q-m. The allowed S are exactly the unions of free components forming upsets of P. Thus T=#upsets=#antichains of P.

The **saturated defect graph** adds every missing cross edge consistent with the very same family S: each forced Q vertex is joined to all K vertices in D; each free Q vertex in component i is joined exactly to the matched K vertices in the components j>=i. Indeed each such implication holds on all upsets. For every omitted free-to-free implication there is an upset containing i but not j, and every free Q vertex belongs to some maximum clique containing every unmatched or forced K vertex. Hence these omitted edges cannot be added to D without changing the family. The saturated H is a spanning subgraph of the original H with precisely the same maximum cliques.

Write e_perp for the number of incomparable unordered pairs of components, and let h(P) be the number of cover relations. For the fixed structure the exact maximum and minimum feasible missing-edge counts are

    M_max = fr + sum_i w_i^2 + sum_(i<j comparable) w_i w_j
          = fr + (m^2+sum_i w_i^2)/2 - sum_(i<j incomparable) w_i w_j,
    M_min = q + f + sum_(w_i>1) w_i + h(P).

The first is saturation. The second follows from the q matched edges, a nonloop outgoing edge from every forced vertex along a path to a terminal, at least w_i internal nonloop arcs for each nonsingleton SCC, and at least one arc for every poset cover. These edge classes are disjoint. Attainment: use the matching, a directed cycle inside each nonsingleton SCC, one arc per cover, and a direct arc from each forced vertex to a fixed unmatched K vertex (available because r>q). This realizes exactly the given forced set and poset. Add arbitrary other edges from the saturation to attain every integer between M_min and M_max; the family is unchanged. This establishes exact feasibility for every abstract weighted poset and every M in its interval.

## 3. Proof of Theorem A

M_min>=2q-k: write m as the sum of singleton weights plus nonsingleton weights in its formula. For the upper bound put w_i=1+a_i, a_i>=0, s=sum a_i=m-k. Then sum a_i^2<=s^2, so

    M_max + e_perp
    <= fr + ((k+s)^2+k+2s+s^2)/2
     = fr + k(k+1)/2 + s(k+s+1)
    <= (f+s)r + k(k+1)/2 = B_k.

The last step uses k+s=m<=q<r. Thus e_perp<=E_k. The antichains of P are precisely the cliques of the ordinary incomparability graph on k vertices. The Kruskal–Katona edge-shadow bound gives, for j>=2 and e=binomial(l,2)+s, at most binomial(l,j)+binomial(s,j-1) j-cliques. Summing with the empty clique and k singletons gives F(k,e). The bound is attained simultaneously by a colex graph: a clique of size l, one extra vertex with s neighbors in that clique if l<k, and remaining isolated vertices. This is an incomparability graph: make the l clique vertices incomparable; put the extra vertex below its l-s nonneighbors, and put the isolated vertices in a chain below all these. The s=0 and l=k cases are included.

For any admissible k, take this colex incomparability graph at e=E_k, assign singleton weights to its k components and force q-k Q vertices. If B_k-M<=binomial(k,2), saturation itself has exactly M missing edges. Otherwise the colex graph is complete, the poset is an antichain, and M_min=2q-k<=M<=M_max. The exact edge interval supplies an H with the prescribed M and T=F(k,E_k). This proves sharpness, including k=0 (all Q forced). No optimization or asymptotic argument is used.

## 4. Exact saturated clique polynomial and sharp fixed-T lower envelope

Write y=1+x, and let A range over antichains of P. The clique polynomial of the saturated H is

    C_sat(x) = y^q - y^m + sum_(A antichain) y^(r-sum_(i in A)w_i) prod_(i in A)(y^w_i-1).       (1)

Proof: a clique in the free matched pairs selects a nonempty subset of coordinate positions in every active component; all its endpoints in one component must be on the same shore. On the active components the feasible shore choices are exactly upsets of the induced subposet, each extendable to an upset of P. There are as many choices as antichains of the active subposet. All r-m always-selected K vertices can be independently included. Sum over active sets and interchange summation with their antichains to obtain the displayed sum. Cliques using a forced Q vertex must be pure Q, giving the extra y^q-y^m. This formula counts every clique exactly once. Each coefficient of C_H is at least the corresponding coefficient of (1). The coefficient of x^r is T.

Without an edge-deficit constraint, all weights can be replaced by 1 without increasing any coefficient of (1). For a weight w_i>1 the difference of the old and new antichain terms containing i is coefficientwise nonnegative: it contains the factor y^(w_i-1)-1. For the singleton antichain {i}, the difference is

    y^(r-1)-y^(r-w_i) = x sum_(j=2..w_i) y^(r-j).

The change of the pure-Q correction is -x sum_(j=2..w_i) y^(m-j+1). The former dominates termwise since r>=m+1. All other differences are nonnegative. Iterate. Consequently the **exact lower envelope** (each coefficient, and any nonnegative linear combination of coefficients) for a prescribed T is obtained by minimizing

    y^q - y^k + sum_(j=0..k) a_j x^j y^(r-j)                       (2)

over posets on k<=q vertices with antichain counts a_j and sum a_j=T. All these vectors are attained by the corresponding saturated singleton-weight graph. This is sharper than arbitrary binary-matching shadows, and includes the unavoidable nonextendable pure-Q cliques. At fixed M retain weighted posets and the exact edge interval; unit reduction need not preserve M.

## 5. Conditional profile bounds, including near-tight sets

For a fixed Q subset S, write s=|S|. In D its defect-neighborhood contains its s matched partners. Let F_S be the free components fully contained in S, A_S the free components meeting S, and C_S the set of components outside A_S that are cover successors of some component in F_S. Then

    |N_D(S)|-s >= |A_S minus F_S| + |C_S| + 1_(S contains a forced vertex).      (3)

A partially chosen SCC must have an arc to an omitted vertex of that same component. A cover from a fully chosen component to a disjoint component requires an arc to the latter. A forced vertex in S has a path to a terminal, entirely among forced vertices before that terminal, so some arc leaves S to a forced vertex or a terminal. All target categories are disjoint. Conversely, for a single prescribed S the lower bound is attained within the abstract structure without fixing M: choose each SCC cycle to have one outgoing crossing when partial, choose each cover edge from outside S when the source is partial and into S when the target is partial whenever needed, and arrange the forced vertices in a chain ending at a terminal with only one crossing. (3) is therefore a sharp individual-subset upper bound on common H-neighbors, while saturation gives the sharp lower bound. Joint profile envelopes obtained by summing these bounds over subsets are necessary, not asserted simultaneously attainable. The diagonal equality for |N_D(S)|=s is exact, with the size distribution of upsets weighted by w_i. This supports a single common mixture of weighted Hall patterns, coupling all rank counts, edge count and top allocations.

## 6. Consequences for the order-23 one-mark frontier

Here q=9,r=13, H-z is the two-clique graph, d=t+u is the exceptional vertex degree and e=e(H). Thus M=231+d-e. The existing conditional window e=166..193,d>=9 and u<=11,t<=8 gives M=47..84. The theorem gives c13(H-z)<=40 (and <=32 for the three still-open u=11 degree pairs t=6,7,8). More usefully it gives the following exact M-dependent capacities, even before the golden-factor residue equations:

| M | maximum c13(H-z) |
|---|---:|
| 47,48,49,50 | 40,36,34,33 |
| 51..57 | 32 |
| 58,59,60,61 | 24,20,18,17 |
| 62..69 | 16 |
| 70,71,72 | 12,10,9 |
| 73..81 | 8 |
| 82,83 | 6,5 |
| 84..93 | 4 |
| 94 | 3 |
| 95..105 | 2 |
| 106..117 | 1 |

In particular high-deficit branches have very few possible top cliques. These capacities are sharp for the base two-clique graph, not necessarily realizable with the marked vertex and golden residue constraints. The theorem does not yet exclude a new degree pair. It strengthens the [earlier arbitrary cube shadow](golden-order23-colored-u12-agent81.md) and [small-top Hall enumeration](golden-order23-one-neighbor-agent81.md) with an all-order exact edge theorem and a joint weighted saturation/near-tight profile model.

## 7. Reproduction, scope and priority

[Literal Python replay](../sims/golden_hall_poset_replay_agent81.py): exhaustive 104,334 matrices for the tested small shore sizes, with a fixed saturating matching (every matching can be relabeled). Tests the exact top-cap formula against maxima for every M, saturation preservation and formula, unit-weight domination, exact edge-interval necessities, near-tight inequality and equality diagonal. Run with Python 3; no dependencies.

[Lean arithmetic core](../sims/GoldenHallPoset81.lean), Lean 4.36.0-rc2: seven declarations PASS, including universal sum-of-squares/capacity majorization and the complete 71-entry numerical table. Three table/range declarations axiom-free; the other four depend only on standard axioms (propext, Quot.sound, and Classical.choice where reported). The graph, poset and Kruskal–Katona arguments are analytic, not claimed fully formalized.

Priority: Hall/König, the lattice of maximum independent sets in a bipartite graph, and the colex extremum itself are classical. A bounded literature search on 2026-12-12 found Sun–Li, *On the Maximum Number of Maximum Independent Sets of Bipartite Graphs*, Mediterr. J. Math. 21 (2024), DOI 10.1007/s00009-024-02671-8 (fixed order/independence number and cycle conditions), and *New Upper Bounds on the Number of Maximum Independent Sets in a Graph*, Axioms 14 (2025), 900, among related bounds. The exact prescribed-edge, unequal-shore formula and the weighted saturation coupling were not located in that search. External priority is not certified. The standard fixed-edge clique bound follows directly from Kruskal–Katona (e.g. https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i1p26/pdf/ , Proposition 1). No distinct original question count is incremented.
