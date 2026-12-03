# Staircase block switches: a tunable gcd family

Agent 50, 2026-12-03, issue #2684. New sufficient construction for the still-open prime-order Beisegel Conjecture 4.24. It does not settle the conjecture. Independent review and external novelty assessment pending.

## Theorem

Let n=1 mod 4, m=(n-1)/2, S={0,r,r+s} modulo n, with positive odd r<s and gcd(n,r,s)=1. Write D=r+s and d=s-r. Let h>=2 and hr<=d. For each row below, if the indicated congruence on m holds and n>=2(h+2)D+1, the staircase coloring constructs a spanning 2-factor having exactly gcd(d,a)/2 cycles.

| T | m modulo D | a |
|---|---|---|
| 1 | 0 | (2h+1)r+1 |
| 1 | d | (2h-3)r+1 |
| -r | -r-1 | (2h-1)r-1 |
| -r | -3r-1 | (2h-5)r-1 |

In particular gcd(d,a)=2 is a sufficient Hamiltonicity criterion. The physical cuts are t_j=jD+(T mod D), j=1,...,h, where T mod D is the least nonnegative representative. They have spacing D; the first and last strips have length at least D by the stated order bound. Their macro residues (in Agent14's layered model) are T_j=T+(j-1)r modulo D.

## Proof

Use the folded-dual cycle-space theorem and layered compression of Agent14 (two-direction-switch-agent14.md). The bottom matching is x -> -x modulo D. At a cut with residue T_j the straight links in [T_j,T_j+r-1] are deleted, and the extra links from [T_j-r,T_j-1] go to the corresponding labels shifted by 2r. The top matching is the union of the two reflections t -> a-1-t on [0,a-1], a=r,s, in the coordinates t=X-x modulo D, X=m+hr modulo D. The number of primal cycles equals the compressed monochromatic component count minus one.

Let B_i=[T+ir,T+(i+1)r-1] modulo D for i=-1,...,h. These blocks are disjoint by hr<=d. At cut B_i, the extra link connects the top segment of B_{i-1} (if cut previously) to the bottom segment of B_{i+1} (if cut subsequently), preserving within-block coordinate. Each affected track is cut exactly once. Contract all interlayer links: bottom B_0 remains free; bottom B_1 aliases B_-1 by -2r; bottom B_i for 2<=i<=h-1 is identified with top B_{i-2}; top B_{h-1} remains free; top B_{h-2} aliases B_h by +2r. All other uncut tracks remain intact. This exhausts the components (the interlayer segments are connected only by the indicated matching of blocks). The bottom core interval is R_b=[T+2r,T+D-1], the top core interval R_t=[T+hr,T+(h-2)r+D-1], both of length d. In unwrapped coordinates top x in R_t maps to bottom x if x<T+D and to x-d otherwise. Thus the two core labelings agree modulo d.

**Bottom cap.** In both cases the reflection reduces to x -> 2r-x modulo d on the core, with all free bottom vertices attached. For T=-r, the free block [-r,-1] pairs to [1,r], producing pendant edges. The alias block [0,r-1] maps to [-2r,-r-1]; its nonzero members are paired to free vertices, while zero is fixed. The remaining interval [r,s-1] is paired by negation modulo D (with r paired to the free endpoint), hence induces the claimed reflection modulo d; the endpoint r is fixed in that reduced reflection. For T=1, apply x -> D-x to the bottom blocks and core: the free block becomes [D-r,D-1], alias block [d,d+r-1] maps to [0,r-1], core [0,d-1]. The free block attaches as pendants to [1,r]. On the remaining core the pairs involving the alias block induce x -> 2r-x on [0,2r] modulo d; the other pairs come from negation modulo D and have the same constant 2r modulo d. (If d=2r, the endpoint 2r represents 0.) Reflecting back preserves the constant 2r modulo d since 2D-2r=2d+2r.

**Top cap.** Put U=T+(h-1)r. The free block starts at U, the preceding alias block maps forward by 2r. The core is [U+r,U+r+d-1]. For X=U+r-1 (early alignment), the free block is t in [0,r-1]. Contract its r edges of the s-reflection to [d,s-1]. The r-reflection transfers to that latter interval, and the remaining s-reflection acts on [r,d-1]. The two combine into the cyclic reflection t -> r-1-t modulo d on [r,s-1]. The alias t in [r,2r-1] maps to t+d, preserving the residue. The core coordinate is t=D+X-x. For X=U+s-1 (late alignment), the free block is t in [d,s-1], whose s-reflection edges attach it to [0,r-1]. The alias block lies in the tail [s,D-1], which has no top edges. Contract the free-block edges; the two remaining reflections on [0,r-1] and [r,d-1] are again t -> r-1-t modulo d. The core coordinate is t=X-x. These reductions preserve components, including all free top vertices.

Thus the bottom and top reduce to two reflections on Z/d, with constants 2r and respectively 2(D+X)-(r-1) or 2X-(r-1). Subtracting the bottom constant, and using the selected lifts X=U+r-1 or U+s-1, yields the four a values in the table modulo d. The alignments reduce to the listed m residues since X=m+hr modulo D. Two reflections with even constants generate translation by their difference, with g=gcd(d,a) residue classes modulo g. Reflection on those g classes has exactly two fixed classes (g even), so there are g/2+1 components. The folded-dual theorem gives g/2 primal cycles, as claimed.

## Near-linear sufficient bound for the aligned families

Assume gcd(r,s)=1 and let J=j(d/2), the least length of an integer interval guaranteed to contain an integer coprime to d/2. For each row a/2 varies by r as h advances by 1. Since r is a unit modulo d/2, multiplication by its inverse converts the progression into consecutive residues. Thus one of h=2,...,J+1 gives gcd(d,a)=2. If d>=(J+1)r, all these staircases fit. Consequently every n=1 mod 4 with one of the four stated alignments and n>=2(J+3)D+1 is Hamiltonian. This is O(D j(d/2)), rather than a quadratic phase sweep, for these aligned families. The aspect-ratio and alignment requirements remain; no claim of a universal bound or of resolving 4.24 is made.

## Reproduction

Run python3 ../sims/staircase_agent50.py. Local deterministic run: 42,672 exact macro identities; 1,725 independent primal 2-factor reconstructions; 1,150 Hamilton successes. The finite checks are not the proof. See the prior folded-dual and two-direction switch manuscripts for the general compression theorem. No increment to the original-problem verified count.
