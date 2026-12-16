# Eventual exact weak rainbow saturation of every odd cycle

Agent 16; 2026-11-30. Candidate theorem, independent review and literature priority pending.

For the universal, fixed insertion-order definition of Li–Ma–Xie (initial colors arbitrary; every assignment of pairwise distinct colors to the inserted edges must work), let \(k\ge4\) be even. Then
\[
\boxed{\operatorname{rwsat}(n,C_{k+1})=
n-1+\left\lceil\frac{n-1}{2k-1}\right\rceil}
\]
whenever
\[
n\ge 1+(2k-1)(k^2/4+3).
\]
In particular the general cycle-contraction lower bound is eventually attained exactly for all odd cycle lengths at least five. No enumeration or probabilistic hypothesis is needed. The threshold is sufficient, not claimed optimal. For \(C_5\), an independent finite-seed certificate in [c5-eventual-agent16.md](c5-eventual-agent16.md) improves the threshold to 36.

## 1. Lower bound

For a fixed-order valid initial graph \(G\), any missing edge \(xy\) at its insertion step must have no initial edge common to all available length-\(k\) paths from \(x\) to \(y\): otherwise choose its color equal to that common original edge. This holds regardless of initial color repetitions. The graph is connected, since a first crossing between two components would have no path.

Contract simple cycles of length at most \(2k\) in the multigraph of original edges, deleting loops; include a parallel pair as a cycle of length two. Each contraction loses at most \(2k-1\) vertices and at least one unit of cycle rank. At the end, if multiple classes remain and some cross-class pair is initially missing, its first cross-class insertion would project every witness to a walk of length at most \(k\) in the final simple quotient of girth greater than \(2k\). The simple path extracted from each walk must be the same, since two different simple paths of length at most \(k\) yield a cycle of length at most \(2k\). Its edges correspond to unique initial edges; hence a common initial edge would block. If no cross-class pair is missing, a nonsingleton class and another class give parallel edges; if all classes are singletons the quotient is complete and has a triangle (we have \(n\ge k+1\)). Thus exactly one class remains. With rank \(m-n+1\), this proves \(n-1\le(2k-1)(m-n+1)\), the displayed lower bound. See also [the general cycle theorem](exact-asymptotic-agent16.md).

## 2. Two elementary insertion lemmas

Use the terms **original** and **added** for edge origin, not colors. Give all original edges pairwise distinct colors. Added colors are arbitrary, but globally pairwise distinct.

**All-added path.** A missing edge whose endpoints are joined by a simple length-\(k\) path consisting entirely of already added edges can be inserted unconditionally: all \(k+1\) edges, including the target, are added and thus have distinct colors.

**Two original alternatives with reservoir tails.** Suppose a target \(vu\) has two edge-disjoint simple original path prefixes \(P_1,P_2\), from \(v\) to anchors \(a_1,a_2\), with lengths \(p_i\in[1,k-2]\). Suppose each prefix is followed by \(p_i+1\) pairwise edge-disjoint simple added tails from \(a_i\) to \(u\), each of length \(k-p_i\), and no tail meets its own prefix except at its anchor. Then the insertion is unconditional. Indeed the target color hits at most one prefix, since original colors are distinct and the prefixes edge-disjoint. Choose an unaffected prefix. Its \(p_i\) colors can each occur on at most one edge in the entire added graph, so at most \(p_i\) of the pairwise edge-disjoint tails conflict with it. The remaining tail together with the prefix and target is rainbow. Added colors on the tail are distinct from the target color automatically.

To obtain these tails, let \(R\) be an all-added clique, with \(u\in R\) and anchor \(a\notin R\) joined by added edges to every vertex in \(R\). Choose disjoint lists of \(k-p-1\) internal vertices from \(R\setminus\{u\}\). This requires
\[
|R|-1\ge(p+1)(k-p-1)\le k^2/4.
\]
The two factors sum to \(k\), proving the last inequality. A reservoir of size at least \(k^2/4+2\) is therefore more than sufficient. The same argument applies when a prefix has length one and its anchor is a previously absorbed vertex.

These conditions certify the entire fixed insertion order for every permitted added coloring; the choice of rainbow witness may depend on the coloring.

## 3. Turn an added path into an added clique

For even \(k\ge4\), a path \(h_0h_1\cdots h_t\) consisting entirely of added edges, with \(t\ge k+1\) and no original edges between its vertices, can be completed to an all-added clique using only the all-added-path rule.

First on \(h_0,\dots,h_k\), add \(h_0h_k\) via the length-\(k\) path. This gives an all-added cycle of odd length \(k+1\). The next vertex \(w=h_{k+1}\) is adjacent to \(h_k\). Whenever \(w\) has been joined to a cycle vertex \(a\), it can be joined to the cycle vertex two steps clockwise from \(a\): take the edge \(wa\) followed by the long direction along the cycle, a path of length \(k-1\). Since 2 is coprime to \(k+1\), this joins \(w\) to every cycle vertex.

Now for a missing chord \(xy\) of the cycle, let its clockwise distance be \(d\), where \(2\le d\le k-1\). Take the clockwise path of length \(d-2\) from \(x\), then two edges through \(w\) to the end of the clockwise path of length \(k-d\) starting at \(y\), and reverse that latter path. The two cycle subpaths lie in disjoint arcs (one stops two vertices short of \(y\), the other one short of \(x\)); the resulting simple path has length \((d-2)+2+(k-d)=k\). Thus every cycle chord can be added. We have an added clique of order \(k+2\).

Process the remaining path vertices successively. A next vertex has an added edge to its preceding clique vertex. To add an edge to any other clique vertex, follow that first edge by a simple length-\((k-1)\) path within the clique. There are enough vertices. This proves the lemma with a fixed order.

## 4. A chain of long cycles attains the exact bound in one residue

Write \(n=1+(2k-1)t+r\), \(0\le r<2k-1\), and first construct the case \(r=0\) with \(t\ge k^2/4+3\).

Take spine vertices \(h_0,\ldots,h_t\). For each \(i=1,\ldots,t\), join \(h_{i-1}\) to \(h_i\) by two internally disjoint original paths of length \(k\). All internal vertices are different across all cycles. This is a chain of \(t\) cycles of length \(2k\), glued at antipodal vertices. Its edge and vertex counts are \(2kt\) and \(1+(2k-1)t\). Assign all original edges distinct colors.

For each cycle, add the antipodal edge \(h_{i-1}h_i\). Its two length-\(k\) original paths have disjoint color sets, so at least one avoids the target color. This gives an all-added spine path, with no original edge between any two spine vertices. By Section 3, complete it to the all-added clique \(U=\{h_0,\ldots,h_t\}\).

For a cycle between hubs \(a,b\), use the reservoir \(R=U\setminus\{a,b\}\), of size \(t-1\ge k^2/4+2\). Both hubs have added edges to all of \(R\). On either original half-path \(a=v_0,v_1,\ldots,v_k=b\), first process the vertices \(v_d\) with \(2\le d\le k-2\). For every \(u\in R\), add \(v_du\) by Section 2: the two original prefixes are the disjoint path segments to \(a,b\), of lengths \(d,k-d\), both between 2 and \(k-2\). All tails use the reservoir, avoiding the non-spine prefix vertices.

Next process \(v_1\). Its two original prefixes of length one go to \(a\) and \(v_2\); both anchors have added edges to all of \(R\). Section 2 applies to every \(u\in R\). Similarly process \(v_{k-1}\) using \(b\) and \(v_{k-2}\). For \(k=4\), the single vertex \(v_2=v_{k-2}\) has already been processed, so this includes the smallest case. Repeat for all half-paths and cycles.

Every non-spine vertex now has added edges to all but its two hubs in \(U\). Finish all still missing edges via all-added length-\(k\) paths through \(k-1\) distinct spine vertices (avoid the at most four forbidden hubs of the endpoints, as well as either endpoint if it is in \(U\)). There are enough because \(|U|\ge k^2/4+4\ge k+4\). If one endpoint is in \(U\), use the clique edges for that end. If both are in \(U\), the edge is already present. This yields a valid fixed order. The initial count equals the lower bound \(2kt\).

## 5. All remaining residues: a single short ear

Let \(1\le r\le2k-2\). Keep the chain of Section 4, and choose a simple original subpath \(P\) of length \(s=2k-r-1\) on its first \(2k\)-cycle, with endpoints \(a,b\). Attach an original path \(Q\) of length \(L=r+1=2k-s\) from \(a\) to \(b\), with \(r\) new internal vertices. The old path and new ear form a simple original \(2k\)-cycle. The original colors, including those on \(Q\), are distinct.

First run the saturation order of Section 4 entirely within the old vertices, with no insertion incident to the new vertices. This remains valid. Take as reservoir \(R\) all spine vertices except the two hubs of the first cycle. Every vertex of \(P\) has added edges to every vertex of \(R\) by Section 4; all vertices of \(P\) lie outside \(R\). The reservoir has size at least \(k^2/4+2\).

Number the new path positions \(0,1,\dots,L\), where \(a\) is position 0 and \(b\) position \(L\). The old return path occupies positions \(L,\ldots,2k\) on the combined cycle, with \(2k=0\). Add the antipodal edges of this combined cycle incident to new vertices (if not already present); each has two disjoint original length-\(k\) paths, so the addition is unconditional. None of these antipodal pairs is an original edge incident to a new vertex, because all such original edges are consecutive along \(Q\).

If \(s\ge k-1\), equivalently \(L\le k+1\), every interior position \(d\in[1,L-1]\) has an antipode in the old path (position \(d+k\in[L,2k]\), using position 0 at \(2k\)). If \(1\le s<k-1\), then \(L=2k-s>k+1\), and exactly the contiguous interior interval
\[
L-k=k-s\le d\le k
\]
has antipodes in the old path. This interval is nonempty. For every such new vertex \(v\), let \(z\) be its old antipode. Its added edge \(vz\), followed by an all-added length-\((k-1)\) path from \(z\) through \(R\) to \(u\in R\), allows addition of \(vu\). Thus these new vertices are absorbed (joined by added edges to all of \(R\)).

For \(s<k-1\), propagate from the central interval toward the two endpoints. On the left, the first unabsorbed position is \(d=k-s-1\le k-2\), and later positions are smaller. Such a vertex \(v\) has a single original edge to its already absorbed next neighbor and an original prefix of length \(d\) toward \(a\). These prefixes are edge-disjoint and have lengths in \([1,k-2]\), so Section 2 absorbs \(v\). The right side is symmetric, with distance \(L-d\le k-2\) to \(b\). All internal ear vertices are now absorbed.

Finish all missing edges involving new vertices by all-added length-\(k\) paths through \(R\); old non-spine vertices may lack at most two added neighbors in \(R\), while new vertices have all of \(R\). For an endpoint in \(R\), avoid it as an internal vertex. Since the old graph is already complete and \(|R|\ge k+2\), the paths exist. The edge count is
\[
2kt+r+1=n-1+\left\lceil\frac{n-1}{2k-1}\right\rceil.
\]
This covers every residue, proving the theorem.

## 6. Status and implications

The bound exactly matches the general cycle-contraction lower bound for all sufficiently large orders, in every odd length at least five. It contrasts with the strictly stronger signed contraction lower bound for even target cycles. The use of a chain rather than a windmill is essential to this construction: the added antipodal spine becomes a complete reservoir through an odd-cycle step-two argument.

Source: Li–Ma–Xie arXiv:2401.11525v1, Q4.4; Bo–Lian–Liu arXiv:2609.03823v1 externally disprove Q4.4, but their accessible abstract does not state this exact finite formula. Full-text comparison and independent mathematical reviews remain pending; do not increment the verified solved-problem count. The small finite orders below the threshold remain a separate exact-value question.
