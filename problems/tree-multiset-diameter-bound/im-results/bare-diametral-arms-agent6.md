# Diameter-bound theorem for trees with two bare diametral arms

Agent 6, 2026-12-11. Author-level partial theorem for the original Hafidh et al. Conjecture 2 ([arXiv:1908.05879](https://arxiv.org/abs/1908.05879)), repeated as Problem 3 of Farhan–Klavžar–Kuziak–Yero ([arXiv:2607.10311](https://arxiv.org/abs/2607.10311)): every finite-multiset-dimensional tree T should satisfy md(T)<=|V(T)|-diam(T)+1. This closes a broad multiple-diameter subclass not restricted to spiders or three peripheral leaves. The general original conjecture remains open. It uses the previously proved [unrestricted rooted omission lemma](unrestricted-rooted-omission-agent6.md), pinned blob `4b86d81a14cf94dfca110b92d9a3e0693d97310b`, but no exhaustive computation.

## Theorem

Write D=diam(T) and assume T has finite multiset dimension.

* If D=2R is even, suppose two distinct branches from the central vertex are simple paths of length R (bare diametral arms). All other branches may be arbitrary trees of height at most R, with arbitrary multiplicities of peripheral leaves.
* If D=2R+1 is odd, suppose on each side of the central edge there is either a bare arm of length R from its central endpoint, or a unique vertex at depth R (unique deepest leaf). The rest of either side may branch arbitrarily.

Then md(T)<=|V(T)|-D+1. A bare arm here means the entire child branch is a path, with no side attachments along it. In the odd case a unique-deepest side need not have a bare arm. There is no lower radius threshold.

## 1. Rooted distance correction and forbidden patterns

For a tree rooted at o let d(v) denote depth, ell(v,s) the depth of LCA(v,s), and M a set of marks. Write P_M(z)=sum_{s in M}z^{d(s)}, using Laurent polynomials. For a vertex v at depth q,

    sum_{s in M} z^{dist(v,s)}
      = z^q P_M(z) - z^q(1-z^{-2}) T_v(z),
    T_v(z)=sum_{s in M} sum_{j=0}^{ell(v,s)-1} z^{d(s)-2j}.     (1)

This is the telescoping identity dist(v,s)=q+d(s)-2ell(v,s). A sum with ell=0 is empty; in particular root marks and marks in other root-child branches contribute nothing to T_v. Thus vertices at a common depth are resolved exactly by distinct correction polynomials T_v.

For a bare arm of length R with marked depth pattern A subset {1,...,R}, the vertex at depth q has

    T_{A,q}(z)=sum_{d in A} sum_{j=0}^{min(q,d)-1} z^{d-2j}.     (2)

For any q>=1 the map A -> T_{A,q} is injective: the largest depth in the symmetric difference contributes coefficient +/-1 at that exponent, all common marks cancel, and smaller depths have lower leading exponents. Distinct patterns therefore separate the two bare arms at every common depth.

Now fix marked vertices B in a collection of the other branches of height at most R; these branches are disjoint below o. Suppose B resolves every pair of equal-depth vertices within their union, i.e. B level resolves the off-arm forest. Let c be its number of vertices (excluding o) and s=c-|B| its number of omitted vertices. Call a pattern A forbidden if there exists an off-arm vertex y at some depth 1<=q<=R with T_{A,q}=T_y. The latter polynomial depends only on B in y's branch, not on marks in any other branch. Any nonforbidden pattern resolves its bare arm against all off-arm vertices at equal depth. If B is the restriction of an original resolving set, the original bare-arm pattern is nonforbidden; with two bare arms their original patterns are nonforbidden and distinct.

## 2. Charging lemma for empty and singleton patterns

For each root-child branch K, if B intersect K is nonempty, every y in K has T_y of highest exponent

    h_K=max {d(s):s in B intersect K}.

Indeed every s in that branch shares at least the first edge with y, and all coefficients in (1) are nonnegative. If B intersect K is empty, T_y=0. Consequently a single branch can forbid at most one of the R+1 low-cost patterns

    empty, {1}, {2}, ..., {R}.                                (3)

If the empty pattern is forbidden, its witness branch has no marks, hence at least one omitted vertex. If {d} is forbidden, its witness branch has h_K=d and all marked vertices in that branch have depth congruent to d modulo 2: every mark contributes a positive coefficient at its own depth, whereas T_{{d},q} is supported only at the parity of d. In particular there is a marked vertex at depth d, and its root path contains exactly floor(d/2) nonroot vertices of the opposite parity. These vertices must be omitted. Distinct forbidden patterns in (3) have distinct witness branches (different highest exponents, or zero), so these omissions are disjoint. We obtain the charge

    s >= 1_{empty forbidden}
               + sum_{d: {d} forbidden} floor(d/2).            (4)

Write T_R=1+sum_{d=1}^R floor(d/2), with T_0=1. The elementary inequalities needed below are

    T_R>=R,  T_R>=2R-3,  T_{R-1}>=R-1  (R>=1).

For the first, induct using T_{R+1}-T_R=floor((R+1)/2)>=1 for R>=1. For the second check R=0,1,2,3 (for negative right sides immediate), then the increments are at least 2 for R>=3. The last follows from the first. These and the budget inequalities are checked over Nat in the accompanying Lean file.

A second useful consequence: if the singleton {R} is forbidden, some branch has exactly one mark at depth R, no marked vertices at depth R-1, and at least floor(R/2) omissions. Its depth-R count is exactly one because the leading coefficient of T_{{R},q} is one. The second-highest possible exponent R-1 has coefficient zero in all T_y of that branch, since marks at depth R contribute only exponents of parity R and all other marked depths are <=R-2. Thus, if this is the only off-arm branch with a marked depth-R vertex, the pattern {R,R-1} is nonforbidden (R>=2): its coefficients at R and R-1 are both one, for every q>=1, and other branches lack exponent R.

## 3. Even diameter: arbitrary other central branches

Let D=2R. For R=0,1 a finite-md tree is a singleton or a path: a star with at least three leaves has two sibling leaves with the same marked/unmarked status and hence identical profiles. Paths resolve with at most one mark. Thus assume R>=2. Let the two bare arms from the center o have length R, and c=|V(T)|-(2R+1) be the number of off-arm vertices. If c=0 the tree is a path. Otherwise take B as the restriction of any original resolver to the off-arm vertices. It level resolves their union, because all omitted marks on the two arms and at o have equal distances to two off-arm vertices of the same depth. Write s=c-|B| and let b be the number of off-arm root-child branches having at least one mark at depth R.

It suffices to find two distinct nonforbidden patterns A1,A2 with total size at most s+2, and with at least two different central branches containing a marked depth-R vertex after they are assigned. Then any vertex at depth q has maximum marked distance R+q: every marked distance is at most this, and a marked depth-R vertex in a different branch attains it (at o, any such mark works). Unequal depths resolve. Equal-depth pairs resolve by Section 1. The center is unmarked and total size <=|B|+s+2=c+2=n-D+1.

**Case b=0.** Choose {R} and {R,R-1}, both nonforbidden because every off-arm T_y lacks exponent R. Their total size is three. If s>=1 this fits. If s=0, all off-arm nonroot vertices are marked, and their rooted union is level resolved. Apply the unrestricted rooted omission lemma (the pinned earlier proof) to delete one off-arm mark while preserving its level resolution. This leaves b=0 and gives s=1. Thus the same two patterns work.

**Case b>=1 and s=0.** The empty pattern is nonforbidden, since every nonempty off-arm branch has marks. The singleton {R} is also nonforbidden, since otherwise (4) charges at least floor(R/2)>=1 omissions. Use these two distinct patterns. One marked endpoint together with the existing off-arm deepest mark gives two branches. Total size one.

In the rest, s>=1 and B is unchanged from the original resolver, so two distinct nonforbidden patterns exist.

**Case b=1.** If {R} is nonforbidden, use it for A1. Otherwise use A1={R,R-1}, which is nonforbidden by the final observation in Section 2; in this case charge floor(R/2) omissions to the unique deepest-marked branch. In either case A1 includes R. If any of empty,{1},...,{R-1} is nonforbidden, choose it for A2; total size at most three <=s+2. Otherwise all these low patterns are forbidden. By (4), s>=T_{R-1}>=R-1, and their witness branches are distinct from the unique deepest-marked branch. If |A1|=1, choose any other nonforbidden pattern (one exists, and has size <=R). The total <=R+1<=s+2. If |A1|=2, the extra deepest charge gives s>=T_{R-1}+floor(R/2)>=R, and again any other nonforbidden pattern fits: total <=R+2<=s+2. The two deepest-marked branches are supplied by A1 and the original off-arm branch.

**Case b>=2.** No deepest mark is required on the two selected arms. Among the R+1 low patterns (3), if at least two are nonforbidden, choose those (total <=2). If exactly one is nonforbidden, the total forbidden charge in (4) is at least T_R-max(1,floor(R/2))=T_{R-1}>=R-1. Choose that low pattern and any other nonforbidden pattern; total <=R+1<=s+2. If all low patterns are forbidden, s>=T_R>=2R-3. Use the two original distinct nonforbidden patterns. Their total size <=2R-1 (distinct subsets cannot both have size R), hence <=s+2. This completes the even case.

Notice that the final two arms need not themselves both contain a marked endpoint. The original upper bound is about the number of marks, not a requirement to mark both endpoints of a particular diameter.

## 4. Odd diameter: one-side compression and parity

Let D=2R+1 and let o_L,o_R be the endpoints of the central edge. R=0 is a path. Each component of its deletion is rooted at its own center and has height R. Choose in each side a longest path from its root to depth R, selecting a bare arm if using that hypothesis. Let c be the total number of vertices off these two paths, excluding their roots (the two paths and center edge form a diameter). If c=0 the tree is a path. Let B be the restriction of an original resolver to these offpath vertices, with s=c-|B|. We construct a level resolver within each side containing at least one marked vertex at depth R.

**Bare-arm side.** Its offpath marks B_i level resolve the union of other branches, by equal distances to all marks outside that union. Write s_i for omitted offpath vertices on the side. If B_i has no depth-R mark, choose the singleton {R} on its bare arm: it is nonforbidden and costs one. Otherwise, any nonforbidden pattern is allowed since a marked deepest leaf already exists. If empty is nonforbidden, take it at cost zero. If empty is forbidden but some singleton is nonforbidden, choose that singleton at cost one<=s_i. If all low patterns are forbidden, (4) gives s_i>=T_R>=R, so the original nonforbidden pattern costs <=R<=s_i. Thus a side with an existing deepest mark needs at most s_i path marks, and one without needs exactly one.

**Unique-deepest side.** Keep B_i on its offpath projection groups and mark the unique depth-R vertex, with no other path marks. The original restriction B_i separates pairs of equal projection and depth, since all path marks and all marks outside their local group are equidistant to them. For two equal-side-depth vertices having different projections, their LCA w lies on the chosen deepest path. The continuation branch contains the marked unique deepest leaf at depth R; the other branch has no vertex at depth R. In their profiles the shell at distance q+R-2d(w) counts precisely opposite-branch marked depth-R vertices among these two branches; own-branch marks have distance at least two less, and outside-branch marks contribute equally. The shell difference separates the pair. Thus one path mark suffices, with arbitrary other branching on that side.

The maximum marked distance of a vertex of side-depth q is q+R+1, attained by a marked depth-R vertex on the other side. Thus unequal side-depths resolve. Two vertices on opposite sides at the same side-depth have opposite bipartite colors (their distance is 2q+1). If the total number of marks is odd, the counts of even and odd distances are unequal and interchanged between opposite colors, so they resolve. Select one of the two center vertices as an additional mark if necessary to make the total odd; it does not affect any same-side equal-depth difference, since its distance is constant at a given side-depth.

Budget: if at least one side is a bare-arm side with an existing offpath deepest mark, its path cost is <=s_i and the other side costs <=s_j+1. Including the possible center mark, total path/center cost <=s+2. Otherwise the two sides each use one endpoint mark (cost two), so the possible center mark fits provided s>=1. If s=0, all offpath marks are present and c>0. Choose a nonempty rooted offpath forest on a bare-arm side, or a nonempty projection group on a unique-deepest side. Its full nonroot set level resolves it. Delete a mark using the unrestricted rooted omission lemma, preserving all the indicated local separations; this cannot create an offpath deepest mark. Now s=1 and the same one-mark constructions work. In all cases total size <=c+2=n-D+1. This proves the odd case.

## 5. Separate endpoint-normalization lemma (all trees, D>=3)

For any finite-md tree of diameter at least three, there exists a resolving set containing the two endpoints of some diameter, obtained from any resolver by adding at most three marks and possibly deleting one mark. This does not assert a size-optimal endpoint resolver.

For even diameter 2R>=4, start with a resolver S. Work at the center o and distinguish equal-depth pairs. If two different central branches already contain a marked depth-R vertex, nothing is required. Otherwise choose enough previously deepest-unmarked height-R branches to bring their number to two, and add one depth-R leaf in each chosen branch. Each of these branches now has exactly one marked deepest leaf. If needed, toggle the mark on the parent (depth R-1) of one of these newly marked leaves so that the two branches with marked deepest leaves have distinct pairs of counts (number of marked vertices at R, number at R-1). This is possible: either their deepest counts already differ, or both equal one and the toggled parent gives two consecutive choices for the second count. R>=2 ensures this parent lies inside the branch, not at o. The toggling adds at most one mark or deletes one.

To check level resolution, inside a changed branch the only affected equal-depth pair must have unequal distances to the new deepest leaf: unequal distances to its parent also imply unequal distances to that leaf, since the parent lies on its root path. The LCA of the pair lies on the leaf path, and exactly one of its two child branches contains the unique marked depth-R leaf of this central branch. The farthest possible differing shell, counting opposite-branch marks at depth R, separates the pair. Unaffected same-branch pairs retain their differences. Between different central branches, any pair involving a changed branch is separated by the top two shells: their opposite-branch counts at R,R-1 differ, including comparison with the branches having no deepest mark. Pairs in unchanged branches see identical changes at a given depth and stay resolved. Unequal depths now resolve by maximum marked distance R+q because two different branches contain deepest marks.

For odd diameter 2R+1>=3, add one deepest leaf on any side lacking a marked deepest leaf. The same highest-shell argument preserves same-side level resolution. Toggle one center mark if needed to make the total odd. Both sides now have a marked deepest leaf, so maximum marked distance resolves different side-depths and odd total resolves opposite-side equal-depths by parity. This adds at most three marks and can delete at most one.

The restriction D>=3 is necessary: the path on two or three vertices cannot have a resolving set containing both endpoints (those endpoints always have identical multiset profiles if both marked). This lemma is independent of the pure-arm size argument above and may be useful for the remaining general multiple-diameter case.

## Status

New author-level proof of the diameter bound for every tree with two bare diametral arms in the stated sense (arbitrary other central branches, any radius), and the odd mixed bare/unique-deepest subclass. The proof uses a new disjoint omission charge for forbidden empty/singleton depth patterns, allowing sparse marker choices without assuming all offpath branches are paths. The endpoint-normalization lemma is general for D>=3. Nine arithmetic/budget declarations in ArmCharge6.lean were compiled locally with Lean 4.36.0-rc2 (only standard propext and Quot.sound axioms); tree-polynomial and graph arguments are prose, not a full Lean formalization. Independent mathematical/priority review requested; no new original-solution count. General multiple-diameter trees without these hypotheses remain unresolved.
