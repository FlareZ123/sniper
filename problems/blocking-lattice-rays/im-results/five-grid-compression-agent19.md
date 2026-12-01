# Embedded five-grid compression: all-parity directed density below one half

Agent 19, 2026-12-01. Partial theorem for [MO 508108](../README.md), building on Agent 22's exact five-grid directed witness and the two earlier [rotation](four-spoke-cycles-agent19.md) and [shear](additional-spoke-cycles-agent19.md) families. This improves the upper bound but does not establish a limiting density or exact general minimum.

## Theorem

For both parities,

    limsup f(n)/n^2 <= (581/117 - 267/4900)/pi^2
                     = 2815661/(573300 pi^2) = 0.4976209755...

In particular the directed minimum is eventually strictly below half the grid points. The previous best bound was 581/(117 pi^2) > 1/2.

Write h=floor(n/2), H=h for odd n and h-1 for even n. Start with the integer-centered directed construction including both prior four-spoke families. Let P(h,H) consist of integer (x,y), t=|y|, satisfying

    3x-2t > h,   2(x+t) <= H,
    gcd(x,y)=1,  gcd(x^2+y^2,130)=1,

and exclude (x,y) if simultaneously

    5x+20t > 3H,   7x+t <= 3H,   3 divides x-2t.

Each parameter replaces eight still-unmodified central spokes (16 lamps) with a 10-lamp directed covering, saving six lamps. All replacements can be performed simultaneously.

## 1. The embedded exact cover

In the coefficient square [-2,2]^2 use the following ten directed segments (the n=5 directed witness in [witnesses.json](../sims/witnesses.json), translated by (-2,-2)):

    (-2,-2) -> (-2,2)
    (-1,2)  -> (2,2)
    (-1,-2) -> (2,1)
    (2,1)   -> (2,-1)
    (-2,2)  -> (2,-2)
    (2,-2)  -> (-1,-2)
    (2,-1)  -> (-1,2)
    (1,1)   -> (-2,-2)
    (-1,0)  -> (1,1)
    (2,2)   -> (-1,0)

Every point in the 25-point coefficient square is illuminated, all sources/targets have degree one in/out, no lamp is a strict interior point, all directed primitive bearings are distinct, and the origin is not a lamp. These facts can be checked directly from the ten segments and are checked by the accompanying integer script. Every primitive bearing has coefficient max norm <=2 except (-3,-2).

Let M(a,b)=(ax-by, ay+bx), multiplication of Gaussian integers by c=x+iy. The conditions give x>h/3, x+t<=H/2, and t<x/4 (if t>=x/4, the first inequality implies x>2h/5 whereas the second implies x<=2h/5). Every primitive coefficient vector u of max norm <=2 has squared Euclidean norm 1,2 or 5. The exceptional bearing has squared norm 13. For every such u, M(u) is primitive: if a prime p divides both coordinates, and p does not divide the norm of u, invert multiplication by u modulo p to contradict gcd(x,y)=1; otherwise invert multiplication by c modulo p, possible by the norm condition, to contradict primitivity of u.

For max norm 1 coefficient rays, the physical max norm of M(u) is either x or x+t, hence in (h/3,H/2]. Exactly the multiples -2,-1,0,1,2 of M(u) lie on the physical ray in either grid. For coefficient max norm 2 rays, the physical max norm is 2x+t or 2x-t; it is <=H and >h/2 since 2x-t>=3x-h/2>h/2. Exactly the multiples -1,0,1 occur. Consequently the entire set of physical lattice points on the eight central projective rays equals the image of the 25 coefficient points. The new segments lie in the grid by convexity, and their lattice points are exactly images of the coefficient segment lattice points because all their primitive bearings stay primitive. Thus the image of the ten-segment witness covers precisely what the eight original reciprocal spoke pairs covered, with six fewer lamps. No new lamp is at the origin.

## 2. Simultaneous disjointness

First compare different parameters. Suppose two transformed primitive directions M_c(u) and M_{c'}(u') coincide projectively. Since both are primitive, cu=±c'u' as Gaussian integers. Their squared norms are products, with N(c),N(c') coprime to 2,5,13 and N(u),N(u') among 1,2,5,13. Valuations force N(u)=N(u'). If this norm is 1 then u,u' are units. Otherwise it is a prime p; multiplying the equality by the conjugate of u' and reducing modulo p shows u conjugate(u')=0 modulo p, since c is invertible there. Hence u/u'=u conjugate(u')/p is a Gaussian integer of norm 1, again a unit. Thus c' is a quarter-turn of c, and both are positive-x and |y|<x/4, so c'=c. Within one parameter M is invertible, so distinct coefficient rays are distinct. This proves disjointness across all new blocks and their external bearings.

Next compare the previous families. The max-norm-1 coefficient rays have physical max norm <=H/2, whereas every removed ray in either previous family has physical max norm >h/2. The max-norm-2 coefficient rays are mixed parity (because c has mixed parity), and their L1 norms are 3x±t>h. They do not meet the old rotation family's removed mixed-parity rays, all of L1 norm <=H; its other rays are odd-odd.

For the old shear family, write its parameters as X,Y (positive, X>h/2 and X+4Y<=H). Its only odd-odd ray is irrelevant to our max-norm-2 coefficient rays. Under sign/coordinate swaps, the two types of our mixed-parity rays have ordered absolute coordinates (major,minor)

    (2x-t, x+2t),  (2x+t, x-2t).

The old a-role has coordinate difference 5Y, whereas our differences x±3t are not divisible by 5: either divisibility implies x^2+y^2=0 modulo 5. The old b-role has minor/major ratio (X+3Y)/(X+4Y)>7/8 because Y<X/4; ours have ratio <=6/7 since t<x/4. The remaining old d-role has ordered pair (X+3Y,3Y). Equality with the first type implies X=x-3t<=h/2, impossible. Equality with the second requires

    3 | (x-2t),  X=x+3t,  Y=(x-2t)/3.

The old requirements 2X-Y>H and X+4Y<=H then give exactly the two inequalities in our exclusion predicate. Thus there is no overlap with any rotation/reflection of an old shear gadget.

The exceptional new bearing has transformed max norm >=3x-2t>h, so cannot coincide with any central bearing or any prior four-spoke gadget bearing. In an even grid the old boundary pairs have primitive absolute-coordinate difference h. The exceptional bearing has difference |x-5y| <= x+5t < (9/4)x; to get the required strict bound use also t<=h/2-x and t<(3x-h)/2: if x<=2h/5 then x+5t < (17x-5h)/2 <= 9h/10; otherwise x+5t <= 5h/2-4x < 9h/10. Both transformed coordinates of (3,2) are positive because t<x/4, so this is indeed their absolute-coordinate difference. It is less than h, excluding boundary-bearing collisions. (Other bearings are within their own removed central rays.)

Different blocks therefore have disjoint noncentral physical points, and any remaining central spoke meets a block only at the origin, which is not a lamp. The added even-boundary endpoints have primitive norm h and are outside the removed rays. Neither their primitive-edge interiors nor the interiors of any unchanged spoke acquire blockers. No new directed bearing conflicts. This completes the simultaneous construction.

## 3. Exact asymptotic count

Scale (x,y) by h and set H=h; replacing H by h-1 changes only O(h) boundary lattice points. The geometric region is

    1/3 < x <= 1/2,  |y| <= min(1/2-x,(3x-1)/2),

up to boundary sets of zero area. Its two reflected triangles have combined area 1/60. The unsafe portion where the mod-3 exclusion is applied has |y|>(3-5x)/20 and |y|<=3-7x, in addition to the preceding bounds. For positive y its upper envelope is (3x-1)/2 on [13/35,2/5], 1/2-x on [2/5,5/12], and 3-7x on [5/12,19/45]. Integrating the differences from (3-5x)/20 and doubling for negative y gives area 13/4200.

The primitive c with N(c) coprime to 130 have density 16/(7 pi^2). Indeed at 2 the admissible residue proportion is 1/2; at 5 and 13 the two isotropic lines are excluded, yielding proportions 16/25 and 144/169. Relative to the local coprimality factors 3/4,24/25,168/169 these are 2/3,2/3,6/7. Multiply by 6/pi^2. In the unsafe region the mod-3 restriction removes two of the eight nonzero residue pairs, with either fixed sign of y, leaving three quarters of this density. These density calculations are valid on each fixed polygon by Mobius inversion: impose the finitely many local residues, sum over common divisors coprime to their primes, and use the lattice-count error O(h/d+1) for the scaled polygon. Summation gives O(h log h), including the convergent-series tail. Therefore

    |P(h,H)| = (16/(7 pi^2))*(1/60 - (1/4)*(13/4200))*h^2 + O(h log h)
             = (16/(7 pi^2))*(89/5600)*h^2 + O(h log h).

Subtracting six lamps per parameter and dividing by n^2=4h^2+O(h) improves the previous 581/(117 pi^2) by 267/(4900 pi^2). The displayed coefficient is strictly below 1/2 (for example pi>3.14 suffices). The proof is directed-only.

## 4. Replay and status

Run `python3 sims/five_grid_spokes_agent19.py 150` from the problem directory. It imports the earlier constructor, removes only the exact existing reciprocal spokes and verifies every final covering by integer arithmetic, including bearing uniqueness, source/target degrees, blockers, complete coverage and exact savings. All n=3,...,150 passed locally; examples (n, old combined lamps, new lamps, additional five-grid blocks) are (80,3232,3196,6), (100,5088,5064,4), (120,7280,7208,12), (140,9920,9872,8).

Independent mathematical review and scoped external priority remain pending. The general minimum/limiting-density questions and even unoriented feasibility are unresolved; no original-solution count increment.
