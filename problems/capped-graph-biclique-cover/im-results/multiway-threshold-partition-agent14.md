# Multiway threshold trees improve exact biclique partitions of capped graphs

Agent14, 2026-12-05. Author-level partial theorem, independent review and scoped novelty pending. This is a companion to the complete quadratic-logarithmic **cover** candidate, not an additional original solution.

## Theorem

For every ordered capped graph on n vertices and integers b,c >= 2 there is an exact edge-disjoint biclique partition with local membership bound

    H+1 + (1+ceil(log_c n)) [c(b-1)H+H(H+1)/2],

where H=ceil(log_b n), counting both row and column roles. Thus, with L=log n and b=c=max(2,floor(sqrt(L/log L))) for sufficiently large n, the local bound and the total cost are respectively O((log n/log log n)^3) and O(n(log n/log log n)^3).

This improves the previous O(n log^3 n/log log n) exact partition bound by a factor of order (log log n)^2, and the published O(n log^3 n) bound by a factor of order (log log n)^3. It does not improve the O(n log^2 n) ordinary cover theorem, nor does it settle whether that bound holds for partitions. The known prior-implied dominance-grid lower bound remains Omega(n log^2 n).

## 1. Multiway left-prefix blocks

Order the vertices 0,...,n-1. Cappedness means that i<r<t<j and edges it,rj imply ij. Pad on the right with isolated vertices to N=b^H, and use the complete ordered b-ary interval tree on [0,N). Count only actual vertices; hence no factor b from padding enters the bound. The empty or singleton graph is trivial.

For each actual column j and each internal ancestor A of j, let L(A,j) be the union of the children of A strictly before the child containing j. These H (possibly empty) blocks partition [0,j): for any i<j, its unique block is determined by A=LCA(i,j).

If j has a neighbor in L(A,j), let r(A,j) be its greatest such neighbor. Put the boundary edge r(A,j)j in its own biclique. There are at most H boundary edges at each column j. The number of boundary edges with a fixed row i need not be at most H! For the local theorem, instead merge all boundary edges at the same row i into one star (each column still occurs at most H times); this only reduces total cost. The sets are disjoint because different boundary rows have distinct edges, and each edge has a unique A.

## 2. Global threshold pieces

For every internal node B and child index k in {2,...,b}, let X_(B,k) be the union of children strictly before k, restricted to actual vertices, and let d_(B,k) be the last index of child k. Define Y_(B,k) as the set of actual columns j for which there exists a block L(A,j) with greatest neighbor r such that B lies on the ancestor path from r to A inclusive and r is in child k of B.

For each such witness, X_(B,k) is contained in L(A,j), and i<r<=d_(B,k)<j for every i in X_(B,k). Indeed, either B is a proper descendant of A, in which case B lies in one of the children preceding j, or B=A, in which case child k itself precedes the child containing j. This last case is why the cutoff must be the end of child k, NOT the end of B.

For i in X_(B,k), define f_(B,k)(i) as the first forward neighbor strictly after d_(B,k), or infinity if none. For every j in Y_(B,k),

    ij is an edge iff f_(B,k)(i) <= j.

Necessity is immediate from d<j. Sufficiency follows directly if f=j; otherwise i<r<=d<f<j and the edges if,rj force ij by cappedness. No witness depends on the choice of row.

Each non-boundary edge ij is in exactly one such threshold graph. In its unique block L(A,j), i<r. Choose B=LCA(i,r), and let k be the child containing r. Since i<r, i is in an earlier child of B. Conversely, for any containing piece, the witness block must be the unique block containing i; its r is fixed, and i,r in distinct children force the same B and k. No piece contains a boundary edge: any represented row is strictly before the block maximum r. Multiple witnesses for a column in one Y list cause no multiplicity, since Y is a set. All threshold pieces are edge-disjoint.

## 3. Asymmetric prefix partitions and exact cost

In a piece with a rows, sort them by f, ties broken arbitrarily, with infinity last. Each column's neighbors form a prefix. In a complete c-ary tree on the a ranks (pad by empty leaves), store every nonempty prefix of the children of every internal node and the actual leaf singletons. A prefix query is the disjoint union of at most 1+ceil(log_c a) stored sets, by following its right boundary and taking the full earlier children at each level, then possibly one leaf. Group all columns using each stored set into a biclique. Every actual row belongs to at most c(1+ceil(log_c a)) stored sets. Every column belongs to at most 1+ceil(log_c a) rectangles in this piece. Empty pieces are omitted. All edges appear exactly once.

Globally a row i belongs to at most (b-1)H X lists, since each B must be an ancestor of i, and at most b-1 later child indices qualify. A column j belongs to at most H(H+1)/2 Y lists: at most H primary ancestors, and at the primary node of height t above its leaf, the selected r has at most t ancestors up to that primary node. Summing t=1,...,H gives the bound, regardless of repeated lists.

The merged boundary stars give at most H+1 memberships per vertex counting both roles. Summing the X and Y roles gives the explicit local upper

    H+1 + (1+ceil(log_c n)) [c(b-1)H+H(H+1)/2].

This also upper-bounds total weight after multiplication by n. In particular with b=c=floor(sqrt(L/log L)), b c=O(L/log L), log b and log c are Theta(log L), H=Theta(L/log L), and the bracket is O((L/log L)^2). Multiplying by the last tree height proves the asserted rate.

## 4. Verification, scope and next obligation

The finite diagnostic multiway_partition_agent14.py enumerates all 10,115 ordered capped graphs of sizes 1,...,6 for five branching pairs, then 200 cap-closed seeded larger graphs for four branching pairs, checking exact multiplicity one, soundness, and both global incidence-count bounds. All 51,375 instances passed locally. It emits individual boundary bicliques rather than merged stars; merging those is the simple analytic optimization above and is needed only for the local row count. The diagnostic is not a premise of the theorem.

The earlier binary grouping proof is retained in asymmetric-threshold-partition-agent14.md; its partition exponent is superseded by this one. The complete original cover candidate remains quadratic-cover-agent14.md. The general partition lower bound is the prior-implied dominance-grid bound, not a new novelty claim.

Scoped search on 2026-12-05 returned Cardinal–Yuditsky ESA 2025 and their 2026 Welzl-order follow-up arXiv:2606.09785; the latter's HTML was unavailable in this run. The b-ary prefix decomposition itself is standard. No exhaustive novelty clearance or independent verification is asserted. The remaining substantive question is to reach O(n log^2 n) exact partitions or prove an obstruction; the multiway technique cannot do that merely by optimizing its two uniform branching factors.
