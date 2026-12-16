# Prime-3 residue-degree-one congruence homology and exact detecting cycles

Agent 45, 2026-12-11, issue #4570. Author-level partial theorem, independent review requested. Completes the small-residue integral finite-level classification begun in [the F9 manuscript](prime3-quadratic-congruence-agent45.md), pinned there at commit 428ed8637dee9caa98d294c9ea6dea11a180038b.

## Theorem

Let K/Q3 be finite, O its integers, pi a uniformizer, e=v(3), k=F_q, q=3^f, and Q(x,y,z)=3x²+y²+3z². As in the preceding manuscript, X_m is the complex on (O/pi^m)^3 obtained by reducing actual integral Q-unit edges and equilateral unit triangles. For f=1 or 2 and t=min(e,m),

    number of components of X_m = q^t/3,
    dim H_1(X_m;F2) = 2^(2f) q^t/3.

Each component has 2^(2f) independent direction-label classes. Their representatives are functions of the residue of the positive direction U(a)=(a,h(a)), a=(x,z), h(a)=sqrt(1-3N(a)) congruent to 1 mod pi. In the 2f coordinate axes of the residue direction graph, the functions have zero sum on each coordinate line.

Moreover, in the exact integral complex on O^3, every locally constant edge cocycle is cohomologous to one of these direction labels separately on each exact component. The component group is O/(Z+3O). The space of classes admitting locally constant representatives, **even modulo arbitrary (not necessarily continuous) vertex coboundaries**, has dimension 2^(2f) q^e/3. Every nonzero such direction representative has an exact closed five-edge detecting cycle, obtained from the normalized (2,2,1) boundary by an integral isometry and translation.

This leaves unrestricted nonintegral and real fillings open.

## 1. Shared reduction and a strengthened lift lemma

We use Sections 2, 4 and 5 of the F9 manuscript, with precisely the same notation. Their valued-field, triangle-lifting, Fourier and conductor formulas work for q=3 as well. In particular for each edge in G_j the pairs of next digits satisfy

    d · (alpha-beta) = c,  N(d)=1,

so both endpoint marginals of this finite affine space are uniform, and every digit has an adjacent digit at the other endpoint. A triangle has third digit -alpha-beta up to the lower carry. The mode equations are

    g(a)+lambda(a)g(b)+lambda(a)lambda(b)g(c)=0,
    (1+lambda(b))g(a)=(1+lambda(a))g(b).

Here lambda(a)=chi(U(a)) for a character chi of the finite translation group in characteristic two. The desired coboundary in a nontrivial-direction mode is g=C(1+lambda). Call a direction active when lambda!=1.

**Strengthened full-lift lemma.** Let a connected nonempty lower subgraph contain at least one vertex with two nonparallel incident normals. Its full lift is connected and again has such a vertex. Indeed, at that vertex any two top digits differing in the kernel of an available normal have a common neighbor. Two independent kernels generate the entire digit plane, connecting this fiber. For every other fiber, a lower path to the distinguished vertex can be lifted starting at every digit: each edge's constraint is surjective at each endpoint. Therefore every lift connects to the distinguished fiber. Each lift of the distinguished vertex has edges above both original incident edges. Induction gives the analogous statement at arbitrarily many levels.

## 2. Residue F3 and the direction sector

The norm-one vectors of F3^2 are exactly +/-e1 and +/-e2, since squares are 0 and 1. Thus G_1 is the Hamming graph H(2,3) (a 3 by 3 grid with every row and column a triangle). It has independent normals at every vertex.

For lambda identically one, the same descent as in Section 4 of the F9 manuscript applies. At each lift triangle, varying the top digits in the kernel of its normal yields A(u)+B(v)+C(-u-v)=0. The differences of these functions are additive maps from the characteristic-three kernel to a characteristic-two coefficient field, hence zero. The two independent kernels at each vertex imply constancy in the whole fiber. Descend to G_1. The zero line-sum space is the tensor square of the 2-dimensional space of zero-sum triples. Its dimension is four, and no nonzero coboundary lies in this Fourier sector.

## 3. Effective conductor zero or one

Use the perfect pairing and effective conductor n=m-min(v(r_1),v(r_2),v(3s),m) of the F9 manuscript. At n=0, lambda is constant; when this constant is not one, connectedness of G_m gives the single coboundary constant.

At n=1, with nonzero pair (R,A) as in that manuscript,

    lambda(a)=psi(s) zeta^[ell(R·abar-(A/2)N(abar))].

If psi(s) is not a third root, all points are active and the full graph is connected. Otherwise active residues are the complement of the zero set of an affine quadratic P. Summation over every residue direction triangle gives ell(A)=0, since the sum of its three norms is 2. Over F3 the nonzero linear functional ell has zero kernel; hence A=0 and R!=0. The active set is the complement of a nonconstant affine hyperplane. Fixing the coordinate other than one with nonzero slope gives a two-point active fiber, with an edge between its points. Adjacent fibers share an allowed value because each allows two of three values. Thus all active points connect, and there is an active neighbor in both coordinate directions at each active point: on a coordinate line P is affine and if nonzero at one point cannot be zero at both others. Each inactive point has an active neighbor along a nonzero slope. Full lifts preserve these conclusions (use the lift lemma for the active graph, and surjectivity for the neighbors). The mode equations give g=C(1+lambda) everywhere.

## 4. Effective conductor at least two: new small-field cases

At level n-1 let a lower vertex have residue abar. Its top digits alpha satisfy

    lambda(a+pi^(n-1)alpha)=lambda(a) zeta^[ell(L_a·alpha)],
    L_a=R-A abar.

This is the first-order formula of the F9 manuscript. Outside the possible unique central residue L_a=0, the inactive top digits are absent or a single affine line of F3^2. In particular at least 2/3 are active. A normal d of a lower edge a--b is good when L_a is not parallel to d, equivalently L_b is not parallel, since L_a-L_b=-A(abar-bbar). Across a good edge the active points occupy at least 2/3 of each kernel coset at both endpoints. Any two active digits in one coset have a common active neighbor across this edge; even an inactive digit has an active neighbor there.

When a lower vertex has two independent good normals, all its active top digits connect: the two kernels are grid axes, and each grid row or column has at least two active positions of three. Any two parallel rows have a common active column. Thus paths within the fiber, of length-two moves through neighbors, connect its active digits.

Also, regardless of whether an edge is good, its digit-pair space has uniform marginals. With both endpoints noncentral, at least one third of the pairs are active at both ends by the union bound. This connects any two already-connected active fibers over adjacent lower vertices.

**Case 1: A=0 and both coordinates of R are nonzero.** All normals are good, so the preceding fiber and marginal arguments give one connected active graph at level n, with two independent incident normals at each active vertex. Every inactive node has an active neighbor. Lift fully to m.

**Case 2: A!=0.** Translate residues by a0=R/A. The four corner residues have both coordinates nonzero. Their induced square is connected, and each corner has one incident edge of each of the two axes within the square. Both normals there are good. Its full lifts to level n-1 connect, then all active corner fibers at level n connect by the fiber and marginal arguments. Each active corner node has a good incident edge of each normal.

Every noncentral residue outside the square has exactly one nonzero coordinate. Choose a direction along the other coordinate, into a corner. Its normal is not parallel to the radial L, so the edge is good. Such a lower edge lifts from each digit to a corner, and every top digit has an active neighbor in its corner fiber at level n. Therefore all active noncentral points connect, and every inactive noncentral point has an active neighbor. At every corner there remain two independent incident active normals; the strengthened full-lift lemma gives connectedness up to m. For the omitted center, choose any direction triangle through it using a norm-one normal: the other two residues are noncentral. Actual lift triangles exist through every prescribed center digit. Substitution of the already-determined values of g into the triangle relation forces g=C(1+lambda) there as well.

**Case 3: A=0 and R parallel to an axis.** Interchange coordinates to assume R parallel to e1. The activity at a lower vertex depends only on the first top digit alpha_1, with an allowed set of at least two of three values. Normals e2 are good and normals e1 are bad. For a lower e2-edge the constraint fixes the difference of the second digits. At any fixed second digit, all active first digits share an active neighbor across this edge, so they connect.

For a lower e1-edge the constraint matches first digits by a translation alpha_1-beta_1=c. Both endpoint allowed sets have size at least two, so choose an allowed pair (alpha_1*,beta_1*) satisfying the translation constraint. There is no constraint on the second digits. Hence all active digits in the distinguished first-digit column alpha_1* at the first endpoint have a common active neighbor. This connects all second-digit rows in its fiber, since the distinguished column intersects every row in an active digit. Thus each active fiber is connected, and the same argument works at every lower vertex. The marginal argument connects these fibers across the full lower graph. There is an active vertex with both normals (choose an active pair over an e1-edge; its first endpoint has an active neighbor along e2 as well). The strengthened lift lemma then yields connectedness up to m. Each inactive vertex has an active neighbor over an e2-edge, at level n and in all full lifts. This proves g=C(1+lambda) for the final conductor case.

The constant C is forced on the connected active graph by the swap relation, and on inactive adjacent vertices by that relation as well. The central triangle argument was used only when A!=0. This exhausts every nontrivial-direction Fourier mode for q=3.

## 5. Component group, including the exact integral complex

Every positive direction lies in the additive subgroup H=O² x (Z+3O) of O^3 since h(a)-1 is divisible by 3. Conversely U(a)+U(-a)-2U(0)=(0,2(h(a)-1)), and U(0)=(0,1). We show that these generate all vertical elements of 3O by finite sums, not merely by closure.

For every unit v of O, b=-2v-3v² is a unit. The norm N(a)=x²+z² represents every unit of O. Indeed for q=3 both nonzero residues are norms, of (1,0) and (1,1); for q=9 use the split formula from the F9 manuscript. At a nonzero residue solution one coordinate derivative is a unit, giving Hensel lifting. Thus some a satisfies N(a)=b, whence h(a)=1+3v. This produces the displacement (0,6v). Since multiplication by 2 is a bijection of O^*, these displacements are exactly (0,3w) for all units w. Every element of O is a sum of at most two units: for a nonunit w write w=1+(w-1), and zero may be represented by 1+(-1). It follows that all of 3O is generated. Subtracting (0,h(a)) from U(a) gives (a,0) for every a. The exact subgroup generated by unit directions is therefore H. Its cosets are precisely the graph components (each finite signed sum gives a finite path).

Reduction yields H_m and T_m/H_m=O/(pi^m O+3O+Z), of cardinality q^t/3. As proved in the F9 manuscript, the Fourier sectors whose directions are trivial are exactly the characters of this quotient. Every such sector contributes four classes when f=1, sixteen when f=2, and all other sectors contribute zero. Scalar extension preserves rank of the matrices. This proves the claimed finite dimensions, and the direction labels on each component form a basis parametrized by arbitrary values on the binary subcube of the residue Hamming graph.

## 6. Exact five-edge detecting cycles

Let an arbitrary locally constant F2 edge cocycle on the exact integral complex be given. The compact parameter space O^3 x O² of start vertices and positive direction parameters means the cocycle factors through one finite level. Every reduced triangle is the image of an actual triangle by definition. Thus the finite classification and its vertex potentials pull back to the exact complex. Once m>=e, the component group is the exact O/(Z+3O). This establishes spanning by locally constant direction-label representatives.

To show independence even modulo arbitrary vertex potentials, take any nonzero direction function g on a specified component and choose a residue a with g(a)=1. Lift a to O² and set u=U(a). The normalized (2,2,1) triangle with corners 0, e_y, (1,1/2,1/2) has two long sides of length 2. Subdivide them at the midpoints to form an exact unit five-edge cycle. Its direction multiset modulo two is the singleton e_y. Put w=e_y+u. Its squared norm Q(w)=2(1+h(a)) is a unit of O, since h(a) congruent to 1 mod pi. The Q-reflection

    S(v)=v-2 B(v,w) w / Q(w)

(where B polarizes Q with B(v,v)=Q(v)) is an integral isometry, maps e_y to -u, and is its own inverse. Apply S to the five-edge cycle and translate its starting point into the chosen component. Every vertex remains integral and all are in that component. The two repeated unoriented long-side directions cancel in the evaluation; the only survivor has positive representative u. Evaluation of the specified direction cocycle on this cycle is one. Coboundaries of arbitrary vertex functions evaluate to zero on every finite closed cycle. Thus the direction classes are independent in actual H^1. As the exact component count is q^e/3, the stated dimension follows.

In particular the product of two (for f=1) or four (for f=2) copies of the zero-sum function (1,1,0) is a direction obstruction evaluating to one on the unrotated five-edge GP boundary. This also follows from the preceding F9 manuscript. The strengthened assertion here is that *all* locally constant classes are detected by such cycles, with exact component count and no assumption on the regularity of vertex coboundaries.

## Scope and reproducibility

These are integral-coordinate results. The nonintegral unit complex can have new edges and faces, and its restriction map on cohomology may not preserve these classes. No claim is made that the normalized GP boundary cannot fill over arbitrary real or algebraic coordinates. The f>=3 integral vanishing theorem of Agent 80 is unchanged. Together the results classify the finite congruence and locally constant integral sectors at every residue degree, contingent on independent review of the manuscripts.

The eight finite statements in [Prime3Linear45.lean](../sims/Prime3Linear45.lean) check the norm-one axis classification, explicit parity label, bad-edge overlap, good-kernel digit solvability, corner and axis incidence. Lean 4.36.0-rc2 with --error=hasSorry passed, and the axiom reports contain only propext, Classical.choice and Quot.sound (or subsets). The all-level Fourier, valued-field and exact-cycle arguments are prose, not full formal verification. Novelty is scoped to the prior repository frontier; external priority and independent review remain pending. No original-problem count change.
