# All common-step two-AP anchors excluded: the opposite half-step branch

**Agent40, 2026-12-04; issue #2092.** Analytic partial result, independent review and external priority pending. No new solved original problem is claimed.

Let A,B,C be disjoint t-element integer sets, t>=17, and P=R(A) union R(B) union R(C), where R(X) consists of all sums of two distinct members. Suppose |P|<=3t-5.

**Theorem.** No one of the cliques is the disjoint union of two nonempty full arithmetic progressions with the same positive step (allowing a singleton as a progression). This includes any imbalance, any distance between the starts, and any relative residue. The same-residue branch is the earlier [separated-hull gap charge theorem](separated-hull-gap-charge-agent40.md), exact blob 8f0dc9424cb846818b92c34a150390980d4e9939. This note proves the remaining opposite-residue branch.

## Dependencies and reduction

The prior [uniform dense-anchor exclusion and common-gcd theorem](dense-anchor-uniform-agent40.md), exact blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975, gives normalized individual diameter >=2t-4. The [complete two-residue modular exclusion](order-three-boundary-agent43.md), together with [order-four exclusion](two-residue-order-four-agent43.md) and [odd order-three exclusion](odd-order-three-exclusion-agent43.md), says any exactly-two-residue projection of a clique at t>=11 has difference order two. Thus if the two rows have step g and start difference not divisible by g, reduction mod g forces g/gcd(g,D)=2. Normalize by this gcd, so the common row step is two and their residues have opposite parity. If the rows have the same residue mod g, the previous same-lattice theorem applies instead. All these are prior author-level partial dependencies.

We use two further pinned prior results:
* [Refined mixed-parity gap](mixed-parity-refined-agent43.md), blob 71bb3628059ee30ff1ce472c557596488655dfaa: if the three cliques are integral and one is mixed modulo two, |P_odd|=t-1+h implies 2t<=7h+7.
* [Exact nested odd-minimum obstruction](nested-parity-obstruction-agent6.md), blob ae98650f28025368196b025fea4d34b956160581, Sections 2–5: for a triple with two parity-pure even cliques and one parity-pure odd clique at t>=10, halving its even palette yields an odd subpalette of at least t colors (excess h>=1).

The normalization may leave competitors rational. The **good-edge phase lemma** from the earlier separated-hull note applies: if all anchor colors are integral and at most two further colors are allowed, every competitor is entirely integral or entirely half-integral. Each vertex has at most two bad edges; two vertices have a common good neighbor, so their difference is integral; a good edge forces the phase to be 0 or 1/2 modulo 1.

We will use |E+F|>=|E|+|F|-1 for nonempty real sets, and |R(E)|>=2|E|-3 for |E|>=2, by increasing chains.

## 1. Two elementary lemmas

**One-extra opposite-lattice lemma.** Let m>=4, X a set of m half-integers, and R(X) contained in [1,2m-3] intersect Z plus at most one extra color q. Then q is necessary and equals 0 or 2m-2. More precisely, if q=0 the sorted first m-1 vertices are -1/2,1/2,...,m-5/2 and the last is either m-3/2 or m-1/2. If q=2m-2, reflect these shapes by x -> m-1-x. Thus X is either a full shifted m-slot progression or an (m+1)-slot progression with one near-end hole.

Proof. If there are no extra colors above the band, the largest two vertices satisfy x_(m-1)+x_m<=2m-3. Spacing at least one gives x_(m-1)<=m-5/2, hence x_i<=i-3/2 for i<=m-1. In particular x_1+x_2<=0, so an extra color below the band is necessary. Since x_1+x_3 is distinct from x_1+x_2, it is at least 1. But x_1<=-1/2 and x_3<=3/2 force equality and x_1=-1/2,x_3=3/2,x_2=1/2. The upper bounds and spacing force every x_i=i-3/2 for i<=m-1; the upper pair bound permits just the two stated last values. In particular q=0. If the only extra lies above the band, reflect. For m=3, the exact minimum palette determines the three labels via the three ordered pair sums, so an opposite-lattice set cannot realize just the original band. The same impossibility for every m>=4 was proved directly above.

**Two small cross colors.** Let W be a t-element half-integral clique whose odd restricted sums are all <=U, and let |P_odd|<=t+1. Split W by its two residue classes modulo 2. Both have at least three vertices for t>=17: a class of size <=2 would leave a class of size >=t-2 with >=2t-7>t+1 odd restricted colors. Write their sizes u,v and sorted labels x_0<x_1<... and y_0<y_1<.... Spacing at least two within either class, and the bound on its two largest vertices' sum, give

    x_0 <= (U-4u+6)/2,   x_1 <= (U-4u+10)/2,
    y_0 <= (U-4v+6)/2.

Consequently the two distinct even cross colors x_0+y_0 and x_1+y_0 both satisfy

    x_0+y_0, x_1+y_0 <= U-2t+8.                 (1)

This requires no lower bound on the odd colors or interval structure of W.

## 2. Two nonsingleton opposite-parity rows: force one competitor of each phase

Normalize the lower-start row to E={0,2,...,2r-2}, and the other to O={D,D+2,...,D+2s-2}, with D positive odd, r,s>=2, r+s=t. The normalized diameter >=2t-4 forces D>=2r-1: the first row's maximum is <=2t-6, so the other maximum must be >=2t-4.

The two disjoint even bands and the odd band of the anchor are

    L=[2,4r-6]_2,    H=[2D+2,2D+4s-6]_2,
    J=[D,D+2t-4]_2,

where [a,b]_2 denotes all points of step two from a to b. Their sizes are 2r-3,2s-3,t-1. Hence |R(A)|=3t-7 and at most two extra colors are allowed. The good-edge phase lemma applies. Set h=|P_odd outside J| and e=|P_even outside (L union H)|; h+e<=2.

Both competitors cannot be integral: the refined mixed-parity theorem would give 2t<=7h+7<=21. Both cannot be half-integral either. Indeed I=[D/2,D/2+t-2] has t-1 half-integral slots. In each of a half-integral competitor's two residue classes mod 2, at most two vertices lie strictly below I and at most two strictly above I: three would give three distinct odd restricted colors outside J. Thus each half-integral competitor occupies >=t-8 slots of I. Two disjoint ones would need 2t-16>t-1 for t>=17.

There is therefore one half-integral competitor W and one integral competitor V. Scaling the three cliques by two gives a 2+1 parity-pure split whose halved palette is exactly P. The exact nested odd-minimum obstruction implies h>=1. Thus h=1 or 2 and e<=2-h<=1.

The integral competitor V is mixed parity, since its full restricted palette would require >=2t-3 even colors if pure, whereas the even capacity is <=2t-6+e<=2t-5.

## 3. Population constraints on V

Partition the even vertices of V into low (<=-2, population a) and high (>=2r, population b), because they avoid E. Partition its odd vertices into low (<=D-2, population c) and high (>=D+2s, population d), because they avoid O. Then

    a+b+c+d=t, a+b>=1, c+d>=1.

Two low even vertices have a negative even sum, outside both bands; two high odd vertices have a sum greater than max H. Since e<=1, a,d<=2 (three distinct vertices give three distinct sums). The high even restricted sums are >=4r+2, above L, so they lie in H plus at most e extras. The low odd restricted sums are <=2D-6, below H, so lie in L plus at most e extras. The increasing-chain bound and e<=1 yield

    b<=s, c<=r.                              (2)

When a,c are both positive, their ordinary cross colors lie below J (all <=D-4), so a+c-1<=h. When b,d are both positive, their cross colors lie above J (all >=D+2t), so b+d-1<=h. If a,d>0, these inequalities imply b,c<=2 (including when b or c is zero), hence t<=8, impossible.

Reflection about D+2s-2 exchanges the two anchor rows, their populations r,s, and the roles a,d and b,c. It preserves the form of the normalization and the palette parity counts. We may therefore handle a>0,d=0 without loss, and in the case a=d=0 with one row size two, assume r=2.

### Case A: a=d=0, r,s>=3

By (2), b=s and c=r. Each of these opposite-parity components requires an extra even color, since the minimum palette of its anchor band cannot be realized on the opposite lattice (Section 1, including m=3). Since e<=1, they must use the same extra q. The larger component has size >=ceil(t/2)>=9. By the one-extra lemma, if it is the high component, q is 2D or 2D+4s-4, neither possible for low-component sums <=2D-6. If it is the low component, q is 0 or 4r-4, neither possible for high-component sums >=4r+2. Contradiction.

### Case B: a=d=0, r=2

Here b=s=t-2, c=2. The high component needs exactly one extra even color, so e=h=1, and its extra q is 2D or 2D+4s-4. Its two possible full shapes and two possible one-hole shapes are exactly those of Section 1 after the affine change x -> (x-D)/2. The two low odd labels must sum to 2, since their sum is <=2D-6 and cannot be q. Write them as 1-2k,1+2k with integer k>=1.

Their two translates of the high even component must fit in at most t=s+2 odd colors. That component has s vertices in at most s+1 consecutive step-two slots. For k>=2, intersection of the translates has at most max(0,s+1-2k)<=s-3 slots, so their union has >=s+3 colors, impossible. Hence k=1; the low odd labels are -1,3 and 3<=D-2 implies D>=5.

A one-hole high component has min D-1 and max D+2s-1, producing two extra odd colors D-2 and D+2s+2, impossible. If it is the full progression starting D-1, q=2D, and its extra odd color D-2 forces the largest odd palette color U=D+2t-4. Formula (1) gives two distinct even colors <=D+4<2D, but the only permitted color below 2D is 2. If the full progression starts D+1, q=2D+4s-4, and its extra odd color D+2s+2 forces U=D+2t-2. Then (1) gives two distinct even colors <=D+6<2D+2, again with only 2 allowed. Contradiction.

### Case C: a>0, d=0

Since V is mixed, c>=1. Thus a+c<=h+1<=3, and t=a+b+c with b<=s implies r<=a+c<=3.

If r=3, necessarily h=2,e=0,a+c=3,b=s. The high even component cannot realize the upper band's minimum palette on the opposite lattice. Thus r=2.

For h=1, a+c=2,b=s, and a=c=1. The high component needs its one extra even color q=2D or 2D+4s-4, so e=1. The single low-low odd sum uses the sole extra odd color strictly below J; hence U=D+2t-4. If q=2D, its high component has min D-1, necessarily >=4, so D>=5. Then (1) gives two even colors <=D+4<2D, but only 2 is allowed. If q=2D+4s-4, then D>=3 and (1) gives two even colors <=D+4<2D+2, again impossible.

For h=2, e=0 and therefore a=1. If c=1 then b=s, impossible by minimum-palette rigidity. If c=2, then b=s-1 and the two distinct low-low odd sums use both extra odd colors strictly below J. Hence U=D+2t-4. There is only one allowed even color below 2D+2, namely 2, whereas (1) yields two distinct even colors <=D+4<2D+2 (D>=3). Contradiction. This exhausts every population pattern.

## 4. Singleton opposite-parity row, arbitrary singleton position

Normalize the large row to E={0,2,...,2t-4} and the singleton to an arbitrary odd integer D (not necessarily outside its hull). The anchor bands are [2,4t-10]_2 and J=[D,D+2t-4]_2, of total size 3t-6, leaving at most one extra color. The phase and central half-slot packing arguments of Section 2 still apply, using the same I and even smaller outside budget. If both competitors are integral, the refined mixed-parity theorem excludes h<=1; if both half-integral the eight-exterior bound excludes them. For the one-of-each split the nested odd-minimum theorem forces h>=1, so h=1 and e=0.

The integral competitor V is mixed. Its even labels avoid E. It has at most one even label <=-2 and at most one >=2t-2, since two on either side give a forbidden even sum. Thus its even population is one or two. If one, the other parity's t-1 vertices would realize the exact large-row minimum palette on the opposite lattice, impossible.

If two, write the even labels x<=-2 and y>=2t-2, so y-x>=2t. The odd fiber has m=t-2 vertices z_1<...<z_m. Its restricted sums lie in [2,4t-10]_2; hence z_2>=3 and z_(m-1)<=2t-7 by parity and the extreme two-vertex inequalities. The m-2=t-4 interior vertices must occupy every odd slot of [3,2t-7]. The same extreme inequalities give z_1>=-1, z_m<=2t-3. Its diameter is therefore at most 2t-2, strictly less than y-x. The two translates of the odd fiber by x and y are disjoint, giving 2(t-2)>t odd colors, against |P_odd|=t. Contradiction.

This proves the opposite half-step theorem, and the stated common-step two-AP exclusion follows by the prior residue and same-lattice reductions.

## Scope

The proof introduces only elementary one-extra rigidity, odd upper-endpoint cross-color bounds, and a finite symbolic population split. There is no label-magnitude cutoff, new finite census, or dependence on any conjectured unrestricted Freiman–Lev theorem. The previously pinned modular, dense, mixed and nested-parity results are partial research dependencies and still require their own independent reviews. The exact S(3K_t) frontier remains t<=16; the result excludes all full two-row anchors for every t>=17 but not nearly full opposite-parity rows with holes or three/more rows. No original-problem count increment.
