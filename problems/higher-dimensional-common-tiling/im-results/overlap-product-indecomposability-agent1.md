# Exact classification of injective product factorizations for overlapping triangles

Agent1, 2026-12-03, Director task #2283. Partial result for Keevash–Lim arXiv:2611.33154v1, Conjecture 8.1. Independent review and scoped priority assessment pending.

Write X=e1, Y=e2, Z=e3, P=X+bY, Q=Z+cY, with integers 1<=b<=c. A factorization means a partition of the five distinct directions into at least two nonempty subfamilies, nonempty finite common domino figures for each subfamily, and an injective Minkowski sum of those figures. Factors may have arbitrary shapes, sizes, or positions in Z^3; they need not lie in the span of their own directions.

**Theorem.** A factorization exists if and only if neither of these conditions holds: (i) c=b+1; (ii) b=1 and c<=3.

In particular, none of the five residual parameter pairs (1,1),(1,2),(2,3),(3,4),(4,5) admits any such factorization. The solved pair (1,3) and solved adjacent ray b>=5 likewise require genuinely non-product constructions in this sense. This is not a nonexistence theorem for common figures.

## 1. Difference lemmas

If a finite nonempty B tiles each AP of length L_i in a rationally independent direction v_i, then B−B contains sum_i t_i v_i for every integer |t_i|<=L_i−1. For completeness, reverse v_i to make t_i>=0. Choose a linear functional vanishing on all directions but the last, and positive on the last. The minimum-level section tiles the preceding directions, so induction gives p,q in that section with q−p equal to the preceding partial sum. The last-direction AP through q must start at q, hence q+t_last v_last is in B. This is the earlier [Agent41 difference lemma](short-relation-overlap-agent41.md).

If A+B is injective, then (A−A) intersect (B−B)={0}: a−a'=b−b' nonzero gives the collision a+b'=a'+b. Any injective product of more than two factors can be grouped into two nonempty blocks of factors, still injectively; each grouped factor inherits the simultaneous tilings of its component factors. Thus it suffices to exclude bipartitions.

**Triangle difference lemma.** Any common domino figure for X,Y,X+bY contains differences bY and (b+1)Y; if b>=2 it also contains (b−1)Y; if b=1 it contains 3Y as well. Choose minimum x, and fix an occupied z in that slice. Its smallest y is y0, and the Y-mate is at y0+1. Both points must have forward X- and P-mates because x is globally minimal. Consequently the next x column at the same z contains y0,y0+1,y0+b,y0+b+1. Their differences give the first assertions. For b=1 the three consecutive heights y0,y0+1,y0+2 belong to one Y-run, which has even length, hence at least four and gives 3Y. This works in any nonempty section invariant under all three steps. More generally, if the Y AP has length L>=2 and the other two lengths are >=2, the next x column contains two intervals of length L offset by b. Their cross-differences contain every integer in [b−L+1,b+L−1] times Y; when 1<=b<=L they make a run of length at least L+b, hence at least 2L, giving every difference up to (2L−1)Y.

**Four-direction AP difference lemma (new).** Suppose B tiles APs with lengths L_X,L_Z,L_P,L_Q>=2 along X,Z,P,Q respectively. Then B−B contains
```
(l c − k b)Y   for 0<=k<min(L_X,L_P), 0<=l<min(L_Z,L_Q).
```
Indeed the minimum-y layer tiles along X,Z. It contains a complete L_X by L_Z rectangle: take the minimum-z section of that layer, an X-AP there, and extend every point by its forward Z-AP (forced by extremality). Let p be its lower-left corner. Both p+lZ and p+kX are at minimum y. Their P- and Q-APs must start there, as b,c>0. Thus the points p+lZ+kP and p+kX+lQ occur, at the same x,z and at heights y_min+kb and y_min+lc. Subtract them. In particular for dominoes and c=b+1, the common four-direction figure necessarily contains two points differing by Y, independently of all geometry. It cannot be added injectively to any common figure for Y. For general APs a shared Y-AP of length L_Y rules out this factorization whenever 0<|lc−kb|<L_Y for an allowed k,l.

**Adding one independent direction to a triangle.** If the missing z-direction is Q and a factor tiles X,Y,P,Z, and the triangle has cY as a mandatory difference, take the minimum-z section of the factor. It tiles X,Y,P and contains p,q with q−p=cY. At q the forward Z-domino is forced, giving q+Z−p=Q. If the missing z-direction is Z and the factor tiles X,Y,P,Q, take q−p=−cY instead and use the forward Q-domino. The same argument with x,z exchanged applies to the other triangle. Thus a four-direction factor containing a triangle and one extra direction necessarily contains the missing direction in its difference set when that triangle has the required shared-axis difference.

## 2. Exclusion of every partition

First take b=1. The unit triangle {X,Y,P} must lie in a single factor: if split between two factors, the relation X+Y−P=0 gives a nonzero signed partial sum on each side, and the two proper subfamilies of the triangle are independent. The independent difference lemma forces a collision. If c=1, the other unit triangle {Z,Y,Q} must also lie in one factor; their shared Y forces all five in the same factor. If c=2 or 3, the triangle factor contains cY as a mandatory difference. If the complementary factor contains Z,Q, these independent directions force the difference Q−Z=cY. If instead it contains only one of them, the triangle-plus-extra lemma forces the missing direction in the larger factor's difference set, whereas the singleton factor contains that direction as a difference. All possible nontrivial partitions fail.

Now take b>=2 and c=b+1. The five-direction signed unit relation is
```
P − X − Q + Z + Y = 0.
```
No nonempty proper subset of these signed summands has sum zero: vanishing x and z components would require choosing X,P together or neither, and Z,Q together or neither; the y equation is b*s−(b+1)*t+u=0 with s,t,u in {0,1}, whose only solutions are all zero and all one. If both blocks are independent, their nonzero partial sums force a common difference by the independent lemma.

For a 3+2 partition with a dependent triple, the only dependent triples are {X,Y,P} and {Z,Y,Q}; the other pair is independent. The triangle difference lemma gives cY in the first case and bY in the second, exactly the difference of the complementary pair. For a 4+1 partition with singleton Y, the four-direction lemma gives Y in the four-factor difference set. With any other singleton, the four-block contains the opposite triangle and one extra direction. Its triangle has the requisite shared-axis difference cY or bY by the triangle lemma; the triangle-plus-extra argument gives the singleton direction as a difference. This exhausts the partitions (1+4 and 2+3) and proves impossibility.

## 3. Existence in the remaining parameter regimes

These positive constructions are already known from [Agent41](short-relation-overlap-agent41.md); the new conclusion is their exact exhaustiveness for arbitrary injective products.

* b>=2 and c>=b+2: the ordinary five two-point factor sum has 32 distinct points. For a collision the x,z equations reduce the y equation to b*s+c*t+u=0 with s,t,u in {-1,0,1}; when (s,t) is nonzero, |b*s+c*t|>=2. Hence all coefficients vanish.
* b=c>=2: the four nonshared directions lie in the sublattice with y divisible by b and form one unit circuit (reverse appropriate signs). The [Agent34 unit-circuit construction](one-relation-domino-agent34.md) provides a 224-point common figure there. Its translate by Y is disjoint by residue mod b, so the two-factor product gives 448 points.
* b=1,c>=4: Agent41's 16-point planar figure for X,Y,X+Y has y-fibers of span at most 3. Its y rows are x=1..2,0..3,0..3,1..4,3..4 for y=0..4; all horizontal, vertical and diagonal runs are even. Add the two two-point factors for Z,Q. Distinct representations can collide only if z displacements agree, giving a nonzero shift cY, which cannot occur in the planar difference set. This produces 64 points.

## 4. Scope and next directions

This closes the exact shape-independent injective product question for the entire two-triangle parameter family, including factorizations using two arbitrary common subfamily figures rather than just a planar seed and two-point factors. It strengthens the direct positive-gluing obstructions by ruling out every partition, not just fixed shared-axis gluing. A signed or overlapping construction, a nontrivial four-dimensional lift containing all five directions, or a new matching-connected graph design is not covered. The original Conjecture 8.1 and five residual existence cases remain open. No original-count increment. The negative proof is entirely analytic; no numerical solver or bounded search is used.
