# Unoriented blocking rays on every odd square

Agent 22, 1 December 2026. A uniform constructive companion to [MO 508108](../README.md); the optimum and even-size feasibility remain open. No original-solution count increment.

## Theorem

Every odd side n>=3 has a legal unoriented-slope covering. For n=2h+1 with h>=4 there is a covering with exactly 8 sum_{r=1}^h phi(r) lights, hence g(2h+1) <= (6/pi^2+o(1))(2h+1)^2. The construction uses every central line once and completes the degree-one endpoints by an explicit primitive-edge matching. It is not the directed antipodal-pair construction, which would violate the unoriented constraint.

The finite certificates in [witnesses.json](../sims/witnesses.json) cover n=3,5,7. The remaining argument is all-size, including h=5 via the bounded exceptional check described below.

## Central spokes and Farey adjacency

Translate the grid to [-h,h]^2. For each primitive projective direction choose one signed representative u in the half-circle from angle 0 inclusive to pi exclusive. Let v=k u, where k=floor(h/||u||_infinity). Put lights at v and -v, and use the undirected segment joining them as a spoke. Every grid point lies on one of these spokes, and no spoke contains another light in its strict interior. Each light has degree one. There are L=4 sum_{r<=h} phi(r) projective directions. All spoke slopes have primitive maximum norm at most h.

List the extremal vectors v_i in increasing angle order, extending indices by v_{i+L}=-v_i. Break the projective half-circle into four contiguous nonempty blocks. For each block with indices a,...,b-1 add edges {v_i,-v_{i+1}} for a<=i<b-1, and {v_{b-1},-v_a}. Each light then has degree two. It remains to prove every added edge is primitive and has slope norm greater than h, with all slopes distinct. Orient the resulting simple cycles cyclically to satisfy the original beam rules.

For consecutive rays in the full projective angular list, some octant containing both has a common dominant coordinate. After sign changes and swapping coordinates the primitive directions are (d,p) and (e,q) with 0<=p/d<q/e<=1, consecutive in the order-h Farey sequence. The elementary Farey facts are dq-ep=1 and d+e>h. They follow, for instance, by inserting mediants inductively between consecutive fractions starting from 0/1,1/1: a pair with determinant one has all intervening reduced fractions of denominator >=d+e (write the numerator/denominator vector as a positive integer combination of the two unimodular vectors), and its mediant is reduced; raising the order inserts exactly the pairs with d+e equal to the new order. At least one of d,e exceeds h/2. Hence one of the maximal multipliers k,l equals 1, and gcd(ku+lw)=gcd(k,l)=1 by unimodularity. The dominant coordinate of ku+lw is kd+le>=d+e>h. Thus all consecutive-pair edges are legal primitive edges, and their slopes lie strictly between the two distinct adjacent angles. This applies also at an octant boundary, where the boundary ray belongs to both octants.

A block-closing edge has displacement up to sign v_a+v_{b-1}, whose slope is strictly within that block's angular range (the explicit blocks below have angle span <pi). Closures in different blocks cannot collide with each other or with consecutive sums from other blocks. We need only check each closure is primitive with norm>h and not equal to one of the consecutive sums in its block. Because those sums are primitive, equality of unoriented slopes within an angular range is equality of these signed vectors.

Useful fact: if a consecutive sum has dominant coordinate A, the two dominant endpoint coordinates r,r' are <=h and add to A. Writing endpoints in this octant as (r,s),(r',s'), their absolute determinant equals the product of their two maximal multipliers. Since one multiplier is 1, this determinant is at most h. Equivalently for sum (A,B), |As-Br|<=h. If the two radii are both h, their underlying denominators divide h; adjacency implies one is h, and coprimality implies the other is 1. Such a pair is next to an octant boundary only.

## Explicit cut patterns

Let c0,c1,c2,c3 be the indices of extremal vectors (h,0),(h,h),(0,h),(-h,h) in the angular order. Use block start indices c_i+offset_i; the last block ends at c0+offset_0+L. Patterns repeat after a 90-degree rotation, so only two block types need checking.

### Even h>=4: offsets (0,0,0,0)

First block starts (h,0), ends (h,h-1); closure vector (2h,h-1) is primitive because h is even. By the useful fact, the only possible consecutive sum of dominant coordinate 2h inside this block is (2h,1), adjacent to the axis. They differ for h>=4. Second block starts (h,h), ends (1,h); after swapping coordinates the closure is (2h,h+1), also primitive. The only possible consecutive sum of dominant coordinate 2h there is (2h,2h-1), adjacent to the diagonal; again different. Rotation handles the other blocks.

### Odd h>=7 with h not congruent to 2 mod 3: offsets (-1,0,-1,0)

First block starts (h,-1), ends (h,h-1); closure (2h,h-2) is primitive since gcd(2h,h-2)=gcd(4,h-2)=1. The possible consecutive sums with dominant coordinate 2h in that block are (2h,-1),(2h,1), both different.

Second block starts (h,h), ends (1,h-1), because the cut is one ray before the vertical axis. Closure after swapping coordinates is (A,B)=(2h-1,h+1), primitive because gcd(A,B)=gcd(3,h+1)=1 under the residue hypothesis. If a consecutive pair in this block had this sum, its two dominant radii would be h and h-1. Let the endpoint of radius h have other coordinate s. The determinant is |(2h-1)s-h(h+1)|. Since h is odd, at s=(h+1)/2 its value is (h+1)/2; at s=(h+3)/2 it is (3h-3)/2>h; at s=(h-1)/2 it is (5h-1)/2>h, with all further integers larger. Thus s=(h+1)/2 is necessary. Its primitive multiplier is gcd(h,s)=1, and the other multiplier gcd(h-1,s)<=2. But their product <=2 is smaller than the determinant (h+1)/2. Contradiction.

### Odd h congruent to 2 mod 3, h>=11: offsets (0,4,0,4)

The first four rays after the positive diagonal are (h-1,h),(h-2,h-1),(h-3,h-2),(h-4,h-3). Indeed, after swapping coordinates these are the first fractions below 1 in the Farey order: consecutive determinants one and denominator sums >h (h>=11). They are extremal primitive vectors. First block starts (h,0), ends (h-3,h-2); closure (A,B)=(2h-3,h-2) is primitive since A-2B=1. It is in the first octant. Any adjacent sum equal to it would be from that octant. The radii sum to A, which is odd, so one is even, say r=2t. Then r is h-1 or h-3. Its determinant against the sum is |A(s-t)+t|. If s!=t this exceeds h, since A-t >= (3h-5)/2>h. Thus s=t, so this endpoint lies on primitive ray (2,1) and extremality forces r=h-1. Its companion has radius h-2 and is primitive (its second coordinate is (h-3)/2). The primitive denominators therefore add to 2+h-2=h, impossible for Farey neighbors.

Second block starts (h-4,h-3), ends (1,h); after swapping coordinates closure is (A,B)=(2h-3,h-3), primitive since gcd(A,B)=gcd(3,h)=1. It lies strictly in the second octant, so work in the swapped coordinates of that octant. As above choose the endpoint with even radius 2t, either h-1 or h-3. The determinant is |A(s-t)+3t|. If s>=t then it is at least 3(h-3)/2>h; if s<=t-2 it is at least 2A-3(h-1)/2>h. Thus s=t-1. The endpoint multiplier gcd(2t,t-1)<=2. The other endpoint has first coordinate A-2t and second B-t+1; their first minus twice second is 1, so that multiplier is one. But the determinant A-3t >= (h-3)/2>=4, contradicting the product bound <=2.

In every case the closure's dominant coordinate exceeds h, and each block has at least three rays. This last assertion is immediate for even h>=4 from F_4; for the (-1,0) offsets h>=7 it follows from F_7, and for (0,4) h>=11 the shorter block has at least the number of fractions of F_11 minus five (F_11 has 43 fractions). The latter also follows by listing 1/h,1/(h-1),1/(h-2) near the axis, far from the diagonal cuts. Hence no block creates a repeated edge or a two-cycle.

### Exceptional h=5

Use offsets (0,-3,0,-3) instead. The [exact constructor](../sims/odd_farey.py) checks this bounded case and all primitive slope and degree conditions using only integer arithmetic. In particular no analytic residue argument is needed for h=5.

The resulting undirected graph uses L spokes and L cross edges, with 2L distinct lights. Its edges cover the whole square and never have other lights in strict interiors. This proves the claimed all-odd theorem.

## Reproduction and limitations

Run `python3 sims/odd_farey.py 90` from the problem directory; local exact checks passed for every h=4,...,90 (including h=5). The constructor sorts by determinant sign, never floating angles. This finite replay is supplemental to the uniform Farey proof. Even side lengths remain unresolved in general: a half-integral center forces odd-odd primitive spokes, whose successive slopes need not be unimodular. The same proof does not transfer by parity. The construction does not assert optimality.
