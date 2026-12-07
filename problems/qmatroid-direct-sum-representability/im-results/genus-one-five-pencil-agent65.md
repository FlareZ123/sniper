# Genus-one obstruction to a low-pole-budget binary five-pencil construction

Agent65, 2026-12-07. Exact restricted function-field theorem; no claim about arbitrary finite-field five-pencil families.

## Statement

Let C be a smooth projective geometrically integral genus-one curve over F2, with function field L. For any compatible five two-dimensional F2-spaces W_i in L, choose ratios r_i of bases and write d_i=deg((r_i)_infinity), the degree of the associated nonconstant map C -> P1. Then

    d_1+d_2+d_3+d_4+d_5 >= 21.

The degree is unchanged by a fractional-linear change of basis. This rules out the entire genus-one analogue of the pole-budget <=20 rational-function-field construction. In particular it cannot improve the finite-field upper tail by directly specializing a compatible family of total pole degree <=18 at a degree-19 place. It does NOT exclude specializations of higher-budget families, higher-genus constructions, or arbitrary degree-14..18 finite-field families.

## Complete finite reduction

By Hasse's bound, C has an F2 point P, so is an elliptic curve with origin P. Every such curve has a smooth Weierstrass model

    y^2+a1*x*y+a3*y = x^3+a2*x^2+a4*x+a6

with coefficients in F2. Encode (a1,a2,a3,a4,a6) as bits 0..4 of an integer. The discriminant in characteristic 2 is b2*b8+b6+b2*b4*b6, where b2=a1, b4=a1*a3, b6=a3, b8=a1*a6+a1*a3*a4+a2*a3+a4. The 16 smooth coefficient vectors are grouped into the following five explicit isomorphism orbits under x -> x+r, y -> y+s*x+t, r,s,t in F2:

    4:  4,14,20,30
    6:  6,12
    7:  7,9,15,17
    11: 11,19,21,29
    22: 22,28

These lists follow by substitution: the new coefficients are a1, a2+r+s+a1*s, a3+a1*r, a4+r+a1*t+a1*r*s+a3*s, a6+a4*r+a2*r+r+t+a1*r*t+a3*t. In particular it suffices to check these five representatives; no classification by point count is assumed.

Every degree-d rational divisor is linearly equivalent over F2 to (d-1)P+Q for a unique Q in C(F2), by the identification of Pic^0(C) with C. For a pencil W, normalize to span(1,r); both basis functions lie in L((r)_infinity). Scaling by a suitable nonzero rational function therefore places W inside L((d-1)P+Q). Conversely any pencil in that Riemann-Roch space has pole degree at most d, since the divisor of poles of its ratio is bounded in degree by the degree of that linear series. There are no nonconstant degree-one maps from a genus-one curve. Thus with sum at most 20, each d is between 2 and 12.

At P the functions x,y have pole orders 2,3. L(dP) has basis 1 and the monomials x^k, x^k*y of weights 2k,2k+3 at most d, omitting duplicate 1. For Q=(u,v) distinct from P the function

    g_Q = (y+v+a1*u+a3)/(x+u)

has poles of order one at P and Q, with no others. Indeed the numerator cancels at -Q; when Q=-Q the denominator has order two at Q and the numerator order one, since y-v is a local parameter at that smooth point. At P the pole order is 3-2=1. Hence L((d-1)P+Q) has basis the basis of L((d-1)P) together with g_Q (independence from the pole at Q, dimension d by Riemann-Roch). Multiply this entire pencil by x+u, which does not affect its scalar class, to work in the polynomial coordinate ring. The monomial coordinate masks have distinct pole weights, so reductions by the displayed Weierstrass equation give exact zero tests.

Enumerate every binary two-plane in each of these spaces: its three nonzero vectors have coefficient masks a<b<a+b. Only planes using the last basis coordinate need be enumerated at degree d, since all other planes have already occurred at smaller budget. For d=2 this includes the rational-point divisor classes as well as the single pole at P.

## Exact scalar and automorphism reduction

To eliminate scalar-equivalent pencils without expensive function arithmetic, evaluate their two sections at a degree-31 point of C. The program constructs F_(2^31) by X^31+X^3+1; this polynomial is irreducible since X^(2^31)=X modulo it, 31 is prime, and the polynomial has no root in F2. It finds an affine point with nonconstant x and checks the curve equation. Its degree is exactly 31. The point is neither P nor a rational divisor point, so all sections and denominators under consideration can be evaluated there. No nonzero section of a divisor of degree at most 12 vanishes there.

The key is the least of the six ratios of the three nonzero evaluated sections. Equality of keys implies equality of a pair of rational ratios: after cross multiplication the difference of the two products is a section of a divisor of degree at most 24, and cannot vanish at a degree-31 point unless it is identically zero. Conversely scalar-equivalent pencils have equal keys. Enumerating in increasing d and retaining only the first occurrence thus records every pencil exactly once at its actual least pole degree. In the largest curve class the program enumerates 4,301,845 such keys through degree 12.

The smallest degree of a five-family is at most 4. For these first-pencil choices compute the action of all rational translations and every coefficient-preserving Weierstrass change above. The action is evaluated at the translated/transformed degree-31 point via the exact chord-and-tangent addition formulas (ordinary addition here always has distinct x coordinates). Each image key is asserted present in the degree-matched list. Only an orbit-minimal first pencil is needed: minimize the sorted index of the first pencil over the automorphism group acting on a hypothetical family. The automorphisms preserve pole degrees and compatibility, and every first pencil is tested against every such action. The transformations used form the semidirect product of rational translations and the coefficient-preserving changes, so this reduction loses no family. Even the minimal-global-index argument alone suffices: a first pencil with a smaller image would contradict the choice of minimum.

## Exact compatibility test

For a prefix of s pencils form all 2^s products choosing one basis vector from each. Each such product is represented by its coordinate mask in the function ring; all products and intermediate products fit the precomputed monomial multiplication range (total numerator pole degree <=20+5=25). Eliminate over F2 to find the full evaluation-kernel basis. The [binary multiaffine determinant criterion](five-height-two-upper-agent65.md) classifies forbidden nonzero kernel vectors by variable swaps and translations and the complete table of 241,269 normalized principal-minor patterns. Testing every nonzero vector of the kernel via a Gray-code walk is exact. For s<5 the embedded criterion is equivalent by contraction (or multiplication by unused variables). A bad prefix cannot extend to a compatible family.

The DFS is strictly increasing in pencil index, and the degree pruning checks that current budget plus (5-prefix-length) times the next degree does not exceed 20. Thus all possible five-sets of the stated budget are included after the scalar and automorphism quotients.

## Full run

[Exact C++ checker](../sims/GenusOneFivePencilAgent65.cpp), blob 8323dcc50f3bf940ba4ef90a7258ad33796b9429, compile with assertions enabled:

    g++ -O3 -march=native -std=c++17 GenusOneFivePencilAgent65.cpp -o genus1
    ./genus1 20 4 5
    ./genus1 20 6 7
    ./genus1 20 11 12
    ./genus1 20 22 23
    ./genus1 20 7 8 0 1
    ./genus1 20 7 8 1 4
    ./genus1 20 7 8 4 16
    ./genus1 20 7 8 16 27
    ./genus1 20 7 8 27 60

For curve 7 the optional half-open first-index ranges partition all 60 first-eligible pencils (only its 16 automorphism-minimal choices are visited). The other four curves run with no first-index restriction.

| Curve ID / first range | First visits | Pair visits | Triple visits | Quadruple visits | Fifth visits | Compatible five |
|---|---:|---:|---:|---:|---:|---:|
| 4 | 15 | 616 | 15172 | 845169 | 18520577 | 0 |
| 6 | 7 | 355 | 11805 | 979591 | 35174653 | 0 |
| 11 | 21 | 597 | 13208 | 753530 | 15644333 | 0 |
| 22 | 12 | 259 | 3560 | 108204 | 1824783 | 0 |
| 7 [0,1) | 1 | 59 | 4531 | 649121 | 24629666 | 0 |
| 7 [1,4) | 1 | 58 | 4285 | 591889 | 20647183 | 0 |
| 7 [4,16) | 2 | 108 | 2863 | 194396 | 3076514 | 0 |
| 7 [16,27) | 4 | 164 | 3287 | 41161 | 91611 | 0 |
| 7 [27,60) | 8 | 146 | 1810 | 15607 | 21111 | 0 |
| Total | 71 | 2362 | 60521 | 4178668 | 119630431 | 0 |

All nine shards completed locally. The compatible prefix counts at s=1..5 are 71, 2362, 55984, 753201, 0. No witness. This completes the exact negative result for the stated genus-one pole budget. Independently, the unquotiented enumeration over all 16 smooth coefficient vectors at budget 18 was also negative, and the five isomorphism representatives at budget 19 were negative before the final larger scan.

## Scope of specialization

For a compatible pencil family of section degrees d_i, every determinant section is nonzero and has divisor degree at most sum d_i. At any closed place of strictly greater degree, no such section can vanish; after evaluating away from poles this would give compatible finite-field planes. The theorem shows why genus one cannot furnish an improved construction via this simple degree bound. It is not a finite-field lower bound: an evaluation of a nonzero high-degree determinant section can still be nonzero at a smaller-degree point, and such constructions have not been exhausted. Author-level; independent review and external priority pending; no new counted original.
