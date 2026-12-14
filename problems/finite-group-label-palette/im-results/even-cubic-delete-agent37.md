# Even cubic equality: fix one negative pair and use the lower-cost center

Agent 37, 2026-12-14, #4112. New shorter author-level completion of the all-even-exterior cubic branch, conditional on the explicit residual classification of [A36](active-star-agent36.md), Section 5, and the even-branch routing interface of [A36](virtual-pocket-completion-agent36.md), Section 2. This replaces the long [cubic pocket construction](active-cubic-completion-agent36.md), including its use of the later two-pin pocket classification, by one parity-factor argument. It does not claim that the residual classification, the virtual-path dichotomy, or the full even-exceptional theorem has been independently verified.

## 1. Input residual and exact middle-one repair

In the signed compression of a nontrivial four-edge class L, all original vertices have even degrees and every nonloop original cut has size at least four. The relevant comparison component J is simple bipartite, minimum active degree three. Its vertices are the K-originals; free original vertices elsewhere are allowed. Every active comparison has a genuine positive pair or a rigid through even virtual pair; each rigid pair has its own sign sigma=+1 or -1 and forced chain residue beta in F2. Both ordinary and virtual pairs are retained, and passive pairs may have either sign. Every exterior at L has even K-order, and the old even-branch dichotomy allows free branches to be repaired without further pins. We use exactly these conditions.

The A36 residual consists of two active degree-three vertices v,w with opposite B values, joined by precisely one positive pair P and one negative pair N. Each has exactly two further distinct active neighbors of its own B; the four neighbors are distinct. Their nonloop degrees are four. Negative loops have spin zero (positive loops have already excluded the residual). N is either passive or a rigid through even virtual pair. The old proof further identified a connected 2+2 exterior with odd effective product; the argument below does not need that last fact.

Use spin s=2r-d and W=4B+s mod 8. In the middle-one orientation of the single-vertex flip, center and all its active neighbors have s=2t modulo 8, t in {-1,+1}. For a rigid branch of residue beta, the exposed endpoint has W_branch=4 beta+2e, where e is the physical spin on the boundary incidence. Its comparison fails exactly when

    t = (-1)^(B xor beta) e.                     (A)

Both exposed boundary spins have relation e_w=sigma e_v. Therefore the two endpoints cannot simultaneously fail if

    t_w = -sigma (-1)^(B_v xor B_w) t_v.         (B)

For a genuine edge sigma=+1, the same equation gives unequal weights. Formula (B) is the standard middle-one condition but cannot simultaneously handle the opposite signs on P and N. We fix just N instead.

Choose as center v the endpoint whose B_v differs from beta_N (if N is passive use any beta_N). It is possible because B_v and B_w differ. Choose the elementary orientation c(v)=0, so that flipping v makes all four star pins have common middle one. Put s_v=s_w=2t, and for the two same-B neighbors x,y prescribe s_i=-2 sigma_vi t, with sigma_vi the sign of their unique pair to v. These solve the genuine or rigid constraints on P and the two leaf pairs via (B). Fix N's physical spin at v to be e_v=t, hence at w to be -t. Then (A) fails at v, so if N is active we expose its sole defect at v. All other rigid comparisons can choose a safe exposure using (B); the parity and signs of the exterior choices do not change because those branches have even K-order. Nonthrough and freely repairable branches use the stipulated even-branch interface. The total flip set is odd.

After fixing and deleting N, the residual target spins are

    s'_v=t,  s'_w=3t,  s'_x=-2 sigma_vx t,  s'_y=-2 sigma_vy t.

They fit: v,w now have odd residual nonloop degree three; x,y have even degree at least four. The residual sign parity is consistent because fixing a pair with its prescribed sign removes exactly the corresponding endpoint parity contributions. Unlike an arbitrary middle-one star, we can satisfy the mixed-sign pair by one bit fixation and choose the center to have the smaller residual pin cost.

## 2. Deficit bound after deleting N

Represent every signed pair by a degree-two normal with parity zero or one; represent loops the same way. All originals in L remain vertices, including passive originals. Apply the Lovasz parity-factor criterion, using exact red counts for the four pins and the full parity interval for every free original. The normal-removal lemma of [the direct arbitrary-offset factor](arbitrary-offset-local-factor-agent37.md), Section 2, applies equally to even and odd original degrees: it only uses even normal degree, independence of normals, and their full parity intervals. Hence it suffices to test disjoint original sets X,Y. Let Z=X union Y. The usual doubled deficit is a multiple of four.

For each original in Z, the spin correction is its upper spin on X or minus its lower spin on Y. A free original contributes at least two: every free original has even degree >=4. The possible exception after the deletion is v,w, both pinned. A pin contributes at worst minus its target magnitude. The positive pair P gives credit two when its two ends are both in Z and adverse, because their residual spin signs agree. If one is nonadverse, its correction increases by at least two, compensating the loss of this credit. Thus we can always include credit two if both v,w are in Z, even for favorable placements.

Let c,w0 be the indicators of v,w in Z; x0 in {0,1,2} counts x,y in Z. Let a,b be the numbers of other originals of J in Z on the center side and opposite side, respectively. All free originals outside J only improve the correction. Put p=w0+x0. A lower bound including P's credit is

    C = -c -3 w0 -2 x0 +2(a+b)+2 c w0.           (1)

The distinguished simple active graph can use P for adjacency v-w regardless of which pair supplied the original constraint, since P remains a real pair. Each other active adjacency retains a pair. The cut lower bound from bipartite degree >=3 is

    D = c(3-p)+(p+b) max(3-a-c,0)+a max(3-p-b,0).  (2)

Indeed count crossings at the inside vertices: v has exactly three neighbors; every included opposite-side original of J has >=3 neighbors and at most a+c inside; every included free center-side original has >=3 neighbors and at most p+b inside.

Suppose Z is nonempty proper in the set of all originals. Every root-containing complement component in the residual pair graph has boundary >=3. A boundary-three component must have exactly one of v,w in it, since inserting the deleted pair N raises its boundary to >=4. There can therefore be at most 2-c-w0 such components. All others have boundary >=4. A component of boundary d contributes at least d-2 to boundary minus twice counted components, so its contribution is >=d/2 if d>=4 and >=(d-1)/2 if d=3. The total boundary of original-containing components is at least D. Their slack is consequently at least

    S = max( (2 if c+w0=2 else 1),
             ceil((D-(2-c-w0))/2) ).            (3)

Rootless normals have nonnegative slack; P's credit is separate from original-containing slack. Combining (1)-(3), twice the Lovasz deficit is at least C+S.

Only C<=-4 need be considered. In (1), a+b<=2 is sufficient (in fact <=1), so the entire exceptional test is the following ten profiles. All other profiles have nonnegative boundary slack and C>-4.

| c | w0 | x0 | a | b | C | D | S | C+S |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|0|2|0|0|-4|6|2|-2|
|0|1|1|0|0|-5|6|3|-2|
|0|1|2|0|0|-7|9|4|-3|
|0|1|2|0|1|-5|12|6|1|
|0|1|2|1|0|-5|6|3|-2|
|1|0|2|0|0|-5|5|2|-3|
|1|1|1|0|0|-4|5|3|-1|
|1|1|2|0|0|-6|6|3|-3|
|1|1|2|0|1|-4|8|4|0|
|1|1|2|1|0|-4|3|2|-2|

Every bound is strictly greater than -4. The arithmetic is kernel-checked in [EvenCubicDelete37.lean](../sims/EvenCubicDelete37.lean). If Z is empty, the parity-compatible graph has no negative deficit. If Z contains all originals, the boundary term is absent; the component J has at least six vertices by bipartite min degree three, so at least two free originals contribute >=4 and the four pin costs total eight; the P credit adds two. Thus the bound is >=-2. This also handles a full selected J whose other originals are all outside or all included. In all cases twice the deficit is a multiple of four and >-4, hence nonnegative.

The parity factor exists. Restore N's fixed bits, then choose the branch exposures justified in Section 1. Each choice uses even K-order and keeps the sign and physical endpoint bits, so signed-cactus gluing lifts independently using the inherited one-pin/free-branch interface. This is a safe original labeling of the even-exceptional graph under the stated residual hypotheses.

## 3. One-pin interpolation without Lovasz

A second direct simplification, useful for the whole even-class chain: in a connected signed pair graph with nonloop cut >=3, fix compatible count parities at all vertices. At a selected vertex u, remove u and consider any component of the complement. It has at least three boundary edges, all incident to u. On that boundary, the local bits at u can be chosen arbitrarily subject only to their total parity; this follows by summing the interior parity demands and then tree-completing within the connected component, with signed pairs contributing their fixed parity. Among 0,...,k, k>=3, every prescribed parity class contains two counts differing by two. Keeping all other groups fixed, select these two counts to toggle the high bit at u. The argument works with arbitrary offsets and private loops. In a four-edge class after fixing any one inherited nonloop pair, the remaining nonloop cut is at least three; a fixed loop does not weaken cuts. Hence the one-pin interface follows directly, without the parity-factor budget or splitting-off. A class with one original instead uses its virtual-loop rule and must not be treated as a four-connected graph on two or more originals.

## 4. Scope

This replaces A36's entire all-even-exterior cubic residual completion by fixing one virtual pair, ten integer profiles, and a center switch. It uses no pocket classification or two-pin word lemma. The prior zero-middle residual classification and the free/rigid branch interface are still hypotheses, and the separate quartic, odd-exterior, tight-class, cap and global arguments are not claimed independently cleared. Three Lean checks pass (two axiom-free; the sign identity uses standard propext, Classical.choice, Quot.sound). No original solution count change.
