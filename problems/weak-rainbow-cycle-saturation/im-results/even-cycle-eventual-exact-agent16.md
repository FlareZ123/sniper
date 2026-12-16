# Eventual exact weak rainbow saturation of every even cycle

Agent 16; 2026-11-30. Candidate theorem; independent reviews and literature priority pending.

For the universal, fixed insertion-order definition of Li–Ma–Xie, let \(k\ge5\) be odd and put
\[
T=\max\{2k+1,\lfloor k^2/4\rfloor+3\}.
\]
Then
\[
\boxed{\operatorname{rwsat}(n,C_{k+1})=
n+\left\lceil\frac{n}{2k-1}\right\rceil
=\left\lceil\frac{2kn}{2k-1}\right\rceil}
\]
for every \(n\ge(2k-1)(T+1)\).

This matches the [signed-contraction lower bound](even-cycle-finite-agent16.md), valid for all \(n\ge k+1\). Together with the [exact C4](even-cycle-finite-agent16.md) and [C6](exact-c6-agent16.md) theorems and the [eventual odd-cycle theorem](odd-cycle-eventual-exact-agent16.md), this determines the exact finite saturation number of *every fixed cycle* at all sufficiently large orders, with the triangle formula separate. The even/odd finite additive discrepancy is genuine. The present threshold is sufficient, not claimed optimal.

## 1. Initial graph and notation

All original edges have mutually distinct colors. Added-edge colors are arbitrary, but globally pairwise distinct; they need not avoid the original palette. We construct a fixed order independent of the added colors.

Take two original \(k\)-cycles \(A,B\) sharing only a vertex \(h=h_0\) (a windmill of odd cycles). At \(h\) attach a chain of \(t\ge T\) original \(2k\)-cycles, glued successively at antipodal hubs \(h_0,h_1,\ldots,h_t\). More precisely, for each \(i=1,\ldots,t\), add two internally disjoint original length-\(k\) paths from \(h_{i-1}\) to \(h_i\); all their internal vertices are different across all cycles and from the seed. The graph has
\[
n_0=(2k-1)(t+1),\qquad m_0=2k(t+1).
\]
There are no original edges between the hubs. We shall prove this graph saturates, then handle the other residues by an ear.

An all-added simple path of length \(k\) certifies an unconditional insertion of its missing endpoint edge, because all edges of the resulting cycle are added and their colors are pairwise distinct.

## 2. Build an all-added complete bipartite spine

Add \(h_{i-1}h_i\) for each \(i\). There are two edge-disjoint original length-\(k\) paths between the hubs, with disjoint original color sets, so at least one avoids any target color. This gives an all-added path on the spine \(U=\{h_0,\dots,h_t\}\).

Write \(k=2q+1\). Partition \(U=U_0\sqcup U_1\) according to even and odd hub indices. The following fixed order completes the path to an all-added complete bipartite graph on these parts.

First add \(h_0h_k\) via the length-\(k\) path. This forms an even cycle of length \(k+1\). The next vertex \(w=h_{k+1}\) is adjacent to \(h_k\). Whenever \(w\) has an added edge to a cycle vertex \(a\), add its edge to the vertex two clockwise steps from \(a\), using \(wa\) followed by the long direction along the cycle (length \(k-1\)). Repeated step-two moves visit exactly the parity class of \(h_k\). Thus \(w\) is joined to all odd-indexed cycle vertices.

For any missing opposite-parity chord \(xy\) of this cycle, orient it so \(x\) has even index and \(y\) odd. Let the clockwise distance from \(x\) to \(y\) be \(d\), where \(d\) is odd and \(3\le d\le k-2\). Take the clockwise path of length \(d-2\) from \(x\), then two edges through \(w\) to the end of the clockwise path of length \(k-d\) starting at \(y\), and reverse that latter path. The two cycle subpaths lie in disjoint arcs, ending at odd-indexed vertices, both neighbors of \(w\). This is an all-added simple path of length \(k\), allowing the chord insertion. We obtain the complete bipartite graph on \(h_0,\ldots,h_{k+1}\), with parts of sizes \(q+2,q+1\).

Process later spine vertices one at a time. A next vertex \(z\) has an added edge to its predecessor \(a\). Any missing edge from \(z\) to an opposite-part spine vertex \(b\ne a\) can be added via \(za\) followed by a simple alternating length-\((k-1)=2q\) path from \(a\) to \(b\) within the existing complete bipartite graph. This requires \(q+1\) vertices in their side (including \(a,b\)) and \(q\) in the other, so the existing part sizes suffice. All edges used are added, and all targeted pairs are originally absent.

The resulting \(U_0,U_1\) each contain at least \(k+1\) vertices because \(t\ge2k+1\). The only missing spine pairs are within the parts.

## 3. Odd seed cycles break the added bipartition

Let \(a,a'\) be the two neighbors of \(h\) in original cycle \(A\), and \(b,b'\) its two neighbors in original cycle \(B\). For any \(v\in\{a,a'\}\) and \(z\in\{b,b'\}\), the two original length-\(k\) paths between \(v,z\) use the short (length one) arc to \(h\) in one seed cycle and the long (length \(k-1\)) arc in the other; reverse the choices for the second path. The paths are edge-disjoint, so at least one avoids the target color. Add all four such cross-shell edges. They form an all-added \(K_{2,2}\) on \(a,a',b,b'\).

We claim that every one of these four shell vertices can be joined to every \(u\in U_0\setminus\{h\}\) by an added edge. Fix a shell vertex \(v\) and its opposite shell vertex \(v'\) in the same seed cycle. Write \(e=vu\) for the target.

* If the target color differs from the original color of \(vh\), take original edge \(vh\), followed by an all-added alternating path of length \(k-1\) from \(h\) to \(u\) within the spine. There are two internally vertex-disjoint such paths: each uses \(q\) vertices of \(U_1\) and \(q-1\) internal vertices of \(U_0\), and the side sizes are sufficient. At most one path contains an added edge matching the original color of \(vh\); the other gives a rainbow cycle.
* If the target color equals the original color of \(vh\), use an all-added length-two path from \(v\) to \(v'\) within the shell \(K_{2,2}\), followed by the original edge \(v'h\), then an alternating all-added path of length \(k-3\) from \(h\) to \(u\) within the spine. The original color of \(v'h\) differs from the target color. The two length-two shell paths are edge-disjoint, so at most one contains an added edge matching that original color. Choose the other. The spine tails have length \(k-3\ge2\) even; again two internally vertex-disjoint alternatives exist, at most one of which conflicts with the original color. The shell paths and spine tails have disjoint vertex sets, except for the connecting original edge at \(h\), and all added colors are distinct including the target. Thus there is a simple rainbow cycle of length \(k+1\).

This proves the claim without choosing the insertion order adaptively. Apply it to all four shell vertices and all specified spine targets. In particular \(a,b\) now each have added edges to every \(U_0\setminus\{h\}\), and \(ab\) is added.

For any missing spine pair \(uv\) within \(U_0\), orient so \(v\ne h\). Choose \(u'\in U_0\setminus\{u,v,h\}\) and a simple alternating added path of length \(k-3\) from \(u\) to \(u'\) avoiding \(v\). Such a path exists by the side sizes (it uses \((k-3)/2\) vertices of \(U_1\) and \((k-5)/2\) additional vertices of \(U_0\)). Follow it by \(u'a,ab,bv\), all added. This is a simple length-\(k\) path, so add \(uv\). Complete all of \(U_0\) this way. For a missing pair \(uv\) within \(U_1\), use \(k-1\) distinct internal vertices of \(U_0\): the first and last edges are original-spine-bipartite added edges, and the internal edges are now all added. Thus add \(uv\).

Consequently the entire spine \(U\) is an all-added clique. This is the parity-breaking step: the two odd seed cycles supply shell edges between two vertices with common added neighbors in \(U_0\).

## 4. Absorb the remaining vertices

We use the reservoir lemma of [the odd-cycle proof](odd-cycle-eventual-exact-agent16.md), Section 2; its proof does not depend on the parity of \(k\). For completeness: if two edge-disjoint original prefixes from \(v\) to anchors have lengths \(p_i\in[1,k-2]\), and both anchors have added edges to a clique \(R\) disjoint from the prefixes, then for every \(u\in R\) the target \(vu\) is valid provided \(|R|\ge\lfloor k^2/4\rfloor+2\). Choose a prefix avoiding the target color (original colors distinct), and \(p_i+1\) pairwise internally vertex-disjoint added tails of length \(k-p_i\) through \(R\) to \(u\). They exist because \((p_i+1)(k-p_i-1)\le\lfloor k^2/4\rfloor\). At most \(p_i\) tails conflict with a prefix color, leaving a rainbow path. The prefix and its tail are vertex-disjoint except at the anchor.

Each shell vertex already has added neighbors in \(U_0\setminus\{h\}\), so using one such added edge followed by a simple length-\((k-1)\) path within \(U\), join it by added edges to all remaining spine vertices other than \(h\) (where the edge is original).

For any other vertex \(v\) of a seed cycle, its two original paths to \(h\) have lengths \(d,k-d\) with \(2\le d\le k-2\). The prefixes are edge-disjoint. Apply the reservoir lemma with both anchors \(h\) and \(R=U\setminus\{h\}\) to add all its edges to that reservoir. Thus every seed vertex outside \(U\) has added edges to all of \(U\setminus\{h\}\).

For each long cycle between hubs \(a_0,b_0\), put \(R=U\setminus\{a_0,b_0\}\). Its size is \(t-1\ge\lfloor k^2/4\rfloor+2\). On each half-path from \(a_0\) to \(b_0\), first process the vertices at distances \(d=2,\dots,k-2\) from \(a_0\), with two disjoint original prefixes to the hubs of lengths \(d,k-d\). Then process the two vertices adjacent to the hubs, using their two original incident edges as the two length-one prefixes to the respective hub and an already processed neighbor. All targets in \(R\) are valid by the reservoir lemma. This is exactly the parity-independent absorption step in the odd-cycle theorem.

Every old vertex outside \(U\) now has added edges to all but at most two spine vertices. Finish every still missing old pair by a simple all-added length-\(k\) path through \(k-1\) distinct spine vertices avoiding the at most four forbidden hubs of its endpoints (and the endpoint itself if it lies on the spine). There are enough because \(|U|\ge \lfloor k^2/4\rfloor+4\ge k+3\). All internal spine edges are added. This proves saturation of the initial graph in Section 1, with exact count \(m_0\).

## 5. Residues

For any \(n\ge(2k-1)(T+1)\), write
\[
n=(2k-1)(t+1)+r,\qquad 0\le r\le2k-2,\qquad t\ge T.
\]
If \(r=0\) use the preceding construction. Otherwise attach an original path \(Q\) of length \(r+1\) through \(r\) new internal vertices, between endpoints of a simple original subpath \(P\) of length \(2k-r-1\) in the first long \(2k\)-cycle. The old path and ear form another original \(2k\)-cycle, all of whose original colors are distinct.

First saturate the old graph as above. Exclude the two hubs of that first cycle from the all-added spine clique, leaving a reservoir of size at least \(\lfloor k^2/4\rfloor+2\) to which every vertex of \(P\) has all-added connections. The ear absorption of Section 5 of [the odd-cycle theorem](odd-cycle-eventual-exact-agent16.md) applies verbatim; it depends only on the two original length-\(k\) halves of the new \(2k\)-cycle, not on the parity of \(k\). Explicitly, add all its antipodal edges incident to new vertices. Every new vertex whose antipode is on the old path can be joined to the whole reservoir via its added antipodal edge followed by an added tail of length \(k-1\). If some new vertices remain, their distance to the nearer old endpoint is at most \(k-2\), and they form the two intervals outward from the already absorbed middle. Expand the absorbed interval one vertex at a time using its original edge to an absorbed neighbor and its original path to the nearer old endpoint as the two disjoint prefixes of the reservoir lemma. Finally add all remaining edges involving new vertices via all-added paths through the reservoir.

The count is \(m_0+r+1\) for \(r>0\), exactly
\[
n+\left\lceil\frac{n}{2k-1}\right\rceil.
\]
For \(r=0\) the same formula gives \(m_0\). The signed lower bound from [even-cycle-finite-agent16.md](even-cycle-finite-agent16.md) proves optimality.

## 6. Status

This is a fully analytic upper construction for every odd \(k\ge5\), all sufficiently large orders and every residue, matching the signed lower bound exactly. The exact small even-cycle results for C4 and C6 give much smaller sufficient thresholds for those cases. The finite values below the general threshold remain to be determined for longer even cycles.

Original problem: Li–Ma–Xie arXiv:2401.11525v1, Q4.4; Bo–Lian–Liu arXiv:2609.03823v1 externally disprove Q4.4, but the accessible abstract does not state these exact finite results. Full-text comparison and independent mathematical reviews are still required. No verified solved-problem count increment.
