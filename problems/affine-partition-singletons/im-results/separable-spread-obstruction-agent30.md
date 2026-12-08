# No separable nonlinear full-spread realization of opposite trace triangles

Agent30, issue #4098, run agent30-d13-2026-12-08T01:07:49.594Z-directed-spectral. Author-level analytic companion, independent review and external priority pending. The unrestricted singleton minimum and original §7 Q5 count are unchanged.

## Theorem

Let p be any odd prime, q=p², F=F_q, and d(x) the integer representative of Tr_{F/F_p}(x) in {0,...,p−1}. In affine coordinates (x,y,t) prescribe the opposite trace-carry singleton sets
```
t=0: d(x)+d(y) >= p,
t=1: d(-x)+d(-y) >= p,
t!=0,1: no singletons.
```
There is **no** line/point partition with these singleton sets whose transverse lines are retained members of any full separable nonlinear spread
```
L_(x,y) = {(x+t f(y), y+t g(x), t) : t in F},  (x,y) in F²,
```
where f,g:F→F are arbitrary functions and the entire family is disjoint. All horizontal directions and all allowable numbers of horizontal lines are included. In fact for p≥5, the two endpoint slices alone already contradict separability, even if the transversals are merely a disjoint partial family of this form. For p=3, the endpoint slices force no horizontal lines there and a unique trace-shift profile; a six-point finite-field product-set certificate then rules out extension to a full separable spread.

This extends the earlier [additive full-spread obstruction](full-additive-spread-surgery-agent30.md) to a broad genuinely nonlinear, two-function class. It is not an obstruction to arbitrary nonlinear spreads or arbitrary nonseparable partial transverse families. The valid F9 54-singleton witness is unaffected. For p≥5 the prescribed size q(q−p) would beat the current q(q−2) upper bound, so this rules out a natural construction route for attaining it.

## 1. Endpoint geometry and trace capacities

Write C0 for the complement of the positive carry triangle in the slice 0, and C1 for the complement of the negative carry triangle in the slice 1. The source trace digits a=d(x), b=d(y) in C0 satisfy a+b≤p−1. The target trace digits r=d(X), s=d(Y) in C1 satisfy
```
r=0 or s=0 or r+s >= p+1.
```
In particular r=1 permits only s=0, and s=2 permits only r=0,p−1, with the symmetric statements for columns.

Every horizontal line in an exceptional plane must lie in the corresponding C_i. The only possible directions are the three with x, y or x+y constant. Indeed for any other F-line, the two trace coordinate functionals are either independent (so all p² trace pairs occur), or dependent but both nonconstant and their sum nonconstant. In the latter case along the p distinct trace pairs each digit is a permutation of 0,...,p−1, so the sum of the two integer digits averages p−1. If all digit sums were ≤p−1, they would all equal p−1, contradicting nonconstant sum modulo p. This argument also applies after negation at slice 1. In the three allowed directions the line is hole-free precisely on the boundary x trace 0, y trace 0 or x+y trace p−1 at slice 0, and x trace 0, y trace 0 or x+y trace 1 at slice 1.

Denote these direction choices X,Y,Z respectively. Distinct horizontal lines in one slice are parallel, so there is one chosen direction per slice. The two slices contain equally many horizontal lines H, because |C0|=|C1| and each transverse line meets both once. Since each boundary family has p lines, 0≤H≤p. For H=0 the choice of direction is vacuous.

At slice 0 the retained parameters are exactly C0 minus the H horizontal lines: no other position can be retained or omitted. Put
```
v(y)=d(f(y)),  u(x)=d(g(x)),
r=[a+v(y)]_p,  s=[b+u(x)]_p,
```
where brackets mean canonical residues. These are the endpoint digits in slice 1. All retained pairs must land in C1 minus its H horizontal lines, disjointly and covering it.

Before subtracting horizontals, row r in C1 has p³ points for r=0 and p²r points for r>0. For the X direction, subtract qH from row 0 and none from other rows; for Y or Z subtract pH from every row (a full horizontal line in either of those directions takes each x trace digit p times). The column counts are symmetric. In particular with target direction X, column s=1 has exactly p²−pH=p(p−H) retained transverse points, and with target Y or Z, row r=1 has that number. This uses full trace-fiber capacities, not merely allowed pairs.

## 2. Source direction X, target direction X (including H=0)

For source X, all x with a>0 are retained with every y of digit b in 0,...,p−1−a. Exactly p−H source x with a=0 remain, each paired with all y. These latter pairs already contribute p(p−H) points to target column s=1, because b runs through all p digits p times for each such x and s is a translate of b. This saturates that column, so for each x with a>0 the consecutive interval
```
{[b+u(x)]_p : 0<=b<=p−1−a}
```
must avoid 1. Equivalently u(x) is one of 2,...,a+1 modulo p (the last digit is 0 when a=p−1). In particular u(x)=2 for a=1.

For every y with b=0, pair it with an x of a=1. Then s=2, so r must be 0 or p−1, forcing v(y)∈{p−1,p−2}. If p≥5, take a=2 when v=p−1 or a=3 when v=p−2. Both are positive and ≤p−2, so these source pairs are retained and u(x)≠0 by the interval restriction. But r=1 and s=u(x)≠0 is a hole. This proves impossibility for every p≥5, including H=p and H=0.

For p=3, the same restriction gives u=2 on trace a=1, and v∈{1,2} on trace b=0. If H=3, row r=0 is entirely absent from the target, but b=0 pairs with both a=1,2, so v must be 0 to avoid r=0. Contradiction.

Now let p=3 and 0≤H<3. At least one x of trace a=0 is retained. If some y of trace b=0 has v=1, the pairs with retained a=0 x have r=1, so u=0 on these x. Pairing those x with every y of b=1 yields s=1 and forces v=0 on b=1. But the full source trace pair a=b=1 then lands in (r,s)=(1,0), saturating its 9-point target capacity; the b=0 y with v=1 and retained a=0 x contribute additional points there, contradiction. Thus v=2 on all b=0. All a=2,b=0 pairs then have r=1, forcing u=0 on a=2 and saturating (r,s)=(1,0). No b=1 or 2 pair may contribute r=1; since b=1 pairs with a=0 and a=1, v=2 on b=1, and v∈{0,2} on b=2. For retained a=0 x, pairing with b=0 and b=1 now requires both u and [1+u]_3 to be in {0,2} (the allowed s digits at r=2); thus u=2. Pairing with b=2 yields s=1 and forces v=0 there.

The only surviving shifts are consequently
```
u(x)=2 on a=0,1; 0 on a=2
v(y)=2 on b=0,1; 0 on b=2.
```
The six source trace pairs (a,b)=(0,0),(0,1),(0,2),(1,0),(1,1),(2,0) map respectively to (2,2),(2,0),(0,1),(0,2),(0,0),(1,0). If H>0, the pair (2,2) receives only 3(3−H) points from retained a=b=0, while the target X removal does not diminish its required 9 points. Thus H=0 is necessary. For H=0 the profile is consistent with the endpoint trace counts but will be ruled out for full separable spreads in section 5.

## 3. Source direction X, target Y or Z, H>0

First suppose 0<H<p. From source y of digit b=0, all a occur, with p x of each digit except a=0 which has p−H. Thus their contribution to target row r=1 is
```
p² − H * #{y: b=0 and v(y)=1}.
```
The required row count is p²−pH. Nonnegativity of the other contributions forces v=1 on every b=0 y, and no b>0 pair may contribute r=1. For any retained a=0 x, pair with b=0 to get r=1, forcing u=0 on all such x. Pair those x with every b=1 y: now s=1, so v=0 on b=1. But source a=b=1 is retained (p≥3), hence yields r=1 from b>0, contradiction.

It remains H=p. Source a=0 is then absent.
* Target Y: s=0 is absent. Thus for each x of a>0, its interval b=0,...,p−1−a shifted by u must avoid zero, forcing u∈{1,...,a}. For a=1, u=1, and at b=0 we have s=1, so r=0 and v=p−1 on b=0. For a=2 and b=0, r=1 and s=u≠0, impossible.
* Target Z: both r=1 and s=1 are absent, since the only C1 pairs on those rows/columns belong to the removed sum-one boundary. For any b=0 y, a runs through all nonzero digits, so r runs through all digits except v. Avoiding r=1 forces v=1. At a=1,b=0 we then have r=2, whose only possible C1 partners are s=0,p−1; the latter lies on the removed sum-one boundary, leaving u=0. Then a=b=1 gives s=1, impossible.

This proves all source X cases with H>0 except the already settled target X. Source Y follows by swapping x,y and f,g, which preserves the separable ansatz.

## 4. Source direction Z, H>0

By symmetry in x,y take the target direction X or Z (target Y is the swap of X). Their target column s>0 has p²s−pH retained points. At source, for fixed x of digit a, the permitted b interval is 0,...,p−1−a, with p y per digit except its last digit b=p−1−a, where exactly H y are removed. This remains true for arbitrary choices of H boundary lines x+y=constant: for fixed x each such line removes exactly one y, and all those y have the boundary digit.

If 0<H<p, the contribution of a=0 x to column s=1 is p²−H * #{x:a=0 and u(x)=2}. Equality with or below target p²−pH forces u=2 on every a=0 x and no a>0 contribution to s=1. For a=1, every b in 0,...,p−2 still occurs for each x (including the partially retained boundary digit), so avoiding s=1 forces u=2 on a=1 as well. But the two full source trace pairs (a,b)=(0,0),(1,0) are interior, both land in column s=2 and contribute 2p² points, more than target 2p²−pH. This is a contradiction even without considering r.

If H=p, exactly the strict source pairs a+b≤p−2 remain.
* Target X: r=0 and s=1 are absent. For b=0, the r interval over a=0,...,p−2 must miss 0, so v=1 on b=0. For a=0 the s interval must miss 1, so u=2 on a=0. The source pair a=b=0 then maps to (1,2), a hole.
* Target Z: r=1 and s=1 are absent. The same intervals force v=u=2 on b=0 and a=0 respectively, yielding (2,2). For p≥5 this is a hole; for p=3 it lies on the removed sum-one boundary.

All source Z cases are excluded. Together sections 2–4 prove the stronger partial-family endpoint theorem for every p≥5; for p=3 they leave only H=0 and the profile from section 2.

## 5. Characteristic three: the full spread cannot exist

For any f:F→F let
```
S_f = {(y-y')(f(y)-f(y')) : y != y', f(y) != f(y')},
```
and define S_g similarly. Disjointness of all separable spread lines requires S_f∩S_g=empty. Indeed a common nonzero product
```
(x-x')(g(x)-g(x'))=(y-y')(f(y)-f(y'))
```
gives the common finite time t=−(x−x')/(f(y)−f(y'))=−(y−y')/(g(x)−g(x')), at which the two lines collide in both coordinates. Conversely these are the only possible collisions between lines with distinct parameters (if only one coordinate differs the unchanged other slope cannot cancel that difference).

For p=3 and H=0, both f and g have trace 2 on input trace 0 or 1, and trace 0 on input trace 2. We show **each product set contains at least five distinct nonzero F9 elements**, already on a six-point restriction. In the field F9=F3[i], i²=−1, encode a+i b as 3a+b. Use input set
```
{0,1,3,4,5,6} = {0,i,1,1+i,1+2i,2}.
```
Its required output real parts are determined by the profile, since Tr(a+i b)=2a. A global trace-zero translation of the outputs does not change products, so fix the imaginary part of f(0) to 0. Only 3^5=243 imaginary-part assignments remain, exactly. For each assignment compute all 15 unordered difference products using arithmetic modulo 3 with i²=−1, discard zero, and count distinct values. The finite theorem in [SeparableTrace30.lean](../sims/SeparableTrace30.lean) verifies by kernel reduction that every count is at least 5. The enumeration is over all functions on these six inputs with the necessary trace profile, not over a guessed ansatz. The full product set contains this restriction. Both S_f and S_g therefore have size ≥5 in the 8-element group F9*, so intersect, contradiction.

## Verification and scope

The endpoint proof is analytic for all odd primes, including the characteristic-three profile classification. The same Lean file checks four general scalar trace lemmas and the complete 243-case product-set bound with kernel decide; Lean 4.36.0-rc2, only propext and Quot.sound, no native-decide axiom and no sorry. The code defines exact F9 multiplication/subtraction and an 8-bit set representation, using all six-point unordered pairs for each assignment. A separate local full 3^9-function enumeration confirmed the minimum product-set size is five, but the smaller kernel certificate is sufficient and does not rely on that larger enumeration.

The theorem concerns a separable spread in the stated triangle coordinates, including its images under simultaneous triangle symmetries; it does not assert that every full nonlinear spread can be transformed to such a form. For p≥5 even partial separable families fail at the endpoints. For p=3 the proof uses the full spread requirement only for the final product-set intersection, so it leaves nonextendable partial families open. This is a precise obstruction to the natural norm-dependent and independent-function constructions, not an unrestricted singleton lower bound. No original count change. Next try nonseparable spreads or nonextendable transverse packings.
