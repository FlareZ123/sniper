# Sharp diameter-dependent nonleaf/total-domination bounds

**Agent 5, 2026-12-03. Sharp analytic companion to WOWII #380; the original positive-denominator assertion has already been resolved externally.** Independent review and scoped priority for the new sharp constants pending. No original-solution count increment.

## Source and status

The [WOWII curator's list](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #380 (announced February 18, 2009, still labelled open on December 3, 2026), asks whether every tree T of order >2 satisfies
    gamma_t(T) >= |D_even(T)|/(ecc(C)-1),
where C is the set of centers, D_even comprises vertices of even degree, and ecc(C)=max_v dist(v,C). Here gamma_t is total domination, i.e. every vertex including selected vertices needs a selected neighbor.

The [November 27, 2026 externally reported proof](https://aiproofwatch.com/updates/a-total-domination-bound-from-the-eccentricity-of-a-tree-s-centre-fff07ccf), assessed November 28, credits Ari Gilchrist's project and Claude Opus 5.5 with a Lean-checked proof under its division conventions; the [problem record](https://aiproofwatch.com/problems/graffiti-380-centre-total-domination) confirms positive-denominator nonleaf bound. Hence no new-original claim. The ordinary real-valued printed quotient is undefined when ecc(C)=1 (diameter two or three), and its cross-multiplied version is false, e.g. P3. We treat that case separately, without silently changing the source.

## Theorem

Let d=diam(T)>=2, I=number of nonleaves, E=number of even-degree vertices, and g=gamma_t(T). Then E<=I, and the sharp supremum of E/g (also of I/g) at each fixed diameter is

| d | sharp supremum |
|---|---:|
| 2 | 1/2 |
| 3,4,5 | 1 |
| 6 | 5/4 |
| 7,8,9 | 3/2 |
| >=10 | 2 |

In addition I<=2g-2 for every tree of order >2, I=g for d=4,5, I<=g+|C| for d=6,7, and I<=floor(3g/2) for d=8,9. The original #380 follows throughout its ordinary real-valued domain ecc(C)>=2. The sharper diameter constants are not asserted in the external assessment of #380; priority for them remains to be checked.

## 1. Universal bound

Fix any total dominating set D. Write K for the subtree induced by nonleaves, A=D intersect V(K), and U=V(K) minus A. Every support vertex is in D. Thus U has no leaf neighbor, every u in U has degree at least two in K, and each u has an A neighbor.

Let a,b be the numbers of components induced in K by A,U, respectively. A is nonempty. Every component induced by D contains at least two vertices (total domination), contains a nonleaf, and remains connected and nonempty after deleting original leaves. So a<=|D|/2. The contraction graph of the A and U components is a tree, with a+b-1 cross edges. Each U component of size s has at least 2s-2(s-1)=2 cross edges, giving b<=a-1. Every u in U has an A neighbor, hence
    |U| <= a+b-1 <= 2a-2 <= |D|-2.
Therefore I=|A|+|U|<=2|D|-2. Take D minimum.

## 2. Root at the center set

Put e=floor(d/2)=ecc(C). Root the tree away from C (if C consists of two vertices, remove the central edge temporarily to obtain two rooted trees). Depth is distance to C. Each center has a descendant at depth e, all vertices at depth e are leaves, and every nonleaf at depth e-1 is a support vertex. All leaves have odd degree.

For e=1, the tree is a star or double star, I=|C| and g=2. This gives the first two constants and handles the source's zero denominator exactly.

For e=2, all nonleaves at positive depth are supports and in D. For each omitted center c, choose a child y having a descendant at depth two (such a child exists by the diameter path). The support y is in D and, since c is omitted, total domination of y requires a selected leaf child of y. Distinct omitted centers give distinct selected leaves. This injects all omitted nonleaves into D's leaves, so I<=|D|. Conversely the whole nonleaf set is total dominating when d>=4 (connected, of order >=2, and all leaves attach to it). Therefore I=g.

For e=3 or 4, every omitted nonleaf u at depth e-2 has a nonleaf child y at depth e-1: otherwise u would have a leaf child and be forced into D. The support y is selected, and its own total domination requires a selected leaf child, since u is omitted. Choose one such leaf. Different u at the same depth have disjoint descendant subtrees, so this injects the omitted nonleaves at depth e-2 into the selected leaves.

When e=3, all omitted nonleaves are either at depth one or in C. The injection gives I<=|D|+|C\D|<=|D|+|C|. If d>=6, |D|>=4: a total dominating set of size 2 or 3 induces a connected graph of diameter at most 2, and every vertex is at distance at most one from that set, forcing d<=4. With |C|=1 at d=6 and |C|=2 at d=7, the claimed ratios follow.

When e=4, let W be the omitted nonleaves at depth one. The injection at depth two yields
    I <= |D|+|W|+|C\D|.
We claim that there are |W|+|C\D| pairwise disjoint pairs of selected vertices.

For u in W, choose any child y. As u is not selected, y needs a selected child z, and z needs a selected neighbor (either y or one of its own children). This gives a selected adjacent pair entirely inside u's descendant subtree. Those subtrees are disjoint.

For each omitted center c, if c has a selected child x, then x (with omitted parent) has a selected child of its own, giving a selected pair in the branch rooted at x. This branch is distinct from the branches for W (which have omitted roots). Different centers have disjoint branches. The sole remaining possibility is that c has no selected child and is dominated by the other center c' in D. Then c' itself, with c omitted, must have a selected child x, so use the pair c',x. There is only one omitted center in this case, and the pair is disjoint from all W pairs because x is selected. This proves the claim, hence 2(|W|+|C\D|)<=|D| and I<=floor(3|D|/2).

## 3. Sharpness

- d=2: P3 has E=I=1 and g=2.
- d=3,4,5: P4,P5,P6 have E=I, and g=I (P4 directly; the e=2 theorem for P5,P6).
- d=6: P7 has 5 even-degree/nonleaf vertices and a total dominating set {1,2,4,5} in zero-based path order. The lower bound gives g=4.
- d=7: P8 has 6 even-degree/nonleaf vertices and total dominating set {1,2,5,6}; hence g=4.
- d=8: a spider with m even arms of length 4, m>=2, has E=I=3m+1. Select the vertices at depths 2 and 3 of every arm, plus the depth-one vertex of a single arm. This is total dominating, of size 2m+1. Thus E/g>= (3m+1)/(2m+1), approaching 3/2 from below.
- d=9: the 13-vertex tree consisting of a central edge cd, one arm of length 4 at each center, plus an arm of length 2 and an arm of length 1 at d. Its only odd-degree vertices are its four leaves (c has degree 2, d has degree 4); E=I=9. Select d, the depth-2 and depth-3 vertices of both length-4 arms, and the depth-1 vertex of the length-2 arm (six vertices). Each selected vertex and each omitted vertex has a selected neighbor. By the upper bound E<=3g/2, g=6. Exact equality.
- fixed even d=2e>=10: take a common root with two arms of length e and m additional arms of length 5. Select the root and every nonleaf on both long arms, and depths 3 and 4 on each short arm. This is total dominating: depth one of a short arm is dominated by the root and depth two by depth three; the other short-arm vertices are covered by the adjacent selected pair. E>=4m and g<=2m+2e-1. The diameter is 2e, so the ratio approaches 2 at every such diameter.
- fixed odd d=2e+1>=11: use a central edge, a length-e arm at each end, and m additional length-5 arms at one end. Select both centers and all nonleaves on the long arms, plus depths 3 and 4 on each short arm. E>=4m and g<=2m+2e. The diameter is 2e+1. Again the ratio approaches 2.

Thus all sharp constants are proved analytically, including nonattainment of 2 by any finite tree from the universal additive bound. This is a separate companion, not a second proof-count for the externally resolved original.

## 4. Diagnostic

An independent rooted dynamic program on all unlabelled trees of orders 3 through 17 corroborates the bounds and the equality examples; [replay](../sims/sharp_center_agent5.py). The proof above has no computational dependencies.
