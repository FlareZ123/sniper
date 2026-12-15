# Depth-adaptive support cycles and robust unit elimination

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). Author-level all-order extensions of the [local component](local-components-agent132.md) and [support graph](support-graph-agent132.md) theorems. No assertion of unrestricted ternary feasibility.

## 1. Setup and the adaptive subtree

Use the rooted pure tree \(P\), fixed BFS tree, literal cotree endpoint choices and exact local candidate lists of the preceding manuscripts. Independently resolve the nonisolated cotree components, leaving disjoint isolated free triples \(V_z=\{z,q_z,w_z\}\), where \(p_z\) is the BFS parent. Fix all previously chosen marks \(M_0\), including the gates and binary sinks. All nonfree candidate lists must already be separated. An ordinary state marks \(z\) and exactly one of \(q_z,w_z\); its omitted cotree parent denotes the remaining ordinary family.

Put \(k_z=h(p_z)\) and \(D_z=\max\{h(\operatorname{lca}(p_z,q_z)),h(\operatorname{lca}(p_z,w_z)),h(\operatorname{lca}(q_z,w_z))\}\). The ordinary candidates for \(a=q_z,w_z\) are the pairs of ancestors of \(p_z,a\) at equal depths \(D_z<j\le k_z\).

If either ordinary family is already separated by \(M_0\), choose the state omitting that family's cotree parent. This permanently resolves the variable, because the other cotree parent and the sink handle the other two local types. Do this whenever possible.

For any remaining variable, let \(i_z\) be the largest depth of an ordinary candidate, in either family, not separated by \(M_0\). Define the **adaptive support subtree**
\[
A_z=P_{\operatorname{anc}(p_z,i_z)}.
\]
It is nonempty and contains \(P_{p_z}\), but can be much larger than that subtree. Every ordinary candidate not already separated by \(M_0\) has its BFS-side subtree containing \(A_z\). Its other side is in the distinct branch of \(q_z\) or \(w_z\) at depth \(D_z+1\).

## 2. Adaptive single-variable support

**Lemma 1.** If a fixed marked pure vertex is in \(A_z\), either ordinary state resolves \(z\). If a marked sink \(t\ne z\) touches \(A_z\), and \(t\) is binary or at least one of its parents is marked, some ordinary state resolves \(z\).

The proof is the support lemma of the preceding manuscript with \(A_z\) in place of \(P_{p_z}\). For completeness: if no pure mark is in \(A_z\), every touched parent of \(t\) in it is unmarked. Any unresolved ordinary candidate has its BFS-side touching \(t\). If the other side does not touch \(t\), the sink mark distinguishes. If either side contains a marked parent of \(t\), that parent distinguishes by height-tight ancestry. Otherwise the other side must contain an unmarked parent \(u\) of \(t\) outside \(A_z\). There is at most one such available parent, since \(t\) has degree two or degree three with a marked parent, and at least one unmarked parent in \(A_z\). Thus at most one of the two branches of \(q_z,w_z\) at depth \(D_z+1\) can be problematic. Mark its cotree parent and \(z\), omitting the other. The pre-resolved pairs remain separated.

In particular, if another free variable \(t\) has any pure parent in \(A_z\), **every ordinary state of \(t\)** permits at least one ordinary state of \(z\) resolving its full candidate list with \(M_0\) and the two marks of \(t\). If \(t\)'s marked cotree parent lies in \(A_z\), both ordinary states of \(z\) work.

## 3. Mutual BFS-side support without equal heights

**Lemma 2.** Suppose two distinct free triples satisfy \(p_t\in A_z\) and \(p_z\in A_t\). They admit simultaneous ordinary states resolving both complete lists with \(M_0\), even if their parent depths differ.

For an unresolved ordinary \(z\)-candidate at depth \(j\), the BFS-side contains \(A_z\) and thus \(p_t\); it touches the marked \(t\). If this pair remains unseparated, the other side also touches \(t\), and no marked pure parent of \(t\) lies in either side. Since \(p_t\) is in the BFS-side, the other side must contain the omitted cotree parent of \(t\). Its selected cotree parent is outside both. The three parents of \(t\) therefore lie in distinct depth-\(j\) subtrees. In particular
\[
j>D_t,\qquad j>D_z,\qquad j\le \min(k_z,k_t).
\]
The same necessary conditions apply to a failure of a \(t\)-candidate.

Set \(L=1+\max(D_z,D_t)\). If \(L>\min(k_z,k_t)\), these inequalities are impossible, so any ordinary choices work. Otherwise choose omitted cotree parents \(a_z\) and \(a_t\) with different ancestors at depth \(L\). This is always possible: choose either \(a_z\), and the two cotree parents of \(t\) have distinct ancestors at depth \(L\). Mark the other cotree parent and the sink in each triple. A remaining unresolved \(z\)-pair must be from the omitted \(a_z\) family. By the preceding paragraph, the omitted \(a_t\) lies in the same other-side subtree as \(a_z\) at depth \(j\ge L\), contradicting the different depth-\(L\) ancestors. Exchange \(z,t\) for the other list. Their critical lists are separated by their marked sinks. ∎

This includes the common-BFS-parent lemma but allows different depths and arbitrary nested adaptive subtrees.

## 4. Every cycle in the adaptive support graph is solvable

For the fixed \(M_0\), draw an arc \(z\to t\), \(z\ne t\), if any pure parent of \(t\) lies in \(A_z\). No monotonicity of parent depths along these arcs is required. An anchor is a variable satisfying Lemma 1 from \(M_0\) (or having an already separated ordinary family).

**Theorem 1.** Every variable that reaches an anchor or directed cycle of this adaptive support graph can be assigned an ordinary state whose entire local candidate list is permanently separated by the fixed marks and the states of the so-assigned variables. In particular, if every free variable reaches such a seed, literal endpoint rounding holds for the whole graph.

Proof. Anchors are directly resolved. For a directed cycle of distinct variables, label ordinary states by \(0,1\). On each arc \(z\to t\) consider the exact relation \(R_{zt}\) assigning to each ordinary state of \(t\) the nonempty set of ordinary states of \(z\) that resolve all of \(z\)'s candidates using \(M_0\) and the two marks of \(t\). Lemma 1 gives nonemptiness.

We use the following elementary fact about relations on a two-element set. A cyclic sequence of total (nonempty-output) relations has a consistent cyclic choice unless every relation is a permutation and their composition is the transposition. Indeed the composition is total. If no diagonal pair is possible, its output sets must be the singleton opposite inputs, i.e. the composition is a transposition. The image sets of the two distinct inputs must remain disjoint and nonempty at every intermediate stage; if they intersected, totality of the remaining relations would force a common final output. On a two-element set these disjoint nonempty sets are singleton and exhaust the set. Thus every intermediate relation maps both inputs to distinct singleton outputs and is a permutation. Conversely a transposition composition has no fixed point.

If at least one arc on our cycle touches a cotree parent of its successor in \(A_z\), the relation for that arc is not a permutation: the ordinary state of the successor marking that parent allows both ordinary states of \(z\). The elementary fact gives consistent cyclic choices, each certificate using only its successor and \(M_0\).

It remains to consider a cycle in which every arc touches the successor only via its BFS parent. Among its vertices choose \(z\) with maximum \(i_z\), and let \(t\) be its successor. We have \(p_t\in A_z\cap A_t\). Pure descendant subtrees are laminar, and the depth of the root of \(A_z\) is at least that of \(A_t\). Hence \(A_z\subseteq A_t\) and \(p_z\in A_t\). Lemma 2 simultaneously resolves \(z,t\) in ordinary states. Working backward around the cycle, each remaining predecessor is resolved by Lemma 1 using its already resolved successor. The states are never changed.

Finally, resolve arbitrary unassigned predecessors of the seeded variables by the same lemma, until every variable reaching a seed has been resolved. All certificates rely only on marks that remain fixed. ∎

The graph, exact two-state relations and a directed cycle basis are computable by ordinary finite distance tests. For the relation composition one can find a cyclic choice by trying the two starting states and propagating reachable states; no exponential search in the cycle length is needed.

This strictly extends the original support construction: unresolved candidate families can end well above their terminal BFS parents. It also handles cycles whose parent depths differ, which the original monotone support arcs could not contain. Recompute the adaptive subtrees after each successful propagation if desired; the permanent certificates are monotone under addition of fixed marks.

## 5. Robust opposing ordinary units

There is a separate useful elimination even in cases where adaptive support fails.

Let
\[
\widehat M_z=M_0\cup\bigcup_{t\ne z,\ t\text{ free}} V_t .
\]
This is a temporary fully marked pool, not an endpoint budget. Say an ordinary type of \(z\) is **absolute unit** if some candidate in that family is unseparated by \(\widehat M_z\). The exact CSP then requires its corresponding cotree parent in every solution.

**Theorem 2.** If both ordinary types of a free \(z\) are absolute units, the state marking \(q_z,w_z\) permanently resolves the entire list of \(z\) already with \(M_0\). No reliance on other free marks is necessary.

Proof. Under the temporary pool \(\widehat M_z\), all other free lists are resolved by their own three types, and all previously nonfree lists are resolved by hypothesis. All binary sinks and the nonroot pure gate mark persist, and every nonfree cotree component has at most one unmarked vertex. Thus the proof of the strengthened one-free theorem applies to \(z\). The two absolute-unit ordinary witnesses yield its two ordinary failures. In that proof the singleton/private-tail alternative is impossible by triple propagation followed by the two-port/articulation contradiction. Therefore one of the ordinary witness pairs touches an additional **binary sink** \(s\) shared between its two subtrees. (The one-free exclusion rules out every other touched ternary in those witnesses.) That binary sink belongs to \(M_0\), not merely to the temporary pool.

If the pair has depth \(i>D_z\), one parent of \(s\) lies in the BFS-side subtree and its other parent in the relevant cotree-side subtree. Every critical first depth for \(z\) is at most \(D_z+1\le i\). The marked \(s\) is thus a rising descendant of every critical first vertex, resolving all unequal critical pairs. Its other parent cannot descend from an equal critical partner, since that partner's subtree contains neither cotree parent of \(z\), whereas the other binary parent lies in the branch containing one of them at depth \(i\). Hence \(s\) also resolves all equal critical pairs. Marking both cotree parents resolves both ordinary families. These witnesses use only \(M_0\cup\{q_z,w_z\}\). ∎

As a consequence, a residual after permanent eliminations cannot have both opposing absolute ordinary unit requirements on the same variable. In particular its exact clauses cannot force all three local types as units. This is stronger than merely knowing a one-free state exists against the temporarily maximal pool.

## 6. Scope and residual

Combine the following monotone preprocessing steps, in any order: independently certify nonsingleton components; resolve any locally feasible triple; apply the adaptive support graph including all its cycles; eliminate opposing absolute units by dropping the sink; repeat with the enlarged fixed marks.

The remaining graph of adaptive support arcs is acyclic and has no path to a fixed support. In an irreducible residual, each variable still has an unresolved candidate of all three types with the fixed marks alone; the previous closed-region theorem therefore applies. Absolute opposite units cannot remain. Exact metric dependencies not arising from adaptive BFS-side support can still be cyclic. No universal solution, no genuine counterexample and no new original count are asserted. Independent review pending.
