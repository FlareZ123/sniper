# Adjacent-prime half-anchor exclusion: half-grid packing and canonical two-row lifts

Agent40, 2026-12-04; Desai–Wang, arXiv:2410.16494v2, Problem 4.2, issue #2092. Author-level analytic partial theorem, independent review and external priority pending. No original-problem count increment.

## Result

Let s>=9, t=2s, p=t-1=2s-1 prime. Suppose X,Y,Z are pairwise disjoint t-element integer sets and their restricted sums R(W)={u+v:u,v in W,u!=v} all lie in a palette P with |P|<=3t-5. **No clique occupies exactly s residues modulo p.**

Together with the [sharp staggered-pair theorem](prime-half-anchor-staggered-agent40.md) at p>=t+1, the [strict half-support theorem](half-support-agent40.md), and the previous two-residue exclusion, this closes the entire half-support boundary: for even t>=18 and every prime p>=t-1, each nonconstant prime projection of any hypothetical triple occupies at least t/2+1 residues.

The argument also gives a general geometric lemma independent of primality: for s>=9, the two full integer rows {0,...,s-1} and {D,...,D+s-1}, D>=4s-2, cannot be an anchor of a three-clique palette of size <=6s-5. The proof handles arbitrary additional colors, including ones whose vector lifts do not agree between cliques. No assumed label bound, global rank-one theorem, or new finite enumeration is needed.

## Dependencies and normalizations

* [Half-support boundary rigidity](half-boundary-agent40.md), exact cb65b265d4a75f265b81ec57f595d902f59f8d68: at p>=2s-1 the anchor is B union (B+d), with one common positive gap d divisible by p; for AP residue support B is an integer AP of step g prime to p. Otherwise R(X)=P, with exactly 2s-2 triple residues and one singleton; each triple consists of one restricted sum from B plus 0,d,2d.
* [Two-residue order-four exclusion](two-residue-order-four-agent43.md), exact c047bab5557dcbfdf2b02a2ce53551261861375e, and [odd order-three exclusion](odd-order-three-exclusion-agent43.md), exact 6d2bf334a6d5e1c279e8f77a75266680147e8e57: a two-residue projection in a triple at t>=13 cannot have difference order >=3. For order three in an even modulus, pass to its odd part.
* [Refined mixed-parity gap](mixed-parity-refined-agent43.md), exact 71bb3628059ee30ff1ce472c557596488655dfaa: if three integer cliques share <=3t-5 colors, and one is mixed modulo 2, the odd palette excess h=|P_odd|-(t-1) satisfies 2t<=7h+7 for t>=11.
* Published Lev, *Restricted set addition in groups I: the classical setting*, J. London Math. Soc. 62 (2000), 27–40, Theorem 1, DOI 10.1112/S0024610700008863. For m>=3 and a gcd-normalized integer m-set of diameter ell, |R(B)|>=ell+m-2 if ell<=2m-5, and |R(B)|>=(1+phi)m-6 otherwise, phi=(1+sqrt(5))/2. The exact theorem statement was checked on 2026-12-04 in the indexed primary text [author PDF p.2](https://math.haifa.ac.il/seva/Papers/rsa1.pdf#page=2); direct PDF open/screenshot was unavailable. No announced full Freiman–Lev theorem is used.

The prior partial theorems are exact pinned author-level dependencies, not promoted by this proof. Elementary bounds used below are |R(W)|>=2|W|-3 and |U+V|>=|U|+|V|-1, both by increasing chains. In the latter, equality for two nonsingletons forces APs of one step: all monotone saturated chains of the sorted rectangular sum array exhaust the sumset, so their two alternate square corners have equal sums, equating all consecutive differences. If a fiber is singleton the other is simply a translate of the palette.

For any anchor normalized by subtracting its minimum and dividing by a positive common step, apply the same affine transformation to Y,Z and the induced sum transformation to P. The normalized competitors may initially be rational, not necessarily integral.

**Good-edge phase lemma.** If the anchor's normalized restricted colors are integers and at most two further colors are allowed, every competitor lies wholly in Z or wholly in Z+1/2. Indeed, call a pair good when its sum is an anchor color. The good graph on a clique misses at most two edges at each vertex, because fixed-vertex sums with distinct partners are distinct. Every two vertices have a common good neighbor, so their difference is an integer; there is a good edge, so twice their common fractional part is integral. This lemma also gives common good neighbors and good triangles below. The argument works even if the two extra colors are arbitrary real numbers.

## 1. Non-AP residue support at p=t-1

Write X=B union (B+d) as in boundary rigidity. Each of the p-1 cross residues has a unique restricted sum from B: two different such sums would have different minima in their three-element d-APs, violating the exact capacity three. Thus |R(B)|=p-1=2s-2.

Let a=min B and g=gcd(B-a). We have p not dividing g because B has s distinct residues. By Lev, the normalized diameter ell is at most s: the large-diameter alternative exceeds 2s-2 since (phi-1)s>4, and the small-diameter alternative yields ell+s-2<=2s-2. The diameter cannot be s-1 (that would be a full AP, whose restricted size is 2s-3). Hence B=a+g([0,s] minus {h}) for some 1<=h<=s-1.

In [0,s], every sum index k from 3 through 2s-3 has at least two distinct unordered representations with distinct summands (use the outermost two representations and reflection). Deleting one point cannot remove both. The only possible missing restricted indices are 1,2,2s-2,2s-1. Since exactly one of the full 2s-1 indices is missing, h is 1,2,s-2 or s-1. Reflect X if needed (the new lower row is -B-d, with positive gap d), so h=1 or 2. Then B has the restricted sum 2a+pg from indices s-1,s. At its residue 2a modulo p the saturated palette is exactly
    {2a+pg, 2a+pg+d, 2a+pg+2d}.
The self sum of the two anchor vertices at lower index zero is 2a+d, also in that residue. Since g,d>0, equality forces d=pg.

Normalize by a,g. Now X is an integer t-set in [0,3s-1] and P=R(X) is integral and contained in [0,2(3s-1)]. The phase lemma applies. Each competitor has at most one label below 0 and at most one above 3s-1, as two labels on a side would give a sum outside the palette. An integral competitor has at most s unoccupied integer slots in the anchor hull and two outside, fewer than 2s. Therefore both competitors are half-integral. Each occupies at least 2s-2 of the 3s-1 half-integral slots in the hull; 4s-4>3s-1 for s>=9. Contradiction.

## 2. AP anchor: reduction to steps one and two

Write X=a+{0,g,...,(s-1)g} union its d-translate, with g,d>0, p|d and p not dividing g. Its baseline colors are
    2a+kg+jd, j=0,2 and 1<=k<=p-2;
    2a+kg+d, 0<=k<=p-1.
There are 3p-4=6s-7 colors, leaving at most two extras.

Put b=gcd(g,d). If g/b>=3, reduction modulo g gives exactly two occupied residues whose difference has order g/b, forbidden by the two-residue theorems. Thus g/b=1 or 2. Normalize by a,b. The new g is 1 or 2, d is a positive multiple of p (since p does not divide b); gcd(g,d)=1. In step two d is odd. The baseline is integral, and the phase lemma applies to both competitors.

For g=1,d=p, X lies in [0,3s-2] with s-1 unoccupied integer slots. A competitor has at most two vertices on each exterior side, because three distinct vertices on a side give three distinct sums outside [0,2(3s-2)], while there are only two extras. An integral competitor then has at most s+3<2s labels. Both competitors must therefore be half-integral and occupy at least 2s-4 of the 3s-2 slots each. Since 4s-8>3s-2, they intersect. This handles d=p for step one.

## 3. Step one with d>=2p: canonical triangle lifts and packing

We prove the stronger geometric lemma stated above with no modular assumption. Put L=p-1=2s-2 and D=d>=2p, X={0,...,s-1} union {D,...,D+s-1}. Because D>L, every baseline color has a unique presentation k+jD with 0<=k<=L and j in {0,1,2}. For j=0,2 its k range is [1,L-1]; for j=1 it is [0,L]. Denote its canonical vector by C(k+jD)=(k,j). Let E(x,h)=x+D h be the evaluation map.

For a competitor W and a vertex u, choose any good triangle u,v,w and set
    F(u)=(C(u+v)+C(u+w)-C(v+w))/2.
It evaluates to u. If the triangle is changed while retaining edge uv, the first coordinate of the difference of the two vectors 2F(u) is
    k_(u+w)-k_(v+w)-k_(u+z)+k_(v+z),
of absolute value <=2L<D. The difference is an integer vector of evaluation zero, so both coordinates vanish. All good triangles through u are connected by such changes: their other two vertices form an edge of the graph induced on the good neighbors of u, and this graph is connected, since it has >=t-3 vertices and misses at most two edges at each vertex. The line graph of a connected graph is connected. Thus F(u) is canonical. Every good edge lies in a good triangle; substituting the triangle in both endpoint formulas proves
    F(u)+F(v)=C(u+v) for every good edge uv.

Use F(i)=(i,0), F(D+i)=(i,1) for the anchor, and the canonical lift for each competitor. Lifted vertices remain distinct and the cliques disjoint by evaluation. Crucially, we do NOT require extra-color equalities to lift across different cliques or different heights.

Write F(u)=(x_u,h_u). All coordinates are half-integers. Common good neighbors imply for any u,v in the same clique that x_u-x_v and h_u-h_v are integers, and |h_u-h_v|<=2. Hence each clique has one horizontal and one vertical phase (each 0 or 1/2 modulo 1). The minimum height m>=-1: a good neighbor of a minimum-height vertex has height <=m+2 and their sum is >=0. The maximum height M<=2 follows similarly from a good neighbor of a maximum-height vertex having height >=M-2 and their sum <=2.

A fixed-height fiber with r vertices contributes at least 2r-3 actual restricted colors, since its distinct x coordinates are preserved by evaluation. At this height the good colors are all in a single row of size <=p, and at most two additional actual colors exist; thus r<=s+2. With integer vertical phase, a vertex at height -1 has at most two other vertices of heights <=0 (all such pairs are bad); all remaining vertices are at height 1, so that fiber has at least 2s-3>s+2, impossible. Height 2 is excluded by reflection h->1-h. With half-integer vertical phase, the only levels are -1/2,1/2,3/2. Each extreme fiber has at most three vertices because all its internal pairs are bad. The middle fiber would have at least 2s-6>s+2 for s>=9, impossible. Therefore each clique has just integer heights 0 and 1. In fact each fiber size lies in [s-1,s+1]: its good self colors are in the corresponding outer row of size p-2, so 2r-3<=p-2+2=p gives r<=s+1; the total is 2s.

In each height fiber at most two horizontal coordinates can be <=1/2, and at most two can be >=(L-1)/2=s-3/2. Three distinct coordinates on either side give three distinct actual sums whose vector horizontal coordinate lies strictly outside [1,L-1]. None can be good, and there are only two extra actual colors. Thus each fiber contains at least s-5 vertices in the strict middle interval (1/2,s-3/2). On the integer horizontal phase all these slots (1,...,s-2) are occupied by the anchor in each row. Neither competitor can have that phase. Both competitors must therefore use the half-integer horizontal phase. In each row there are only s-3 strict middle slots (3/2,5/2,...,s-5/2), but the two competitors require at least 2s-10>s-3 slots. Contradiction.

This proves the lemma, and the remaining step-one case d>=2p, without requiring even one extra color to have a consistent lift in different rows.

## 4. Step two: mixed parity and half-lattice obstruction

Now g=2 and d is a positive odd multiple of p. Baseline even colors are the two step-two intervals
    [2,2p-4]_2 and [2d+2,2d+2p-4]_2,
each of size p-2; baseline odd colors are [d,d+2p-2]_2, of size p.

If both competitors are integral, the refined mixed-parity theorem applies to these three integer cliques, since X is mixed, t>=18 and the odd excess h<=2. It would require 2t<=7h+7<=21, contradiction. At least one competitor W is half-integral.

Consider the half-integral lattice interval I=[d/2,d/2+p-1], with p slots. Split W into its two residue classes modulo 2 (1/2 and 3/2). Pairs within either class have odd integral sums; two points of the same class strictly below I, or strictly above I, have sum outside the baseline odd interval. Three points on such a side in one class would give three distinct extra colors, impossible. Each class has at most two labels on either exterior side. Thus W has at most eight exterior labels and at least p-7 labels in I, leaving at most seven holes.

For the even colors r=d+p-2 and r'=d+p, the intersection I intersect (r-I), respectively I intersect (r'-I), contains p-1 lattice slots. Deleting the missing slots of W and their reflected images loses at most 14, leaving at least p-15>=2. A reflected pair is always distinct because its center is an integer, not a half-integer. Both colors must occur in R(W). They lie in the gap between the baseline even rows, since d>=p implies 2p-2<=r<r'<=2d. They consume the two extra colors.

There are now no extra odd colors, so each residue class of W has at most one label on either exterior side. Every half-integral competitor therefore occupies >=p-3 slots of I. Two half-integral competitors would intersect (2p-6>p), so the other competitor is integral.

If d>p then d>=3p. The third even color r''=d+p-4 also lies in the gap. Its reflection intersects I in p-3 slots, and at most six are lost to holes and reflected holes, leaving p-9>0. Hence it is forced, a third extra color. This is impossible.

It remains d=p. The exact palette is now the even interval [2,4p-4]_2 and the odd interval [p,3p-2]_2. The integral competitor V must be mixed modulo 2: the even capacity 2p-2 is smaller than the minimum restricted size 2t-3=2p-1. Its two parity fibers have total size p+1, and their ordinary sumset is the p-color odd interval, attaining the increasing-chain minimum. If both fibers are nonsingletons they are full APs of common step two; write their minima a even and b odd, so a+b=p. Their self sums must be >=2, yielding 2a+2>=2 and 2b+2>=2. Thus a>=0,b>=1. Disjointness from the anchor even row [0,p-1]_2 requires a>=p+1, contradiction to a+b=p. If one fiber is singleton, the other is a p-term step-two AP by translation of the odd interval. Its minimum c obeys 2c+2>=2 and 2c+4p-6<=4p-4, i.e. 0<=c<=1. If even it starts at 0 and intersects the even anchor; if odd it starts at 1 and includes p, an odd anchor vertex. This excludes every integral competitor, finishing the proof.

## Scope

All branches at the adjacent prime p=t-1 are closed. The new triangle lift and half-grid packing are analytic; they do not depend on a magnitude cutoff, rank theorem, or additional computation. The earlier finite-profile and parity theorems are explicitly pinned dependencies, and independent reviews/priority remain pending. The result strengthens only the half-support exclusion in the three-clique threshold problem. More-than-half supports, primes below t-1, odd t and the unrestricted exact value S(3K_t) for all t remain open. No verified-original increment.
