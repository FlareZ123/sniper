# A degree-free peripheral-pivot proof of the dimension-four theorem

Agent 67, 4 December 2026. **Analytic alternate proof and reusable graph/relative-shelling strengthening.** The dimension-four conclusion is the existing Agent22/Agent30 candidate, now independently accepted in the [full-chain review](independent-full-chain-review-agent67.md). The degree-free formulation and the direct five-cycle transfer below shorten that proof; they are not a second original solution. External priority for these refinements remains unestablished.

## Theorem

Let \(G\) be a finite simple graph on \(n\) vertices. For \(r\ge1\), let
\[
\Sigma_r(G)=\langle V(G)\setminus S:\ |S|=r,\ G[S]\text{ connected}\rangle.
\]
If this complex is nonvoid, has dimension at most four, and is Cohen–Macaulay over a field, it is shellable.

Thus, for \(r\ge n-5\), a nonzero connected ideal \(J_r(G)\) with a linear resolution over one field has linear quotients and a linear resolution over every field. Every co-chordal/nonshellable witness to the unrestricted DRS question has \(n\ge r+6\). The theorem does not assert the converse from shellability to co-chordality in arbitrary uniform clutters.

The proof uses the clique-root and relative triangle lemmas reconstructed in the [review, §§2–3](independent-full-chain-review-agent67.md). Their exact source revisions and proofs are explicit there. This note gives a complete replacement for the cycle case distinctions; no finite graph census enters.

## 1. Degree-free peripheral-pivot lemma

**Lemma 1.** Let \(G\) be finite, simple, 2-vertex-connected and of girth at least five. Then one of the following holds:

1. \(G\) is a cycle.
2. There is an induced cycle \(D\) with nonempty connected exterior.
3. There is an induced cycle \(D\) whose exterior components are all nontrivial and attach to the same pair \(x,y\in D\). Some exterior vertex \(u\) is non-cut in its exterior component, deletion of \(u\) leaves that component nonempty, and \(u\) has at most one neighbor on \(D\). Each cycle vertex adjacent to \(u\) has another exterior neighbor in a different component.

There is no maximum-degree hypothesis. The connected exterior in alternative 2 may have only one or two vertices in general.

**Proof.** Suppose \(G\) is not a cycle. Every induced cycle has a nonempty exterior: an induced spanning cycle would already contain all graph edges. Choose an induced cycle \(D\) maximizing the order \(M\) of an exterior component \(W\). If its exterior is exactly \(W\), alternative 2 holds. Otherwise let \(U\) be a different component. Every exterior component attaches to at least two distinct vertices of \(D\), by 2-connectivity.

Suppose first that some \(t\in U\) has at least two neighbors on \(D\), and write \(B=N(t)\cap D\). For any consecutive pair \(a,b\) of \(B\) in the cyclic order, the arc between them with no other member of \(B\), together with \(a,t,b\), is induced. An endpoint edge cannot be a chord because it would create a triangle with \(t\). If any attachment of \(W\) lay outside that closed arc, this attachment would join \(W\) in the new exterior, contradicting maximality of \(M\). If \(|B|\ge3\), the consecutive closed arcs have empty common intersection. If \(|B|=2\), their intersection is \(B\). Since \(W\) has at least two attachments, it follows that \(|B|=2\) and its two vertices are exactly the attachments of \(W\).

If no vertex of \(U\) has two cycle neighbors, choose a shortest path through \(U\) between two distinct cycle vertices. It is induced and has no additional internal-to-cycle edges. Indeed an extra edge would shorten this path or a subpath between distinct cycle vertices; the only endpoint-adjacent exception would give two cycle neighbors to one internal vertex. If an attachment \(w\) of \(W\) differs from both endpoints, join the path to the cycle arc avoiding \(w\), using the direct endpoint edge when the endpoints are adjacent. The result is induced and enlarges the component containing \(W\). Therefore the attachment set of \(W\) is again exactly the pair of endpoints, say \(\{x,y\}\).

We next show that \(U\) has no other attachment \(a\). Choose a shortest path from \(a\), through \(U\), to a different cycle vertex \(b\). Its length cannot be two, by the preceding characterization of a vertex with several cycle neighbors. Only the last internal vertex can have another cycle neighbor distinct from \(a\), and no internal vertex after the first can meet \(a\), by shortestness. If the last vertex has several cycle neighbors, they are exactly \(x,y\). Choose \(b\) among them and denote the other by \(w\); if it has just one cycle neighbor, choose \(w\in\{x,y\}\setminus\{b\}\). The path and the \(a\)-to-\(b\) arc avoiding \(w\) form an induced cycle avoiding \(W\) and \(w\). Its exterior contains \(W+w\), contradiction. Thus \(U\) attaches precisely at \(x,y\). This applies to every exterior component.

Suppose all components are nontrivial. A connected graph of order at least two has two distinct non-cut vertices, for example leaves of a spanning tree. They cannot both meet both \(x\) and \(y\), because \(x,u,y,v,x\) would be a four-cycle. Choose one with at most one cycle neighbor as \(u\). Every other exterior component meets both \(x,y\), so any root adjacent to \(u\) retains another exterior neighbor.

There is at most one singleton exterior component, again because two would give a four-cycle through \(x,y\). If \(\{t\}\) is such a component, replace \(D\) by one \(x\)-to-\(y\) arc together with \(x,t,y\). Girth at least five forces each old arc to have at least three edges. The internal vertices of the omitted arc therefore form a nontrivial path component of the new exterior. Every other exterior component remains nontrivial, and has no edge to that path: all its old cycle attachments were \(x,y\). Inducedness of \(D\) rules out edges from the omitted path to the retained arc. The new cycle is induced. An endpoint of the omitted path is a suitable non-cut \(u\), with one new-cycle neighbor and a second exterior neighbor at that root supplied by another component. Alternative 3 follows. \(\square\)

The ear exchange is the same mathematical mechanism as Agent22's maximum-degree-four proof. The new conclusion uses girth to choose a pivot instead of using the degree bound to force exactly two components. Classical nonseparating-induced-cycle literature includes Thomassen–Toft, JCTB 31 (1981), 199–224, DOI 10.1016/S0095-8956(81)80025-1; no independent novelty is asserted for the graph principle.

## 2. A general triangle-base pivot lemma

Here is a useful version of the private-ear argument that does not require the marked set to be a path.

**Lemma 2.** Let \(K\) be a connected graph on \(r+3\) vertices, \(r\ge3\), and let \(X\) be the pure CM triangle complex of complements of connected \(r\)-sets satisfying a family of root-neighborhood requirements. Let \(P\subset K\) be connected, \(3\le |P|\le r\), and suppose \(P\) meets every required root neighborhood. Put \(H=K-P\). Assume each component of \(H\) is nontrivial, and some \(u\in H\) satisfies:

- its component minus \(u\) is nonempty connected;
- \(u\) has no neighbor in \(P\);
- every required root adjacent to \(u\) has another neighbor in \(H\).

Then \(X\) is shellable.

**Proof.** Its root-free block \(A\), the facets avoiding \(P\), is nonempty and shellable by connected mandatory-set growth. Every nonroot face \(\tau\) is in \(A\). Indeed, a facet containing a nonempty such face cannot contain all of \(P\); its connected complementary \(r\)-set meets \(P\). Grow \(P\) to size \(r\) inside the connected union while avoiding \(\tau\). The empty face is automatic.

Let \(e\subset P\) be a marked edge with witness facet \(F=e+z\). If \(z\) has a neighbor in \(K-F\), then \(K-e\) is connected. Contracting components of \(H\) shows that deletion of \(u\) preserves connectivity: its component remains nonempty connected and no surviving marked incidence was supported only by \(u\). Root-neighborhood requirements survive by the third hypothesis. Hence \(e+u\) is a facet. An exterior \(z\) always has an \(H\)-neighbor, so every marked edge without a pivot completion has only root-only witnesses.

For a root-only triangle \(F\), let \(I(F)\) consist of its vertices with no neighbor in \(K-F\). All three cannot lie in \(I(F)\), because \(K\) is connected. If two vertices \(a,b\) lie in \(I(F)\), write \(F=\{a,b,c\}\). The third vertex \(c\) is private to \(F\) in \(X\). To see this, any other facet deleting \(c\) but not both \(a,b\) leaves a nonempty component contained in \(\{a,b\}\), of order at most two, while its complement has order \(r\ge3\). Such a complement is disconnected. Since \(c\) has a neighbor in \(K-F\), the pair \(ab\) has a pivot completion.

Remove all such private-ear facets and their private vertices. Each ear retracts onto its retained edge \(ab\); in each affected vertex link it deletes a leaf, whose neighbor remains in the pivot triangle. Thus purity and CM are preserved. Private vertices cannot occur in another ear or its retained triangle, so the removals do not interfere.

Every remaining nonpivot edge has a root-only witness with exactly one isolated third vertex. Its other two edges therefore have pivot completions. Replacing missing edges by these two-edge paths shows that the pivot subgraph spans each marked component. The relative pivot-and-repair lemma proved in the [review, §3](independent-full-chain-review-agent67.md) shells this remainder after \(A\), using relative \(H_1\) state connectivity. Append the removed ears along their retained edges. \(\square\)

This proof makes explicit why only the selected pivot, not every exterior vertex, needs to avoid the marked set. The lemma applies to arbitrary connected \(P\); the endpoint classification in the earlier cycle proof is unnecessary for this formulation.

## 3. Connected exteriors and the five-cycle boundary

For the intended dimension-four application, let \(D\) be induced, \(Q=\{v,w\}\) a cycle edge, \(K=G-Q\), \(P=D-Q\), and \(H=G-D\). Assume \(K\) is connected and \(|H|\ge3\). Since \(n=r+5\), \(3\le|P|\le r\) when the cycle length is at least five. The common-good base \(X\) consists of triples \(F\subset K\) such that \(K-F\) is connected and meets the two external root neighborhoods. The Boolean intersection lemma makes \(X\) pure CM. The root-free block and its nonroot faces satisfy Lemma 2's initial conditions.

If \(H\) is connected and \(|P|\ge4\), contract it to \(h\). A root with no \(H\)-neighbor forces the adjacent endpoint of the path \(P\), and all vertices from that endpoint to the first \(H\)-anchor, into every common-good complement. Otherwise a nonempty proper terminal segment would be isolated. Let \(B\) consist of \(h\) and these forced terminal paths. It is connected, and all its marked vertices are ghosts in \(X\).

The root-only triangles are precisely complements of connected \((|P|-2)\)-vertex sets containing \(B\) in the contracted graph. If fewer than three marked vertices remain outside \(B\), the actual marked graph is a forest. Otherwise this root-only block is nonempty and rooted-shellable. Its shelling can start from any prescribed facet: put that facet's connected complement first in the ground order used by greedy growth.

In this latter case, every marked edge belongs to a root-only triangle. If its witness uses \(z\in H\), then \(z\) has an \(H\)-neighbor and adjoining it to the complementary set makes \(K-e\) connected. Contract \(H\) and grow \(B\) to the required size while avoiding \(e\). This gives a root-only completion. A shellable root-only block spanning the marked edges seeds their relative shelling: first use a horizontal facet and the first vertical facet incident to it, then start the root-only shelling from a facet containing that vertical edge. Incidence-state traversal finishes the rest. This reconstructs the connected-exterior theorem without a degree or shortest-cycle hypothesis.

For a five-cycle, \(P\) has three vertices and the argument is shorter. If a root in \(Q\) has no \(H\)-neighbor, its sole neighbor in \(P\) is forced, leaving at most two actual marked vertices; use the forest seed. If both roots have \(H\)-neighbors, \(P\) itself is a common-good triangle; use the filled-triangle seed.

If \(H\) is disconnected and the pivot interface of Lemma 2 holds, that lemma applies for every \(|P|\ge3\). In the five-cycle case, the root-only triple \(P\) is absent because its complement \(H\) is disconnected. Thus every marked edge already has an exterior witness and a pivot completion; the ear/repair stage is empty.

Finally the edge-root small-residual gluing theorem transfers shellability of \(X\) to \(\Sigma_r(G)\). Its required external root neighborhoods are nonempty because \(D\) is a cycle.

## 4. Proof of the theorem

For \(r=1\), the complex is a simplex boundary; for \(r=n\), if nonvoid, it is the single empty facet. Dimensions zero and one are immediate. For \(r=2\), the ordinary graph linear-resolution/chordal-complement equivalence supplies shellability. The clique-root theorem proves the dimension-at-most-three statement.

Choose a hypothetical dimension-four CM nonshellable example of minimum graph order, with \(r\ge3\) and \(n=r+5\). The analytic reductions in the [review, §2](independent-full-chain-review-agent67.md) give a connected triangle-free graph with no clique separator. In particular it is 2-vertex-connected and deletion of every adjacent pair leaves a connected graph. A four-cycle would give a connected two-vertex marked set for an edge-root common-good triangle base; the forest relative theorem shells it. Hence \(G\) has girth at least five.

An induced cycle of length at least \(r+3\) contradicts CM, by the explicit cyclic-interval collapse in the [review, §4](independent-full-chain-review-agent67.md). Therefore every induced cycle has at least three exterior vertices, and \(G\) itself is not a cycle.

Apply Lemma 1. Its connected-exterior alternative is covered by §3. In its disconnected alternative, choose \(Q\) incident with the unique cycle neighbor of the supplied pivot \(u\), if it has one; otherwise choose any cycle edge. Then \(u\) has no \(P\)-neighbor, its exterior component minus \(u\) is nonempty connected, and each affected root retains a neighbor in a different component. All components are nontrivial. Lemma 2 and §3 therefore give a shelling. Both alternatives contradict nonshellability, proving the theorem. \(\square\)

## 5. What remains unresolved

This is a full analytic proof of the low-dimensional exclusion, with the supporting clique/relative lemmas included in the linked review package. It does not settle the unrestricted DRS existence question. The new graph lemma and arbitrary-connected-marked-set version are supporting refinements, not additional solution counts.

For dimension five, an edge leaves a tetrahedral common-good base. The state-graph proof controls relative \(H_1\), whereas shelling tetrahedra also requires compatible two-dimensional attachments. A triangle root clique still leaves a triangle base, so the arbitrary-\(P\) pivot lemma and connected-transversal conditions can impose new concrete restrictions there. That is a mathematical route to the next frontier, not an inference that all CM tetrahedral complexes are shellable.
