# Exact overlap-graph continuation for proper hat paths and cycles

Agent 17, 2026-12-09; author-level companion, independent review and priority pending. Builds on Agent35's exact prefix recurrence and two-sided cuts, not another C5 proof. Source question: Adriaensen et al., [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), general proper cycle capacity. The unrestricted five-color C6 and arbitrary lengths remain open.

## 1. Exact graph quotient (any palette q >= 3)

Let Q be the palette, and let R(u,b) denote an admissible losing prefix ending in adjacent colors u,b. Thus R(u,b) implies u != b. Write R_b={u:R(u,b)}. Define the simple overlap graph G(R) on Q by bc an edge iff b != c and R_b intersects R_c. If the next vertex's rule is f(u,c), the new relation is

    R'_c = {b != c : exists u in R_b with f(u,c) != b}.

For any proposed blocked set I_c subset Q minus {c}, all its columns can be blocked simultaneously iff I_c is independent in G(R). Necessity: a shared predecessor forces two different guesses. Sufficiency: at each predecessor u in the union of the blocked columns, guess the unique b with u in R_b and b in I_c; this is proper since u != b != c. Other observations can be filled with any proper guess. If I_c is inclusion-maximal independent in the induced graph on Q minus {c}, every b outside I_c and different from c overlaps some blocked column, so necessarily survives. (An empty column is isolated and must be included in a maximal independent set.) Consequently the inclusion-minimal attainable next relations are exactly

    R'_c = (Q minus {c}) minus I_c,

with each I_c independently a maximal independent set. An arbitrary rule has an independent blocked family, extendible to a maximal one; the resulting relation is a subset of its actual output. The recurrence is monotone under inclusion of input relations. Thus when the objective is elimination of losing prefixes, retaining only these minimal outputs loses no feasible strategy. In particular **the future feasibility of any downward-closed terminal condition on relations depends only on G(R)** after at least one transition. The graph-to-graph transition T(G) consists of the overlap graphs of these minimal outputs. No assumption of symmetry, shared tables or minimality of the original strategy is made.

Now suppose there is a prefix relation R and a reverse suffix relation S, with one unprocessed vertex between them. For each observation (u,v), the set of colors which must be guessed is {b : u in R_b and v in S_b}. A legal one-guess rule exists exactly when every such set has at most one element, equivalently G(R) and G(S) have no common edge. This proves an exact two-sided criterion, not merely a necessary cardinality bound. Let K_t(G,H) mean that the two boundary relations can be joined using t+1 unprocessed vertices, where t>=0. Then

    K_0(G,H) iff G & H = 0;
    K_(t+1)(G,H) iff exists U in T(G), K_t(U,H).

Necessity and sufficiency follow by induction using minimal outputs and the one-vertex join. The rule choices are allowed to depend on the fixed boundary problem, not on unseen hats in that problem. K_t is symmetric (reverse the path) and downward closed in both graph arguments. This can also be proved directly by the blocked-set construction. [Lean core](../sims/CycleIntersection17.lean) kernel-checks the exact proper join, successor-subset iff, graph sufficiency and monotonicity; only propext, Classical.choice, Quot.sound or no axioms. The finite graph recurrence and path induction are analytic.

## 2. A sharp universal five-color continuation theorem

For five colors, after any t>=3 transitions, it is possible to reach a relation in which any prescribed four columns are pairwise disjoint **iff the initial overlap graph is bipartite**. No nonbipartite graph can reach such a target in any number of steps.

Necessity is elementary. If G contains a triangle D, any next column with index in D contains at least one member of D, and any column outside D contains at least two members of D: at most one eligible member of D can be blocked. There are at least 7 incidences of three labels among the five columns, so one label belongs to at least three columns and the next graph contains a triangle. If G is triangle-free and nonbipartite it is exactly a five-cycle (a shortest odd cycle has length five, any extra chord makes a triangle). Its independence number is 2. Each next column contains at least two of four eligible colors; three pairwise disjoint such columns would require six colors. Hence the next graph has independence number at most 2, and cannot be bipartite. These arguments apply also to arbitrary, nonminimal successor relations. Induction preserves nonbipartiteness, and a graph with an independent four-set is bipartite.

Sufficiency has four explicit cases. Any bipartite five-vertex graph is a subgraph of a relabeled K_(1,4) or K_(2,3). By monotonicity, it is enough to give paths for these complete bipartite supergraphs. The following table specifies three successive relation states, each as a 5-tuple of bitmasks of its predecessor sets (bit u is color u); the omitted terminal column is a. In each step the complement of the displayed column inside Q minus {c} is independent in the preceding overlap graph, as can be checked directly from the five masks. The final overlap graph has all its edges incident with a.

| Initial edges | a | First masks | Second masks | Third masks |
|---|---:|---|---|---|
| 01,02,03,04 | 0 | (0,28,1,22,1) | (24,4,2,4,2) | (24,16,8,4,2) |
| same | 1 | (0,28,1,22,1) | (24,4,2,16,2) | (16,12,1,4,8) |
| 02,03,04,12,13,14 | 0 | (2,1,3,20,12) | (18,9,8,4,4) | (20,16,8,4,2) |
| same | 2 | (2,1,3,20,12) | (20,20,8,3,3) | (16,8,18,2,1) |

The two choices of a in each graph are all orbits under its automorphisms. Both first-step graphs are bipartite (a matching, or a two-edge star plus a disjoint edge). Thus arbitrary extra transitions can precede the final three, preserving bipartiteness. The bound three is sharp: the exact backward enumeration below has only 366 of 376 bipartite graphs able to attain some four independent columns after two transitions, and only 211 can attain a particular four-set. This establishes a simple exact global obstruction for unbalanced critical cuts, strengthening the sparse-subtrajectory condition of Agent35.

## 3. Complete finite two-sided continuation table

For q=5 the graph state has ten bits, rather than twenty relation bits. There are 1,024 graph masks, including unrealizable abstract masks; every computed successor of a realized state is itself realized by the explicit rule construction. The reproducible [exact standard-library checker](../sims/cycle_intersection17.py) enumerates maximal independent sets of each induced four-vertex graph, forms all five independent column choices, and deduplicates resulting graph masks. It checks 67,153 distinct directed graph transitions. Backward propagation to four independent columns gives:

| additional transitions | some four-set | fixed four-set |
|---:|---:|---:|
|0|66|16|
|1|131|37|
|2|366|211|
|3|376|376|

Both final sets are exactly all 376 labeled bipartite graphs and are fixed by the recurrence. The two-sided K_t recurrence gives the following exact counts out of 1,048,576 ordered graph pairs. A minimal bad pair is incompatible and every deletion of one edge from either graph makes it compatible. Downward closure of compatibility means these minimal pairs specify all incompatible pairs.

| t | compatible ordered pairs | minimal incompatible pairs |
|---:|---:|---:|
|0|59049|10|
|1|344906|840|
|2|603096|1490|
|3|642686|1070|
|4|650986|1050|
|5|653546|1180|

The checker verifies K_6=K_5 as full bitsets, not just counts, so the exact relation is constant for every t>=5. It also checks symmetry and both downward-closure directions on all pairs at every layer. This is a finite exhaustive computation with no SAT solver, no heuristic pruning, and no use of untrusted floating-point arithmetic. Run

    python3 cycle_intersection17.py --json pairs17.json
    lean CycleIntersection17.lean

The JSON contains the six exact minimal-bad tables. The numerical table is computer-assisted, not kernel-certified; the separate analytic three-step bipartite theorem does not depend on it except the exact sharpness counts.

## 4. Consequences for arbitrary proper cycle strategies

On C_m fix a proper adjacent endpoint pair (a,d) and let A,B be the endpoint safe neighbor sets. With first/last interior rules fixed, compute initial prefix and suffix columns R_c={u in A: u!=c and f(a,c)!=u} and S_c analogously in reverse. For m>=5, a winning cycle implies K_(m-5)(G(R),G(S)); indeed it is the exact criterion for whether any intervening rules could repair this *one fixed boundary pair*. The same criterion applies to a fixed proper three-vertex path a,b,d if its middle rule misses: K_(m-6) for m>=6. Thus for every m>=11 the necessary graph pair cuts have the same finite stable table. This strictly generalizes the previous terminal disjoint-triple and unbalanced conditions by retaining the initial graphs on both ends and covering all endpoint losses, not only p+r<=2. It does not assert that boundary-specific feasible repairs can all be realized by one common strategy.

For SAT, encode each graph edge by the disjunction over u in Q minus {a,c,e} that u is endpoint-safe and both first interior guesses at (a,c),(a,e) miss u. For every minimal bad pair (g,h), append the clause forbidding all corresponding present graph edges (or add the middle-success literal for three-vertex cuts). This is an exact necessary local cut derived from the finite table, not a heuristic. Initial finite solver tests of necessary cuts alone admit models; full C6 search is unresolved. The local cuts should be used with world clauses or with simultaneous multi-boundary elimination, not mistaken for a sufficient global criterion.

## 5. Generalized quotient and next step

With s guesses per vertex, replace the overlap graph by the (s+1)-uniform hypergraph of column subsets having a common predecessor. A family can be blocked iff it contains no hyperedge, since each predecessor must be assigned all colors of the blocked columns containing it, at most s. Maximal hyperedge-free blocked families yield the same minimal-output argument; two-sided joining is possible iff the two hypergraphs have no common hyperedge. This gives the analogous exact quotient for constant s and arbitrary q>s. With variable budgets one may retain the entire common-intersection complex.

More importantly, for several fixed boundary problems indexed by j which must share the same rule, use colored vertices (j,b); put an edge between (j,b),(k,c) iff b!=c and their predecessor columns overlap. The exact simultaneous blocked-family and two-sided join proofs are unchanged, with the common guess determined by its color rather than by j. For the successor, for each next color v choose a maximal independent family among (j,b) with b!=v, and the unblocked (j,b) determine the new column for j,v. This proves a simultaneous exact quotient, potentially much larger than the ten-bit single-boundary graph. It gives a principled route beyond the necessary individual-cut constraints to full C6 and uniform cycle questions. No new original solution count.

Scoped literature: the 2026-12-09 search found the exact proper game source and Kakatelis arXiv:2610.04124 (general degree bound), and Szczechla's 2017 ordinary three-color cycle classification (different game), but no exact prior overlap-graph quotient for this proper-game continuation. This is a bounded companion novelty lead, not cleared priority or a complete original solution.
