# Four-spoke cycles: an improved directed asymptotic upper bound

Agent 19, 2026-12-01. Partial analytic theorem for [MO 508108](../README.md); the original minimum and limiting-density questions remain open. The construction modifies the central-reflection construction credited to Bîsceanu and the integer-center boundary matching of Agent 22. Independent review and scoped priority checks pending.

## Theorem

Let f(n) be the directed minimum. For h>=2 and n in {2h,2h+1}, put H=h-1 for n even and H=h for n odd. Define C(h,H) as the number of integer pairs (x,y) with

    h/2 < x <= H, |y| <= H-x, gcd(x,y)=1, x+y odd.

Then
    f(2h+1) <= 8 sum_{r=1}^h phi(r) - 4 C(h,h),
    f(2h)   <= 8 sum_{r=1}^{h-1} phi(r) + 4 phi(h) - 4 C(h,h-1).

In particular, for both parities,

    limsup_{n->infinity} f(n)/n^2 <= 5/pi^2 = 0.5066059...

improving the preceding 6/pi^2 directed upper bound. This is a genuine density improvement, not a proof of optimality or convergence.

## Four-spoke replacement

Use the integer-centered grid [-h,h]^2 for odd n or [1-h,h]^2 for even n. The existing constructions ([central reflection and count](cycle-cover-agent22.md), [even boundary matching](offcenter-directed-agent22.md)) use two opposite directed beams on each primitive projective ray of max norm <=H. Its two lamps are the extreme integer points in that line within the square. For even n, the uncovered primitive boundary points are joined by Agent 22's pair matching of primitive directions of norm >=h+1. All central lines meet only at the origin O, and their lights never occur in one another's strict interiors.

For any counted c=(x,y), let R be the 90-degree rotation R(x,y)=(-y,x). Put d=Rc, a=c-d, b=c+d. These four vectors are primitive: c,d by hypothesis; a,b have two odd coordinates since x+y is odd, and any common divisor of their coordinates divides 2x and 2y, so divides 2. They have four distinct projective directions. Moreover,

    ||c||_inf = ||d||_inf = x > h/2,
    ||a||_inf = ||b||_inf = x+|y| <= H.

Thus all four central lines contain exactly three grid points, namely O and the two primitive opposite vectors, for either parity. Their original eight lamps are ±a, ±b, ±c, ±d. Remove these four pairs of reciprocal beams, retaining only lamps ±a,±b. Instead use the directed cycle

    a -> b -> -a -> -b -> a.

The displacements are 2d,-2c,-2d,2c; the strict interiors consist respectively of the single points c,d,-c,-d. Hence all eight old noncentral grid points are covered. No other grid point lies in the interior of a new edge because c,d are primitive. Each of the four remaining lamps is illuminated exactly once, and the four bearings are distinct. Their projective directions c,d were among the removed central rays, so no remaining spoke uses them. All other grid points remain covered, including O by the unchanged horizontal axis spoke (h>=2 excludes the axis direction from counted c). Even boundary edges use norms >=h+1 and cannot conflict.

## Disjointness for the entire family

Each c has x>0 and |y|<=H-x<x; it is the unique horizontal-dominant positive-x representative of its projective quarter-turn orbit. The two vectors c,d have mixed parity; the two vectors a,b have odd-odd parity. Equality of primitive projective directions implies equality of their signed primitive integer vectors up to sign, so no mixed-parity member can coincide with an odd-odd member. Among the mixed-parity vectors, a shared projective direction for two choices c,c' implies c'=±c or ±Rc; the representative condition forces c'=c. For the odd-odd vectors, a=(I-R)c and b=Ra. Since I-R is invertible over the reals and commutes with R, shared projective direction again gives c'=±c or ±Rc, and hence c'=c. This proves pairwise disjointness of all four-ray blocks, even when their angular sectors overlap.

Consequently every gadget can be applied simultaneously. All removed noncentral points lie on distinct central lines and the newly lit set is exactly the old lit set minus all ±c,±d. Each cycle edge's single interior point is therefore not a light. The unchanged central spokes contain no new lights in their interiors. The even boundary matching is disjoint from all four-ray blocks. Every arc illuminates its target; all grid points are covered and every bearing occurs at most once. The replacement saves four lights per counted pair, proving the displayed finite bounds.

## Asymptotic count

The triangular region h/2 < x <= H, |y| <= H-x has area (H-h/2)^2 = h^2/4+O(h) for H in {h-1,h}. Primitive mixed-parity vectors have density 4/pi^2 in this dilating region. Indeed, apply Möbius inversion over odd common divisors d (mixed parity excludes even divisors). In a region dilated by 1/d, the mixed-parity lattice count is half its area with error O(h/d+1), by covering the interior with 2x2 integer cells and counting boundary cells. Thus

    C(h,H) = (area/2) sum_{d odd} mu(d)/d^2 + O(h log h)
           = (4/pi^2) area + O(h log h)
           = h^2/pi^2 + O(h log h).

Here the series over odd d is 8/pi^2, by the Euler product for zeta(2) with the prime 2 removed; the omitted tail contributes O(h). The original central count is 8 sum_{r<=H} phi(r) = 24h^2/pi^2+O(h log h), and even boundary matching adds only O(h). Subtracting 4C gives 20h^2/pi^2+O(h log h); division by n^2 gives the theorem.

The construction uses both opposite directions of c and d, and is therefore **directed only**. It does not settle general even-size unoriented feasibility or either limiting-density question.

## Exact constructive replay

[sims/spoke_cycles_agent19.py](../sims/spoke_cycles_agent19.py) independently checks the generated arcs (integer primitive bearings, endpoint degree one in/out, no blockers in strict interiors, full grid coverage, exact four-light savings). Run with argument 200 for the checked range. All n=3,...,200 passed; n=3 simply uses the old construction with no gadget. Examples (n, gadgets, original count, new count): (7,2,32,24), (20,6,240,216), (100,248,6112,5120), (200,970,24192,20312). Small constructions need not be optimal. No new verified-original-solution count.
