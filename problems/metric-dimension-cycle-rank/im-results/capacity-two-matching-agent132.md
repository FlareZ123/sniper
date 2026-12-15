# Ternary endpoint rounding: a capacity-two matching reduction

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). New sufficient finite certificate for the arbitrary-depth pure-tree/terminal-sink case, with a precise combinatorial obstruction. This is not a proof of universal certificate feasibility or an endpoint counterexample when it fails.

## 1. Graph and variables

Use the graph, root \(r\), gate \(b\), fixed BFS tree, pure tree \(P\), sink notation and normalized codes of [the critical-LCA theorem](critical-lca-one-exposed-agent132.md), exact proof blob 26849ae61cd9fc1e6bf1875912cdcd11688091c3.

Fix \(M_0\) as follows: mark both gates, every binary sink, and if the gate is a sink select all its cotree parents instead of selecting the already marked gate on those edges. Thus there is a nonroot pure mark. For each other ternary sink \(z\), with BFS parent \(p\) and cotree parents \(q,w\), a variable has three literal types \(z,q,w\). A state selects exactly two distinct types, which is always realized by selecting one endpoint of each of the two cotree edges of \(z\): \(\{z,q\},\{z,w\},\{q,w\}\). Selecting the same physical pure vertex via different variables is allowed. A clause in this paper refers to the **variable-specific literal selection**, not merely whether its physical vertex happens to be marked via a different variable.

There are two kinds of clauses.

## 2. Shared-sink clauses (A136)

For each pair \(x,y\) of distinct same-height pure vertices, with equal distances to \(M_0\), no fixed pure mark in \(U=P_x\cup P_y\), and at least one shared ternary sink, require a selected pure cotree parent in the union. A shared gate sink already supplies a fixed pure mark, impossible here. If any shared variable has both cotree parents in \(U\), the requirement is automatic. Otherwise each shared ternary has exactly its BFS parent and one cotree parent in separate subtrees, with the other cotree parent outside \(U\). Form a clause of selecting the inside cotree parent for each shared ternary.

Retain inclusion-minimal nonautomatic unions, identifying ties. Satisfying a smaller union covers every discarded larger one containing it. This is A136's cutoff-free construction, [frozen proof §9](ternary-clause-orientation-agent136.md), independently reviewed by A123. The key read-twice property is geometric: two clauses with the same literal \(q\) of \(z\) have roots on the ancestry paths of \(p,q\), matched by depth, so their unions are nested. Thus each retained \(q\)- or \(w\)-literal occurs in at most one clause, and the two occurrences of a twice-occurring variable have opposite polarities.

Fulfillment ensures that no equal-height pure collision on the final marks can share a ternary, since its two pure subtrees would have to contain no pure mark.

## 3. New omitted-sink support clauses

For each variable \(z\), compute all critical pairs from the A132 theorem, using only the graph and fixed BFS choice, before choosing any variable states. In detail let
\[
a=\operatorname{lca}(q,w),\quad d=h(a),\quad
e=\max(h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w))).
\]
For \(e<h\le d+1\), put \(x=\operatorname{anc}(p,h)\), \(u=\operatorname{anc}(a,h-1)\). Include the unequal-height pair \((x,u)\) and equal-height pairs \((x,y)\) for pure children \(y\ne x\) of \(u\) that are ancestors of neither \(q\) nor \(w\). All these are explicit finite lists.

For every first vertex \(x\) of at least one such pair **not distinguished by the normalized distances to \(M_0\)**, demand that either \(P_x\) contain a marked pure vertex or it touch a marked ternary sink. This is automatic if:
* \(P_x\) contains a fixed pure mark;
* it touches a fixed marked ternary (the gate case);
* it contains a cotree parent of any ternary variable: every state selects either this parent or its sink, giving the demanded support.

Otherwise every touched ternary is a variable and is touched only via its BFS parent. Define a support clause \(B_x\) of the sink literals \(z\) for **all** these touched variables. It is nonempty since \(x\) arose from a critical pair.

Retain inclusion-minimal such nonautomatic subtrees \(P_x\). Pure subtrees are laminar. Each variable's BFS parent belongs to a nested chain of them, so its sink literal belongs to at most one retained support clause. In particular these clauses have disjoint variable sets. Fulfilling a retained smaller subtree supplies support in every containing discarded subtree, since a touched sink remains touched.

### Theorem 1 (sufficient certificate)

Any state assignment satisfying the two clause families gives literal endpoint selections which, after cotree-component maximization preserving existing marks, doubly resolve \(G\) within \(c(G)+2\) vertices.

**Proof.** Component maximization is as in A136: a cyclic cotree component can select all vertices, a tree component can select all but one previously unmarked vertex (or omit a gate from endpoint selections while retaining it as a gate). The old marks persist and every component has at most one unmarked vertex. All binary sinks remain marked. Shared clauses exclude any equal-height pure collision sharing a ternary. Thus the exact critical-pair theorem applies. A collision, if any, must be one of the critical pairs \((x,y)\) of an omitted sink. It is not distinguished by \(M_0\), so the support requirement at \(P_x\) is present or automatic. It supplies a pure mark or marked ternary rising descendant. For unequal heights \(x\) is the higher vertex and a rising mark separates normalized codes. For equal heights, a marked pure descendant separates by unique ancestry; a marked ternary touched by \(P_x\) would have to be touched by \(P_y\), contradicting the shared-clause exclusion. This eliminates every critical collision. The critical-pair theorem then handles all other pairs, including the binary-only two-port residue. Each selection is a literal endpoint and the number of cotree edges is \(c(G)\), giving the bound. ∎

## 4. Exact capacity-two matching

Build a bipartite graph of retained clauses and ternary variables, joining a clause to each variable occurring in it, labeling the edge by its required type \(q,w,z\). Each variable has degree at most three, and incident edges have distinct types: at most one of each cotree polarity by the ancestry lemma, and at most one sink type by laminar support retention. There is at most one occurrence of any variable in a clause.

**Theorem 2.** The formal two-family clause system is satisfiable iff the bipartite graph admits a matching covering every clause, with capacity two per variable. Equivalently, every set \(\mathcal C\) of clauses has \(|\mathcal C|\le 2|N(\mathcal C)|\).

Indeed an assignment gives at least one witness literal per clause; choose one. No variable can witness more than two clauses because the types are distinct and only two types are selected. Conversely such a capacitated matching chooses at most two distinct types of each variable; extend to a two-type state arbitrarily. The Hall condition follows by replacing every variable with two copies and using ordinary bipartite matching. This is a polynomial-time exact decision and certificate for the stated sufficient construction, not a necessary condition for arbitrary endpoint feasibility or even physical mark coverage.

### Equivalent one-drop flow

The special structure yields a smaller obstruction description. On the shared clauses alone, represent each twice-occurring variable by an edge between its two opposite clause nodes, a once-occurring variable by a free half-edge, and ignore variables with no occurrences.

* A component with a free half-edge or a cycle is solved entirely by ordinary states (mark sink and one cotree parent), orienting away from a free half-edge or cyclically on a cycle with trees outward.
* A component that is a tree with no free half-edge has one more clause than variables. It needs at least one double-parent state (drop the sink). Any single edge can serve: select both its types, orient the remaining two tree pieces away from its endpoints. Other variables are ordinary.

Call the latter components **deficient shared trees**. In any satisfying assignment we may reorient each nondeficient component to all ordinary states, and each deficient tree to just one of its previously dropped edges. These operations preserve all support clauses, since they only restore sink marks, and continue fulfilling all shared clauses. Thus it suffices and is necessary for the formal system to choose exactly one drop per deficient tree.

A support clause containing a variable from a nondeficient component is automatically met; remove it from this flow. For each remaining support clause \(B\), allow at most \(|B|-1\) selected drops. Every variable belongs to at most one such \(B\). Each deficient tree chooses a drop edge, which either has no active support clause (a free option) or uses one unit of the capacity of its unique \(B\).

Consequently the exact criterion is
\[
|\mathcal T|\ \le\ \sum_{B\in N(\mathcal T)} (|B|-1)
\]
for every collection \(\mathcal T\) of deficient trees with no free option, where \(N\) consists of all active support clauses touched by their variables. This is ordinary capacitated Hall after duplicating capacity slots. Trees with a free option may always use it. A negative maximum-flow certificate is a precise Hall deficiency in this construction, not a graph counterexample.

## 5. Structural sharpening of the residual

Say \(z\) is a trigger of the retained support clause at \(P_x\) if one of its critical pairs has first vertex \(x\) and is not distinguished by \(M_0\). There is at least one trigger, and it belongs to \(B_x\).

**Lemma.** If a trigger \(z\) lies in a deficient shared tree with at least two variables, then \(B_x\) contains at least two variables of that same tree.

Proof. In a deficient tree each variable has both opposite shared occurrences. Let the shallower of \(z\)'s two clause-pairs have depth \(i\). Their roots contain \(p,q\) in one union and \(p,w\) in the other, with the remaining cotree parent outside each. In particular \(q,w\) have different ancestors at depth \(i\), hence \(d=h(\operatorname{lca}(q,w))<i\). The trigger definition gives \(h(x)\le d+1\le i\), and \(x\) is ancestor of \(p\). The pure subtree of the \(p\)-side of either clause-pair is therefore contained in \(P_x\). Every shared variable in either of those clauses is touched by that subtree, so is in \(B_x\) (the nonautomatic support condition ensures it is touched only through its BFS parent). Since an edge of a tree with at least two edges cannot have both endpoints leaves, at least one of the two clauses contains another variable of this tree. ∎

Corollaries:

1. A unit support clause on a variable of a deficient shared tree necessarily corresponds to an isolated opposing-unit shared component (a single variable). The trigger must be that variable, and the lemma rules out a larger tree.
2. Any support clause containing at least two variables of the same deficient shared tree is automatic under the one-drop-per-tree rule.
3. After removing those and the support clauses incident to nondeficient variables, every remaining (dangerous) support clause has at least one trigger in a singleton deficient shared tree. All singleton trees are forced drops in this certificate. If a dangerous clause contains \(k\) variables in nonsingleton trees, it has residual capacity \(k-1\) for drops from those trees.
4. If every dangerous support clause has \(k\ge2\), the system is satisfiable. Indeed each nonsingleton deficient tree has at least two variables. For a set \(\mathcal T\) of such trees with no free option, every variable contributes one incidence to a neighboring dangerous clause, and there are at least \(2|\mathcal T|\) incidences. Each neighboring clause has residual capacity \(k-1\ge k/2\), so total capacity is at least \(|\mathcal T|\). The capacitated Hall test passes. Singleton drops and the automatically satisfied support clauses cause no further obstruction.

Thus the only possible obstruction to the universal sufficiency of this polynomial certificate is a dangerous support clause with zero or one nonsingleton variable (possibly in a larger Hall-deficient network). Its trigger is a singleton opposing-unit shared component. This is substantially more structured than arbitrary residual three-state SAT. It does not show that a literal endpoint DRS fails there: ordinary states that leave a sufficient shared clause unmet may still resolve all actual pairs, as the one-exposed theorem demonstrates.

## 6. Next mathematical step

For a unit support clause triggered by singleton \(z\), its pure subtree \(P_x\) contains only \(z\) among ternary sinks, touched via its BFS parent, and \(h(x)\le i\) for the shallower opposing pair. Hence both opposing clauses have singleton ternary sets. If all other touched ternaries are protected, the one-exposed theorem resolves it unconditionally. With multiple exposed sinks the extra boundary ports in the other arms are the remaining issue. The exact Hall deficiency isolates which support subtrees and singleton variables require a repair. An unsatisfiable certificate is not an admissible counterexample until unrestricted literal selections are excluded.

This is an author-level structural theorem and exact algorithm; independent review and external novelty remain pending. No new original-problem count. Original source: Bousquet et al., [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), Q4.
