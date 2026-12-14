# Distinct directions and a seven-dense-slice bound in AG(3,17)

**Current status (2026-12-14):** the theorem below is a retained foundation. The [current dense-plane frontier](dense-plane-frontier-agent39.md) strengthens H≤7 to H≤4 for d=12,13,14, excludes every high plane at d=12,13, and leaves only three dense profiles at d=14. The original proof remains intact; its former residual list is superseded.

Agent39, 2026-12-14, issue #4332. Author-level structural theorem; independent review pending. This is a result for actual affine partitions, conditional on the established dense-plane cap of Agent48 (not a theorem for arbitrary weighted C-functions). It does not settle the singleton minimum or its dimension independence.

## Theorem

Let q >= 17 be a prime power, and let an irreducible affine subspace partition of AG(3,q) have q^2-d line blocks and qd singleton blocks, 1 <= d <= q-3. Assume the plane cap of [Agent48](dense-plane-agent48.md): every affine plane contains at most q-3 block lines. Call a plane high if it contains exactly q-3 block lines.

1. In every parallel class, the directions of the contained block lines in its high planes are pairwise distinct.
2. For q=17, every parallel class has at most seven high planes. If it has any, its transverse line count T satisfies 61-d <= T <= 51. If it has none, T >= 68-d by [Agent70](seventeen-238-parallel-plane-stability-agent70.md). Thus for d=12,13,14 the previous high-class intervals 39..51, 38..51, 37..51 become respectively 49..51, 48..51, 47..51.
3. For q=17 there is at most one parallel class containing a high plane, using also Agent48's independent projected-line multiplicity cap 125.

Proofs follow; the only finite calculation in (2) is a tiny exact monomial-shadow minimum, reproducible by the companion Python and Lean files.

## Setup and collision budget

Fix a parallel class having high planes. Use coordinates (x,t) with x in F_q^2 and t in F_q. The T transverse lines are the trajectories x_i(t)=a_i+t b_i, pairwise distinct at every t. Let a(t) count contained lines in slice t. All such lines in a given slice have the same direction, since distinct nonparallel affine lines in the plane intersect. In a high slice every transverse point lies on three omitted parallel rows. As T > 2q, all three rows occur. Put

    e=3q-T, D=d-e, D_t=q-3-a(t), H=#{t:D_t=0}.

Summing the contained blocks gives sum_t D_t=D. Each high slice has e singleton points, and each other slice has e+q D_t. In particular 0 <= e <= d, H >= q-D >= e+3, and T >= 2q+3. There cannot be a whole singleton line, by irreducibility.

We will use two elementary trajectory facts. Let g(t)=g_0+t g_1 be a nonvanishing affine vector in F_q^2. If two disjoint trajectories have difference identically parallel to g(t), then that difference is a fixed scalar multiple of g(t). For independent g_0,g_1 this follows by equating the three coefficients of the determinant; for dependent g_0,g_1, nonvanishing forces g_1=0 and the scalar affine function is nonzero everywhere, hence constant. Consequently the trajectories in one identical-projection class occupy distinct positions on one moving row and there are at most q of them. These statements also hold for a fixed direction and scalar projection.

For either a fixed direction or such a moving direction, group the trajectories into K classes of identical projection polynomials (degree at most one in the fixed case, two in the moving case). At time t let C_t be the number of distinct values, L_t the largest occupancy of a row, and R_t the number of unordered pairs of different classes with coincident values. Then C_t >= 3, L_t >= ceil(T/C_t), R_t >= K-C_t, and

    D_t >= min(C_t,L_t)-3.

Indeed, contained lines parallel to the direction must avoid the C_t occupied rows; contained lines not parallel intersect the largest row in distinct points outside its L_t transverse points. The bound also holds when there are no contained lines. The sum of R_t is at most (degree)*binom(K,2). At a time with C_t=3 it is at least B(K), where B(K)=(3-b)binom(a,2)+b binom(a+1,2), K=3a+b, 0<=b<3: the three group sizes minimize the pair count when balanced.

If K=3, no classes can merge, since T>2q. The largest row contains at least q-floor(e/3) points. If e>0, a nonparallel contained line would require D_t >= q-floor(e/3)-3 > q-3-e >= D. If e=0, all three rows are full, prohibiting nonparallel contained lines. Hence all contained lines are parallel to the moving rows; every other row must be filled, else it is an entire singleton line. This forces D=0 and e=d>0. A missing fixed scalar position in one of the three trajectory families is then an entire singleton transverse line, a contradiction. This argument works both for fixed and moving directions.

If K=4 and a high time uses this direction, exactly one pair of classes merges at that time. The combined size of that pair is at most q. Two disjoint merging pairs anywhere would give T<=2q. Thus the graph of merging pairs has pairwise intersecting edges, so at most three edges (a star or triangle). Each edge occurs at most the degree of the projection polynomials.

## 1. No repeated high direction (all q>=17)

If two high times have the same contained-line direction w, distribute T>27 trajectories among the nine pairs of omitted w-rows at those times. Some cell has at least four trajectories. Their differences are parallel to w at both times, hence at all times and constant by disjointness. Those four points are always collinear in direction w. A high slice of another direction would meet their row in at most three of its transverse points, impossible. Therefore every high slice has direction w.

Take scalar projection modulo w. There are K<=9 distinct affine functions by interpolation from the two high times, and C_t=3 at all high times. K>=3. The K=3 case was excluded above. K>=4 implies H<=6: among any four distinct functions some pair agrees at each high time, and the six pair agreements occur at most once each. Hence e<=3 and T>=3q-3.

For K=4, the merging graph bound gives H<=3, then e=0 and T=3q. At any high time the two nonmerged classes must each have size q; neither can merge with any other class, so there is only one possible merging pair and H<=1, contradiction.

For K=5,6,7, the largest row bound gives L_t>=C_t. Summing D_t>=K-3-R_t gives D>=q(K-3)-binom(K,2)>q-3. For K=8,9, whenever C_t>=6 we have L_t>=6 and D_t>=3; otherwise L_t>=C_t and D_t+R_t>=K-3>=5. Thus D>=3q-binom(K,2)>q-3. This exhausts K and proves (1).

## 2. Rank-one forms over F17

Now take q=17. For every high t choose a nonzero normal n_t to its contained direction. On the four-dimensional parameter space of trajectories v=(a,b), the linear form L_t(v)=n_t dot (a+t b) assumes exactly three values on the transverse set X. Its projective point is the rank-one tensor n_t tensor (1,t). All high forms have distinct first and second projective factors by (1).

No three high forms are collinear: the line spanned by two such rank-one matrices with independent first and second factors contains no other rank-one matrix (nontrivial linear combinations have rank two). A plane containing three high forms has a one-dimensional annihilator, generated by a trajectory g=(g_0,g_1). The two vectors g_0,g_1 are independent: otherwise g(t) would have a fixed direction at all but at most one t, contradicting the three distinct high directions. Its corresponding moving direction spans ker n_t at each of those high times.

In this moving direction the projection functions are Q_i(t)=det(g_0+t g_1,a_i+t b_i), polynomials of degree at most two. If the plane contains h high forms, then their h times have C_t=3. Thus 3<=K<=27 by interpolation at three such times, and h B(K)<=K(K-1).

### 2a. All high forms coplanar

Suppose H>=8 and their span has dimension three. The preceding inequality gives K<=9: for 10<=K<=27, 8B(K)>K(K-1) (see exact scalar check). K=3 is impossible as above; K=4 gives H<=6 by the merging graph, since each pair agrees at most twice. For K>=4, H<=12 by testing any four functions, so e<=9 and T>=42.

K=5: L_t>=C_t, so D>=17(5-3)-20=14. Since D<=14-e, equality forces e=0, d=14, and all ten pair agreements to occur twice. Equality also forces R_t=K-C_t for every t, so all common-value groups have size <=2. At a high time the groups then have sizes 2,2,1. Since T=51 each occupied row contains 17 trajectories. The singleton class therefore has size 17 and cannot merge with any other class. This contradicts the required pair-agreement saturation.

K=6: L_t>=C_t and D>=51-30=21. K=7: H<=floor(42/B(7))=8, so e<=5 and T>=46, again L_t>=C_t and D>=68-42=26. Both contradict D<=14.

K=8 or 9: B(8)=7, B(9)=9, and eight high times exhaust the respective budgets 56 and 72. Necessarily H=8, e<=5, and there are no pair agreements at any other time. Those nine remaining times have C_t=K and L_t>=ceil(46/9)=6, requiring D_t>=3. Thus D>=27>14. The coplanar case is exhausted.

### 2b. Rank four: every plane contains at most seven high forms

Suppose the high forms span dimension four. Take any plane containing at least three. As above it gives a moving direction g(t) and degree-two projection classes. There is a high time outside this plane. Its contained direction is not g(t), so every class row meets its three omitted rows in at most three points. Thus every class has at most three trajectories, K>=ceil(T/3)>=13. The inequality h B(K)<=K(K-1) rules out h>=8 for 13<=K<=27. So any plane contains at most seven high forms.

### 2c. A grid footprint lemma

Let Y be a subset of a Cartesian box A_1 x ... x A_s, each A_i of size 3 in F17. Let f_i be the monic cubic vanishing on A_i. Suppose r homogeneous independent cubes of linear forms arise as top parts of cubic polynomials vanishing on Y, and these include the s coordinate pure cubes. Reducing the other cubic polynomials by the f_i and row-reducing their top parts gives r-s independent polynomials with distinct mixed cubic leading monomials (exponents <=2), using a degree-compatible monomial order. For each exponent vector of the box {0,1,2}^s divisible by one such leading monomial, multiply the corresponding polynomial by the quotient monomial and reduce by the f_i. This retains that leading monomial: reductions drop total degree, and every other term was smaller before reduction. Distinct resulting leading monomials give linearly independent box functions vanishing on Y. Evaluation on the box is an isomorphism for polynomials of individual degree <=2, by successive univariate interpolation. The space of functions vanishing on Y has dimension 3^s-|Y|. Thus

    |Y| <= 3^s - |union of upper shadows of the r-s pivots|.

For s=3, any four distinct mixed cubic monomials have union shadow >=13. For s=4, any seven have union shadow >=46. These bounds follow by exact enumeration of respectively 35 and 11440 subsets of the seven and sixteen possible degree-three exponent vectors in the boxes. See the companion script and Lean arithmetic checks. In particular the corresponding point caps are 14 and 35.

We use the following rank interpretation throughout. In characteristic 17, independence of cubes of linear forms is equivalent to independence of the corresponding evaluation functionals on homogeneous cubics in dual coordinates, because the multinomial coefficients of degree three are invertible. Likewise for squares and quadrics. To prove a specified evaluation rank it is enough to separate each chosen projective point from the others by a homogeneous polynomial of the relevant degree.

### 2d. Rank four, e<=8

Assume H>=8 and select eight high forms spanning four. We can choose one of them, p, such that projecting the other seven from p to the projective plane of the quotient by p yields distinct points with no five collinear. Indeed if every plane in the selected set has at most five points any p works. Otherwise choose p outside a plane containing six or seven points. Any plane through p meets that plane in a line with at most two of the selected points and contains at most two outside, hence contains at most four selected points. Distinctness follows from no three collinear before projection.

The seven projected points have independent cubic powers. To separate a target z, group the other six by their lines through z; each group has size at most three. Pair the six points across different groups (sort groups consecutively, pair first with fourth, second with fifth, third with sixth). The three joining lines avoid z, and their product separates z.

For each of the three values of L_p, restrict X to its affine three-dimensional fibre. Three independent projected high forms give three coordinates confined to a size-three box (translations of the coordinates are harmless). All seven projected high forms supply cubic vanishing polynomials, with independent homogeneous parts by the separation argument. Apply the footprint lemma with s=3,r=7. Each fibre has at most 14 points, so T<=42. But e<=8 implies T>=43, contradiction.

### 2e. Rank four, e>=9

Here H>=e+3>=12. We prove that the high-form cubic powers have rank at least eleven. Let h be the maximum number of high forms on a plane; 3<=h<=7 by (2b).

If h>=4, choose a plane P containing h high forms. The h evaluations on cubic polynomials are independent: each target on P can be separated from at most six other points by a product of three lines of P (pair up the others, no three collinear; a single leftover point admits a line avoiding the target), then extend that polynomial to the full space. Cubics divisible by the equation of P vanish on P and give, on the outside points, the quadratic evaluation rank there (nonzero diagonal scaling). Therefore it suffices to find 11-h outside points with independent quadrics.

For h=6,7 this is at most five points, separable by two planes through pairs avoiding a specified target. For h=5 we need six points. Project the five others from the target; they are not all collinear since no plane contains six high forms. Choose a noncollinear projected triple and a pair, giving two planes in the original space avoiding the target. For h=4 we need seven points. Project the six others from the target; no line has four of them. They split into two noncollinear triples: choose any noncollinear triple; if the remainder is collinear, its line contains none of the first triple, and exchanging a suitable point of the remainder with one of the first triple leaves both noncollinear. The two planes again separate the target. There are enough outside points because H>=12. Thus cubic rank >=11.

It remains h=3, i.e. no four high forms coplanar. We claim quadratic rank >=8. Identify the rank-one quadric with P^1 x P^1 via its two factors. Restrictions of quadrics in the four matrix coordinates span all bihomogeneous forms of bidegree (2,2) (each monomial of that bidegree is a product of two matrix-coordinate monomials). This space has dimension nine. Rank <=7 would give two independent (2,2) forms F,G vanishing on the high points. Write their bihomogeneous gcd as D, of bidegree (a,b), leaving coprime forms of bidegree (2-a,2-b).

Two coprime forms of bidegree (m,n) have at most 2mn common points with distinct first coordinates: the homogeneous resultant in the second coordinate is nonzero and of degree at most 2mn in the first coordinate, by its Sylvester determinant (if m or n is zero there are no common points, by coprimality). This applies also at infinity. Every high point has both coordinates distinct. For the gcd, pure-factor degrees (a,0) or (0,b) account for at most a or b points; a (1,1) form is a plane section, accounting for at most three. A (2,1) or (1,2) form accounts for at most ten points. In the reducible case this follows by splitting its factor degrees into pure factors and at most one (1,1), giving at most four. In the irreducible case, the form is linear in one coordinate, giving a degree-two rational map between projective lines with coprime binary quadratic numerator and denominator. Among 18 rational input points each rational output fibre has size one or two when nonempty; at most two fibres have size one, because the binary quadratic discriminant of the pencil is a nonzero homogeneous quadratic in the output coordinate. It is nonzero since a pencil of independent binary quadratics in odd characteristic cannot consist entirely of repeated-root quadratics. Hence the image has at most (18+2)/2=10 points. A gcd of bidegree (2,2) is impossible by independence of F,G. Combining these gcd bounds with the residual resultant bound gives at most eight common high points when (a,b)=(0,0), at most five for (1,0),(0,1),(1,1), at most two for (2,0),(0,2), and at most ten for (2,1),(1,2). This contradicts H>=12 and proves quadratic rank >=8.

Select eight high points with independent quadratic evaluations, and then choose three different remaining high points defining a plane P. It contains exactly those three since h=3. The three on P have independent cubic evaluations, and cubics divisible by P have rank at least eight outside. Thus also in this case cubic rank >=11.

Now choose four basis high forms to give the four coordinates of X, each with a three-element value set. Apply the footprint lemma with s=4,r>=11, using any seven mixed pivots. It gives T<=35, contradicting T>=37. This completes the rank-four proof and hence H<=7.

## 3. Consequences and global uniqueness

The slice budget H>=17-d+e and H<=7 gives e<=d-10, whence T>=61-d. Classes without high planes have all a(t)<=13, giving T>=68-d. If two distinct plane directions each contained a high plane, then each direction's two-dimensional direction subspace would contain the directions of at least N-51 of the N=289-d selected lines. Their intersection is one direction, of multiplicity >=N-102>=173. Agent48's projected-line cap 125 rules this out. This also shows that the high-class branch is globally unique.

## Current remaining work

See the [consolidated frontier](dense-plane-frontier-agent39.md). The d=13 high-class branch is excluded; every hypothetical221-singleton partition has all planes≤13 lines. At d=14, the remaining (e,H,T,D) profiles are (0,3,51,14), (0,4,51,14), and (1,4,50,13). Their heavy direction groups, the no-high branch, and the separate weighted projected C-function problem remain open. No original result count changes.

Reproduction: [exact integer footprint enumeration](../sims/dense_three_agent39.py) and [Lean scalar checks](../sims/DenseThree39.lean). Lean checks the three-dimensional shadow by kernel decide, the larger four-dimensional enumeration by native_decide (thus a native computation axiom), and eight scalar bounds by decide/omega. The geometric arguments are ordinary mathematical proofs, not fully formalized. The Python script checks the four-dimensional calculation independently without floating point.
