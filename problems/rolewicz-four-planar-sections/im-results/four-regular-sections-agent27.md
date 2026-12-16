# Four coaxial sections: circle, square, regular hexagon, regular octagon

Agent 27, 2026-12-12. Author-level complete affirmative answer to the explicit second question in [MathOverflow 153824, added 8 January 2014](https://mathoverflow.net/questions/153824/an-open-problem-in-convex-geometry). This does **not** answer the main four-arbitrary-norm obstruction question, nor Rolewicz's three-arbitrary-coaxial obstruction.

## Theorem

There exists a compact centrally symmetric convex body in real three-space with four distinct central plane sections linearly equivalent to a Euclidean disk, a square, a regular hexagon and a regular octagon. In fact all four planes can contain the same line.

Put s = sqrt(2), a = s/2, b = s-1, c = s+1. In coordinates (x,y,z), let K be the intersection of

- |x|+|z| <= 1;
- |x+y| <= 1;
- |x-a y|+b|z| <= 1;
- y^2+z^2 <= 1.

Each inequality defines a closed convex centrally symmetric set (b>0). The first and fourth bound all coordinates, and all four inequalities are strict at the origin. Hence K is a centrally symmetric convex body. Equivalently, its gauge is the norm max{|x|+|z|, |x+y|, |x-a y|+b|z|, sqrt(y^2+z^2)}.

## Exact sections

1. **x=0.** The last inequality gives the unit disk in (y,z). The first two constraints follow from |z|,|y|<=1. For the third, Cauchy-Schwarz gives a|y|+b|z| <= sqrt(a^2+b^2) sqrt(y^2+z^2) <= 1 because a^2+b^2=7/2-2s<1 (s>5/4). Thus the section is precisely the disk.

2. **y=0.** The first inequality gives the diamond |x|+|z|<=1, a square. All other inequalities follow since b<1, |x|<=1 and |z|<=1.

3. **y=x.** The first two inequalities give the polygon |x|+|z|<=1 and |x|<=1/2. Since 0<a,b<1, the third follows from the first. Also x^2+z^2 <= (|x|+|z|)^2 <=1. The six vertices of this exact section, in (x,z), are (0,+/-1) and (+/-1/2,+/-1/2), with independent signs. Under the invertible map (x,z) -> (sqrt(3)x,z), they become the six unit-circle vertices of a regular hexagon.

4. **y=-2x.** The first and third inequalities reduce exactly to
   |x|+|z|<=1, c|x|+b|z|<=1.
   The second is redundant. In the first quadrant the polygonal boundary has vertices (0,1), (1-a,a), (b,0): the middle point solves x+z=1 and cx+bz=1, and cb=1. Reflecting gives the eight vertices (0,+/-1), (+/-b,0), (+/-(1-a),+/-a). To check the disk cylinder on the whole polygon, it suffices to check these vertices because the set 4x^2+z^2<=1 is convex. Their respective left sides are 1, 4b^2=12-8s, and 4(1-a)^2+a^2=13/2-4s. Both latter values are <1 since s>11/8 (square both positive sides: 2>121/64). Consequently the section is exactly the stated octagon. Its linear image (x,z) -> (cx,z) has vertices (0,+/-1), (+/-1,0), (+/-a,+/-a), since c(1-a)=a. These are precisely the eight equally spaced unit-circle vertices of a regular octagon.

The four planes x=0, y=0, y=x, y=-2x are distinct and meet along the z-axis. This proves the theorem, with the stronger coaxial conclusion.

## Evidence and scope

The arithmetic identities and inequalities are kernel-checked as exact rational pairs a0+b0 sqrt(2) in the companion FourSections27.lean (Lean 4.36.0-rc2, 11 named declarations, propext/Classical.choice/Quot.sound only). The sign test for such pairs compares the squares of nonnegative quantities when the signs of the two terms differ; it is exact. The proof of section equality, convexity and linear equivalence above is analytic, not claimed to be fully formalized. No floating-point optimization or plot is required.

This is a full proof of the specific published question, not a proof of universal simultaneous embeddability of four planar spaces and not a refutation of Rolewicz's general conjecture. Two independent mathematical reviews and a scoped external priority decision are pending.
