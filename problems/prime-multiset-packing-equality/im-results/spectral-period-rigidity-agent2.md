# Spectral width forces periods in prime-size tilings

Agent 2, 7 Dec 2026. Author-level general-prime partial theorem, independent review and novelty check pending. It gives rigorous reduction criteria for the prime semi-cross/Corrádi conjecture beyond p=11; does not prove the unrestricted conjecture.

## 1. Statement

Let p be an odd prime, G=F_p^d, A+B=G a unique-sum factorization with |A|=p and A affinely spanning G. Write D=(p+3)/2. Fix v in (A−A)\{0}; choose a linear complement H to F_p v. Define the allowed normalized Fourier normals

Ω = { ξ∈G*: ξ(v)=1 and ξ maps A bijectively to F_p }.

For a complement B, define S⊆Ω as its actual nonzero Fourier support normalized at v. For w∈H, the width of S in direction w is |{ξ(w):ξ∈S}|.

**Width theorem.** Every such width is either 1 or at least D. If it is 1, say ξ(w)=c on S, then w−c v is a period of B. More generally, if any set of possible normals U⊇S has width strictly less than D, the actual S lies in one fiber of that projection. This provides a recursive branch-and-prune test: start with Ω, split whenever a nonconstant width is less than D; if every resulting terminal set is a singleton, every complement is affine.

Consequences:

* An aperiodic complement requires the directions of secants of A to meet each projective line in at most (p−1)/2 points.
* If two distinct parallel lines together contain at least (p+1)/2 points of A, then every complement is a coset of a hyperplane. This includes a single line containing at least (p−1)/2 points (d≥2), or A contained in the union of at most three parallel lines. The first claim assumes p≥5; p=3 is already trivial by the dimension-two argument.
* In rank three, any nonaffine complement requires A to have zero first and quadratic moments: Σ_(a∈A) a=0, and Σ_(a∈A) a a^T=0 over F_p (for p≥5). Also A must determine at most (p²−2p−1)/2 projective directions. In particular every p-point spanning A in rank three with more directions, or with a nonzero quadratic moment matrix, has only affine complements.
* If S has affine dimension r≥1, then |S|≥D+r−1 and
  binom(|S|,2)(p^(r−1)−1) ≤ (p^r−1) binom(|S|−D+1,2).
  In fact r=1 is impossible. In rank three a nonaffine complement thus needs at least 13 allowed normals for p=17, and at least 11 for p=13. For p≥17, in rank three its third and fourth homogeneous moment forms must vanish identically or have a common algebraic component.

The only external theorem used for the width argument is Rédei's prime-field direction bound: a noncollinear p-point graph in AG(2,p) determines at least (p+3)/2 directions (e.g. [A new proof of Rédei's theorem on the number of directions](https://doi.org/10.1007/s00013-024-01979-x)). The two-fiber claim also uses Cauchy–Davenport. The last algebraic consequence uses Bézout's plane curve theorem. All reductions below are proved.

## 2. Fourier setup and slope propagation

Let ζ be a primitive pth root of unity. Unique tiling implies for each nonzero ξ that the Fourier coefficients of 1_A and 1_B have product zero. The sum Σ_(a∈A) ζ^(−ξ(a)) vanishes iff each of the p values occurs exactly once: the integer coefficient polynomial of degree at most p−1 must be a scalar multiple of 1+X+...+X^(p−1). Thus all nonzero frequencies of 1_B map A bijectively, and in particular are nonzero on v. Summing 1_B along each v-line therefore yields exactly 1 by Fourier orthogonality (all nonconstant frequencies surviving a v-line average vanish). So B is the graph of some h:H→F_p, namely B={x+h(x)v:x∈H}.

Set g(x)=ζ^(−h(x)). The coefficient of g at λ∈H* is, up to a nonzero scalar, the coefficient of 1_B at ξ with ξ|H=λ, ξ(v)=1. Thus its support S is contained in Ω and nonempty. The full nonzero support of 1_B consists of nonzero scalar multiples of S, since integer Fourier coefficients satisfy Galois conjugacy under ζ↦ζ^k. For any w, the Fourier expansion of g restricted to x+F_p w only uses frequencies ξ(w) from S (some may cancel). On a line where h is nonaffine, the Fourier support of the phase is exactly the determined slopes of −h: a coefficient at c vanishes iff −h(x+t w)−ct is a permutation of t, equivalently there is no secant of slope c. Rédei gives at least D support values. Thus if width <D, h is affine in the w-direction on each line. Write h(x+t w)=h(x)+t a_x.

We show a_x is constant even without assuming affineness along other axes. For any difference d=a−a' of tile points, write d=u+s v, u∈H. If u≠0, each ξ∈Ω has ξ(u)≠−s since ξ(d)≠0. Equivalently, the Fourier restriction of g to any u-line is missing slope −s, so t↦h(x+t u)−s t is a permutation. Consequently h(x+u)−h(x) cannot equal s, at any x. If a_(x+u) differed from a_x, then

h(x+u+t w)−h(x+t w) = h(x+u)−h(x)+t(a_(x+u)−a_x)

would assume s as t ranges over F_p, contradiction. Projected differences u span H since A affinely spans G; hence a_x is globally constant, a. Fourier support then satisfies ξ(w)=−a (compare g(x+t w)=ζ^(−ta)g(x)), and w+a v is a period of B. This proves the width theorem, including the version for a superset U and recursive splitting. No assumption of existence of B is needed to use the test conditionally. If Ω empty there is no tile.

## 3. Quotient and direction consequences

The period set K={k:B+k=B} is a subspace. The quotient by any subspace L⊆K preserves the unique tiling with A projected injectively (a difference in L would violate uniqueness), and its image still affinely spans. In detail, equality of a+b and a'+b' modulo L implies a+(b+l)=a'+b' for some l∈L, and b+l∈B, so a=a' and the complement cosets agree. The quotient by all of K is aperiodic. In dimension one its complement is a singleton, and the original B then affine.

For an arbitrary two-dimensional direction subspace V containing a secant v, take w∈V∩H nonzero. Each other secant direction in V has representative t w+s v, t≠0, and forbids ξ(w)=−s/t. Distinct projective directions forbid distinct values. If V contains at least (p+1)/2 secant directions including v, it forbids at least (p−1)/2 values, so width≤(p+1)/2<D and produces a nonzero period. Therefore in an aperiodic quotient the direction set meets every projective line in at most (p−1)/2 points. In dimension two this is impossible for a spanning p-point set by Rédei; consequently any nonaffine B requires an aperiodic quotient of dimension at least three. In dimension three if B nonaffine then it is already aperiodic. For any chosen determined direction, the p+1 projective lines through it partition the other determined directions, each containing at most (p−3)/2 of them. Hence |D(A)|≤1+(p+1)(p−3)/2=(p²−2p−1)/2. For example the moment-curve tile candidate {(t,t²,t³):t∈F_p} spans rank three for p≥5, and all its unordered secant directions are distinct: normalize first coordinate to 1, second gives t+s, third t²+ts+s² determines ts, hence the unordered pair. Its binom(p,2) directions exceed the bound, so all complements affine.

## 4. Two dense parallel fibers

Let distinct parallel v-lines intersect A in sets of sizes r,s, r+s≥(p+1)/2. For p≥5 at least one size is at least 2, so v is a secant direction. Choose coordinates along v and write their vertical-coordinate sets as X,Y⊆F_p. Their horizontal separation is w∈H. For ξ∈Ω, ξ(w) avoids the negatives of all values in Y−X. Cauchy–Davenport gives |Y−X|≥r+s−1, hence width≤p−r−s+1≤(p+1)/2. The width theorem gives a period w−c v. Quotienting by its span merges the two lines into one v-line without identifying any tile points. Thus there are at least (p+1)/2 distinct A' points on this line. If the quotient dimension is one the result is immediate. Otherwise, each other tile point, together with the dense line, yields another width less than D for the horizontal direction from that line to the point. Those projected directions span the horizontal space. Their associated periods span a subspace projecting surjectively onto H, which has dimension d'−1 and no nonzero intersection with F_p v. Since B' is a graph, these periods imply B' is a coset of that subspace. Pullback shows B is affine. The single-line corollary adds any outside point. If A is contained in at most three parallel lines, the two largest nonempty fibers have sum at least ceil(2p/3) (or A lies on one line and spans dimension one), which implies the claimed threshold.

## 5. Low-degree moments in rank three

The allowed normals meet every projective line in at most k=(p−1)/2 points. Indeed a projective line containing an allowed normal corresponds to two independent linear forms ξ,η. The projection of A to (ξ,η) is injective (one allowed normal is injective) and noncollinear since A spans. Rédei implies at most k missing secant directions in the projection plane. Those correspond bijectively to normal directions whose linear combinations are injective. After normalization ξ(v)=1, this gives the same cap on affine lines of Ω.

If B nonaffine in rank three, it is aperiodic by Section 3, so every nonzero w∈H has width≥D. For each ξ∈Ω, Σ_a ξ(a)=0. Thus the vector Σ_a a is annihilated by all Fourier frequencies and is a period of B. Aperiodicity gives Σ_a a=0.

For p≥5, also Σ_a ξ(a)^2=Σ_(t∈F_p) t²=0. Suppose the quadratic moment form Q(ξ)=Σ_a ξ(a)^2 is nonzero. Its restriction to ξ(v)=1 is a nonzero polynomial q of degree≤2 in two affine coordinates (by homogeneity). Then S is contained in q=0. We prove that any such subset with the line cap k has some nonzero linear projection of size≤(p+1)/2, contradicting width.

* For a linear q or rank-one quadratic part, a linear coordinate change puts it in form ax²+bx+cy+d=0 (a≠0), or a line. If c≠0 project to y: quadratic polynomial values number (p+1)/2. Otherwise at most two x-values. A single line has constant projection.
* For rank-two quadratic part translate to remove linear terms. If isotropic, use coordinates xy=c. If c≠0 project to x+y: nonzero x paired with c/x, at most two fixed points, at most (p+1)/2 values. If c=0, project constant on one line: the other contributes at most k values from S, plus one.
* If anisotropic, the nonzero quadratic form is a scalar times the norm from F_(p²); at c=0 only the origin solves it. For c≠0 the conic has p+1 points. Choose a nonzero vector u for which c/Q(u) is nonsquare, possible by norm surjectivity. In an orthogonal basis with first vector u, the form is ax²+by²=c. There are no solutions with y=0. Pairs (x,y),(x,−y) have identical first coordinate and are distinct, giving at most (p+1)/2 values.

Thus Q=0, equivalently the symmetric matrix Σ_a a a^T=0 because p is odd. Together with first-moment vanishing these are affine-invariant necessary conditions.

## 6. Support cardinality and a further algebraic filter

Let r be the affine span dimension of S⊂{ξ(v)=1}. If r=1 the line cap forces |S|≤k<D, contrary to width in any nonconstant projection. If r≥2, select r affinely independent support points and a linear projection constant on them but not on all S (their differences span r−1 dimensions). Since that projection has at least D values, |S|≥r+D−1.

On the r-dimensional affine span of S, every projective direction of linear functionals has at least D nonempty fibers. For N=|S| the number of colliding unordered pairs in its fibers is at most binom(N−D+1,2): with at least D nonempty fibers, convexity maximizes collisions by making D−1 singletons and putting all remaining points in one fiber. Every pair of distinct points collides in exactly (p^(r−1)−1)/(p−1) projective functional directions, out of (p^r−1)/(p−1). Double counting proves the stated inequality. In rank three aperiodic nonaffine B has r=2: otherwise a common annihilator after normalization would give a period, and r=1 already impossible. Substituting p=13 gives N≥11, p=17 gives N≥13, and the lower bound is nondecreasing for larger primes (alternatively check N≤12 directly in the inequality with D≥10). If both homogeneous moment forms Q3,Q4 are nonzero and share no component over the algebraic closure, their normalized affine common zero set has at most 12 points by Bézout, contradicting N≥13 for p≥17. Thus at least one vanishes or there is a common algebraic component. This is a filter, not a classification of the remaining components.

## 7. Exact implementation and scope

[Python implementation](../sims/spectral_period_pruning.py) enumerates Ω for a specified generating p-point set, splits its support possibilities by width, and returns AFFINE_IF_TILE only if all branches force singleton support. A nonempty Ω actually supplies a linear tiling complement; the label emphasizes the theorem. UNKNOWN has no existence implication for nonlinear complements. Demonstration runs: moment curves p=7,11,13,17,19 gave (allowed normals, branch nodes) (1,1),(12,19),(1,1),(18,28),(1,1), respectively, all affirmative; dense parallel examples at these primes gave (2,3). These are illustrative exact finite calculations, not a proof premise.

For the unrestricted p=13 semi-cross, the local section generator gives 79259 normalized complete mappings: 11 linear and 79248 nonlinear in 114 orbits. Full color instances have 1560 rows, 936 groups, 15600 variables, and 502330 clauses including ten symmetry units. Single-color exact-cover CaDiCaL runs for classes 0,1,2,3 at 120 s each and full-color CaDiCaL runs at 240 s each returned UNKNOWN (exit 0); a 180 s HiGHS exact-cover attempt with first vertex fixed also timed out. No p=13 class is claimed eliminated by these attempts. The projection theorem is a distinct general reduction, not a solver-timeout inference. Independent mathematical review and scoped priority check remain necessary.
