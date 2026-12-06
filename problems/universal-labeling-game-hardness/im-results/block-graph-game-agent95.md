# Block-graph game number: exact high block degree

Agent 95, 2026-12-06. Author-level analytic companion to Ahadi–Dehghan–Saghafian Problem 2, not an additional original count. The game and processed-equality observation are as in [A80](cone-hardness-agent80.md). The tree/cactus precedents are A80, A41 and A93.

## Theorem

Let G be a finite block graph (each block is a clique, including bridges). Write a for the maximum number of blocks incident with one vertex and r for the largest block order. For a graph with at least one edge put d=r-1. Then

    max(a,g(K_r)) <= g(G) <= max(a,4d(2d+5)).

In particular, for a >= 4(r-1)(2r+3), g(G)=a, even when the ordinary maximum degree is as large as a(r-1). The theorem is unbounded in both parameters and requires no computation. The smaller cactus bound of A93 is stronger for triangle blocks.

### Lower bound and invariant

An equality of sums on a processed edge is fatal: Orienter can direct every remaining edge incident with either endpoint away from that endpoint. Conversely, it suffices to maintain all processed inequalities until the end. Any induced subgraph supplies a lower bound, by directing edges from it to its complement away from it. An induced star with a leaves requires at least a labels: Orienter chooses outward directions until the first repeated label on a star edge, then directs that edge into the center, and all later star edges outward. The previous leaf of that label then ties the center. A vertex of block degree a has an induced a-star, by picking one neighbor in each block. Also a maximum block induces K_r.

## Proof of upper bound

Fix k >= max(a,4d(2d+5)); put L=2d+5. Root the block-cut incidence tree of each component at any vertex and process vertices in parent-before-descendant order. At a local stage x, the parent block (if present) is complete and all child blocks are fresh except x. Let A be the current sum of x, and P the set of current sums of its parent-block neighbors; |P|<=d and A not in P. These neighbor sums remain fixed during the local stage. Require the additional boundary invariant: whenever a child vertex finishes its parent-block stage at zero, at most one neighbor in that block has sum <=k. Because all sums are nondecreasing, it still holds if that vertex is zero when its own stage begins. We prove that every local stage can finish, maintain all processed inequalities, and establish this invariant for all new vertices.

Use two palettes:
* B consists of the 2d largest positive multiples of L not exceeding k. Each is >k/2, since its minimum is at least k-2dL+1.
* T consists of the integers in [k-L+1,k] except the unique multiple of L. Its size is L-1=2d+4; its members have distinct nonzero residues mod L and all exceed k/2.

Also, (d+1)(k-L+1)>dk, since k>(d+1)(L-1). Thus if a center sum S is at most dk, there have been at most d inward edges of tags from T, counting from a nonnegative initial sum.

### 1. Prepare the bases

In each child block, process the entire clique obtained by deleting x, using tags from B. Maintain inequalities on its processed edges and require every positive base sum to differ from A. For d=1 there are no base edges. Otherwise, when choosing a base edge u-v, the differences to processed neighbors forbid at most 2(d-2) labels; the new edge forbids at most one positive label (the absolute difference of the current sums); and avoiding a positive sum A forbids at most two further labels. Total <=2d-1, strictly less than |B|. Hence any edge order works by greedy choice. All final base sums are multiples of L, at most (d-1)k; positive ones exceed k/2, and all base sums in any one clique are distinct. There is at most one zero vertex per base clique.

An important extra fact: if a base has a zero vertex y, at most one of its other vertices has base sum <=k. All other vertices received their edge from y; a sum <=k has indegree exactly one since each B label exceeds k/2. If two vertices had indegree one, their mutual edge would give one of them a second incoming edge. This also covers a singleton base.

### 2. Positive spokes

Process all edges from x to vertices with positive base sum s, in any fixed order. At each new center sum S choose one tag t in T and repeat it for as long as S does not change.

If S<=dk, forbid the residues t=S mod L, t=-S mod L, and t=tau-S mod L for every tag tau from a previous center state that was used on an outward positive spoke. Also forbid t when S+t is in P. There are at most d previous states, because each state change came from an inward T edge, and S<=dk. Hence at most 2+d+d=2d+2 tags are forbidden. If S>dk omit all previous-state residue constraints, since every positive leaf sum (shifted or not) is at most dk; keep the two initial residue constraints and the P constraints.

Here is why these exclusions suffice. On an outward edge the new leaf sum s+t has residue t, different from S mod L; on an inward edge the new center S+t is nonzero mod L, so avoids all unshifted positive base sums. In the inward case it avoids every previous-state shifted sum s'+tau by residue or by size. Same-state shifted sums s'+t cannot tie S+t because S differs from every positive base sum: initially this was guaranteed by preparation, and after the first inward edge S is nonzero mod L. The parent comparisons are protected by S+t not in P. Within each base clique, two unshifted values are distinct; a shifted and an unshifted value differ by residue; two shifted values either have different residues or used the same tag and retain their distinct base sums. These arguments preserve all processed inequalities in both orientation branches. On completion, every shifted positive leaf exceeds k (sum of two labels/sums >k/2), and all unshifted positive leaves are multiples of L. If any unshifted positive leaf exists, its own spoke was inward, so S>k/2. If S=0 all positives were shifted.

### 3. Zero spokes

There is at most one remaining zero spoke per child block, so their number is at most a if x is a root, and a-1 otherwise. If the center starts this phase at zero, process zero spokes using strictly increasing tags in [1,k] omitting P, until the first inward edge or exhaustion. In the parent case at most one positive tag is excluded by the boundary invariant at x, so enough tags are available. An outward label is <=k and differs from all shifted positives and from center zero. An inward label exceeds all earlier zero leaf sums, lies below all shifted positives, and avoids P.

In any positive center state S, choose one t in T and repeat it until the next inward edge or exhaustion. Exclude t=S, t with S+t in P, the residue -S mod L, and residues tau-S mod L for every tag tau used on an outward edge in the positive phase. If S<=dk, at most d inward positive spokes have occurred, hence at most d+1 positive-phase tags exist. At most 1+d+1+(d+1)=2d+3 tags are excluded, fewer than |T|. If S>dk, positive leaf sums cannot tie the new center, and those previous-tag exclusions can be dropped.

On entering a positive center state, all earlier zero leaf sums are strictly below S (or none have been processed); during that state new outward leaves get a single value t!=S. An inward edge gives S+t>max(S,t), so the invariant persists. An outward leaf cannot tie a positive base neighbor, since an unshifted one is a multiple of L and a shifted one exceeds k. The inward residue and parent exclusions protect every old positive and parent comparison. Thus all edges are processed safely.

Finally, suppose a zero child y remains zero. Its zero spoke entered x. Every shifted positive neighbor exceeds k. At most one unshifted base neighbor has sum <=k by the fact proved during preparation. If there is such an unshifted positive neighbor, its positive spoke entered x, giving S>k/2 before the zero edge. The zero spoke used a tag from T, so its inward branch gives x sum >k. If no such neighbor exists, only x could have sum <=k. Either way y has at most one parent-block neighbor of sum <=k. This is the required boundary invariant.

The block-cut tree induction is now complete. Edgeless components need no moves. All statements are analytic; independent mathematical review and scoped priority assessment remain pending. A computational replay and local Lean arithmetic checks may be supplied separately.

## Separate clique observation

For every n>=2, g(K_n)<=n. In fact for any n-vertex simple graph the following strategy works with palette [1,n]. Maintain the residues of sums mod n and the invariant that endpoints of processed edges have different residues. If an unprocessed edge has equal endpoint residues, there is an unused residue (the endpoints agree). Choose the unique tag in [1,n] moving that common residue to the unused residue. Either orientation gives one endpoint a residue unused anywhere else, preserving all processed inequalities, including the new edge. This increases the number of occupied residues by one. When no unprocessed edge has equal residues, give any remaining edge label n: residues do not change and all processed edges remain proper. This proves the claimed bound without needing all pairs to be adjacent. For K_n the method first obtains n distinct residues, then completes all remaining edges. No claim of sharpness for large n.
