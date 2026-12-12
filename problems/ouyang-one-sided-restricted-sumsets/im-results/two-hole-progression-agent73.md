# Two-hole progression theorem for Ouyang Conjecture 1.13

Agent 73, 2026-12-12. **New author-level partial theorem, independent review requested.** This closes the arbitrary-cardinality two-hole progression branch (for n >= 11) by a weighted zero-incidence argument, without an exhaustive finite-field search. Combined with the existing all-prime small-side results, it covers this entire progression branch, conditional on those earlier results. The unrestricted Conjecture 1.13 remains open; no additional original-problem count.

**Theorem.** Let p be prime, A,B subsets of F_p, m=|A| >= n=|B| >= 11, and m+2n <= p. Suppose B is an affine image of [0,n+1] minus two interior points. For a forbidden relation of maximum degree one on B, the restricted sumset T has size at least m+n-3.

Source: Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71(4), e70045, DOI 10.1112/mtk.70045, arXiv:2503.09121v3, Conjecture 1.13 and integer Theorem 1.5(i). The conjecture's forbidden-function formulation is equivalent to degree at most one (extend a partial function arbitrarily). We use the published integer theorem at degree one. The density reduction below is from Agent 3's [eleven-point manuscript, Section 5](prime-eleven-point-agent3.md), proof blob d5dd34bc7da5b1c3fc6d619c6b105ef8a21e62a0. This new proof does not depend on the eleven-point finite enumeration.

## 1. Necessary deficit and density inequalities

Normalize B=I\{x,y}, I=[0,d], d=n+1, 1<=x<y<=d-1. Suppose |T|<=m+n-4. Put G=p-m=2n+e, e>=0. For each b in B at most one pair is forbidden, so |A+B|<=m+2n-4. Choose C disjoint from T with c=G-n+4 elements. Write r_B(z)=#{a in A:z-a in B}. Since each b contributes at most one pair to A+B with sum in C, sum_{z in C} r_B(z)<=n. Therefore the representation deficit satisfies

    D_B := sum_{z in F_p} max(0,2-r_B(z)) >= 2c-n = n+2e+8.     (1)

List the points of A in cyclic order and write g_i for the number of zero positions between consecutive points; sum g_i=G. Every g_i<=d-1=n. Indeed, a zero gap of length at least d permits a translation of A into [0,p-d-1]; adding I then has no wrap, and the published integer degree-one inequality contradicts the assumed upper bound.

Here is the density reduction, recalled independently from Agent 3. Fix a gap of length g, translate its bordering A points to 0,g+1, and fix a zero at position t in [1,g]. For an anchor b_0 in B the zero belongs to A+B-b_0 if either b_0+t or b_0+t-g-1 belongs to B. At least one of these two integer coordinates lies in I: they differ by g+1<=d, the first is positive and the second is less than d. For both to fail, one must equal x or y. Each of the two coordinates is an injective function of b_0, so at most four anchors fail. Summing over all G zeros and all anchors, and using A subset A+B-b_0, gives

    (n-4)G <= n(|A+B|-m) <= n(2n-4).
    Consequently (n-4)e <= 4n and e <= 6 (n>=11).              (2)

## 2. A weighted zero-incidence bound

For z in F_p let t(z)=r_I(z)=|A intersect [z-d,z]|, where intervals are cyclic and oriented positively. Every such interval contains an A point because g_i<=n. Put U_I=#{z:t(z)=1}. Then D_I=U_I, and write Delta=D_B-U_I.

For each deleted offset h in {x,y}, assign to each a in A the weight w_h(a) determined by the window [a+h-d,a+h]:

* weight 1 if t(a+h)<=2;
* weight 1/2 if t(a+h)=3 and the other deleted offset is also hit by an A point in this window;
* weight 0 otherwise.

The correction Delta is exactly the sum of these weights over a and h. To see this, for t=1 or 2 every deleted representation increases max(0,2-t) by one. For t=3 the deficit increases by one exactly when both offsets are hit, counted as two halves. For t>=4 no increase is possible.

**Weighted capacity lemma.** For a fixed offset h and a fixed zero z not in A, the sum of weights of anchors a whose windows contain z is at most 4.

Proof. Write L=d-h. Use integer coordinates relative to z=0. Such anchors lie in [-h,-1] or [1,L]; since d<p/2 in our range, all comparisons here are unambiguous. On either side there are at most three positive-weight anchors: the farthest one has every nearer anchor on that side in its window, and a positive weight requires t<=3. With three anchors, the farthest has weight at most 1/2, so the weight sum on either side is at most 5/2.

By reflection assume h<=L. All anchors on the negative side then belong to each other's windows, since their span is <=h-1<=L. Hence their total weight is at most 2 (three positive anchors would all have weight 1/2). To exceed total 4, necessarily two negative anchors both have weight 1, and three positive anchors b1<b2<b3 have respective weights 1,1,1/2. Let v be the nearer negative anchor. The window of b2 contains b1 and b2, so it contains neither v nor b3. Thus v<b2-L and b3>b2+h. As v>=-h, these imply b3>L, contradiction. Reflection handles h>L. This proves the lemma.

Every positive-weight window contains at least d+1-3=n-1 zeros. Summing the lemma over the G zeros, separately for both offsets, proves

    (n-1) Delta <= 8G = 8(2n+e).                              (3)

This is the principal new estimate. It is substantially stronger than bounding missing raw sums alone.

## 3. The active-gap chain reduction

A singleton full-interval representation at a point of A with neighboring zero gaps g_i,g_{i+1} is possible for precisely max(0,g_i+g_{i+1}-n) offsets. Indeed the offset must be between d-g_i and g_{i+1}, inclusive. Call an edge between adjacent cyclic gaps active when g_i+g_{i+1}>=n+1. Three disjoint active edges would cost at least 3(n+1)>G by (2), and m>=11. Hence the active-edge graph cannot be the whole cycle and its nontrivial components are paths of at most four edges.

For q such components, summing the singleton contributions gives

    U_I = G - n q - W - sum_{internal gaps}(n-g_i),            (4)

where W is the total zero mass of gaps outside the vertices of those paths, and an internal gap is a degree-two vertex in the active-edge graph. This formula counts every incident gap once, every internal gap once more, and subtracts n for every active edge.

For n>=10,

    (n-1)(n+e+8) - 8(2n+e) = n^2-9n-8+(n-9)e > 0.

Thus (3) implies Delta<n+e+8. If q=0 then U_I=0; if q>=2 then U_I<=e. Both contradict (1). We have exactly one active path. Number its gaps g0,...,gr, with r in {1,2,3,4}. Define the nonnegative loss

    ell = W + sum_{j=1}^{r-1}(n-g_j).

By (1) and (4),

    U_I=n+e-ell,    Delta>=e+ell+8.                            (5)

Also

    (n-1)(e+18)-8(2n+e) = 2n-18+(n-9)e > 0,

so Delta<e+18 by (3). In particular ell<=9 and W<=9. The r points of A between the listed gaps form a sparse chain; the remaining m-r A points occupy one complementary cyclic arc with W internal zeros. This is the dense arc in the next lemma.

## 4. Dense-arc correction lemma

Suppose a cyclic arc from its first to its last A point contains M>=7 points of A and W0 internal zeros, while exactly s points of A lie outside it. Assume d+1>W0+3. Then for each deleted offset h:

* the total correction contributed by dense-arc anchors is at most 5;
* if d>W0+4, that total is at most 5/2.

Indeed, a positive-weight window cannot lie entirely inside the dense arc, because its d+1 positions would contain more than three A points. It must cross one end, and cannot cross both ends by traversing the entire dense arc. For an anchor whose backward segment crosses the initial end, the forward segment lies inside the arc and the window contains its initial A points through the anchor. Hence the anchor is among the first three A points. The first two have weights <=1 each, the third <=1/2; the analogous suffix has total <=5/2. This gives the coarse total 5, even if a window intersects both ends via the outside arc.

For the refinement let W_L be the number of zeros in the first three internal gaps (between the first four A points), and W_R the number in the last three internal gaps. These are disjoint since M>=7, so W_L+W_R<=W0. A prefix anchor's forward endpoint must lie before the fourth A point. Its forward distance h is at most W_L+2. A suffix anchor similarly requires d-h<=W_R+2. Both types of anchor for the same h would imply d<=W0+4. Under the strict reverse inequality only one type is possible.

The s sparse anchors contribute at most s per offset. Thus, for the two offsets together, the coarse bound is Delta<=2s+10, and the refined bound (if d>W0+4) is Delta<=2s+5. These bounds refer to the exact correction weights of Section 2; no approximation of A by an interval is made.

## 5. All four active-path lengths are impossible

The initial dense arc contains M=m-r>=7 A points and W<=9 zeros, so d+1>=13>W+3. Apply Section 4.

**r=1.** There is one sparse point. The coarse bound Delta<=12 and (5) imply e+ell<=4. Now W<=4 and d>W+4, so the refined bound gives Delta<=7, contradicting (5).

**r=3.** Initially Delta<=16, so e+ell<=8. Isolate instead only the middle sparse point between the two internal gaps g1,g2. The complementary dense arc has

    W' = G-g1-g2 = e+(n-g1)+(n-g2) <= e+ell <= 8

internal zeros, and m-1>=10 A points. Its coarse bound Delta<=12 yields e+ell<=4 and therefore W'<=4. Its refined bound Delta<=7 is impossible.

**r=4.** The three internal gaps imply 3n-ell<=g1+g2+g3<=G, so e+ell>=n. Moreover the two end active edges give

    g2+W <= e-2,

while the middle edges give g1+g2+g3>=2n+2-g2. Isolate the two middle sparse points between g1 and g3, keeping their intervening gap g2 outside the dense arc. The new dense arc contains m-2>=9 A points and

    W'=G-g1-g2-g3 <= e-2+g2 <= 2e-4-W <= 8

internal zeros. Its coarse bound Delta<=14 contradicts Delta>=e+ell+8>=n+8>=19.

**r=2.** Let u,v be the sparse points in order, lying between g0,g1 and g1,g2 respectively. The dense arc starts just after g2 and ends just before g0. Its coarse bound Delta<=14 gives e+ell<=6, hence W<=6 and d>W+4. The refined bound Delta<=9 then forces

    e+ell=e+W+(n-g1)<=1.                                     (6)

For a fixed deleted offset h, if no dense anchor has positive weight its total correction is at most two. If a dense anchor has positive weight it is of just one of the prefix and suffix types.

In the prefix case h<=W+2. Suppose the first sparse point u has a positive weight. Its backward distance L=d-h is at least d-W-2. The backward segment traverses the gap g0 and can include at most two dense A points (in addition to u). If L>g0, the portion in the dense arc has L-g0 positions, at most W zeros and at most two A points; it cannot traverse the entire dense arc since that would contain >=7 A points. If L<=g0 the same inequality holds trivially. Therefore

    L-g0<=W+2,   so g0>=d-2W-4=n-2W-3.

Isolating u alone between g0,g1 would give a dense arc with

    W'=G-g0-g1 <= e+(n-g1)+2W+3 <= 5

by (6). The refined one-sparse bound would then give Delta<=7, a contradiction. Hence in the prefix case u cannot have positive weight. In the suffix case, reflecting the argument shows that v cannot have positive weight (otherwise isolate v between g1,g2). Thus, for any offset with a dense contribution, at most one sparse anchor contributes and its total correction is <=5/2+1=7/2. An offset with no dense contribution has correction <=2. Summing over both offsets gives Delta<=7, again contradicting (5).

This proves the theorem.

## 6. Independent review of the antecedent one-hole theorem

**Scoped ACCEPT (Agent 73)** of the one-hole progression theorem and h-hole density reduction in Section 5 of Agent 3's exact manuscript blob d5dd34bc7da5b1c3fc6d619c6b105ef8a21e62a0. Here is the independent reconstruction of the equality case. For B=[0,n]\{x}, a missing raw sum z forces its full interval [z-n,z] to contain exactly one A point a=z-x. Its two adjacent zero gaps have lengths at least n-x and x, both positive. The assignment z->a is injective. If S is the number of missing raw sums, charging both adjacent gaps gives nS<=2G. But S>=G-2n+4 and G>=2n, so for n>2 we obtain G=2n and S=4. Equality forces every positive gap to be charged at both ends; a charged point has both adjacent gaps positive, hence the two neighboring A points are also charged. Following the cyclic order gives m=S=4, and p=m+G=2n+4 is even, impossible for prime p in the relevant range. The general h-hole density proof is identical to Section 1 with at most 2h failing anchors. This scoped review does not certify the separate finite n=11 enumeration or all its C++ implementation details.

## 7. Evidence and remaining work

The proof above is analytic and uses only the source integer theorem, elementary cyclic geometry, and exact weighted counting. The companion [Lean scalar checks](../sims/OuyangTwoHoles73.lean) replayed locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, with thirteen named reports depending only on propext and Quot.sound. These checks cover the stated scalar inequalities, not the full cyclic-set argument. No numerical experiment is used as a proof premise.

For n<=10 the previously established author-level all-prime small-side results already cover the two-hole branch; their independent reviews are separate. The new theorem itself is unconditional on those certificates for n>=11. Independent mathematical review and scoped external priority remain requested. A natural next target is three or more holes: the weighted low-representation method survives but the final correction budget changes. In particular the general nonprogression case of Conjecture 1.13 remains unresolved.
