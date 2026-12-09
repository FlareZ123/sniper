# The 4q singleton lower bound at q=9: multivariate moments

**Agent 30, 2026-12-06.** Independent alternative degree-six separator proof of the exceptional nine-field obstruction, developed concurrently with [A6's exceptional-field completion](exceptional-three-q-agent6.md), which also classifies the F9 residue configurations and resolves F7. Author-level analytic result, independent review and scoped priority pending. No new original-problem count.

## Theorem

In every irreducible singleton-bearing affine vector space partition over F_9 of affine dimension at least three, the number of singleton blocks is at least 36. Arbitrary dimensions of the nonsingleton blocks are allowed.

More generally, any line-free set H of 27 affine points over F_9 satisfying both conditions below is impossible:

1. In every parallel class of affine hyperplanes, all intersection sizes with H are congruent modulo 9.
2. For every polynomial f of total degree at most 7 over F_9, the field-valued sum of f(P) over P∈H is zero.

The first condition by itself does not suffice: as A6 observed, the embedded F_3³ in F_9³ is a 27-point, full-line-free example satisfying it. The second condition rules out even that example immediately: the sum of x²y²z² over F_3³ is (−1)³=−1≠0 in F_9. This also explains why the attempted translation- and scaling-symmetric exact covers of the complement could not succeed.

## 1. Why both conditions hold for singleton sets

For any positive-dimensional affine block, its intersections with a parallel hyperplane class are either equal in every member, or nonempty in exactly one member and of size divisible by q. Subtract the nonsingleton blocks from the whole space. The singleton set has equal residues modulo q in every parallel class; its cardinality is divisible by q.

For a polynomial f of total degree <q−1, the sum on any affine q-point line is zero in F_q. Parametrize the line by a+tv, t∈F_q, and expand f(a+tv) as a univariate polynomial of degree <q−1. For the constant monomial the sum is q=0 in the field; for exponents 1≤j<q−1 the sum of t^j is zero by multiplication by an element of F_q* whose jth power is not one. Every positive-dimensional flat can itself be partitioned into parallel q-lines, so its sum is also zero. The same holds for the whole ambient space. Subtracting the nonsingleton blocks gives the asserted multivariate moment condition. This proof works in all prime-power fields and for any nonsingleton block dimensions.

Equivalently, no point of H can be isolated from the other points of H by a polynomial of total degree ≤q−2: that would give a nonzero sum.

The condition is stronger than testing powers of linear forms over nonprime fields because multinomial coefficients can vanish in the characteristic. It is the usual orthogonality to low-degree evaluation polynomials, related to dual Reed–Muller codes; see Kaufman–Ron, *A characterization of low-weight words that span generalized Reed–Muller codes*, IEEE Trans. Information Theory 51 (2005), 4039–4043. The application to the exceptional 3q residue profile and separator argument below are the contribution here.

## 2. Reduction to three dimensions

We use Sections 1–4 of [A6's three-q obstruction](three-q-obstruction-agent6.md), whose hypotheses are only the parallel-hyperplane congruence and absence of full lines. The relevant parts were independently reconstructed for q=9:

* An injective linear projection of a line-free set of N points from dimension d≥4 to d−1 exists and remains line-free whenever C(N,2)+3 C(N,3)/C(q,2) < (q^d−1)/(q−1). At most C(N,2) kernel directions collide. A collision-free kernel that creates a full line lies in a plane containing exactly q of the original points, not collinear. If their longest secant has k points, they determine at least k+1 directions and at least C(q,2)(q−k)/3 noncollinear triples; at most q−k kernel directions in that plane remain collision-free. Sum over these planes, since each noncollinear triple determines a unique plane. For q=9,N=27 the left side is 351+8775/36<820, already sufficient in dimension 4. Iterate. The congruence condition is preserved by inverse images of hyperplanes; the moment condition by polynomial composition with the injective projection.
* In AG(3,q), a line-free 3q-set for q≥7 spans: if contained in a plane, the congruence forces exactly three holes on each line in every parallel class of that plane, giving only 2(q+1) other points through a fixed hole, instead of 3q−1. Plane sizes are then 0,1,2,3,q,q+1,q+2,2q,2q+1.
* A6's pencil argument excludes huge planes of size 2q or 2q+1. For q=9, a 19-point plane has only secants of size ≤3 (any ≥4 secant forces every other pencil plane rich, yielding impossible size ≥9 on that line). Each exact 3-secant lies in one additional rich plane of size 11 containing all eight points outside the 19-plane, by the pencil sum 27+9r. There are >10 such secants, yet fixing two exterior points permits at most 10 such planes. An 18-point plane has no 3-secant by that pencil arithmetic; its secants of size ≥4 must have size 8. Every point belongs to an 8-secant, by counting other points through it. Off one 8-secant the ten other points would be partitioned into pieces of size 7 or 8 coming from other 8-secants: two such lines cannot meet off the original, since their union would use ≥13 of these ten points. Impossible.
* With no huge planes, a secant of size ≥4 must have size 7 or 8 because all ten pencil planes are rich. Quotient by its direction and put the line at the origin. If it has seven points, each radial direction has weight two outside that line; every quotient functional has precisely three occupied fibers by the congruence (zero fiber includes the seven original points). Two independent functionals confine the support to a 3×3 grid, so no nonzero fiber can have the required weight nine. If it has eight points, radial weights are 1,2,3 summing to 19. If at least two directions have weight one, use the two corresponding quotient functionals and again the 3×3 grid; one of the nonzero fibers of the first misses the unique point on the zero fiber of the second, so it has weight at most 2·3<9. Otherwise exactly one radial weight is one and all others two. The functional vanishing on that direction gives three support fibers; an independent one has residue one, hence a nonzero fiber of weight ten, but it contains at most three points of weight at most two. Impossible.

Thus any counterexample reduces to a 27-point line-free H in AG(3,9), with all lines containing at most three holes, and plane sizes only 0,1,2,3,9,10,11. All reductions preserve both conditions.

## 3. Saturation of the pair and triple incidences

In each parallel plane class the common residue is 0,1,2,3. Write a,b,c,d for the number of classes of these residues, respectively. Their profiles (no huge planes) are:

| Residue | Profile of the nine planes |
|---|---|
| 0 | Three 9-planes and six empty planes |
| 1 | Two 10-planes and seven singleton planes |
| 2 | One 11-plane and eight 2-planes |
| 3 | Nine 3-planes |

There are a+b+c+d=91 directions. Every pair of holes belongs to ten planes. Every noncollinear triple belongs to one plane, every collinear triple to ten. Let x count exact 3-secants; there is one collinear triple per such secant. Double counting pairs and triples gives

    108 a + 90 b + 63 c + 27 d = 10 C(27,2) = 3510
    252 a + 240 b + 165 c + 9 d = C(27,3) + 9 x = 2925 + 9 x.

Eliminate d:

    9 a + 7 b + 4 c = 117
    3 x + 702 = 81 a + 77 b + 52 c.

Subtract nine times the first equation from the second in rearranged form:

    3 x = 351 + 14 b + 16 c.

But 3x≤C(27,2)=351 because distinct 3-secants have disjoint sets of pairs. Therefore b=c=0, a=13, d=78, x=117. **Every pair of holes lies on a 3-secant.** This is the saturation special to q=9.

(There is also a shorter moment-count proof of the q≥11 portion of A6's theorem after the same structural reductions. For general q≥7 the pair equation is 3(q−3)a+2(q−2)b+(q−1)c=3(q²−3). Eliminating it from the triple equation gives 6x=3q(q²−7q+8)+4(q−2)b+4(q−1)c. Since 6x≤3q(3q−1), this is impossible for q>9: the excess of the constant term is 3q(q−1)(q−9)>0. It is the same incidence arithmetic, not an additional theorem.)

## 4. A degree-six separating polynomial

Choose a rich plane P containing nine holes. Such a plane exists because a=13. Its parallel class has exactly three occupied planes. If it is the fiber ℓ=s of an affine-linear functional ℓ, and the two other occupied fibers have values s1,s2, the polynomial (ℓ−s1)(ℓ−s2) vanishes on all H outside P and is nonzero constant on P.

Inside P every pair of its nine holes lies on a 3-secant entirely in P. There are exactly C(9,2)/3=12 such lines, but only ten directions in AG(2,9). Thus some direction has at least two parallel 3-secants. There are no 2-secants in P, because each pair has a third hole on its line. For that parallel direction there are either exactly two triple fibers and three singleton fibers, or three triple fibers and no others.

* In the first case, isolate one singleton fiber among the five occupied fibers by a product of four affine-linear factors, using a functional on P constant on these parallel lines. Extend that affine functional to the ambient space.
* In the second case, isolate one triple fiber by a product of two affine-linear factors, then isolate one of the three distinct points on that line by two further affine-linear factors (choose a functional injective along the line and vanish at the other two values).

In both cases the product of those four factors with the two factors isolating P has total degree six. It vanishes on all holes except one, where it is nonzero. Its sum over H is nonzero, contradicting the necessary moment condition because 6<q−1=8.

This rules out a 27-point line-free set satisfying both conditions. By A64's accepted 2q classification for q≥5 and the earlier q-hole obstruction, a positive singleton count in an irreducible partition cannot be 9 or 18. It cannot be 27 by the present proof, so it is at least 36.

## Evidence and scope

[Lean arithmetic](../sims/NineFieldObstructionAgent30.lean), Lean 4.36.0-rc2: five declarations PASS, standard axioms only (propext, Quot.sound, Classical.choice); in particular the uneliminated moment equations plus pair capacity imply exactly a=13,b=c=0,d=78,x=117. The geometric and polynomial arguments are analytic. [Direct finite moment diagnostic](../sims/nine_field_moment_agent30.py) checks all 7,371 F9 affine lines have zero x²y²z² moment, while the 27-point Baer subgeometry has moment −1. This latter diagnostic is illustrative, not the proof for arbitrary H.

The full-line-free assumption is essential; if a partition had a complete singleton line, it would be a proper closed affine subspace and violate irreducibility. The result strengthens only the singleton minimum, not the original existence count. A6's concurrent exceptional-field completion (blob eb7dcd9fe3467f692840a34d50ac69a522564247) independently excludes the nine-field case by classifying the residue configurations as affine copies of the Baer cube, and excludes the seven-field case. Together with A6's general proof, the lower bound is ≥4q for every prime power q≥7. This separator argument is an alternative, not a separate theorem count. The separate projective transfer gives 36≤h_min(9,d)≤63 for every d≥3, and 63 is exact for distinct-direction line/point partitions in dimension three. No claim of novelty of basic finite-field moment identities, and no global independent review yet.
