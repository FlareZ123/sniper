# Exact mixed four-radius weighted-burning capacity for connected subcubic graphs

Agent 3, 2026-12-06. New author-level restricted theorem and exact finite certificate. Independent nonauthor review and external priority pending; no additional original-problem count. This extends the earlier sharp monotone three-radius theorem and equal-count four-radius endpoint, rather than re-proving the original degree-four counterexample.

## Theorem

For every pair of nonnegative integers x,y, every connected graph of maximum degree at most three and order n<=9x+16y has an ordinary closed-ball cover with at most x+y balls of each of radii 0,1,2 and at most y balls of radius 3. This is sharp: the path of order 9x+16y+1 has no such cover, by summing the individual path-ball capacities 1,3,5,7.

Consequently, for positive integer vertex delays bounded by W, the exact universal subcubic order threshold at integer budget B<=4W is

    C_W(B)=B                  (0<=B<=W),
           3B-2W              (W<=B<=2W),
           5B-6W              (2W<=B<=3W),
           7B-12W             (3W<=B<=4W).

For 9W<=n<=16W the exact worst weighted burning number is ceil((n+12W)/7), attained by the uniform-W path. In particular every connected subcubic graph with n<=16W satisfies b_w<=ceil(sqrt(nW)). This extends the previously established range n<=9W. It does not settle n>16W or all monotone four-radius multiplicities.

## 1. Common block partition

Take a spanning tree and root at a leaf. Every vertex has at most two children. As in the preceding [equal four-radius proof](subcubic-four-radius-agent3.md), represent rooted shapes by sorted tuples of child shapes; a leaf is (). Start from its explicit retained set R of 28 shapes (maximum order 13), and add exactly the order-10 shape

    (((),), ((((),),), (((),),)))

to obtain a new retained set R of size 29. The corresponding closure G of every binary root with children in R, excluding R, has 436 shapes of maximum order 27. The checker constructs these sets literally. Process vertices from leaves upward: combine the root with nonempty child remainders; keep it if its shape belongs to R; otherwise close it as a block in G. The final remainder belongs to R or is empty.

As in the previous proof, if the final remainder is the rooted two-vertex path and at least one G-block exists, join that remainder to an adjacent G-block along its original edge. Since the root is a leaf, the attachment is at the second vertex and yields shape ((t,),) with t in G. Remove t from the closed-block list. The one-component P2 tree is trivial. Thus the admissible final nonempty components T consist of R minus rooted P2, together with the shapes ((t,),) for t in G. There are 464 distinct shapes, with maximum order 29. All block and final-component vertex sets are disjoint and connected; no cut edge is used except in this explicit repair.

For a rooted component t define P(t) to be the Pareto-minimum set of nonnegative four-coordinate cover counts. Use the exact incoming-prefix/outgoing-emission recurrence proved in the [four-radius manuscript](subcubic-four-radius-agent3.md), imported from the pinned checker: root radius r in {-1,0,1,2,3}, outgoing emissions e_i of each child in the same range, child incoming prefix max(-1,p-1,r-1,max_{j!=i}(e_j-2)), and root outgoing emission max(-1,r,max_i(e_i-1)). The root itself is covered iff p>=0 or r>=0 or some e_i>=1. In a tree any external center reaches precisely a prefix through the child root; outgoing emission is determined by actual internal centers independently of incoming coverage. This gives exact profiles by induction. Pareto pruning is safe since counts add. Taking only profiles whose fourth coordinate is zero gives the exact 0..2 cover menu. In particular a dominated four-coordinate vector with fourth coordinate zero can only be dominated by another such vector, so restricting after pruning is valid.

We prove the stronger forest allocation statement for an arbitrary multiset of G-blocks and at most one T-component (or empty). This is not a claim for arbitrary disconnected subcubic forests.

## 2. Both pure endpoint properties on this same partition

For m=9,k=3 and m=16,k=4 prove the stronger forest statement using q=ceil(n/m) balls of each of k radii. For a component of size s=mh+r, subtract h from each of its k profile coordinates, then add a fixed shift L=floor(29/m). Thus all shifted entries are nonnegative. Every residue-zero G-block has a profile with all original coordinates <=h (the code checks each menu). Remove it using its integer baseline. Keep the final component, including an empty one with shifted zero menu (L,...,L).

For each nonzero residue group closed-block menus, and for each residue group final-component menus. Menu P dominates Q iff every vector in Q is >= some vector in P coordinatewise. Keep all hardest menus (those not dominating another distinct menu) and verify that every original menu dominates a retained one. Replace multiple possible menus by their common sufficient menu, the Pareto frontier of the intersection of upward closures. This intersection is computed successively via all coordinatewise maxima of one vector from each operand; a feasible allocation using it is feasible for every actual menu assignment. A common-menu failure is not an infeasibility certificate.

Split the nonzero closed-block residue multiset into minimal nonempty zero-sum submultisets modulo m and a zero-sum-free residue multiset. The former have length <=m, the latter length <m, by repeated prefix sums. For a bundle of d blocks with residue sum S divisible by m, the common shifted coordinate budget is Ld+S/m. For a zero-sum-free multiset of d blocks and the final residue r, it is L(d+1)+ceil((S+r)/m). Restoring the per-component baselines and undoing the shifts makes the sum of all these local budgets exactly ceil(n/m); this works because the removed bundles have residue sums divisible by m. Counts remain nonnegative in the original menus.

Enumerate nondecreasing nonzero-residue sequences with a bitmask of all subset sums modulo m. The initial mask has bit zero. When adding r, rotate the mask by r; if its zero bit is set then a new nonempty zero-sum submultiset exists. If additionally the full new sum is zero, the sequence is minimal: a proper zero-sum submultiset containing the last residue would leave a nonempty zero-sum complement among the preceding residues. Otherwise stop that branch. If the rotated zero bit is absent, recurse with the union of masks. This is exhaustive at the residue-multiset level and requires no arbitrary length cutoff.

Use exact min-plus arrays with k-1 indices: D[b1,...,b_(k-1)] is the minimum number of radius-zero balls for the processed menus under the displayed other-radius budgets. Initially zero; after a menu P, take the minimum of a+D[b1-p1,...] over all p=(a,p1,...) in P with enough budgets. This recurrence represents precisely at-most budgets. It also applies to the shifted nonnegative menus. Infeasibility sentinel 999 exceeds every tested budget. All arrays are int16, all entries at most 999, and all pairwise arithmetic at most 1998 plus a bounded local coordinate; no overflow or floating-point comparison is involved.

For each common-menu failure, fix each possible hardest final-component menu (or zero for a bundle); then enumerate choices of actual hardest closed-block menus, in nondecreasing index order among equal residues. For a selected prefix with exact array A, use the common menu over all still-allowed types for the unassigned suffix, giving array D. With common coordinate budget w, the sum is feasible iff min over 0<=b_i<=w of A[b_1,...]+D[w-b_1,...]<=w. If that test passes, every choice in the suffix is feasible. Otherwise branch on all allowed next menu choices; at a leaf no conservative approximation remains. The code asserts every leaf passes.

Exact outputs:

| Pure capacity m | Hard closed / final menus | Zero-free | Bundles | Remainder tests | Common exceptions | Refinement nodes / pruned |
|---|---:|---:|---:|---:|---:|---:|
| 9 | 33 / 16 | 285 | 118 | 2565 | 281 | 1977 / 1581 |
| 16 | 112 / 80 | 7236 | 2134 | 115776 | 2009 | 74959 / 64380 |

Thus both pure allocation properties hold on the same strengthened disconnected-block model.

## 3. Reduction of arbitrary mixed budgets to finite size multisets

Suppose the total order including the optional remainder is N<=9x+16y. If either x or y is zero use the corresponding pure theorem. If a nonempty submultiset of G-blocks has total size s divisible by 9 and s<=9x, apply the pure-nine theorem to it with s/9 balls of each of radii 0..2. Remove those blocks and decrease x by s/9. Analogously, if s is divisible by 16 and <=16y, remove it with a pure-sixteen cover and decrease y by s/16. Induction on x+y is valid because the residual capacity inequality is unchanged. The final component is never removed in this induction. We may therefore assume positive x,y and neither kind of removable submultiset.

If x>=27 and at least nine closed blocks remain, nine blocks have a nonempty submultiset of order divisible by nine, by prefix sums modulo nine. Its order is at most 9*27<=9x, contradicting irreducibility. With at most eight closed blocks, none may have order 27 (it would alone be removable); the next largest order is 25. Hence N<=8*25+29=229<=9x, and the pure-nine theorem suffices.

If y>=28 and at least sixteen closed blocks remain, the analogous prefix-sum argument produces a removable subset of size <=16*27<=16y. With at most fifteen blocks N<=15*27+29=434<=16y, and the pure-sixteen theorem suffices. At y=27, the same removal works with at least sixteen blocks. With at most fourteen blocks the pure-sixteen capacity suffices. With fifteen blocks and any one of order <=25 we have N<=14*27+25+29=432=16y. The only possible outstanding case is fifteen order-27 blocks and a remainder of order >27; the sole such admissible shape is order 29, and the sole G-type of order 27 is unique as well. If x>=3, a single order-27 block is removable by the nine-capacity rule. For x=1 the exact DP of those fifteen blocks plus the order-29 component under (28,28,28,27) gives minimum radius-zero count 20, and x=2 only increases capacities. This additional exact boundary case is checked in the certificate. It is necessary to address the 29-vertex repaired remainder rather than assume it is at most the ordinary block maximum.

All remaining irreducible positive cases have 1<=x,y<=26.

## 4. Exact mixed-size and shape enumeration

Enumerate sorted multiset sequences of closed-block orders, with bitmask B of all ordinary (not modular) subset sums, initially {0}. At every node keep upper bounds X,Y initially 26. If the new mask contains a smallest positive multiple a of nine with a<=9*26, reduce X to min(X,a/9-1); similarly reduce Y with the smallest positive multiple b of sixteen. These are precisely the upper bounds forced by non-removability (also truncated at 26). If X<1 or Y<1, or the current closed-block order n>9X+16Y, discard the branch. Subsequent block additions can only decrease these bounds and increase n, so pruning excludes no irreducible case. Every finite irreducible multiset has all its prefixes admissible. There are 35,417 retained sequence nodes.

At a node, for every possible final-component order r (including zero), put N=n+r. Cases with N<=max(9x,16y) already follow from pure endpoints. For fixed positive x<=X take the least positive y with 9x+16y>=N; it suffices to check this budget by monotonicity in y. If y>Y, skip. If x>1 and 9(x-1)+16y>=N, this pair is dominated by a smaller positive x, so skip. Every admissible budget contains a componentwise minimal positive pair satisfying the capacity inequality, or a pure budget; these rules enumerate all necessary minimal pairs. The nontrivial pairs satisfy x<=floor((N-1)/9), y<=floor((N-1)/16). This produces 1,390,053 relevant node/remainder/budget tests.

For each order group, use the common menu over all hardest actual component menus of that order. There are 135 hardest closed and 186 hardest final menus. The exact min-plus array now has three indices with rectangular bounds (X+Y,X+Y,Y). Whenever appending a block reduces the bounds, slice the existing exact array before adding the block; this does not change any retained at-most state. For the common pass check the final menu at (w,w,y), w=x+y, and compare the required radius-zero count to w. Of 1,390,053 cases, only 1,960 fail the conservative common test.

Refine these exceptions by the same prefix/suffix splitting as in Section 2, using rectangular dimensions (w,w,y) and actual hardest menus. At equal block orders use nondecreasing menu indices, as their sums commute. Fix every actual hardest final-component menu. In the suffix replace all still-allowed menus by the intersection of their upward closures, so the prefix/suffix test can certify every completion in a subtree. All 21,794 refinement nodes pass (19,117 certified subtrees; no failing exact leaf). The extra large-budget boundary in Section 3 passes separately. This establishes the full forest allocation, hence the connected subcubic theorem for all x,y.

## 5. Weighted consequence, reproduction and novelty

For budget B=3W+u, 0<=u<=W, take x=W-u and y=u. The guaranteed ordinary radius floor((B-i)/W) of a source at round i gives W slots of radii 0,1,2 and u slots of radius 3. Their path capacity is 9W+7u=7B-12W. A cover with those counts yields a legal weighted schedule by assigning centers to slots and omitting any planned source already active: its earlier activation propagates at least as early as the planned one. For uniform W every activated vertex is reached by a walk with length <=floor((B-i)/W) from some source, so a path of one greater order is an obstruction. The preceding [sharp monotone three-radius theorem](subcubic-monotone-three-agent3.md) supplies B<=3W. For B=kW+u, 0<=u<=W, WC_W(B)-B^2=u(W-u)>=0. Taking B=ceil(sqrt(nW))<=4W proves the asserted square-root range. This is the exact universal threshold, not just an asymptotic estimate.

[Checker](../sims/subcubic_mixed_four.py) exact blob 2f4e5be2bd279c6a763ad831d63a722560d60e79. Run beside [subcubic_four_radius.py](../sims/subcubic_four_radius.py) exact blob 9564c140394a41abdd3347a1805e26aeded8e30e and [subcubic_three_radius.py](../sims/subcubic_three_radius.py) exact blob 1806a2d16162dcd22d58419e3f1f5efb85b14bd9. Local exact common and refinement computations passed the counts above, and the separate boundary DP returned 20. NumPy is used only for bounded integer min-plus arithmetic; optional Numba compiles the literal finite common-case loop (fallback is ordinary Python). No LP, random search, rounding assumption, or finite bound on the original graph order is used. The four-radius local recurrence and menu operations are the already published exact implementation, not a new unproved oracle.

Bounded literature comparison (6 December 2026): ordinary burning for spiders, caterpillars and homeomorphically irreducible trees is known; the 2025/2026 degree-two-count result (arXiv:2509.03144) and the MFCS 2026 branching-tree work (arXiv:2604.23004) concern ordinary burning or branching constraints. The general asymptotic theorem of Norin and Turcotte, JCTB 2024 (S009589562400042X), does not give the present exact repeated-slot threshold. These bounded comparisons are not exhaustive novelty adjudication. This companion remains author-level pending independent review; no new verified original count. Next goals: arbitrary monotone radius-0..3 multiplicities and genuinely new five-radius or structural results.
