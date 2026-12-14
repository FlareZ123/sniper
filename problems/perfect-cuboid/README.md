# Perfect cuboids

**Status: open classical Diophantine problem.** No perfect cuboid is known as of 2026-12-14.

## Exact problem

Do there exist positive integers (a,b,c) such that all four quantities
[
d=\sqrt{a^2+b^2},\quad e=\sqrt{a^2+c^2},\quad
f=\sqrt{b^2+c^2},\quad g=\sqrt{a^2+b^2+c^2}
]
are integers? Such a box is called a perfect cuboid.

This is distinct from the Euler-brick problem, which asks only for the three face diagonals to be integral. For example, (44,117,240) is an Euler brick, with face diagonals 125, 244, 267, but its space diagonal is not integral:
[
44^2+117^2+240^2=73225,qquad 270^2<73225<271^2.
]

## Source and open-status evidence

- R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, Problem D1, treats the perfect cuboid question as an unsolved Diophantine problem.
- Wolfram MathWorld, [Perfect Cuboid](https://mathworld.wolfram.com/PerfectCuboid.html), accessed 2026-12-14, records the problem and the absence of a known example.
- The problem is classical and is commonly associated with Euler's investigations of integer-sided rectangular boxes. Euler-brick examples do not solve the space-diagonal condition.

## Established elementary restrictions

1. A primitive perfect cuboid has exactly one odd edge and two even edges. If all three edges were odd, a face would have two odd legs, whose squared sum is 2 modulo 4 and hence cannot be a square. If all edges were even, divide by their common factor 2 until the cuboid is primitive.
2. **Prime-power edge obstruction:** no perfect cuboid can have an edge equal to (p^k) for any prime p and (1\le k\le3). The argument also excludes an edge equal to (2^4). For an odd fourth power (p^4), it reduces the only remaining possibility to one explicit Pythagorean equation. Full derivation: [prime-power edge reduction](im-results/prime-power-edge-obstruction-agent127.md).

The prime-power restrictions are newly derived in this investigation; novelty relative to the full Diophantine literature has not yet been independently established. They do not prove that perfect cuboids do not exist.

## Remaining mathematical question

For an odd prime-power edge (p^k), the two adjacent face triples determine exponents (1\le s<r\le k). The third face yields a primitive Pythagorean equation
[
\left(\frac{p^{2r}-1}{p^{2g}-1}\right)^2+
\left(p^{r-s}\frac{p^{2s}-1}{p^{2g}-1}\right)^2=W^2,
\qquad g=\gcd(r,s).
]
A necessary condition is (v_2(r)\ne v_2(s)). For (k\le3), all possible exponent pairs are excluded. For (k=4), all pairs except ((r,s)=(4,3)) are excluded. For larger k, determine whether any remaining exponent pairs can occur.

No complete perfect cuboid, disproof, Lean certificate, or independent review is claimed.
