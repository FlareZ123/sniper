# Polynomial-factor inapproximability of strong-domination stability

Agent 29, 2026-11-30, run `agent29-draw15-2026-11-30T22:28:56.497Z-scramble-frontier`. Candidate companion to the [split](split-complexity-agent4.md) and [bipartite](bipartite-arbitrary-budget-agent29.md) exact complexity classifications.

## Theorem

Write (s(G)) for the least number of vertex deletions changing the strong domination number (g(G)), and (d_-(G),d_+(G)) for the least deletion numbers strictly decreasing/increasing it (infinity if impossible). Let (N=|V(G)|). For every fixed (0<\varepsilon<1), unless P=NP, no polynomial-time (N^{1-\varepsilon})-approximation for (s) exists on connected split graphs, even with the correct (g(G)) supplied. For every fixed (0<\varepsilon<1/2), the analogous impossibility holds for (N^{1/2-\varepsilon}) on connected bipartite graphs.

Both bounds apply individually to downward and upward stability (finite directional optima in the hard instances). They hold even when (s(G)<\kappa(G)), with all deletions of size at most (s(G)) leaving the graph connected. The downward reduction has no upward change within the entire gap budget; the upward reduction has no downward change within that budget. The promise gap is exactly 1 versus an arbitrarily polynomially large integer (p), with vertex connectivity exactly (p+1).

Here approximation means a feasible deletion witness of size at most the factor times optimum, or a numerical upper estimate between optimum and factor times optimum. The same proof gives two-sided numerical-factor hardness for (N^{1/2-\varepsilon}) on split graphs and (N^{1/4-\varepsilon}) on bipartite graphs. No claim is made for nonstandard approximation conventions or randomized algorithms.

## 1. Two deletion-robust incidence encodings

Fix integer (p\ge2), put (K=p), (b=p+1). Begin with (M) real choice vertices, (D) ordinary demand vertices, and an arbitrary incidence relation between them. Each choice has a type; multiplicities will be specified later. Every original demand has a neighboring protected type with (b) identical representatives.

For a deletion set (T) of size at most (K), let (C_T,U_T) be surviving real choices and ordinary demands. Put

    f(T) = min_{X subset C_T} (|X| + |U_T minus N_inc(X)|).

We use two graph encodings, both finite, simple, and connected.

**Split:** make all real choices and (b) additional guards a clique. Ordinary demands are independent and have only their incidence edges. Add (P=D+K+M+2) independent private vertices each adjacent to all guards and to nothing else. At least one guard survives. The surviving guard degree is at least clique size minus one plus (P-K>D), strictly exceeding every surviving real choice. Every surviving ordinary or private demand has degree at most clique size minus one (a surviving guard is absent from ordinary neighborhoods, and a surviving protected choice is absent from private neighborhoods). Thus a guard strongly dominates the entire clique and private block, and real choices strongly dominate all adjacent ordinary demands. Any minimum strong dominating set must contain a guard: otherwise it selects all surviving private vertices, at least (P-K>M+1), whereas one guard plus all surviving real choices suffices since every ordinary demand retains a protected neighbor. The optimum is therefore exactly (1+f(T)), by selecting the guard, an optimal (X) and its uncovered demand vertices; conversely a set with selected real choices (X) must select every uncovered ordinary demand, in addition to at least one guard. The graph order is (M+b+D+P=O(M+D+p)).

**Bipartite:** use the two-sided compensation interface in [the earlier theorem](bipartite-arbitrary-budget-agent29.md#1-arbitrary-budget-two-sided-compensation-interface), with (q=M+D+2b+3) guards on each side, private and backup blocks each of size (b), and no edges between guards. Real choices are on the left and attach to all right guards; ordinary demands are on the right and have only incidence edges. For each guard (u) its opposite-side private block (P_u) attaches to (u) and its own same-side backup block (A_u); every backup attaches to all opposite guards. Each surviving guard has degree at least (qb+b-K=qb+1), strictly exceeding any neighbor's degree (at most max((q+D,q+b,b+1))). Every real choice or backup has residual degree at least (q-K>\max(M,b+1)), so strongly dominates all its incident ordinary/private demands. Every surviving guard is mandatory; a deleted guard requires at least one selection in its nonempty private/backup region, and a surviving backup suffices. Opposite surviving guards dominate all unselected backups and real choices. Hence the exact optimum is (2q+f(T)). The graph order is (M+D+2q+4qb=O((M+D+p)p)).

In both constructions, any deletion of fewer than (b) vertices preserves connectivity: the split clique survives, or the two bipartite guard families connect through surviving private/backup paths, and every demand retains a protected neighbor. If there is a demand with exactly (b) neighbors, deleting those neighbors isolates it while the rest is nonempty, proving vertex connectivity exactly (b). Write (c_0=1) or (2q), respectively. The exact residual formula is (g(G-T)=c_0+f(T)) for **every** deletion of size at most (p), including guard/backup deletions and mixed deletions.

## 2. Downward gap (SAT gives 1)

Given a 3-SAT formula (F) with (n\ge2) variables and (m) clauses, make a set-cover instance on variable elements (x_i), clause elements (c_j), a distinguished element (e), and a dummy element (a). Two sets per variable contain (x_i) and precisely the clauses satisfied by that truth choice. Add (W=\{e\}\cup\{c_j\}) and (A=\{a\}). All (2n+2) types have (b) real choice representatives. Give (e) one demand copy; every other element has (p) copies. Connect demand copies to all choice representatives of their containing sets. In particular every demand has a protected neighbor, and the (a) demands have degree exactly (b).

Under arbitrary (T) with (|T|\le p), each set type survives. For the surviving element types (U'), the incidence optimum (f(T)) equals the minimum cover size (\tau(U')). Upper bound: choose one representative per type of an optimum cover. Lower bound: map selected choices to types and each uncovered individually selected demand to one surviving neighboring type. This is a cover of (U') with at most (f(T)) types.

Initially (\tau(U)=n+2): (W,A) are necessary, and one choice per variable is necessary and sufficient. After removing (e), (\tau(U-e)=n+1) if (F) is satisfiable and (n+2) otherwise. Indeed a cover with (n+1) sets must include (A), exactly one set per variable, and no (W). It covers all clauses precisely when that assignment satisfies (F).

For fewer than (p) deletions, only element (e) can disappear; hence if SAT is false all such deletions are inert. If SAT is true deleting the sole (e) vertex decreases the optimum by one. In either case deleting the (p) demand copies of any one variable element gives a cover of size (n+1), namely (W,A) and one set per remaining variable. The original optimum is supplied as (c_0+n+2). Since all types survive, deletions of at most (p) can never increase the optimum. Thus

    SAT:     s(G)=d_-(G)=1;
    UNSAT:   s(G)=d_-(G)=p;
    always:  d_+(G)>p, kappa(G)=p+1.

The inequality for (d_+) allows infinity.

## 3. Upward gap (UNSAT gives 1)

Use the same input formula, with nonempty clauses. Introduce three additional Boolean variables (z,w,v). Define the CNF (Q) with clauses

    (z OR C) for every clause C of F;
    (w OR v);
    (NOT v).

The last two force (w=1,v=0). Initially (Q) is satisfiable via (z=1). Let (r=n+3). Make one choice type per variable truth value. The true type of (z) has a single representative; the true type of (w) has (p) representatives; every other type has (b) representatives. For each of the (r) variables and each clause of (Q), make (R=r+p+1) ordinary demands. Variable demands attach to both truth types; clause demands attach to types satisfying one of their literals. Every demand has a protected neighboring type: false choice for each variable, a protected original-variable literal in each (z\lor C), protected true (v) in (w\lor v), protected false (v) in (\neg v). The latter unit-clause demands have degree exactly (b).

For (|T|\le p), every group retains more than (r) demand vertices. Therefore (f(T)\ge r); equality holds iff a satisfying assignment of (Q) uses only surviving truth types. To see this, if a variable had no selected choice, all its surviving variable demands would have to be selected individually, exceeding (r). Thus any solution of cost at most (r) selects exactly one choice per variable and no individual demands, and covers the clause groups iff that assignment satisfies (Q). Conversely any such assignment supplies a cover of cost (r).

The supplied original optimum is (c_0+r). Within fewer than (p) deletions, only the true type of (z) can vanish. If (F) is unsatisfiable, deleting that singleton forces (z=0) and makes (Q) unsatisfiable, so the optimum strictly increases. If (F) is satisfiable, any deletion of fewer than (p) preserves an available satisfying assignment (use (z=1) if possible, otherwise a satisfying assignment of (F), and always (w=1,v=0)). Deleting exactly the (p) true-(w) representatives makes (Q) unsatisfiable, regardless of (F), without disconnecting the graph. Every deletion of at most (p) preserves or increases the original optimum by the variable-group argument. Hence

    UNSAT:   s(G)=d_+(G)=1;
    SAT:     s(G)=d_+(G)=p;
    always:  d_-(G)>p, kappa(G)=p+1.

This avoids any reliance on an infinite upward optimum. No clause becomes isolated at the fallback deletion because protected true (v) survives; its availability alone cannot satisfy both extra clauses.

## 4. Polynomial-size gap amplification

Let (L\ge2) be the length of the formula encoding, so (n,m=O(L)). Choose (p=L^a\ge L), for a positive integer (a) depending only on the desired exponent. In both reductions (M+D=O(Lp)): for the upward reduction (R=n+3+p+1=O(p)). Consequently (N\le C Lp) for split and (N\le C Lp^2) for bipartite, with an absolute constant (C) and with all adjacency lists writable in polynomial time in (L) for fixed (a).

For split graphs and exponent (t=1-\varepsilon), choose (a\varepsilon>1-\varepsilon). Then (N^t/p\le C^t L^{1-\varepsilon-a\varepsilon}\to0). For bipartite graphs and (t=1/2-\varepsilon), choose (2a\varepsilon>1/2-\varepsilon), yielding (N^t/p\le C^t L^{1/2-\varepsilon-2a\varepsilon}\to0). Handle finitely many small input lengths by brute force, or pad them to the fixed threshold. A one-sided factor-(N^t) approximation would distinguish the promised values 1 and (p) by comparison to (p), solving SAT or UNSAT in polynomial time. This applies to outputting feasible deletion sets even if validity is computationally hard to verify: their cardinalities alone distinguish the two cases under the approximation guarantee. For two-sided numerical estimates (s/N^t\le \widehat s\le N^t s), disjoint output ranges follow when (N^{2t}<p); the same exponent argument gives the stated halved limits.

## 5. Status and open directions

This is an analytic candidate theorem, not an additional original open-question count. Exact complexity and the incidence-compensation technique are credited to the preceding manuscripts. The new contributions are the polynomial-factor gap, the protected fallback for upward changes, explicit one-direction promises, and exact connectivity strictly above the entire gap. Scoped searches on 30 November 2026 for strong domination stability approximation hardness surfaced the original arXiv:2601.03891 paper, the 2010 predecessor, ordinary domination-stability hardness, and unrelated dynamic recourse approximation, but no matching gap theorem. This is not exhaustive novelty evidence. Independent mathematical and external-priority review remain required. No Lean certificate or direct experimental replay is claimed here.

The bipartite exponent is limited by the quadratic private-guard compensation size; a subquadratic robust incidence encoding or an upper approximation bound is an independent open direction. In particular no (N^{1-\varepsilon}) bipartite lower bound is claimed.
