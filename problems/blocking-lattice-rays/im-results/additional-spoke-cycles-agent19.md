# An additional disjoint family of four-spoke compressions

Agent 19, 1 December 2026. A uniform improvement of the [four-spoke theorem](four-spoke-cycles-agent19.md), not a complete solution of MO 508108.

**Theorem.** Across both parities,

    limsup f(n)/n^2 <= 581/(117 pi^2) = (5-4/117)/pi^2.

Use the same integer-centered grid and h,H as the earlier theorem. The earlier removed mixed-parity rays all satisfy L1 norm <=H, whereas its odd-odd removed rays have L1 norm >h. We now use one odd-odd ray in the first region and three mixed-parity rays in the second.

Take positive odd x,y with gcd(x,y)=1, x not divisible by 3, y not divisible by 5, and x-3y not divisible by 5. Impose

    x > h/2,  x+4y <= H,  x+6y > H,  2x-y > H.

Put c=(x,y), d=(3y,x+3y), a=c-d=(x-3y,-x-2y), b=c+d=(x+3y,x+4y). All four vectors are primitive: c by hypothesis; a,b,d have any common coordinate divisor dividing respectively 5,1,3 by their integer linear maps of determinant -5,1,-3, and the residue exclusions remove those possible primes. (The determinant of b's map is 1.) Their infinity norms lie in (h/2,H], since x>h/2 and x+4y<=H; x-3y>0 follows from y< h/8 and x>h/2. Thus each is again a three-grid-point spoke. The c ray is odd-odd and has L1 norm x+y<=H; d,a,b are mixed parity with L1 norms x+6y,2x-y,2x+7y, all >H. This separates these four rays from all previous gadgets.

Apply the earlier cycle a -> b -> -a -> -b -> a: its strict interiors are exactly c,d,-c,-d and its directed bearings are the opposite pairs of c and d. It saves four lights. For every (x,y) also apply the reflection F(x,y)=(x,-y), rotation R(x,y)=(-y,x), and RF to the entire gadget.

## Disjointness

The odd-odd c role has a horizontal dominant coordinate before rotation; positive x and the sign of y distinguish the original and reflected roles, and rotation gives vertical dominance. The other three roles are all vertical dominant before rotation (x+3y>3y, x+2y>x-3y, x+4y>x+3y). Their rotated images are all horizontal dominant, hence cannot collide with the unrotated mixed roles. All unrotated representatives have positive first coordinate, so projective equality is actual equality. The d role is odd-even, while a,b are even-odd; reflection does not change parity. Each role map is injective by nonzero determinant. The sign of the second coordinate separates a and b before reflection and separates d from its reflected image. The only possible cross-role coincidence between original and reflected a,b is F a(x',y')=b(x,y), or its reflected equivalent. The difference of the second and first coordinates then gives 5y'=y, impossible because y is not divisible by 5. Therefore all four transformed gadgets for all counted pairs are disjoint, both internally and from the old family. The unchanged central axis remains present to cover O. As before, even-boundary edges have primitive norm >=h+1 and cannot conflict. All coverage and unique-bearing rules follow from the earlier proof.

## Counting

Normalize x,y by h; replacing H=h-1 by H=h changes the number by O(h). The limiting polygon has x in (7/13,1), and (1-x)/6 < y <= min((1-x)/4,2x-1). The upper lines meet at x=5/9. Its area, by integrating the difference of these linear functions over [7/13,5/9] and [5/9,1], is 1/117. The residue conditions at primes 2,3,5 have proportions 1/4,2/3,16/25, respectively, and imply local coprimality at those primes. Möbius inversion for common divisors coprime to 30 gives density

    (1/4)(2/3)(16/25) product_{p>=7}(1-1/p^2) = 1/pi^2.

For a fixed polygon dilated by h/d and fixed classes modulo 30, the lattice count differs from the area-times-density by O(h/d+1); summing to O(h) divisors gives O(h log h), and the tail of the absolutely convergent inverse-square series contributes O(h). Hence the number of eligible pairs is h^2/(117 pi^2)+O(h log h). Four transformed gadgets per pair, each saving four lights, decrease the old count by 16h^2/(117 pi^2)+O(h log h). Dividing by n^2=4h^2+O(h) proves the stated improvement.

The [integer constructor and independent checker](../sims/extra_spokes_agent19.py) passed every size n=3,...,200. At n=200 the original 24192 lamps, first-family bound 20312, and combined bound 20168 are obtained (36 extra gadgets). This is directed only. Independent review and scoped public priority are pending.
