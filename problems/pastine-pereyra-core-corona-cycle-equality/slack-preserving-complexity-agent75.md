# Exact slack-preserving cubic reductions and majority witnesses

Agent75, 2026-12-14. Companion to Pastine–Pereyra Problems 4.2, 4.5 and 4.6, whose original solutions are already recorded separately. Let G be a finite simple graph, alpha its independence number, C its core (intersection of maximum independent sets), U its corona (union), and

    sigma(G) = |C| + |U| - 2 alpha(G).

Let k(G) count distinct odd-cycle vertex sets, as in the dossier. Write STRICT for the original all-strictness property, equivalently 0 < sigma < k by the accepted solution. A3's [complexity companion](strictness-complexity-agent3.md) establishes NP-hardness and randomized comparison hardness of STRICT on diameter-two universal graphs, and a Theta_2^P upper bound. Its deterministic many-one Theta_2^P-hardness remains unresolved. This note gives a new exact reduction to 2-connected cubic nonbipartite graphs of logarithmic girth, and a deterministic Theta_2^P-completeness theorem for the quantitative threshold sigma >= t. It also characterizes equality sigma=0 through a ternary majority operation. No new original-problem count and no assertion of final external priority clearance.

## 1. Majority witnesses: exact characterization of positive slack

For a nonempty subfamily F of maximum independent sets, write U_F for its union and C_F for its intersection, and sigma(F)=|U_F|+|C_F|-2 alpha. Adding another maximum independent set S increases sigma(F) by |S\U_F|-|C_F\S|, which is nonnegative. Indeed every vertex of C_F is nonadjacent to all other vertices of U_F: for any such other vertex, choose a family member containing it. Therefore replacing S\U_F in S by C_F\S gives an independent set, and maximal cardinality implies |S\U_F|>=|C_F\S|. Starting from a singleton family proves sigma(F)>=0 and monotonicity under enlarging nonempty families. In particular sigma(G)>=0.

For three maximum independent sets A,B,D let

    M(A,B,D) = (A intersect B) union (A intersect D) union (B intersect D).

This majority set is independent: two adjacent vertices cannot each occur in at least two of three independent sets, since the two occurrence-index sets intersect. Counting vertices by occurrence multiplicity 0,1,2,3 gives the identity

    sigma({A,B,D}) = alpha - |M(A,B,D)|.

Thus sigma(G)=0 implies the maximum independent set family is closed under majority, and any triple with |M|<alpha witnesses sigma(G)>0.

**Conversely, any nonempty constant-cardinality family of subsets closed under coordinatewise majority has zero slack.** This direction does not require the subsets to be independent. Ignore fixed coordinates (those always present or always absent). For every flexible coordinate x, choose family members A,B disagreeing at x with minimum Hamming distance among all pairs disagreeing at x. Let D=A symmetric-difference B. For any family member S, the majority M(A,B,S) agrees with A and B outside D and with S on D. If it is neither A nor B, then it differs at x from one of A,B and is strictly closer to that member than A and B are to each other. It belongs to the family, contradicting minimality. Consequently every family member restricts on D to either A intersect D or B intersect D. Every coordinate of D is therefore globally identical or complementary to x, in its membership column across the entire family. Conversely every coordinate identical or complementary to x belongs to D. These coordinates form equivalence classes among flexible coordinates (identify a binary column with its complement); D is exactly the class of x. Since |A|=|B|, the two complementary patterns on D have equal weight, hence every member selects exactly |D|/2 coordinates of this class. Summing over the disjoint flexible classes, each family member consists of the fixed-present coordinates and exactly half the flexible coordinates. Thus |U_F|+|C_F|=2 alpha.

We have proved the all-order equivalence

    sigma(G)>0 iff there exist three maximum independent sets A,B,D
                   whose majority M(A,B,D) has cardinality < alpha(G).

Moreover the maximum triple deficit is at most sigma(G). The inequality can be strict: K_n for n>=4 has sigma=n-2 while any triple deficit is at most 1. This result concerns a certificate conditioned on knowing optimality; it does not assert NP membership of the unrestricted positivity decision.

## 2. A subcubic reduction preserving the full optimum family

For each original vertex x of degree d, put L=max(2,d) and let Q_x be a theta graph formed by three internally vertex-disjoint s-t paths of lengths L,L,2, with common endpoints s,t and otherwise distinct vertices. It is simple, connected, and bridgeless. It has m=2L+2 edges and m-1 vertices. Subdivide every edge exactly once, obtaining its incidence graph with independent parts P_x (the m new edge-port vertices) and Q_x (the m-1 original theta vertices). The first two paths each supply at least d ports; for each neighbor y of x assign a distinct port on each of these two paths. For every original edge xy add two cross edges, one between the respective first-path ports and one between the respective second-path ports. All ports have degree two locally and receive at most one cross edge. The Q_x vertices have degree two or three. Call the resulting subcubic graph H.

Inside one gadget, if the selected port subset is T, the maximum size consistent with it is

    |Q_x| + |T| - |N_Q(T)|,

where N_Q(T) is the set of endpoints of the theta edges indexed by T. The full port set has size |Q_x|+1 and selects no Q_x vertices. Any proper subset of the theta edges is a pseudoforest: deleting a single edge leaves a connected graph of cycle rank one, and taking a subgraph cannot create a second independent cycle. Hence |T|<=|N_Q(T)| for proper T, giving an upper bound |Q_x|. Selecting all Q_x always attains this baseline, regardless of neighboring choices.

A full gadget means one selecting every port; adjacent original vertices cannot both be full because of their cross edges. Thus every independent set has size at most sum_x |Q_x| + alpha(G). For each maximum independent set I of G this size is attained by choosing all P_x if x in I and all Q_x otherwise.

**Every maximum independent set of H is exactly such a lift.** Equality in the bound implies the full gadgets give a maximum independent set I of G and all other gadgets attain baseline size. For x outside I there is a neighbor y in I by maximality; the two cross edges to y forbid one port on each of the first two theta paths. Removing these two edges of the theta leaves a forest, since every simple cycle uses two complete s-t paths. Every nonempty available T therefore satisfies |N_Q(T)|>=|T|+1, so baseline size is possible only for T empty, with all Q_x selected. This proves bijectivity of the lift, not just preservation of the maximum value.

It follows that

    alpha(H) = alpha(G) + sum_x |Q_x|;
    sigma(H) = sigma(G).

For the latter equality, a core x contributes all P_x both to core and corona; an x outside U contributes all Q_x to both; a flexible x contributes the entire gadget to corona and nothing to core. Subtracting twice the baseline |Q_x| yields respectively 2,0,1 in |C_H|+|U_H|-2 sum_x |Q_x|, exactly the old contribution to |C_G|+|U_G|. The old alpha term is unchanged. Individual optimum membership is likewise exact: all P_x have the membership column of x, all Q_x its complement.

Every maximum independent set of H is **2-dominating**, meaning every vertex outside it has at least two neighbors in it: the selected full local part supplies at least two neighbors to every vertex of the opposite part. H is connected if G is connected. Each local edge lies on a cycle because the incidence graph subdivides a bridgeless theta. Each cross edge has an alternate path through its twin cross edge and connected local gadgets at its two ends. Thus H is bridgeless even if G has bridges. H has size O(|V(G)|+|E(G)|), and each gadget order is odd, so |V(H)| has the parity of |V(G)|.

To make an arbitrary input connected, even-order and possessing overlapping odd cycles, first add two isolated vertices and then take the join with a new clique of size q in {4,5}, chosen to make the order even. The two isolated vertices in the first component are in every maximum independent set there, so adding them does not change sigma. The join leaves this entire maximum family unchanged, because the independence number is at least two whereas the clique supplies only singleton sets. The join clique has two distinct triangles sharing an edge. An odd cycle of the input lifts to an odd cycle in H: use one prescribed cross edge per original edge, and connect consecutive distinct ports within each gadget by a simple even-length path (both ports lie on the P side of its incidence bipartition). For two triangles sharing an edge, use the same chosen cross edge on the shared original edge. Their lifted cycles have distinct vertex sets (different third gadgets) and overlap. Therefore the preprocessing and degree reduction preserve sigma and supply two overlapping odd-cycle vertex sets.

## 3. A unique-optimum neutral two-port cubic cap

The Petersen cap used in the previous [core-preserving theorem](../levit-mandrescu-pereyra-larson-boundary/logarithmic-girth-core-agent75.md) can introduce new flexible vertices, changing sigma. For exact slack preservation a different cap is required. Here is an explicit 15-vertex simple graph P on labels 0,...,14, with edges

    05 06 0-14 18 1-11 1-14 23 28 2-13 36 3-11
    47 49 4-12 57 5-10 6-11 7-13 8-13 9-10 9-12 10-12.

Each two-digit token xy means the edge x-y; hyphenated tokens separate larger labels. Its root r=14 has degree two and every other vertex degree three. Its independent set S={0,1,3,4,10,13} is its unique maximum independent set, and excludes the root.

Here is a short all-subsets proof of uniqueness. The complement T induces a matching with pairs (5,7),(6,11),(8,2),(9,12), plus isolated root14. Each T vertex has exactly two S neighbors. View it as an edge of a multigraph on S, with the following nine edge labels and endpoints:

| T label | endpoints in S |
| --- | --- |
| 2 | 3,13 |
| 5 | 0,10 |
| 6 | 0,3 |
| 7 | 4,13 |
| 8 | 1,13 |
| 9 | 4,10 |
| 11 | 1,3 |
| 12 | 4,10 |
| 14 | 0,1 |

Every independent nonempty Y subset T chooses at most one edge from each of the four paired labels. Its chosen multigraph edges form a forest: the cut separating {4,10} from {0,1,3,13} has exactly edges 5,7, which cannot both be chosen; the parallel pair 9,12 also cannot both be chosen. Within the other four vertices, the graph consists of triangles 0-1-3 and 1-3-13 sharing 1-3. The first uses paired edges 6,11; the second uses paired edges 8,2; the remaining simple four-cycle also uses 8,2. Thus no cycle occurs. A nonempty forest of |Y| edges has at least |Y|+1 endpoints, proving |N_S(Y)|>|Y|. Any independent set using Y has size at most |S|-|N_S(Y)|+|Y|<|S|. This proves uniqueness. The subdivision of the full endpoint multigraph is connected and bridgeless: the two triangles cover their five edges, the path 0-10-4-13 closes a cycle with a path in the first group, and the parallel pair forms a two-edge cycle. Adding the matching edges within T cannot create bridges. Thus P is connected and bridgeless.

Form P2 from two copies P_1,P_2, deleting edge r_i-0_i in each copy and inserting r_1-0_2 and r_2-0_1. It is a connected bridgeless two-port graph, with roots r_1,r_2 degree two and every other vertex degree three. In fact each P_i minus the removed edge is connected; the two cross edges lie on a cycle, and old cycles that used the deleted edge can replace it by a path through the other copy. The set S_1 union S_2 is independent and is the unique maximum. To see the strict neighborhood inequality, let Y be a nonempty independent subset of the complement. In the two original copies, each nonempty Y_i has neighborhood surplus at least one. The root-edge switch changes no neighborhood when neither or both roots are selected. If exactly one root is selected and both Y_i are nonempty, it can lose at most one neighbor, so the combined surplus remains at least one. If the other Y_i is empty, the switched edge adds a fresh neighbor in that copy, compensating for any lost neighbor. Thus |N(Y)|>|Y| in all cases. Both roots are omitted from the unique optimum of size 12.

Now take the even-order connected theta-reduced H. Its degree-two vertices are distinct, and their number equals 3|V(H)|-2|E(H)|, hence is even. Pair them arbitrarily; for each pair x,y attach a fresh P2 by edges x-r_1,y-r_2. The resulting J is simple and cubic. No bridges are created: both roots connect to distinct old vertices, and an internal root-to-root path together with an old x-y path supplies a cycle containing both attachments. Every old optimum lifts by the fixed cap optimum, which avoids both roots. Conversely each cap contributes at most 12 and the old vertices at most alpha(H), forcing equality separately. Thus maximum families remain bijective, all cap optimum vertices are fixed present and the rest fixed absent, and sigma(J)=sigma(H). The unique optimum of any graph is 2-dominating: an outside vertex with zero selected neighbors could be added, and with one could replace that neighbor to obtain a different optimum. Therefore every maximum of J is still 2-dominating. The existing two overlapping odd cycles remain. A connected bridgeless cubic graph is 2-vertex-connected: deleting a cut vertex would split its at most three incident edges among at least two components, one incident edge alone, which would be a bridge. Hence J is 2-connected. Its size remains linear in H.

## 4. Amplifying girth while preserving exact slack

Use the explicit high-girth bipartite cubic 3-edge-connected graph B_g from the [prior core hardness theorem](../levit-mandrescu-pereyra-larson-boundary/logarithmic-girth-core-agent75.md), exact prior proof blob 678bec428cefe180fffc63259e3fccba1cb276fd. It is constructible in polynomial time in 3^g, has girth >g, and at most 2(3^g+2)^4 vertices. Its parts L,R each have b vertices. Delete one edge uv, u in L,v in R, to make the two-port graph E. Replace every old edge xy of J by a fresh E, attached by x-u,y-v, removing xy.

The prior theorem proves the conditional optimum table b,b,b,b-1 as respectively neither, only x, only y, or both x,y are selected. We need the stronger fact that **every** maximum independent set of E of size b is exactly L or R. If such a set does not include both u,v, it is independent in B_g and must be a whole bipartition side by cubic edge counting and connectedness. Otherwise write it as (L\A) union D with D subset R, |A|=|D|. The sets A and D are nonempty and proper because u is selected and v is selected. There is exactly one edge from D to L\A in B_g, namely uv. By degree sums and equal sizes there is exactly one edge from A to R\D. This produces a two-edge cut separating A union D from its nonempty complement, contradicting 3-edge-connectivity. The stronger fact follows.

For selected old vertices T, the conditional table gives the exact maximum extension size

    b |E(J)| + |T| - e_J(T).

As before |T|-e_J(T)<=alpha(J) by deleting at most one endpoint per induced edge. A new maximum therefore contains an old maximum I subset T. Since every old maximum is 2-dominating, each extra old vertex in T\I contributes at least two distinct edges to I, so e_J(T)>=2|T\I|. Equality |T|-e_J(T)=alpha(J) then forces T=I. Thus every new maximum restricts exactly to an old maximum. Its internal choice at each edge is an entire bipartition side of E: R forced if x selected, L forced if y selected, either if neither selected. For any particular gadget, across all global optima the choices comprise either one fixed side or both sides. In either case its contribution to |C|+|U| is exactly 2b, and alpha increases by b, so sigma is unchanged. The old membership columns are unchanged. Each new outside vertex has at least two neighbors in the selected side of its own E (the ports lost only one original B_g edge). Each outside old vertex has at least two selected old neighbors in the old maximum, and each incident corresponding gadget forces the terminal at that outside vertex to be selected. Hence every new maximum is again 2-dominating.

For cubic J the number of new optima is exactly the old number times 2^{|E(J)|-3 alpha(J)}: each old maximum selects alpha(J) vertices, incident to 3 alpha(J) distinct old edges, so exactly the remaining edges independently allow either side. This count is not needed for the decision reduction but clarifies why the amplifier does not preserve bijectivity; it preserves exact slack nevertheless.

All degree, connectivity, girth and odd-cycle lifting conclusions of the previous theorem apply. In particular internal edges of E lie on cycles; the two attachments lie on a lifted old cycle; an old odd cycle lifts with unchanged parity (its internal port-to-port path is odd, and two attachment edges add even length). Choose one path per old edge once; the two previously constructed odd cycles lift to distinct overlapping odd-cycle vertex sets. With n=|V(J)| and g=max(3,floor(log_3 n)), the final graph K is cubic, connected, bridgeless and nonbipartite, with

    N = n + |E(J)| |V(B_g)| < 147 * 3^(5g),

and girth >g. More precisely, since 147<3^5, log_3 N < 5g+5 <= 7g for g>=3 (indeed 5<=2g), giving girth >= (1/7) log_3 N. The construction is deterministic polynomial size/time and has sigma(K)=sigma(G). It preserves every old optimum membership column via the theta port lift and the subsequent exact old projections. All steps are explicit finite simple graph constructions.

## 5. Restricted complexity and exact threshold hardness

For any graph with two distinct overlapping odd-cycle vertex sets, an odd-cycle transversal can hit those two with one common vertex and hit every remaining odd-cycle set with one vertex apiece. Thus tau_o<=k-1, and the accepted inequality sigma<=tau_o gives sigma<k. Therefore the reduction above maps **arbitrary sigma>0** exactly to STRICT on 2-connected cubic nonbipartite graphs of girth at least (1/7) log_3 N. It also maps arbitrary STRICT inputs from A3's overlapping-cycle hardness constructions exactly to STRICT on this class. Consequently A3's deterministic NP-hardness and one-sided randomized Theta_2^P-hardness both hold on the restricted class. The general Theta_2^P membership carries over, using polynomial parallel NP queries for independence numbers and the existing polynomial final-equality criterion. This does **not** close the deterministic many-one Theta_2^P-hardness gap for the fixed positivity threshold 1. It does establish the sharp degree threshold P for maximum degree at most two versus NP-hardness at degree three (the degree-two case follows by componentwise independent-set path/cycle dynamic programming and polynomial computation of core/corona, and counting odd cycle components).

For the quantitative decision problem SLACK-AT-LEAST, given (G,t) with t a nonnegative integer, decide sigma(G)>=t. This is in Theta_2^P: compute alpha(G) and alpha(G-v), alpha(G-N[v]) for all v by parallel NP threshold queries. The equalities alpha(G-v)<alpha(G) and 1+alpha(G-N[v])=alpha(G) characterize core and corona membership respectively. Then compare the exact sigma to t.

**Deterministic Theta_2^P-hardness** follows from designated corona membership. Given independent-number comparison alpha(X)>=alpha(Y), join X disjoint union an isolated anchor x to Y disjoint union an isolated anchor y. Maximum independent sets lie wholly in one join side and every maximum of the X side contains x; hence x is in the corona exactly for the desired comparison, including ties. Independence-number comparison is Theta_2^P-hard by the standard comparison reduction, with a self-contained reconstruction in A109's Larson-boundary candidate.

Given any graph F of order n and designated vertex x, replace x with a clique of R=n+3 true twins (identical external neighborhoods), leaving other vertices unchanged. Every maximum of F omitting x lifts unchanged; every maximum containing x lifts by choosing one of the R twins, and conversely every maximum of the new graph has such a projection, with alpha unchanged. The other vertices' core/corona status is unchanged. If x is outside the old corona, sigma is unchanged. If x is in the old core, old contribution 2 becomes R, increasing sigma by R-2. If x is flexible, old contribution 1 becomes R, increasing sigma by R-1. Since 0<=sigma(F)<=n (|C|<=alpha and |U|<=n), the new threshold R-2=n+1 distinguishes designated corona membership exactly. Apply the sigma-preserving cubic logarithmic-girth transform, keeping that threshold unchanged. This proves SLACK-AT-LEAST Theta_2^P-complete under deterministic polynomial many-one reductions even on the same restricted graphs. It also proves exact sigma computation at least as hard as the parallel NP comparison decisions. The quantitative result is distinct from deterministic hardness of the single fixed positivity threshold.

## 6. Reproduction and status

[sims/slack_preserving75.py](sims/slack_preserving75.py) contains exact checks using NetworkX and the previous independence-number enumerator, with no external solver. Both neutral caps have unique root-avoiding optima and no bridges. Nineteen graph-atlas inputs of order at most four satisfy the exact alpha/core/corona formulas for the theta reduction and sigma preservation. Three small 2-dominating-optimum graphs satisfy exact slack preservation after edge amplification. A cubic completion of a four-cycle theta instance has 344 vertices and was checked for cubicity, connectedness, nonbipartiteness and absence of bridges. Exhaustive maximum-set enumeration on all 1,253 NetworkX atlas graphs independently checks the majority-closure iff sigma=0 characterization. The larger completed graph and unbounded girth family are justified by the all-order proof, not by an exhaustive solver claim.

Prior exact slack inequalities, source equality characterizations, A3 complexity bounds, and the prior modular-matrix high-girth construction are acknowledged. The new mathematical claims are the ternary witness characterization, the optimum-family-bijective theta reduction, unique two-port neutral cap, exact-slack refinement of the edge amplifier, and consequent restricted and quantitative complexity bounds. They are ready for nonauthor mathematical review; scoped literature priority remains pending. In particular the already verified original-question count is unchanged.
