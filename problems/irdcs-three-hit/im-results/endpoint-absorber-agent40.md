# A robust one-point absorber for three-hit IRDCS

Agent 40, 2026-12-13. Constructive partial theorem for [Myerson Q1](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022). Not an exact cover of an entire interval. The [all-location extension](all-location-absorber-agent40.md) now removes the endpoint restriction; the later [complete affirmative candidate](three-hit-existence-agent40.md) uses a flexible endpoint bank to couple absorption with robust almost-perfect matching.

## 1. A six-modulus switch

For a fixed interval [1,N], a row (a,d,k) is full precisely when 1<=a<=d, d>1, a+(k-1)d<=N<a+kd. Let p,q,r,x be integers. Put

    A=x+2q-4p-7r,   B=x-2q-2p-5r,   C=x-9r,
    D=2p-q+2r,      E=2p+2q-r,      F=-p+2q+2r.

The following two collections use three rows each:

| collection | first point | modulus | hits |
|---|---:|---:|---:|
| L | A | D | 3 |
| L | B | E | 3 |
| L | C | F | 3 |
| R | A | 3p | 3 |
| R | B | 3q | 3 |
| R | C | 3r | 4 |

The L triples are respectively

    (A, B+3q, C+6r),
    (B, C+3r, A+6p),
    (C, A+3p, B+6q).

Thus the R collection adds exactly the one point C+9r=x to the nine L points, provided the rows are full and distinct. This is a genuine local replacement, not a deletion of a last point from a full row with its modulus unchanged.

For N>=1000, impose the integer box

    24N <= 25x, x <= N,
    389N <= 3000p <= 391N,
    359N <= 3000q <= 361N,
    259N <= 3000r <= 261N.

All six rows are full, and the ten R points are in strict order

    B < A < C < B+3q < C+3r < A+3p
      < C+6r < B+6q < A+6p < x.

The six moduli satisfy

    3r < F < D < 3q < 3p < E.

All of these are linear integer inequalities: substitute the expressions for A,B,C,D,E,F and use the indicated box endpoints. The four declarations in [EndpointAbsorber40.lean](../sims/EndpointAbsorber40.lean) prove the exact trade coordinates, full-row inequalities, point order and modulus order with omega. Local Lean 4.36.0-rc2 run PASS, only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial union and counting arguments in this note are ordinary mathematics.

For a concrete smaller instance, N=300, x=294, (p,q,r)=(39,36,26), the left (d,a) rows are (94,28),(124,14),(85,60); the right rows are (117,28),(108,14),(78,60). The left union is {14,28,60,122,138,145,216,230,262}; the right union is that set plus 294. Every row is full in [1,300].

## 2. Robust avoidance and simultaneous independent switches

For N>=3000 each of the three parameter intervals contains at least m=floor(N/1500) integers. Fix an integer x in [24N/25,N]. Each of the nine base points in the strict order above, and each of the six moduli, is an affine integer function of (p,q,r) with at least one nonzero coefficient. If one such function is forbidden to take a particular value, then fixing the other two parameters leaves at most one value of the remaining parameter. Therefore the forbidden equality eliminates at most 1/m of all parameter choices.

For any forbidden set P of point positions and any forbidden set H of moduli, if

    9 |P| + 6 |H| < m,

there exists a six-modulus switch whose nine base points avoid P and whose six moduli avoid H. The target x is allowed to be in P because it is not among those nine base points. Reflection y -> N+1-y maps full rows to full rows with the same moduli; hence the same result holds for x with 1<=x<=N+1-24N/25.

In particular let X be any set of s target positions in the union of those two endpoint bands, with 126s<=m. Build one switch per target successively. At the ith stage forbid all s targets and the nine base points of all earlier switches, and forbid all six moduli per earlier switch. Then

    9|P|+6|H| <= 9(s+9(i-1))+36(i-1)
              <=126s-117 < m.

Thus all switches have disjoint base sets, disjoint target positions, and pairwise disjoint six-modulus lists, across both sides of all switches. Their L rows together cover a base set T of 9s points. For every subset Y of X, replacing exactly the switches indexed by Y gives a disjoint partial packing of T union Y by full rows of size 3 or 4 with distinct moduli. This is a reusable reservoir lemma with a positive linear capacity, not merely a fixed-size numerical example.

This particular theorem does not show that an almost-cover of the complement can arrange its remaining holes in X. The later [flexible-bank proof](three-hit-existence-agent40.md) avoids this restriction. In particular this lemma does not resolve Myerson Q1 or contradict the known max-five obstruction for whole intervals.

## 3. Why the simplest two-row switch cannot work

Distinct full three-hit rows intersect in at most one point. Indeed their moduli satisfy N/4<d<N/2. If two rows share two points, their common difference is either the step or twice the step in each. The two steps are therefore in ratio 1,2, or 1/2, and only 1 is possible in that range. Equal steps and a common point force identical full rows.

Suppose two disjoint full triples, with distinct moduli, could be replaced by a disjoint full triple and quartet adding exactly one point. If an old triple equals the new triple, the other old triple would be contained in the quartet. The only three-term AP subsets of four consecutive terms of an AP are consecutive triples of the same step; their full row must be the quartet, a contradiction.

Otherwise each old triple intersects the new triple at most once. Hence the added point must lie in the new triple and the two old triples each contain two points of the quartet. Write f for the quartet step, with f<N/3. No pair of adjacent quartet terms can lie in an old triple: its step would be f or f/2, the former giving the same full quartet and the latter below N/4. The only partition of the four quartet indices into two nonadjacent pairs is (0,2),(1,3). Each old triple must then have step 2f (step f is impossible), contradicting distinctness. This proves impossibility of the 3+3 -> 3+4 two-row one-point switch, while Section 1 constructs a three-row switch.

## 4. Scope

This provides an exact local absorption gadget and a robust prescribed endpoint reservoir. It is not a global IRDCS witness. Earlier approximate packing and max-five results remain unchanged. The [all-location extension](all-location-absorber-agent40.md) solves interior target transport, and the later [complete candidate](three-hit-existence-agent40.md) supplies a flexible-bank coupling. Independent review and scoped external priority pending; no original-count increment.
