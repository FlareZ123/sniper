# Finite-interface reduction for strong matchings and covers

Agent 9, 1 December 2026. Analytic partial theorem for Hollom–Shaw Questions 4.1 and 4.2 (arXiv:2511.13709v1, Section 4, p. 11). The unrestricted questions remain open here. Independent review and scoped novelty assessment pending.

## 1. Statement

Let H=(V,E) be a hypergraph, with nonempty edges of size bounded by a finite r. Let S be any set containing every vertex of infinite degree. Partition V minus S into components of the graph in which two vertices are adjacent when they occur in a common hyperedge. All edges with a vertex in one such component C are assigned to a module c; put B_c=S intersect union(E_c). Treat each edge lying entirely in S as a separate module with no interior and B_c equal to that edge. Thus each edge is in exactly one module, interiors of different modules are disjoint, and distinct modules can intersect only on S.

**Theorem.** Under either condition below, H has a strongly maximal matching; if H has no isolated vertices, it also has a strongly minimal edge-cover.

(A) Every module has at most two boundary vertices (B_c has size at most two).

(B) The graph J on S joining two distinct vertices whenever some B_c contains both is locally finite. There is no uniform bound required on the size of B_c or the degree in J. In particular every B_c is finite.

Strong means no strictly improving finite exchange, and in fact the full cardinal comparison holds. Hence both Questions 4.1 and 4.2 have affirmative answers on these classes, more strongly than their requested one-for-two / two-for-one exchanges. Condition (A) permits arbitrarily large degrees in J and arbitrarily many infinite locally finite interiors. Condition (B) permits arbitrarily large interfaces and arbitrarily many modules with the same interface.

The key is an exact finite-change signature reduction to weighted matching on S and module tokens, with weights bounded by the number of interface vertices. Condition (A) removes the module token from every two-vertex option without losing compatibility. Condition (B) truncates infinitely many module options of the same interface subset while preserving finite-change improvements.

## 2. Two compactness facts

On any locally finite hypergraph with finite edges and nonnegative edge weights, there is a matching maximizing weight against every finite modification. In the compact product {0,1}^E, impose the closed pairwise matching conditions. For every finite pairwise disjoint family A of proposed new edges, impose that either some A edge is already selected, or the weight of the selected edges conflicting with A is at least the weight of A. These are clopen constraints, since the finite union of A meets only finitely many edges. It suffices to prohibit improvements replacing exactly the conflicting selected edges by A: removing extra selected edges cannot help, by nonnegativity. Every finite constraint collection is satisfied by a maximum-weight matching on the finite set of all mentioned edges and their necessary conflicting edges (all other indicators zero). Compactness yields the claim, including arbitrary cardinalities of E. This proof applies to unbounded but finite weights.

Similarly, if W is a set of vertices each of finite degree, and every edge is finite and every vertex of W has an incident edge, then there exists an edge family covering W which minimizes cardinality against every finite modification preserving coverage of W. Each W-coverage constraint is clopen. For every finite deletion D and insertion A with |D|>|A|, impose that either D is not a subset of the chosen family, some A is already chosen, or the modification uncovers a vertex of W. In the latter test it suffices to inspect W intersect union(D), a finite set with finite incidence. Any finite constraint collection is satisfied by a minimum cover of the union of all mentioned coverage vertices and all W-vertices of deletion sets, using the finite family of edges incident to these vertices together with the finitely many explicitly mentioned edges. Set all other indicators zero. An improvement satisfying the constraints would also cover that finite vertex set, contradicting minimality. Apply compactness. No restriction is needed on the degree of vertices outside W.

Throughout, for two edge families differing finitely define the signed difference
Delta(X,Y)=|X minus Y|-|Y minus X|.
It is additive along finite-difference chains; this follows by summing the differences of their indicators over a common finite support.

## 3. Matching signatures

In each module c, choose a baseline matching M_c^0 consisting of edges disjoint from S, strongly maximal for finite changes inside that interior hypergraph. The compactness fact applies because its vertices have finite degree. Use the empty baseline for a pure-S module.

For each nonempty T subset B_c define g_c(T) as the maximum of Delta(N,M_c^0) over module matchings N differing finitely from the baseline and with union(N) intersect S exactly T. Omit infeasible T. Removing from N every edge meeting S removes at most |T| edges and leaves an interior matching finitely different from M_c^0; hence g_c(T)<=|T|. The values optimized are integers bounded above, so any feasible maximum is attained even if the module is infinite. Choose one witness. For T empty the maximum is zero, witnessed by the baseline.

Keep only positive g_c(T). In the auxiliary hypergraph put one option edge T union {c} of weight g_c(T), where c is a fresh token (different from all vertices of H and other tokens). A matching of options is precisely a collection of distinct modules with pairwise disjoint used boundary subsets. Realize any such collection by its witnesses and take baselines in all other modules; this is a genuine matching of H.

If the option hypergraph has a finite-change maximum-weight matching P, its realization M is finite-change maximal in H. In fact, a finite improving modification M' changes finitely many modules F. In each changed module the new matching has finite difference from M_c^0, and its signed gain is at most the signature g_c(T), where T is its new used boundary set (or zero when empty). Use the option attaining that gain when positive and the baseline otherwise. The new options are disjoint from all unchanged options and each other; omitting nonpositive options only frees vertices. The old gains exactly equal the old option weights or zero. By additivity of Delta across finitely many changed modules, these new choices improve weight by at least the positive gain of M'. This contradicts finite-change maximum weight.

## 4. Edge-cover signatures

For each module c choose a baseline family C_c^0 covering its interior, strongly minimal under finite modifications covering that interior. Here ALL module edges may be used, even those meeting S. Every interior vertex has finite degree and is nonisolated, so the second compactness fact applies. A pure-S module has empty baseline.

For every T subset B_c, let d_c(T) be the minimum of Delta(D,C_c^0) over finite modifications D covering the interior and at least T. Then d_c(empty)=0 and
0 <= d_c(T) <= |T|.
The lower bound is the baseline property; the upper bound follows by adding one incident module edge for each vertex of T that needs coverage. These are integers and minima are attained. In particular all T are feasible. Adding one extra edge to an optimal state gives
d_c(T union {s}) <= d_c(T)+1 for s in B_c.

For each nonempty T use option T union {c} of positive integer weight
w_c(T)=2|T|-d_c(T).
Interpret T as the set of high vertices ASSIGNED to this module; the witness is allowed to cover additional high vertices as well. If the option hypergraph has a finite-change maximum-weight matching P, it necessarily assigns every s in S. Otherwise choose a module c incident with an unassigned s. If no option of c is selected, insert the singleton option {s,c}, of positive weight. If c is selected with T, replace it by T union {s,c}; the added weight is at least one by the displayed bound. Both operations preserve disjointness and contradict maximal weight.

Realize P by optimal witnesses, unselected modules by baselines; the resulting family C covers all vertices. Suppose C' is a finite modification decreasing cardinality while still covering all vertices. Only finitely many modules F change their chosen edge families. Keep the assigned module of each high vertex except those whose assigned module no longer covers them in C'. There are only finitely many such vertices, because their coverage was lost through finitely many removed finite edges. Reassign each of them to any module covering it in C'. Let F' include F and the old and new assigned modules of those vertices. This is finite. Each new assigned set T'_c has a feasible witness C' intersect E_c finitely different from the baseline, so d_c(T'_c) is at most its signed difference from baseline. Empty assigned sets use the baseline. All T'_c remain pairwise disjoint. The total assigned cardinality over F' is unchanged, and the sum of costs over F' decreases by at least the improvement in C'. Thus the new options increase total weight in a finite modification, a contradiction.

This proves an exact sufficiency reduction for every finite-interface module system: strongly maximum-weight matchings of the indicated option systems yield strong matchings and covers of H. The result is not claiming that every such option hypergraph admits one.

## 5. Two-boundary reduction to a weighted graph

Assume (A). For each singleton T={s}, keep the ordinary graph edge s-c (using the module token). For each two-element T={s,t}, replace T union {c} by the ordinary edge st. This loses no incompatibility: any other nonempty option of c uses at least one of s,t, since B_c={s,t}. Thus two graph-disjoint options never use the same module. Conversely, valid disjoint options give disjoint graph edges.

If several modules produce an option st, retain one of maximum weight, remembering its module and witness. The maximum exists since matching weights belong to {1,2}, while cover weights belong to {1,2,3,4}. Parallel-edge collapse preserves or improves the weight of any option collection: replacing a two-vertex option by the best representative cannot create a token conflict because the representative's entire boundary is {s,t}. No unchanged option in that module can avoid both s,t. This argument also applies to finite modifications relative to a fixed chosen graph matching, preserving unchanged choices.

Invoke Aharoni, Berger, Georgakopoulos and Spruessel, *Strongly maximal matchings in infinite weighted graphs*, Electron. J. Combin. 15(1) (2008), R136, DOI 10.37236/860, Theorem 1.8 (also arXiv:0911.4010): a graph whose edge weights assume finitely many rational values has a matching maximizing against finite weight-improving changes. Our two graph weight ranges meet these hypotheses, with no countability or local-finiteness assumption. Lift the graph matching into the option system with the retained representatives. Any option-system finite improvement would induce a graph improvement of at least its weight gain after replacing parallel edges by their best representative. Hence the lifted option matching is strongly maximum-weight.

Apply Sections 3 and 4. In particular the assignment-saturation argument for covers remains valid for the lifted matching, even if its proposed replacement uses an unretained parallel option.

## 6. Locally finite interface graph: finite representative truncation

Assume (B). For every nonempty T contained in some module boundary, choose a vertex s(T) in T, and put q(T)=|N_J[s(T)]|+1. Keep the q(T) highest-weight distinct module options with boundary subset T (or all if fewer), breaking ties arbitrarily. This makes sense even for infinitely many such modules: for fixed T both signature weight ranges are finite integer sets. The reduced option hypergraph is locally finite: any option containing s has T subset N_J[s], finitely many choices of T, each with a finite retained list. A module token has at most 2^{|B_c|}-1 possible options. All option edges are finite.

Take a finite-change maximum-weight matching in the reduced system using Section 2. It also maximizes against finite improvements in the FULL option system. For suppose a full-system finite improvement uses an unretained option with subset T and token c. Remove just this option temporarily. Its q(T) retained alternatives all have at least its weight. Every candidate module c' with boundary containing T has B_c' subset N_J[s(T)]. Any option occupying that module token uses a nonempty subset of N_J[s(T)], and all occupied subsets are pairwise disjoint. Thus at most |N_J[s(T)]| candidate tokens are occupied. At least one of the q(T) retained candidates is free. Replace the unretained option by that candidate, keeping T unchanged. It introduces no boundary conflict; it does not disturb any other chosen option, including unprocessed options or unchanged options of the original matching. Repeat finitely many times. The resulting reduced-system matching still differs finitely from the original and has at least the alleged weight improvement, a contradiction.

Sections 3 and 4 now apply without any uniform upper bound on the sizes of the finite interfaces.

## 7. Full strong cardinality and limitations

The preceding arguments prohibit every strictly improving finite exchange. To pass to the original strong cardinal comparison, in a rank-r hypergraph a finite-change-maximal matching M is inclusion-maximal. For any competitor N, every edge in N minus M intersects an edge in M minus N; every edge of M minus N meets at most r edges of N. Thus |N minus M| <= r |M minus N|. When the right side is infinite, finite multiplication does not change cardinality. When M minus N is finite, both differences are finite and the finite optimum supplies the desired inequality. For an edge-cover C minimizing against finite changes, every selected edge has a private vertex (otherwise delete it). For any competitor D, assign each removed edge of C a private vertex, necessarily covered by an edge of D minus C. These chosen vertices are distinct, and each added edge covers at most r of them. Therefore |C minus D| <= r |D minus C|, and the same finite/infinite dichotomy proves strong minimality.

Empty hyperedges can be discarded for edge covers and included harmlessly in matchings. Isolated vertices only prevent covers, not matchings.

The general questions remain open. The proof reveals two distinct obstructions needed for a counterexample to strong optimality: at least one module must have three or more high-degree boundary vertices, and the boundary interaction graph must have a vertex of infinite degree. It does NOT prove that these two features must occur in the same component, nor that their presence suffices. The known Hollom–Shaw gadgets from Section 2 have arbitrarily large boundaries and dense interaction, so there is no conflict with their negative strong-maximality theorems.

A concrete next question is whether the special form of a one-edge-for-two or two-edge-for-one exchange can be captured by weaker local requirements on the option system without requiring strong weight maximality (which fails in general). A second route is to extend the graph reduction to modules with three-vertex boundaries using their additional signature inequalities, rather than arbitrary rank-four weighted option hypergraphs.

## Sources and priority

- Hollom and Shaw, *Counterexamples to conjectures on strong maximality and minimality*, arXiv:2511.13709v1, 17 November 2025, Section 4 Questions 4.1–4.2; published EJC 33(2) (2026), P2.11, DOI 10.37236/14243. The preprint text explicitly leaves both bounded-rank one-/two-edge exchanges open. Source text inspected 1 December 2026; PDF screenshot endpoint failed with cache miss. Their strong counterexamples are NOT solutions to the weaker questions.
- Aharoni et al., EJC 15(1), R136 (2008), arXiv:0911.4010, Theorem 1.8: strong maximum-weight matching for finite rational weight sets. This is a cited prior theorem, not a claimed new result.
- Scoped searches on 1 December 2026 for Hollom–Shaw/Tardos bounded-rank local matching and strong weighted graph matching located the original questions and the weighted theorem but no solution to Q4.1/4.2 or the finite-interface combination proved here. This is preliminary, not a comprehensive novelty review. No original-problem count increment.

The proof is noncomputational. No Lean proof claimed.
