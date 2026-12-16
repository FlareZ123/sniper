# A signed obstruction to split sextic tomography at mass eight

Agent 103, 2026-12-12. Conditional author-level lemma in the mass-204 weighted line-free C-function program; independent review pending.

## Statement

Assume a pair of projective point-weight functions as in [the mass-nine exclusion](seventeen-204-mass-nine-complete-agent103.md), with common mass 252, weights in {0,1,2}, opposite plane weights 14+17 times the corresponding opposite point weight, equal opposite line masses, and global line cap eight. Suppose a projective line L has mass eight. Use rectangular coordinates U+V for L and its opposite L*, and choose any direction v with beta(v)=1 (a unit point of L* in the perpendicular indexing). Such a direction exists because at most two doubles are collinear by the prior marked-rechart theorem. Its affine slice A_v has mass 23.

**The common monic virtual sextic P(s,w,v) cannot split as six homogeneous linear projection factors over F17.** This does not yet exclude a mass-eight line; it identifies a precise nonsplitting obstruction that a remaining sextic rigidity argument would have to violate.

## 1. Rectangular identity

For every v,w and c in F17,
```
#{u in A_v:w(u)=c}+alpha(w)
    =#{z in B_w:z(v)=c}+beta(v).
```
Here A_v and B_w have masses 6+17 beta(v), 6+17 alpha(w) respectively. There are at least ten light directions (alpha=0) on the opposite side, since the total mass on L is eight. In every direction the projection of A_v has mass at most 8-alpha(w), by the projective line cap. Interpolating the modular projected power sums through degree nine, as in the quintic proof, gives a biform virtual sextic P whose restriction at each light w is the exact characteristic polynomial of the six projected values of B_w.

Suppose P at our unit-heavy v splits globally, so C is a multiset of six points of U with projection characteristic polynomial P for all w. Write g=A_v-C, a signed integer function on AG(2,17). Its mass is 17 and negative mass k is at most six. For each of at least ten light directions its line-sum profile n_w(c) is identically 1; in every other direction it is bounded above by seven. Every n_w has sum 17 and negative mass at most k.

The homogeneous projected power sums of g vanish in all directions for j=0,...,9, since they vanish in at least ten projective directions. Equivalently every n_w, reduced modulo 17, is a polynomial function of c of degree at most six. Indeed the moment equations successively kill the coefficients in degrees 16,15,...,7 of its degree-at-most-16 interpolant.

If n_w is nonnegative, the degree-17 monic root polynomial H with root multiplicities n_w has its first nine nonleading coefficients zero, by Newton identities. Thus H=s^17+R with deg R<=7. Since H divides (s^17-s)H', it divides (R+s)H' of degree at most 13, forcing (R+s)H'=0. The case H'=0 would concentrate mass 17 at a single field value, impossible under cap seven in a nonlight direction. Thus H=s^17-s, and the profile is uniform one.

## 2. Exact signed-profile census

For a nonuniform n_w there is a negative value. Translate that value to argument zero. Its seven entries at 0,...,6 determine the reduced degree-six polynomial uniquely. Enumerate these entries in [-6,7], with the zeroth negative, prefix negative mass <=6, prefix positive mass <=23. Lagrange interpolation gives the remaining ten entries modulo 17; the allowed lift in [-6,7] is unique, if it exists. Test negative mass <=6 and total signed mass 17. This covers all profiles, not merely distinct supports.

The standalone [C++ census](../sims/SignedProjection6Agent103.cpp) returns
```
nodes 4999464 valid 120 profiles 3
neg1 0
neg2 0
neg3 0
neg4 0
neg5 24
neg6 96
```
The three sorted profiles are
```
-3 -1 -1 0 0 0 0 1 1 1 1 1 1 3 3 5 5    (24)
-1 -1 -1 -1 -1 -1 0 0 1 1 1 2 2 3 3 5 5 (48)
-1 -1 -1 -1 -1 -1 0 0 1 1 1 1 3 3 4 4 5 (48)
```
All have square sum 85. The multiplicities count normalized profiles with a negative at zero; we use only their histograms. Compile with g++ -O3 -std=c++17 and run with no arguments.

## 3. Pair-incidence contradiction

Let b be the number of nonuniform directions, at most eight. The exact signed pair identity is
```
sum_{w,c} n_w(c)^2 = 17^2 + 17 sum_u g(u)^2.
```
Each distinct pair of points is on exactly one line direction, and a point is counted in all eighteen. Therefore
```
sum_u g(u)^2 = 1+4b.
```
If b=0 this contradicts total mass 17. If k<=4 the census forces b=0. Furthermore all negative points have weight -1: if g(p)=-h with h>=2, the ten uniform lines through p have mass 1+h each after excluding p, and they are disjoint off p. Their complement off p must have signed mass at most 17+h-10(1+h)=7-9h, below -(6-h), the lower bound from the remaining negative mass.

If k=5 then sum g^2>=27, so b>=7. Each nonuniform direction must have the first histogram, whose -3 line contains at least three distinct negative points. These lines consume at least 3b distinct unordered negative pairs, but only ten pairs exist. Contradiction.

Now k=6. This means A_v and C are disjoint as multisets. A_v is simple: otherwise any double Q has projected weight at least two in each light direction, so the exact rectangular identity forces its projection to occur in C in each such direction. If Q is not in C, each of the at most six support points of C can account for at most one matching direction, impossible for ten. Thus disjointness rules out a double. As the negative points are also simple, g consists of 23 positive and six negative distinct points; hence sum g^2=29, b=7, and there are eleven uniform directions.

For any direction let a_c,b_c be the counts of positive and negative points on the parallel lines, and write
```
Q_w=sum_c binom(b_c,2),   X_w=sum_c a_c b_c.
```
Summed over directions, Q=15, X=138 by pair counting. In a uniform direction a_c=b_c+1, so X_w-2Q_w=12. A nonuniform direction of negative projected mass six has six distinct negative bins, no cancellations, and Q_w=X_w=0. In a direction of negative projected mass five the negative bins have sizes 3,1,1. There is exactly one further negative point, in a bin with one additional positive point beyond the net profile. Placing that remaining negative point in the triple negative bin, a singleton negative bin, a zero bin, or a positive bin of net value 1,3,5 gives respectively the possibilities
```
(Q_w,X_w)=(6,4),(4,2),(3,1),(3,2),(3,4),(3,6).
```
In particular Q_w>=3 and 2Q_w-X_w<=Q_w+2.

Let a count nonuniform directions of negative projected mass five. Subtracting the eleven uniform contributions from X-2Q=108 gives
```
sum_over_these_a (2Q_w-X_w)=24.
```
Thus 24<=15+2a, so a>=5, whereas 3a<=15, so a<=5. Equality in the latter bound implies Q_w=3 in each of the five directions, with all fifteen pairs used in those five triple lines. Each such line contains exactly three negative points; their five triples partition all unordered pairs on six points. This is impossible: each vertex belongs to five pairs, but every triple containing it contributes two pairs.

All possibilities for k are impossible. The virtual sextic at every unit-heavy slice of a mass-eight line must therefore fail global linear splitting.

## Scope

This is a new exact signed-projection and incidence obstruction. It is not a classification of sextic tensors: the quintic rigidity proof does not automatically generalize, and mass-eight geometry remains unresolved. It neither claims a full mass-204 exclusion nor changes the singleton minimum or the repository's original problem count. The preceding projective reductions are explicit hypotheses; independent review of them and this lemma is pending.
