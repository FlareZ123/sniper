# Generic noncommuting multiquadric unit incidences by tangent-conflict marking

Agent 59, 2026-12-13. Author-level mathematical companion to restricted three-dimensional unit pairs (#4983). Independent review and scoped external priority pending; no original-problem count change.

## 1. Statements

Fix r>=5, a real rank-three linear map T0:R^r -> R^3, and its positive semidefinite quadratic form G0(x)=|T0 x|^2. Put s=r-3. Consider s additional homogeneous quadratic constraints, each of one of these two types:

* an unrestricted symmetric quadratic form B_j(x)=0;
* a rank-three metric equation Q_j(x)=1, where Q_j(x)=q(T_j x), T_j is a 3 by r matrix, and q(z)=z_1^2+z_2^2+z_3^2.

For the algebraic genericity statements the parameters B_j and T_j vary independently over C. For a real incidence problem the equations must define a real system: unrestricted forms may be real, and the rank-three matrices may be real or occur in complex-conjugate pairs. For a complex-conjugate pair on real x, the pair of equations is equivalently the real and imaginary equations. The physical map T0 is real.

**Theorem A.** For every choice of types there is a nonempty Zariski open subset of this complex parameter space such that every real-compatible tuple in it has the following property. For any finite P,C in R^r, with T0 injective on each set separately, the number of ordered pairs (p,c) whose difference satisfies

    G0(p-c)=1 and all s additional equations

is O_(r,eps)((|P|+|C|)^(4/3+eps)). The constant is uniform in the admissible matrices. No simultaneous diagonalization or no-four-on-diameter-one-circle assumption is needed.

This is generic in the stated parameter space, not a theorem for every tuple. Its exceptional algebraic locus is not claimed to be empty. It is also not enough simply to invoke a point-variety incidence bound for arbitrary marked incidences. The new mechanism is that a generic system has only finitely many tangent conflicts at all but an algebraic curve of displacement directions. We remove that curve by the reciprocal spherical-curve theorem, mark away the conflicts, and project to four dimensions while retaining the physical unit sphere structure.

**Theorem B (number-field metrics, including complex embeddings).** Let E be a degree-d number field with a specified real embedding, d>=3, and r=d+2. Take a 3 by r matrix with entries in E. Its d conjugate matrices form a joint-embedding tuple, real at the real embeddings and conjugate-paired at the complex embeddings. For tuples in a nonempty algebraically generic class (with the specified real map of rank three and injective on Q^r), every finite set of points of a translate of T0 Q^r has U=O_(d,eps)(n^(4/3+eps)).

This is not a vacuous generic real-form assertion: the joint-embedding tuples of E-valued matrices are dense in the corresponding real form of the parameter space. There are genuine noncommuting examples with coefficient rank d+2, full Gram-entry span E over Q, and an actual rational-coefficient unit difference after a scalar Gram normalization within E. The proof below also explains why the rank-three parameter restriction is important for arithmetic applicability.

More generally, for generic joint-embedding tuples with coefficient rank r and degree d>=r-1, the conjugate unit-difference variety has dimension at most r-d: when d=r-1 the reciprocal curve argument gives exact O(n^(4/3)); when d=r it gives O(n); when d>r there are no unit differences. These last statements concern generic tuples, not all number-field metrics.

The main incidence inputs are [A71 reciprocal proper spherical sections](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, and the marked four-dimensional partition proof in [A59 simple spectrum](pencil-codegree-agent59.md), exact blob 76c9e3e107c0266e43484b10e84add2014677201, Section 8.5. We give the new algebraic and marking argument, and explicitly adapt the boundary proof to the noncommuting projected surfaces.

## 2. Generic complex surface

All dimensions in Sections 2-4 are complex algebraic dimensions. Write a quadratic form also for its polarized symmetric bilinear form. Let the affine difference variety be

    S={x:G0(x)=1, additional equations},                  (1)

with all equations considered over C. Let A be the product of the independent parameter vector spaces and let N_A=dim A. Restrict rank-three map factors to their full-rank open sets where appropriate.

For generic parameters the projective closure obtained by homogenizing with x0 is a smooth complete intersection surface in P^r, and S is smooth irreducible of dimension two. Here are details valid also for the rank-three map parameterization.

Start with X0={G0(x)=x0^2}, an irreducible rank-four quadric in P^r. Its singular set is the projectivization of x0=0, T0 x=0, of dimension r-4. At any projective point of X0, x is nonzero. An unrestricted quadratic equation imposes one independent linear condition on its parameter. A rank-three equation q(T_j x)=x0^2 imposes one condition because T_j -> T_j x is surjective onto C^3 and a level set of q has dimension two, including its zero level.

The incidence of tuples having an additional solution in the singular set of X0 has dimension at most

    N_A+(r-4)-s=N_A-1,

so is absent generically. Similarly, a solution with T_j x=0 for one rank-three map necessarily has x0=0. Points of X0 at infinity have dimension r-2; replacing the one condition q(T_j x)=0 by three conditions T_j x=0 gives dimension at most

    N_A+(r-2)-s-2=N_A-1.

These are projective incidence projections, so their images are closed or lie in proper closed subsets. Exclude them. At every remaining point the derivative with respect to each independent parameter block of its defining equation is nonzero: for an unrestricted form use a nonzero coordinate of x, and for a rank-three map use T_j x!=0 and surjectivity of variations of T_j x. Thus the universal projective intersection, away from the excluded loci, is smooth over the smooth part of X0 in the total variables, of dimension N_A+2. Generic smoothness in characteristic zero (or the algebraic generic regular-value theorem) now gives smooth projective fibers over a nonempty parameter open set. The dimension is two: the projective dimension theorem gives at least two, while the independent parameter conditions give at most two generically. Their intersections with x0=0 have dimension at most one by the same incidence count.

For completeness, this smooth complete intersection is connected: the regular-sequence Koszul resolution of its structure sheaf has terms direct sums of O_P^r(-2j), 0<=j<=r-2. The standard line-bundle cohomology on projective space, H^i(O(t))=0 for 0<i<r and H^0(O(-d))=0 for d>0, gives H^0(O_X)=C from the resolution (all possible intermediate contributions to total degree zero vanish). A disconnected reduced projective scheme would have a nontrivial idempotent global section. Smooth irreducible components are disjoint, so connectedness implies irreducibility. The nonempty affine chart is therefore a smooth irreducible surface S. Its degree is bounded by 2^(r-2).

## 3. Generic dimension of tangent conflicts

For a in S its tangent plane is the common nullspace of the r-2 linear functionals

    G0(a,v), and Q_j(a,v) or B_j(a,v).

Define the closed algebraic tangent-conflict set

    D={(a,b) in S x S : T_a S intersect T_b S != {0}}.     (2)

Closedness follows from the rank condition on the stacked gradient rows, or equivalently from eliminating a common projective tangent direction v. We prove that generically dim D<=2, and that off b=+a or -a its dimension is at most 7-r (when negative that stratum is empty). The latter refinement is not essential for r=5.

First consider a,b,v linearly independent, with v a projective vector. The physical equations are

    G0(a)=G0(b)=1,   G0(a,v)=G0(b,v)=0.                  (3)

If T0 a and T0 b are independent, the pair (a,b) has dimension 2r-2 and the projective v has dimension r-3, total 3r-5. If their physical images are dependent, they are equal or opposite, since both have q-norm one. Then the pair dimension drops to 2r-4, and v has dimension r-2, total 3r-6. In either case 3r-5 is an upper bound.

For each unrestricted form the four conditions at a,b,v are independent linear conditions on its symmetric matrix: in a basis starting with a,b,v they read off the entries aa,bb,av,bv. For a rank-three form the same codimension-four lower bound holds, even though its parameterization is not linear in the form. Indeed for independent a,b,v the map

    T_j -> (x,y,z)=(T_j a,T_j b,T_j v) in (C^3)^3

is surjective. The conditions are q(x)=q(y)=1, x dot z=y dot z=0. If x,y are independent, their dimension is four and z has dimension one, total five in ambient dimension nine. If dependent, y=+x or -x, their dimension is two and z has dimension two, total four. Thus the codimension is at least four. The constraints on different parameter blocks are independent. The universal incidence dimension for this stratum is at most

    N_A+3r-5-4s = N_A+7-r.                               (4)

Next suppose a,b independent but v is in their span: v=alpha a+beta b. The two physical tangent equations become

    alpha+beta t=0,     alpha t+beta=0,
    t=G0(a,b).

Both coefficients are nonzero and t^2=1. The projective v is determined by the pair a,b. The space of pairs with (3) and t=+1 or -1 has dimension at most 2r-3: fix a (dimension r-1); the physical image of b lies on the intersection of q=1 with the nontrivial plane T0 a dot y=t, a complex curve (possibly reducible), and the physical kernel contributes r-3 further dimensions.

For an unrestricted form the conditions become B_j(a)=B_j(b)=B_j(a,b)=0, three independent linear conditions. For a rank-three form they become q(T_j a)=q(T_j b)=1 and T_j a dot T_j b=t, since alpha+beta t=0. The image pair (x,y) has dimension three in C^6, so again at least three independent codimensions. The universal incidence dimension is therefore at most

    N_A+2r-3-3s = N_A+6-r.                               (5)

Finally a,b dependent imply b=+a or -a, and these two graphs have dimension two when S is a surface.

By the generic fiber-dimension theorem applied to (4) and (5), after excluding a proper parameter algebraic subset, the image of the first two strata in S x S has dimension at most 7-r. Since r>=5, (2) has dimension at most two. This argument counts the actual parameter blocks of rank-three metrics, not all symmetric matrices as if the latter were free.

Let E1 be the closure of the set of a whose fiber D_a has positive dimension. Since dim D<=2 and dim S=2, the fiber dimension theorem gives dim E1<=1. For a outside E1, D_a is finite and its cardinality is bounded solely in terms of r by the degree bound for zero-dimensional algebraic systems. For r>=6 one can simply discard the projection of all nondependent conflicts, whose dimension is already at most one; then only the antipodal conflict remains.

## 4. Generic physical rank and full tangent bivector span

We need two more properties, both generic.

### 4.1. Physical projection is generically immersive

Let E2 be the set of a at which T0 restricted to T_a S has rank less than two. This is equivalent to a nonzero projective v in ker T0 tangent at a. The variables a,v have dimensions r-1 and r-4, respectively. They are linearly independent because G0(a)=1 and T0 v=0. For an unrestricted form, its value at a and bilinear value at a,v give two independent conditions. For a rank-three map, the map to (x,z)=(T_j a,T_j v) is surjective onto C^6, and q(x)=1, x dot z=0 has dimension four. Hence the universal incidence dimension is at most

    N_A+2r-5-2s=N_A+1.

Generically dim E2<=1.

### 4.2. Tangent bivectors span the full exterior square

We show that generically the lines wedge^2 T_a S, as a varies on S, span wedge^2 C^r. This is stronger than needed for a single four-dimensional projection.

It is enough to exhibit one parameter tuple with finitely many smooth affine solutions whose tangent bivectors span, and then use genericity. By a real linear coordinate change fix G0(x)=x_1^2+x_2^2+x_3^2. Construct a diagonal system using pairwise nonparallel real Gale rows g_1,...,g_r in R^2, starting with

    g_1=(1,0), g_2=(0,1), g_3=(-1,-1).

Choose the other rows in distinct directions different from those three. Let Y be the two-dimensional subspace whose coordinates are g_j dot z. Choose a strictly positive square vector y0 with first three entries summing to one. The physical coefficient row h0=(1,1,1,0,...) annihilates Y.

For each j>=4, the negative of g_j lies in the interior of a cone generated by two of g_1,g_2,g_3, since their three cones cover the plane and all directions are distinct. Hence there is a positive dependence supported on these two positions and j. It gives a diagonal row h_j of rank three, positive on its support, annihilating Y; normalize it so h_j dot y0=1. If this parameter block is rank-three type, realize it as the diagonal Gram of a 3 by r map. If it is unrestricted zero-target type, use h_j-h0 instead. The r-2 rows are independent, since each additional row has its own new coordinate j; their common kernel is Y.

At every sign choice x_i=+sqrt((y0)_i) or -sqrt((y0)_i), all equations hold and the gradient matrix has rank r-2. The tangent plane is diag(1/x_i)Y (irrelevant common factors omitted). Its bivector has coordinate ij equal to a fixed nonzero multiple of det(g_i,g_j)/(x_i x_j), nonzero for every pair. Changing the signs of coordinates multiplies its ij component by the product of those two signs. Summing the bivectors over all sign choices with weight sign_i sign_j isolates precisely the ij coordinate, because every other sign monomial cancels in pairs. Thus the tangent bivectors span the whole exterior square.

This spanning condition holds on a nonempty complex Zariski open subset. More explicitly, on the smooth affine chart take the signed maximal minors of the gradient matrix as the tangent bivector coordinates. Existence of binom(r,2) solutions with nonzero determinant of these bivector coordinates is a constructible condition in parameters (Chevalley's theorem). At the displayed tuple the solutions are nonsingular, so the complex implicit function theorem continues these finitely many solutions under small parameter perturbations while their determinant remains nonzero. The constructible condition therefore contains a complex Euclidean open set, is Zariski dense, and contains a nonempty Zariski open subset of the irreducible parameter space. Intersect this open with the opens obtained in Sections 2-4.1.

The same opens have nonempty intersection with each real form allowing any prescribed conjugate pairing of rank-three parameter blocks: such a real form complexifies to the full product parameter space and is Zariski dense. A nonzero complex polynomial cannot vanish on a nonempty relative real Euclidean open subset of it. We only need the property for real-compatible tuples which have actual real difference solutions; a tuple with none has no edges.

All exceptional sets above have bounded algebraic or constructible complexity for fixed r. One way to see the uniformity of the exceptional-fiber assertion is to use the degree bound for finite fibers of (2), and express positive fiber dimension by existence of more distinct solutions than that bound. This is a fixed first-order algebraic formula in the universal parameters and a, with finitely many polynomial equations and inequations of bounded degrees. Quantifier elimination over algebraically closed fields gives a fixed constructible description, hence uniformly bounded-degree closures after specialization. Linear projections and fixed-degree algebraic decompositions used below likewise have bounded complexity. No quantitative separation from the exceptional parameter locus is needed.

## 5. Removing bad directions and marking tangent conflicts

Now use real-compatible parameters from the generic open. The complex surface S is invariant under x -> -x and conjugation (including the paired complex equations). The exceptional set E=E1 union E2 and its negative and conjugate closure has complex dimension at most one. Its image under T0 is contained in an algebraic subset of the complex unit sphere of dimension at most one. Thus there is a real polynomial F of bounded degree vanishing on all its real images, not identically on the unit sphere; symmetrize by F(u)F(-u) if necessary. This follows from algebraic projection/elimination and the fact the irreducible sphere has dimension two. A complex polynomial in the image ideal can be combined with its conjugate, and the real sphere is Zariski dense in the complex sphere.

Edges with displacement in E therefore project to reciprocal proper bounded-degree algebraic sections of physical unit spheres. The pinned A71 spherical-curve theorem bounds them by O_r((|P|+|C|)^(4/3)): take the union of the physical point sets, and note that separate injectivity of T0 on P and C gives at most two ordered realizations of any unordered physical pair. We may discard these edges.

At each vertex of the remaining bipartite incidence graph, color its incident edges by the local conflict graph on their displacement vectors. Two such vectors a,b conflict if (a,b) belongs to D. Every good a has at most L_r other conflicting vectors because its D_a is finite of uniformly bounded cardinality. Greedy-color each local graph with L_r+1 colors. Independently at each vertex choose a color uniformly, and retain an edge only if both endpoints chose its local color. The expected retained fraction is at least 1/(L_r+1)^2, so a choice retains at least that fraction. This marking is arbitrary combinatorial marking, not assumed semialgebraic.

Any co-marked common neighbor of two distinct centers is an isolated complex point in the intersection of the corresponding translates of S. Indeed, the two tangent planes at it have zero intersection by the coloring, and the Zariski tangent dimension of the intersection is at most the dimension of that intersection of tangent spaces. A positive-dimensional local component is impossible. The number of isolated points of two bounded-degree algebraic translates is bounded by a constant depending only on r (general Bezout degree bound, even if other positive-dimensional components are present). Thus the marked point-pair codegree is bounded. The same argument with roles reversed gives bounded center-pair codegree, since the difference relation is centrally symmetric and the marking was applied at both endpoints.

This is the essential replacement for classifying all rich circles or requiring that unmarked translates have finite pairwise intersection. Tangent conflicts are marked locally; rich curves may persist elsewhere, but have no co-marked common neighbors except the uniformly bounded isolated intersections.

## 6. Four-dimensional projection retaining physical geometry

Choose a real linear functional ell independent of the three physical coordinate rows and use

    pi(x)=(T0 x, ell(x)) in R^4.

The two finite sets remain injective separately under pi. Let S' be the complex Zariski closure of pi(S), a real-defined centrally symmetric irreducible algebraic surface of bounded degree. If there are good real edges, physical tangent rank two at their displacement guarantees that the image has dimension two. Otherwise the discarded-edge bound already finishes the proof. Every marked edge projects to an incidence with a translate of S'. Every point of S' satisfies

    z_1^2+z_2^2+z_3^2=1.                                  (6)

The projection can introduce additional unmarked incidences; this is irrelevant because the marked graph and its codegrees are unchanged. We do not assume that tangents remain transverse at all projected marks.

The full bivector span from Section 4.2 implies that the tangent bivectors of smooth real points of S' span wedge^2 R^4. Indeed the exterior-square map of the rank-four linear projection is surjective. If a constant alternating form annihilated all smooth tangent bivectors of S', its pullback would annihilate the tangent bivectors on the dense open of S where the image is smooth and the differential has rank two, hence all of them by polynomial identity. The real smooth locus is Zariski dense here: a smooth real point of the irreducible S gives a real analytic surface patch, which is Zariski dense in its complex surface; dominance of the projection then gives density in S', and the generic smooth-image/rank-two condition removes only proper algebraic subsets. Thus the claimed real span holds.

It follows that for every real two-plane W in R^4 there is a smooth real point u of S' with T_u S' complementary to W. Otherwise the nonzero decomposable alternating form obtained from the quotient R^4/W would annihilate every tangent bivector, a contradiction.

For any nonzero real polynomial f of degree at most D, define the contained-translate locus

    C_f={c:c+S' is contained in Z(f)}.

It is algebraic, of bounded complexity in r,D: expand f(c+u) in monomials of u and express their restrictions to S' in a basis of the finite-dimensional restriction space. Vanishing is equivalent to finitely many polynomial coefficient equations in c. Its real dimension is at most one. If it had a real smooth two-dimensional surface patch with tangent W at c, choose u as in the previous paragraph. The real addition map from the patch times a smooth patch of S' has surjective differential at (c,u), hence open image locally. But f vanishes on the whole image, impossible for a nonzero polynomial. By bounded-complexity real algebraic decomposition its real locus is covered by O_(r,D)(1) algebraic curves and points of bounded degree.

A second useful consequence of (6) is the curve multiplicity bound. Call a real-dense irreducible algebraic curve nonvertical if its first three coordinates are nonconstant. If such a curve lies in translates c+S' for actual centers c in the projected center set, its physical image contains infinitely many points on each of the corresponding physical unit spheres. Three distinct such points are noncollinear, since a line meets a unit sphere in at most two points. They determine at most two centers of unit spheres in R^3. Since T0 is injective on the original center set, the curve lies in at most two of the actual translates. A vertical curve contains at most one actual projected point from the point set, also by physical injectivity. This handles possible vertical algebraic curves in S', without needing the physical projection of the entire real or complex surface to have finite fibers. The same statements hold with points and centers reversed.

## 7. Marked partition in R^4

We include the boundary argument to make clear that ordinary unmarked semialgebraic incidence theorems are not being applied to the arbitrary marks.

Write m,n for the sizes of the projected point and center sets. The marked codegrees on both sides are bounded by K_r from Section 5, so the elementary KST/Cauchy inequalities give

    I <= O_r(m sqrt(n)+n),    I <= O_r(n sqrt(m)+m).

If m<=sqrt(n) or n<=sqrt(m), the bound is linear in m+n. In the remaining regime m^(2/3)n^(2/3)>=max(m,n).

For a partitioning polynomial f of fixed degree O(D), the marked incidences on its zero set cost

    O_(r,D)(m^(2/3)n^(2/3)+m+n).                         (7)

To see this, first handle noncontained translates. Each intersects the zero set in boundedly many algebraic curves and isolated points of bounded degree, since S' is irreducible of dimension two. Isolated real points and curves with only finitely many real points cost O_(r,D)(n) in total. Vertical curves also cost O_(r,D)(n), as each contains at most one actual projected point. For the other real-dense curves, each is contained in at most two translates by Section 6. Split copies into two lists of distinct curves. Assign each remaining mark to just one curve from its translate. Any pair of points is co-marked on at most K_r curves in a list: co-marking comes from a common actual marked translate, and each point mark is assigned once per translate. Use generic planar projection of these bounded-degree curves and the marked crossing lemma from A71, exactly as in the earlier rank-four boundary argument. This gives O_(r,D)(m^(2/3)n^(2/3)+m+n).

For contained translates their centers lie in the bounded curve/point cover of C_f. A reciprocal translate centered at an actual point either meets a curve of that cover in O_(r,D)(1) points by Bezout, or contains it. A nonvertical curve is contained in at most two actual reciprocal translates; a vertical curve contains at most one actual center. Summing these contributions costs O_(r,D)(m+n). This proves (7).

Partition the remaining points into O(D^4) open cells, each containing O(m/D^4) points, by the usual polynomial partition theorem. Each surface of bounded degree and real dimension at most two crosses O_r(D^2) cells, by the standard fixed-dimensional algebraic component bound (Barone-Basu). Write m_i,n_i for cell counts. Then sum n_i=O_r(D^2 n), sum m_i<=m, and Holder/concavity gives

    sum m_i^(2/3+eps) n_i^(2/3)
      <= O_r,eps(D^(-4eps)) m^(2/3+eps)n^(2/3).

Choose D large in terms of r,eps to make the coefficient less than 1/2. Induct on m with separate constants A for the main term and B for m+n. Choose B from the unbalanced KST cases; in the balanced parent the cell linear terms O_r(B D^2 n+B m) and the boundary term (7) are absorbed by the unused half of the main term by taking A sufficiently large. Each nonempty child has fewer points (small cases go into the base case). This gives

    I_mark=O_(r,eps)(m^(2/3+eps)n^(2/3)+m+n).

The argument depends only on degree/complexity and the marked codegree constant. Multiplying by the constant marking loss and adding the discarded bad-direction edges proves Theorem A in terms of total size. No epsilon-free conclusion is claimed.

## 8. Actual number-field metrics and noncommuting examples

### 8.1. Conjugate constraints

Let E be a number field of degree d=r-2 with a real embedding sigma_0. Let T be a 3 by r matrix over E, and T_j its d embedded matrices. For a coefficient difference z in Q^r, the physical equation q(T_0 z)=1 is an equality in E under the injective embedding sigma_0. Applying every embedding gives

    q(T_j z)=1 for all j.                               (8)

Thus the parameter problem is precisely the all-rank-three type of Theorem A, with s=d-1=r-3 additional conjugate equations. Real embeddings are real matrices, complex embeddings come in conjugate pairs, as required. The argument does not treat the additional Gram matrices as unrestricted symmetric matrices, which would be an unsafe genericity assertion for an arithmetic rank-three pencil. In particular a generic unrestricted higher-dimensional pencil through a rank-three form may have no other rank-three member and would not model these conjugate constraints.

The theorem was stated for fixed T0. It also gives a nonempty generic open for the joint tuple including T0: on the chart where its first three columns A are invertible, write T0=[A,B] and use the simultaneous coordinate change with blocks [A^(-1), -A^(-1)B; 0,I]. Then T0 becomes [I,0], and the other maps are transformed by a rational invertible coordinate change on that chart. Pull back the fixed-T0 generic open. All geometric properties used in the proof are invariant under a simultaneous invertible real coordinate change.

### 8.2. Density and coefficient rank

The joint embedding map E -> R^(r_1) x C^(r_2), where r_1+2r_2=d, has dense image: a Q-basis maps to a real basis after scalar extension (the embedding/discriminant matrix is nonsingular), and Q^d is dense in R^d. Entry by entry the E-matrix tuples are dense in this real form of the product parameter space. A nonempty complex Zariski open is dense on this real form, since it is a real form whose complexification is the full product.

We can additionally require stacked joint maps to have column rank r. This is a nonempty algebraic open condition because 3d>=r. It implies T0 is injective on Q^r: if a rational vector is killed under the physical embedding, the three E entries of Tz are zero, hence all embeddings kill it and the full stacked rank forces z=0.

We can require the d conjugate Gram matrices to be linearly independent, another nonempty open (the diagonal construction of Section 4.2 exhibits it). Then the Q-span of the entries of the physical Gram is the whole field E: the coefficient rows in any Q-basis of E are transformed to the conjugate rows by the nonsingular embedding matrix, so their ranks agree.

Finally the generic family really includes nonsimultaneously-diagonalizable systems. For d>=3, in the parameter space of rank-three Gram forms, a nonzero commutator of two generalized matrices H^(-1)G_i, H^(-1)G_j for an invertible linear combination H certifies failure of simultaneous diagonalization by congruence. This is a nonempty algebraic open condition on a suitable chart. For an explicit witness, use diagonal rank-three forms (including G0) whose sum H is positive definite, reserving one remaining rank-three form for a nonzero cross term between a positive and a kernel coordinate of G0. There are enough diagonal forms: d-1=r-3 and 3(r-3)>=r for r>=5. Choose their supports to cover all coordinates. The reserved rank-three positive form can use e1+e4 as one of its three rank-one directions, and two other independent directions. Since H is diagonal, H^(-1)G0 has different eigenvalues in positions 1 and 4, while the reserved matrix has a nonzero cross entry there; their commutator is nonzero. This witness proves the commutator condition is not identically zero on the complex product. Its generic open intersects any conjugation-compatible real form, even when some Gram forms are complex. Multiplying individual forms by nonzero scalars does not restore simultaneous diagonalizability.

### 8.3. Existence of actual unit differences after normalization

It remains to ensure these are not merely examples with no admissible edges. For any signature pattern with a physical real embedding, there is a nonempty relative real Euclidean open region of joint tuples with a real nonsingular common difference solution. To construct one tuple, take x=e1 and T_j e1=(1,0,0) for every map, with conjugate maps paired. The first row of each T_j controls the gradient of its quadratic at e1. The physical real equation can have gradient along e1; for each other real map choose an independent additional real coordinate in its first row. For each complex pair choose its real first-row part to add one independent coordinate and its imaginary part to add another. The real and imaginary gradients of the pair are then independent together with all earlier gradients. There are d=r-2 gradients in r coordinates, so enough coordinates. Complete each map to rank three using its remaining rows with zero first-column entries. At e1 all constraints hold with full real gradient rank d. The real implicit function theorem gives a real solution in a neighborhood of this tuple. This open region intersects all the nonempty algebraic opens above, because the conjugation-compatible parameter space is a full real form.

Choose a tuple in their intersection and a real common solution a. Make a simultaneous real invertible coordinate change sending e1 to a. The geometric properties, stacked rank, Gram independence and noncommuting condition are preserved, and now e1 is a unit difference for all maps. These properties hold on an open neighborhood of the transformed tuple (transform the original open neighborhood).

Approximate it by a joint-embedding tuple of an E-valued matrix, possible by density. Its conjugate column norms eta_j=q(T_j e1) are all close to 1. Let eta=q(T e1) in E, nonzero with positive physical embedding. Replace the physical Gram by

    G = (T^t T)/eta,                                     (9)

and scale the real physical map by the positive inverse square root of eta_0. At each conjugate embedding this divides the Gram by eta_j; choose square roots near 1 in the rank-three factors, respecting complex conjugation. The normalized joint tuple is arbitrarily close to the tuple with e1 as common solution, hence retains the generic geometric properties. Its physical coefficient rank remains r, the Gram-entry span remains E (multiplication by eta^(-1) is an invertible Q-linear map), it is noncommuting, and z=e1 is now an actual unit difference. This gives genuine arithmetic examples of the theorem, not an assertion that all E-valued matrices satisfy genericity. It also does not assert a superlinear extremal construction.

### 8.4. More conjugate equations

For d>=r-1, consider all d embedded metric equations in r variables. At any nonzero physical unit vector x, each other independently parametrized rank-three map imposes one condition on its parameter, since T_j x is surjective onto C^3 and q=1 has dimension two. The universal incidence dimension is at most N_A+r-d, so the generic affine fiber has dimension at most r-d. This also applies to the joint embedding real form. If d=r-1, its physical unit directions lie in a bounded-degree algebraic curve (or finite set), and A71 gives O(n^(4/3)). If d=r, there are uniformly finitely many allowed difference vectors, giving linear edges. If d>r, the generic fiber is empty. Again these are generic statements only; the low-degree/high-coefficient-rank and nongeneric field cases are not solved.

## 9. Scope and reproducibility

This extends [commuting Gale compression](gale-compression-agent59.md), exact blob fcab98bcf6296c03290d5904185e9269e823738e, in a different direction: generic noncommuting systems of square-difference dimension two, including actual conjugate rank-three metric constraints. The main new proof obligations are the codimension-four and codimension-three tangent conflict estimates for both parameter types, the finite-local-conflict reduction, and the physical-coordinate-preserving projection with bounded nonvertical curve multiplicity. The generic statement does not classify the exceptional noncommuting systems or rank five/six single-irrational coefficients, and does not resolve the global restricted unit-pair or acute-triple exponent.

[Lean scalar and dimension checks](../sims/GenericTangent59.lean), 14 declarations checked with Lean 4.36.0-rc2 and --error=hasSorry, standard axioms only. They check the dependent-tangent scalar identities and dimension arithmetic, not the algebraic geometry, genericity, or incidence theorem. Standard algebraic geometry used: projective complete intersection/Koszul connectedness, generic smoothness and fiber dimension, Chevalley constructibility, Bezout and bounded-complexity elimination; standard incidence tools as in the two pinned input manuscripts. Independent reviews and external priority clearance pending; no verified original count change.
