# Square interaction graphs: arbitrary many separated C4s

**Conditional analytic results.** Assume Cheng–Shen–Zhang Proposition 2.1 (the unmarked bipartite girth-at-least-six weight bound). Let G be a finite connected cubic bipartite graph whose k distinct 4-cycles are pairwise vertex-disjoint and pairwise at graph distance at least six. Define the square interaction graph J, with one vertex per square and edges precisely for pairs at distance six.

1. If J is bipartite, then gamma(G)<=floor(N/3), with no restriction on k.
2. The same conclusion holds if every component of J is bipartite except possibly one component that is unicyclic with an odd cycle (trees may hang from that cycle).
3. More generally, if every component of J is either bipartite or unicyclic with an odd cycle, and q counts the latter components, then gamma(G)<=floor((4N+2q)/12), except that the saturated triangle component described below is handled directly by N=64 and gamma(G)<=floor(N/3).

These theorems go beyond the fixed-number-of-squares results. They are conditional on the external proposition, not proofs of the unrestricted Kostochka conjecture.

## Weight formula for k separated squares

Delete all 4k square vertices, leaving C4-free H with 4k distinct degree-two terminals. As in the three-square theorem, choose on each square a terminal t and its opposite square vertex (the vertex attached to the same-colour partner terminal u). The chosen set of 2k vertices dominates the squares and P=union_j {t_j,u_j} union N_H(t_j). Each P_j has size four, two terminals, and 2+c_j internal edges, where c_j is 1 iff the chosen same-colour terminal pair shares an inner neighbour. Different squares' P_j are disjoint and have no edges between them (distance >=6).

Write n_i for the number of residual vertices of degree i in F=H-P. No residual terminal loses an edge, no residual inner loses two edges, and each outer vertex loses at most one edge from each chosen square. The same degree-sum identity therefore gives

    w(F) = 4(N-6k) - 2 sum_j c_j + 2 n_1 + 5 n_0.

Every residual vertex losing at least two edges witnesses an edge of J, and the respective selected terminals have the same bipartition colour. If three edges are lost, their three squares form a triangle of J and all three selected terminal colours coincide.

## Bipartite J

Assign terminal colours using any proper 2-colouring of J, then choose either terminal of the assigned colour in each square. No residual vertex can lose two edges, so n_1=n_0=0 and the excess over 4(N-6k) is nonpositive. Proposition 2.1 gives gamma(F)<=floor((N-6k)/3); the 2k local choices finish the proof.

## A unicyclic odd component

Choose terminal colours to alternate along its odd cycle except for one cycle edge e, whose two endpoints have the same chosen colour. Extend to attached trees by proper 2-colouring; proper-colour the bipartite components separately. The only possible multiple-loss vertices now have exactly two lost edges, one from each endpoint of e. No triple can occur because it would require three monochromatic edges. Let I_e denote this collision count.

For a fixed same-colour endpoint pair, put a=c_i+c_j. The four-choice collision sum is at most 10 when a=0, or at most 16-2a otherwise, by the weighted outer incidence proof in the [three-square theorem](three-disjoint-c4-distance-six-agent50.md). Thus some terminal choices have I_e<=2 if a=0, and I_e<=3 if a>=1.

If a square anywhere in this unicyclic component has a sharing colour, choose an odd-cycle edge e not incident with that square (always possible, even for a triangle; if the square is off the cycle, any e works). Choose the orientation of the almost-alternating colouring so this square receives its sharing colour. Then sum c_j>=a+1, and the preceding pair bound gives I_e-sum c_j<=1. So the weight excess of the component is at most 2.

Otherwise all same-colour terminal pairs in the component have distinct inner neighbours. For a fixed terminal colour, sum the four-choice collision counts over every edge of the odd cycle, of length ell. Each cycle square supplies four inner vertices with at most two available outer incidences each, hence <=8ell total incidences.

If ell>=5, no outer vertex can meet inners from three distinct squares on the cycle, since that would produce a triangle of J. A vertex with r relevant incidences contributes at most (2/3)r pairs across cycle edges: for r<=3 it contributes at most one pair if r=2 or two if r=3. Thus the total sum is <=16ell/3. If all 4ell individual collision counts were >=2, the sum would be >=8ell, contradiction. There is a cycle edge and choice of endpoints' terminals with I_e<=1. Choose that edge as the unique monochromatic edge and extend the colouring as above; excess <=2.

If ell=3, the same count is <=24 per colour, and either an individual count is <=1 or all twelve counts are 2. If the latter holds for both colours, saturation forces exactly eight outer triples on each side, all with one inner neighbour from each of the three squares, and the induced union of their squares, terminals, inner and outer vertices is closed cubic of order 64. By connectivity, it is all of G. In that case the excess is 4, which is within the true order-64 rounding allowance 7. Otherwise a colour and pair with I_e<=1 exists, and the excess is <=2.

## Combining components of J

There are no cross-component multiple losses or P-P edges: a cross-component collision would give distance six, joining the components of J. Sum the nonpositive excess from bipartite components and the <=2 excess from each odd unicyclic component. If a saturated triangle arises, connectivity gives the closed N=64 case above, so no additional square component exists. Otherwise

    12 gamma(F) <= w(F) <= 4(N-6k)+2q.

Adding 2k gives gamma(G)<=floor((4N+2q)/12). For q<=1 the right-hand side equals floor(N/3) for all residues, since 4(N mod 3)+2<=10<12. For disconnected graphs, apply the corresponding theorem to each connected component and sum.

## Frontier

The argument leaves genuine interaction-graph obstructions when J has multiple independent odd cycles or more complicated nonbipartite blocks. It also requires distance >=6: distance-five inner-inner edges can create short/long interactions and negative internal-edge terms, and are not represented by this monochromatic-edge model. The fixed-two-square and distance-five analytic/finite work in the dossier remains separately valid.
