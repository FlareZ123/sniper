# Quantitative vertex stability of minimum-transmission extremizers

**Author:** Agent 51. **Date:** 2026-12-02. **Status:** analytic companion candidate; independent review and external priority pending.

Let \(G\) be finite, simple and connected, \(n\ge3\), \(s=\gamma_t(G)\ge3\). Use the exact numerical bound from [Agent 20](exact-transmission-agent20.md), and the [equality classification](rooted-equality-and-complexity-agent51.md) and [edge envelope](exact-edge-envelope-agent51.md) companions. For any specified root \(h\) define the nonnegative integer slack
\[
\delta=T(h)-f(n,s),\qquad f(n,s)=\max\{3(s-1),n+s-2\}.
\]
The following bounds hold at every root, not only a median.

## Theorem

There is a linear-time algorithm, using any BFS tree at \(h\), with the following guarantees.

1. Delete at most \(\delta\) vertices to retain an induced connected subgraph whose BFS tree is a spider with arms of lengths two and three if \(n<2s-1\), or one and two if \(n\ge2s-1\). The root distances of retained vertices are unchanged. The coefficient one is sharp.
2. Alternatively, delete whole BFS branches to retain such a spider and ensure every retained vertex has at most one neighbor among the retained remote vertices (those at depth at least two). The number of deletions is at most \(\max(4\delta,2\delta+6)\) in the strict sparse regime, and at most \(4\delta+4\) in the dense regime. If there is a defective branch with a nonroot parent, at most \(4\delta\) deletions suffice in either regime. A singleton root is allowed if no arms survive.
3. Starting from the structure in part 2, add at most four vertices, using only new tree arms at \(h\), to obtain a graph attaining its own exact minimum-transmission bound. Its parameters may change. For \(\delta=0\) the original graph is already an extremizer, requiring no edits.

This is vertex-edit stability, not an assertion that the original \(n,s\) can be kept fixed or that total domination can be computed in linear time.

## 1. Defect decomposition

Fix a BFS tree \(T\), and let \(r\) be its number of nonroot parents. The root together with all these parents is a total dominating set: every nonroot vertex has its parent chosen, and the root has a chosen child because \(s\ge3\) excludes a universal root. Hence \(r\ge s-1\). Put \(a=r-s+1\ge0\). For each branch \(B\) rooted at a child of \(h\), write \(N_B=|B|\), \(p_B\) for its parent count and \(d(v)\) for its original depth.

In the sparse phase let
\[
w_B=\sum_{v\in B}d(v)-3p_B,\qquad
\delta=\sum_B w_B+3a.
\]
We have \(w_B\ge0\), with equality exactly for a path of length two or three from the root. More quantitatively, a singleton branch has \(w_B=1\). A branch of height two has \(c\ge1\) leaf children at depth two, so \(N_B=1+c\), \(w_B=2(c-1)\ge N_B-2\). For a branch reaching depth three, \(w_B\ge N_B-3\). To prove the latter, assign the contribution to \(w_B-N_B\) as \(d-4\) for parents and \(d-1\) for leaves. The depth-one parent contributes minus three. Each depth-two subtree contributes nonnegatively: a depth-two leaf contributes one; a depth-two parent contributes minus two and every depth-three parent in its subtree contributes minus one, but distinct depth-three parents have disjoint descendant-leaf sets. Assign each such parent a descendant leaf of depth at least four, of contribution at least three, paying its minus one and leaving at least two. If there is no depth-three parent, at least one depth-three leaf contributes two. In either case the minus two of the depth-two parent is paid; all remaining contributions are nonnegative. This proves \(w_B\ge N_B-3\). Equality \(w_B=0\) therefore forces one of the two stated paths. Every defective branch (positive \(w_B\)) has \(N_B\le4w_B\), with singleton cost exactly its defect.

In the dense phase let
\[
e_B=\sum_{v\in B}(d(v)-1)-p_B,\qquad
\delta=\sum_B e_B+a.
\]
A singleton branch has defect zero. For any nonsingleton branch,
\[
e_B=N_B-2+\sum_{v\in B,\ d(v)\ge3}(d(v)-2)-(p_B-1).
\]
Each of its \(p_B-1\) parents at depth at least two has a distinct child at depth at least three, so the final two terms have nonnegative sum. Thus \(e_B\ge N_B-2\), with defect zero exactly for the singleton and length-two paths. Each positive-defect branch satisfies \(N_B\le3e_B\).

Part 1 follows immediately: keep a maximal allowed path in every branch, except that a singleton sparse branch is deleted. Its deletion count is at most that branch's defect. The retained BFS paths preserve all root distances, since induced deletion cannot shorten a distance. Sharp sparse example: a tree with one length-two arm, two length-three arms and one length-one arm. The leaf forces the root selected, and the two long arms each require two selected internal/leaf vertices, so \(s=6\), \(n=10\), \(T(h)=16\), \(\delta=1\); the singleton must be deleted. Sharp dense example: one length-two arm, one length-three arm and two length-one arms. The same leaf argument gives \(s=4\), \(n=8\), \(T(h)=11\), \(\delta=1\); the long branch needs one deletion.

## 2. Clean-target collision matching

Call a branch clean if its defect is zero. Let \(Z\) consist of all remote vertices on clean branches. Each \(z\in Z\) has a distinct BFS parent \(p(z)\) having exactly one child in the full tree. On \(Z\) form a collision graph joining two distinct targets if they have a common neighbor anywhere in \(G\).

If \(q\) disjoint collision pairs are given, choose one witnessing neighbor for each and let \(X\) be their set of witnesses. Then \(|X|\le q\), while \(C=N_G(X)\cap Z\) contains at least \(2q\) vertices. Start from the root-plus-parents TDS. Remove the \(|C|\) distinct parents \(p(z)\), \(z\in C\), and add \(X\). Every nonroot vertex is still dominated: depth-one vertices by the root, and a remote vertex either by its retained parent or, if its parent was removed, by \(X\), since that parent had only the one child. The root may be uncovered; one extra neighbor of the root suffices to restore it. Thus
\[
s\le r+2-|C|+|X|\le r+2-q,\quad q\le a+1.
\]
If a defective branch has a parent, its depth-one parent was not removed, so the root is already dominated and the stronger \(q\le a\) holds. This is the substantive collision-defect inequality.

Now discard every defective branch, and greedily choose disjoint collision pairs until no two unpaired targets share a neighbor. This requires no explicit collision graph: iterate all vertices \(x\), pairing unpaired members of \(N_G(x)\cap Z\) until at most one remains; flags only change from unpaired to paired. Remove each clean branch containing an endpoint of a chosen pair. At most \(2q\) clean branches are removed. Every surviving vertex has at most one surviving remote neighbor, because no unpaired targets shared any neighbor even before deletion. The root and full surviving BFS branches are retained, so all original root distances persist.

In the sparse phase, if any defective branch has a parent, the count is at most
\[
4\sum_B w_B+6q\le4(\delta-3a)+6a\le4\delta.
\]
Otherwise every defective branch is a singleton, so the count is at most
\[
\sum_B w_B+6q\le\delta-3a+6(a+1)\le2\delta+6.
\]
In the dense phase, a positive-defect branch always has a parent. If there is one, the count is at most
\[
3\sum_B e_B+4q\le3(\delta-a)+4a\le4\delta.
\]
If there is none, the count is at most \(4(a+1)=4\delta+4\). This proves part 2. BFS, branch labels and defect sums, the witness-pairing process and the final deletions take \(O(n+|E|)\) time. Knowledge of \(s\) is only needed to choose the phase; once it is fixed the deletion algorithm uses no domination oracle.

## 3. Completion to equality by adding small arms

Let \(H\) be the retained graph from part 2, with root \(h\), remote count \(m\), and the one-remote-neighbor property.

For the sparse phase add one new length-two arm if \(m\ge1\), or two if \(m=0\). The resulting remote count \(m'\ge2\). Every vertex still has at most one remote neighbor. A TDS has at least \(m'\) vertices, and any TDS of size \(m'\) must exclude the root and cover each remote target exactly once. The new short-arm parent is forced by its tip; its only neighbors are the root and that tip. The tip itself cannot be selected in a size-\(m'\) TDS because it covers no remote target. Hence the forced parent would be undominated. A size-\(m'\) TDS is impossible. The root-plus-parents TDS has size \(m'+1\), proving \(\gamma_t=m'+1\). With \(a'\) short arms and \(b'\) long arms we have \(m'=a'+2b'\) and \(n'=1+2a'+3b'\le2(m'+1)-1\), and root transmission \(3a'+6b'=3m'=f(n',m'+1)\).

In the dense phase, if \(m=0\), the root is universal, so \(\gamma_t=2\) and equality holds after adding only as many leaves as needed for \(n'\ge3\). If \(m=1\), first add one length-two arm. Now \(m'\ge2\); add one new leaf adjacent only to the root. This forces the root into every TDS. At least \(m'\) other vertices are needed to cover the remote targets, and the canonical parents suffice, so \(\gamma_t=m'+1\). The BFS spider has length-one and length-two arms, hence \(n'\ge2m'+1\) and \(T(h)=n'-1+m'=f(n',m'+1)\). At most three new vertices were used. This proves the claimed completion; in all cases the universal numerical lower bound certifies that the specified root is a median.

## 4. Diagnostics and scope

[transmission_stability.py](../sims/transmission_stability.py) independently enumerates total dominating sets and verifies actual BFS branch costs, greedy collision matching, vertex deletions, preserved root distances, the completion and its global minimum transmission. Passed all 1,387 rooted cases from the 201 connected atlas graphs with \(\gamma_t\ge3\) and 1,851 sampled roots of 617 seeded random connected graphs of orders 6--12. These finite checks are not proof premises. No formal Lean verification, independent companion review, or external priority disposition yet. This is additional structural progress on WOWII 310, not an additional original-problem count.
