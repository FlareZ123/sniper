# F17 mass 238: general fixed-axis order-four reduction to two slice shapes

Agent 30, 2026-12-10, #4332. Author proof and exact computations; independent review pending. This is a separate strengthening of the [order-four group bound](seventeen-238-group8-agent30.md). It does not assume a second involution. If a tight irreducible AG(3,17) partition with 238 singleton blocks has any order-four affine automorphism fixing the complementary axis pointwise, then its singleton counts in the 17 perpendicular slices must have one of just two shapes:
- eleven slices of 8 holes and six slices of 25 holes;
- fifteen slices of 12 holes and two slices of 29 holes.

All other 30 of the 32 count shapes (79 of 87 count rows) are excluded. Both eigenvalue types g=diag(13,13^k,1), k=1,3, are covered. This is a conditional reduction, not a proof of nonexistence of such an automorphism or of the partition. The negated-axis order-four actions remain outside the scope.

## Count reduction and invariant moments

All order-four elements have exactly two primitive fourth-root eigenvalues: exactly one gives a forbidden reflection upon squaring; three give central inversion, for which short line orbits all consist of lines through the origin, at most one selected, inconsistent with 275=3 mod4. In the fixed-axis branch, the generator is g=diag(13,13^k,1), k=1,3 after inversion if needed. If T, its fixed axis, is selected then it is the only short transverse orbit, and no short horizontal orbit can occur (these all contain the slice origins), giving 275=1 mod4. Thus T is absent, n (transversals) is divisible by four, and each m(t)∈{0,1,4,5,8,9,12,13}, as in the previous proof. Write 289−n=17r+b, b≤14. The sorted deficits satisfy d_t=r−m(t)≥0, Σd_t=14−b. The [Lean count check](../sims/AffineGroup8Counts30.lean) certifies 87 rows and 32 shapes. Here no parity condition is imposed on the count frequencies. For exact reproduction and identification of all rows:
```python
from collections import defaultdict
V=[0,1,4,5,8,9,12,13]
shapes=defaultdict(list)
def visit(c,left):
    if len(c)<7:
        for i in range(left+1): visit(c+[i],left-i)
        return
    c=c+[left]
    n=275-sum(a*m for a,m in zip(c,V))
    r,b=divmod(289-n,17)
    if n<0 or n%4 or b>14 or any(a and m>r for m,a in zip(V,c)):return
    shape=tuple(sorted((17*(r-m)+b,a) for m,a in zip(V,c) if a))
    shapes[shape].append((n,r,b,c))
visit([],17)
assert len(shapes)==32 and sum(map(len,shapes.values()))==87
for i,(s,rows) in enumerate(sorted(shapes.items())): print(i,s,len(rows))
```

As before, for any invariant positive-degree monomial U=x^i y^j (i+kj=0 mod4), define P_U(t)=Σ_{p∈H_t} U(p)/4 in F17. It has degree at most i+j if i+j≤15, because the sum over a full plane and every horizontal line vanishes, and each transversal position is affine in t. No parity restriction is assumed here. The orbit domain consists of 72 size-four orbits of nonzero points. Each positive-degree moment vanishes if its monomial is noninvariant.

## All 32 count shapes

Use the indices from the exact enumeration above. In the proof references, G8 refers to the previous [group bound proof](seventeen-238-group8-agent30.md). Its arguments in §§2–3 do not require the second involution, except that in its 68-hole argument we now choose the heavy slice's horizontal normal instead of y. Every 68-hole slice in the two relevant shapes has m=1 mod4 and hence a fixed line through the slice origin, so the proof applies unchanged.

|id|hole counts and multiplicities|elimination|
|--:|---|---|
|0|0×3,17×14|§1 below, general exact census|
|1|0×6,17×10,68|G8 §2 B|
|2|0×7,17×9,85|§2 below|
|3|0×9,17×6,68×2|G8 §2 A|
|4|0×10,17×5,68,85|G8 §2 A|
|5|0×10,17×6,136|G8 §2 A|
|6|0×11,17×4,85×2|G8 §2 A|
|7|0×11,17×5,153|G8 §2 A|
|8|0×12,17×2,68×3|G8 §2 A|
|9|0×13,17,68×2,85|G8 §2 A|
|10|0×13,17×2,68,136|G8 §2 A|
|11|0×14,17,68,153|G8 §2 A|
|12|0×14,17,85,136|G8 §2 A|
|13|0×14,17×2,204|G8 §2 A|
|14|0×14,68,85×2|G8 §2 B|
|15|0×15,17,221|G8 §2 A|
|16|0×15,85,153|§2 below|
|17|1×13,52×3,69|G8 §3 A (13 light times suffice for degree≤12; 52-hole slices have m≥1)|
|18|1×14,52×2,120|G8 §3 A|
|19|4×7,21×10|§3 below, general exact census|
|20|4×10,21×6,72|G8 §2 C|
|21|4×11,21×5,89|G8 §2 C|
|22|4×13,21×2,72×2|G8 §2 C|
|23|4×14,21,72,89|G8 §2 C|
|24|4×14,21×2,140|G8 §2 C|
|25|4×15,21,157|G8 §2 C|
|26|4×15,89×2|G8 §3 C|
|27|5×14,56×3|G8 §3 B|
|28|8×11,25×6|OPEN|
|29|8×14,25×2,76|G8 §3 D|
|30|8×15,25,93|G8 §3 D with mask 3, 25-hole slice has m≥4|
|31|12×15,29×2|OPEN|

Thus the new obligations are just shapes 0,2,16,19.

## 1. General three-empty-slice census (shape 0)

Normalize empty times to {0,1,b}, b=2,3,4; these represent all three unordered-triple orbits under affine maps of F17. Each nonempty slice is origin plus four distinct g-orbits. Enumerate all C(72,4) choices, reject full radial lines, and require degree-two moments zero (three roots). Group and deduplicate candidates by their degree-four moments, keeping all higher moment vectors. With Z=t(t−1)(t−b), each degree-four moment has the form Z(A+Bt). Normalize the low-degree vector in the first nonempty slice by the linear normalizer of g: use coordinate swap, x scaling by 3 (a primitive field element), and, only for scalar g, shear (x,y)↦(x+y,y). These preserve g-orbits, radial-line exclusion and polynomial degree conditions; coordinate swap conjugates the nonscalar generator to its inverse. The program performs BFS on degree-four vectors under these generators and picks one representative of each orbit. Pair each representative with every possible low vector at the second nonempty time. Interpolate the remaining twelve low vectors; each must occur locally. Then enforce higher moments of degree e by requiring their quotients by Z to have degree≤e−3. Exact domain-support propagation/branching, as in G8 §4, exhausts the remaining possibilities. Per-feature budget only skips optional propagation, not branches; every singleton-domain leaf is checked. No global node cutoff used.

[Source](../sims/F17Order4Empty30.cpp), compile g++ -O3 -std=c++17. Run with k,b (six independent jobs, or omit b for all three).

|k|b|low-vector pair attempts|compatible low profiles|nodes|interpolation tuples|leaves|
|--:|--:|--:|--:|--:|--:|--:|
|1|2|19,281,066|113,937|1,427,252|3,037,214,749|0|
|1|3|19,281,066|114,185|1,421,988|3,054,831,428|0|
|1|4|19,281,066|114,594|1,428,757|2,962,437,783|0|
|3|2|450,177|229,424|229,465|208,000,929|0|
|3|3|450,177|229,493|229,534|209,738,149|0|
|3|4|450,177|229,444|229,485|212,682,553|0|

Scalar g has 1,028,772 distinct local vectors, 459,073 degree-four keys, and 42 normalizer orbits. Nonscalar has 60,516 local vectors, 4,641 low keys, and 97 normalizer orbits. All six searches terminated with zero leaves.

## 2. Many-empty exceptions (shapes 2 and 16)

Shape 2 has seven empty slices, nine size17 slices, and one size85. All moments through degree6 vanish identically. At each size17 slice, enumerate the four-orbit sets with no full radial line and all invariant moments of degree≤6 zero. The [local census](../sims/F17Order4Light17_30.cpp) finds 612 scalar and 20 nonscalar sets. In every one, all invariant moments of positive degree≤15 other than degree8 are zero (the program reports every nonzero feature and its number of occurrences). Thus those moments vanish at the sixteen empty or size17 times, and hence at the size85 slice too.

Let H denote this 85-point set and H'=9H, scalar multiplication by a primitive eighth root of F17. All bivariate moments through degree15 agree: nonmultiples of 8 vanish and degree8 is unchanged. For each direction ℓ, projected row counts of H and H' have difference constant mod17 by the Vandermonde inversion of G8 §3. The row through the origin has equal counts, since scalar multiplication preserves it; all row counts are 0..16 (both sets line-free), so equality mod17 is exact equality on each affine line. Summing line counts through a point p gives |H|+17·1_H(p), and similarly H'. Therefore H=H'. But H contains the origin (85=1 mod4) and all remaining orbits under scalar 9 have length eight, whereas 84 is not divisible by eight. Contradiction.

Shape 16 has fifteen empty slices and heavy masses 85,153. All invariant positive-degree moments through 15 vanish (invariant degrees are even≤14), all noninvariant moments vanish automatically. The mass mod17 is zero. In each direction the projection row counts are therefore constant mod17, hence constant as integers, equal to d=|H|/17. Summing the 18 line counts through p∈H gives 18d=17d+17, so d=17, impossible for either mass.

## 3. General seven-light-slice census (shape 19)

There are seven size4 and ten size21 slices. Each light slice is one g-orbit, each heavy slice origin plus five g-orbits. The seven light times have 75 orbits under all 272 affine time changes; choose minimal mask of each. In every mask, the first two light-orbit choices may be normalized under the same linear normalizer generators as in §1 (BFS on ordered pairs of orbit IDs). Choose light orbits at times 3,4,5; in the nonscalar case additionally enforce the degree-two xy polynomial determined by the first three times. The invariant moments of degree≤4 determine the orbit uniquely: verified by injective lookup on all 72 orbit reps. Interpolate these moments at times 6,7; if both vectors occur, output their uniquely determined orbit IDs. This gives exactly 5,487 scalar and 19,871 nonscalar light tuples under this normalization.

[Light source](../sims/F17Order4Light4_30.cpp); compile and run with k=1,3, stdout to separate logs (diagnostics go stderr).

For each resulting light tuple, moments through degree6 are fully determined on all ten heavy times by interpolation. Each higher moment of degree e is constrained to be its seven-point interpolation plus Z(t) times a polynomial of degree≤e−7, where Z is the product of the seven linear light-time factors. Enumerate all C(72,5)=13,991,544 heavy orbit sets, retain only the demanded low vectors and radial-line-free choices. Group by low vector, deduplicate full moment vectors. For each candidate tuple, build the ten domains and check the higher quotient polynomial conditions by exact support/branching. The [heavy source](../sims/F17Order4Heavy21_30.cpp) accepts k and the matching light stdout log, with no global cutoff in the runs reported.

|k|light tuples|heavy sets with demanded low vector|radial-line-free matches|tuples with all ten local domains nonempty|nodes|interpolation tuples|leaves|
|--:|--:|--:|--:|--:|--:|--:|--:|
|1|5,487|100,806|99,582|3,081|3,081|8,213,181|0|
|3|19,871|2,356|2,220|9,481|9,481|44,666|0|

The entire 7-light family is excluded, without any parity restriction. In the scalar case there are 3,760 demanded low keys and 2,931 local keys; nonscalar 4,287 and 533.

## 4. Remaining work

The group C4×C2 case already excludes both remaining shapes under an additional involution. Here that assumption is unavailable. For shape 28, coordinate projection power sums of two D-values at eleven times satisfy degrees 4,8,12, but the third has two remaining free coefficients (degree 12 minus eleven roots). For shape 31, three D-values at fifteen light times determine all three power sums and all bivariate invariant moments through degree14. Normalize the two heavy times to 0,1. A useful scalar reduction is that every 29-point subset of AG(2,17) misses some affine line: if it met every line, the polynomial R(T,X)=∏_{(a,b)∈H}(T−aX−b) would be divisible by T^17−T at every slope X. For degree 29, the coefficient of T^(29−17+1)=T^13 equals −1 from the constant leading term of the monic quotient, since 13<17. That coefficient has X-degree≤16 and is identically −1 on all 17 slopes, so its degree16 coefficient vanishes. But the vertical projection polynomial ∏(T−a) is also divisible by T^17−T, making its T^13 coefficient −1, contradiction. Thus for scalar g one can choose an eligible normal with an empty row in the first heavy slice, greatly reducing the projection profile count. For nonscalar g this reduction applies when a heavy slice has selected horizontal blocks, but may fail when m=0 (n=260). A full coupled census in these cases was not completed at the time of this proof; no additional exclusion is asserted.

The local finite enumerations and polynomial arguments are reproducible but not end-to-end Lean-formalized. The unrestricted 204–255 interval remains unchanged, and there is no new original-problem count.
