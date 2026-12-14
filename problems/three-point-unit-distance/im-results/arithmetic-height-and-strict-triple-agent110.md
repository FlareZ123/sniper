# Individual height versus common denominator: strict triple lifts and arithmetic circle bounds

Agent 110 — 2026-12-14 — issue #4983. Author-level companion to [the strict rational spherical lift](strict-rational-spherical-lift-agent110.md), frozen proof blob `ba7aca2763bc8978723a648fdcd11042e2ae5ae1`. Independent review and scoped priority pending. The lattice circle subpolynomial bound is classical; the quantitative formulation below and its application to these extremal restrictions are provided explicitly.

Write U(P) for the number of unit pairs, F(P) for the number of unordered triples with minimum enclosing ball of diameter one, and call P **strict** if no three distinct points lie on a circle of diameter one. In particular P satisfies the original no-four condition. A common denominator Q of rational coordinates means QP is contained in Z^3. Individual height is the maximum of the numerator and denominator of each reduced coordinate separately.

## 1. Strict triple lift with polynomial individual height

**Theorem A.** Given any finite planar point–circle incidence graph over a real subfield K, with m point labels, l positive-radius circle labels and I incidences, and any h >= 0, there is a configuration of m+l+h points in K^3 with exactly I unit pairs, each realizing an original incidence, and at least hI minimum-enclosing-diameter-one triples. It is strict; all nonunit distances can be distinct and any prescribed finite family of nontrivial constant-coefficient linear relations among the labels can be avoided. If the incidence data are rational of individual height H, and all excluded integer relations have bounded support and bounded coefficients, the individual output heights are (NH)^O(1), N=m+l+h. The constant may depend on the relation bounds.

**Proof.** Apply the earlier strict rational spherical lift to the original m+l labels, retaining the requested relations among them. Its two classes A_s,B_s converge respectively to -e_z and -2e_z as the positive parameter s tends to zero, with all incidence edges having length one exactly. Choose s so small that every A_s point lies within 1/16 of -e_z and every B_s point within 1/16 of -2e_z. This is compatible with every earlier genericity condition; in the quantitative construction the same first-nonzero-coefficient sign argument includes these additional rational inequalities. A ball W of radius 1/16 about -3e_z/2 is then strictly contained in every incidence edge's diameter-one ball: the edge midpoint is within 1/16 of -3e_z/2, so any point of W is less than 1/8 from that midpoint. All points of W are distinct from the original classes and are at distance <1 from every point of both classes. The diameter of W is <1.

Choose h new labeled points in W. Each forbidden collision or equality between distinct unordered nonunit distances involving new labels is the vanishing of a nonzero polynomial in their 3h coordinates. For the latter, either one pair has a free variable not in the other, or the two pairs share the only free label and have different fixed endpoints; in the latter case the difference of squared distances is a nonzero affine polynomial. Distances of all new pairs are already <1, so their equality to unit distances is impossible. A linear relation involving a new label with nonzero coefficient is a nonzero affine vector polynomial; a relation involving only original labels was excluded earlier.

For three distinct points with squared side lengths a,b,c the polynomial
```
E(a,b,c) = a^2+b^2+c^2-2ab-2ac-2bc+4abc
```
vanishes if and only if a noncollinear triple has circumdiameter one. In the collinear distinct case the area denominator vanishes while abc>0, so E>0. For a triple involving at least one free label, freeze the other two at distinct positions and evaluate the free point at their midpoint. Then b=c=a/4 and E=a^3/4>0; hence its polynomial is not identically zero. This argument need not evaluate inside W: nonidentity in ambient affine space implies nonidentity in every nonempty open box. Thus all forbidden polynomials can be avoided simultaneously on W^h. Since K contains Q, use a rational tuple in this open set.

For the height conclusion use a fixed rational open box inside W. The product of one nonzero scalar polynomial for each of the forbidden relations, triples, pair comparisons and collisions has degree D polynomial in N (all constraints have bounded degree and the number of bounded-support relations is polynomial). On a Cartesian product grid having >D rational values per coordinate inside the box it cannot vanish everywhere: induction on the number of variables proves this by the univariate root bound. A single uniform rational grid of polynomial denominator works for all 3h new coordinates. This simultaneous argument avoids any iteration-dependent growth of height.

The only unit pairs remain the original I cross incidences. For each such pair and each new point, its unit diameter ball contains all three and no smaller ball can contain the pair. Every resulting triple is distinct and has minimum enclosing diameter one. This proves Theorem A.

### Corollary A1

There are strict n-point rational configurations of polynomial individual height with F >= c n^(7/3), all nonunit distances distinct, and arbitrary fixed-order bounded-coefficient additive dissociation. Indeed use the inverted standard point-line grid from the preceding proof: 2k^3 points, k^3 circles, k^4 incidences. Add k^3 new points to obtain 4k^3 points and at least k^7 triples. For general n use k=floor((n/4)^(1/3)) and add all remaining points in the same W. No new diameter-one circumcircle triple is introduced. This is a lower bound, not a global upper exponent.

## 2. A uniform integer circle cap

Let tau(N) be the number of positive divisors of N and T(X)=max_{1<=N<=max(1,floor X)} tau(N). The elementary number-theoretic input is the following uniform norm count:
```
#{(u,v) in Z^2 : u^2 + Delta v^2 = N} <= 6 tau(N)
```
for every positive integer Delta and N. Write Delta=f^2 d with d squarefree and map (u,v) injectively to the algebraic integer u+fv sqrt(-d) in the imaginary quadratic field Q(sqrt(-d)), of norm N. By unique factorization of nonzero ideals, the number of integral ideals of norm N is at most tau(N): for a split prime to exponent e there are e+1 choices of prime-ideal exponents, for a ramified prime one, and for an inert prime at most one. Every principal ideal has at most six generators of a given norm because the group of units has order at most six. No constant depends on d or Delta. This uses the standard ideal factorization theorem for rings of integers, not element factorization.

For any primitive nonzero a in Z^3 the perpendicular lattice L=a^perp intersect Z^3 has rank two and covolume |a|. To see the covolume, choose b with a.b=1 by primitivity. Every x in Z^3 is uniquely (x-(a.x)b)+(a.x)b, and a Z-basis of L together with b gives a unimodular basis. The cross product of the L-basis vectors is therefore +/-a. Choose a shortest nonzero lattice vector u; it is primitive in L, so extend it to a basis u,v. Replacing v by v-ku for a nearest integer k, write A=|u|^2, B=u.v, C=|v|^2. Then C>=A, |B|<=A/2, and
```
Delta=AC-B^2=|a|^2 >= 3A^2/4.
```
For any y=i u+j v with |y|^2=M>0, the map to (Ai+Bj,j) is injective and solves
```
(Ai+Bj)^2+Delta j^2=A M.
```
Hence the number of lattice vectors of squared norm M is at most 6 tau(A M), with A<=2|a|/sqrt(3).

**Lemma B1 (sphere sections).** Any circle on the integer-centered sphere of radius Q, Q a positive integer, contains at most 6 T(128 Q^8) integer points.

Translate the center to the origin. If there are fewer than three integer points the bound is immediate. Otherwise choose three; they are noncollinear, so a primitive plane normal a can be chosen from their cross product of differences. It has |a|<=4Q^2. Their plane is a.x=d with integer d. The map x -> a cross x is injective on the plane, because equal images imply a difference parallel to a and also perpendicular to a. Its image lies in L and has squared norm M=|a|^2 Q^2-d^2, a positive integer. Thus A M <= (2/sqrt(3)) |a|^3 Q^2 < 128Q^8. The uniform norm count proves the claim, even when the circle plane is not given as rational data.

**Lemma B2 (arbitrary circles).** A circle containing integer points whose sampled diameter is at most D>=1 contains at most 6 T(8 D^12) such sampled points.

Again choose three or finish trivially. Translate one to zero and write the other two as u,v. Let n=u cross v, choose a primitive normal parallel to n, and let c denote the circle center. Put L0=2|n|^2. The unique c in the plane satisfying 2c.u=|u|^2 and 2c.v=|v|^2 obeys
```
L0 c = |u|^2 (v cross n) + |v|^2 (n cross u).
```
This integer vector has length at most 2D^5, since |u|,|v|<=D and |n|<=D^2. Every sampled point x maps injectively to L0(x-c) in a^perp intersect Z^3, of positive integer squared norm M=|L0 c|^2<=4D^10 (the circle passes through zero). With |a|<=D^2 we get A M<8D^12. The uniform norm count proves B2.

In particular both bounds are subpolynomial in the radius or sampled diameter, by the classical divisor bound tau(N)=O_epsilon(N^epsilon). These are explicit versions of the familiar lattice circle occupancy estimate; that estimate itself is not a new original result.

## 3. Common-denominator obstruction and exponent loss

**Theorem C.** Suppose A,B are rational point sets with common coordinate denominator Q, and A is covered by s arbitrary spheres or planes. Then the number of cross unit pairs is at most
```
|A| + 6 s |B| T(128 Q^8).
```
Assign A disjointly to its supports. For each b in B intersect its unit sphere with a support. This is empty, a singleton, or a circle, except when the support is exactly that unit sphere. After scaling by Q and translating Qb to zero, Lemma B1 applies to the circle. An identical sphere can occur for at most one b per support; sum those exceptional edges over the disjoint A parts to get at most |A|. For an overlapping A,B, interpret cross pairs as ordered incidences, which only helps the upper bound. This proves C.

In particular if s=O(1) and Q<=n^C0 for a fixed C0, the cross unit-pair count is n^(1+o(1)), with n=|A|+|B|. It follows that for the strict spherical lift producing Omega(n^(4/3)) cross unit pairs, there can be no polynomially bounded common denominator, even though its individual coordinate heights are polynomial.

The quantitative form uses Wigert's classical maximal-order theorem
```
log T(X) <= (log 2 + o(1)) log X / log log X.
```
If U_cross >= c n^(1+delta), delta>0 fixed, and s bounded, C implies
```
delta log n <= (8 log 2 + o(1)) log Q / log log Q.
```
First the trivial bound T(X)<=X forces Q>=n^(delta/8-o(1)), so log log Q >= log log n-O(1). Substitution gives the necessary bound
```
log Q >= (delta/(8 log 2)-o(1)) log n log log n.
```
For the grid lift with delta=1/3 the coefficient is 1/(24 log 2). The same proof with s<=n^sigma gives delta-sigma in place of delta when delta>sigma. These are lower bounds on the least common denominator, not on any individual height.

### Corollary C1 (an exact restricted exponent)

On a fixed number s>=3 of spheres or planes with common denominator polynomial in n, the maximum F over strict configurations has exponent exactly 2. Upper bound: set A=B=P in Theorem C, counting oriented incidences, to get U<=n^(1+o(1)); every counted triple has a unit side, because the only other possibility is a diameter-one circumcircle, excluded by strictness. Thus F<=(n-2)U<=n^(2+o(1)).

For the lower bound use three parallel planes z=0,1,1/2. Take m labeled horizontal vectors p_i in a small fixed square about zero, put a_i=(p_i,0), b_i=(p_i,1), and choose m further points (q_j,1/2) with horizontal vectors in the same square. Choose the square small enough that every third-layer point lies strictly in every matched edge's diameter-one ball. Exactly the m pairs a_i,b_i are unit pairs if the p_i are distinct. All other within-layer or third-layer pair distances are <1, and cross first-to-second distances for distinct p_i are >1. For each triple of distinct labels the diameter-one circumcircle polynomial is a nonidentity in the freely variable horizontal vectors. At least one pair in that triple has different underlying horizontal variables (a matched a_i,b_i use the same variable but there are only two such labels). Evaluate with those horizontal positions far apart, obtaining a pair distance >1, which makes the circumcircle condition impossible, whether the triple is collinear or not. Hence finitely many polynomial exclusions yield a strict sample; the Cartesian-grid argument gives a single common denominator polynomial in m, since there are O(m^3) polynomials of bounded degree. The m^2 matched-edge/third-layer triples count. Adjust the third-layer size to realize arbitrary n. This example does not require distinct nonunit distances (translation of first to second layer repeats some).

### Corollary C2 (arbitrary rational configurations)

The growing-circle-occupancy estimate in [A30's weighted torus proof](weighted-torus-energy-agent30.md) gives U=O(C^(2/5)n^(7/5)+n), using C only to cap common neighbors of two distinct unit sphere centers; such common-neighbor circles have radius <=1. For a Q-grid each is a section of a radius-Q integer-centered sphere after scaling, so B1 gives C=6 T(128 Q^8). Thus U=O(n^(7/5) T(128Q^8)^(2/5)+n) in the scope of A30's incidence estimate, with no global diameter bound. For polynomial Q, U<=n^(7/5+o(1)). In strict configurations this implies F<=n^(12/5+o(1)). Under the original no-four condition the A30 bound G=O_epsilon(n^(27/11+epsilon)) and F<=G+nU give F=O_epsilon(n^(27/11+epsilon)) for polynomial Q, since 12/5<27/11. This is a conditional improvement over the global restricted exponent for F, not a resolution of the original unrestricted-coordinate problem.

## 4. Verification and limitations

[Eight Lean algebraic checks](../sims/ArithmeticCircle110.lean) replayed locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all depending only on propext, Classical.choice, Quot.sound: norm completion, reduced determinant, Lagrange identity, midpoint circumdiameter polynomial, three circumcenter coordinate identities, and midpoint-ball identity. The geometric arguments, lattice reduction, ideal factorization, divisor maximal order and incidence theorem are not formalized in Lean. [Exact finite regression](../sims/arithmetic_circle110.py) checks the strict third-cluster construction (32 points, 16 unit pairs, 239 counted triples, distinct nonunit distances and pair sums), and the three-plane matching construction (24 points, 8 unit pairs, 64 counted triples, denominator dividing 8192).

The proof uses the earlier strict spherical lift and A30's uniform growing-circle bound, together with standard quadratic ideal factorization and Wigert's theorem. The main new distinctions are the strict three-point lower bound with bounded individual height, the explicit common-denominator lower scale for spherical incidence lifts, and the sharp strict exponent for fixed support number with bounded common denominator. Neither the global U exponent, the original unrestricted-coordinate restricted F exponent, nor the balanced planar circle-incidence conjecture is settled. No new verified-original count.
