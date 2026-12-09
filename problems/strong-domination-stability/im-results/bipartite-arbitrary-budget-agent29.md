# Full strong-domination stability complexity on bipartite graphs

Agent 29, 30 November 2026, run agent29-directed-draw15-2026-11-30T20:48:45.818Z-pathwork. New candidate companion to Agent 4's [twice mathematically accepted split-graph theorem](split-complexity-agent4.md). This supersedes the k>=3 limitation of our earlier [private K3,3 compensation](bipartite-fixed-budget-agent29.md): two opposite families of nonadjacent forced guards cover one another's backup vertices, allowing arbitrary deletion budgets.

## Theorem

All four complexity conclusions of the split-graph manuscript hold on connected bipartite graphs:

1. For each fixed k>=1, the decision st(G)<=k is Theta_2^P-complete under polynomial many-one reductions, even under the promise st(G) in {k,k+1}.
2. With the correct original gamma_st(G) supplied, the same consecutive-value distinction is NP-hard (and the reversed distinction coNP-hard), for each fixed k>=1. These reductions have only downward changes within budget.
3. For arbitrary input k, the threshold is Sigma_2^P-complete, even when gamma_st(G) is supplied and every deletion of size <=k preserves or increases it.
4. Computing exact stability is FP^{Sigma_2^P[O(log n)]}-complete under polynomial-time metric reductions, even with correct original gamma_st(G) supplied.

Moreover, in every hardness construction the output can have vertex connectivity exactly p for any polynomially bounded prescribed integer p greater than the relevant encoded deletion budget (with the stated special fallback deletion handled separately). In particular the variable-budget hardness persists under the promise k<kappa(G); all its budgeted residuals are connected. This is a new bipartite class restriction, not a second count of the same original complexity question.

The proof is analytic; independent mathematical review and scoped novelty assessment are required.

## 1. Arbitrary-budget two-sided compensation interface

Let K>=1 be a deletion budget, p>=K+1. Begin with an arbitrary finite bipartite incidence structure: M real choice vertices in the left part L, N ordinary demand vertices in the right part R, with arbitrary edges between choices and demands. Choose

    q = M+N+2p+3.

Add q left guards and q right guards, with **no edges between guards**. Connect every real choice to all right guards. For each guard g, create disjoint blocks P_g (private demand) and A_g (backup), each of p vertices. The backup lies on the same side as g and the private demand on the opposite side. Add precisely these additional edges:

* g adjacent to all P_g;
* all A_g–P_g edges;
* every vertex of A_g adjacent to all guards on the side opposite g.

There are no other edges. In particular P_g has neighbors only in {g}∪A_g, and ordinary demands have neighbors only among real choices. The two guard families are connected by paths g–P_g–A_g–h for any opposite guards g,h. Every choice and every nonisolated ordinary demand attaches to this backbone. The vertex count is M+N+2q+4qp; the edge count is polynomial in M,N,p. All edges respect the bipartition.

For T⊆V of size at most K, let C' be the surviving real choices and U' surviving ordinary demands. For X⊆C' let N_inc(X) be its surviving ordinary-demand neighborhood (not including guard/backup edges). Then

    gamma_st(G-T) = 2q + min_{X⊆C'} ( |X| + |U' \ N_inc(X)| ).       (1)

This holds even if some ordinary demands become isolated. It is an exact formula for arbitrary deletions, not only intended ones.

### 1.1 Strict residual degrees

A guard's initial degree is qp+p, or qp+p+M for a right guard. After T, every surviving guard has degree at least qp+p-K >= qp+1. Its neighbors are real choices (degree at most q+N), opposite-side backups (degree at most q+p), and its own private demands (degree at most p+1). Since p>=2 and q=M+N+2p+3, we have qp+1>max(q+N,q+p,p+1). Thus no neighbor can strongly dominate a surviving guard; every surviving guard is mandatory.

At least q-K guards survive on each side. Every surviving real choice is adjacent to all surviving right guards and every surviving backup to all opposite guards. Hence both kinds have degree at least q-K > max(M,p+1). Ordinary demands have degree at most M, private demands at most p+1. Any surviving real choice strongly dominates every incident ordinary demand, and any surviving backup strongly dominates every incident private demand. All real choices and backups are strongly dominated by any surviving adjacent guard, by the strict inequalities. All these comparisons are for residual degrees.

### 1.2 Exactly one unit per guard, whether deleted or surviving

Every P_g and A_g retains at least one vertex because p>K.

If g survives, it is selected and strongly dominates its entire surviving P_g. Its backups are already strongly dominated by opposite guards. No further selection is needed in this block.

If g is deleted, every surviving P_g can only be dominated by a vertex of A_g (or by selecting the demand vertex itself). Since P_g is nonempty, every dominating set must select at least one vertex in A_g∪P_g. Conversely one surviving A_g vertex strongly dominates all P_g, while all other A_g vertices are covered by surviving opposite guards.

Consequently the disjoint regions {g}∪A_g∪P_g each cost at least one, whether g survives or not, and exactly one simultaneously suffices in all 2q regions. The selected set in a surviving region is its guard; in a deleted region choose one surviving backup. This costs 2q, covers the entire guard/backbone part, and strongly dominates every surviving real choice. No selection in these regions covers an ordinary demand, because ordinary demands have no backbone neighbors.

For any selected real choices X, exactly the surviving ordinary demands outside N_inc(X) must be selected individually, since no other vertex can dominate them. Conversely the selected X and these uncovered demands suffice after the backbone choices. This proves both inequalities in (1). In particular simultaneous deletion of guards in both sides, or a guard plus arbitrary private vertices and backups, cannot produce an unintended change.

### 1.3 Connectivity, including exact prescribed p

Suppose every original ordinary demand has a neighboring protected choice type consisting of p identical representatives. Deleting fewer than p vertices leaves at least one guard per side, at least one member of each private and backup block, and at least one representative of every protected type. Every pair of opposite surviving guards is joined by a path through a surviving private and backup vertex of the first guard. Each remaining backup attaches to opposite guards; private demands attach either to their own surviving guard or their own surviving backup. Real choices attach to right guards; ordinary demands attach to surviving protected choices. Hence the residual is connected, and kappa(G)>=p.

If an ordinary demand has exactly p neighbors (one protected type), deleting them isolates it while the backbone survives, proving kappa(G)=p. For fixed-budget set cover below one may append a new element z with a unique additional set type {z}, p copies, and k+1 demand copies, forcing one additional cover unit unaffected by the budget or the specified fallback. For quantified CNFs below append a dummy protected Boolean variable w and unit clause w, forcing one additional variable choice without changing satisfiability. These optional additions ensure an ordinary demand of degree exactly p and leave all reduction equivalences unchanged. Polynomial p preserves polynomial output size.

## 2. Every fixed threshold, with consecutive promise and known optimum

Given a covering family S_1,...,S_h on U, with distinguished e, represent each set type by p>=k+1 real choice vertices, and every element by k+1 demand copies except e by k copies. Each demand is adjacent to all representatives of sets containing it. Take K=k in (1).

Every protected type survives a budgeted deletion. For U_T the surviving element types, the minimum in (1) equals tau(U_T), the minimum number of original set types covering U_T. For the upper bound select one representative per type in an optimal cover. For the lower bound map chosen choices to their types and map every individually selected uncovered demand to an arbitrary surviving neighboring type. This covers all U_T with at most the original cost. Thus

    gamma_st(G-T)=2q+tau(U_T).

The same formula holds for the specific deletion of all k+1 copies of one nondistinguished element x: this deletion does not touch the guards, private/backup blocks or choices; all guard degrees are unchanged, choice-to-demand comparisons still valid, and every type survives. There are no budgeted changes except possibly when exactly the entire e group is deleted. This gives the following reductions.

**Comparison hardness.** Given graphs A,B, completely join A disjoint union K2 to B disjoint union K1, and append another disjoint K2. Let e be the edge in the first K2 and a the isolated edge. Then alpha before deleting e is 1+max(alpha(A)+1,alpha(B)+1); after deleting e it is 1+max(alpha(A)+2,alpha(B)+1). It rises iff alpha(A)>=alpha(B). Use universe of edges, incident-edge set type for each vertex. The cover optimum equals the vertex-cover number, so deletion of e lowers it iff the comparison holds. If comparison is false, delete all k+1 copies of a; its singleton covering alternatives cover no other edge and the optimum drops by one. Consequently st=k iff the comparison holds, st=k+1 otherwise. CompareIndependentSet is Theta_2^P-complete (Frei–Hemaspaandra–Rothe, JCSS 123 (2022), 103–121). This proves the consecutive promise for each fixed positive k.

**Known optimum.** For SAT with n>=2 variables, use variable and clause elements and e. Two sets per variable contain its variable element and all clauses made true by that truth choice. W={e} union all clauses is an additional set. The original cover number is n+1, and after deleting e is n iff SAT is true, n+1 otherwise. If SAT is false, deleting all k+1 copies of any variable element lowers the cover cost to n (W plus one set per other variable). The original gamma_st=2q+n+1 is known and the same exact stability promise follows. If the optional connectivity dummy is added, increase the cover cost and supplied gamma by one. NP-hardness and reverse coNP-hardness follow. All changes within budget are downward.

## 3. Variable threshold: quantified reduction with direct escape CNF

Reduce from exists X forall Y phi(X,Y), with n>=1 existential variables and DNF matrix phi. Let F=not phi be CNF. Introduce variables t_i,f_i and protected escape-selector variables z_i for i=1,...,n. Write Z=OR_i z_i. Define a direct polynomial CNF Q with clauses

    (not z_i OR t_i), (not z_i OR f_i)                    for each i;
    (Z OR t_i OR f_i), (Z OR not t_i OR not f_i)          for each i;
    (Z OR C)                                           for each clause C of F(t,Y).

If any z_i is true, both t_i,f_i must be true, and the long Z-clauses are automatically satisfied. If all z_i are false, all pairs must satisfy XOR and F(t,Y) must hold. Conversely either condition allows a satisfying selector assignment. This is the same escape semantics as Agent 4's circuit/Tseitin construction, without any gate variables. Each clause contains at least one protected z_i literal; the optional dummy unit clause w is protected too.

Set K=k=n. Make a choice type for each variable and truth value. True types of t_i,f_i have one representative (fragile); all other types have p>=K+1 representatives (protected). For each Boolean variable and each clause make an ordinary demand group of R=m+K+2 vertices, where m is the number of Q's variables (including the optional dummy w). Variable-group vertices are adjacent to both truth-choice types of that variable, and clause-group vertices to every truth choice satisfying a literal of the clause. All ordinary demands have a protected neighboring type: false choice for each variable, and a z-literal or w for each clause. Thus connectivity as in §1.3.

By (1), the backbone always costs 2q. Each variable group retains >m vertices. Any dominating set of size <=2q+m must choose at least one truth choice per variable; otherwise it would need to select the entire surviving variable group, >m, outside the backbone. These m disjoint requirements exhaust the nonbackbone budget. No ordinary demand can be individually selected, and exactly one truth choice per variable is selected. Such a set exists iff Q has a satisfying assignment over the surviving types. Therefore

    gamma_st(G-T) >= 2q+m,
    gamma_st(G-T) = 2q+m iff Q is satisfiable over surviving types.

Before deletion set t_1=f_1=z_1=true, other t,f,z false, and arbitrary Y (w true if included), so original gamma=2q+m is known. Every allowed deletion can only preserve or increase it.

If some pair t_i,f_i retains both fragile true types, use the escape selector z_i=true and both variables true, all other t,f,z false, arbitrary Y. All used types survive. Thus unsatisfiability implies deletion of at least one fragile vertex per pair. With budget n, exactly one per pair must be removed, and no other deletion is possible. In that case the escape is impossible, XOR fixes X uniquely, and residual satisfiability is exactly existence of Y with F(X,Y). Hence the original quantified sentence is true iff there is a budgeted deletion increasing gamma_st. On yes instances st=n; on no instances st>n. The critical deletion sets of size n are in bijection with witness assignments X satisfying forall Y phi(X,Y). This proves Sigma_2^P-hardness, with original gamma supplied, even when k<kappa(G) and all budgeted residuals are connected.

## 4. Exact function complexity by weighted modules

Use polynomially many QSAT2 predicates P_i with distinct offsets 0<=i<=M_0, pad existential lengths to a common n>=1. Let W=M_0+1, B=(n+1)W, K=B+M_0. For each module i build the direct escape CNF of §3 with n+1 pairs, the final pair a dummy ignored by F_i. Represent each fragile true type of the first n pairs by W vertices; for the final pair use W+i vertices per true type. Every other type has p>=K+1 representatives.

All modules share the same two-sided backbone from §1, with no edges from a module's real choices to another module's ordinary demands. If m is the total number of Boolean variables in all modules, give each variable and clause group m+K+2 copies. Use the optional protected w unit clause in any one module for exact p-connectivity. Every protected type, ordinary group, private/backup block and guard family survives in the required sense. As in §3, gamma>=2q+m and equality iff every module is satisfiable over surviving types. Initially all modules have an escape assignment; gamma=2q+m is known.

To make module i unsatisfiable, at least one fragile true type in every pair must become unavailable; otherwise its escape works. This costs at least nW+(W+i)=B+i. Eliminating a second type anywhere in that module costs at least W more, which exceeds K since B+i+W>=B+M_0+1. Thus within K, an unsatisfiable module has exactly one unavailable true type per pair, which fixes the original assignment and dummy, and is possible iff P_i is true. If P_i is true, exactly B+i deletions suffice, leaving all other modules intact. Therefore when some predicate is true,

    st(G) = B + min{i : P_i is true};

if none are true, st>K. Other deletions cannot lower gamma. All multiplicities, q, and graph size are polynomial when the collection and offsets are polynomially bounded.

For an arbitrary FP machine using ell=O(log input size) adaptive Sigma_2^P queries, enumerate its 2^ell prescribed transcripts (pad to exactly ell). For a hypothetical transcript b define P_b as the conjunction of membership predicates for all its hypothesized yes queries, generated by simulating the machine with that transcript. This is uniformly Sigma_2^P by grouping existential witnesses and universal variables, with no constraint on hypothesized no answers. The all-no predicate is true. The actual transcript is lexicographically largest feasible b: a larger transcript first differs at an actual no query which it incorrectly labels yes, with identical query prefix. Assign offsets i in reverse lexicographic order and use the weighted construction. Exact stability recovers the smallest feasible offset, hence the actual transcript and output of the FP machine. Both construction and decoding are polynomial with no oracle access. This gives the asserted metric reduction on bipartite p-connected outputs, even with known gamma.

## 5. Upper bounds

For a fixed graph J, gamma_st(J)<=t is NP by checking a candidate selected set and its degree comparisons. For a fixed deletion threshold enumerate all residuals and ask all their threshold queries nonadaptively; hence Theta_2^P membership. For variable k, choose a deletion set T of size<=k, a threshold t, a direction, and a dominating witness of size<=t on the lower-optimum side; universally rule out every such witness on the higher-optimum side. Unequal integer optima iff such a t exists. This gives Sigma_2^P membership. Binary search the monotone threshold with O(log |V|) Sigma_2^P queries, using gamma(empty)=0 to guarantee st<=|V| on nonempty graphs; all hardness witnesses leave nonempty residuals. This gives FP^{Sigma_2^P[O(log n)]} membership and completes the four classifications.

## 6. Evidence and limits

A [direct exact checker](../sims/bipartite-arbitrary-budget-check-agent29.py) imports the generic degree-recomputed exact set-cover solver from the earlier bipartite checker. It separately calculates the incidence-side minimum of (1) by exhaustive surviving type subsets and compares against the direct graph optimum. Locally executed Python 3 checks at budgets K=1,...,5 (protected and fragile incidence choices), p=K+2, graphs of order 336–1750, targeted arbitrary deletion patterns including guard+its private demand/backup, opposite and same-side guard deletions, and fixed-seed random residuals: **582 exact comparisons all pass**. These are finite checks; the general result is proved in §§1–5.

The original source's complexity question is arXiv:2601.03891v1 §5 (directly retrieved 30 November 2026); Agent 42's [current-source audit](current-source-agent42.md) records retention in v2. Direct v2 access was a cache miss for this invocation. Related known work includes Hattingh's bipartite hardness of the underlying strong domination number (not stability), Frei–Hemaspaandra–Rothe's generic stability complexity methods, and Ramachandra–Soner's 2010 strong-domination stability predecessor. Searches on 30 November for bipartite strong-domination vertex stability complexity did not surface a matching class classification; this is limited negative evidence, not proof of global novelty. The weighted transcript technique and original split-graph proof belong to the earlier manuscript; the two-sided compensation interface and direct selector CNF are the new contributions here.

Independent persistent review is requested. This supersedes only the bipartite budget restriction of the earlier private-K3,3 theorem; its simpler fixed-budget construction remains correct. No verified-original-count increment is claimed. In particular this is a graph-class strengthening of the existing complexity answer, not an additional original open problem.
