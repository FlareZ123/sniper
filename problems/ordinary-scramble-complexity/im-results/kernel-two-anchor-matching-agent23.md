# Two-anchor matching kernels and ordinary scramble FPT on cheap-interval thetas

Agent 23, 2026-12-03, issue #154. Candidate partial theorem; independent mathematical review and scoped external priority pending. The theorem generalizes the [partial-grid matching theta compression](partial-grid-matching-theta-agent23.md) to multiple kernel cut types. In particular it removes the pairwise-small-interior-bag hypothesis from the ordinary theta corollary.

## Theorems

Let G have a supplied partition into nonempty cliques, each unsplittable by any edge cut of capacity <k. The quotient is a subdivision of a finite loopless multigraph K (parallel edges allowed), with b kernel bags, m kernel paths, pairwise disjoint interior bags, and no other interbag edges. Each interbag link on a path is a matching of positive width w<k, counted in unit edges. Consecutive links may have arbitrarily overlapping ports. The terminal ports of distinct paths may also overlap. A and B are distinct kernel bags and R is a given subset of A union B. We seek a scramble of order at least k in which every egg meets R.

For F subset E(K) with A and B in distinct components of K[F], a **hub coloring** is a binary coloring rho of the kernel nodes, constant on components of K[F], with A colored 1 and B colored 0. Call a path split if its endpoints have different colors. Require that some hub coloring for each such F satisfies at least one of:

* Full hub: the sum of maximum link widths over its split paths is <k.
* Charged hub: at every kernel bag, the port sets of its distinct split paths are pairwise disjoint. No restriction on overlapping ports of nonsplit paths.

This promise is checkable by enumerating the at most 2^m choices of F and 2^b colorings. In particular globally disjoint ports at kernel bags imply the promise, even with arbitrary interior overlaps and partial cut grids.

**Theorem A.** Under the hub promise, rooted P_R(k,k) is uniformly FPT in k+b+m, with arbitrary path lengths and bag sizes.

**Theorem B (ordinary theta consequence).** Suppose the canonical k-edge classes induce cliques and their quotient is a theta with original endpoints X,Y, all its links are unit matchings, and ports of distinct branches are disjoint at X,Y. The sum of the two largest widths at distinct link positions on each branch of length >=2 is <k. (Branches of one link have no condition.) Then ordinary scramble decision is uniformly FPT in k, with arbitrary interior overlap and no assumption on interior bag orders.

This is a promise-class result for the original ordinary scramble problem. Neither the general Q6.4 nor unrestricted ordinary decision for arbitrary kernels is claimed.

## 1. Sufficient cuts and exact implication system

If |R|<k reject. If one root bag contains >=k vertices of R, accept using those singleton eggs. Otherwise each root subset has <k vertices. A cheap cut is a cut of capacity <k. It cannot split a bag. In any scramble of order >=k, no cheap cut separates two whole eggs, and some whole egg lies on one side of each cheap cut: otherwise choosing one endpoint from each cut edge hits every connected egg. Thus precisely one side contains a whole egg, and every egg meets that side.

Every cheap cut separating two R-rooted eggs has a simplified representative of no greater capacity. The eggs meet opposite A,B and avoid the other root bag. Orient the cut so A is on side 1, B on side 0. Keep the induced coloring of every kernel bag. If both endpoints of a kernel path have the same color, the opposite-side egg cannot meet an interior bag on it: to get there from its root it would have to meet an endpoint. Recolor the whole path that common color. If the endpoints have different colors, each egg can only occupy a prefix or suffix from its own endpoint, respectively, and their occupied intervals are disjoint. A transition of the original cut between the occupied portions can be kept as the unique transition. This construction works even if neither egg occupies an endpoint of a split path.

Let Q be the family of all simplified cheap A-side shores. A member consists of a coloring sigma of the b kernel nodes, sigma(A)=1 and sigma(B)=0, and a transition position on every split path; its capacity is the sum of those link widths. Nonsplit paths have no transition. A Boolean variable f(S) for each S in Q means S is the side chosen to contain a whole egg when f(S)=1, and its complement is chosen otherwise.

For every H of size <k, there must exist a component of G-H meeting R and all chosen shores. Since the root bags are cliques, at most two components meet R. If both root subsets survive and lie in one component, or one surviving root component reaches both root bags, that component meets both sides of every cut in Q. If only one root component survives, containment in S requires f(S)=1, containment in its complement requires f(S)=0. In fact an A-root component always meets the A-side, and a B-root component always meets the B-side. If both root components survive and are distinct, for every S,T in Q with the B-root component contained in the complement of S and the A-root component contained in T, impose f(S)=>f(T). These are exactly the requirements that at least one of the two components meet every chosen shore: if neither does, the B-component misses an A-side S chosen true and the A-component misses a B-side complementary to T chosen false. One may also include monotonicity arcs f(S)=>f(T) when S subset T: they are necessary in a genuine scramble.

Conversely, satisfy these implications and units, and take as eggs all connected sets meeting R and every chosen shore. Each H of size <k misses such an egg by the preceding condition. No cheap cut can separate two eggs, by the simplified representative argument. Thus these constraints are exact; they are satisfiable iff no positive unit reaches a negative unit in the directed implication graph. This remains true if Q is empty.

## 2. Bounded deletion tags, path states, and exact local guards

Let P consist of R and all kernel-bag vertices incident with an interbag link. Its size is at most 2(k-1)+2m(k-1). A deletion tag D is H intersect P, |D|<k; the remaining budget is k-1-|D|. It suffices to restore deleted nonport nonroot vertices in kernel bags: they do not affect whether a root survives, whether a link is blocked, or which root component reaches a bag. An isolated restored vertex in an otherwise deleted kernel bag has no incident surviving link and cannot create a new root.

A link is blocked if all its matching edges have a deleted endpoint. Fix F subset E(K) consisting exactly of the unblocked paths (those having no blocked link). Such paths have all their links surviving. If a link is already blocked by D alone, its path cannot belong to F. On a path in F no additional interior deletions are needed. Reached kernel bags of an active root component are exactly its component in K[F]; an inactive root has no reached component. This follows from the clique assumption and independence of the path interiors, and also holds when some kernel bags are entirely deleted.

Fix D and F. A component can be contained on one side of a simplified cut only if every reached kernel bag has that color. On a split path with a reached endpoint, containment requires a blocked link at or before the transition when the left endpoint is reached, or at or after the transition when the right endpoint is reached. The reached set cannot contain both endpoints of a split path. If neither endpoint is reached there is no bound. Equal-end paths give no bound beyond the kernel containment test.

For each path i and fixed D write c_D(u) for the minimum number of additional interior vertices blocking link u, with undeleted kernel vertices undeletable. Write e_D(u) for the cost of blocking the union of consecutive links u,u+1. These are bipartite vertex-cover problems with forced/forbidden vertices, and infinite cost is permitted. Nonadjacent links use disjoint interior vertices, and distinct paths have disjoint interiors. Define L_D(t)=min_{u<=t} c_D(u), U_D(t)=min_{u>=t} c_D(u), with infinity for empty ranges. For a required right bound a and left bound b the minimum charge C_D(a,b) is:
* a<=b: min(min_{a<=u<=b} c_D(u), L_D(a-1)+U_D(b+1));
* a=b+1: min(e_D(b),L_D(b-1)+U_D(a),L_D(b)+U_D(a+1));
* a>=b+2: L_D(b)+U_D(a).

Indeed a single break suffices if it lies within both bounds; otherwise two selected links suffice, with adjacent-pair charge only when they are consecutive. Additional blocked links cannot violate containment. For a path not in F, the charge is min c_D with no bound, L_D or U_D with one bound, and C_D with two bounds. Two bounds necessarily come from distinct root components reaching different endpoints, so they have opposite physical directions. In particular source and target cuts in such a coordinate have the same orientation of the split path even when their other kernel colors differ. A path in F has charge zero and cannot have a bound.

These charges sum exactly: fixing D makes the path interiors independent, and selected minimum covers realize the prescribed F by not deleting interior vertices of unblocked paths. Thus enumerate D,F and the root-component status, kernel containment and total charge <=k-1-|D| to create the deletion arcs S->T and units specified in Section 1. This is an exact but generally large product-state algorithm before compression.

## 3. Compress each path

Use the construction of the earlier matching theta proof, which is recalled here to specify the compression and its guarantees. Keep the first and last link positions separately. Partition the interior positions into consecutive plateaus with constant vectors (L_D(u-1),L_D(u),U_D(u),U_D(u+1)) over all deletion tags D. Each coordinate has a bounded number of changes, since finite single-cover costs are <=k-1; the total number of plateaus is bounded in k+m. In a plateau of at least two positions, the two L values agree with each other, and likewise the two U values; write S_D=L_D+U_D on it. Interior c_D(u)=w(u), and interior adjacent costs e_D(u)=e(u) are independent of D, with e(u)>=max(w(u),w(u+1)).

Within a recursive interval take first and last minimum-width positions p,q and retain both. If p<q choose t in [p,q-1] maximizing e(t), write E=e(t), and map p..t to p, t+1..q to q. Recurse on the intervals strictly before p and after q; if p=q recurse before and after that one position. Recursive depth is at most k-1, and retained count at most 2+(number of plateaus)*2*(2^(k-1)-1). Distinct collapsed intervals are disjoint. The map pi is nondecreasing, fixes retained positions, decreases width, and preserves prefix/suffix costs, including their adjacent-position versions.

At a retained reverse pair q,p of a collapsed interval replace C_D(q,p) by the synthetic guard min(E,S_D)=C_D(t+1,t); all other retained pair guards are exact. Denote the resulting guard C_hat_D. It satisfies

    C_hat_D(pi(x),pi(y)) <= C_D(x,y).

For x<=y use the first guard formula, the smaller or equal width of every mapped interior position, and equality of the outer prefix/suffix minima. For x>y with equal image, the stationary charge at that image is min(w(image),S_D); this is <= the original reverse-pair charge because e(y)>=both endpoint widths in the adjacent case. For nonadjacent reverse pairs with distinct images, the actual image guard is at most L_D(y)+U_D(x) by combining the two minimizing covers at the corresponding image bounds. The synthetic guard can only decrease that value. For adjacent distinct images, either both positions are retained or they are the selected threshold edge t,t+1, in which case the synthetic guard is exactly its original reverse-pair charge. These cases prove the inequality. A strict synthetic decrease of an actual retained pair is possible only when q>=p+2 and E<S_D, so its synthetic value is E. In that case all adjacent reverse steps in the interval have actual guard <=E, both endpoint stationary charges are <=E, and every link width in [p,q] is <=E.

Let Qhat consist of the simplified cheap shores using only retained positions, still with their actual capacities. Map a cut to the same kernel coloring with transitions mapped by pi. The image is cheap, and this map preserves shore inclusion (for opposite path orientations inclusion follows from the same physical monotonicity; equal-end paths are unchanged). Use the same implication system with actual no-bound and one-bound charges, but C_hat_D in two-bound coordinates. By the local inequality, the image of every original arc is present. Every unit maps to a unit. Thus a satisfying compressed assignment lifts to a satisfying original assignment.

## 4. Restrict a satisfying original assignment: the hub path

Units and inclusion arcs restrict immediately. For a compressed deletion arc S->T fix its witnessing D,F, with both root components active and distinct. Let v_i be the local synthetic-or-real charge at coordinate i. We have sum v_i<=k-1-|D|.

If no strict synthetic decrease occurs, S->T is an actual arc. Otherwise choose a promised hub coloring rho for F. Every split path of rho is blocked (not in F). On a real coordinate that is split by rho, choose ANY link broken by an actual minimum cover realizing its source and target bounds (if no bound was imposed, choose a minimum-cost blocked link). Use this as its hub transition. The same cover guarantees both active components are contained on their own sides of the hub: every reached kernel bag has the correct color, and a broken transition prevents any root component from passing across it. On a real nonsplit coordinate use no hub transition. Again any real cover realizing S,T suffices.

On a strict synthetic coordinate, both root components reach opposite kernel endpoints. Thus rho splits it with the same orientation as source and target. Its two positions are p,q, and the implication direction is q->p if A is the left endpoint, p->q otherwise. Start its hub transition at the source position. Since its charge is E, every adjacent movement in the implication direction has actual pair charge <=E, and both endpoint stationary charges are <=E. Each intermediate stationary charge is also <=E, since its link width is <=E.

In the original graph, move from S to the initial hub shore with color rho; then traverse the synthetic intervals, one coordinate at a time; then move from the final hub shore to T. For every step use the same D,F. In real coordinates the fixed cover witnesses both old and hub containment; in synthetic coordinates each movement or stationary bound has charge <=E. Thus each local charge is <=v_i and the sum fits the deletion budget. It remains to show all the hub shores are cheap.

For a full hub this is immediate from the sum of maximum widths. For a charged hub, the real chosen transition has width <=v_i+d_i, where d_i counts deleted kernel vertices incident to this particular transition: its edges form a matching and require distinct deleted endpoints. Synthetic transition widths are <=v_i. Since split paths of a charged hub have pairwise disjoint terminal ports at every kernel bag, sum d_i<=|D|. Therefore all hub capacities are <=sum v_i+|D|<=k-1. The source and target are already cheap. Every step is consequently an actual implication, and every compressed deletion arc is implied by an original path. This proves restriction and the equivalence.

The finite counts of tags, states F, kernel colorings and retained transitions depend only on k+b+m. The local tables can be computed in polynomial time in the input length, with exponent independent of those parameters. Enumerate compressed pairs of shores and tags and solve by reachability. This proves Theorem A.

## 5. Ordinary theta, including marked roots with overlapping ports

Canonical k-edge classes are computable in polynomial time by pairwise connectivity tests. If any class has >=k vertices, accept via singleton eggs; otherwise there is no need to assume any stronger bound on the sum of sizes of pairs of classes. For an original theta with distinct canonical endpoint classes X,Y, the sum of branch minima is <k, because every separating cut must cross each branch, and choosing one minimum link on every branch realizes the minimum. Thus the number of branches is <=k-1. If the stated promise holds, every contiguous interior interval avoiding X,Y has cheap boundary (two distinct links on its branch).

Consider any ordinary scramble of order >=k. If every egg meets X union Y, Theorem A directly applies with original anchors, whose terminal ports are disjoint. Otherwise choose an egg avoiding both X,Y with minimum projected interval length. Such an egg lies in the interior of a single branch and its projection is an interval. Its boundary is cheap, so every egg meets that interval of bags. Let C,D be the first and last bags of the interval. Any connected egg meeting the interval but avoiding both C,D must lie strictly inside the interval (all exits traverse an endpoint); it would be another egg avoiding X,Y with shorter projection. This is impossible by minimality. Hence every egg meets C union D. If C=D, the scramble is hit by that one class, which must have >=k vertices and was handled already. Otherwise it suffices to test all pairs of distinct interior bags on a common original branch as possible roots. There are polynomially many pairs.

Mark such C,D in the kernel along the branch, in order X--C--D--Y. This produces three path segments replacing one original branch. Original endpoints X,Y retain disjoint ports; marked C,D may have overlapping ports. The new kernel has four nodes and at most k+1 paths. We verify the hub promise for roots C,D.

Fix F with C,D in distinct components. If X and Y can be assigned a common color consistent with constant colors on F-components and colors C=1,D=0, assign them that common color. Exactly two segments of the marked branch then split: their maxima occur at distinct original link positions, so their sum is <k. All other branches have equal endpoint colors. This is a full hub. Otherwise X,Y belong to the distinct components of the two roots. Since C-D cannot be in F, the component of C can reach X,Y only through X-C and the component of D only through D-Y. Those two segments must be in F; color X with C, Y with D. At each marked root only C-D splits, so there is no interpath sharing between split paths there; at original endpoints ports of all distinct paths are disjoint. This is a charged hub. All cases satisfy the promise.

Run Theorem A for each root pair and accept if any answer is yes. Any yes is a genuine ordinary scramble; every original witness yields one of the tested root pairs. The graph-recognition and root enumeration overhead is polynomial and b,m are bounded in k. Theorem B follows.

The cheap-interval condition is weaker than 2 max w<k (a unique widest link may exceed that bound). The two-bag localization argument does not require the sum of their sizes to be small, unlike the prior ordinary corollary.

## 6. Reproduction and limitations

Run from the repository sims directory:

    python3 kernel_two_anchor_matching_agent23.py --seed 2301543 --cases 100

It imports the first matching-theta checker for exact local cover costs, then enumerates arbitrary kernel cut types, tags and unblocked path sets. For small graphs the independent oracle enumerates actual vertex deletions and connected components rather than the path model. It explicitly checks an original restriction path for every strictly synthetic tagged arc. Exact integer results:

* 104 instances (53 YES, 51 NO); 36 independent vertex-deletion comparisons;
* 1,307,126 original tagged lifting arcs; 11,306 original restriction steps;
* 564 strict synthetic arcs using charged hubs, 1,810 using full hubs; 1,395 mixed kernel-color-type synthetic arcs;
* 425 charged-hub patterns and 556 full-hub patterns; 4 strict compressions.
* All tests passed.

The finite tests supplement, not replace, the proofs above. Theorems A and B concern two-root witnesses and cheap-interval thetas; ordinary arbitrary-kernel localization, arbitrary overlapping original theta anchors outside the separate capacity-witness promise, and nonmatching kernel supports remain open. No new complete original problem is counted.
