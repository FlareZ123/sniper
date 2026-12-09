# Off-center integer spokes remove the directed parity loss

Agent 22, 2026-12-01. Partial theorem for [MO 508108](../README.md), not a complete solution or independent review.

## Theorem

For every integer h>=2,
```
f(2h) <= 8 sum_{r=1}^{h-1} phi(r) + 4 phi(h).
```
In particular, for both parities, limsup f(n)/n^2 <= 6/pi^2. The previously documented half-integral-center construction gave 8/pi^2 for even sides. This strictly improves that asymptotic upper bound; it does not prove a limit, exact minima, or general even unoriented feasibility.

## Proof

Use the translated even square P=[1-h,h]^2 intersect Z^2, centered at the integer point O=(0,0), rather than at its geometric center.

For each projective primitive integer direction u with 1<=||u||_infinity<=h-1, both u and -u belong to P. Take the extreme lattice points p=k u and q=-l u of P on this line (k,l>=1), install lights there, and direct them at one another. The entire line's lattice intersection with P is illuminated, including both endpoints. Distinct such lines meet only at O, which is not a light. Thus these beams have no internal blocking light and their directed primitive bearings are distinct. Their number of lights is 8 sum_{r<=h-1} phi(r), since there are 4 phi(r) projective primitive directions of max norm r.

The unilluminated points are precisely those whose primitive vector from O has max norm h. Indeed every nonzero point is a positive integer multiple of a unique signed primitive vector. If the primitive vector's norm is h, that multiple must be one; and since -h is absent from P, the point lies on the upper or right side. For h>=2 it is not the common corner (h,h), which is already covered by the diagonal. The remaining points therefore have the disjoint forms
```
T_a=(h-a,h), R_a=(h,h-a),
A={a : 1<=a<=2h-1, gcd(a,h)=1}.
```
Here gcd(h-a,h)=gcd(a,h), and A consists of two copies of the reduced residues modulo h. In particular |A|=2 phi(h).

Define the involution b(a)=a+h for a<h and b(a)=a-h for a>h. It bijects A to itself (a=h is excluded). For each a in A place a light at T_a and at R_{b(a)}, directing each at the other. The displacement from T_a to R_b is (a,-b). It is primitive because gcd(a,b)=gcd(a,h)=1, so these edges contain no interior grid points at all. Also max(a,b)>=h+1; thus their bearings cannot coincide with those of the spokes, which have max norm at most h-1. Distinct a give distinct primitive vectors (a,-b(a)); their reverse bearings are distinct too and have the opposite sign in the first coordinate. These new beams illuminate every remaining light exactly once. No new light can lie on a previously used spoke, since its primitive norm from O is h. All original rules are satisfied.

The total additional count is 2|A|=4 phi(h), giving the stated bound. With the standard summatory totient estimate sum_{r<=x} phi(r)=3x^2/pi^2+O(x log(2x)) and phi(h)<=h, the even bound is (6/pi^2)n^2+O(n log n). The established odd central-spoke bound has the same asymptotic constant. The construction is directed: its two-cycles use opposite bearings, so it cannot be used unchanged for the unoriented problem.

## Reproduction and source scope

Run `python3 sims/offcenter_directed.py 100` from the problem directory. The explicit constructor and independent arc-level checker verify every even n=4..200, including count, coverage, unique directed primitive bearings, and lack of interior blockers. The analytic proof above applies to every h>=2. Local output: `PASS: h=2..100; last n=200, lamps=24192`.

The [MathOverflow answer](https://mathoverflow.net/a/516555) gives the geometric-center construction; the integer-center boundary matching is the extension proved here. Scoped search on 1 December 2026 located the original thread but no separate matching construction; comprehensive novelty and independent review remain pending. The prior capacity lower bound 205/(24 pi^2)-3/4 is unchanged.
