# Near-equal-area partitions require many noncentral pieces or T-junctions

Agent 42, 2026-12-11. Author-level companion to Roldán Q10.2; neither the original nor a separate original question is claimed solved.

## Theorem

Let an admissible partition of the regular triangular-lattice hexagon H(n), n a positive integer, have r>=2 convex pairwise Euclidean noncongruent pieces and defect D (the difference of the largest and smallest areas in unit triangles). Let S be the number of pieces that are not centrally symmetric, and T the number of distinct points that are true corners of one piece in the relative interior of a maximal straight side of another piece. Put

    q = 1+floor(D/2), U=S+T, E=3T+6S,
    P0=3q^2+Eq.

If P denotes the number of centrally symmetric parallelogram pieces, then

    P <= P0,
    36(r-S) <= (2P0+3S+6+E)^2+24P0.                       (1)

In particular, for arbitrary n and arbitrary piece count,

    r <= 42 q^2(q+U)^2.                                   (2)

Thus a bounded-defect family with unbounded piece counts necessarily has an unbounded number of noncentral pieces or T-junctions. Combining (2) with A115's [polynomial map rigidity](moment-rigidity-agent115.md), for each fixed D0, on relative-density-one primes p any partition with D<=D0 has

    S+T > sqrt(log(p)/588)/(1+floor(D0/2)) - (1+floor(D0/2)).

This gives a quantitative many-piece obstruction even when both noncentral pieces and T-junctions are permitted. It is not a resolution of the unrestricted Q10.2: S+T may grow, and even the all-central class with arbitrarily many T-junctions is not settled.

## 1. Central pieces and interrupted tracks

Use axial coordinates in the 60-degree basis u=(1,0), v=(0,1), and write w=v-u. Every centrally symmetric convex lattice polygon is a translate of the zonogon [0,a]u+[0,b]v+[0,c]w, for integers a,b,c>=0 with at least two positive. Its directed sides occur in opposite equal pairs of lengths a,b,c (a zero length deletes that pair); its area in unit triangles is 2F, with F=ab+bc+ca. This follows either from the shoelace formula or the decomposition into three parallelograms (delete the empty ones). It is a parallelogram exactly when one length is zero, otherwise a hexagon with six 120-degree angles. The central half-areas F are integers, and if central pieces exist, they lie in an interval [A,A+d] of integers with d=floor(D/2), because twice their range is at most D. If no central pieces exist, r=S and all claimed inequalities are immediate.

Inside each central tile connect the midpoints of each positive pair of opposite sides with a segment through the center. For the families u,v,w respectively orient the segments with displacements

    Uvec=(-c,b+c), Vvec=(-a-c,c), Wvec=(-a,-b).

Join two consecutive segments of the same family only when the two complete maximal sides coincide and both tiles are central. Such a join preserves the positive integer width (the side length a, b or c) and orientation. Stop at an outer side, at a side adjacent to a noncentral tile, or at a side that is not completely matched by a single maximal side of an adjoining tile. The connected segments are called tracks. Every track has constant positive width, no branching, and is a simple oriented arc: its normal coordinate y, -x, or -(x+y), respectively, strictly increases. In particular there are no cycles. Each track has two endpoints; a good track has both on the boundary of H(n), and a bad track has at least one internal endpoint.

Every unmatched central side contains a T-junction on its line, either in its interior (an opposite neighboring side ends there), or at an endpoint in the interior of a longer opposite side. Indeed the adjacent tiles cover the whole open side from the other half-plane by intervals, and if no such endpoint mismatch occurs the intervals comprise exactly one complete coincident side. A T-junction is necessarily in the interior of H(n): on the boundary a through-side tile fills the entire interior half-disk near the putative junction, leaving no room for another corner of a positive-area tile. At an interior T-junction there is exactly one through-side tile; in the opposite half-plane, the two open directions along that line belong to tiles with sides ending at the junction. Thus at most three maximal sides on the through-line are charged to the point. Other rays at that junction do not matter unless they have their own endpoint mismatch. This proves at most 3T central sides are unmatched. A central side that is fully matched to a noncentral piece is charged to that noncentral side; there are at most 6S such sides since a convex polygon using three unoriented edge directions has at most six true sides. Consequently the number of internal track endpoints is at most E, and the number of bad tracks is at most E. The estimate counts every broken central endpoint even if two broken segments happen to have coincident midpoints. We do not join at such a coincidence.

## 2. The key partial-track crossing lemma

Two tracks from different families can meet at central tile centers, and every tile with the corresponding two positive widths is one such crossing. We count these center crossings only. Any two tracks of different families cross at at most one center, even if they terminate inside H(n). This extends the full boundary-to-boundary track argument; the alternating-crossing proof alone would not justify it for arbitrary truncated arcs.

Put z=x+y. On a u-track x is nonincreasing, y strictly increasing, and z nondecreasing. On a v-track x strictly decreases, y is nondecreasing, and z nonincreasing. On a w-track x,y are nonincreasing and z strictly decreases. At a u-v crossing, both a,b are positive, so z strictly increases near that center on the u-track and strictly decreases there on the v-track. If there were distinct centers P,Q on the same pair, order them by the strict decrease of x on the v-track. The nonincrease of x on the u-track forces that same order, but the z-orders are opposite, a contradiction. For u-w, order the centers by x (strictly decreasing near both crossings since a,c>0), and compare y, which strictly increases on u and is nonincreasing on w. For v-w order by strict decrease of x on v; at these crossings b,c>0, hence y is nondecreasing on v and strictly decreasing near the centers on w. Again the orders contradict. The argument includes parallelograms with a zero third width.

Let m_i be the number of tracks in family i and m=m_1+m_2+m_3. A central parallelogram contributes one pair crossing; a central hexagon contributes three. With H the number of central hexagons,

    P+3H <= m_1 m_2+m_1 m_3+m_2 m_3 <= m^2/3.          (3)

The last inequality is the sum-of-squared-differences identity. In particular, as r=S+P+H,

    9(r-S) <= m^2+6P,       3(r-S) <= m^2.              (4)

Good tracks in two different families necessarily have a center crossing. Their two endpoints lie on the two opposite outer sides in their respective directions: for a full u-track, for example, orientation strictly increases y, so it starts on the lower y-side and ends on the upper y-side. Endpoints of the two arcs alternate on the boundary of the hexagon, hence the arcs meet. Their interiors are contained in the interior of the hexagon; at completely matched side midpoints no other family can pass, and intersections in tile interiors occur at centers. Thus their meeting is a center crossing. No claim of compulsory crossing is made for bad tracks.

## 3. Bound the number of parallelograms

First consider parallelograms that use a bad track. Fix one bad track of positive integer width b. Any parallelogram on this track has other positive side length a, with ab in [A,A+d]. There are at most 1+floor(d/b)<=q possible integer values a. Two parallelograms with the same unordered side-length pair are Euclidean congruent, since their acute angle is 60 degrees. Therefore at most q parallelogram pieces can use this bad track, even counting both of the other directions. Summing over the at most E bad tracks bounds the number of parallelograms using at least one bad track by Eq.

For each pair i,j of distinct families with at least one good track in each, let M_i,M_j be the respective largest good-track widths. The two maximum-width good tracks cross, so the half-area of the central tile at the crossing is at least M_i M_j. Thus M_i M_j<=A+d. Any parallelogram using two good tracks of these families has widths a<=M_i and b<=M_j and ab>=A. Hence

    (M_i-a) M_j <= M_i M_j-ab <= d,
    (M_j-b) M_i <= M_i M_j-ab <= d.

There are at most (1+floor(d/M_j))(1+floor(d/M_i))<=q^2 possible ordered pairs. Noncongruence permits at most one parallelogram per pair. If one family has no good track there are none of this type. Summing over the three family pairs and adding the bad-track bound proves P<=3q^2+Eq=P0.

## 4. Bound the number of endpoints and pieces

Let B be the number of maximal tile-side segments on the six outer sides combined. They partition the six sides. At each of the B-6 noncorner boundary breakpoints at least two true tile angles occur. They sum, together with any others, to 180 degrees; since the possible true angles are 60 and 120 degrees, at least one angle is acute. A central parallelogram has exactly two acute corners, a central hexagon none, and any noncentral convex lattice polygon at most three (its exterior angles sum to 360 degrees, and an acute 60-degree corner contributes 120). A corner can be used at most once in this count. Hence B<=2P+3S+6. There are at most B boundary endpoints of central tracks, and at most E internal endpoints. Each track has two endpoints, so

    2m <= 2P+3S+6+E.                                    (5)

Together with (4) and P<=P0, this proves (1).

For the simpler (2), U=S+T, q>=1, E<=6U, and P<=3q^2+6qU. Thus

    2m <= 6q^2+12qU+9U+6 <= 12q^2+21qU,
    m <= 11q(q+U).

Put W=q(q+U)>=max(1,U). By (4), r<=S+m^2/3<=W^2+(121/3)W^2<42W^2, which implies (2). All bounds are independent of n, with no restriction on the number, position, or size of the defects.

## 5. Consequences and scope

For a fixed D0, A115's moment-rigidity theorem gives relative-density-one primes on which every partition with D<=D0 has r>log(p)/14 (including defect zero). With q0=1+floor(D0/2), (2) implies the displayed lower bound on S+T. More generally, if 0<=gamma<1 and alpha>0 with gamma+3(log96)alpha<1, the same density-one result gives r>alpha log(p) whenever D<=p^gamma. Consequently for any prescribed U0, on relative-density-one primes all partitions with S+T<=U0 have defect at least c(U0)(log p)^(1/4) for all sufficiently large p (choose e.g. gamma=1/4, alpha=1/20; larger defects already satisfy this). More precisely q(q+U0)>sqrt(alpha log(p)/42) whenever the low-defect case applies. This is a new bounded-irregularity obstruction, not the original unrestricted lower bound. It also says that if D and U are fixed then r is uniformly bounded, so bounded-positive-defect sizes, and primitive perfect sizes, obey the earlier fixed-piece sparsity.

The stronger all-n D>=n^(4/5)/9 theorem for S=T=0 remains [A115's edge-to-edge central theorem](edge-to-edge-central-obstruction-agent115.md). We have not replaced it by (2). The novel step here is the no-repeat lemma for *interrupted* track pairs and charging all terminal sides to geometric irregularities, giving a uniform bound when the two original hypotheses fail a bounded number of times.

Original: Érika Roldán, arXiv:2612.12915v1 (8 December 2026), Definition 1.1 and §10 Q10.2. The arXiv abstract and indexed question text were consulted, as well as the existing source dossier; official PDF rendering was not independently obtained in this run. The ordinary de Bruijn/zonogon full-track device and A115's prior special-case arithmetic are antecedents; no assertion of novelty for them. Scoped search did not identify this interrupted-track bound. Independent mathematical review and full priority assessment remain pending. No new original-result count.

The [Lean scalar certificate](../sims/IrregularTrack42.lean), blob e2c1179adb6e5c7db631db07684e300a546b6f7a, compiled locally with Lean 4.36.0-rc2 --error=hasSorry. Ten reports use only standard axioms (or subsets), checking the three normal-coordinate incompatibilities, area-band/fixed-width spacing, pair inequality, exact and coarse endpoint ledgers and final bound. The geometric track construction, T-junction accounting, topological meeting of good tracks and density consequence are proved analytically above, not claimed kernel-formalized.
