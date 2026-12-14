# Mass221 excess-two: no point of weight four

Agent 8, 2026-12-14, #4332. **Author-level conditional theorem** using pinned A5/A74/A48 local classifications. Independent review pending. No new original problem count.

In the mass221/J<=10 plane-blocking line-free case with e=2, both sides of the mass270 projective dual pair take only weights 0,1,2,3. Their common ordered collision count D is at most 44. This strengthens the [cap-four/D46 checkpoint](seventeen-221-e2-weighted-blocking-agent8.md).

## 1. Plane blocking at capped mass187, J<=66

Use the tilted coefficient relation and collision-independent classical light-slice rigidity from A5 [capped rechart](seventeen-capped-rechart-agent5.md) (e7ba0f1875ade4278193522cde11f660ca4493aa) and our cap-four checkpoint. For k=11 all t<=8 and t=10,11 cases in A5/A74 apply without collision dependence: the light classification and the degree10 numerator obstructions are unchanged.

For t=9 there are either eight lights and a mass51 heavy, or seven lights and two mass34 heavies. A5's rank-one classification gives all-A or split lights. In the first configuration, the all-B active directions would give coefficient +/-4 at the heavy, with no possible residue mass51 (A74's literal field check). Thus all lights are A-only. Each of the 17 active heavy rows has profile 11 +/- 9s^8, pair cost 87, and the inactive row profile is constant3, cost51. If C is the unordered collision count in the heavy slice, 17*87+51=choose(51,2)+17C forces C=15. Every choice of eleven among the 17 mass11 centre lines has union weight >=121-55-15=51, hence equality in the pointwise overcount inequality of the preceding checkpoint. At a repeated point of weight w, all choices must contain either w or w+1 incident lines. If h of the 17 lines pass through that point, the possible incidence range is [max(0,h-6),min(h,11)]. It cannot lie in {w,w+1}: w<=6 from C=15, so h>=w+6, but then min(h,11)>w+1. Some repeated point exists since C=15. Contradiction.

For two mass34 heavies, in A-only type each heavy's 17 active directions have common coefficient absolute value |c|. The A5 field table gives (|c|, pair cost per active row)=(1,25),(2,49),(7,69),(8,53). The inactive constant2 costs17. Value 1 gives negative collision count; 2 gives C=17, 7 gives C=37, and 8 gives C=21. Both heavy slices require at least 17 unordered collisions, so J>=68. The split type still fails the affine extrapolated-centre count 52 or 36 modulo17, independent of collisions. Thus all cases impossible at J<=66, and the capped C-function is plane-blocking. A5's radial elementary-symmetric line cap then improves cap16 to cap11.

## 2. Unit-containing zero pencils: all eleven unit lines, at any collision budget with point cap <=5

Use [A74](seventeen-capped-lowmass-agent74.md) (7612fc0a5b44f9e500b58b1799537c57d977389f) Section4, including its pinned A5/A48 dependencies. We only need the mixed-pencil exclusion, not the classification of an all-unit eleven-line pencil. The geometry and separators, all-multiset signed r10 good-line test, hyperbolic concurrent obstruction and virtual parallel-transversal roots are independent of J. The split-unit Vandermonde difference uses actual crossing mass <=4 and virtual multiplicity<=3 (so not congruent to 1/2). Two changes remove the remaining collision cutoffs.

First, the r10 nine concurrent unit lines and a nonconcurrent double, no good unit: the two virtual affine branches on the double are actual at every light fibre (A5/A74). If they are distinct functions they coincide at most once; at a heavy split fibre the integer difference coefficients on the two intercepts sum to1. Both distinct virtual heights cannot be absent. At most ten missing incidences out of34, hence some branch has >=12 support sites, violating cap11. If the two branches coincide identically, there are at least eight light fibres, each with multiplicity two at the virtual height. The line itself already has mass >=16, violating cap11. This last argument replaces the former collision charge for a coincident virtual pair.

Second, in the all-concurrent mixed split, run the exact A48 [paired generator](../sims/PairedSplit18748.cpp) with its entire possible unordered collision range: 48 is 16 sites times choose(3,2), so no multiset omitted. Reject any common affine branch across sign classes, since that line has >=16 mass. The [pinned-source replay](../sims/reproduce_capped187_full_agent8.py) checks:
```
m   C   profiles/side   pairs    after strict cap   signatures
2   1      153            353         64              3
2   0      153            362         72              2
3   1    16505          62409       2008              6
3   0    16505          32546       1968              5
```
Here C is the A48 trace split coefficient normalization, not collision count. Every surviving signature has cone flag 1, all seventeen pure moment entries zero, and no forbidden-branch flags. This exhausts *all* repetitions of wing height multisets. Any repeated slope in a sign class gives line mass>=16; a common slope between classes also violates cap11. Thus all 22 nonvertical signed half-rays have distinct projective directions. Central weights are constant on the quadratic classes, so 8(a+b)+c=11; c<=5 forces c=3 and a+b=1. The A83 signed-cone threshold cited by A48 excludes 23=17+2*3 directions. This eliminates the mixed split, completing the unit-containing assertion under point cap5. No budget-pruned root or moment test is used here.

## 3. Small dual-rich collision budget at k11, e=4

All positive normals are zero-bearing since e+w<=14. Let B be those with any nonunit rich plane. By Section2 every rich multiplicity on such a normal is at least2. Each zero pencil through B has only B positive normals, their weights sum11 and lie between2 and10. Write S for the ordered rich-plane collision count; then S>=sum_B w.

If some w is 2 or3, its >=18-e-w distinct zero pencils yield disjoint partner-normal sets, giving total B weight >=w+(18-e-w)(11-w), respectively 110 or91 at e=4. If all weights >=4, each B-zero pencil has a complementary pair (4,7) or (5,6). Count distinct partners of one such pair using their zero pencils (the shared pair is counted once among the respective disjoint weight classes), giving total B weight >=142-11e=98 or138-11e=94. These estimates are A5/A74's low-excess count, here requiring only S<=34. Thus B is empty, S=0. The ordered collision identity V=S+e(e-1)-J implies J<=12. Invoke A5/A74's capped mass187 exclusion at J<=12,e<=4.

## 4. Rechart the weight-four point

The preceding checkpoint supplies m=15, line cap15, both point caps4, D<=46. If either side has a point of weight4, deleting its opposite plane gives a mass187 C-chart with line cap15, point cap4, J'<=46, hence plane blocking by Section1. For a line of mass h in its deleted plane, the parallel-plane residue is m-h; h<m since otherwise all 17 affine plane masses would be positive multiples of17, contradicting mass187. Thus w'=h-4; the sum of these weights gives e'=4 by A5's rechart formula. The rich multiplicities are exactly the opposite point weights except the deleted point, so S'=D-4*3<=34. Section3 contradicts existence of this chart. By symmetry both sides are capped at3.

The original direction plane t has support>=35 and mass49, with total surplus E=49-support<=14. Its truncation to cap2 remains double blocking and has mass>=46, so the number n3 of triples is <=3. Hence V=2E+2n3<=34 and D=J+V<=44.

Remaining: exclude triples and the double-valued excess-two case, then higher excesses and any outstanding nonblocking mass221 cases. Conditional dependencies and independent-review status are unchanged.
