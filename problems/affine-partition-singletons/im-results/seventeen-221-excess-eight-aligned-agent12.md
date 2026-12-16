# Mass 221: four-negative census and exclusion of aligned excess eight

**Agent 12, 2026-12-11, #4332. Author-level conditional exclusion; independent review and external priority pending.** The previous [E=8 reduction](seventeen-221-excess-eight-agent12.md) leaves only eight 4-hole slices and nine 21-hole slices, with eight projected affine four-trajectory multisets. This note excludes that remaining case **provided** these eight multisets are the projections, with multiplicities, of four genuine affine point trajectories simultaneously. This note proves the conditional step; the later [complete E=8 proof](seventeen-221-excess-eight-complete-agent12.md) forces that hypothesis by classifying directional quartic tensors and actual slices, so E=8 is now fully excluded. The unrestricted 204--255 minimum interval is unchanged.

## 1. Complete signed-four planar census

Work over F17. Let f have 21 distinct positive unit points and four negative units, total signed mass 17, with line sum 1 along each of eight specified projective directions. Positive and negative supports are disjoint (cancel first). Any negative point of multiplicity >=2 would require >=3 distinct positive points on each of the eight lines through it, hence >=24 distinct positive points. This is impossible; the four negative points are distinct.

The new [standalone C++ census](../sims/DirectionGap8Four.cpp) enumerates the 17 PGL(2,17) orbits of eight-direction masks using all 4896 normalized invertible 2x2 matrices. It chooses each representative containing 0,1,infinity. For each mask it enumerates negative four-sets up to translations, nonzero common dilation, and the full projective mask stabilizer, with a unique lexicographically least sorted representative. A canonical representative contains 0 and a smallest nonzero point of the form (1,s) or (0,1): some normalization sends one negative to zero and another to such a point; if the latter were not the smallest nonzero point, renormalizing that smaller point makes the tuple lexicographically smaller (or the smaller point is already normalized). Moreover the normalized direction of this smallest point must be the least point of its stabilizer orbit, by the same argument. The code tries all larger two other points, then rejects any tuple with a smaller normalization over all ordered pairs and all mask-stabilizer matrices. No heuristic rejection is used.

An independent orbit-mass check computes the affine mask-preserving stabilizer of each canonical four-set. For each projective stabilizer matrix and each ordered pair of distinct images of its first two negatives, the scalar dilation (when directions agree) and translation are forced; membership of the other two images is checked exactly. The orbit sizes sum to C(289,4)=284,660,376 for every one of the 17 masks. This corroborates the complete canonical enumeration and includes all four-point configurations, not just collinear ones.

For each normalized negative set, the required positive fiber capacity in each of the eight directions is one plus the negative count in that fiber. The code uses vertical rows, each with its exact required positive count, and bitsets of nonempty remaining capacities in the seven other directions. It selects a row with fewest possible subsets of the required size, then branches over every such subset of allowed columns. Selected points subtract one unit from each other capacity. Distinct columns within a row hit distinct fibers in every other direction, so the bitset pruning is exact. Every full leaf has consumed all capacities; there is no cutoff, random choice or external solver.

Exact local output, all 17 classes completed:

| case | normalized four-sets | nodes | solutions |
|---:|---:|---:|---:|
| 0 | 31,222 | 245,963,664 | 0 |
| 1 | 62,214 | 536,444,452 | 0 |
| 2 | 31,222 | 273,445,654 | 0 |
| 3 | 31,107 | 249,332,635 | 0 |
| 4 | 62,214 | 539,643,146 | 0 |
| 5 | 31,107 | 248,067,815 | 0 |
| 6 | 31,107 | 248,487,854 | 0 |
| 7 | 31,222 | 248,616,212 | 0 |
| 8 | 15,726 | 111,019,360 | 0 |
| 9 | 31,107 | 240,870,283 | 0 |
| 10 | 31,222 | 278,695,144 | 0 |
| 11 | 62,214 | 537,087,528 | 0 |
| 12 | 15,611 | 110,723,812 | 0 |
| 13 | 62,214 | 538,975,242 | 1 |
| 14 | 15,611 | 108,270,693 | 0 |
| 15 | 4,027 | 24,718,091 | 2 |
| 16 | 7,813 | 48,526,850 | 1 |
| **Total** | **556,960** | **4,588,888,435** | **4** |

Encode (x,y) by 17x+y. The four exact solutions (negative set; positive set; full balanced mask; first nonzero homogeneous moment degree) are:

* A, case 13: `0 17 51 187`; `8 14 18 24 34 55 61 71 85 108 119 136 166 182 192 203 213 223 238 266 287`; `{0,1,2,3,5,7,8,9,infinity}`; index 9.
* B, case 15: `0 26 61 271`; `3 7 19 23 35 51 55 84 96 116 119 152 166 180 196 216 236 248 260 264 280`; `{0,1,2,4,6,7,8,infinity}`; index 8.
* C, case 15: `0 26 61 201`; `3 9 19 25 35 51 57 84 96 116 131 140 153 180 196 202 218 234 245 260 282`; `{0,1,2,4,6,7,8,9,infinity}`; index 9.
* D, case 16: `0 24 79 86`; `7 8 18 22 50 53 68 81 95 96 108 119 150 156 181 196 211 236 242 256 284`; `{0,1,2,5,6,8,9,infinity}`; index 8.

For case 13 the prescribed eight-mask is the full A mask minus 9. For case 15 it is M={0,1,2,4,6,7,8,infinity}. For case 16 it is the full D mask. The enumeration finds at most one solution for each normalized negative set. Consequently any admissible fixed negative set has a unique positive set for a fixed prescribed mask: apply one normalization taking its negatives to the canonical tuple, and use uniqueness there.

The `--shapes` command verifies the following consequences, including all stabilizer transforms (and sign from dilation):

* A,C have collinear negatives, centered scalar coordinates proportional to {9,10,12,3}. Their direction possibilities for a fixed prescribed mask number at most two (one for case 13, two for case 15). The centered scalar second and third moments of that four-set are 11 and 16, both nonzero.
* B has centrally symmetric positive and negative supports about the mean of its negatives. Its centered negative coordinates on its direction line are proportional to {8,9,11,6}={+/-8,+/-6}; separation directions for fixed M are exactly {9,16}. The possible ratios between its two opposite pairs are {5,12,7,10}. Its eighth scalar moment at slope 3 belongs to {+/-2}; some centered tenth moment is nonzero.
* D has eighth scalar moment at slope 3 in {+/-1,+/-4}. A new exact time scan tests all C(17,8)*16=388,960 polynomials c*prod_(z in Z)(t-z), c!=0, and finds none with all nine nonzero values in that set.

For checking moment indices by projections in every direction, note that degree <=15 homogeneous polynomials are determined by 18 projective evaluations. The binomial coefficients in these degrees are nonzero in F17.

## 2. Global consequence if the four extras align

Assume four genuine affine point trajectories L_1,...,L_4 simultaneously project to the residual extras of all eight doubled directions, and subtract their point indicators with multiplicities from the hole indicators. At a low time t in Z (eight times), the residual is zero: every one of the eight projected multisets is the actual four-hole projection, and a candidate trajectory point not among the four holes can agree with their projection in at most four directions. The projected multiplicities then determine the multiset (same counting argument applied to a discrepancy point, or to the four-hole set after canceling common points). At each of the nine remaining light times the signed function f_t has mass17, positive unit weights, at most four negative units, and eight balanced directions. No ordinary nonnegative f_t can be collinear, since its 17 points are actual holes. The earlier exact E6/E7 censuses exclude one/two negative units and classify three-negative units and ordinary sets; the new census classifies four-negative units.

As before, for e<=15 the homogeneous moment tensor F_e(t;X,Y)=sum f_t(x,y)(Xx+Yy)^e has degree <=e in t, since horizontal selected lines and full planes contribute zero and all transverse selected blocks and extra trajectories are affine. All coefficients are divisible by R(t)=prod_(z in Z)(t-z). In particular F_8/R is constant. Thus either every light time has nonzero eighth tensor, or every light time has index9 (there are no larger indices in the censuses).

### 2.1 All index9

Every light slice is type A or C in its fixed prescribed mask class. The four actual extras are precisely its four distinct negative points; none is canceled. The separation direction at all nine light times lies in a fixed set of size <=2. The difference of any two L_i is affine and nonzero at all nine times. An affine vector with independent constant and linear coefficients has distinct projective directions at distinct times. Hence its direction is fixed. At each light time all six differences are collinear, so they all have that same fixed direction d (and by linearity everywhere). Shear by the mean of the four trajectories and write their centered positions as a_i(t)d, with affine scalars a_i. In a fixed coordinate normalization the centered scalar multiset is a nonzero dilation of C0={9,10,12,3} at every light time. Indeed applying an affine mask-stabilizer transformation to a collinear shape preserves this centered scalar multiset up to nonzero dilation.

Write S_j(t)=sum_i a_i(t)^j. Then S2, S3 have degrees <=2,3, and at each light time they equal 11*b_t^2, 16*b_t^3 respectively for some nonzero b_t. The degree <=6 identity

    11^3 S3(t)^2 = 16^2 S2(t)^3

holds at nine times, hence identically. Unique factorization in F17[t] forces S2=c A(t)^2, S3=d' A(t)^3 with A affine and nonzero, and constants c,d' nonzero. Normalize at one light time to obtain one affine a(t) with S2=11*a(t)^2 and S3=16*a(t)^3. At each light time this forces b_t=a(t), since equality of both squares and cubes determines a nonzero scalar. The centered negative set is exactly a(t)C0*d. By uniqueness of the signed function for fixed negatives, all centered f_t are dilations of one fixed signed shape, with dilation a(t) (relative to a normalized reference).

A nonzero component of its ninth tensor is some B!=0. The polynomial F9/B for that component (degree <=9) vanishes on Z and equals a(t)^9 on the nine light times. If a is constant nonzero, summing over F17 gives 9*a^9!=0, contrary to the zero sum of a polynomial of degree<=15. If a is nonconstant, its unique root r must be in Z. Compare the ninth-power polynomial a^9 with F9/B: their difference vanishes at all nine light times, so it is a scalar multiple of T(t)=prod_(light u)(t-u) (degree9). At r in Z, both a^9 and F9/B vanish, while T(r)!=0. Hence that scalar is zero. Then a^9 vanishes at all eight distinct low times, impossible for nonzero affine a. This proves all-index9 impossible, without needing a value for the divided polynomial at r.

### 2.2 All index8, case 16

The only available shape in this prescribed mask class is D, as all ordinary/three-negative shapes lie in M (case15). Its leading scalar at slope3 belongs to {+/-1,+/-4}. Since that scalar moment is cR with c!=0 at every light time, the new time scan rules it out.

### 2.3 All index8, case 15

Only ordinary, signed-three or B signed-four shapes occur, all with fixed balanced mask M. Their eighth scalar amplitudes at slope3 are respectively +/-1, +/-2, +/-2. The time scan of the earlier E8 proof gives only (2 ordinary,7 signed) or (1 ordinary,8 signed) when all nine nonroots qualify. In particular at least seven signed and at least one ordinary light time exist.

Each ordinary shape is centrally symmetric (invariant under scaling by 2 about its unique center); the signed-three shape is centrally symmetric about its negative midpoint; B is centrally symmetric about its negative mean. Hence for all light times the ninth tensor before centering is 9 F8 times the center's linear form. Since F8/R is a fixed nonzero tensor, projecting F9 modulo its multiples by linear forms gives a degree<=9 polynomial zero at all 17 times. Thus F9/R is a fixed eighth tensor times a linear form whose coefficients are affine in t. Dividing by 9 and the fixed nonzero amplitude shows that all nine centers are on one affine trajectory. Shear by it; every light shape is now centered at zero.

At any signed-three time its three negative points are {0,+a d,-a d}, with a!=0 and d in the two allowed directions {9,16}; one of the four extra copies is canceled. At any signed-four time all four extra copies are the four distinct negative points {+/-8 a d,+/-6 a d}, a!=0, in one of the same two directions. At an ordinary time every extra copy must be canceled, so at most one copy can occur at any point.

**If there are no signed-four times:** There are >=7 signed-three times. At each at least one trajectory is zero. One of the four affine trajectories is therefore identically zero. Among the remaining three trajectories there is an opposite nonzero pair at each signed-three time. There are only three possible pairs, so one opposite-pair equation holds at >=3 times and hence identically. Write that fixed pair as +/-L(t). At each signed-three time L(t) cannot vanish, because the other two trajectories then consist of the identically zero trajectory and at most one nonzero value, not enough for the negative opposite pair. The fixed opposite pair must give the actual two nonzero negatives: any different pair would share one index with the fixed pair and necessarily the same opposite values. The direction of L(t) is fixed by the same two-direction affine-vector argument. Thus L(t)=a(t)d for one affine scalar a and one fixed direction d. All centered signed-three functions are dilations of one fixed centered signed-three shape by a(t), using uniqueness for its prescribed negatives.

Choose a nonzero tenth-moment component of that shape. At every signed-three time the ratio of this component of F10 to the eighth scalar F8 is a fixed nonzero constant times a(t)^2. Since F8=cR, the degree<=2 polynomial F10/R equals a fixed nonzero constant times a(t)^2 at >=7 times, hence identically. At any ordinary centered time F10=0 (scaling by 2 forces this), so a(t)=0. The identically zero trajectory and the fixed opposite pair give at least three extra copies at zero. One hole cannot cancel three copies. This contradicts ordinariness.

**If there is a signed-four time:** None of the four centered trajectories is identically zero, as all four signed-four negatives are nonzero. Each trajectory can vanish at at most one time. Thus there are at most four signed-three times (each needs one zero), and at least three signed-four times. At signed-four times the sum of all four trajectories is zero, so it vanishes identically by affinity. At a signed-three time the three negative positions sum to zero, hence the one canceled extra is also zero. Thus at least two trajectories are zero at each signed-three time; there can be at most two such times in total. Consequently there are >=5 signed-four times.

At every signed-four time the extras consist of two opposite pairs. Of the three possible pairings, one occurs at least twice, so both equations hold identically; write the four trajectories as +/-A(t), +/-B(t). At each signed-four time they are nonzero collinear, and B/A is one of the four fixed scalar ratios {5,12,7,10}. Because there are >=5 such times, one ratio occurs twice, giving B(t)=k A(t) identically for fixed k!=0. At a signed-three time at least two zeros would now force all four copies to vanish, contradicting its nonzero negative pair. Hence there are no signed-three times, and >=7 signed-four times.

The direction of A(t) is fixed by the two-direction argument, so A(t)=a(t)d, a affine. By uniqueness for fixed negatives all signed-four functions are dilations of one centered signed-four shape. Its tenth tensor is nonzero; the same F10/R interpolation used above gives a(t)=0 at any ordinary light time. This collapses all four extra copies to zero, which a single hole cannot cancel. Again a contradiction.

All aligned cases are therefore impossible. Combined with the preceding E8 reduction, a hypothetical mass221 E8 packing must have four projected extra trajectories that **do not align** into four affine point trajectories. The later [alignment theorem](seventeen-221-excess-eight-complete-agent12.md) excludes this nonaligned alternative as well, completing E=8.

## 3. Reproduction and verification scope

Build `g++ -O3 -march=native -std=c++17 DirectionGap8Four.cpp -o check` with assertions. Run `./check --cases`; then `./check i` for i=0,...,16 (can parallelize; optional range arguments select canonical configurations). `./check i --mass` independently checks the orbit-mass totals; `./check --shapes` checks the explicit shapes and new time scan. All 17 full searches completed locally (the later added orbit-mass and shape checks were run separately, without replaying the identical exact-cover recursion). The local `DirectionGap8Four.lean` kernel-checks 14 named declarations: distinct/disjoint point lists, balanced masks, indices, explicit amplitudes, central symmetry, centered negative coordinates and moments, finite ratio and eighth-power identities, and small integer counting/collapse lemmas. Lean 4.36.0-rc2 accepted all, with no `sorryAx` or nonstandard axiom. It does not formalize the 4.59-billion-node exhaustive search, affine alignment hypothesis, or full geometric proof. The previous E6/E7 ordinary and signed-three census dependencies retain their review status. Independent review requested; no verified original-solution count change.
