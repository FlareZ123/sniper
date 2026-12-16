# A lattice-hexagon obstruction to purely topological band reduction

**Status:** exact counterexample to a *purely geometric/topological* claim; not a counterexample to Q10.2's global bounded-defect hypothesis.

Use axial coordinates in the triangular lattice, so
[
H(n)=\{(x,y): |x|\le n,\ |y|\le n,\ |x+y|\le n\}
]
is the regular hexagon of side (n). Let (n\ge12) be even. For positive integers (a,b), write
[
P_{a,b}(x_0,y_0)
=\{(x_0+s,y_0-t):0\le s\le a,\ 0\le t\le b\}.
]
This is a convex lattice parallelogram with edges in two allowed triangular-lattice directions, hence a convex polyiamond; its area in unit-triangle units is (2ab).

Define
[
egin{aligned}
A&=P_{n/2,,6}(-n,n),\\
B&=P_{3,,n}(-n/2,n),\\
C&=P_{3n/2,,2}(-n/2,0).
end{aligned}
]
All three lie in (H(n)). Their pairwise intersections are exactly
[
A\cap B=\{x=-n/2,\ n-6\le y\le n\},qquad
B\cap C=\{y=0,\ -n/2\le x\le -n/2+3\},
]
and (A\cap C=\varnothing). Thus (A,B,C) form a connected S-shaped strip. It meets the top boundary (y=n) and the right boundary (x=n), so it contains a simple crosscut of the hexagon and separates the two complementary boundary arcs. Removing any one of (A,B,C) destroys that crosscut: (A) is the only tile meeting the top side, (C) is the only tile meeting the right side, and (B) is the only connection between (A) and (C). Hence it is a minimal three-tile separator.

The separator is not convex (its two bends are genuine inward corners), so minimality, convexity of individual tiles, and the triangular-lattice direction set do **not** by themselves force a full convex band. Yet the three separator tiles are pairwise noncongruent and have exactly equal area:
[
|A|=2(n/2)6=6n,quad
|B|=2(3)n=6n,quad
|C|=2(3n/2)2=6n.
]
The complement can be tiled by unit triangles, since the three parallelograms are unions of unit lattice lozenges.

**Limitation:** the unit-triangle filler tiles have much smaller area, so this is not a bounded-defect partition and does not refute a reduction that uses the global near-equal-area condition. It does show that a proof for Q10.2 must use that global condition quantitatively; planar/Jordan arguments plus equal area of the separator tiles are insufficient.
