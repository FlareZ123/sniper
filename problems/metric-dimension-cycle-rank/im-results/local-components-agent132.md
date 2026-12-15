# Local cotree-component certificates and the isolated ternary residual

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). New author-level all-order classes, extending the [exact candidate test](exact-candidate-stars-agent132.md). No claim of unrestricted Q4 or unrestricted multi-isolated endpoint rounding.

## 1. Setup and component-local meaning

Let \(G\) be finite, simple, 2-connected and bipartite, with prescribed root \(r\), gate \(b\ne r\), and fixed BFS tree. Every nonroot nonsink has one lower neighbor, itself a nonsink; each terminal sink has two or three distinct lower pure neighbors. The pure vertices induce a rooted tree \(P\). The cotree graph \(F\) consists of the non-BFS sink incidences. Use the ordinary and critical candidate pairs for each nongate ternary from the [exact candidate test](exact-candidate-stars-agent132.md). Its theorem says that if every binary sink is marked, there is a nonroot pure mark, and at most one vertex of each \(F\)-component is unmarked, then separating all those candidate pairs suffices for a DRS. Each ordinary pair has exactly its corresponding cotree parent as a local distinguisher; each critical pair has exactly the ternary sink as local distinguisher.

Call a component *locally certified* if its endpoint choices separate every candidate pair associated with its own ternary sinks, using only marks in that component (normalized by the global root height). This is stronger than resolving those pairs with all graph marks. Component certificates can therefore be combined without interactions.

A connected cotree component is bipartite between sinks and pure parents; binary sinks have cotree degree one, ternary sinks degree two. A cyclic component can select all its vertices by a cyclic orientation of a spanning unicyclic subgraph with remaining trees oriented outward. A tree component can select all vertices except any prescribed one by orienting away from it. If that vertex is a gate, all vertices are marked after including the gate.

## 2. Every nonisolated ternary component is locally certifiable

**Theorem 1.** Every cotree component containing a ternary sink and at least one other sink admits a literal endpoint selection marking all its binary sinks and separating all candidate pairs of its own ternaries, with no help from any other component. The component may have arbitrary size, and the pure tree arbitrary depth and branching.

**Proof.** Cyclic components or components containing a gate can mark every vertex, so the exact local distinguisher identities immediately give the claim. In a tree component containing at least two sinks and at least one ternary, there is a pure vertex \(w\) incident in \(F\) to a ternary and another sink: follow a shortest path from a ternary to any other sink, whose first two edges share such a pure vertex.

First mark every vertex of this component except \(w\), using the outward tree orientation. All sinks are marked, so all critical pairs of its ternaries are separated by their own sink. All ordinary pairs except possibly those whose local distinguishing type is \(w\) are separated by their own cotree parent.

If there is no remaining ordinary failure, this is the local certificate. Otherwise let \(z\) be a ternary incident to \(w\) whose ordinary pair \(A,B\) of depth \(i\) is not separated by the component marks. Write its BFS parent as \(p\in P_A\), its other cotree parent as \(q\), and \(w\in P_B\). Necessarily
\[
i>\max\{h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w)),h(\operatorname{lca}(q,w))\},
\]
so the two pure subtrees are disjoint and \(q\) lies outside their union.

Take another sink \(t\ne z\) incident to \(w\) in this component. It is marked and touched by \(P_B\). Equality of ordinary distances to \(t\) forces it to be touched by \(P_A\) as well, by height-tightness. No marked pure vertex is in either subtree. If \(t\) is binary, its other parent is its BFS parent \(p_t\in P_A\). If it is ternary, its other cotree parent \(v_t\ne w\) is marked, hence not in \(P_A\cup P_B\); again its BFS parent \(p_t\) belongs to \(P_A\).

Now change the component hole from \(w\) to \(z\): mark every vertex except \(z\). Every cotree parent of every ternary in this component is marked, so all ordinary pairs are separated. All critical pairs except \(z\)'s are separated by their own marked sink. For any critical pair of \(z\) with first vertex \(x_j=\operatorname{anc}(p,j)\), its depth satisfies
\[
j\le h(\operatorname{lca}(q,w))+1\le i .
\]
Thus \(x_j\) is an ancestor of \(A\), and the still marked \(t\) is a rising descendant. This separates the unequal-height critical pair by normalized height support.

For an equal-height critical pair \(x_j,y\), the vertex \(y\) is ancestor of neither \(q\) nor \(w\), and its subtree is disjoint from \(P_{x_j}\). It cannot touch \(t\) via \(p_t\) (in \(P_A\subseteq P_{x_j}\)) or via \(w\). If \(t\) is ternary and \(y\) is ancestor of \(v_t\), the marked pure vertex \(v_t\) already separates the pair by height-tightness. Otherwise \(y\) touches no parent of \(t\); the marked sink \(t\) separates by height-tightness. This proves the certificate for all critical pairs of the omitted sink and completes the proof. ∎

**Corollary 1.** Independently certify every cyclic, gate-containing, or multi-sink cotree component. Binary-only components can mark all their binary sinks (omit a pure center when necessary). The only remaining ternary components are trees with exactly three vertices \(\{z,q,w\}\), where \(z\) has two cotree parents and neither is incident to any other cotree edge; no gate is in the component. Call these *isolated ternaries*. They have three literal states, omitting one of \(z,q,w\).

In particular, if there are no isolated ternaries, the arbitrary prescribed-pair BFS endpoint theorem holds with at most \(c(G)+2\) marks, without a shared-clause or Hall assumption. This covers any number of interacting ternaries in large cotree components, including components connected by binary cotree leaves.

## 3. One free isolated ternary after all other candidate lists are resolved

The earlier one-exposed theorem required all other sinks marked and their ternary parents protected. The following strengthens that hypothesis to **independent resolution of the other exact candidate lists**, permitting omitted and exposed ternaries outside the free component.

**Theorem 2.** Let \(z\) be one isolated ternary, with BFS parent \(p\) and cotree parents \(q,w\). Suppose the marks \(M_0\) outside its three-vertex component contain the gates, all binary sinks, a nonroot pure vertex, and all but at most one vertex of every other cotree component. Suppose every ordinary and critical candidate pair of every other nongate ternary is separated by \(M_0\). Then at least one of the three literal states of \(z\) separates all its candidate pairs, and hence completes a DRS if the outside marks themselves were valid endpoint choices. The proof of the local completion also permits temporary fully marked outside components.

### A one-down exclusion with a free sink

Let \(x,y\) be distinct same-height pure vertices equal in distance to \(M_0\), with pure descendant subtrees \(X,Y\). Assume each of the three parents of \(z\) has no marked pure descendant in \(M_0\); these parents need not all lie in \(X\cup Y\).

There is no touched marked ternary \(t\ne z\): it would be touched by both subtrees, each containing no marked pure vertex. Since its cotree component has at most one unmarked vertex, sharing requires its BFS parent and exactly one unmarked cotree parent in separate subtrees, the other marked cotree parent external. The pair is an ordinary candidate of \(t\), contradicting the hypothesis. A gate ternary has both cotree parents marked and cannot be shared.

Suppose an unmarked ternary \(t\ne z\) is touched, choosing one of minimum height among such touched ternaries. Exchange \(x,y\) so its BFS parent is in \(X\); both cotree parents \(q_t,w_t\) are marked and external, and \(t\) cannot be touched by \(Y\). Put \(h=h(x)=h(y)\), \(k_t=h(t)-1\). The route from \(x\) through \(t\) to \(q_t\) has length \(k_t-h+2\), which is exact by bipartite parity and unique pure ancestry. Equality to \(q_t\) gives the same distance from \(y\). Any shortest such walk from \(y\) has exactly one decreasing step. A later down-step at a pure vertex immediately backtracks. A down-step from a marked binary sink stays in \(X\cup Y\), since that sink is shared and has two parents, so the remaining pure rising path cannot reach external marked \(q_t\). A down-step from \(z\) cannot reach marked \(q_t\) either: it lands on one of the three parents of \(z\), none with a marked pure descendant. A marked ternary other than \(z\) is not touched. An unmarked ternary \(s\ne z\) of smaller height than \(t\) is excluded by minimality, and one of greater height cannot be used in a one-down walk ending at height \(k_t\). At the same height the down-step must land directly on \(q_t\). It cannot be \(t\) (not touched by \(Y\)); a distinct omitted \(s\) with cotree parent \(q_t\) would give two omitted sinks in the same component, and with BFS parent \(q_t\) would have every parent marked. Thus the down-step is the first step, and \(q_t\) descends from the pure parent of \(y\). The identical reasoning applies to \(w_t\).

Consequently \((x,y)\) is a critical pair of \(t\): \(x\) is an ancestor of its BFS parent, neither cotree parent descends from \(x\) or \(y\), and the parent of \(y\) is an ancestor of both cotree parents. This contradicts independent separation of every other critical list. We have proved that **such an equal pair touches no ternary except possibly the free \(z\)**. Every binary touched by one is shared.

### Applying the exclusion to the two ordinary states

If either ordinary state of \(z\) separates all of its pairs, use it. Otherwise there are two unseparated ordinary pairs relative to \(M_0\), one along the \(p,q\) ancestry and the other along \(p,w\), because the two selected types in an ordinary state separate all the other local types. Relabel \(q,w\) so the shallower pair is \(A,B\) at depth \(i\) with \(p\in P_A,q\in P_B\), the deeper pair \(C,D\) at depth \(j\ge i\) with \(p\in P_C,w\in P_D\). These satisfy \(P_C\subseteq P_A\) and \(P_D\cap(P_A\cup P_B)=\varnothing\). Each pair has no marked pure descendant in either subtree; together they show that none of the three parents of \(z\) has a marked pure descendant.

Apply the one-down exclusion to both pairs. Their full touched sets consist only of \(z\) and shared binary sinks. Every sink touched by the deeper pair also touches the shallower \(P_A\), hence \(P_B\). A binary would then have parents in three disjoint subtrees \(P_C,P_D,P_B\), impossible. Thus the deeper set is exactly \(\{z\}\).

If the shallower set contains an additional binary \(t\), the state omitting \(z\) resolves all its candidates. Indeed both cotree parents are then marked. Every critical first vertex \(x_h\) has depth \(h\le h(\operatorname{lca}(q,w))+1\le i\) and is ancestor of \(A\); the marked binary \(t\) is its rising descendant. Its other parent in \(P_B\) cannot descend from any equal-height critical partner \(y\), since \(h\le i\) and this would force \(y\) to be an ancestor of \(q\). Thus \(t\) separates both unequal and equal critical pairs as in the one-exposed theorem.

### The singleton private-tail contradiction

It remains to show that both full touched sets cannot be singleton. Then the four subtrees of the ordinary witness pairs are private pure paths to their respective parents of \(z\). For any mark \(s\in M_0\), the distance along a private path at offset \(a\) below its top of depth \(l\) is
\[
\min\{a+1+d(u,s),\ k+1-l-a+d(z,s)\},
\]
where \(u\) is the upper parent and \(k=h(z)-1\). The first term increases with \(a\), the common second term decreases. Equality at the tops of two same-depth private paths therefore propagates down to their terminal pure parents. Both ordinary equalities give
\[
d(p,s)=d(q,s)=d(w,s)\quad(s\in M_0).
\]

Propagate these triple equalities upward while their same-height ancestors are distinct. Their three pure subtrees contain no marked pure vertex. Any marked sink touched by one is touched by all three; a binary cannot, and a marked ternary other than \(z\) would have a marked cotree parent in the union. Applying the one-down exclusion to each pair (all three parents of \(z\) still have no marked pure descendants) excludes other omitted ternaries as well. Hence all three subtrees are private paths to \(z\). For a mark \(s\) let \(D=d(p,s)=d(q,s)=d(w,s)\); then \(d(z,s)=1+D\). At ancestor height \(h\) the inductive distance is \(D-(k-h)\), whereas exiting through \(z\) costs \(D+(k-h)+2\). Thus every shortest exit uses the respective upper parent and triple equality propagates.

If all three ancestors first merge at one parent, the preceding three private subtrees with \(z\) have just that common boundary vertex. Its deletion disconnects them from the root, or, if the boundary is the root, from the nonroot pure mark outside the subtrees. This contradicts 2-connectivity.

If precisely two first merge, the two distinct resulting ancestors at the same height have equal distances to \(M_0\) and their disjoint pure subtrees contain all three parents of \(z\). The one-down exclusion again rules out all other ternaries. All binary sinks touched by either subtree are marked and shared, with both parents within the union. The free \(z\) is shared and all its parents lie inside. The two subtrees with their incident sinks form a closed two-port region. Equality propagates to the upper parents by the shortest-exit argument, maintaining all three \(z\)-parents in the union, until the same articulation contradiction. This proves Theorem 2. ∎

**Corollary 2.** The endpoint theorem holds for arbitrary numbers of ternary sinks whenever there is at most one isolated nongate ternary component. All other components are independently certified by Theorem 1, and Theorem 2 handles the single residual. This is strictly broader than the one-exposed theorem's hypothesis: the independently certified components may have omitted sinks or exposed marked ternaries.

## 4. Acyclic interaction among isolated ternaries

After fixing the local certificates, let \(M_*\) denote their marks, binary sinks and gates. Each remaining isolated ternary \(z\) has a three-vertex selectable set \(V_z=\{z,q,w\}\); these sets are disjoint. For its candidate list, discard every pair already separated by \(M_*\) and every pair distinguished by at least two vertices of any other isolated \(V_t\) (such a pair is separated under every state of \(t\)). For a remaining pair of \(z\), draw a directed dependency \(z\to t\), \(t\ne z\), if exactly one vertex of \(V_t\) distinguishes it. A pair with no such dependencies has only its local distinguishing type available, hence a unit requirement. The graph is computable by exact distances.

**Theorem 3.** If the dependency digraph on isolated ternaries is acyclic, there is a literal DRS within \(c(G)+2\), and the states can be chosen in reverse topological order.

Proof. Process a vertex \(z\) after all its outgoing dependencies have been processed. The processed candidates remain separated regardless of later choices by the induction below. Temporarily mark all three vertices of every unprocessed component except \(z\), so their own candidates are locally separated. All other candidate lists are now separated without any \(z\)-component mark. Theorem 2 gives a state separating \(z\)'s list. For each of its nondiscarded pairs, no unprocessed variable distinguishes it, by the chosen order and the definition of dependency. For discarded pairs the separating fixed mark or the two-type robust witness is permanent under all future states. Thus the chosen state and already processed marks resolve its candidate list regardless of all future choices. The induction begins with the fixed component certificates, and concludes with valid literal choices for all components. ∎

More generally the exact CSP can be decomposed by strongly connected components of this digraph. Reverse topological processing is valid provided each block is solved subject to already fixed outgoing assignments; the theorem settles singleton blocks. A cyclic block is not a counterexample, only the remaining potential dependency. The previous capacity-two matching may solve such a block, but its sufficient Hall condition is not necessary for the actual metric CSP. No universal solution for cyclic interactions of several isolated ternaries is asserted.

## 5. Scope and reproducibility

These are constructive all-order subclasses, not merely finite tests. The new main residual is now **cyclic interaction among isolated three-vertex ternary cotree components**. Components with multiple sinks, arbitrarily many branching levels and interleaving BFS parent paths have independent local certificates. No new complete-original count. Independent review and external novelty assessment are pending.

The exact candidate test and distance identities are proved in [the prior manuscript](exact-candidate-stars-agent132.md). The component certificate, one-free extension, and dependency construction can be checked using its exact graph generator and bitset signatures; tests will be recorded separately and do not replace the proofs.
