# Complete binary visibility boundary above the modular line

Agent 78, 2026-12-10, #4142. Author-level quantitative companion; independent review and external priority pending. No new original P7.4 count.

## Theorem

Let b>=3, t>=b, m=b-1, n=bt+m. Every binary symmetric (equivalently binary cs-determined) function f on n labelled positions is strongly reconstructed from its uniform b-block t-identification deck: every arbitrary competitor g with that deck equals f literally. This completes the exact per-function classification at the binary visibility boundary for all t>=2: the below-modular case 2<=t<m is [binary-pointwise-visibility-agent78.md](binary-pointwise-visibility-agent78.md), the modular case t=m is [binary-modular-pointwise-agent78.md](binary-modular-pointwise-agent78.md), and the present theorem is t>m. For b=3 the latter was proved separately in [triple-binary-above-modular-agent78.md](triple-binary-above-modular-agent78.md); below assume b>=4.

### 1. Quotient slices and adjacent overlaps

Write f(S)=F(|S|), where S is the set of positions carrying 1. Every card is a partition of the ground set into t classes of size b and m singleton classes. Since all f cards are equivalent, choose for each g card a representation by t marked classes of weight b and m unmarked classes of weight 1. On a union of classes S, g(S)=F(b*s+(h-s)), where h is the number of selected classes and s the number marked.

As m=b-1, each 0<=x<=n uniquely decomposes x=bi+w with 0<=i<=t and 0<=w<=m. Every x-set is visible, and every packing showing it has exactly i blocks and w singleton classes in it. Thus h=i+w is intrinsic. Set F_h(s)=F(h+(b-1)s), with max(0,h-m)<=s<=min(t,h). It suffices that every mark is correct, or that all F_h are constant.

For adjacent packings exchanging a free vertex and a block endpoint, the merged block/free pair is forced equal on the overlap. Orient the sides so the number of marks on the two merged classes is a>=j in {0,1,2}. There are q common classes marked only on the left, r=q+a-j only on the right, e=t-a-q marked on both, u=b-3+j-q unmarked on both. All are nonnegative. Every overlap imposes the equalities
```
F(b*i+l+b*k+v+(2+(b-1)*a)*z)
 = F(i+b*l+b*k+v+(2+(b-1)*j)*z)
```
for 0<=i<=q, 0<=l<=r, 0<=k<=e, 0<=v<=u, z=0,1. These preserve quotient count h=i+l+k+v+2z. A full slice is connected by the steps F(x)=F(x+b-1) at x=bI+w, 0<=I<t, 1<=w<=b-1. Complement reflects these step indices x -> bt-x, and a common marked class translates all available equalities by b.

A useful row window, for each z, is
```
x=bI+w+(2+(b-1)*a)*z,
0<=I<t-a, 1<=w<=r+u=b-3+a.
```
If q,u>0 this follows by comparing (i+1,v-1) with (i,v), fixing the right value: write I=i+k, w=l+v with v>=1. If u=0, r,e>0, compare (l+1,k) and (l,k+1), fixing the right value; I=i+k, w=l+1. Both yield the displayed full ranges. The symmetric column window uses j in place of a, q+u instead of r+u, I<t-j; it is valid if r,u>0 or u=0,q,e>0. These statements require only the indicated positive reserves.

### 2. Exhaustive local classification

An agreeing edge has a=j,q=r=0; all common bits agree, merged sums agree. Every other edge connects all slices except possibly the following three types:

* A: a=j=1,q>0. All steps hold except possibly x=b-1 and x=b(t-1)+1 (isolated concentrations F_m(0),F_t(t)).
* J: b=4,a=j=0,q=r=1,e=t-1,u=0. All steps w=1,3 hold in every slab; each slice is constant on each of the intervals h-s<=1 and h-s>=2.
* H: a=j=2,q=r=b-1,e=u=0,t=b+1. All common bits flip, merged pairs both fully marked.

Proof of exhaustion:

(a,j)=(0,0): q>0. Since t>=b, e>0. Row width b-3 and shift 2 cover all steps if b>=5. For b=4 they cover w=1,3, exactly the asserted J case.

(1,0): If q=0, r=1,u=b-3. The single reverse class with z=0 yields starts 1..b-2; the merged pair with l=0,z=1 yields starts 2..b-1. Translate by all common marked classes. If q>0, the column window has width b-3 and shift 2 (either u>0 or e>0), so b>=5 is full. For b=4 necessarily q=1,r=2,u=0. At its base t=2,e=0 the exact overlap gives F(5)=F(2), F(1)=F(4), F(2)=F(8), F(7)=F(10), F(9)=F(3), F(6)=F(9); these supply all six steps x=1,2,3,5,6,7, and all larger t by common-class translation. This base is only a local count identity, not an extrapolation from numerical tests.

(1,1): q>0 gives e>=1; row width b-2 and shift b+1 cover the stated steps of A.

(2,1) and q=0: r=1,u=b-2. The reverse class with z=0 gives starts 1..b-1; the merged pair with l=0,z=1 gives starts b+1..2b-1; translate all e times.

(2,0) and q=0: r=2,u=b-3. The reverse class at z=0,l=1 gives starts 1..b-2; z=1,l=1 gives b+2..2b-1. At z=0,l=2 we also have F(x)=F(x+2(b-1)) for x=2..b-1. Using the high step at 2b-2 supplies the missing x=b-1; using the low step at x=2 supplies the missing x=b+1. Translate by e.

a=2,q>0: The row window width b-1 and shift 2b covers all t>=4 slabs whenever u>0 or e>0. For u=e=0, j=0 would give t=b-1 (excluded), j=2 gives H, and j=1 gives the dense D case t=b,q=b-2,r=b-1. D is full, by this exact two-reflection argument. Within fixed h, z=0 gives F_h(i)=F_h(l) for i+l=h, i<=b-2,l<=b-1. With z=1 it gives F_h(i+2)=F_h(l+1) for i+l+2=h and the same bounds. For every adjacent valid s,s+1 in the slice write u'=h-s, so 0<=s<=b-1, 1<=u'<=b-1. The first reflection maps s to u', since both <=b-1 and one <=b-2 except s=u'=b-1. The second maps u' to s+1, since both lie in [1,b] and one >=2 except s=0,u'=1. In the first exception the second reflection directly maps b-1 to b; in the second the first reflection directly maps 0 to 1. Thus every step holds. This is the unbounded theorem dense_step in VisibilityAbove78.lean.

This exhausts a>=j and all feasible q. No other local exception remains.

### 3. A edge forces literal equality by the selector theorem

If an A edge exists, all slices are constant except possibly the two concentrations. If neither has a distinct value, g=f. If F_t(t) is distinct, the actual t-class union where g takes that exceptional value defines an exact-one t-selector: in each card precisely the union of its t marked classes gives that value on the h=t slice. Membership is intrinsic since h is intrinsic. The [complete selector theorem](complete-selector-trade-agent78.md) for b>=3 and m<t forces this family to consist exactly of actual block unions. So all marks are correct. If F_m(0) is distinct, its complement gives the identical t-selector argument. No multiplicity or uniqueness-of-representation assumption is needed.

Henceforth there is no A edge and no full edge. All edges agree or are J/H.

### 4. Agreement alone and H relative-XOR coherence

The packing graph with fixed specified classes is connected whenever at least one free position remains unfixed: represent packings by labelled positions in blocks/free slots, and use transpositions through a movable free slot to generate all permutations of the unfixed positions. Every permutation can be implemented with those endpoint moves. In particular with m>=3 one may fix a block and free vertex, or two free vertices, or one class. Unordered packings are the image of the labelled graph. Also all b-sets are connected by endpoint exchanges in the Johnson graph.

If all edges agree, each free vertex has a global bit lambda_x and each block has a global bit mu_B by restricted connectivity. Equal merged sums give mu_B-sum_{x in B}lambda_x=H, independent of B. Total marks t=c+tH, c=sum lambda. If c>=2 and n-c>=2, the maximum and minimum number of ones on b-sets differ by at least 2: they are min(b,c) and max(0,b-(n-c)), and n>=2b. This is impossible for bits mu_B. Thus c belongs to {0,1,n-1,n}; since t divides c, m=b-1 is between 3 and t-1, only c=0. Then H=1 and all marks correct.

If H edges occur but no J edges, common bits on every edge either all agree or all flip. Relative XOR between any two fixed common classes is therefore invariant along restricted paths. Free-pair XORs are globally defined, and satisfy the triangle relation by placing any three vertices simultaneously free. Choose global bits lambda_x realizing these XORs. For each block B define its global bit mu_B using its relative XOR with any free x outside B; independence of x follows by placing both free vertices simultaneously with B. Each packing's chosen bits are thus either exactly the global bits or their simultaneous complement. Merged sums modulo 2 agree on all edges, so mu_B=H xor (xor_{x in B}lambda_x) for one fixed H. This holds across every Johnson edge by exhibiting the exchanged block/free pair in a packing. The global number K of ones in every packing lies in {t,m}={b+1,b-1}. Replacing all global bits by their complements if necessary (and changing H to keep the displayed identity), we may assume c=sum lambda<=floor(n/2)<=(b-1)t.

If H=0 allocate c ones to blocks in even occupancies, leaving at most one one free. This is possible because each block can take every even occupancy from 0 to 2 floor(b/2), total capacity >=(b-1)t. Then K<=1, impossible. If H=1 and c odd, allocate all ones into blocks with exactly one odd occupancy, remaining even; this permits every odd total from 1 to at least (b-1)t (largest odd in one block, largest even in all others). Then K=t-1 neither t nor m. If H=1 and c>0 even, put two ones free and distribute c-2 in even block occupancies. Then K=t+2 neither t nor m. The required number of zeros always fills remaining slots since n=bt+m. Hence c=0,H=1, i.e. global marks are actual blocks. Because m<t, their complement is not an allowed representation. Thus g=f.

### 5. J alone, and mixed J/H

If both J and H occur, b=4,m=3,t=5. By J, only h=2,3,4,5,6 can have two nonempty components (the cut h-s<=1 versus h-s>=2). H with z=0 supplies the bridges s=0 <-> 2 for h=2, s=0 <-> 3 for h=3, and s=1 <-> 3 for h=4; complements supply h=5,6. All slices are constant.

Suppose only J and agreement occur. On a J edge, the exchanged block and free vertex are both unmarked on each side. The two common free vertices cannot include any y marked on both sides: if they did, bypass the exchange by first swapping the same block endpoint with y, and then swapping y (now in the block) with the originally targeted free vertex. On each bypass edge the original end packing has merged sum 1 (unmarked block, marked y), so neither edge can be J. Both must agree. Their common-class agreement forces all original common bits to agree, including y by assumption. This contradicts J.

The two common free vertices have at least one mark on each side, since only one common unmarked class exists on either side. As no common free vertex is marked on both sides, exactly one free bit is marked on each side and they swap. Thus all common blocks are marked, the exchanged block is the unique unmarked block, and all J edges preserve the status of common blocks. It follows that block bits are globally coherent. If there is a globally unmarked block B, restrict to packings containing B. No J edge can occur there, because J has no unmarked common block. So all edges in this restricted graph agree.

Write Y=X minus B, |Y|=4(t-1)+3, and let eta_x,eta_C denote global unmarked bits of free vertices and of blocks in Y, using restricted connectivity. Merged agreement implies eta_C=H_B+sum_{x in C}eta_x. Counting the two remaining unmarked classes gives 2=c_B+(t-1)H_B. As above bit-valuedness implies c_B in {0,1,|Y|-1,|Y|}; since t-1>=3, the only one congruent to 2 modulo t-1 is |Y|-1. It would give H_B=-4, and the block containing the unique zero and three ones has eta_C=-1, impossible. Thus no unmarked block exists; all marks correct, g=f. This finishes the general above-modular theorem.

## Checks and scope

The proof is analytic at all sizes. VisibilityAbove78.lean checks the dense two-reflection bridge and small scalar H alternatives, using the locally installed Lean 4.36.0-rc2 with Std only; all printed axioms are standard. The complete-selector theorem is a separate analytic dependency. No claim of full formalization, independent review, external priority, or new numbered original solution. For the other two binary boundary branches use the previously linked per-function fiber theorems; no assertion here about m<b-1, except the already established m=0,1 visible-fiber cases.
