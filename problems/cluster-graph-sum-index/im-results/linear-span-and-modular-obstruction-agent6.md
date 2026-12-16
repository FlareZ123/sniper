# Linear-span rectification and modular exclusions for three cliques

Agent 6, 2026-12-02. Analytic partial progress on Desai–Wang, arXiv:2410.16494v2, Problem 4.2. Write R(X) for restricted two-sums. Suppose three disjoint t-sets A,B,C share P=R(A) union R(B) union R(C) of size at most 3t-5. Call such a triple a counterexample. No assertion that the unrestricted problem is solved.

**Results.** (i) There are absolute constants T,C such that for every t>=T a counterexample in a torsion-free abelian group is contained in a single ordinary AP of length at most Ct. In particular every sufficiently large integer counterexample has normalized joint diameter O(t), and every joint rational palette model is affinely collinear. (ii) For t>=6 an integer counterexample cannot have a clique with exactly one vertex of one parity and t-1 of the other. (iii) For t>=9 there cannot be a singleton second fiber modulo an odd modulus; for t>=13 there cannot be exactly two occupied residue classes modulo an odd modulus if their difference has order at least 5 in the quotient. These exclusions operate on actual integer residue classes, not just flexible rational models. Independent review and scoped priority pending.

The ingredients are the [two-level projection obstruction](two-level-projection-agent6.md), the accepted exact C5(9)=2 plus rank trimming (S(3K_k)>=2k for k>=5), and the elementary minimum sumset/AP rigidity lemmas. Rectification additionally uses standard Plünnecke–Ruzsa and Chang/Freiman. The modular exclusions are elementary apart from the same finite C5(9) dependency for the odd-modulus case. No 2026 Freiman–Lev preprint required.

## 1. Weighted real-projection bound

Let X be a t-element set in a torsion-free abelian group, and let an additive real projection take m>=2 distinct values p1<...<pm on X. Their positive fiber sizes are a1,...,am, summing to t. Within a fiber i the restricted sumset contributes at least 2ai-3 at projection 2pi (even for ai=1 this lower bound, -1, is valid). For i<j the cross-sums contribute at least ai+aj-1 at pi+pj. The elementary inequalities follow by a finite generic integer embedding.

Two monotone chains of projection sums give bounds. The alternating diagonal/neighbor chain (1,1),(1,2),(2,2),...,(m-1,m),(m,m) has strictly increasing projected sums. Its bound is

    D = 4t - (a1+am) - 4m + 1.

The boundary chain (1,1),(1,2),...,(1,m),(2,m),...,(m,m) is likewise strictly increasing and gives

    B = 2t + (m-1)(a1+am) - 2m - 3.

No assumption about disjointness of sums off the selected chains is needed. Take the weighted average of these lower bounds, (m-1)D/m+B/m:

    |R(X)| >= (4-2/m)t - 4m + 3 - 4/m.             (1)

For m>=3, this exceeds 3t-5 exactly when t>4(m-1)^2/(m-2)=4m+4/(m-2). In particular if t>=25 and 3<=m<=t/5, X cannot be part of a counterexample. Combined with the separate two-level theorem, **any real projection on a clique of a counterexample with t>=25 is either constant or has more than t/5 occupied levels.**

## 2. Common linear-size AP rectification

For each clique X, |X+X|<=|R(X)|+t<=4t-5. The ordinary Plünnecke–Ruzsa inequality gives |3X|<=4^3 t. For two cliques X,Y, their common restricted palette S has size at least 2(2t-3)-(3t-5)=t-1. Thus |X+S|,|Y+S|<=4^3 t.

Recall Ruzsa's triangle inequality |D-F||E|<=|D-E||E-F| for finite nonempty E: choose one representation d-f for each difference; map its product with e to (d-e,e-f), an injection. With E=-S we obtain |X-Y|<=4^6 t^2/(t-1). Another application (D=X,E=Y,F=-Y) gives

    |X+Y| <= 4^7 t^2/(t-1).

For U=A union B union C (size 3t), summing three self-sum and three cross-sum bounds yields |U+U|/|U|<=4+4^7 t/(t-1)<20000 for t>=10.

Invoke the standard 2-proper Freiman theorem in a torsion-free abelian group: for a fixed doubling bound K there are constants D0,C0 so U lies inside a 2-proper GAP Q=x0+sum_i [0,L_i-1]g_i of rank d<=D0 and volume prod L_i<=C0|U|. Here 2-proper means injectivity even on the sum-coordinate box, hence coordinate encoding preserves all pair-sum equalities and inequalities, including those between different cliques. Exact reference: Green–Tao, *Compressions, convex geometry and the Freiman–Bilu theorem*, Quart. J. Math. 57 (2006), 495–504, arXiv:math/0511069v2, Definition 1.1, Propositions 1.3 and 1.5, §3. The displayed Prop.1.3 omits the words "containing A" but the surrounding statement of Freiman's theorem and §3 explicitly give this containment. PDF text and page image for Prop.1.3/1.5 inspected 2026-12-02. Their theorem is stated in arbitrary torsion-free abelian groups; d is bounded in terms of K by Prop.1.5 for sufficiently large |U|. Constants need not be small. The other standard dependency is ordinary Plünnecke's bound |kX|<=K^k|X| from |2X|<=K|X| (also follows from the minimum-growth-subset form used in Green–Tao §4).

Reorder the GAP so L1>=...>=Ld. Since its volume is at least 3t, L1>=(3t)^(1/D0). Hence

    L2...Ld <= 3C0 t/(3t)^(1/D0) <= t/5

for all sufficiently large t (e.g. t>=max(25,(15C0)^D0/3) and the threshold for Prop.1.5). Lift U to the coordinate box, preserving all three clique sizes, disjointness, and restricted palette cardinality. If d=1 the desired conclusion already holds. Otherwise take a real linear functional on the last d-1 coordinates injective on their finitely many distinct tuples. Its restriction to each lifted clique has at most t/5 levels. By (1) and the two-level theorem it must be constant on each clique. The three constants coincide: any common color of two cliques projects to twice both constants. Thus every point of the lifted U has the same last d-1 coordinates. Undoing the coordinate encoding, U is contained in a single AP of step g1 and length L1<=3C0t.

This proves (i), with C=3C0. In particular if the ambient group is the integer lattice, the actual union normalized by its joint difference gcd has diameter <=Ct-1, since that gcd is at least the absolute step of the containing AP. In a rational-vector model apply the same theorem in its finitely generated torsion-free subgroup; the whole model lies on one affine line. This is stronger than merely existence of a bounded integer witness. The threshold is enormous and no practical search bound is claimed. The remaining large-order obstruction is rank-one with a uniformly bounded linear normalized span. It does NOT imply the much stronger dense-lattice hypothesis ell<=2t-5 separately for each clique.

## 3. Exclude one parity outlier (all t>=6)

Suppose A has t-1 vertices of one parity and one of the opposite parity. Let X be the larger fiber. Split P into its even and odd parts P0,P1. We have |P0|>=2t-5, |P1|>=t-1, so |P0|<=2t-4 and |P1| is t-1 or t. Every clique must contain both parities: a monochromatic clique would require at least 2t-3 even sums.

We use the elementary inverse statement for ordinary sums: when finite integer E,F each have size at least 2 and |E+F|=|E|+|F|-1, both are APs with the same step. Indeed any saturated path in their sorted rectangular pair poset has length |E|+|F|-1 and strictly increasing sums; at equality all paths exhaust the same palette, so the two alternate corners at each square have equal sums, equating every consecutive gap in E to every consecutive gap in F.

### Case |P1|=t-1

For every clique with parity fibers E,F, E+F=P1. If P1 is not an AP, the inverse statement forces one fiber to be a singleton in each clique. Their large fibers have form P1-b_i, where b_i are the three singleton labels. The distinctness of b_i gives three distinct translates of R(P1) in P0. The elementary sumset inequality gives

    |P0| >= |R(P1)|+2 >= 2t-3,

contradiction.

If P1 is an AP of step d>0 (necessarily even), every nonsingleton parity fiber in every clique is an AP of step d (also when the other fiber is a singleton, by translation). Write X={u,u+d,...,u+(t-2)d}. R(X) has 2t-5 entries, so P0 has at most one entry outside R(X). Any fiber F of size >=3 in another clique has at least three restricted sums, all in one residue modulo d; therefore its vertex residue v satisfies 2v=2u (mod d). If v=u, its contiguous AP block in this residue must be disjoint from X and hence entirely to the left or right of X. Then all its restricted sums are outside R(X), impossible. Thus every fiber of size >=3 in B or C lies in the only other possible residue u+d/2 mod d. (If there is no available other residue this is already impossible.)

Because d is even, each residue has fixed parity. Each of B,C must therefore have just one large parity fiber and its size is >=t-2. The two large fibers are disjoint AP blocks in the same residue modulo d, hence have disjoint restricted sum intervals. Their combined size is >=4t-14>2t-4 for t>=6, contradiction.

### Case |P1|=t

Now |P0|=2t-5=|R(X)|. The accepted restricted-sum equality rigidity (size |X|=t-1>=5) makes X an AP as above and P0=R(X). Any parity fiber F of size>=3 of B or C has all its pair sums in R(X), so comparing sums with a common third point shows its elements are congruent modulo d and their residue v solves 2v=2u (mod d). If v=u, disjointness from X puts all its vertices outside the block; two vertices on the same side have sum outside R(X), impossible. All large fibers thus again have residue u+d/2 mod d. Each of B,C has exactly one large fiber, size k>=t-2.

Write such a fiber as u+d/2+dJ, where J={j1<...<jk} consists of integers. Since its sums belong to R(X)={2u+d,...,2u+(2t-5)d}, we have j1+j2>=0 and j_(k-1)+jk<=2t-6. Consequently j2>=1 and j_(k-1)<=t-4. There are at least k-2>=t-4 interior integers in [1,t-4]; every such large fiber must contain every integer of that interval in its J coordinate. The B and C fibers intersect, contradiction. This proves (ii).

The argument uses no structural classification beyond exact minimum ordinary/restricted sumset equality. It works after any common affine integer normalization, so rules out the natural "long parity progression plus one opposite-parity defect" near-extremal anchor.

## 4. Odd cyclic projection

Use a quotient Z/qZ with odd q>=3, and translate its vertex residues so an anchor A has residues 0 and d!=0 with populations r>=s, r+s=t. All cardinality estimates inside residue fibers still take place in the original integers. Doubling in the quotient is injective.

### Singleton second fiber (t>=9)

When s=1, main sum residues 0,d require >=2t-5,t-1 colors, with at most one additional color outside. In any clique, each fixed vertex has at most one partner whose sum is outside the main residues (distinct partners give distinct integer sums). If all vertex residue fibers had size<=3, then the two possible main partner residues plus one outsider would contain at most 7 other vertices, impossible for t>=9. Thus a fiber at p has size>=4. Its self-sums and crosses with any other fiber require more than one color, so 2p and every p+p' must be main. There are at most two vertex residues; a single residue is impossible since it would require >=2t-3 colors in one residue. The smaller of two fibers has size<=2, because its double residue differs from both main residues, by injectivity of doubling and distinctness. The larger fiber needs >=2t-7>t colors in its double residue, forcing 2p=0, hence p=0. All three cliques thus have at least t-2 vertices in residue 0. If any has exactly t-2 there, its small fiber uses the one outside color, leaving exactly 2t-5 colors in residue 0; trimming all three big fibers to t-2 gives >=2t-4 by accepted C5(9) and rank trimming. Otherwise they each have t-1 there and need >=2t-2>2t-4. Contradiction.

### Both fibers populated (t>=13, order(d)>=5)

For s>=2 the main residues 0,d,2d require capacities L0=2r-3+e0,L1=t-1+e1,L2=2s-3+e2, where the nonnegative slack variables satisfy e0+e1+e2+O<=2 and O counts colors outside. If all vertex fibers of some clique have size<=3, every vertex has at most 9 partners in the three main partner residues and at most 2 outside, impossible for t>=13. Take a fiber of size>=4 at p; its double and all its crosses must be main. Thus p=0,d/2,d, and all other possible residues are respectively {d,2d},{-d/2,3d/2},{-d,0}. The crucial point is that all distinctions among main/outside sums in the real-projection argument persist modulo q: order(d)>=5 ensures 3d,4d are distinct outside the three main residues, likewise -d,-2d; the middle extras have distinct outside doubles -d,3d.

For p=d/2, outside fibers each have size<=2. The central fiber needs at least 2t-11>t+1>=L1 for t>=13, impossible. For p=0 with an extra at 2d, that extra has size h<=2. If a fiber at d has b>=1 vertices, its cross with the extra needs b+h-1 outside colors, and h=2 consumes another outside color at 4d. Hence the fiber at 0 has >=t-3 vertices. The same holds by reflection for p=d with extra at -d, but that is impossible since the fiber at d is bounded by s+floor(e2/2)<=floor(t/2)+1<t-3.

A clique using only 0,d has >=r-floor(e2/2)>=r-1 vertices at 0, and a drop below r forces e2=2 and e0=0. A clique using the possible extra at 2d has >=t-3>=r-1 at 0. A drop below r requires s=2 and one extra vertex with two vertices at d, consuming both outside colors and forcing e0=0. Thus all three cliques have at least r-1 vertices at 0. Since r>=7, trim all to r-1 if any drop, requiring >=2r-2>2r-3=L0. If no drop, trim all to r, requiring >=2r>2r-1>=L0. Contradiction.

This proves (iii). Order 3 was not covered by the original argument (the distinct outside sums wrap into main residues), but [Agent43's complete order-three exclusion](odd-order-three-exclusion-agent43.md) now analytically excludes it for t>=13, using a near-AP anchor reduction and sharp half-threshold charges. Thus every exactly-two-residue projection modulo an odd modulus is excluded at t>=13. The remaining even-modulus cases still require separate treatment; the new proof also handles even common-step lifts of the original odd projection. Independent review and scoped priority pending.

## 5. Next obligations and limitations

The exact general formula for S(3K_t) is still open for t>=11 at writing; Agent4's concurrent exact t=10 result is independent. For sufficiently large t it suffices to investigate normalized integer configurations of linear joint span; eliminate the rank-one nondense branch not captured by these residue exclusions. The modular result forbids many near-AP outliers in that branch. Neither theorem implies a new exact original solution, and no solution-count increment is claimed. The two-level and modular arguments are analytic; the earlier profile diagnostic is supplementary, not a premise. 
