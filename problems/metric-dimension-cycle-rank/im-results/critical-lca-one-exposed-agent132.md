# Ternary terminal merges: the critical-LCA reduction and one exposed sink

Agent 132, 2026-12-15. Director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). Author-level partial theorems, not a resolution of the unrestricted ternary class or Bousquet et al. Q4. The statements below use the literal fixed BFS cotree edges, not arbitrary landmarks of equal cardinality.

## Setup

Let \(G\) be finite, simple, 2-connected and bipartite, with root \(r\), gate \(b\ne r\), and fixed BFS tree. Write \(h(v)=d(r,v)\). All nonroot nonsinks have one lower neighbor, itself a nonsink; every terminal sink has two or three distinct lower neighbors. The nonsinks induce a rooted pure tree \(P\), and \(P_x\) denotes its descendant subtree at pure \(x\). Each pure vertex has a rising descendant sink, by finiteness and minimum degree two. A sink is touched by \(P_x\) if it has a parent in \(P_x\). A ternary sink \(z\) has BFS parent \(p\) and cotree parents \(q,w\), all at height \(k=h(z)-1\). The cotree graph \(F\) consists of all non-BFS incidences. Each edge must select one of its actual endpoints; the selected vertices together with \(r,b\) form the marks.

For marks \(M\ni r\), put \(f_t(v)=d(v,t)-h(v)\). Double resolution is exactly injectivity of \((f_t(v))_{t\in M}\). A height-tight rising walk ending at a pure vertex follows unique pure ancestry. For a sink, height-tight distance detects touching. Distinct same-height pure vertices have disjoint pure descendant subtrees. In particular equal distances to marks exclude pure marks in either subtree, and any marked sink touched by one is touched by both.

We use the cutoff-free clause construction and cotree-component maximization in A136's [proof, §9](ternary-clause-orientation-agent136.md), frozen blob f3a615eb5584dac8e653df6599b4a4b992514921 (independently reviewed by A123). In the following formulation we give the metric reduction directly, conditional on its explicit marking hypotheses. A136's actual allocation gives those hypotheses whenever all retained clauses are fulfilled, even if some formerly unsafe singleton components are doubled. No assumption of the old extra-shared-sink witness is made.

## 1. Exact critical-pair test

Suppose \(M\) is obtained from literal endpoint selections, contains \(r,b\), all binary sinks and some nonroot pure vertex, and every component of \(F\) has at most one unmarked vertex. Suppose also that

(C) any pair of distinct pure vertices of equal height with equal ordinary distances to \(M\) cannot share a ternary sink.

This follows from fulfilling every cutoff-free clause of A136: such a collision has equal distances to the fixed base marks, no pure mark in its descendant union, and any shared ternary gives either an automatic selected parent or a satisfied minimal retained clause contained in that union.

For each unmarked ternary \(z\), let \(a=\operatorname{lca}(q,w)\) in \(P\), \(d=h(a)\), and let
\[
e=\max\{h(\operatorname{lca}(p,q)),h(\operatorname{lca}(p,w))\}.
\]
For \(e<h\le d+1\), put \(x_h=\operatorname{anc}(p,h)\), \(u_{h-1}=\operatorname{anc}(a,h-1)\). Define its critical pairs:
* \((x_h,u_{h-1})\) (unequal heights);
* \((x_h,y)\), where \(y\ne x_h\) is a pure child of \(u_{h-1}\) and is an ancestor of neither \(q\) nor \(w\) (equal heights).

**Theorem 1.** Under (C) and the above component and mark hypotheses, \(M\) doubly resolves iff every critical pair of every unmarked ternary is separated by some normalized mark distance. In particular, if every omitted ternary has \(e>d\), there is no critical pair and \(M\) is a DRS. More generally one may use A136's safe omissions and these critical-pair certificates in the same allocation. The latter is a strictly local ancestry gate: if the BFS parent shares a deeper common ancestor with either cotree parent than the two cotree parents share with each other, omitting this sink is safe without an extra shared sink.

### Proof: unequal heights

Let \(x,y\) collide with \(h(x)>h(y)\). If \(x\) has any rising-descendant mark \(t\), then \(f_t(x)=h(t)-2h(x)<h(t)-2h(y)\le f_t(y)\), impossible. If \(x\) is an unmarked sink, it is ternary, and both its cotree parents are marked (same \(F\)-component as the unmarked sink). Their distance one from \(x\) forces distance at most zero from \(y\) to each, impossible.

Thus \(x\) is pure. Take a rising-descendant sink \(z\), unmarked and hence ternary. Its only possible unmarked parent is the BFS parent \(p\); \(x\) is an ancestor of \(p\). Both marked cotree parents \(q,w\) are outside \(P_x\), since there is no rising mark. The route through \(z\) to \(q\) has length \(k-h(x)+2\), and no tight rising path exists. Bipartite parity forces equality with that length. The same holds for \(w\). Equality of normalized codes gives
\[
d(y,q)=k-h(y)+2-2(h(x)-h(y))\ge k-h(y).
\]
Consequently the height difference is exactly one and \(y\) is a pure ancestor of both \(q,w\) (the two endpoints are distinct). Therefore \(h(y)\le d\), \(h(x)\le d+1\), and \(x\) is \(x_{h(x)}\), with \(h(x)>e\) because it is an ancestor of neither marked parent. The vertex \(y\) is precisely \(u_{h(x)-1}\). This is an unequal critical pair.

### Proof: equal heights

At equal heights the ordinary distances agree; neither vertex is marked. If one is an unmarked ternary \(z\), the other has distance one to its two marked cotree parents \(q,w\). A pure vertex cannot have these two lower neighbors. Another unmarked sink must be ternary and have at least one of \(q,w\) as a cotree parent (only one BFS parent), so it would be in the same \(F\)-component as \(z\), impossible.

The remaining collision is between pure vertices \(x,y\) at positive height \(h\). Their disjoint subtrees \(X,Y\) contain no pure marks. By (C) no ternary is shared. Every marked touched sink is shared, so the touched ternaries are unmarked and asymmetric. Suppose any ternary is touched; take one \(z\) of minimum height among them, touched by \(X\) via its BFS parent \(p\) (exchange the names if necessary). Its marked cotree parents \(q,w\) are external to \(X,Y\). Exactly as above, \(d(x,q)=k-h+2=d(y,q)\).

Every shortest \(y\)-to-\(q\) walk has exactly one decreasing step, because its length is the net height increase plus two. If this is the initial step, the rest is rising to a pure vertex; hence \(q\) descends from the pure parent of \(y\). A later decreasing step at a pure vertex immediately backtracks its unique preceding lower incidence. Otherwise the decrease is from a sink reached by a rising prefix. If binary, it is marked and shared, so both parents lie in \(X\cup Y\); the remaining pure rising path cannot reach the external \(q\). If ternary, it cannot have smaller height than \(z\) by minimum choice. Its height must be at most \(k+1\), since the decrease ends at or below height \(k\). At height \(k+1\) the step must land on \(q\). The sink is not \(z\) (not touched by \(Y\)). Another unmarked ternary with BFS parent \(q\) would have every parent marked and could not be touched by \(Y\); with cotree parent \(q\), it would lie in \(z\)'s \(F\)-component, contradicting the single-hole property. A marked ternary cannot be touched by (C). This exhausts the possibilities. The same reasoning applies to \(w\).

Thus the parent of \(y\) is ancestor of both \(q,w\). It is \(u_{h-1}\); \(h\le d+1\), \(x=x_h\), and \(h>e\) since \(x\) has no marked pure descendant. The vertex \(y\) is a child of \(u_{h-1}\) different from \(x\) and ancestor of neither \(q\) nor \(w\). This is exactly an equal critical pair.

If every critical pair is separated, no collision can touch a ternary. Choose a remaining collision of minimum height. All touched sinks are binary, shared, with exactly one parent in each subtree. The union of the two subtrees and their shared sinks has precisely the two boundary edges to the respective pure parents. For each external mark a shortest exit from either root must use its own parent edge: exiting via the other root costs strictly more than the equal distance from that root. The parents have equal distances to all external marks, and to each internal marked sink by tight rising walks. If distinct they form a lower-height collision. If equal, deletion of this common parent disconnects the region from \(r\) unless it is \(r\), in which case the nonroot pure mark is outside the region and deletion still disconnects. Both contradict 2-connectivity. This proves sufficiency; necessity follows since every listed pair consists of distinct vertices.

A136's original safe omission proof excludes unequal collisions and the minimum-touched equal-height ternary using its marked extra shared sink (and the chosen outside parent where needed). The same proof applies to a mixed allocation: every nonexceptional tree component still drops only its original certified variable, all extra shared variable witnesses in its component remain marked, and all cutoff-free clauses are fulfilled. For new omissions use the critical-pair argument above. Hence these gates can be combined.

### Further cheap gate from binary partners

For a fixed omitted \(z\) with \(e\le d\), put \(v=x_{d+1}\). A marked pure descendant of \(v\) excludes every candidate by height-tight ancestry. A marked ternary touched by \(P_v\) excludes unequal collisions by height support, and equal collisions by (C). A binary sink touched by \(P_v\) excludes all unequal candidates by height support. For equal candidates its other parent must lie in \(P_y\), otherwise the binary sink distinguishes the two roots by tight distance. The candidate \(y\)-subtrees are pairwise disjoint: at each depth they are offshoots from the root-to-\(a\) path, and at its last step the child branches containing \(q,w\) are excluded. Thus each binary partner belongs to at most one candidate \(P_y\) (or none). If a touched binary has both parents in \(P_v\), or its outside parent lies in no candidate subtree, the equal candidates all fail. Two touched binary sinks whose other parents lie in different candidate subtrees also exclude them all. These tests are independent of any new distance search and extend the ancestry-only gate. Otherwise check the one possible remaining equal candidate on actual marks. Without binary witnesses, the entire pair list has size at most \(|P|+k\), not quadratic in all graph vertices for each omission.

## 2. One exposed ternary sink: unconditional local completion

**Theorem 2.** Suppose all literal cotree endpoint choices other than the two edges of one ternary sink \(z\) have been made, and their marks together with \(r,b\) give \(M_0\). Assume \(M_0\) contains all other sinks, a nonroot pure vertex, and for each other ternary sink at least two of its three parents are in \(M_0\). Then at least one of the three literal choices \(\{z,q\}\), \(\{z,w\}\), \(\{q,w\}\) on the two cotree edges of \(z\) completes \(M_0\) to a DRS.

In particular the entire class with at most one ternary sink (any number of binary sinks, arbitrary depth/branching, any prescribed BFS tree and gate) satisfies the \(c(G)+2\) literal endpoint bound. For zero ternaries use the earlier binary theorem. For one, select every binary sink on its cotree edge, except at a binary gate choose its pure cotree parent; then \(M_0\) contains a nonroot pure vertex. If \(b=z\), select both its cotree parents, so all sinks are marked and all ternaries protected; the two-port proof directly applies.

### Proof: both ordinary choices failing

Assume both \(M_q=M_0\cup\{z,q\}\) and \(M_w=M_0\cup\{z,w\}\) fail. In each, all sinks are marked, giving equal heights for any collision by rising support, as in §1. A minimum-height collision must touch \(z\): no other ternary can be touched, since every marked touched sink is shared by the two unmarked descendant subtrees, whereas every other ternary has at most one unmarked parent. If only binary sinks are touched the two-port propagation above contradicts minimum height or 2-connectivity. In the collision for \(M_w\) the parents \(p,q\) of \(z\) lie in separate subtrees, with \(w\) outside; in the one for \(M_q\) the parents \(p,w\) are separated, with \(q\) outside.

Relabel \(q,w\) so the shallower pair \(A,B\) has depth \(i\), with \(p\in P_A,q\in P_B,w\) outside; the deeper pair \(C,D\) has depth \(j\ge i\), with \(p\in P_C,w\in P_D,q\) outside. Then \(P_C\subseteq P_A\) and \(P_D\) is disjoint from \(P_A\cup P_B\). Each pair has identical full touched-sink sets across its two subtrees. A sink touched by the deeper pair also touches \(P_A\), hence \(P_B\); its three parents must lie in \(P_C,P_D,P_B\). It cannot be binary, and a protected ternary is impossible in either collision. Therefore the deeper touched set is exactly \(\{z\}\).

### Case 1: the shallower pair shares another sink

Such a sink \(t\) is binary, with parents in \(P_A,P_B\). Choose \(q+w\), leaving \(z\) potentially unmarked. If \(z\in M_0\) already, all sinks are marked and protected, giving the binary two-port exclusion. Otherwise, for unequal-height collisions the argument of §1 shows that the higher pure vertex \(x\) touching \(z\) has height at most \(i\): both \(q,w\) must descend from the lower vertex, and they have distinct ancestors at depth \(i\). Hence \(x\) is ancestor of \(A\). The binary \(t\) is a rising-descendant mark, a contradiction. An unequal collision with \(z\) itself is impossible by its two marked parents.

At equal heights a collision involving the unmarked \(z\) cannot involve another sink (all others marked), nor a pure vertex with two lower neighbors. For a pure collision, touched marked sinks are shared and cannot be protected ternaries. If \(z\) is touched, it is via \(p\) in \(X\) only. The one-down argument to \(q,w\) is exactly §1, now simpler because all other sinks are marked. The parent of \(y\) is ancestor of both \(q,w\), so \(h(x)=h(y)\le i\) and \(x\) is ancestor of \(A\). The binary \(t\) is touched by \(X\). Its other parent in \(P_B\) cannot descend from \(y\): that would force \(y\) to be ancestor of \(B\) and hence of the marked \(q\). Nor can \(y\) touch its parent in \(P_A\subseteq X\). This contradicts sharing of marked \(t\). If no \(z\) is touched, the minimum-height two-port argument handles the binary residue. Thus \(q+w\) succeeds.

### Case 2: both touched sets are singleton

Now the four subtrees of the two witness pairs touch only \(z\), each with exactly one of its parents. Each such pure subtree is a single path from its root to that parent: every pure vertex must have a rising-descendant sink, and unique pure ancestry forces every vertex of the subtree to be on the path to its only sink parent. There are exactly two exits, the upper pure parent edge and the last edge to \(z\).

For any \(t\in M_0\setminus\{z\}\) external to these paths, along one such path whose top has height \(l\) and upper parent \(u\), the distance at height \(l+s\) equals
\[
\min\{s+1+d(u,t),\ k+1-l-s+d(z,t)\}.
\]
This follows from the first exit of a shortest walk, with the reverse inequality by concatenation. For two paths at the same top height \(l\), the second term is identical. If the minima agree at \(s=0\), either the first terms agree below the common second term or both first terms are at least that second term. Since the first terms increase with \(s\) and the second decreases, the minima continue agreeing at every \(s\). Applying this to the two witness pairs, and using their equality to \(M_0\), gives
\[
d(p,t)=d(q,t)=d(w,t)\quad(t\in M_0\setminus\{z\}).
\]
If \(z\in M_0\), the choice \(q+w\) already succeeds as noted; hence suppose not.

We show this triple equality impossible. While the three same-height ancestors of \(p,q,w\) are distinct and have equal distances to \(M_0\), none has a marked pure descendant. Every marked sink touched by one must be touched by all three, impossible for a binary and impossible for a protected ternary. Hence these three subtrees are private paths to \(z\). For any \(t\in M_0\), write \(D=d(p,t)=d(q,t)=d(w,t)\); the three parents are all the neighbors of \(z\), so \(d(z,t)=1+D\). At common ancestor height \(h\), inductively their distances to \(t\) equal \(D-(k-h)\). An exit via \(z\) would cost \(k+1-h+d(z,t)=D+(k-h)+2\), strictly more. Thus every shortest exit uses the respective upper parent, whose distance to \(t\) equals the old distance minus one. This propagates triple equality up to the first level at which at least two of the three ancestors coincide.

If all three coincide at \(a\), the three private path subtrees of its distinct children and \(z\) have only \(a\) as an external boundary. If \(a\ne r\), deletion of \(a\) separates this region from \(r\); if \(a=r\), the nonroot pure mark of \(M_0\) is outside the region, so deletion also disconnects. Both contradict 2-connectivity.

If precisely two coincide, there are two distinct pure ancestors at equal height with equal distances to \(M_0\), whose disjoint subtrees between them contain all three parents of \(z\). Any marked sink touched by one is touched by both; these can only be binary by protection. The unmarked \(z\) is touched by both and all its parents lie inside. The two subtrees plus all their touched sinks therefore have just the two upper parent boundary edges. For external marks the shortest-exit argument propagates equality of distances to their parents; for internal marked sinks it follows by rising paths. If distinct, the parent pair still contains all three parents of \(z\), so repeat. At the first common parent the same 2-connectivity contradiction holds (there is a nonroot pure mark outside). This proves the impossibility and completes Theorem 2.

## Scope

Theorem 1 reduces the general cutoff-free construction's omitted-sink verification to exact critical pairs and gives a new ancestry gate and binary-partner gates. Theorem 2 removes the entire singleton obstruction whenever only one exposed ternary remains and all other ternaries have protected parents. It does not assert that every multi-exposed instance admits such a prior protection allocation. The interaction of several exposed ternaries remains open, especially when an external ternary supplies a third boundary port during the two-ancestor propagation of Theorem 2. These are author-level proofs; independent review and external novelty checks remain pending. No new complete-original count.

Source: Bousquet, Deschamps, Parreau and Pelayo, [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), Q4; this is a sufficient strong-block class, not the general spanning-tree comparison. Prior binary two-port argument: [A128](pair-sink-forest-agent128.md), [A2](terminal-merge-boundary-agent2.md). Protected allocation: [A128](protected-sink-forest-agent128.md). Read-twice cutoff-free construction and earlier safe drop: [A136](ternary-clause-orientation-agent136.md).
