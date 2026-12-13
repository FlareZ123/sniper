# Direct root leakage induction: height five for k >= 22 and growing height of order sqrt(k/log k)

Agent 65, 2026-12-13. Author-level analytical/computer-assisted partial theorems for Kashima–Ozeki Conjecture 6. Independent graph review and scoped external priority pending; no complete-original count. Supersedes the sufficient height-five threshold 28 and improves the growing-height rate by a factor sqrt(log2 k). The unrestricted k>=7 conjecture remains open.

## 1. Main new observation: an arbitrary root costs only one extra failure row

Use the rooted k-clique branch grammar, canonical coloring with k+1 colors, unused spare b, and robust deletion in a vertex-minimum counterexample, as in [growing-height-nested-agent65.md](growing-height-nested-agent65.md) (exact blob 01932188265d82c9397813110344ae90acc843fa) and [height-five-refined-agent65.md](height-five-refined-agent65.md) (exact blob f943a83e5db0435c2cae4bc2573b0e66017b9261). Height counts root insertion as depth one. An untouched parent color at a vertex occurs once at its parent neighbor and never at a later neighbor.

Let x be a branch root, with k distinct boundary labels F and canonical color a, unused b. Assume all its proper descendants are canonically good. There are r<=R distinct occupied child faces (the private-color cube deletion), where R=max{r<=k:2^r<=k+1+r}. Let I be the corresponding omitted labels. A later neighbor of x has one of the k boundary colors, since it is adjacent x and the canonical palette has k+1 colors. For each distinct later-neighbor color in F minus I choose one representative adjacent to x, at depth d+1>=3. Its own boundary label and its first occupied-face label are invisible to it; it misses at most d outer rows altogether. Each chosen old label occurs only once among all chosen reps. The root x need NOT be canonically bad.

Fix a same-depth class. Recolor any subset of its surviving reps into b and use conditional Kempe controls whose old colors are outside the surviving old-label set. At x, EVERY surviving representative is visible, hence the parity coordinates of the distinct surviving old labels record the chosen bits relative to their original parity. No Kempe control changes those old coordinates, even if a selected vertex subsequently receives a control color. Thus a zero parity vector at x requires one prescribed complete free bit pattern. In the uniform cube its probability is at most 2^(-n), n surviving reps. This replaces the earlier assumption of an initially bad root and the exclusion of the all-zero assignment. It remains valid for arbitrary original parity at x. It permits bounding actual later-neighbor leakage of ALL roots by nonrobustness, rather than only excluding bad roots.

## 2. Unbounded parameter: direct witness induction

Write e=floor(log2 k)+1. For d>=2 define

    a_d = ceil(log2(4(d-1))),
    N_d = max(e+2, 2(a_d+1)),
    P(k,d) = min(de, N_d+(d-1)(a_d+1)-1).

For t>=2 put B_t=R+sum_{d=2}^{t-1} P(k,d), with empty sum zero.

**Theorem A.** For k>=7 and t>=2 satisfying B_t+t<=k, every k-tree admitting rooted height at most t is odd (k+2)-colorable. More precisely in a minimum counterexample (unrestricted or within the height-t class), every branch of height at most u<=t has at least k-B_u untouched parent colors at its root for u>=2 (and k for u=1). In particular all these roots are canonically odd.

Proof of the direct representative bound. Suppose a height-u branch root x has proper descendants with at least t untouched parent colors, t>=u. Use the same-depth nested-control construction of the earlier growing-height proof, now with representatives all adjacent to x, without any untouched assumption on x itself.

* For m>=de+1, successively mark a boundary row seeing fewer than e of the current reps as heavy; discard its visible reps and its own-label rep if present. Each step discards <=e. After d steps a surviving rep would miss those d heavy rows plus its own nonheavy row, impossible. Stop at s<=d-1 with n>=e+1 reps, all missing T (the heavy set) and at least e visible at each nonheavy boundary row.
* Alternatively for m>=N_d+(d-1)(a_d+1), use heavy threshold <=a_d visible, discarding at most a_d+1 each step. Again s<=d-1, n>=N_d, every nonheavy row sees >=a_d+1. The proof of this termination is the same: after d steps at least N_d-(a_d+1)>=1 would survive, impossible.
* Pick a surviving construction path. List heavy rows in drop order v_1,...,v_s. The control roots are x and the first-drop vertices of v_1,...,v_(s-1), in that order. Their distinct canonical colors are a and v_1,...,v_(s-1). They are strictly shallower than the surviving reps. After free recolorings, in deepest-first order optionally swap the control root's old color c and b in its bichromatic component. Its canonical parent clique contains neither color; prior deeper switches cannot alter that parent clique. The bichromatic graph is a forest oriented from earlier to later insertion (indegree <=1 because earlier neighbors form a clique). Consequently each component is confined to the root's descendants. At the target heavy row the only visible component vertex is the control root: a second visible vertex would require a visible b vertex along the directed path, but the free reps and all earlier, deeper controls are invisible to that row. Thus its private old parity bit can be fixed opposite the forbidden bit. Later shallower switches use distinct old colors, preserving the already fixed coordinates.
* Every proper descendant retains an untouched parent witness: at most one of its parent neighbors is initially selected (same-depth reps independent), and at most s other old colors are used in switches. Since s<=d-1<=u-2<=t-2, there is at least one of its t untouched labels unaffected. No operation introduces that label. Properness holds after the initial independent recoloring and each Kempe switch. The root itself is handled by the extra failure row in Section 1.

In the first case, boundary failure capacity is at most k*2^(n-e), plus one for root failure. Since k<2^e and n>=e+1, their sum is strictly <2^n. In the second case, the earlier convex omission argument bounds the sum of boundary capacities by k+n+2^(n-1): if b_v marks the own-label rows, the other omissions c_v sum to at most (d-1)n, each b_v+c_v<=q=n-a_d-1, and q>=n/2. The inequality 2^c-1<=(c/q)(2^q-1) gives

    sum_v 2^(b_v+c_v) <= k+n+2(2^q-1)sum_v c_v/q
                     <= k+n+4(d-1)2^q <= k+n+2^(n-1).

The one extra root point still gives a strict bound, since n<=k, k<2^e, n>=e+2 imply k+n+1<2^(n-1). So in either case the branch is robust and deletable. The class therefore has <=P(k,d) labels in a minimum counterexample.

Induct on u. At u=1 the root's k parent colors are untouched. All proper descendant branches at height u<=t are canonically good and have at least t untouched witnesses, by induction and B_(u-1)<=B_t<=k-t. Each nonempty child object is a union of canonically good branches, so its simultaneous canonical pair difference yields r<=R (the private-color cube). The r occupied labels plus the remaining distinct later-neighbor labels partition all later-neighbor colors. The latter have representatives in the depth classes d=2,...,u-1, each at most P(k,d) by the direct bound. Therefore at most B_u parent labels occur among later neighbors, hence k-B_u untouched parent colors. This proves induction without multiplying an object-wide leakage bound by R. Finally any full height-t rooted object is canonically interior-odd; if nonempty recolor one first root into the globally unused spare, giving every starting boundary vertex and every affected interior neighbor a unique spare neighbor. Empty initial clique already odd. Contradiction.

**Corollary.** For each fixed eps>0 and sufficiently large k, rooted height floor((2-eps)*sqrt(k/log2 k)) suffices. Indeed for t of that order, R<=e=log2 k+O(1), a_d<=log2 d+3, N_d=O(e) uniformly in d<=t, so

    B_t+t <= O(te+e+t) + (1/2+o(1))t^2 log2 t
          = (1/4+o(1))t^2 log2 k.

Since (2-eps)^2/4<1 for 0<eps<2, the criterion holds. The earlier theorem gave (2-o(1))*sqrt(k)/log2 k; this is a genuine sqrt(log2 k) improvement, not an unrestricted solution. The explicit criterion, rather than its asymptotic expression, is the exact theorem.

## 3. Finite improvement: all height-five k-trees for k>=22

Use the existing result for k>=28; it suffices to handle 22<=k<=27. All proper descendant branches of a height-five root are canonically good by the uniform height-four theorem. We first prove stronger untouched witnesses at height four in the minimum-counterexample setting.

Height three: [the earlier actual leakage inequality](height-five-refined-agent65.md#1-actual-later-neighbor-leakage-not-the-product-of-separate-caps) applies to any root (one root failure point):

    2^h <= 1+k-r+h+sum_i 2^d_i <= 1+k-r+h+r*2^U,

where h counts later-neighbor labels outside the r occupied labels, d_i<=U=max{u<=k:2^u<=k+u}, sum d_i=h. In the range r<=R<=5 and U<=5, so h>=8 would force 256<=2^h, greater than the right side (<=215), impossible. Thus k-r-h>=10, and the exact narrower r,U enumeration below gives a uniform minimum 12. In particular there are at least four witnesses at every height-three root.

Height four: apply the same conditional child-switch construction of [height-five-switch-agent65.md](height-five-switch-agent65.md) (exact proof blob 8bba08eb94e7afc8bcb96ba7161bcdc67bdbf4c4) with the refined heavy cap and two-face conditioning. The first child roots y now have height<=3, hence at least four untouched witnesses, just like deeper descendants. NO parity pattern exclusions are necessary, and NO special reserved-variable case arises (d<=3). Root x may be canonically good or bad. At each proper descendant, the controls change at most two old colors within a single first-child branch, in addition to the loss of at most one selected parent neighbor. These changes cannot erase all four untouched labels. Therefore all free subsets are allowed; use the plain profiles in the exact counting recurrence, namely rho_0(n,v)=2^(-v) and rho_1(n,v)=(2/3)^v.

Root failure is bounded by the SAME extra term rho(n,n)/2^F (F free switches) as in the previous proofs, for the following reason. Every rep is visible to x. Root failure pins all its distinct old free coordinates, and each active free switch's private color is pinned as well. If a free switch is inactive at x, some selected rep in its own first-child branch must be visible to x (by the rooted bichromatic component argument). With biased subset weight (1/2)^|X| this pays for the lost fair bit, exactly as at a visible outer row. Subsequent heavy controls never touch the free old or free switch colors. For r=2 initial stage, condition independently on avoiding the two occupied outer rows; each sees only the opposite child group and x, whose canonical color stays fixed. The same row-bound argument at x gives numerator rho(n,n)rho(m,m) in the two-group conditional bound, with no assumption that the root-bad pattern is all zero. There is one extra failure event, not an assumption that the root is already good. The proof also covers r=1 heavy occupied row: the initial global a,b orientation fixes that row (which sees only x) and does not change any original parent-label coordinate.

Thus for each d=2,3 and occupied r the refined recurrence with plain profiles bounds the number of distinct later-neighbor colors represented at depth d+1 by M_(d-1)(k,r,d)-1. Their sum plus r bounds all later-neighbor colors, so height-four roots have at least

    k-r - sum_{d=2,3} (M_(d-1)(k,r,d)-1)

untouched parent labels. The exact enumeration below gives minimum NINE, in particular at least two.

Height five: first child roots y now have at least two untouched parent colors (in fact at least nine). All reps are strictly below y. At most one extra nested control color beyond the own-face switch can touch y's untouched parent labels; the own-face color i is absent from y's parent clique. Thus y retains an untouched witness even in the special nested case. All deeper vertices have at least four witnesses, as above. No parity exclusions or reserved variables needed at any stage. Run the same plain recurrence for d=2,3,4. A bad root would require all k-r nonoccupied labels to occur among later neighbors. This contradicts the strict inequality

    k-r > sum_{d=2,3,4} (M_(d-1)(k,r,d)-1)

for every relevant (k,r). The usual canonical split completes the height-five theorem. The same bound in fact supplies untouched witnesses for height-five roots in the minimum counterexample.

## 4. Exact finite check and Lean scope

[HeightFiveWitness65.py](../sims/HeightFiveWitness65.py), exact blob 9f2a55d5814079de62d7fb96cc49c3660d74faae, imports [HeightFiveRefined65.py](../sims/HeightFiveRefined65.py) blob 0d3e536f6d93057a78bc40d1e6ff5f71b98b3a99 and [HeightFiveSwitch65.py](../sims/HeightFiveSwitch65.py) blob 5201af0f2abbda41a3f8a3cb95d38498951b04f3. It uses only arbitrary-size integers and exact rational arithmetic. The heavy caps, omission DP and independent two-face denominator are exactly as in the earlier two proofs. Here all subsets are unrestricted: biased profile is (2/3)^v with no normalization penalty. The root contributes the extra all-visible term, as justified above. The two-budget DP maximizes over all relaxed hidden counts, including both group split extremes. Repeated row gain stages stop at the available positive-cost budget; all baseline rows are included. The recurrence tests all feasible class sizes and records every failing/untested size before taking one plus their maximum; no monotonicity of the numerical test assumed.

Local exact run: PASS 26 cases; min witnesses height3 12, height4 9, min margin (1, 22, 2, [6, 7, 9]). At k=22 r=1,2,3,4 the final thresholds are [5,7,8], [6,7,9], [5,6,7], [3,5,6], with height-five margins 4,1,4,7. All k=23..27 cases pass. Combined with the preceding k>=28 proof, this gives height five for every k>=22.

[RootLeakage65.lean](../formal/RootLeakage65.lean) exact blob c3e9209790cbd837562776a252a4f499d4925731, Lean 4.36.0-rc2 with --error=hasSorry: all six named declarations pass using only [propext, Quot.sound]. These check the strict cube and convex-tail bounds with one extra root point, coordinate pin uniqueness, direct witness budget, finite height-three witness arithmetic and survivor count. The graph argument, asymptotic estimate and finite DP are analytic/exact Python, not end-to-end kernel-formalized. Remaining frontier height five k=7..21 and unrestricted depth. Independent review requested; no full-original count.
