# Exact local candidate pairs and ordinary-state deficient stars

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). This extends the [critical-LCA test](critical-lca-one-exposed-agent132.md) and [capacity-two certificate](capacity-two-matching-agent132.md). All results here are author-level; no unrestricted endpoint theorem or original Q4 solution is claimed.

## 1. Exact candidate list without the shared-clause hypothesis

Use the pure-tree/terminal-sink graph, BFS root \(r\), gate \(b\), fixed BFS tree, pure height \(h\) and cotree graph \(F\) from the earlier manuscript. Assume all binary sinks are marked, \(r,b\) and at least one nonroot pure vertex are marked, and each component of \(F\) has at most one unmarked vertex. Literal endpoint selections can always be maximized to have the last property while retaining existing marks. A ternary at the gate is marked and both its cotree parents are marked; it can be ignored below.

For every other ternary \(z\), with BFS parent \(p\) and cotree parents \(q,w\) at depth \(k\), define
\[
D_z=\max\{h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w)),h(\operatorname{lca}(q,w))\}.
\]
Its **ordinary pairs** are
\[
(\operatorname{anc}(p,j),\operatorname{anc}(q,j)),\quad
(\operatorname{anc}(p,j),\operatorname{anc}(w,j))
\qquad (D_z<j\le k).
\]
Its **critical pairs** are the unequal and equal pairs defined in the preceding manuscript, using \(d=h(\operatorname{lca}(q,w))\) and \(e=\max(h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w)))\).

**Theorem 1.** The marks form a doubly resolving set if and only if every ordinary pair of every nongate ternary and every critical pair of every omitted ternary is separated by a normalized mark distance. Equivalently, test the union of both lists for every nongate ternary, without knowing which sinks will be omitted.

Proof. An equal-height pure collision has disjoint pure descendant subtrees containing no pure mark. If they share a ternary \(z\), then \(z\) is marked: otherwise \(q,w\) are both marked in its cotree component, and \(z\) can be touched through its BFS parent only. Since at most one cotree parent can be unmarked, the two subtrees must contain \(p\) and exactly one of \(q,w\) separately, with the other marked cotree parent external. Their root depth therefore exceeds all three pairwise LCA depths, and the collision is an ordinary pair. The gate ternary cannot be shared by such a collision because both its cotree parents are marked. If all ordinary pairs are separated, property (C) of the critical-LCA theorem follows, and that theorem reduces all other failures to critical pairs of omitted sinks. The extra critical pairs for marked sinks cannot collide because that sink itself distinguishes them, as shown next. Necessity is immediate. ∎

**Theorem 2 (single local distinguisher).** Within the three selectable vertices \(\{z,q,w\}\), an ordinary \(p,q\) pair is distinguished exactly by \(q\), an ordinary \(p,w\) pair exactly by \(w\), and every critical pair exactly by \(z\).

For an ordinary \(p,q\) pair \(x,y\) at depth \(j\), the two distances to \(z\) are \(k+1-j\). The distances to \(q\) are \(k-j+2\) and \(k-j\): the former has a path via \(z\), is not height-tight by unique pure ancestry, and has even excess by bipartiteness. Both distances to \(w\) are \(k-j+2\) by the same reasoning. Exchange \(q,w\) for the other ordinary pair.

For an unequal critical pair \(x_j,u_{j-1}\), the two distances from \(x_j\) to \(q,w\) are \(k-j+2\), and from \(u_{j-1}\) both are \(k-j+1\), so their normalized distances agree. Both vertices are rising ancestors of \(z\), and their normalized distances to \(z\) differ by two. For an equal critical pair \(x_j,y\), the other vertex \(y\) has the common ancestor \(u_{j-1}\) as parent, but is ancestor of none of \(p,q,w\). Its distances to both cotree parents are exactly \(k-j+2\) by the one-down tree path and parity. It cannot reach \(z\) by a height-tight walk, whereas \(x_j\) can. ∎

The candidate list is thus a direct geometry-generated exact test, not the stronger sufficient clause system. For example, an ordinary pair may be distinguished by a different variable's external mark without meeting the local pure-descendant clause. This is precisely where a failed sufficient matching certificate can be repaired.

## 2. A finite exact three-state CSP

Fix the base marks \(M_0\) (binary sinks, root and gate, with the prescribed sink-gate cotree parent choices). For each ternary variable \(z\), choose one omitted type \(o_z\in\{z,q,w\}\), marking the other two. If a candidate pair is already distinguished by \(M_0\), discard it. If two or three of a variable's selectable vertices distinguish it, discard it: all three states mark at least one. Otherwise, each variable supplies at most one distinguishing literal, and the candidate condition is the monotone clause
\[
\bigvee_{z\in I}(o_z\ne a_z).
\]
Here \(a_z\) is that variable's unique distinguishing vertex for the candidate, if any. Every nondiscarded candidate has at least one such literal by Theorem 2.

A satisfying assignment yields a DRS after cotree-component maximization, since all candidate pairs remain separated and Theorem 1 applies. Conversely, for a DRS realized with the binary marks fixed and component-maximal, choose a literal endpoint orientation realizing its marks. Any variable that selects \(z\) twice can be changed to one of the ordinary states, retaining \(z\) and adding a pure mark. This never destroys separation. Thus the finite CSP is satisfiable exactly when a fixed-binary literal DRS exists. (The converse from a nonmaximal DRS follows by maximizing first.) The same test can also be implemented by direct bitset unions or search over component omissions. No assertion is made that the exact CSP always satisfies the read-once literal property of the sufficient matching certificate.

## 3. All-sinks-marked equality clauses have only deficient stars

Consider ordinary states only, so every sink is marked. For a pure vertex \(x\), let \(S(x)\) be its full touched-sink set. If pure vertices \(x,y\) of equal height collide, then \(S(x)=S(y)\) by height-tight distances. Therefore the following smaller clause system suffices in the all-sinks-marked regime.

Consider pairs of distinct same-height pure vertices equal in distance to all base marks and all sinks, with no fixed pure mark in the union \(P_x\cup P_y\), and with \(S(x)=S(y)\) containing a ternary. If a shared ternary has both cotree parents in the union, the requirement is automatic. Otherwise require a selected pure cotree parent from one of the shared ternaries. Retain inclusion-minimal nonautomatic unions. This is the same read-twice construction as before: same-polarity unions of a given variable are nested, so every literal occurs at most once. Fulfilling all retained clauses by ordinary states separates all possible collisions sharing ternaries; unequal heights are impossible because all sinks are marked, and the binary-only two-port argument eliminates the remaining collisions.

As before, represent a twice-occurring variable by an edge between the two clause nodes, and a once-occurring variable by a free half-edge. A deficient component is a tree with no free half-edge, so one ordinary-state shortage.

**Theorem 3.** Every deficient component of this all-sinks-marked equality-clause graph is a star, possibly a single edge. Along every edge, the deeper clause has full touched set consisting of exactly that one ternary sink. A nonsingleton star has one strictly shallower center.

Proof. Let \(z\) join opposite clauses at depths \(i\le j\), with pure pairs \(A,B\) and \(C,D\), so \(p\in P_A\cap P_C,\ q\in P_B,\ w\in P_D\). The third parent is outside each union. Thus \(P_C\subseteq P_A\), and \(P_D\) is disjoint from \(P_A\cup P_B\). For any sink \(t\in S(C)=S(D)\), it is also in \(S(A)=S(B)\), so it has a parent in each of the three disjoint subtrees \(P_C,P_D,P_B\). It is ternary, and these are all its parents. Since both clauses are nonautomatic, its BFS parent must be in \(P_C\) (the intersection of the unions), and its cotree parents in \(P_B,P_D\). Thus every such \(t\) occurs with opposite literals in both clause nodes. If \(t\ne z\), this gives a second parallel edge and a cycle, impossible in a deficient tree. Hence \(S(C)=S(D)=\{z\}\), and the deeper clause has degree one. If \(i=j\), then \(A=C\), so the shallower touched set is also \(\{z\}\) and both nodes have degree one. In a tree with at least two edges, any node of degree at least two is strictly shallower than every neighbor; no two such nodes can be adjacent. A tree with two or more nonleaves would have adjacent nonleaves along a connecting path. Thus there is exactly one center, giving the star. ∎

**Private tails at the leaves.** At any leaf clause of a deficient star, the two pure subtrees are paths to their respective parents of its one ternary sink. This follows from the minimum degree and unique pure ancestry: each pure descendant must reach a rising sink, so if there is only one possible parent through which to touch that sink, every descendant lies on its unique path. This removes arbitrary-depth branching from the deficient leaves. A singleton star with both full touched sets singleton reduces to the private-tail configuration of the one-exposed theorem.

The ordinary-state star theorem does not automatically allow one to drop a sink per star: after drops, full touched sets of colliding pairs need no longer agree. The earlier cutoff-free matching theorem handles this by stronger constraints. The exact candidate list here permits targeted repair after a drop, and the private-tail geometry identifies which new metric interactions have to be controlled. No general multi-exposed theorem is claimed.

## 4. Reproducible tests

The seeded exact graph regression is in [ternary_matching_132.py](../sims/ternary_matching_132.py), exact blob 6bc42fcde3c091cd2ab18d1ea8e95597c8a10258. It checks every literal-state assignment on generated small graphs (within the stated variable cap), maximizes cotree marks, compares the full DRS test with the geometry-generated exact candidate test, checks the local distinguisher identities, matches the two-family certificate and compares it with exhaustive syntactic satisfiability, and checks the deficient-star structure for the full-set clauses. Any Hall failure is classified separately from failure of the actual fixed-binary endpoint problem. CI is supplementary finite regression, not an all-order proof.
