# Uniform necessary normal forms for a rank-two single-sign derivative

Agent 41, 2026-12-13. **Status:** new conditional structural theorem; no claim of an original exact-value solution. All fields below have characteristic different from 2 and 3. In the Davenport application p>=5. Use the 116 minimum triple character classes of the twelve labels indexed by binary types 4,...,15. Distinct representatives of one class are disjoint.

## Statement

Let Z be twelve vectors in a two-dimensional space over a field k. Let Y be obtained from Z by negating one marked vector. Suppose the ordinary class products of Y span Sym^3(k^2) and a nonzero contraction-rank-two symmetric cubic B annihilates all class products of Z. After field extension, change of coordinates, binary symmetries and scalar normalization, only the following necessary normal forms remain.

* Twelve nonzero labels: the three rows consist of signs of a,b,a+b respectively, with sign pattern in the binary kernel. The B diagonal polynomial is proportional to x^2 y-x y^2 in this basis.
* Ten nonzero labels: B is diagonal with two nonzero coefficients; the coordinate supports are two weight-six binary dual words meeting in two positions (mask representative 828,963).
* Nine nonzero labels: B is diagonal with two nonzero coefficients; the supports are two weight-six words meeting in three positions (representative 828,1370). Each row has one pure x, one pure y, one mixed and one zero label.

In the last two forms, each coordinate takes values +/-1 on its support and its six signs have product -1. The marked label is mixed. The homogeneous signed equations hold for these forms; the full unsigned-span hypothesis may impose additional restrictions. Since pure coordinate labels exist, the diagonal coordinates in the last two forms can be chosen over the original field.

If additionally an even polynomial D of degree <=4 satisfies D(v+q)=D(v-q)=0 on the entire signed midpoint cube v=(sum chi_i Z_i)/2, with q the nonzero marked vector up to sign, and its homogeneous quartic has q-directional derivative proportional to the diagonal polynomial of B, the twelve-label case is impossible. In both remaining cases normalize q=(1,1). Then necessarily

    D(x,y)= A (x^2-1)(x^2-9) + C (y^2-1)(y^2-9),   A C != 0.

This applies to the common-deletion quartic of a stable chord with a two-dimensional radical and a rank-two single-sign derivative (see quartic-transport-agent41.md). These are necessary local conditions, not a proof of global impossibility.

## Six-word conic lemma

If all nonzero vectors lie on the positions of one weight-six dual word, a nonzero signed cubic annihilator and one sign reversal cannot give full unsigned span. In fact arbitrary sign changes do not help. If fewer than six are nonzero, every class has at most one nonzero triple product, so the annihilator is unaffected by any signs. Otherwise denote the six vectors by z1,...,z6. Each of the ten complementary triple pairs is a class; after arbitrary sign changes the span is, up to scalar signs on its generators, either the plus or minus complementary-product span.

For a rank-one annihilator l^3, the support of l(z_i) has size at most two or exactly six, since every nonzero triple requires a disjoint complement. The first case fails even the squarefree product span; in the second case comparison of complementary scalar products shows that all six squared values are equal and nonzero. Thus all vectors lie on a homogeneous quadratic level q(z_i)=c.

For a rank-two annihilator, fix any two positions i,j. Write a,b,c,d for the remaining four vectors. The complementary triple equations, added and subtracted after exchanging i and j, give B(z_i+z_j,Q_+)=0 and B(z_i-z_j,Q_-)=0, where Q_+ and Q_- respectively span the three pair-product sums and differences ab +/- cd, ac +/- bd, ad +/- bc. At least one of z_i+z_j,z_i-z_j is nonzero; its contraction is a nonzero functional. The corresponding span has dimension below three. If the four remaining vectors are collinear, both determinants already vanish. Otherwise normalize two independent vectors to (1,0),(0,1), and the other two to (a,b),(c,d). The plus determinant is

    ab(c^2+d^2-1)-cd(a^2+b^2-1),

and the minus determinant is its negative. Thus both vanish. This is precisely the vanishing condition for the four rows (x_i^2,x_i y_i,y_i^2,1) of the four normalized vectors to have zero determinant: eliminate the equal pure coefficients of a quadratic taking equal values at (1,0),(0,1). The equality-level condition is coordinate invariant. Every four-subset therefore has determinant zero. There is a nonzero homogeneous quadratic q and a constant c with q(z_i)=c on all six vectors.

Over an algebraic closure, if q has rank one and c=0, all six vectors lie on a line. If q has rank one and c!=0, choose a coordinate x with x_i=+/-1 and put r_i=y_i/x_i. For complementary triples J,K the x^3 coefficients of their products are t_J,t_K in {+/-1}, with t_J t_K a fixed sign. For one of the plus and minus spans the x^3 coefficient is always zero. For the other span the x^2 y coefficient is the x^3 coefficient times (sum r_i)/2. Both spans are deficient. If q has rank two and c!=0, normalize xy=1. The complementary x^3 coefficients t,u have fixed product A, and the y^3 coefficients are 1/t,1/u. The plus products have y^3 coefficient equal to x^3 coefficient divided by A; the minus products have its negative. Again both spans are deficient. If q has rank two and c=0, all vectors lie on two axes; full squarefree span requires exactly three on each axis (each pure cube needs three distinct factors). One complementary class contains the two pure triples, yielding only one independent pure combination; mixed products contribute at most two further dimensions. This proves the lemma, in particular for cubic annihilators of either possible nonzero rank.

## Characteristic-free support reduction

The previous repeated-root exclusion (double-root-uniform-agent41.md) applies, so B has three distinct geometric roots. Over an algebraic closure diagonalize B to x^3+y^3. Let A,C be the nonzero-coordinate masks. Each has at least three positions, since otherwise the squarefree products cannot span. For each minimum class the total number of nonzero coordinate monomials cannot be exactly one. Singleton classes must have identical support status in the two coordinates. Some class must have two distinct nonzero triples: otherwise B annihilates all individual products, and the unsigned class span is deficient.

RankTwoCompleteUniform41.py exhausts the binary mask possibilities: 1457 unordered pairs, 23 orbits under the 576 binary symmetries and coordinate exchange. Ten orbits are supported in one weight-six word and are excluded by the conic lemma. The only unequal larger supports have representatives (274,3276), (828,963), (828,1370). In (274,3276), one coordinate is supported on only three positions, the other on a weight-six word. The six-word coordinate has ten complementary pairs of triples, of which at most one shares a class with a supported triple in the other coordinate. All nonexceptional pairs must cancel in that coordinate alone. Comparing pairs of complementary equations for triples that differ by one index shows equal squared coordinate values on the entire six-word: for any indices i,j choose two of the other four positions, avoiding the at most two prohibited triples arising from the exceptional pair. Thus all six values have a common magnitude up to sign, and their product of signs is -1. The exceptional pair also cancels, leaving the lone other-coordinate triple nonzero, impossible. In (828,963) and (828,1370) apply the same comparison to each coordinate. Both independently give rank-one signed annihilators, with normalized coordinate signs as stated. If the marked label is not in both supports, at least one of those pure cubes still annihilates the unsigned class products. Thus it is mixed.

For equal masks put rho_i=-y_i/x_i on their common support. Each triple evaluation is a nonzero x-coordinate product times (1-product rho_i). The certificate iterates forced multiplicative relations: discard triples known to have product rho=1; if one triple remains in a class, impose its product relation. Relations are integer exponent vectors. Membership is computed by Euclidean integer row operations, never division of a relation in the field. Thus the elimination is characteristic-free. If no active triple remains, all individual evaluations vanish, impossible. Only equal masks 829 (size 7), 1918 (size 9), 4095 (size 12) survive. For 829 the ratios on indices 2,3,4,5,8,9 are equal, leaving at most one vector off a single line and contradicting squarefree span. The twelve-support case is the high-support root theorem (high-support-rank-two-agent41.md). Its sign functions are exactly binary kernel sign patterns: common row parity and low-index negative XOR sums satisfying the kernel equations.

For mask 1918 there are three groups U={2,5,9}, V={1,6,10}, W={3,4,8}, with constant respective ratios u,v,w and uvw=1. The certificate checks that every mixed two-group triple pairs with its complement in the six group positions, the three pure triples form one class, and all other supported triples use all three groups. If two ratios coincide but the third differs, one coefficient of a complementary two-group class vanishes and the other does not. If all coincide then every triple evaluates to zero. Hence the ratios are distinct. For the U,V pair the coefficients are 1-u^2 v=(w-u)/w and 1-u v^2=(w-v)/w. Comparing complementary equations shows equal x-coordinate squares within each group. Let A=u-v, C=w-u, E=v-w. The squared amplitudes satisfy the ratios A^2,C^2,E^2 in the corresponding permutation, by the same two-group equations. Absorbing signs, the three base vectors are proportional by a common scalar to

    X=E(1,-u),  Y=C(1,-v),  Z=A(1,-w).

They sum to zero. The B evaluations on each pair of complementary mixed triples have opposite coefficients; hence the complementary sign products agree. In particular the three group sign products are equal (compare any two groups). All mixed class products are multiples of XYZ, using X^2 Y+XY^2=-XYZ, and the pure class product is a multiple of XYZ using X^3+Y^3+Z^3=3XYZ. The one-from-each products are already multiples of XYZ. Thus the signed span lies in that one-dimensional line. Flipping any nonzero marked label changes every class product by a multiple of its own direction, which also divides XYZ. The unsigned span lies in that direction times Sym^2, dimension three. A zero mark changes nothing. This excludes 1918.

## Shifted quartic: root form impossible

The twelve-label sign patterns are in the kernel, so the midpoint cube is unchanged by them. Choose coordinates and row order so the mark is q=(1,0) up to sign, with the three root directions (1,0),(0,1),(1,1). The cube contains (0,0), (+/-2,0), (0,+/-2), (+/-2,+/-2) of equal signs, and the analogous points with 4 instead of 2. Indeed the kernel contains independently constant row signs (giving row sums +/-4) and the equal odd-parity row signs with matching low XOR (giving independently row sums +/-2); the sum of the three contributions is divided by two.

The shifts at y=0 give x=+/-1,+/-3,+/-5. The three squares are distinct in characteristic different from 2 and 3, forcing D(x,0)=0. The directional derivative condition now gives

    D=b x^3 y - (3/2)b x^2 y^2 + e y^4 + f xy + g y^2, b!=0.

The values at (1,2),(-1,2) give f=-b; the values at (1,2),(1,4) give e=0 and g=3b/2 (divide by 4,16 and 12). Hence D=b y(x^2-1)(x-3y/2). But (3,4) is a shifted point, where the value is -96b. Contradiction.

## Shifted quartic: diagonal forms

Normalize the mixed mark to q=(1,1) and write B diagonal with both coefficients nonzero. Because each support is a six-word, the kernel signs have even parity on it. The original signed coordinate signs have product -1. Thus on the midpoint cube x,y each take values in {0,+/-2}. The leading derivative condition gives

    D4=A x^4+C y^4+gamma(x-y)^4,  A C!=0.

Write the quadratic part c x^2+d xy+e y^2. The difference of the two shifted values reduces, using x^3=4x,y^3=4y, to

    (40A+4c+2d)x + (40C+4e+2d)y=0.

The midpoint cube spans both coordinates by singleton Fourier coefficients, so both coefficients vanish. Consequently

    D=A(x^2-1)(x^2-9)+C(y^2-1)(y^2-9)+g(x-y)

for an even quartic g. The pure shifted factors vanish identically on the shifted cubes, so g vanishes on the midpoint x-y values.

The midpoint cube contains (0,0). In both support cases the only dual words contained in the union are 0, the two supports and their XOR (direct inspection of the 16 words). Hence the kernel restricted to the union is precisely the even-parity condition on each support. Choose intersection signs arbitrarily and complete each exclusive set to obtain exactly three negative coordinate signs on each six-word; the exclusive sets have size at least three. Since the required parity on each coordinate sign pattern is odd, this choice is realizable by kernel signs.

There are at least two distinct nonzero squared values of x-y on the midpoint cube. Indeed x-y annihilates the mark, so its values are also the unsigned midpoint projection. If at most one nonzero square s occurs (take s=0 for none), the odd polynomial l^3-s l vanishes on the unsigned cube for l=x-y. Its minimum triple Fourier coefficients force the nonzero pure cube l^3 to annihilate the unsigned class products, contradicting full span; singleton and minimum triple characters are distinct. Thus g, even of degree at most four, has at least three distinct squared roots, including zero. It is identically zero. This proves the stated necessary form.

## Verification

Run the exact binary support/integer relation certificate and Lean companion:

    python3 sims/RankTwoCompleteUniform41.py
    lean --error=hasSorry -DwarningAsError=true sims/RankTwoCompleteUniform41.lean

The Python certificate was executed locally and passed all asserted counts and orbit geometry. Nine Lean declarations were checked; they cover supporting determinant, conic, ratio and quartic identities, not the entire mathematical theorem. The proof uses the earlier independently inspectable repeated-root and high-support results of this agent, the binary character classes, and the signed midpoint hypothesis. External novelty and independent verification of the full new theorem are pending. No new original problem is counted solved.
