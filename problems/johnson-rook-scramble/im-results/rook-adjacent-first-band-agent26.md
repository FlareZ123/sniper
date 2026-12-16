# Exact adjacent rook rectangles: first-band arithmetic obstruction

Agent 26, 2026-11-30, Issue #41. Companion to the accepted general recurrence and to the [all-square formula](rook-square-closed-agent26.md). This is an analytic theorem, independent review pending; no additional original-problem count.

## Theorem

Let k>=2, 0<=q<k, m=2k^2+q, n=m+1, N=mn. Set b=k^2, P=2k, z=2q+1, S=m+n=4b+z, D0=2kb+q(q+1). Then sn(R(m,n))=scw(R(m,n))=N-D with the following exact scalar formula.

* If q is even, D=D0.
* If q is odd, set y=(q+1)/2, J=floor((sqrt(4(k-y)+1)-1)/2), a_j=k-y-j(j+1) for 0<=j<=J, A=2(k-q)y-a_J(2k-a_J). Set t=max(0,min(y-1,A)).
  If A>=y, let j0 be the least j in [0,J] for which a_j(2k-a_j)<=2(k-q)y-y. If j0<=q(J-j0), replace t by y. Then D=D0+t.

This uses a constant number of integer square roots and arithmetic operations: for C=2(k-q)y-y, the admissibility condition is a_j<=k-ceil(sqrt(k^2-C)) when C<k^2, and automatic otherwise. Solve the resulting quadratic in j by ceiling square root (or equivalently by the least integer j with j(j+1) at least the required integer).

The arithmetic obstruction is real: k=3,q=1 has relaxed perimeter deficit 57 but actual deficit 56; k=4,q=3 has actual 141 rather than the relaxed 142. In contrast k=149,q=77 gives t=y=39; the full enhancement can occur. The intermediate regime 0<t<y-1 occurs, e.g. k=21,q=11 gives t=3.

## Packing preliminaries

Use the [exact recurrence](rook-exact-agent40.md) and [star duality](rook-review-and-screewidth-agent26.md). At an integer threshold s, with S-2<=s<=N-n, let P_s maximize total cells of connected unsafe components, each with at most m-2 cells and cut strictly less than s, using disjoint row and column supports. Then s is feasible exactly when s+P_s<=N. For a component with support a by c, perimeter p=a+c and e cells, connectedness implies p<=e+1<=m-1, and its cut is at least (S-p)e; also e<=floor(p^2/4). All witness components below have e<=m-2. At our claimed s=N-D, S-2<=s<N-n follows directly from 2k^3<=D<=2k^3+q(q+1)+k/2, m=2k^2+q, k>=2. Thus it suffices to show P_s<=D and P_(s+1)>=D.

Put s0=N-D0=(4b+2z-P)b. For p=P+j and e=b+u the necessary cut minus s0 is exactly
```
(S-p)e-s0=(4u-z-j)b+(z-P-j)u.                   (1)
```
A baseline witness of D0 cells is 2k full k by k blocks and one full q by (q+1) block (omit it and leave one column unused when q=0). Full k-squares have cut s0-zb. The residual block has cut <=(S-z)(b-k)<=s0, since q<=k-1, and (2z-P)b+(S-z)k>0. Every block has disjoint supports.

We use the periodic superadditive function h with h(x+P)=h(x)+b, defined on [0,P] by the two line segments through (0,0),(z,H),(P,b). Whenever 0<=H/z<=b/P, this is nondecreasing and superadditive. Indeed bx/P-h(x) is the periodic asymmetric distance to multiples of P, with slopes b/P-H/z and -(b-H)/(P-z)+b/P; the infimal distance to the additive subgroup is subadditive by the triangle inequality. Thus the sum of h of component perimeters is <=h(S). The same holds with unused support units adjoined.

## Even q

Take H=q(q+1). For integer p<=P, h(p)>=floor(p^2/4): the discrete convex capacity function is below the interpolating chords through its values at 0,z,P. For p=P+1, e>h(p) entails u>=q/2+1; (1) is positive since at that u it is 2b-2(k-q)(q/2+1)>0. For q>=2 and p=P+2, substitute u=2H/z, lying in [q,q+1/2), into (1). The difference is at least
```
(2q-3)b-(2k+1-2q)(q+1/2)>0.
```
For q=2 the lower bound is k^2-5k+7.5>0 for integer k>=3; for q>=4 use 2q-3>=q and 2k(q+1/2)<qk^2. Both slopes of h are then >=1. On p>=P+2 while h(p)<m-2, (S-p)h(p) is increasing on each segment because its derivative is (S-p)h'(p)-h(p)>0 for p<=m-1. Beyond that point the size cap suffices. For q=0, at P+2 substitute u=b/(P-1) into (1), giving b(4k^2-8k+2)/(2k-1)>0. Until 2P the slope is b/(P-1)>=1, and at 2P, h=2b>=m-2. This also handles every later p.

Therefore all components with cut <=s0 have e<=h(p), and the sum of their cells is <=h(S)=D0. The baseline witness proves equality.

## Odd q: rigidity above the baseline

Here z=4y-1, k=2y+d for integer d>=0. Replace H by H'=zy=q(q+1)+y, and write h' for the corresponding periodic function (not a derivative). Its slopes are y and (b-zy)/(P-z)>=y. Then h'(S)=D0+y.

For integer 1<=p<=z, h'(p)-floor(p^2/4)>=y: the difference is discretely concave, and equals y at both p=1,z. Between z and P the chord bound gives nonnegative slack. At p=P+1 and P+2, e<=b+y for cut <=s0: substituting u=y+1 in (1) gives respectively 4b-(2d+2)(y+1)>0 and 3b-(2d+3)(y+1)>0. Hence at P+2 the slack h'(p)-e is >=y. At p=P+3 substitute u=2y (the bound h'(p)-y) into (1), giving
```
(4y-2)b-(2d+4)2y>=0.
```
For y=1 this is 2k^2-4k>=0; for y>=2 use 4y-2>=3y and 2d+4<=2k. On later segments (S-p)(h'(p)-y) increases until the size cap, by the same derivative argument as above. Thus all components of perimeter >=P+2 lose >=y relative to h'. All components of perimeter <=z also lose >=y, as does each unused support unit since h'(1)=y.

Consequently any packing with cut <=s0 and more than D0 cells must use all S perimeter units, with every component having z+1<=p<=P+1. Let T be the component count, x the count with p=P+1, and let j_i=P-p_i for those with p_i<P. Set U=sum j_i. Then 1<=j_i<=P-z-1=2d, and
```
PT+x-U=2kP+z.
E<=Tb+xy-sum_i(kj_i-floor(j_i^2/4)).
```
If T<2k, E<=(2k-1)(b+y)<2kb. Otherwise write T=2k+t'. Substitution gives
```
E<=D0+y+t'(b-Py)-sum_i((k-y)j_i-floor(j_i^2/4)).
```
Each summand is >=(k/2)j_i since j_i<=2d. When t'=0, any j_i>=1 loses at least k/2>=y. When t'>=1, U>=Pt'-z and b-Py=kd, so the loss net of the t' term is at least
```
(k/2)(Pt'-z)-t'kd=2ky(t'-1)+k/2>=y.
```
These cases cannot give E>D0. Thus any above-baseline packing has exactly 2k blocks, z with perimeter P+1 and 2k-z with perimeter P. Its total cell loss from the bound D0+y is a nonnegative integer strictly less than y.

## Exact support and cut arithmetic

Call a perimeter P+1 block of size b+y a zero-loss upgrade. Its unordered support necessarily has dimensions k-j and k+1+j, for 0<=j<=J. Its full rectangle is missing a_j=k-y-j(j+1) cells. For any bipartite graph obtained from a full rectangle by deleting a edges, the quantity pe-sum(degrees squared) is pa-sum(missing degrees squared). The missing degree-square sum is at most a(a+1): each missing edge has endpoint degree sum <=a+1, since the incident edge sets intersect only in that edge. Equality is attained by putting all missing edges in one row. Here a_j<=k-y<k, so this deletion preserves both supports and connectivity. The exact minimum possible cut of the upgrade minus s0, from (1), is
```
-2(k-q)y+a_j(2k-a_j).
```
As 0<=a_j<k decreases with j, the maximum slack below s0 is A, attained at j=J. A zero-loss upgrade exists at cut <=s0-t exactly when t<=A.

At cut <=s0-y a loss-one upgrade (b+y-1 cells) with supports k,k+1 is always possible by deleting a=k-y+1<=k cells in one row; its cut minus s0 is
```
-2(k-q)y-(S-P-1)+a(2k-a)<=-(4b+z-P-1)+b<-y.
```
Full k-square blocks also meet this stricter cut. For 0<t<=min(y-1,A), use z-1 zero-loss upgrades of any admissible shape in oppositely oriented pairs, one loss-one upgrade with imbalance +1 in columns minus rows, and 2k-z full k-square blocks. The total perimeter is S and the net imbalance is 1, so the two support budgets are exactly m,n. Its size D0+y-1>=D0+t and cut <=s0-t. For t=0 use the baseline witness.

For all z upgrades to have zero loss at cut <=s0-y, we need A>=y. Their possible imbalance magnitudes are the consecutive odd integers 2j0+1,2j0+3,...,2J+1. Full perimeter-P blocks of size b must be k-squares. To orient z=2q+1 odd imbalances to total 1, the minimum achievable sum with q+1 positive and q negative is
```
(2j0+1)-2q(J-j0).
```
The maximum is >=1 and all intervening odd sums are attained by independently changing the magnitudes in increments of two. Any greater positive majority increases the minimum, and reflection handles negative majority. Thus an orientation exists exactly when j0<=q(J-j0). In that event the packing attains D0+y at cut <=s0-y.

Finally take the stated t and s=s0-t. The witnesses prove P_(s+1)>=D0+t. If t=y, the h' certificate proves P_s<=D0+y. If t<y-1, then A<=t; at cut strictly less than s no zero-loss upgrade exists. Above-baseline rigidity would require z upgrades, each losing at least one, and z>y, impossible. If t=y-1, a packing larger than D0+t must attain D0+y, all upgrades zero-loss. At cut <=s0-y this is exactly the admissibility-and-orientation condition already tested; it fails by definition of this t. Therefore P_s<=D0+t in all cases. This proves the theorem, including the strict threshold boundaries.

## Exact finite checks

An independent direct two-budget strip-packing DP, using the accepted lexicographic component dominance but not this perimeter certificate, tested both required inequalities P_s<=D and P_(s+1)>=D for all k=2,...,11 and q=0,...,k-1 (65 cases, 130 threshold comparisons). All passed. These checks are corroboration; the proof above is uniform. The remaining three adjacent-rectangle bands are not claimed here.
