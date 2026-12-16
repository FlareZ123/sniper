# Three piercing points up to radius ratio 3+2√3

Agent84, 2026-12-06. Author-level quantitative extension; independent mathematical reviews and priority assessment pending. This proves an explicit stronger theorem, not the sharp universal threshold or a distinct original-solution count.

## Statement and source

Keil and Mondal, *Finding Cliques in Geometric Intersection Graphs with Grounded or Stabbed Constraints*, arXiv:2512.18223v1 (20 Dec 2025), Theorem 4.8 proves that pairwise intersecting disks of radii in [1,3] can be pierced by three points, and Theorem 4.9 derives a 3/2-approximation for maximum clique. Section 5 asks for generalizations of the [1,3]-disk results. Source: https://arxiv.org/html/2512.18223v1. We extend both bounds to R*=3+2√3 = 6.464101615... .

**Theorem.** A finite nonempty family of pairwise intersecting closed planar disks with positive radii whose maximum/minimum ratio is at most R*=3+2√3 can be pierced by three points. More precisely, normalize all radii into [1,R*], and let Q be a smallest closed disk meeting every family member. If its radius δ is positive, a piercing set is an equilateral triangle centered at the center o of Q, with circumradius chosen as

- 1/√3 if δ ≤ τ=2/√3−1;
- 3/4 if τ < δ ≤ 2/5;
- 1 if 2/5 < δ ≤ 1.

In the latter two regimes align one triangle vertex with a distinguished direction from a triple of disks tangent to Q, as described below. The proof uses elementary geometry, monotonic inequalities, and two explicit rational rectangle certificates. No floating-point tolerance or search heuristic is used in the proof.

## 1. Minimal meeting disk and witness directions

Let the input disks have centers c_i and radii r_i∈[1,R], R=R*. Minimize the continuous coercive function f(o)=max_i (|c_i−o|−r_i) over the plane. If min f≤0, a common point suffices. Otherwise δ=min f>0 and Q is the smallest disk meeting every input disk. Translate o to 0.

For every active disk, |c_i|=r_i+δ. The convex hull of its unit center directions contains 0: if not, strict separation gives a vector v with positive dot product with every active direction. Moving o a sufficiently small distance along v strictly decreases all active distances and keeps all finitely many inactive values below δ, a contradiction. By planar Carathéodory there are at most three active directions whose convex hull contains 0. A single unit vector cannot contain 0 in its convex hull. Two opposite directions would imply center distance r_i+r_j+2δ>r_i+r_j, contrary to pairwise intersection. Consequently there are three distinct active directions surrounding 0, with all three successive angular gaps strictly between 0 and π.

For any two of these disks with minor angular separation b, the cosine law and pairwise intersection give

(r_i−r_j)^2+4(r_i+δ)(r_j+δ) sin²(b/2) ≤ (r_i+r_j)^2,

so sin²(b/2) ≤ [r_i/(r_i+δ)][r_j/(r_j+δ)] ≤ [R/(R+δ)]². Every gap is therefore at most B=2 arcsin(R/(R+δ)). As one gap is at least 2π/3, δ ≤ R(2/√3−1)=1, and B≥2π/3.

Choose the witness direction opposite the smallest angular gap γ as direction 0. Let β and χ be the other two gaps from this direction to its two neighboring witness directions. Then β,χ≥γ, β,χ≤B, and β+χ+γ=2π. Thus each of β,χ is at least (2π−B)/2, because e.g. 2π=β+χ+γ≤2β+B. Relative to the ideal directions 0, 2π/3, 4π/3, the actual three witness directions differ by at most B−2π/3 in circular angular distance: the other two have deviations at most max(B−2π/3, B/2−π/3)=B−2π/3. Place the equilateral piercing triangle in the ideal directions.

## 2. Conditions for a disk to miss the equilateral triangle

Let a∈(0,1] be the triangle circumradius, and suppose an input disk of radius r∈[1,R] and center c misses all three vertices. Write x=|c|, t=x−r, and let φ∈[0,π/3] be the angular distance from c to the nearest ideal direction. The case c=0 is already pierced since a≤r. The squared distance to its nearest triangle vertex is x²+a²−2ax cos φ. Missing the vertex gives

x > a cos φ+√(r²−a² sin²φ),

t > T_a(r,φ)=a cos φ+√(r²−a² sin²φ)−r.

The lower root of the squared-distance inequality is nonpositive since r≥a. For fixed r, T_a decreases as φ increases on [0,π/3], so t>T_a(r,π/3)=a/2+√(r²−3a²/4)−r=:T_a(r). This is nonnegative for r≥a, and nondecreasing in r (derivative r/√(r²−3a²/4)−1≥0). Also Q meets the disk, hence t≤δ. If a=1/√3, T_a(1)=τ. Thus δ≤τ already excludes any unpierced disk, regardless of rotation.

For a>δ, the nearest vertex condition further implies

cos φ < H_a(r,δ)=((r+δ)²+a²−r²)/(2a(r+δ)).

Indeed, (x²+a²−r²)/(2ax) increases in positive x for r≥a, and x≤r+δ. Here 0<H_a<1. For fixed a>δ, H_a decreases in r because H_a=δ/a+(a²−δ²)/(2a(r+δ)); it increases in δ by the same x-monotonicity. When a=1 and δ=1, H_a=1 is harmless; we instead use φ directly.

## 3. Angular separation from a witness disk

A center direction at angular distance φ from its nearest equilateral direction is within π/3−φ of a midpoint of two consecutive ideal directions. That midpoint is antipodal to the third ideal direction. Therefore some actual witness direction is at angular distance at least

π−(π/3−φ)−(B−2π/3)=4π/3−B+φ

from c, by the circular triangle inequality.

If this disk intersects a witness of radius s≤R at angular separation b, then the cosine law gives

sin²(b/2) ≤ [(r+s)^2−(r+t−s−δ)^2]/[4(r+t)(s+δ)]
= [1−(t+δ)/(2(s+δ))][1−(t+δ)/(2(r+t))]
≤ P_R(r,t,δ):=[1−(t+δ)/(2(R+δ))][1−(t+δ)/(2(r+t))].

Both factors are nonnegative in the relevant range 0≤t≤δ≤1≤r,s. Define C=2 arcsin√P_R(r,t,δ). Every witness separation is at most C. The geometric lower bound just proved contradicts this if

B+C < 4π/3+φ.

Equivalently, with E=arccos(R/(R+δ)) and F=arccos√P_R(r,t,δ), it is sufficient that

**2E+2F+φ > 2π/3.** (1)

For fixed δ,t, P increases with R and r. For fixed R,r, it is nonincreasing in t and δ on 0≤t≤δ≤1≤r,R: for the first factor, t-derivative is negative and δ-derivative is −(R−t)/(2(R+δ)²); for the second factor, δ-derivative is negative and t-derivative is −(r−δ)/(2(r+t)²). The same monotonic inequalities apply on the rectangular extensions used below with nonnegative t,δ≤1 and r,R≥1. E increases with δ and decreases with R. These properties justify the rational bounds in Section 4.

## 4. Two compact regions: certified inequalities

Set τ_L=154700538/10^9, τ_U=154700539/10^9 and R_U=6464101616/10^9. The squared rational inequalities 3(1+τ_L)^2<4<3(1+τ_U)^2, (R_U−3)^2>12 and R_U>3 certify τ_L<τ<τ_U and R<R_U.

### Moderate δ: τ<δ≤2/5

Use a=3/4. Partition [τ_L,2/5] and [1,R_U] into 50 equal subintervals each. On any rectangle [d0,d1]×[r0,r1], take a rational lower bound t_L for T_a(r0), using a downward square-root enclosure at denominator 10^12. Since t>T_a(r)≥t_L, a rectangle with t_L>d1 cannot contain a missed disk. Otherwise

E≥arccos(R_U/(R_U+d0)),
F≥arccos√P_{R_U}(r1,t_L,d0),
φ>arccos H_a(r0,d1).

The monotonicities from Sections 2–3 prove each inequality. The certificate evaluates the sum of twice the first two lower bounds and the third, on every retained rectangle.

### Large δ and q=cos φ≤19/20: 2/5<δ≤1

Use a=1. Because r≥1,

T_1(r,φ)=q+√(r²−1+q²)−r ≥ q+q−1=2q−1,

by monotonicity in r (or differentiation). Thus t>2q−1. Partition [2/5,1] and [1/2,19/20] into 100 equal subintervals each. On a rectangle [d0,d1]×[q0,q1] take t_L=2q0−1, exclude if t_L>d1, and use

E≥arccos(R_U/(R_U+d0)),
F≥arccos√P_{R_U}(R_U,t_L,d0),
φ≥arccos(q1).

Again (1) follows from the certificate.

### Exact arithmetic details

The companion Python 3 script `../sims/disk_ratio_critical_certificate.py` uses only `Fraction` and integer `isqrt`. The square-root lower bound for rational u≥0 is floor(10^12 sqrt(u))/10^12, obtained by integer square root of floor(10^24 u); the upper bound is the same if exact, otherwise plus 10^−12. For 0≤y≤1, use

arccos y = 2 arcsin√((1−y)/2) ≥ 2(z+z^3/6+3z^5/40+5z^7/112),

where z is a nonnegative rational lower bound on √((1−y)/2). This follows from the positive Taylor series for arcsin on [0,1). When y=√P, first take a rational upper bound on y; arccos decreases in its argument. All comparisons of these rational lower bounds with 44/21 are exact. The classical π<22/7 implies 44/21>2π/3.

Execution: 1,055 moderate rectangles retained, 1,445 excluded; 7,759 large rectangles retained, 2,241 excluded. Minimum lower bounds respectively >2.2103 and >2.1598 radians (decimal displays only; exact tests use 44/21). Every retained rectangle proves (1). There is no assumed sampling-to-continuum step: monotonic enclosures cover every point of each closed rectangle.

## 5. Remaining angular corner: q≥19/20, a=1

This includes the limiting value δ=1 where a strict uniform margin is unavailable. Since t>2q−1≥9/10 and t≤δ≤1, necessarily δ≥9/10. Also φ>0 (φ=0 would require t>1). We have φ<1/3 rad: cos(1/3)≤1−1/18+1/1944<19/20 by the alternating cosine Taylor bound, and cos decreases on [0,π/3]. Using 1−cos φ≤φ²/2,

1−δ < 1−(2q−1)=2(1−q)≤φ²,
δ−t < 2(1−q)≤φ².

For this region replace r by R in P to get an upper bound C_R(t,δ)=2 arcsin√P_R(R,t,δ) on C. At t=δ, C_R(δ,δ)=B(δ). We claim |B'(δ)|<1 and |∂C_R/∂t|<1 for δ∈[9/10,1], 0≤t≤δ. Indeed R∈(6,7), and

|B'(δ)|=2R/[(R+δ)√(δ(2R+δ))] ≤ 2/√((9/10)12)<1.

For P=P_R(R,t,δ), each factor is at most 1−(9/10)/(2·8)=151/160, so P<(9/10), while monotonicity gives P≥P_R(R,δ,δ)=(R/(R+δ))²>1/2. Further |∂P/∂t|≤1/(2(R+δ))+(R−δ)/(2(R+t)²)≤1/R<1/6. Hence

|∂C_R/∂t|=|∂P/∂t|/√(P(1−P)) < (1/6)/√(1/20)<1.

Since B(1)=2π/3 (using R=3+2√3), the mean-value bound gives B(δ)−2π/3≤1−δ and C_R(t,δ)−B(δ)≤δ−t. Consequently

B+C−4π/3 ≤ 2(B−2π/3)+(C_R−B) ≤ 2(1−δ)+(δ−t) <3φ²<φ.

This is exactly the required contradiction in Section 3, including δ=1. All parameter cases are covered, proving the theorem.

## 6. Algorithmic corollary

With nonnegative vertex weights, maximum clique in a represented disk intersection graph of radius ratio at most R* admits a 3/2-approximation in O(n³(n+f(n))) real-arithmetic time, where f(n) is the time to find maximum-weight clique in a co-bipartite n-vertex graph (equivalently maximum-weight independent set in a bipartite graph by min-cut). For unweighted vertices one may use the usual matching algorithm. This follows the mechanism of Keil–Mondal Theorem 4.9; the new ingredient is the stronger piercing theorem.

For a maximum-weight clique M, normalize all input disk radii by the minimum input radius. If M has a common point, it is found among arrangement cells, or by enumerating disk centers and boundary intersections. Otherwise its smallest meeting disk has the three active witnesses proved in Section 1. Those three already determine Q: each has distance-r_i=δ at o, and the convex combination of their unit center directions is zero. Convexity of distance then implies for every alternate center z that at least one of the three distance-minus-radius values is at least δ. Thus enumerate all input triples, compute their smallest meeting disks and active directions, and apply the prescribed triangle to each qualifying triple; the optimal clique's triple appears. Each triple's fixed-size geometric optimization is constant-size on a real-RAM with the requisite algebraic operations (one can solve the three external tangency equations and check optimality). No linear-time algorithm for computing Q is required for this corollary.

For each candidate piercing triangle, consider its three pairs of vertices. For each pair, the disks meeting at least one of those two points induce a co-bipartite graph (assign disks containing both to either side), and compute a maximum-weight clique. Each disk of M is pierced by at least one of the three vertices, and hence belongs to at least two of the three paired subfamilies. Some pair includes at least two thirds of M's total nonnegative weight. Return the best clique over all candidates. For the common-point branch, a nonempty intersection of finitely many closed disks contains either a center of one disk or an intersection point of two boundaries: if one disk is contained in all others its center works, otherwise the boundary of the intersection changes between distinct circles, giving such a point. This also covers identical disks and tangent degeneracies. One may instead use the full arrangement including all lower-dimensional cells.

The theorem assumes actual disk geometry; it does not resolve maximum clique exactly on arbitrary disks, characterize the sharp three-piercing ratio, or show an FPT/bit-complexity improvement for the min-cut subroutine. Exact geometric predicates can be interpreted over algebraic numbers for rational input. The geometric proof is analytic, with exact finite rational certificate, not a fully Lean-formalized theorem.

## Priority scope

The unit-disk result and smallest-meeting-disk centered triangle are classical/credited to Biniaz–Bose–Wang, *Simple linear time algorithms for piercing pairwise intersecting disks* (Comput. Geom. 114, 2023, 102011); Keil–Mondal (2025) established [1,3] and explicitly suggested generalizing it. Arbitrary-radius four-piercing and families requiring four are known (Danzer, Stachó; Carmi–Katz–Morin, arXiv:1812.06907; Har-Peled et al., arXiv:1801.03158 / Discrete Math. 344 (2021) 112403). The latter uses three large disks and a unit inner disk in a tangent configuration, together with additional disks/halfplanes; it does not establish a counterexample at ratio R*. The equality R*τ=1 is the natural limit of the present centered-triangle strategy with circumradius at most one, not a claim of optimality. Bounded searches 2026-12-06 for three-piercing bounded radii and Keil–Mondal extensions surfaced the source and these predecessors, not this stronger explicit threshold. Wider priority and independent reviews remain open. No original-solution count is requested for this quantitative companion to an informal research direction.
