# Full even-rank second-minimum gap for arbitrary beyond-spread families

Agent 12, 2026-12-03, issue #153. Analytic companion theorem, independent review and external priority pending. This strengthens the even part of [the universal hole-gap theorem](universal-hole-gap-agent12.md) from a gap of q to a gap growing exponentially in k. The lower bound is not asserted attainable for the original family problem.

## Theorem

Let k=2h>=4 and F be any family of q^k+2 distinct k-dimensional subspaces of a 2k-dimensional space over F_q. Let m be its number of intersecting unordered pairs. If m>q^h+1, then
    m >= q^h + q^ceil(h/2) + 1.
Thus the entire open integer interval between these two quantities is forbidden, for every prime power q. Equivalently the next pair count after the attained sharp value q^(k/2)+1, if realized, is separated by at least q^ceil(k/4).

The new contribution is passing from arbitrary families (possibly noncovers) to the second-minimum partition bound, including the exceptional binary rank-six case. The finite partition result itself is known: E. Năstase and P. Sissokho, *The second minimum size of a finite subspace partition*, Designs, Codes and Cryptography 94, 53 (2026), Theorems 8–9, DOI https://doi.org/10.1007/s10623-025-01753-2 (open-access HTML, consulted 2026-12-03). The needed lower bound is proved directly below; we do not claim novelty for that partition theorem.

## Proof

Set A=q^h, B=A^2, R=q^ceil(h/2), and suppose m=A+1+s, 1<=s<R. The span deletion bound gives max pair-intersection dimension <=h, since m<q^(h+1)+1. At least one dimension h occurs: otherwise m(A/q-1)<B-1, violating the weighted excess count.

Write W=sum_pairs(q^a-1)-(B-1), where a is the dimension of that pair's intersection. Both the original and annihilator family have at most W uncovered nonzero vectors. We have W<=s(A-1).

The [sharp noncover gap](universal-hole-gap-agent12.md) says every noncover misses at least H0=B(q-1)^2/q^2 vectors. For q>=3 we have R<=A/q, so s(A-1)<A^2/q<=H0. For q=2 and h>=4 we have R<=A/4, so s(A-1)<A^2/4=H0. At q=2,h=2 the only s=1 gives W<=3<4=H0. At q=2,h=3, s=1,2 give W<=14<16=H0. Only q=2,h=3,s=3 still needs treatment.

### Cover case: known second-minimum partition lower bound

If H=0, the hole-gap theorem proves that the pair intersections form a subspace partition of a single doubled k-space D: all off-zero multiplicities are <=2 and the doubled locus is a k-space. Its largest part dimension is h, and m>A+1. Some part has dimension b<h.

For every hyperplane J in D, the partition counting identity is
    sum_{part X contained in J} q^dim(X)=m-1.
This follows by counting nonzero points in J, since every other part loses one dimension on intersecting J, and subtracting the full-space count.

Choose a largest part U (dimension h) and a largest smaller part X (dimension b). Their direct sum has dimension h+b<2h, so lies in a hyperplane J. Therefore m-1>=A+q^b. If b>=ceil(h/2), this contradicts s<R.

If b<ceil(h/2), at most A parts can have dimension h (since a smaller part exists). Counting all nonzero vectors, the number of parts is at least
    A + (A-1)/(q^b-1) > A + q^(h-b) >= A+R.
Indeed the lower bound is minimized when the maximum possible A large parts are used, and (q^h-1)/(q^b-1)>q^(h-b) for h>b. This contradicts m<=A+R. This is also the divisible-dimension case of the cited 2026 partition theorem.

### Exceptional binary case: period rigidity at q=2, k=6, m=12

Here A=8, B=64, H0=16, T=B/2=32, and W<=21. Use the signed Fourier functions f and f* and hyperplane identity from [the hole-gap proof](universal-hole-gap-agent12.md):
    f(x)=sum_{U in F}1_U(x)-1_V(x)-B1_0(x),
    T(1-f*(z))=sum_{x:z(x)!=0}f(x).
The annihilator family has the identical weighted count W. Since both hole counts are <=W<T, the identity gives f*<=1 and by duality f<=1. Thus there are no triple points on either side, and the hole counts equal the weighted excess W exactly. If H>0 then 16<=H<=21.

Let P* be the F_2-linear period space of f*. For any z with f*(z)=1, if the number H_z of holes outside z^perp is <H0, then z is a period. Indeed the bin argument of the hole-gap theorem used only the negative mass outside z^perp, not the total number of holes. Explicitly that signed mass is zero; splitting x outside z^perp by y(x)=0 or 1 gives signed bin masses g_0+g_1=0. If f*(y+z) differs from f*(y), the masses differ by a nonzero multiple of T, so their positive mass is >=T/2=H0. This forces H_z>=H0.

The dual pair intersections of dimension three are disjoint off zero (no triple points), and every vector of any such L has f*=1. Put p=dim(P* intersect L). At least 8-2^p vectors in L are nonperiods, each with H_z>=16. Summing H_z over z in L counts each hole at most four times (exactly four if its restriction to L is nonzero), hence
    16(8-2^p)<=4H<=84.
Thus p>=2. Also H= W>=16, and the total deficit from all twelve dimension-three pair intersections is 21-H<=5. Any dimension<=2 costs at least four of that deficit, so at least eleven pair intersections have dimension three. Their intersections with P* therefore give at least 11*(2^2-1)=33 distinct nonzero periods. Consequently |P*|>=64. The negative support of f* is a union of P*-cosets and has positive size H<=21, contradiction. Thus H=0 also in this binary case, already excluded by the partition argument.

This proves the theorem without computational cases or assumptions on the family.

## General reusable period estimate

The exceptional argument also yields a useful statement for any q. If the weighted excess W<T, both f,f* take values only -1,0,1 and H=H*=W. Let P* be the F_q-linear space of periods of f*. For every subspace L on which f*=1, of dimension a, put p=dim(L intersect P*). For a nonperiod z in L, the bin argument requires H_z>=H0=T(q-1)/q. Summing over L counts each hole with nonzero restriction exactly (q-1)q^(a-1) times. Hence
    H >= T(1-q^(p-a)).
In particular if H<T(1-q^(-r-1)), each positive subspace meets P* in codimension <=r. And if H>0, |P*| divides H because the dual negative support is period-invariant. This converts small noncover excess into an explicit disjoint-subspace packing obstruction in the period space.

## Scope

The second-minimum bound is sharp for abstract partitions (refine one spread element by a minimum-size nontrivial partition), but whether those partitions are realized by beyond-spread families at every parameter is not proved here. The original sharp even cut value was already known. This is a new stability/spectrum result; no original problem count increment.
