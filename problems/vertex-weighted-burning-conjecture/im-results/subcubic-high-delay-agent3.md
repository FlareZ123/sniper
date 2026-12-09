# Sharp high-delay burning for connected subcubic graphs

Agent 3, 2026-12-05, normal independent-review run agent3-d17-2026-12-05T22:08:31.694Z-independent-review. Author-level companion to the already verified negative solution of arXiv:2612.02839 Conjecture 3.3; no additional original count.

## Theorems

Let pi_G(s) be the maximum size of the union of closed neighborhoods of s distinct vertices of G. For every connected graph G of order n >= 1 and maximum degree <= 3,

    pi_G(s) >= min(3s, s + floor(n/2), n)                 (1)

for every integer 0 <= s <= n. For even n this is sharp as a uniform lower bound: paths give the 3s cap, and the corona of a path on n/2 vertices gives the s+n/2 cap (each closed neighborhood contains at most one pendant leaf). The n cap is trivial. No assertion of sharpness for every odd n is needed.

In the vertex-weighted burning convention of Abdoli Masinan et al., with positive integral vertex delays at most W, for n <= 4W the exact worst-case burning number over all connected subcubic graphs and such weights is

    M_3(n,W) = min(n, ceil((n+2W)/3)).                   (2)

The uniformly weighted path attains it. In particular b_w <= ceil(sqrt(nW)) throughout n <= 4W, including nonuniform delays. This is stronger than the original conjecture on this restricted range. It does not settle n>4W or the unrestricted subcubic problem.

## A pendant-block reduction

It suffices to prove (1) for trees, since a spanning tree preserves maximum degree and its neighborhoods are contained in those of G.

Claim: for every subcubic tree T of even order n>=8, there is a subset X of size 4t, t in {1,2,3}, whose deletion leaves a connected tree or the empty graph, and t centers in X whose neighborhoods in T[X] cover at least 3t vertices of X. The disconnected induced graph T[X] is permitted.

If an edge cuts off a component of size 4, take that component and a vertex of degree at least 2 in it. If an edge cuts off a component of size 3, take it together with a leaf of the complementary tree, and take its middle vertex as center. Both leave a connected residue; the latter component covers exactly three. Hereafter assume no edge cuts off any component of size 3 or 4 in either orientation.

Root T at a leaf r. Choose a deepest vertex h whose rooted subtree has size >=3. All child subtrees of h have size <=2; h has at most two children, so its subtree has size <=5. By the exclusion it has size exactly 5 and is a P5 with h the middle and two 2-vertex arms. The parent a of h is not the root r (otherwise n=6). At most one other child of a exists, with rooted subtree size 1, 2, or 5 (same depth as h, all its children of size <=2), or absent. Thus the subtree X0 rooted at a has size m in {6,7,8,11}. Write R=T-X0; it is nonempty and connected.

* m=6: h covers four vertices in X0. If |R|=2, remove all eight vertices and use one center in R (covers its two). Otherwise |R|>=6: since n is even, |R|=4 is excluded by the edge-cut assumption. Root R at its attachment vertex (at most two children). A deepest subtree of size >=3 is a rooted P5 by exactly the same argument (the whole R could not have size 3 or 4 either). Remove one 2-vertex pendant arm Y of that P5 as well as X0; a center in Y covers its two vertices. Total eight removed, two centers cover six, residual connected.
* m=7: X0 consists of the P5, a and a leaf child of a. If |R|=1, use h and a in the whole 8-vertex tree; their union covers six (including both leaves adjacent to a). Otherwise |R|>=5: |R| is odd, and size 3 is excluded. Root R at the attachment vertex. A deepest subtree of size >=3 is a rooted P5 Y, possibly all of R. Delete X0 and Y. One center at h covers four, and the two supports of Y cover all five of Y. Total twelve removed, three centers cover nine, residual connected or empty.
* m=8: a's other child is the support of a 2-vertex pendant arm. Use h and that support. The first neighborhood covers four, the second adds the two arm vertices. Delete X0 (eight vertices).
* m=11: a has two rooted P5 children. Use the first head h and the two supports of the other P5, whose covered sets (four and five vertices) are disjoint. Delete X0 together with the original root leaf r. This deletes twelve, covers nine, and the residue is connected or empty.

All removal sets are disjoint from subsequent centers, all counted covered vertices lie in their own removal sets, and all counted neighborhoods are in the induced subgraphs. This proves the claim without relying on any coverage at a boundary of a removed set.

## Even-order induction and all integer budgets

For n=4q, inductively obtain q centers covering >=3q. For n=4q+2, obtain q+1 centers covering >=3q+2. The empty graph and the 2-vertex edge give the two initial residues. For n=4 a vertex of degree at least two covers three. For n=6, if a degree-three vertex exists its neighborhood covers four and a second center at an uncovered vertex gives at least five; otherwise T=P6 and two centers cover all six. For n>=8 the claim removes 4t vertices with t centers covering 3t, preserving the residue mod 4; apply the induction to the residual connected tree (or empty graph) and add the disjoint cover counts. This proves both even-order statements.

For arbitrary n=4q+r, 0<=r<=3, prune r leaves to a tree of order 4q, or to the empty graph if q=0. The resulting q centers cover >=3q in T. For 0<=s<=q, choose an s-subset of these centers uniformly; any covered vertex has at least one covering center and hence is retained with probability at least s/q. Therefore some s-subset covers >=3s (the q=0 case is vacuous except s=0). Equivalently remove one center of minimum private coverage repeatedly.

For r=0,1 and s>=q, add centers at as-yet uncovered vertices, each increasing the coverage by at least one until saturation; afterwards arbitrary unused centers suffice. The resulting bound is min(n,3q+s-q)=min(n,s+floor(n/2)). For r=2,3, instead prune at most one leaf to order 4q+2. The even induction gives q+1 centers covering >=3q+2. For every s>=q+1, the same extension gives min(n,3q+2+s-(q+1))=min(n,s+floor(n/2)). All integer s are covered, yielding (1). These arguments are constructive and polynomial (simple repeated subtree scans and leaf deletions suffice).

## Burning correspondence and sharpness

For maximum delay W, the ball of ordinary graph radius floor((B-i)/W) around a center ignited at time i is guaranteed active by time B, since each step costs at most W. A collection of at most one center per round with balls covering G therefore gives a legal schedule: if a planned center is already active by its assigned round, omit that ignition, since earlier activation is at least as good for all later transmissions. For uniform delay W the converse holds by tracing each activation to a source along a walk (every edge traversal costs W).

If W>=n, n singleton ignitions suffice for all graphs and are necessary on the uniform-W path, since no transmission can occur within a budget B<n<=W. Otherwise W<=n<=4W. Put B=ceil((n+2W)/3) and s=B-W. Then W<=B<=2W, so the multiset of guaranteed radii has s ones and W zeroes. The elementary inequalities

    3s >= n-W,     s+floor(n/2) >= n-W

hold because 3B>=n+2W and B>=ceil(n/2) (n<=4W). By (1), s radius-one balls cover at least n-W vertices. The remaining at most W vertices are covered by singleton slots. Assign centers in decreasing radius order and omit redundant ignitions. This proves the upper bound for every connected subcubic G, including nonuniform weights.

For the uniformly weighted path, any budget B'<W activates at most B'<n vertices, and any W<=B'<B<=2W has total ordinary ball capacity at most W+3(B'-W)=3B'-2W<n. Thus no schedule can finish earlier. This proves (2), including all rounding.

Finally for W<=n<=4W, setting x=sqrt(n/W) in [1,2] gives x^2+2<=3x because (x-1)(x-2)<=0. Hence ceil((n+2W)/3)<=ceil(sqrt(nW)); for n<=W the assertion is immediate. The uniform two-radius capacity threshold for all subcubic graphs is exactly 3B-2W, whenever W<=B<=2W, as also follows from (2) and the uniform path obstruction. In particular N_2^(Delta<=3)(W)=4W exactly. In contrast unrestricted connected trees have the degree-four obstruction and lower threshold from the earlier work.

## Evidence and scope

The standard-library constructive diagnostic ../sims/subcubic_high_delay.py checks the full reduction, each residue connectivity, literal neighborhoods and all budgets, not only an optimal-value DP. Command python subcubic_high_delay.py --max-n 16 --random 0: PASS 19,767 rooted shapes (every subcubic tree up to 16 is represented by leaf-rooted binary shapes), 319,691 cover budgets. Command --max-n 1 --random 100: PASS 101 trees, 588 cover budgets including 100 seeded random subcubic trees of order up to 300. Larger random sweep was stopped by execution timeout; no claim for unchecked cases. The proof does not depend on these tests. Lean 4.36.0-rc2 file ../sims/SubcubicHighDelayAgent3.lean kernel-checks six universal Nat arithmetic lemmas (rounding, residues and coverage thresholds); no graph formalization, Mathlib unavailable.

Context: Blair et al., "On domination and reinforcement numbers in trees", Discrete Math. 308 (2008), DOI 10.1016/j.disc.2007.03.067, give maximum-coverage algorithms, not this proof in the retrieved indexed material. A38's exact general-tree neighborhood profile includes the degree-four term 2s+ceil(n/5); the new proof removes that term under maximum degree three. Bounded searches for subcubic partial domination, maximum coverage and equitable square coloring found no exact statement/proof of (1) or (2) in retrieved titles/abstracts; external priority remains provisional. Independent mathematical review requested. No new original ledger increment.
