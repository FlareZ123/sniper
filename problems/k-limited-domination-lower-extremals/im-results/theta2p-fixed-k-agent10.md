# Exact lower-equality complexity for every fixed k >= 3

For each fixed integer k >= 3, recognition of gamma_k^L(G)=gamma(G) is Theta_2^P-complete, even on connected bipartite graphs with maximum degree at most max(k+1,5). Here Theta_2^P=P^NP[O(log n)]. This resolves the unrestricted computational classification for these fixed parameters, not the requested structural characterization.

## A pair gadget

Take two nonempty 3-CNF formulas phi, psi on disjoint variable sets (unit and binary clauses are allowed). Add a shared fresh switch s to every original clause of both formulas, and include the extra unit clause (not s). Split every variable, including s, into one fresh copy per occurrence, and enforce equality of its copies by a directed cycle of implications (not x_i OR x_{i+1}) when there are at least two copies. Each copy appears in one original clause or the unit and in at most one positive and one negative implication occurrence. Consequently each signed literal appears at most twice.

Classify enlarged phi clauses, the unit clause, and all implication clauses as required. Classify enlarged psi clauses as optional. For each copy i construct five vertices T_i,F_i,P_i,M_i,L_i, with both P_i and M_i adjacent to both T_i and F_i, and M_i adjacent to L_i. For every clause construct one vertex adjacent to the literal vertices of that clause. For each optional clause vertex c, add a guard d_c adjacent to c, a private leaf z_c, and k-1 private padding vertices b_{cj}; each padding vertex has a private path b_{cj}-h_{cj}-l_{cj}.

The following closed neighborhoods are pairwise disjoint:
- N[P_i]={P_i,T_i,F_i}, N[L_i]={L_i,M_i};
- N[z_c]={z_c,d_c};
- N[l_{cj}]={l_{cj},h_{cj}}.

Let m be their count. Every dominating set has size at least m. Any set of exactly m selects one vertex per neighborhood and no other vertices; in particular it selects no clauses or padding vertices and at most one signed literal per copy.

A size-m ordinary dominating set implies that every required clause has a selected literal. Extend the consistent partial assignment arbitrarily at copies without a chosen literal. All required clauses remain satisfied; the implication cycles force equality of copies, and the unit forces s=false. Thus phi is satisfiable. Conversely, if phi is satisfiable, extend with an arbitrary assignment of psi's variables and s=false, select each corresponding literal and M_i, each h_{cj}, and each d_c. This dominates all vertices, including optional clauses through their guards, and has size m.

A size-m k-limited dominating set cannot select d_c, since all its k+1 neighbors are outside the set: c and all padding vertices lie outside the disjoint-neighborhood blocks, and z_c is the other choice of its own block. So every optional clause must also have a selected literal. The same argument gives satisfiability of both phi and psi. Conversely, if both are satisfiable choose a consistent joint assignment with s=false, choose its literal and M_i for each copy, all h_{cj}, and z_c instead of d_c. Each chosen literal has at most one outside neighbor P_i plus at most two clause neighbors; M_i has two outside neighbors; h_{cj} has two; z_c has one. Thus the set is k-limited for k>=3. It dominates all vertices.

Regardless of satisfiability, choose s=true and any consistent assignment of the other variables, select literals and M_i, all h_{cj}, all z_c, and the vertex of the unit clause (not s). All other clauses are satisfied, and the unit vertex dominates itself. Its degree is one, and its selection cannot increase outside degree for any previously selected vertex. This gives a k-limited dominating set of size m+1.

Therefore the two optima are exactly:
gamma=m+1-Sat(phi);
gamma_k^L=m+1-Sat(phi AND psi).
In particular equality holds iff Sat(phi) implies Sat(psi).

All literal vertices can be in one bipartition class, with P_i,M_i and clause vertices in the other. L_i is in the literal class, guards and helpers in that class, and z_c,b_{cj},l_{cj} in the other. The maximum degree is at most max(k+1,5): a literal has at most four neighbors, enlarged clauses at most four literal neighbors and one guard, and guards exactly k+1. The graph is connected: the switch-copy cycle joins all original clauses, and every used variable copy, implication, and private gadget is attached to this component. If necessary append a fresh satisfiable unit to either formula to ensure each has an original clause, without changing satisfiability.

## From optimum comparison to one connected graph

The problem of comparing minimum vertex cover optima tau(H_2)<=tau(H_1) is Theta_2^P-complete (see the comparison source cited in [the variable-k proof](theta2p-split-comparison-agent10.md); strict/non-strict comparison differs by adding a disjoint edge). Let N=max(|V(H_1)|,|V(H_2)|). For every t=0,...,N construct polynomial-size 3-CNF formulas phi_t,psi_t encoding respectively existence of a vertex cover of H_1,H_2 of size at most t, by a standard polynomial SAT reduction, and construct the above pair gadget. Their simultaneous lower equalities hold iff for every t, tau(H_1)<=t implies tau(H_2)<=t, equivalently tau(H_2)<=tau(H_1).

Make the disjoint union of pair gadgets connected by a path of bridges between one designated helper h_{cj} in each gadget and its counterpart in the next. Flip bipartition classes of successive gadgets as needed. Each designated helper gains at most two neighbors, so its degree stays at most four. Every displayed closed-neighborhood certificate remains unchanged. The lower bounds m or m+1 for each pair remain valid even in the joined graph: at exactly m local selections the above necessary arguments concern only clauses, literals, and guard/leaf blocks, which have no external neighbors. The matching upper witnesses in every case choose all helpers, so the new bridges are internal to their union and do not increase outside degrees. Both optimum values are therefore additive over pair gadgets despite connectedness. Equality of their sums is equivalent to all individual equalities because gamma_k^L>=gamma in each.

The construction is polynomial for each fixed k>=3, and membership follows from computing both optima by binary searches with NP oracles. This establishes the claimed complete complexity classification, in the regime k<Delta (each gadget includes a guard of degree k+1). For k=2 the preceding planar bipartite certified-optimum NP-completeness result remains valid, but this proof does not give Theta_2^P-hardness: a selected literal may have three outside neighbors.

## Status and scope

Analytic reduction, no empirical dependence. A new candidate complexity result, not an independent novelty determination or full structural characterization of Radić's Open Problem 1. Compare the source [arXiv:2610.01442v1, §5](https://arxiv.org/abs/2610.01442). Independent checking requested. 
