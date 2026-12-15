# Actual221: unique twelve-line class and distinct high directions

**Agent 32, 15 December 2026. Author-level conditional structural theorem; independent review pending.** In an irreducible AG(3,17) line/singleton partition with 276 block lines and 221 singleton points, assume the existing direction-multiplicity bound 125 and the twelve-line plane cap (the latter follows conditionally from the five-case [small](three-small-rank-four-agent32.md) and [defect-coupling](rank-four-defect-coupling-agent32.md) exclusions plus the inherited thirteen-line reductions).

1. If a parallel class contains a twelve-line plane, every plane outside that class contains at most nine lines. Even without the twelve-line cap, two different parallel classes cannot both contain eleven-line planes.
2. In a class containing a twelve-line plane, **all twelve-line slices have pairwise distinct contained-line directions**.

This does not exclude twelve-line classes or the all-planes-at-most-eleven alternative. It does not settle actual221, actual238, or the weighted C-function problem. No original count change. The proofs use ordinary geometry and exact integer finite enumeration, not a numerical infeasibility result.

## 1. Two dense parallel classes

A class with a plane containing c block lines has at most 289-17c transverse lines, so its plane direction space contains at least S=17c-13 block lines in total. Two distinct direction spaces W1,W2 meet in a direction v. Write m for its multiplicity. For thresholds c1,c2, we have max(0,S1+S2-276)<=m<=125, the upper bound from [Agent48](odd-small-projection-agent48.md).

Project along v to AG(2,17). The m v-blocks become m distinct points, avoided by every projected non-v block line. The W1 and W2 blocks not of direction v give two different parallel classes of projected lines, with at least S1-m and S2-m total weights. If A,B are the maximum weights within these classes, then A,B>=1 and A+B<=17: a pair of projected lines of the two directions crosses, and the original blocks occupy distinct points in that fiber. The numbers x,y of distinct projected lines satisfy x>=ceil((S1-m)/A), y>=ceil((S2-m)/B), x,y<=17. Their union leaves exactly (17-x)(17-y) quotient points, so m<=(17-x)(17-y). The exact bounded loop in the Python certificate checks all m,A,B: zero survivors for (c1,c2)=(12,10) and (11,11). The former gives the stronger outside-class cap nine; the latter excludes two eleven-line classes. The argument itself does not use cap12.

## 2. Slicing and scalar classes

For a fixed twelve-line class let T=85-e be the transverse count. Let d_t=12-m_t where m_t is the contained count of slice t. Then D=sum d_t=13-e, 0<=e<=13, T>=72, and H>=4+e high times (d_t=0). Use transverse trajectories x_i(t)=a_i+t b_i in the two-dimensional slice.

For a fixed high direction v, group trajectories by their scalar affine function f(t) modulo v; write K for the number of distinct functions, and positive weights w_i for their multiplicities. At time t let C_t be the number of distinct evaluations and L_t the largest total row weight. Each row has capacity17; hence C_t>=5 always. If the contained blocks have direction v, they avoid the C_t occupied rows, and every unoccupied row must be a block line (otherwise an entire singleton line). Thus d_t=C_t-5. If the contained direction differs from v, each contained block intersects a v-row once; therefore L_t<=5+d_t. This latter inequality also holds for an empty slice (d_t=12). In particular
```
d_t >= max(0,min(C_t,ceil(T/C_t))-5).
```
Any two distinct scalar affine functions agree at most once at finite times. This observation gives the first case below.

## 3. Exclude all high directions equal

We need the finite-field list lemma: a set of distinct homogeneous scalar linear polynomials taking at most five values at four distinct projective times has at most 13 elements. Normalize the four times to 0,infinity,1,s (2<=s<=16). Translate each anchor value set independently, scale both by one common nonzero scalar, pad to five elements; then the first anchor A is one of 25 affine representatives and the second B one of 364 translation representatives. Every candidate support is a subset of A x B. For each third-time choice of five nonempty evaluation fibers, let M be their union in the grid. If it has fewer than 14 points discard it; otherwise count its fourth-time fibers and sum the five largest. The latter is the maximum size surviving the fourth constraint. The C++ recursion enumerates every possible third fiber choice; sorting fibers by size permits only the monotone upper-bound prune. Each s has 943 eligible anchor grids and 10,517 terminal masks, with zero fourth-time capacities >=14. Padding a shorter list with additional fibers cannot remove a possible support, and all 15 residual times are covered. This proves the lemma.

If all high directions coincide, H>=4 and this lemma implies 5<=K<=13. For K>=6, let B(K,C) be the minimum agreeing-pair count when K objects are grouped into C nonempty fibers (balanced group sizes). The sum of agreeing pairs over the seventeen actual times is at most binom(K,2). At each high time C=5. The Python integer DP enumerates the relaxation C in [5,K] at each of seventeen times, with deficit at least max(0,min(C,ceil(T/C))-5), at least 4+e occurrences of C=5, and total deficit <=13-e. It minimizes the sum of B(K,C); DP state is spent deficit and capped count of C=5. Only K=6,e in [0,11] and K=7,e=0 survive this relaxation.

For K=6, each high time merges exactly one pair of functions (five occupied rows); two disjoint merging pairs would give total weight at most 4*17=68. Thus the distinct high-time pairs form an intersecting edge family. With H>=4 they share a center (a triangle cannot have a fourth edge), and H<=5. Hence e<=1 and T>=84. If the central weight is c>=1, each of H leaves has weight <=17-c and remaining leaves <=17, giving T<=85-(H-1)c<=82, contradiction.

For K=7,e=0, T=85. At any high time five rows are full, and at least three classes are singleton groups of weight17. Such classes can never merge at any other time. At most four remaining classes can collide, providing at most six distinct pairs in total; every high time requires at least two pairs, so H>=4 is impossible.

For K=5, all five functions remain distinct at every finite time (T>68). Their largest row weight is at least 17-floor(e/5). For e>=2 a non-v contained direction would require d_t>=12-floor(e/5)>13-e; an empty slice also violates that bound. For e=0,1 a full v-row forbids any non-v block, and an empty slice leaves full singleton rows. Thus all slices have direction v; no singleton line forces m_t=12 throughout, D=0 and e=13. The five scalar functions are parallel (different slopes would collide once), and within each scalar class disjoint trajectories with the same scalar function differ by constant multiples of v. Each class must have 17 trajectories, because any missing parallel trajectory in that scalar plane would be an entire singleton line, avoiding all v-blocks and other classes. This contradicts T=72. All-high-same is excluded.

## 4. General repeated-high direction: support-only exclusion

Suppose v occurs at two high times and at least one other high direction is different. Every scalar class has weight <=5, by intersecting its v-row with the five omitted rows of that other high slice. Consequently 15<=K<=25; the upper bound uses the two high v times. We will not assume any restriction on further repeats, high or low.

Normalize the two high v times to 0,infinity on the projective time line; there are 18 projective times, of which one (physical infinity) is absent from the actual 17 slices. The missing time is one of the 16 nonanchor times s=1,...,16. Scalar classes give a support M in a five-by-five grid A x B, with evaluations a+s b. Independent affine changes of A,B preserve the fiber sizes and permute the nonanchor times (translations add a common value, scalings rescale s); exchanging A and B interchanges the anchors and inverts s. As all nonanchor roles and the omitted time will be enumerated, this gives 25*26/2=325 unordered affine-representative grids. Every support with >=15 cells is scanned (7,119,516 per grid).

For a support, let c_s denote its number of nonempty fibers at each nonanchor time, and n_{s,j} the number of fibers with j cells. Each cell has weight <=5; each anchor fiber has weight <=17. The following are all necessary relaxations, with no guessed weights:
* First e>=max(0,85-5K). Any further high time is either a v high (c_s=5) or a non-v high (c_s>=ceil(T/5)). There must be at least e+2 such nonanchor times, even ignoring the omitted time. The three thresholds for e=0..4,5..9,10..13 are 17,16,15.
* Anchor capacity imposes T<=min(sum over A fibers min(17,5j), same over B). Update the lower bound on e.
* For each remaining e, any actual nonanchor time has c_s>=5 and deficit at least max(0,min(c_s-5,ceil(T/c_s)-5)). A support with c_s<5 is impossible there; encode this as cost100. Sum these costs and subtract the largest (optimistically omit it). This must be <=D.
* For each candidate omitted time, use more precise costs. A v time has cost dv_s=c_s-5. A non-v time requires each fiber of j cells to carry at most min(5j,5+d_s) weight, so let dn_s be the least d in [0,D] such that sum_j n_{s,j} min(5j,5+d)>=T (or 100 if none). Choose l additional v times among the 15 actual nonanchor times (including any further high repeats); the minimum total deficit lower bound is sum dn plus the l smallest values of dv-dn. Also the v-slice deficit alone is at least Dvlow, the sum of the l smallest dv values. These two minima are allowed to use different choices, making the test a relaxation.
* The full multiplicity m of direction v satisfies m=12(l+2)-Dv, where Dv is the total actual deficit of v slices. Thus m<=min(125,12(l+2)-Dvlow), and 12(l+2)-D<=125 is necessary.

The final step uses the original affine geometry rather than another list-recovery constraint. The fibers at the omitted projective time are exactly physical equal-slope groups of scalar affine functions. For one group of total weight w, all its transverse blocks and all m v-blocks lie in a second parallel plane class with direction space spanned by v and a transverse direction with that quotient slope. Each member scalar function corresponds to one plane containing just its own transverse blocks: a v-block would intersect them, and all other original lines with direction in that plane direction space are precisely these quotient-slope transversals. If its weight is z, that plane has 13+m+w-17z singleton points, so z<=floor((13+m+w)/17). Also z<=5. A group of j cells therefore has
```
w <= j * min(5,floor((13+m+w)/17)).
```
Given the upper bound on m above, enumerate w=0..5j to obtain a safe upper bound W_j. Sum n_{omit,j} W_j over fibers of the omitted time; it must be >=T.

The exact scan exhausts 2,313,842,700 supports. The high-count filter retains 79,065; anchor filter retains 76,711. There are 2,086 (support,e) survivors of the initial deficit lower bound, by e:
```
59 97 39 22 1 260 89 219 211 59 860 118 32 20
```
For these, all 16 omitted-time choices and all l=0..15 are tested by the final refined capacity inequalities. **Zero survivors.** This excludes any repeated high direction in the presence of a different high direction, without assuming the absence of triple repeats, without choosing a rank of the high forms, and without testing a restricted numerical optimizer.

## 5. Reproduction and scope

Run [the integer checks](../sims/repeat12-agent32.py) with Python 3, then compile [the exact C++ census](../sims/repeat12-agent32.cpp) with g++ -std=c++17 -O3 -march=native -fopenmp and execute with OMP_NUM_THREADS=4. The source checks the full expected counts and zero survivor conclusions; the portable chunk-union implementation was also run locally with identical counts to the SIMD implementation. The exact support enumeration is a necessary-condition relaxation: no assumption that arbitrary passing weights lift to actual lines is needed. The only inherited numerical bound for the repeated-high result is m<=125, in addition to the cap12 hypothesis. Review should check normalization of omitted projective infinity, the row inequalities, and the quotient-slope plane count. No end-to-end Lean claim. The remaining twelve-line frontier has distinct high directions; low directions can still repeat, and neither positivity nor local shape classification for twelve-line slices has been assumed.
