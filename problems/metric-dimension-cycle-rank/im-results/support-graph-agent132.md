# Ordinary-state support graph for isolated ternaries

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). A further constructive all-order subclass following [local component certificates](local-components-agent132.md). No claim that every isolated interaction is solved.

## 1. Support by one marked descendant sink

Use the pure tree \(P\), root height \(h\), fixed BFS tree, literal cotree endpoint selections, and exact candidate pairs from the [candidate-pair theorem](exact-candidate-stars-agent132.md). For an isolated ternary \(z\), write \(p,q,w\) for its BFS and two cotree parents, \(k=h(p)\), and
\[
D_z=\max\{h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w)),h(\operatorname{lca}(q,w))\}.
\]
An ordinary state marks \(z\) and one of \(q,w\); all critical pairs of \(z\) are then separated by \(z\). Its only remaining candidate families are the equal-height pairs of the \(p\)-ancestry and either cotree-parent ancestry at depths \(D_z<j\le k\).

**Lemma 1 (support).** Suppose marks outside \(z\)'s component contain either
* a pure vertex in \(P_p\), or
* a marked sink \(t\ne z\) touched by \(P_p\), such that \(t\) is binary or at least one of its pure parents is marked.

Then an ordinary state of \(z\) separates every candidate pair of \(z\), using only its own state and those support marks.

In the first case, a pure descendant of \(p\) separates all ordinary pairs by unique height-tight ancestry, so either ordinary state works. In the second, assume no such pure mark. Every ordinary \(p,a\) pair, \(a=q\) or \(w\), has its \(p\)-side subtree \(X\) containing \(P_p\), hence touching \(t\). If its other subtree \(Y\) does not touch \(t\), the marked sink separates it. If \(X\cup Y\) contains any marked pure parent of \(t\), that parent separates it. Otherwise sharing \(t\) requires \(Y\) to contain an unmarked parent of \(t\) outside \(P_p\). There is at most one such available parent \(u\): a binary has two parents, and a marked ternary has at most two unmarked parents, one already in \(P_p\). Therefore any ordinary pair not separated by the support marks must have its other root an ancestor of that same \(u\). This requires
\[
h(\operatorname{lca}(u,a))\ge j>D_z.
\]
At most one of \(q,w\) can satisfy this, since their own common ancestor has depth at most \(D_z\). Mark that potentially problematic cotree parent along with \(z\), omitting the other. The omitted parent's entire ordinary family is separated by the support marks; the marked parent separates its own family, and \(z\) separates the critical pairs. ∎

In particular, if another isolated ternary \(t\) has any pure parent in \(P_p\) and has already been assigned an ordinary state, it supports \(z\) whatever its ordinary orientation. If \(t\) is dropped but the touched parent is a cotree parent, it is itself a marked pure support. Binary sinks and marked ternaries in independently certified components supply the same support.

**Additional pure-path support.** A marked pure vertex on the ancestor path of \(p\) at depth \(l>D_z\) separates every ordinary pair of \(z\), even if it is not in \(P_p\). At depth \(j\le l\) it is a rising descendant of the \(p\)-side; at depth \(j>l\) the \(p\)-side is its descendant and has distance \(j-l\), while the other root is not its descendant. Similarly, a marked vertex on the \(q\)- or \(w\)-ancestor path below depth \(D_z\) separates that cotree parent's entire ordinary family.

## 2. Mutual support at one height

All free variables below are isolated cotree components, so their two cotree parents are distinct from the cotree parents of every other free variable.

**Lemma 2 (common BFS parent).** Any two distinct free ternaries \(z,t\) with the same BFS parent \(p\) can have all their candidate lists resolved independently of other marks, using only two ordinary states.

Let \(D=\max(D_z,D_t)\). Both have parent depth \(k>D\). Choose omitted cotree parents \(a_z,a_t\) whose ancestors at depth \(D+1\) differ. This is always possible: choose either \(a_z\), and the two cotree parents of \(t\) have distinct ancestors at depth \(D+1\), so at least one differs from that of \(a_z\). Mark the other cotree parent and sink in each variable.

Any possible unresolved ordinary pair of \(z\) must be from the omitted \(a_z\) family. Its \(p\)-side touches \(t\), so equality to \(t\) forces the other subtree to touch \(t\) as well. If it contains a selected pure parent, that mark separates it. Otherwise its only possible \(t\)-parent is \(a_t\), and all three \(t\)-parents lie in distinct depth-\(j\) ancestor blocks (the selected cotree parent is outside both subtrees). Thus \(j>D_t\) as well as \(j>D_z\), and the ancestors of \(a_z,a_t\) at depth \(j>D\) agree, contradicting their chosen different ancestors at depth \(D+1\). Exchange the roles to handle \(t\). Both sinks are marked and separate their critical pairs. ∎

More than two variables with the same BFS parent can then be added one at a time by Lemma 1, using either already assigned ordinary sink.

## 3. The support digraph

First fix the independent certificates for all nonisolated cotree components, as in the local-component theorem. Let \(M_*\) be their marks, binary sinks and gates. The remaining variables are isolated ternaries with no gate in their component.

Construct a directed graph on these variables with an arc \(z\to t\), \(z\ne t\), whenever \(P_{p_z}\) contains any parent of \(t\). Call \(z\) **anchored** if its BFS-parent subtree contains a fixed pure mark or touches a marked sink \(t\ne z\) in \(M_*\). The fixed marked ternary has at least one marked cotree parent by component maximization, so this is precisely a support of Lemma 1. An ancestor-path fixed pure mark below \(D_z\) is also an anchor by the additional support observation.

Along any arc,
\[
h(p_z)\le h(p_t),
\]
since all parents of a sink have the same height. A directed cycle therefore lies at a single parent height, and its arcs mean that \(p_z\) equals an actual parent of the next sink.

**Theorem 1 (support graph).** Every isolated variable which can reach an anchored variable or a directed cycle can be assigned an ordinary state so that all its candidate pairs are separated using only the fixed marks and the states of the variables so assigned. The choices can be constructed without changing the fixed component certificates.

Proof. Assign ordinary states to all anchors using Lemma 1. For a simple directed cycle, if any arc is between variables with the same BFS parent, assign that pair using Lemma 2, then repeatedly assign predecessors on the cycle by Lemma 1. If no arc has equal BFS parents, every \(p_z\) on the cycle is a cotree parent of its successor. Assign each successor the ordinary state marking that predecessor's BFS parent. Every cycle variable then has its own BFS parent marked by its successor, which separates both ordinary families; its own sink separates its critical pairs. These choices are local to the cycle.

It suffices to do this for one cycle in each relevant strongly connected component not already reaching an anchor; other vertices of that component have paths to the assigned cycle. Repeatedly assign an unassigned predecessor of an assigned vertex using Lemma 1. Each new certificate uses marks already fixed and its own ordinary state, and subsequent choices cannot destroy it. This assigns exactly all vertices reaching a seed. ∎

**Corollary 1.** If every isolated variable can reach an anchor or directed cycle, literal endpoint rounding holds for the whole graph with at most \(c(G)+2\) marks. In particular it holds if every nonanchored isolated variable's BFS-parent subtree touches some other isolated ternary (no terminal unanchored support vertex). All these assignments are ordinary for the isolated variables; only the independently certified nonisolated components may omit sinks.

**Corollary 2.** After fixing the support-certified variables, the remaining support digraph is acyclic and has no path to a fixed support. Every terminal vertex of the residual graph has a BFS-parent subtree containing no marked pure vertex, touching no marked sink other than its own (not yet chosen), and touching no other residual ternary. It may touch omitted sinks in the fixed components, only through their BFS parents. If all fixed sinks are marked, this subtree contains only the BFS parent itself and touches only its own sink, because every pure descendant must reach a rising sink. Thus the terminal residual BFS parents are degree-two pure leaves.

This corollary is a reduction, not a proof that such terminal residuals always resolve. One may now apply the one-free theorem or the exact dependency-DAG theorem to the remaining variables, because the support-certified lists are separated without using their marks. The two dependency graphs have different meanings: support arcs certify an ordinary state via one descendant sink; the exact candidate dependency digraph detects unique distinguishing literals in all nondiscarded candidate pairs. The former can resolve cycles that the latter does not automatically settle.

## 4. A closed-region restriction on an irreducible exact residual

The following further restriction is useful when the support and matching certificates do not settle the remaining isolated variables.

Fix marks \(M_0\) that contain all binary sinks and the gates, with at most one unmarked vertex per nonfree component, and separate all candidate lists of nonfree ternaries. The free variables are disjoint isolated ternary triples. If a free variable has a state separating its own candidate list with \(M_0\), assign it and add its marks to \(M_0\). Iterate. In an irreducible nonempty residual every free variable has, for each of its three local types, some candidate pair not separated by \(M_0\) (otherwise omit that type). In particular there are two ordinary witness pairs and one critical witness per variable.

**Lemma 3 (multi-free one-down exclusion).** Suppose all three pure parents of every free sink have no marked pure descendant in \(M_0\). An equal-height pure pair equal in distance to \(M_0\) touches no nonfree ternary.

This is the one-down lemma of the [one-free theorem](local-components-agent132.md), with the exceptional sink replaced by the free set. A marked nonfree ternary shared by the pair would give a resolved ordinary candidate of that ternary, impossible. If an omitted nonfree ternary \(t\) is touched, choose one of minimum height. Its marked cotree parents are external, and the one-down path to each from the other root cannot descend through a free sink, since every pure parent of every free sink has no marked pure descendant. The other cases are exactly the earlier proof: a marked shared binary stays inside the two subtrees; a later pure descent backtracks; an earlier omitted nonfree sink contradicts minimality; a same-height different omitted nonfree sink cannot have the relevant marked cotree parent without contradicting the one-hole component condition (nor can it have it as BFS parent while all its cotree parents are marked). Thus the first downward step is forced and the pair is a critical candidate of \(t\), already separated. ∎

In the irreducible residual, each free variable's two ordinary witness pairs show that all its pure parents have no marked pure descendant. Hence Lemma 3 applies globally. Moreover, **every ordinary witness pair of a free variable touches no binary sink**: any touched marked binary would be shared, with one parent in the BFS-parent side and the other in the cotree-parent side. Its ordinary depth \(i>D_z\) is at least every critical first depth \(j\le d_z+1\le D_z+1\). This binary would separate every critical pair of \(z\): rising support for unequal heights, and for equal heights the other binary parent cannot be in the critical partner's subtree, since that would force the partner to be ancestor of the corresponding cotree parent. This contradicts the existence of an unresolved critical witness.

Consequently take the union \(U\) of the pure descendant subtrees of two ordinary witness pairs for every free variable. All parents of all free sinks lie in \(U\). Every sink touched by \(U\) is a free ternary, by the binary exclusion and Lemma 3. Thus
\[
R=U\cup Z_{\rm free}
\]
is a closed region whose only boundary edges are the upper pure parent edges of the inclusion-maximal subtrees of \(U\). No fixed mark lies in it. All pure vertices in \(U\) lie on a pure path to one of the free-sink parents (finiteness and minimum degree). If there are \(m\) free variables, there are at most \(3m\) distinct terminal pure parent vertices, and at most \(3m\) leaves of the pure forest \(U\). Suppressing degree-two pure paths gives a bounded-size internal topological forest with boundary ports and free parent attachments; its remaining lengths and external distance profiles are not bounded.

This is an exact geometric restriction on any irreducible residual, not an assertion that it is impossible. In particular arbitrary external graph complexity cannot enter the region through additional sinks. The remaining problem is to exploit its boundary-distance equalities and internal free ternary orientations, including cyclic unique-literal dependencies. No complete-original count change; independent review and novelty assessment pending.
