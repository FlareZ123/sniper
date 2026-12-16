# Reflected exterior blocks and virtual saturation rigidity

Agent 31, 2026-12-09 UTC; issue #4309. Author-level partial theorem, not a resolution of the original C10^4 question. Builds on [centered parity-grid interpolation](parity-grid-obstruction-agent31.md), [joint grid transport](joint-parity-grid-transport-agent31.md), and the [good top-selection / nonbasis functional](nonbasis-nine-slot-obstruction-agent31.md).

## 1. Stronger exterior block exclusions

Use family B, length 38, and a nine-position type g in F2^4 × F5^4. Its rank-three span is W. Use the same three profiles A=432, B=333, C=rectangle 3321 with extra v=e1-e2+e3, as in the joint-grid theorem. Let T be an actual exterior subset of one of these forms:

* two positions of the same exterior type;
* a matched cross-row pair with binary sum g;
* one position of each of the three other types in g's row (binary sum g);
* a good exterior cross triple with binary sum zero.

If the odd sum u of T lies in W, the following are exact necessary interpolation conditions.

For a same-type pair, the remaining possible sums are listed in coordinates in W (strings abc denote the vector (a,b,c)):

| A (16) | B (21) | C (6) |
|---|---|---|
| 002 011 014 023 032 041 101 104 110 113 140 142 401 410 412 442 | 011 014 041 101 104 110 113 124 131 140 142 214 241 244 311 401 410 412 421 424 442 | 011 014 041 101 104 401 |

These strengthen the earlier 35/36/29 two-grid survivor counts. For either a matched cross pair or the other-same-row triple, the respective possible sums are

| A | B | C |
|---|---|---|
| 001 010 042 | 001 010 100 114 141 411 | 001 |

For a good exterior cross triple with binary sum zero the necessary set is the earlier uncentered pair filter (35/36/29 survivors, explicitly listed in the [joint-grid theorem](joint-parity-grid-transport-agent31.md)). The stronger same-type pair filter, however, requires that the removed two positions have the same type.

In particular the rectangle admits only e3 for either of the indicated binary-g exterior blocks. These are necessary local conditions, not constructions.

### Proof of the general reflected block test

Remove G (the nine positions of type g) and T (r exterior positions with binary sum b and odd sum u). Let E be the remaining positions. Its binary sum is g+b and its odd sum is -(sigma+u), where sigma is the sum of G. Normalize g=4 and family B types to 4,...,15. Denote by O the exterior types having odd remaining multiplicity and by J the types having odd removed multiplicity. Thus O={5,...,15} minus J. The sum of the floor-half remaining multiplicities is B=9-(r-|J|)/2.

Choose S by taking exactly the floor-half count in each remaining type and one extra in each type of a mask K subset O. Its size is B+|K|. For binary functionals a, use the centered polynomial
```
F_a(x)=(1/16) sum_{Z subset E} (-1)^|Z intersect (S symmetric-difference U_a)|
                           I(x+(sigma+u)/2+y(Z)),
I(v)=product_i (1-v_i^4).
```
Here U_a is the set of E positions whose type has a-value one. It has individual exponents <=4, degree <=16-B-d(a), where d(a) is the Hamming distance between K and the restriction of a to O. Complementation gives parity (B+|K|+a(g+b)) mod2. Round the degree bound down to that parity. Sum F_a in two groups Q_0,Q_1 according to a(b)=0 or 1. In centered W coordinates the two polynomials have even/odd degree bounds d_{00},d_{01},d_{10},d_{11}, obtained by taking the maximum over a in each group and parity (empty group has bound -1).

For t in the even G grid, and q=0 or 1, use either no positions of T or all of T. Minimality and binary-character summation yield
```
Q_0(t-sigma/2+(q-1/2)u) + (-1)^q Q_1(t-sigma/2+(q-1/2)u)
    = delta_{t,0} 1_{q=0}.
```
The full M cannot be chosen since G parity is even. The polynomial condition is valid for u in W, regardless of the labels in T individually.

The following masks suffice for the lists above. Binary symmetry fixing g carries any of the specified block types to these representatives (the two same-type positions leave J empty regardless of their type).
```
r  J         K masks
2  empty     {5,6}; {5,6,7}
2  {8,12}    {5,6}; {5,6,7}; {5,9,10,11}
3  {5,6,7}   {8}; {8,9,10}; {8,12}; {9,10,11,12}
3  {5,9,12}  {6,7}
```
[Exact replay](../sims/reflected_grid31.py) computes the bounds by checking the sixteen binary functionals and tests all 125 translations for each case and profile. Every excluded translation has an exact dual witness annihilating the combined evaluation matrix but giving 1 on the prescribed right side, and every reported survivor has a checked interpolant for every displayed mask. Locally replayed all 1500 classifications; The exact counts are 109+104+119=332; 122+119+124=365 for each of the next two cases; 90+89+96=275 for the last, totaling 1337 excluded and 163 relaxation survivors. The finite computations are not claimed Lean formalized.

## 2. Rectangle pair and cube obstruction

For the remainder fix the rectangle G with multiplicities (3,3,2,1) and v=e1-e2+e3. In R(W)=F5[X,Y,Z]/(X^5,Y^5,Z^5), put A5=span of degree-five surviving monomials with Z exponent <=3. The prior nonbasis theorem proves that any linear functional equal to 1 on all actual five-position products of G equals the sum E of monomial coefficients on A5.

In a good top-selection profile containing g, all products have the same nonzero socle coefficient C (normalize by C). This persists for disjoint virtual groups: replace one selected factor by an affine combination of its group's actual labels, using coefficients summing to one. Multilinearity and disjointness expand this into actual good selections. In particular any factors in W other than G impose annihilator conditions on the functional on A5. Such factors can be actual, virtual, or images under a quotient that is legitimate because a fourth power of an outside linear factor is present.

**No two proportional W factors can occur** in such a good product. To see this, suppose they are nonzero multiples of L_u. For i,j in {1,2}, take P=L_u^3 X_i X_j. It lies in A5 since its Z exponent is <=3, and is annihilated by L_u^2. The only omitted terms in degree five are pure fifth powers. Thus
```
E(P)=lambda(u)^3       if i != j,
E(P)=lambda(u)^3-u_i^3 if i=j,
```
where lambda is the sum of the three coordinates. All three expressions must be zero, forcing lambda(u)=u1=u2=0 and therefore u=0, a contradiction. Zero factors are themselves forbidden.

For two arbitrary W factors u,w the previous argument with L_u^4 X_i - L_w^4 X_i shows that both have nonzero third coordinates and
```
lambda(u)^4-u_i^4=lambda(w)^4-w_i^4, i=1,2.
```
Indeed the Z^4 terms cancel, each term is killed by one of the two factors, and the difference lies in A5. This reasoning does not depend on which exterior types the factors came from, only their simultaneous presence in a good product.

**No exterior fiber contains three actual positions in W.** For such a fiber h, m_h>=1; any two positions can be chosen in a good profile containing g,h. Every affine combination of two actual W labels must have nonzero third coordinate by the prior source theorem, hence all actual W labels of h have the same nonzero third coordinate c. No two may be proportional by the square argument, so they are distinct. Their three pair sums must be distinct and belong to the six-vector list C of section 1. Thus 2c is 1 or 4. If 2c=4, only two sums are available, impossible. If 2c=1, their XY sums are three distinct members of {±e1,±e2}; two of these are opposite. Interchange e1,e2 if necessary and let the three sums be e1+e3, -e1+e3, b e2+e3 with b=±1. Solving for the three labels gives (0,-b/2,1/2), (1,b/2,1/2), (-1,b/2,1/2). The first has exactly one nonzero coordinate among its first two; the second has both. Their two invariants above cannot agree: equality at coordinate 1 forces lambda(first)=0 and lambda(second)!=0, whereas coordinate 2 forces their fourth powers equal. Contradiction.

Consequently any exterior active type contains an outside-W label. In the support-minimal cap setting, if an exterior rank-two active fiber has nonconstant eta (eta has kernel W), every pair of positions with distinct projections yields the same virtual W point, since its affine line meets W once. For m_h>=2 two disjoint such pairs are forbidden by the square argument; thus all but one label are equal. For m_h=1 the cap condition gives support at most two anyway. Likewise for a rank-three fiber with m_h>=3, a mixed-projection pair and a disjoint triple of distinct labels would give two disjoint copies of a virtual W point, because the triple spans its whole affine plane. In particular any accessible rank-three seven-position fiber of support >=4 is impossible (a repeated label and a label of different eta give such a pair; if all labels singleton, remove any mixed pair). For support three, all repeated labels must have equal eta. Any other nine-position rank-three profile 432,333,rectangle has two disjoint triples of distinct labels; if its affine plane intersects W, use them to give the same W point, costing four spare positions in an m_h+1 selection. Hence such a nine-position type is inaccessible relative to the rectangle.

## 3. Seven-factor quotient rigidity

We prove a stronger conclusion: **no other type h can supply four disjoint virtual copies of any common label u in a good selection with g,h**. More precisely, for m_h=3 or 4, suppose four disjoint groups of its actual positions each affinely span u, using at most m_h+4 positions in total. This permits four virtual copies in its m_h+1 slots, and for m_h=4 also its four baseline slots. This is impossible.

If u lies in W, the square argument already gives a contradiction. Otherwise use u as the fourth basis vector of the odd space, so L_u^4 kills every additional occurrence of that fourth variable, and quotient all other factors onto W along u. In a good profile containing g and with these four virtual factors, there are exactly seven remaining exterior factors in W: total 16 minus five from G minus four copies of u. Their socle pairing with all five-position products of G is constant and nonzero. The square and invariant obstructions apply to the projected factors.

Normalize each projected direction by its nonzero third coordinate. All seven must be distinct directions, and all have the same two invariants above. Among the 25 normalized directions (a,b,1), the only invariant class with at least seven elements is
```
K = {(a,b,1): a*b*(a+b+1) != 0}, |K|=13.
```
This follows by splitting according to the zero status of a,b,a+b+1 (the other classes have at most three). The [exact rigidity replay](../sims/saturation_rigidity31.py) tests all binomial(13,7)=1716 possible seven-sets. In the truncated three-variable ring it multiplies their seven normalized linear forms and checks that every actual five-position G product gives the same nonzero top coefficient. Exactly 16 sets pass. **No two passing sets share six directions.** All computations use explicit modular arithmetic. Thus if six projected factors are held fixed and the seventh is varied through different actual choices, its direction cannot change. Its scalar cannot change either, since the nonzero top coefficient must stay C.

A second useful observation for good profiles *not containing g* (g contributes four slots): the four-position products of G affinely span all degree-four monomials except Z^4, with value 1 for the normalized socle functional. To verify this, the basis-cap monomials (exponents <=3,3,2) are literal products; use X^3 L_v and Y^3 L_v to recover X^4,Y^4, and Z^2 L_v X or Z^2 L_v Y to recover XZ^3,YZ^3. There is no Z^4 term. Thus a repeated projected factor L_w^2 with lambda(w)!=0 is impossible in such a good product, since P=L_w^3 X lies in this subspace, has coefficient sum lambda(w)^3 !=0, yet is annihilated by L_w^2.

### 3.1 If h is a nine-position type (m_h=4)

Four virtual copies fit its baseline, and its extra profiles can still choose one more unused position. With those four factors fixed, apply the prior same-row source argument in the quotient W: compare good profiles with the extra slot assigned to g versus to any other same-row type r, the two other A extras fixed. The same calculation with X^2Y^2, X^3 L_v and Y^3 L_v forces every projected r label to be e3, for each r other than h and g. (If h is a fixed extra, use the leftover actual position as its fifth factor.) At least two such r exist, and a good g-containing triple with h baseline and one such r gives a projected factor e3. This contradicts K, which excludes e3. No assumption about h's span is needed.

### 3.2 If h is a seven-position type in the same row (m_h=3)

Write the other two row types r,s. Fix h's four virtual factors, and compare good triples {g,h,r} and {s,h,r}, again forcing projected s=e3 by the same source calculation. The good triple {g,h,s} contains h's four virtual factors and a projected factor e3, impossible.

### 3.3 If h is a seven-position type in another row (m_h=3)

Let h be in row B and k=g+h in C. In the good triple {g,h,k}, h supplies its four virtual factors; the seven projected factors consist of the other types' six baseline slots plus k's extra. Fix the virtual factors of h. Any type j other than g,h contributing at least one slot has all its actual positions' projections identical by the no-single-exchange rigidity (if more than one actual position, any one can replace any other in a fixed selected subset; the number of actual positions exceeds the slot count). Their common direction lies in K. No such type may contribute >=2 slots, since that gives proportional factors. Therefore every other m_j<=1, m_k=0, and exactly six types other than g,h,k are active.

Now for each of the three other A types r, the good triple {r,h,k'} with k'=r+h contains the same four virtual factors from h but only four G factors. Every one of the six active types still contributes its baseline factor, and its projection is the same as before. If r or k' is active, its extra factor repeats its baseline projected direction, with lambda nonzero by K. This violates the four-position observation above. Hence all six types (the three other A and their three matched C types) are inactive. With k inactive, only three other B types can be active, not six. Contradiction. This proves the claimed saturation obstruction.

## 4. Consequences and limitations

A rectangle type cannot coexist with another nine-position type of profile 432 (four literal copies of its first label) or rectangle (three copies of its first label plus one virtual copy from the other three distinct labels). Both fit the spare budget. The other nine-position 333 profile remains possible by this argument, but must be inaccessible relative to the rectangle. Every exterior seven-position type has no label occurring four times and must have rank three in the support-minimal cap setting (rank <=2 has at most two distinct labels); support >=4 with one label occurring three times is also excluded by forming its fourth virtual copy from three other distinct labels. Accessible seven-position types must therefore be rank-three support-three of multiplicities (3,3,1), with equal nonzero eta on the two repeated labels. If all three labels repeat, nonconstant eta would give a disjoint mixed pair and affine basis as above. These restrictions are specific to the rectangle; no full C10 proof or new solution count. The 16-set rigidity is exact finite arithmetic, not an external solver result. The analytic bridge and its corollaries await independent review.
