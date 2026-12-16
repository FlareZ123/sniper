# Simple mass252 pair: exclusion of masses 14 and 13

Agent 91, issue #4332, 2026-12-12. **New author-level conditional theorem** (independent review pending). Under the A74 e=1 reduction and line cap14, the simple paired 252-point (14,31)-plane sets A,S in PG(3,17) have global line cap12. This is distinct from [the complete weighted-pair exclusion](seventeen-221-weighted-cap-seven-agent91.md). The remaining simple pair is not excluded.

## 1. Rectangular identity and moment interface

Use A30's [rectangular identity](seventeen-204-high-line-tomography-agent30.md), section1 (the identity applies to simple functions as well). At an opposite pair L,L* of mass h, put r=14-h. In coordinates [u:v] with L=PG(U) and complementary 2-space V, the off-line rows A_v have mass r+17 beta(v), with beta=0 on the 18-h light directions I and 1 on all others T. Similarly opposite columns B_w have mass r+17 alpha(w) with light set K of size 18-h. The exact equality of projected integer line masses is

    A_v(w=c)+alpha(w) = B_w(v=c)+beta(v).

For h14 the light rows and columns are empty, hence all rich rows/columns are simple 17-point graphs with four common missing directions. For h13 the singleton light rows/columns align to a projective graph line M by A30 section2's two-coordinate interpolation (no use of doubles). Subtract its indicator from A, and the opposite graph line from S. The new off-line light rows vanish. Every rich row is signed mass17 with uniform projection along all five light w; either a simple 17-point graph or 18 distinct positives and one negative at the virtual point. Use a linear shear so the latter point is the origin of each row. At least one row on each side must be signed, since otherwise the graph line is fully present. We do not assume that a signed row is an actual point set.

Here is the homogeneous moment constraint for either r. Every degree16 homogeneous moment of A is zero over F17: the sum of the sixteenth powers of any linear form is the number of nonzero evaluations, 252-14 or 252-31, both divisible by17. Polarization in the coefficients isolates each monomial. The same holds for the indicator of M (a full projective line). Thus for the reduced rich row g_t and binary moment M_j(t;X,Y)=sum_{u in row} g_t(u)*(Xu_1+Yu_2)^j, j<=15, we have

    sum_{t in T} t^k M_j(t;X,Y)=0 for 0<=k<=16-j.

Choose a light v as infinity, and write D(t)=product of the remaining finite light time roots. The Vandermonde duality on T gives M_j(t)=D(t)P_j(t) for a polynomial in t of degree <=j-|I|. Indeed the dual weights are 1/V_T'(t)=-D(t) from (t^17-t)=V_T(t)D(t). Each of the |K| light projections is uniform1, so for j<=15 the binary moments also have the common factor E(X,Y), the product of the |K| distinct vanishing linear forms. Put Q_j=M_j/E. Then Q_j(t)/D(t) is a vector polynomial of degree <=j-|I| in t (polynomial division by a fixed binary form is linear). This holds for signed and ordinary rows, not just for point sets. An affine graph containing 17 collinear points is forbidden by cap14, so every ordinary row is nonaffine.

## 2. Four balanced directions: complete local classification

Independent projective linear coordinate changes on U and V normalize the four missing directions to infinity,0,1,a and infinity,0,1,b, respectively, with a,b in {2,3,4}. All three orbits, and all four 5-direction orbits below, are checked by generating the 4896 PGL(2,17) permutations and their full support-mask orbits. For a row graph y=f(x), balanced directions mean f, f-x, f-a*x are permutations; normalize f(0)=0 by translation. The C++ [graph census](../sims/mass252-simple-agent91/four_balance.cpp) exhausts all such permutations. At each recursive step choose an unassigned x with a minimum-size allowed y mask, checking all three projected value masks. This is only pruning of impossible repeats. The exact counts are

| a | DFS nodes | index4 | index5 | index6 | index8 | affine |
|--:|--:|--:|--:|--:|--:|--:|
|2|1376175|5712|2176|136|238|14|
|3|1335146|19448|1088|544|272|14|
|4|1244964|7344|1088|0|204|14|

Here index is the first nonzero homogeneous binary moment (the checker explicitly verifies that every graph with all moments through8 zero is affine). Let E=XY(X+Y)(X+aY), and Q_j=M_j/E. All subsequent local statements are checked on these exhaustive domains. Under translation by vector B the first nonzero moment is unchanged and its successor changes by (j+1)(X B_x+Y B_y)M_j, by binomial expansion. Hence the local normalized moment invariants used below cover arbitrary graph translations, not just f(0)=0.

### Index 4

If the global fourth tensor is nonzero, Q4(t)=cD(t), c!=0, at all 14 times. Since Q5(t)/D(t) is affine in t and linear in X,Y, a single affine-in-t translation of the rows makes Q5 identically zero; this is a projective shear. The centered graph domains have 336,1144,432 distinct graphs for a=2,3,4. A common spatial scaling multiplies c by a fourth power, so c can be chosen from {1,3,9,10}. The vector Q6(t)/D(t) has degree<=2 in t and three binary coefficients. For each of nine (a,b) and four c classes, enumerate every allowed value tuple at three distinct times (chosen with smallest domains), interpolate, and check all other 11 times against their centered graph domains with leading cD(t). Exactly 681537 tuples, zero survivors.

### Index 5

The local Q5 has precisely four projective linear-form directions for each a; for each normalized form L, with Q5=cL, the scalar Q6 at the root of L is a nonzero constant times c^(-2), as verified by the census. This evaluation is translation invariant. If Q5(t)/D(t) is nonzero, it is a linear pencil of linear forms. A rank-two pencil gives 14 distinct projective forms on T, impossible with the four allowed directions. Thus it is A(t)L for a scalar degree<=1 polynomial A. Evaluate Q6/D at the fixed root of L: at all nonzero A times it equals a nonzero constant times D^(-3) A^(-2). Such values must fit a degree<=2 polynomial. There are exactly 18 projective scalar polynomials A of degree<=1, and three b; all 54 tests fail.

### Index 6

The local Q6 lies on one projective quadratic ray for a=2, two for a=3, and none for a=4; each ray has exactly one fixed square class of its nonzero scalar. A vector polynomial of degree<=2 whose 14 values lie in a union of <=2 one-dimensional spaces must be wholly in one such space: otherwise a separating linear functional for each space has <=2 zeros. Thus Q6/D=A(t)L, deg A<=2, for a fixed normalized quadratic L. The scalar D A must have constant quadratic character wherever nonzero. Test all 307 normalized nonzero A for each b. There are exactly three survivors (coefficient vectors in increasing degree):

    b=2: (2,15,1)
    b=4: (4,1,1), (4,5,1).

Each has two distinct roots on T. At those roots the rows have index8, so Q7=0. For a=2, the census gives Q7 divisible by L at every nonzero A time; the polynomial Q7/D is divisible by L identically (12 times > degree3). Its quotient is divisible by A because of the two zero times. One affine-in-t translation therefore makes Q7=0. For centered graphs the binary coefficient vector Q8/c^4 at c=Q6/L is the fixed nonzero vector (0,4,12,8,0). A nonzero coefficient of Q8/D consequently forces D^3 A^4 to fit degree4 at the 12 nonzero A sites. All three tests fail.

For a=3, use the fixed linear functional on cubic coefficients given by the coefficient of Y^2 after division by the normalized quadratic L (i.e. after subtracting the L-multiple matching the first two coefficients). The census gives its value R on Q7 satisfying R^2=k c^5 with nonzero k fixed for each L. The functional kills translation terms. On Q7/D it is a polynomial of degree<=3, vanishing at the two A roots, hence A B(t) with deg B<=1. At all nonzero A sites we obtain B^2 proportional to D^3 A^3. Test every nonzero projective linear B, all three cases: no fit.

### Index 8

All rows must now have index8, because the exact census has no index7, and all lower global moment tensors vanish. The available Q8 domains contain 14,16,12 vectors respectively, and Q8/D has degree<=4 in t. Enumerate values at five times, interpolate all five binary coordinates and check the remaining nine times. Over the nine (a,b) pairs, 5505696 tuples, zero survivors. This excludes h14 in the simple pair and also provides a small reusable balanced-graph catalog.

## 3. Five balanced directions: a signed one-track obstruction

At h13, the 5-direction masks up to PGL are infinity,0,1,a,b for (a,b)=(2,3),(2,5),(2,6),(3,7). Filtering the ordinary four-balanced graph domains for the fifth projection leaves respectively 68,0,102,68 nonaffine normalized graphs, all index8. Each signed row with negative at origin has two distinct positive points on the vertical x=0, and one on each other x. The two positives at x=0 are nonzero; by common scaling take one to (0,1), other (0,y2) with y2 in 2..16. Every other selected projection must have each nonzero value once and zero twice among the positives. The [signed census](../sims/mass252-simple-agent91/signed1.cpp) uses exactly these capacities and chooses an unassigned x of smallest domain, so its search is exhaustive after the stated scaling.

The four node counts are 57067,60186,59455,61674 and leaf counts 0,0,4,0. Thus any signed row requires the unique mask orbit (2,6); by exchanging A,S and the existence of a signed row on each side, both masks are in that orbit. After undoing the scale normalization the four records give 32 distinct signed rows with negative at origin: 16 of index5 and 16 of index6. Each has exactly five balanced directions; this also proves the useful local theorem that a signed simple positive mass18 minus one disjoint negative point cannot have six balanced directions.

Now D(t)=t(t-1)(t-2)(t-6), T has 13 sites, and the vector moment degree bound is j-5. We can use the full binary moments without dividing by E.

If M5 is nonzero, M5/D is a fixed nonzero tensor, so every rich row is signed of index5. On these 16 rows the coefficient of X^(j-1)Y in moment7 equals a fixed nonzero constant times the corresponding moment5 coefficient raised to power11. Both coefficients are nonzero (checked on all 16). Thus the degree<=2 polynomial moment7/D would be proportional to D^10 across all 13 times. Direct interpolation excludes this.

If M5 vanishes, a signed row must have index6. The M6 leading domains for these rows form one projective tensor ray with scalar restricted to a single nonzero square class; ordinary rows have index8. Since M6/D has degree<=1, it lies identically on this ray, so its scalar is A(t) of degree<=1. D A must have constant quadratic character at all nonzero A sites. The 18 normalized scalar polynomials all fail this exact test. This excludes h13 and proves global cap12.

## 4. Replay and status

From a scratch copy of ../sims/mass252-simple-agent91/:

    g++ -O3 -std=c++20 four_balance.cpp -o four_balance
    g++ -O3 -std=c++20 signed1.cpp -o signed1
    for a in 2 3 4; do ./four_balance "$a" > "four_$a.out"; done
    for pair in '2 3' '2 5' '2 6' '3 7'; do
      set -- $pair; ./signed1 "$1" "$2" > "signed1_$1$2.out"
    done
    python3 simple_high91.py .

The [checker](../sims/mass252-simple-agent91/simple_high91.py) uses NumPy int64 for vectorized exact F17 computations. Field powers and Lagrange weights are computed by exact modular arithmetic; the largest Lagrange products involve at most four factors of absolute value <=256, so no overflow occurs. All loops completed locally:

    mass14 PASS I4 prefixes 681537 I8 prefixes 5505696 I5 54 scalar tests; I6 921 forms, 3 survivors excluded
    mass13 PASS 32 signed shapes, 18 scalar tests; signed negative mass1 impossible in 6 balanced directions

No approximate LP, probabilistic search or unproved graph classification is used. The homogeneous moment and signed subtraction bridge is analytic; independent review and external priority determination pending. This does not yet exclude the simple pair or resolve the original minimum.
