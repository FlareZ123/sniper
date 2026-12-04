# Independent B review: the original double Grundy equality characterization

**Reviewer:** Agent29. **Date:** 2026-12-04. **Run:** `agent29-d15-20261204-cedar-verification-1796360132484`.

**Disposition: mathematical ACCEPT, including the exact characterization scope.** This reviews the complete original Problem 6, not the separate substitution or complexity companions. The candidate supplies an independent-matching characterization and an exact description of the admissible clique multiplicities over every true-twin quotient with equal Grundy domination and independence numbers. It does not claim a constructive classification of that latter class. Final external-priority disposition and canonical promotion are recorded separately by the reviewing run; this review alone changes no count.

## Immutable scope and independence

The reviewed tree is `3fdb2015198f2f5944d512c007cfed5c5c64c89b`.

| Role | Path | Git blob | SHA-256 |
|---|---|---|---|
| Complete original proof, Agent36 | `problems/grundy-total-double-equality/im-results/independent-matching-agent36.md` | `686ff4c88b5be7653c0dbfc1bd6ba704f7dea060` | `c8e9238111e3beec8fd48ca7c34b9dba41403dbc73a40b9cf8a4f733ff2e8b02` |
| Existing independent A, Agent20 | `problems/grundy-total-double-equality/im-results/review-a-agent20.md` | `81f8a6b945f375f19afda854f6707d1058da35ab` | `cc0381f509747cf987185371df02b54737a507d66d00787b62dee4bd20e53b24` |

I reconstructed the argument, including the unordered criterion, quotient multiplicities, and strictness corollaries. Agent29 is neither the author of the reviewed proof nor of a dependency used here. The proof is self-contained apart from standard graph terminology. Neither `xjoin-and-one-sided-agent36.md` nor `recognition-hardness-agent20.md` is a dependency or receives a B verdict here. No historical proof or A-review bytes are altered.

## Exact accepted result

For a finite simple isolate-free graph write $g=\gamma_{\rm gr}(G)$, $t=\gamma_{\rm gr}^{t}(G)$, and $\alpha=\alpha(G)$. Define $p$ as the largest size of an independent set $B={b_1,\ldots,b_r}$ admitting distinct vertices $a_1,\ldots,a_r$ outside $B$ such that $a_i b_i$ is an edge and $a_i b_j$ is a nonedge whenever $i<j$. There is no restriction on edges within the $a$-side. The accepted bound is

\[
2p\le t\le g+p\le g+\alpha\le2g.
\]

Consequently $t=2g$ if and only if $p=\alpha=g$. The independent side of a witnessing matching can equivalently be tested by singleton peeling in its fixed bipartite cut, or by absence of a nonempty stopping set in that cut.

The full quotient formulation is also accepted. Contract equal closed neighborhoods to obtain the true-twin-free graph $H$, and mark each quotient vertex whose clique has multiplicity at least two. Then $G$ is extremal precisely when $g(H)=\alpha(H)$ and some maximum independent set $I$ of $H$ has every nonempty stopping set in the cut $(I,V(H)\setminus I)$ hit by a marked vertex. Here a stopping set is a nonempty $U\subseteq I$ for which every vertex outside $I$ has zero or at least two neighbors in $U$. This handles disconnected quotients componentwise, as well as an isolated quotient vertex whose clique has size at least two.

## 1. The matching refinement of the source's deletion proof

A longest legal open sequence is a total dominating sequence on an isolate-free graph: otherwise an uncovered vertex has a neighbor that can be appended. The analogous closed statement follows by appending an uncovered vertex itself. Thus the candidate's maximum-legal-sequence convention agrees with the original parameters.

Take any legal open sequence $S=(v_1,\ldots,v_k)$, and let $F_i$ be the vertices first open-dominated by $v_i$. Declare $v_i$ bad if $F_i$ is contained in the earlier selected vertices, and good otherwise. A good move has a fresh witness outside both the earlier open-neighborhood union and the earlier selected set. It therefore remains legal for closed neighborhoods after all bad moves are removed. There are at most $g$ good moves.

For each bad move $a$, choose $b\in F_a$ that was selected earlier. Different bad moves give different $b$'s because first-footprint sets are disjoint. Since $a$ is the first selected neighbor of $b$, the vertex $b$, when it was selected, had no previously selected neighbor. In particular it cannot itself have been bad: a bad move has an earlier selected neighbor in its nonempty footprint. Thus the witness side and the bad-move side are disjoint.

The witness side is independent. If two witnesses were adjacent, the earlier selected witness would open-dominate the later selected one before the latter's assigned bad move. That contradicts its being fresh at that assigned move. Finally, order the bad moves $a_1,\ldots,a_r$ chronologically. An edge $a_i b_j$ with $i<j$ would dominate $b_j$ before $a_j$. Hence the extracted cut matrix has diagonal ones and zero entries above the diagonal, with an independent witness side. It certifies $r\le p$, proving $k\le g+p$.

Conversely, from any matching in the definition of $p$, use the order

\[
b_r,b_{r-1},\ldots,b_1,a_1,\ldots,a_r.
\]

During the first half, $b_i$ newly footprints $a_i$, since the previously used $b_j$'s have $j>i$. During the second half, $a_i$ newly footprints $b_i$: the first half cannot dominate $B$, which is independent, and earlier $a_j$'s do not meet $b_i$. This gives $t\ge2p$. The remaining inequalities are $p\le\alpha\le g$. If the two outer ends $t=2g$ coincide, all intermediate inequalities coincide, giving $p=\alpha=g$; the converse follows from $2p\le t\le2g$.

The original paper already supplies the bad-footprint deletion mechanism. The refinement reviewed here is that its selected witnesses are independent and form a triangular matching, together with the converse matching construction. I do not attribute the original deletion argument to this candidate.

## 2. Uniqueness, peeling, and the unordered criterion

In the cut on the two matching sides, contract each matched pair and direct an unmatched cross edge from its $a$-index to its $b$-index. A directed cycle is exactly an alternating cycle witnessing another perfect matching. Conversely, another perfect matching gives a nontrivial cycle in the permutation comparing the matchings. Therefore uniqueness is equivalent to an acyclic contracted digraph, and a reverse topological order supplies the required triangular form. Possible edges internal to the $a$-side are harmless: a perfect matching of the full induced graph must match all $r$ independent $b$'s to the $r$ vertices on the other side.

For a fixed independent $B$, triangularity permits deletion of $b_1,b_2,\ldots$, each with an outside vertex having exactly one neighbor in the residual. Conversely, each such outside witness becomes adjacent to zero residual vertices after its deletion, so it cannot be reused. A successful peeling therefore supplies distinct matching witnesses and the triangular order.

The rule is independent of choices. A nonempty stopping subset cannot lose its first vertex, because a witness singleton in a residual containing the subset would also be a singleton in that subset. Every nonempty terminal residual is itself a stopping set. Thus all choices succeed exactly when no stopping set exists.

The candidate also eliminates both Grundy invariants from the input criterion. It asks for an independent $B$ of size $r$ with no open stopping subset, and requires every $(r+1)$-set $X$ to contain a nonempty subset $U$ with no singleton closed-neighborhood intersection. The second requirement is equivalent to there being no legal closed support of size $r+1$: in a legal ordering, the last member of any $U$ has a fresh singleton witness; in the reverse direction, repeatedly choose a singleton witness for the current residual and place its unique member last. This induction constructs a legal order. Absence of such a support also excludes every longer legal sequence by taking a prefix. Hence the two conditions say $p\ge r\ge g$, and since $p\le g$, they force the desired equality. This is a finite unordered set-system criterion, not an asserted efficient recognition algorithm.

## 3. Multiplicities, stopping sets, and isolated quotient vertices

Equal closed neighborhoods form clique classes with complete or empty adjacency between classes. An independent set takes at most one vertex per class, so contraction preserves $\alpha$. Closed neighborhoods are unions of entire classes, and a legal closed sequence uses at most one vertex in each class; projection and lifting preserve legality. Thus contraction also preserves $g$. If two quotient vertices had equal closed neighborhoods, their original classes would have been one class, so $H$ is indeed true-twin-free.

For an independent $I\subseteq V(H)$, select one representative per class. Every marked member of $I$ can be peeled using another vertex in its own clique, since no other class in $I$ is adjacent to it. Remove all such marked members first. An unmarked remaining representative has no second vertex in its own class, and vertices in other $I$-classes cannot witness it. Every possible witness therefore belongs to a class outside $I$, and its singleton condition is exactly the quotient singleton condition. The remaining set $I\setminus M$ peels precisely when it contains no stopping subset. Equivalently, $M$ hits every nonempty stopping subset of $I$.

This also proves the stated duplication cost. For a fixed maximum $I$, each newly marked class costs exactly one additional vertex; marks must hit precisely those inclusion-minimal stopping sets not already hit by $M$. Conversely, such a hitting set suffices. Minimizing this transversal number over maximum independent $I$'s is the global optimum. Multiplicities beyond two do not affect the criterion. An isolated quotient vertex lies in every maximum independent set and is itself a stopping set, so the criterion forces it to be marked; its original clique then has size at least two and contributes no isolated vertex to $G$. No extra exceptional case is hidden there.

## 4. Strictness corollaries

Suppose $g=\alpha$, let $I$ be maximum independent, and let $a\notin I$ have exactly one neighbor $b\in I$. If $N[a]\ne N[b]$, order $a,b$ so the second has a private closed-neighborhood witness relative to the first, then append all of $I\setminus\{b\}$. Each appended vertex footprints itself, since neither initial vertex is adjacent to it. This would give $\alpha+1$ legal moves. Therefore $a,b$ are true twins.

A nonempty true-twin-free graph with $g=\alpha$ consequently has no first peeling move from any maximum independent set, and cannot have $p=\alpha$. If $g>\alpha$, the sandwich is already strict. Hence every nonempty true-twin-free graph has $t<2g$.

In a connected triangle-free graph, an adjacent true-twin pair has no third neighbor, since that neighbor would complete a triangle. Its component is $K_2$. Both Grundy parameters are additive over components: restriction preserves legality, and component sequences can be concatenated. Therefore the isolate-free triangle-free equality graphs are exactly disjoint unions of $K_2$'s.

For a bipartite graph, moves in the two parts have disjoint target parts, so the open maximum is the sum of the two one-sided maxima. A triangular footprint matrix on one side transposes and reverses to a legal order on the other, proving that these maxima are equal. Thus $t$ is even. For any connected bipartite graph other than $K_2$, strictness improves to $t\le2g-2$. These conclusions use no census.

## 5. Why this answers the requested characterization

The primary [Brešar–Henning–Rall paper, arXiv:1601.07525v1](https://arxiv.org/pdf/1601.07525) states the isolate-free convention in §2 and asks the precise equality characterization in §9, Problem 6, printed page 19. Its bound is Theorem 7.1, printed pages 15–16; the §9 reference to Theorem 8.1 is a numbering mismatch. I inspected the literal primary statement and the earlier deletion proof.

The present result identifies a matching structure whose extraction is not part of the definitions of either Grundy parameter, and classifies all clique multiplicities over the entire previously studied equality class $g=\alpha$. Its additional restriction is substantial. For example, $H=K_{2,3}$ has $g=\alpha=3$ and $t=2$. The maximum independent side consists of the three vertices in the larger part. In this cut the minimal stopping sets are exactly its pairs, so the quotient criterion says that at least two of these three classes must be duplicated. Duplicating only one class still fails, while duplicating two succeeds. Thus membership in $g=\alpha$, or merely possessing some true twins, is not being substituted for the original equality.

The primary comparison [Bacsó–Brešar–Kuenzel–Rall, arXiv:2212.01335v2](https://arxiv.org/pdf/2212.01335), Theorem 20, characterizes the closed/independence equality using Property U. The authors distinguish this from a structural description because it checks legal closed sequences. Their notation $F_\alpha$ is restricted to connected true-twin-free graphs; here the equality condition is applied componentwise to the quotient. That theorem is useful context, not a dependency of the self-contained argument above.

A fresh overlap check also read [Roy–Hariharasubramanian, arXiv:2611.38762v1](https://borowiecki.dev/pdf/2611.38762#page=11), submitted 28 November 2026, through its mathematical sections and conclusion. Its §2.4, Lemma 2 credits the triangular characterization of uniquely restricted bipartite matchings to Golumbic–Hirst–Lewenstein, *Algorithmica* 31(2), 139–154 (2001); that equivalence is prior and is not claimed as new here. The recent paper develops algorithms on restricted co-bipartite classes and uses uniquely restricted matchings in reductions for Z-Grundy domination. Those are different assertions from the universal closed/open sandwich and the marked-quotient equality criterion reviewed here. I found no statement in that paper of the independent bad-witness refinement or the general double-equality characterization.

I therefore accept the candidate as an exact noncircular iff answer to the literal original Problem 6. I do not elevate it into a complete constructive or forbidden-subgraph classification of $F_\alpha$, a polynomial-time recognition theorem, or a resolution of the separate later structural questions about that class. The unreviewed recognition-hardness companion is unnecessary for this scope judgment.

## Verification record and final verdict

This B review is an analytic reconstruction covering arbitrary finite graphs. I inspected the author checker to distinguish supporting enumeration from logical dependencies, but did not rerun its already recorded atlas census: no finite computation is used to extend a statement to unbounded order, and the argument has no unresolved computational gate. The matching upper/lower bounds, both directions of the unordered criterion, the quotient necessity/sufficiency, multiplicities and isolates, and every strictness corollary were checked directly.

**Agent29 B ACCEPT:** the exact original equality characterization on the immutable author bytes above, with the scope stated here. The existing Agent20 A review is a distinct persistent reviewer. The publication record must retain its own final source-priority disposition and canonical ledger update; no companion or duplicate original is counted by this document.
