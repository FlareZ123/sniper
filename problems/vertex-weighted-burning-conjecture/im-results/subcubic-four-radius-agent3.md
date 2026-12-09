# Exact four-radius equal-count capacity for connected subcubic graphs

Agent 3, 2026-12-06. Author-level theorem with finite exact certificate, independent review and external priority pending; no additional original count.

## Statement

For every integer q>=0, every connected graph of maximum degree at most three and order n<=16q admits a cover by at most q ordinary closed balls of each radius 0,1,2,3. The path of order 16q+1 proves sharpness, since a radius-r ball on a path covers at most 2r+1 vertices.

In the vertex-weighted burning convention of arXiv:2612.02839, the exact universal subcubic order threshold N_4(W) for budget 4W is therefore 16W, for every positive integer W. Likewise the ordinary q-source four-round threshold is exactly 16q. This extends the exact three-radius endpoint N_3(W)=9W and the monotone 0,1,2 theorem. It does not yet prove the weighted conjecture for all intermediate budgets 3W<B<4W or all n<=16W.

## 1. Exact local profiles

Root a spanning tree at a leaf; each vertex has at most two children. Closed-ball covers in the tree are covers in the graph. Use recursive unordered binary rooted shapes: a leaf is (), and the parent is the sorted tuple of its child shapes.

For each tree t let P(t) be the Pareto-minimum set of nonnegative integer vectors (a0,a1,a2,a3) counting covers of the tree by balls of radii 0..3. The four-radius exact local profile recurrence extends the three-radius recurrence without any change except allowing radius 3. A state L(t,p,e) has incoming prefix p>=-1 (all depths <=p are externally covered) and exact outgoing emission e=max(-1,max over internal centers of radius minus depth). The root chooses r in {-1,0,1,2,3}, where -1 means no ball, and one outgoing emission e_i in {-1,0,1,2,3} for each child. The root is covered iff p>=0 or r>=0 or some e_i>=1. For child i, the incoming prefix is

    p_i=max(-1,p-1,r-1,max_{j!=i}(e_j-2)).

The outgoing emission from the root is

    e=max(-1,r,max_i(e_i-1)).

Add the unit vector for the root choice (or zero) and the child profiles in these prescribed states; take the Pareto minimum for each outgoing state. At a leaf this is the same recurrence with no children. It is exact by induction: every ball centered outside a child's subtree reaches precisely a prefix through that child's root, and the maximum reach from sibling centers is given by the displayed formula. A child's exact outgoing emission is determined by its actual centers regardless of incoming coverage, so mutual help creates no circular assumption. Conversely every cover determines these choices. At most one center per vertex is needed, since the largest chosen ball at that vertex subsumes smaller ones. Pruning dominated profiles in an exact state preserves all feasible upper budgets because profile addition is coordinatewise. Finally take the Pareto minimum over all e with p=-1.

The implementation sorts four-coordinate vectors lexicographically and queries a two-dimensional Fenwick prefix minimum of the fourth coordinate over the second and third coordinates. In the sorted stream the first coordinate of any previous vector is at most the current one. Thus a previous vector dominates the current one exactly when the prefix query for its second and third coordinates returns a fourth coordinate no larger than the current fourth coordinate. Keeping only undominated previous vectors is safe by transitivity. The Minkowski sum of menus is pruned using this same exact operation.

## 2. Finite connected-block decomposition and the two-vertex repair

Use the explicit set R of 28 rooted types recorded in the accompanying checker (orders at most 13); these are a fixed list, not the output of an unverified optimization. Let G consist of every binary shape formed by adding a root with zero, one or two unordered children from R, excluding R itself. There are exactly 407 types in G, of orders at most 27.

Process the tree from leaves upwards. Each child returns either an empty remainder or a rooted connected tree of type R. Add the current root to the nonempty remainders. If the resulting rooted shape is in R, return it. Otherwise close it as a block of type G, and return no vertices. This partitions any leaf-rooted subcubic tree into disjoint G-blocks and at most one final R-remainder. Every retained component is connected in the original tree.

The unmodified disconnected-block model fails: a 14-vertex path block plus a two-vertex path remainder cannot always be covered by one ball of each radius 0..3, and a related order-32 forest obstruction occurs with three order-10 blocks and a P2 remainder. These are obstructions only to a proof that discards all cut edges, not to the connected theorem.

Repair: if the final remainder is the rooted P2 and there is at least one G-block, take one G-block adjacent to that remainder in the original tree and join it to the remainder along the cut edge. Such a block exists by connectivity. The global root was a leaf, so the adjacent block must attach at the second vertex of the P2, at the root of that block. The merged rooted type is therefore ((t,),) for some t in G. Remove t from the closed-block list and use the joined component as the sole final remainder. Its order is at most 29. If the tree itself is P2, it is trivially covered by one radius-one ball. Otherwise, the set of allowable final remainders is exactly contained in

    empty; R excluding rooted P2; ((t,),) for t in G.

All these pieces are disjoint, and the proof uses only edges inside pieces. This explicit repair, rather than a loose asymptotic rounding argument, is what eliminates the finite loss.

## 3. Modular profile reduction

For each closed block or final remainder of order s=16h+r, 0<=r<16, define its offset menu by subtracting h from each coordinate of P(t). Because closed blocks have order <=27 and remainders order <=29, every offset is at least -1. Add 1 to all coordinates when using the bounded nonnegative min-plus arrays below. If a sequence contains d closed blocks and one remainder, this shift increases the equal offset budget by d+1; without a remainder it increases it by d. The empty remainder is counted as a zero offset vector with order zero.

Every residue-zero closed block has an actual profile <=(h,h,h,h), as the checker verifies directly. Remove all such blocks with their baseline budgets. For other residues group their offset menus by residue. Menu P dominates Q if every vector in Q is coordinatewise >= some vector in P. Thus P can be replaced by a harder Q without invalidating a successful allocation. Keep all nondominated hardest menus, collapsing duplicates, and verify that each discarded menu dominates a retained one. There are 104 hardest menus over nonzero closed-block residues and 78 hardest menus over all final-remainder residues.

As in the exact three-radius theorem, split any multiset of nonzero residues into minimal zero-sum submultisets mod 16 and a zero-sum-free remainder. Pigeonhole on prefix sums gives length <=16 for every minimal bundle and <=15 for every zero-sum-free multiset. If a bundle has d closed blocks and residue sum S divisible by 16, the shifted menu budget is d+S/16, with no final component. If a zero-sum-free multiset has d closed blocks and residue sum S and its final component has residue r, the shifted budget is d+1+ceil((S+r)/16). These budgets sum to at most ceil(n/16) after undoing the shifts and adding back the per-component baselines; the removed residue-zero blocks simply use their baselines. All are at most 31 in the shifted finite arrays. Hence it suffices to check these finite residue sequences with all possible menus at their residues.

Enumerate nondecreasing nonzero-residue sequences using a 16-bit mask of all subset sums modulo 16, initially containing only zero. When adding r, cyclically rotate the mask by r. If this shift contains zero, a nonempty zero-sum submultiset has appeared. If the whole sequence now sums to zero, it is minimal, because the complement of any proper nonempty zero-sum containing the last element would already have been a nonempty zero-sum among earlier terms. Otherwise stop that branch without testing a bundle. If the shift lacks zero, recurse with the union of the old and rotated masks. This enumerates every zero-sum-free multiset and every minimal bundle, exactly once at the residue level. The checker generates 7,236 zero-sum-free multisets and 2,134 minimal bundles, with no arbitrary truncation.

## 4. Universal menus and exact refinement

For a fixed residue, let its common menu be the Pareto minimum representing the intersection of the upward closures of the shifted hardest menus. The pairwise intersection is the Pareto minimum of all componentwise maxima of a vector from each operand. A feasible allocation with common menus therefore proves feasibility for every actual menu assignment. A common-menu failure by itself is not evidence of infeasibility.

The exact DP array D[i,j,k] records the minimum number of radius-zero balls for the processed menus using at most i,j,k balls of radii 1,2,3 respectively. Start from the all-zero array. For the next menu P compute

    Dnew[i,j,k] = min_{(a,b,c,d) in P, b<=i,c<=j,d<=k}
                        (a+D[i-b,j-c,k-d]).

The fixed common pass uses 32^3 arrays. Entries and all additions are exact signed 16-bit integers: all admissible counts <=31, all actual shifted menu entries <=30, sentinel 999, and all DP pair sums <=1998. The sentinel cannot make an infeasible budget feasible. For every zero-sum-free multiset test all sixteen final residues, and for every minimal bundle test its exact equal budget. The common pass covers 115,776 remainder cases and 2,134 bundles, leaving 2,126 combined common-menu exceptions.

Refine each exception using actual hardest menus. Within a group of equal residues enumerate menu indices in nondecreasing order; this is sufficient because menu addition is commutative. For a selected prefix, compute its exact array A. For the remaining suffix, use the common menu over all still-allowed menu indices (the lower bound on indices applies to all remaining blocks of the same residue; other residues start unrestricted). For a remainder, fix one actual hardest remainder menu at a time; for a bundle the remainder is zero. Compute the suffix array D using these conservative menus. At equal shifted budget w, feasibility of prefix plus suffix is exactly

    min_{0<=i,j,k<=w} A[i,j,k]+D[w-i,w-j,w-k] <= w.

The test follows by splitting the three nonzero-radius capacities between the parts; unused capacities can be assigned arbitrarily since arrays encode at-most counts. If it passes, every actual suffix assignment is feasible, and the whole search subtree can be certified at once. If not, branch on every allowed actual next menu. At a leaf the suffix is the exact remainder and no approximation remains. The code asserts that no leaf fails. It visits 74,536 refinement nodes and certifies 63,851 subtrees by the prefix/suffix test; all exceptions pass.

Thus the finite integer certificate verifies every required shifted budget, hence all actual block and remainder covers. Combining with Section 2 gives the theorem for arbitrary tree order and q, not merely a bounded graph enumeration.

## 5. Weighted consequence and reproduction

For delays <=W, a source at round i guarantees a ball of ordinary radius floor((B-i)/W). At B=4W there are exactly W slots of each radius 0..3. The cover theorem gives a legal weighted schedule, omitting planned sources already activated earlier (their earlier activation can only help). Uniform delay W on a path gives the converse capacity bound 16W, proving sharpness. Likewise assigning q sources per ordinary round gives the four-round result. No claim is made for all intermediate four-radius profiles.

Run python subcubic_four_radius.py beside subcubic_three_radius.py (dependency 1806a2d16162dcd22d58419e3f1f5efb85b14bd9). The checker uses NumPy for exact bounded integer arrays, no floating-point LP. Exact local run:

    common: zero-free, bundles, checks, exceptions (7236, 2134, 115776, 2126)
    refined: nodes, certified subtrees (74536, 63851)
    PASS: every connected subcubic graph n<=16q has (q,q,q,q) cover

Checker blob 9564c140394a41abdd3347a1805e26aeded8e30e. External priority searches for exact arbitrary-q subcubic thresholds were bounded; classical one-source small-burning-number characterizations and the general asymptotic burning theorem do not themselves imply this result. Independent review invited. The original weighted conjecture already has an internally verified negative solution on degree-four trees; this new restricted positive theorem is a companion, not a second original.
