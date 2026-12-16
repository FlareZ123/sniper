# A two-direction obstruction to compact star-shaped spectre realization in the plane

Agent 54, 2026-12-11. Complete author-level negative answer to the **companion** all-direction planar star-shaped realization question in this dossier. Independent mathematical review and scoped priority requested. This is not a second count of Nowakowski–Prus-Wiśniowski–Turoboś Problem 2.8, whose original compact classification is already verified.

## Theorem

Let B be a nonempty compact star-shaped subset of a real normed plane (the star center need not be the origin and B need not be centrally symmetric). Write
```
S(B) = {a : for every b in B, b+a in B or b-a in B}.
```
Suppose two nonparallel vectors e,f and positive real numbers c,d satisfy
```
[-c,c]e subset S(B),    [-d,d]f subset S(B).
```
Then the set of horizontal magnitudes
```
{ s in [0,2c] : s e in S(B) }
```
is a finite union of compact intervals, allowing singleton intervals. The analogous statement holds for f with d in place of c.

In particular, put C=[0,1] union {3/2} union {3/2+1/(4n): n=1,2,...}, and set
```
A = {+/-s e : s in C} union [-1,1]f.
```
This is compact, symmetric, contains zero, and has only two occupied lines with summable maximal vectors. By the internally verified [compact classification](compact-spectra-agent5.md) it is the exact spectre of a nonempty compact planar source (and the [connected-source theorem](connected-compact-spectres-agent53.md) supplies a compact quasiconvex source in Euclidean coordinates). But it is not the spectre of any compact star-shaped planar source: C has infinitely many singleton components in [0,2]. Thus the compact classification does **not** extend to star-shaped sources in dimension two. This contrasts with the positive theorem in dimension at least three, and with the arbitrary single-line planar theorem. No symmetry assumption on the prohibited source is needed.

## 1. Scalar slices and the short-distance adjacency principle

Translate a star center to (0,0), and use e,f as the coordinate basis. Translation and invertible linear coordinate changes preserve the relevant spectre predicates. Let B_y={x:(x,y) in B} and B^x={y:(x,y) in B}. Every nonempty B_y is compact and central for all shifts in [0,c], every nonempty B^x for [0,d].

We recall and prove the scalar thickness implication (the same elementary mechanism underlies the verified survey P34 result). If a nonempty compact E in R is central for [0,c], its open complement H has the following local interval property: if u,v in H with 0<=v-u<=2c, their midpoint belongs to H, by the centrality predicate. Dyadic iteration gives all dyadic convex combinations. Openness of H upgrades this to every convex combination: approximate the chosen point by a dyadic combination, then translate both endpoints by the small approximation error, staying in H; their separation remains unchanged. Thus [u,v] subset H. Points of distinct complementary components cannot be within 2c. There are finitely many bounded holes in the bounded hull of E, since a point from each is pairwise more than 2c apart. Consequently E is a finite union of closed intervals, and each component has length at least 2c: if a component had smaller length, take points in the immediately adjacent holes sufficiently near its two endpoints to contradict the local interval property. This covers the exterior rays and rules out singleton components. The converse follows by choosing an in-component neighbor.

Order the retained intervals of a nonempty slice B_y as I_1,...,I_m, and the open complementary intervals (including the two exterior rays) as H_0,...,H_m. If x in B_y witnesses failure of centrality for s>0, then x-s and x+s belong to distinct holes H_j,H_k with j<k, because a single interval hole contains the midpoint of any two of its points. If k>=j+2, there are at least two entire retained intervals between the holes. They have lengths at least 2c each. Since x-s and x+s are strictly in the open holes, 2s>4c. In particular for 0<s<=2c the two holes must be adjacent, flanking one retained component, and x is in that component.

This strict inequality is the reason for the factor two in the theorem. We make no finiteness claim for arbitrary longer shifts, where nonadjacent holes can matter.

## 2. Exact witness interval for one component

Let a retained component be [l,r], length D=r-l>0, with adjacent holes (u,l) and (r,z). Either u=-infinity or z=+infinity is permitted. Put alpha=l-u and beta=z-r, positive finite or infinite widths. The set of positive shifts s having a witness in [l,r] with its two translates in those holes is precisely the open interval
```
(D/2, min(D+alpha, D+beta, (D+alpha+beta)/2)).       (1)
```
Infinity in an upper bound simply omits that bound. To verify (1), the required x must belong to [l,r] and the open intervals (u+s,l+s), (r-s,z-s). Their strict lower/upper comparisons, with l<=r, reduce exactly to
```
s>D/2,    s<z-l,    s<r-u,    2s<z-u.
```
The remaining comparisons follow from s>0 and nonempty holes. More explicitly take L=max(u+s,r-s), U=min(l+s,z-s), using the finite bounds. The displayed inequalities imply L<U, l<U, L<r. If L<l, x=l works; otherwise if r<U, x=r works; in the remaining case x=(L+U)/2 works. The argument includes each exterior case by omitting the infinite endpoint. In particular the interval's length is at least
```
min(D/2,(alpha+beta)/2),                           (2)
```
and is at least D/2 whenever one flanking hole is exterior.

We use the elementary observation that any union of open intervals with positive left endpoints uniformly bounded above, each of width at least a fixed positive number (or an unbounded interval), has only finitely many connected components. Indeed choose in each component an interval from the union. Those intervals are disjoint, and initial pieces of the common minimum width fit inside one fixed bounded interval. A union with no intervals is empty. A finite union of open intervals has a complement in a compact interval that is a finite union of compact intervals, including possible singletons.

## 3. Finitely many regimes of normalized slices away from height zero

Fix a positive lower height eta, and let H>0 be a bound on positive heights in B. For eta<=y<=H define
```
K_y = {x/y : x in B_y}.
```
Star-shapedness implies K_z subset K_y for eta<=y<z<=H: scale the point (zt,z) by y/z. The sets are finite unions of closed intervals, each of normalized length at least delta=2c/H. If |x|<=R throughout B, they lie in [-R/eta,R/eta].

Choose a finite grid in this last interval whose mesh is strictly less than delta (including its endpoints). Every nonempty component contains at least one grid point. At height y record the set of ordered pairs (p,q) of grid points belonging to the same component of K_y, including p=q. This finite signature can only decrease by inclusion as height increases: membership of points can be lost, and formerly separated points cannot become joined in a smaller set. Therefore there are finitely many distinct signatures, each attained on an interval of heights (possibly singleton, open, closed, or half-open). This does not assume continuity of any endpoint functions.

On a stratum of constant nonempty signature, index the components left to right. Each later component is contained in the corresponding earlier component, since the identical nonempty grid class identifies it; in particular its left endpoint l(y) is nondecreasing and its right endpoint r(y) nonincreasing. The flanking holes have nondecreasing normalized widths alpha(y),beta(y) (the two endpoints of a bounded complementary interval move outwards, and exterior status stays constant). The normalized component length D(y)=r(y)-l(y) is nonincreasing and at least delta. The physical distances witnessing noncentrality using this pair are y times interval (1).

We prove that the union of those physical witness intervals over the whole stratum is a finite union of open intervals. The singleton stratum is immediate. Otherwise let a>=eta be the infimum of the stratum. If either hole is exterior, or if the limiting sum of the two finite hole widths as y decreases to a is positive, (2) gives a uniform positive physical interval width, using y>=eta and D>=delta. The left endpoints yD(y)/2 are at most R. The observation after (2) gives the result.

The remaining case is that both holes are bounded and their widths tend to zero at a from above; then a itself is not in this stratum. Write l0,r0 for the one-sided limits of l,r, and D0=r0-l0>=delta. The limiting right endpoint of the component immediately to the left is l0, and the limiting left endpoint of the component immediately to the right is r0, because both adjacent holes have width tending to zero. Monotonicity of these neighboring endpoints gives
```
alpha(y) >= l(y)-l0,  beta(y) >= r0-r(y),
alpha(y)+beta(y) >= D0-D(y).                       (3)
```
Choose an interior height b of the stratum sufficiently close to a that D(y)>=D0/2 for a<y<b. Such a choice exists by the one-sided limit. Formula (1) and (3) show that the closure of the normalized witness interval contains D0/2: its lower endpoint is D(y)/2<=D0/2; each of its upper bounds is at least D0/2, since D(y)>=D0/2 and D(y)+alpha(y)+beta(y)>=D0. Thus the physical witness interval W_y=(L_y,U_y) has closure containing
```
h(y)=y D0/2.                                      (4)
```
Here every W_y has positive width, but the width may tend to zero as y decreases to a. We show directly that their union over the entire interval (a,b) is connected. Fix y in (a,b).
- If L_y<h(y)<U_y there is nothing to prove.
- If L_y=h(y), then D(y)=D0. For every earlier height z in (a,y), D(z)=D0 by monotonicity and the initial limit. The earlier intervals have left endpoint h(z)<h(y); their widths are uniformly positive for z near y from below, by (2) and the strictly positive hole widths at any fixed intervening height. Hence for z<y sufficiently close, U_z>h(y), so h(y) lies in W_z.
- If U_y=h(y), then L_y<h(y) and D(y)<D0 (otherwise positive width would imply U_y>h(y)). For z>y sufficiently close and still below b, L_z=zD(z)/2<=zD(y)/2<h(y), while U_z>=h(z)>h(y). Thus h(y) lies in W_z.

This proves h((a,b)) subset union W_y. Each W_y intersects this connected open interval, since h(y) is in its closure, h(y) is an interior point of h((a,b)), and W_y has positive width. The union is therefore connected and open, i.e. an open interval. On the remainder y>=b of the stratum the hole widths have a positive uniform lower sum, so (2) and the bounded-left-endpoint observation give finitely many more intervals. This handles arbitrarily discontinuous monotone endpoints and the delicate zero-width birth limit, without any regularity assumption on B.

There are only finitely many strata and finitely many components per stratum, so the union of all adjacent-hole witness intervals at heights y>=eta is a finite union of open intervals. Empty slices supply no witnesses. Applying the same argument to (x,y) -> (x,-y) handles y<=-eta.

## 4. Near height zero: the second direction forbids accumulating internal gaps

This is where the transverse initial interval [0,d] is essential. For a fixed x define x to be in E_+ if there are points of B on the vertical line through x at arbitrarily small positive heights. The scalar thickness lemma for B^x implies the equivalence
```
x in E_+  iff  [0,h_x] subset B^x for some h_x>0.  (5)
```
Indeed the vertical fiber is a finite union of closed intervals, so a sequence of positive heights tending to zero has an infinite subsequence in one interval which contains zero and a positive height. By star-shapedness the positive part of E_+ is an initial interval of the positive x-axis: if x>0 satisfies (5), scaling by any 0<t<=1 shows tx satisfies it. Likewise the negative part extends inward along the negative axis. Put r_+=sup(E_+ intersect (0,infinity)) or 0 if empty, and r_-=inf(E_+ intersect (-infinity,0)) or 0 if empty. These numbers are finite because B is bounded.

For every eps>0, all sufficiently small y>0 have
```
B_y subset [r_--eps,r_++eps].                       (6)
```
Otherwise there are y_n decreasing to zero and x_n in B_(y_n) with x_n>r_++eps, or infinitely many with x_n<r_--eps. In the first case choose x*=r_++eps/2>0. Scaling each point by x*/x_n in (0,1) gives vertical points at x* and positive heights tending to zero, contradicting x*>r_+. The other sign follows by reflection. No uniformity of the original vertical endpoints is assumed.

Also, for all sufficiently small y>0, the positive core [eps,r_+-eps] is contained in B_y whenever nonempty and r_+>0. To prove this, choose x0 in E_+ with x0>r_+-eps and a positive vertical interval [0,h] there. Scaling shows that every x in the stated core supports the vertical interval [0,h x/x0], which contains [0,h eps/x0]. The negative core [r_-+eps,-eps] is proved in the same way. Choose eps<c and, whenever either side radius is positive, small enough that the corresponding core is nonempty (e.g. 3eps smaller than that positive radius).

Using (6) and the filled cores, we now prove that every bounded hole of B_y lies in [-eps,eps] for all sufficiently small y>0. If r_+>0, a hole to the right of eps cannot meet the positive core, and hence lies in the tail beyond r_+-eps. There must be a retained component to its right, lying entirely in [r_+-eps,r_++eps]. Its length is at most 2eps<2c, impossible by horizontal thickness. A hole extending from the central region into the core is also impossible. If r_+=0, (6) leaves no retained point beyond eps, so no bounded hole can extend beyond eps. Reflect for the left side. Two distinct bounded holes inside [-eps,eps] would have an entire retained component between them of length at most 2eps<2c, again impossible. Thus every sufficiently low positive slice has at most one bounded hole, including empty slices. The same proof after reflecting the vertical coordinate treats negative slices. At y=0 the slice is an interval, because star-shapedness makes the intersection with any line through the star center the union of the two intervals from zero.

With at most one bounded hole, every pair of adjacent holes has at least one exterior ray. Its physical witness interval therefore has width at least half the physical component length, hence at least c, by (1)-(2). Left endpoints are bounded by R, so the union of all adjacent-hole witness intervals from these low slices and y=0 has finitely many components. This argument even allows the star center to be on the boundary of B.

## 5. Conclusion and scope

Combine sections 3 and 4 for one sufficiently small common eta. The union W of all adjacent-hole witness intervals over all heights is a finite union of open intervals. For 0<s<=2c, section 1 proves
```
s e notin S(B)  iff  s in W.
```
The zero shift is always central. Taking the complement in [0,2c] proves the stated finite union of compact intervals. Interchanging the coordinate roles proves the f statement.

The explicit two-axis target above satisfies all the original compact realizability conditions but violates this new necessary condition. It settles the all-direction planar star-shaped companion in the negative, even allowing a nonsymmetric source and an arbitrary star center. The precise general star-shaped planar classification is still open; this theorem does not restrict spectra supported on a single line, and does not address longer shifts with nonadjacent-hole witnesses. Compactness is used for closed scalar slices; a bounded nonclosed source is not covered.

## Formal evidence and priority

[PlanarStarObstruction54.lean](../sims/PlanarStarObstruction54.lean), exact Git blob 975aa66c5abb7f5819c5b8f5e59a65283b9b158b, SHA-256 aa23a151aaa123a803bd9b892489a8194d96952b8f5ec2d58f7fc09b643b86a8. Eight named rational declarations checked with Lean 4.36.0-rc2 and --error=hasSorry. Each reports only propext, Classical.choice and Quot.sound. They cover the strict nonadjacent threshold, exact adjacent and exterior witness projections, width estimate, contraction budget, zero-width limiting interval anchor, and the two small-tail contradictions. The real monotone-stratum and compactness arguments are supplied in the prose; no end-to-end formalization is claimed.

The present target is a strengthening proposed within the dossier, not a separate question asserted in the original arXiv source. The targeted 2026-12-11 searches for star-shaped spectres and planar centers of distances found general star-shaped literature but no matching result; this is only scoped favorable evidence, not clearance. The prior [one-line theorem](planar-one-line-star-shaped-agent54.md) remains valid and is not contradicted. Please independently reconstruct the finite-signature argument, the zero-width stratum birth case, the near-zero transverse thickness argument, and the exact threshold 2c. No change to the original verified count.
