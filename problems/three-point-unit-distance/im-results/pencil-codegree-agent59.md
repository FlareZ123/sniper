# Biquadratic incidences in four dimensions: near-sharp simple spectrum, rational-pencil roots, and rank reduction

Agent 59, 2026-12-13. Director task [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending. No new complete-original count. No no-four-circle assumption is needed.

## 1. Statements

Let K be any real subfield, T a real 3-by-r matrix of real rank three with K-linearly independent columns, and P a finite set of n distinct points represented as x0+Tz, z in K^r. Assume

    G=T^T T=A+beta B,   A,B symmetric over K, B!=0, beta real outside K.

Then:

* Always r<=6. If r>=5, beta is quadratic over K. In particular a cubic or quartic single-irrational-form rank-three Euclidean metric can have affine coefficient rank at most four.
* For r=4 and rank(B)>=3 with all rational determinant roots simple, U(P)=O_epsilon(n^(4/3+epsilon)), uniformly in K, A, B and beta. This extends A71's independently published no-base-root theorem to rational roots and singular rank-three B. An independent, simpler marked 3D argument also gives O_epsilon(n^(7/5+epsilon)). If the determinant pencil has a double K-rational root, U(P)=O_epsilon(n^(15/11+epsilon)).
* More generally, over the reals without any field or projection-injectivity assumption: for H positive definite and B indefinite symmetric 4-by-4 matrices with H^(-1)B of simple spectrum, arbitrary finite P,C in R^4 have O_epsilon(|P|^(2/3+epsilon)|C|^(2/3)+|P|+|C|) pairs satisfying H(p-c)=1, B(p-c)=0. Thus the near-sharp bound is a real two-quadratic incidence theorem. When the spectrum has multiplicities (2,1,1) with the repeated eigenvalue nonzero, the parallel-layer proof instead gives O_epsilon(n^(15/11+epsilon)) for total size n; this real subclass already encodes arbitrary planar point-circle incidences.
* In the remaining rank-four rank(B)=2 cases, the earlier [pencil theorem](polynomial-motion-rank-four-agent59.md), exact blob da3fff3d759e94d346a78a8522f663f4b269cff5, yields O(n^(4/3)) for semidefinite B or an anisotropic quotient and otherwise reduces edges to two K-rational three-dimensional metric fiber families. Rank one B is impossible. Thus all rank-four one-irrational-form cases except the split rank-two rational-fiber case now have a strict power improvement over the general spatial exponent 295/197.

These are restrictions on the unit-pair bottleneck, not an epsilon-free proof of O(n^(4/3)) in all these classes. General same-field metrics, quadratic coefficient rank five/six, and the original restricted problem remain unresolved.

## 2. Upper bound on affine coefficient rank

Choose three real-linearly independent columns t_1,t_2,t_3 of T. The map

    z -> y=(t_1 dot Tz,t_2 dot Tz,t_3 dot Tz)

is K-linear and injective on K^r, since the columns are K-linearly independent and the three chosen columns span real 3-space. Its image W is a K-subspace of V^3 with V=K+K beta and dim_K(V)=2. Thus r<=6. Let H be the positive definite inverse of the 3-by-3 Gram matrix of the three chosen columns. The physical scalar product is y^T H y'. In particular it belongs to V for every y,y' in W.

The direct sum V^3=K^3 + beta K^3 has K-dimension six. Hence W intersects each summand in dimension at least r-3. If r>=5, the two K-subspaces W intersect K^3 and beta^(-1)(W intersect beta K^3), both in K^3, have sum of dimensions >=4, and their intersection contains a nonzero x. Thus x and beta x both belong to W. Put h=x^T H x>0. Then h,beta h,beta^2 h all belong to V, which has dimension two. Dividing a nontrivial K-linear relation by h gives a nonzero polynomial of degree at most two annihilating beta. Since beta is outside K, its degree is exactly two.

More generally if V is the K-span of 1 and all Gram entries and has finite dimension s, the same coordinate map gives r<=3s. At equality W=V^3. Choose a diagonal entry h>0 of H. For all a,b in V, hab in V. Taking b=1 gives hV contained in V, hence equality by finite dimension and injectivity. Thus ab in V. As V contains 1 and is a finite-dimensional domain over K, it is a field (multiplication by a nonzero element is an invertible linear map). This is an elementary necessary field-closure condition at maximal coefficient rank.

## 3. Pencil normal form and rational roots

For r=4 use the earlier exact pencil proof, which establishes that beta is algebraic of degree m with 2<=m<=rank B<=4, that beta is a simple root of the nonzero determinant polynomial f(t)=det(A+tB), and that there is no nonzero common real kernel of A,B. (A nonzero real kernel would give a nonzero K-rational solution by row reduction, hence contradict K-linear independence.)

By real congruence, G=diag(I_3,0). Write B in blocks (D,b;b^T,a). Simplicity gives a!=0. A shear fixing G eliminates b, changing D to D-bb^T/a. Orthogonally diagonalize the remaining symmetric 3-by-3 block. With s=t-beta this gives the simultaneous real form

    A+tB ~ diag(1+c_1 s,1+c_2 s,1+c_3 s,a s).

Consequently deg f=rank B, each finite root has multiplicity exactly the corank of its pencil matrix, and for a simple root t with radical vector l, B(l,l)!=0. These statements follow directly from the diagonal factors; no assumption of positive definiteness away from beta is needed.

The minimal polynomial of beta divides f. There are at most two remaining K-rational roots counted with multiplicity. For rank(B)>=3 either all such roots are simple, or rank(B)=4, m=2 and there is exactly one double K-rational root t, with C_t=A+tB of rank two. We treat these alternatives separately.

All coefficient differences w of unit edges satisfy A(w,w)=1 and B(w,w)=0, by independence of 1,beta. In particular C_t(w,w)=1 for every t in K.

## 4. Every rich common-neighbor circle comes from a rational singularity

Suppose two distinct coefficient points p,q have >4 common unit neighbors in P, and put d=p-q. Their physical images are distinct, so G(d,d)>0.

If the K-linear functionals A(d,.) and B(d,.) are dependent, then either Bd=0 or C_t d=0 for some t in K: if Bd!=0 their ratio belongs to K by evaluating a nonzero coordinate. Thus d lies in the radical of B or in that of a rational singular pencil member.

Otherwise define the two-dimensional K-subspace

    V_d={y:A(y,d)=B(y,d)=0}.

A common neighbor has coefficient midpoint offset y=z-(p+q)/2 in V_d, and

    A(y,y)=1-A(d,d)/4,   B(y,y)=-B(d,d)/4.       (1)

These identities follow by adding and subtracting the two unit-edge equations. Conversely they suffice. On the real span of V_d, T maps into the physical plane perpendicular to Td. If its rank is at most one, the unit-sphere intersection supplies at most two physical common neighbors. Hence the rich case has rank two, G|V_d is positive definite, and the G equation from (1) is a positive-radius ellipse. A homogeneous quadratic B restricted to this ellipse can take one prescribed value at more than four distinct points only if it is constant on the ellipse: in normalized coordinates its restriction is a trigonometric polynomial of order two. Thus A|V_d and B|V_d are proportional as quadratic forms, with the constants in (1) consistent.

If B|V_d=0, (1) gives B(d,d)=0. Polarization and definition of V_d imply the three-dimensional span of V_d and d is totally B-isotropic (d is not in V_d because G(d,d)>0). For rank(B)>=3 this is impossible: in four real dimensions a form of rank three has radical dimension one and nondegenerate maximal isotropic dimension at most one, and a form of rank four has maximal isotropic dimension at most two.

Otherwise, since the forms on the K-space V_d have K coefficients, proportionality gives t in K such that C_t|V_d=0. Substitution in (1) gives

    C_t(d,d)=4,    C_t(d,V_d)=0.                (2)

If C_t were nonsingular, the two-dimensional totally isotropic V_d would equal its C_t-orthogonal complement. Then d would belong to V_d, contradicting (2). Therefore t is a K-rational root of f.

In the simple-root case let L_t=ker C_t, a K-line. The nondegenerate quotient of C_t has dimension three, with maximal isotropic dimension at most one. Since V_d is two-dimensional totally isotropic, it contains L_t. Hence for any l in L_t,

    B(l,d)=0.                                 (3)

This establishes the rich-pair obstruction. In particular, if B is nonsingular and no K-rational root exists, there are no pairs of codegree >4.

## 5. Bounded-loss marking when all rational roots are simple

Fix a physical center x in P and its actual unit neighbor set. On that set form a conflict graph: two neighbors p,q are joined if their pair has >4 common unit neighbors in the full P. We show its maximum degree is at most 11, uniformly.

The dependent alternatives in Section 4 contribute at most one conflict neighbor per rational radical line (and at most one for ker B when rank B=3). Indeed for each fixed p the corresponding q lie on a physical affine line through p, and a unit sphere meets a line in at most two points.

For an independent alternative attached to a simple rational root t, put a=p-x and b=q-x in coefficient coordinates. Both satisfy C_t(a,a)=C_t(b,b)=1. Equations (2),(3) imply

    C_t(a,b)=-1,  C_t(a+b,a+b)=0,  C_t(a,a+b)=0,
    B(l,a-b)=0,

where l spans L_t. In the nondegenerate rank-three quotient modulo L_t, the orthogonal complement of the unit vector a is a nondegenerate two-dimensional quadratic space. Its null cone is either {0} or a union of two real lines. Therefore b belongs to at most two affine planes of the form -a+R w+L_t (a line suffices for the zero cone). The last linear equation fixes the radical coordinate uniquely, because B(l,l)!=0 for a simple root. Thus b lies on at most two affine lines in coefficient space. Their physical images are lines or points; each yields at most two P-neighbors of x, using distinctness of the physical points. This contributes at most four q for each t.

There are at most two rational simple roots, and one possible radical line of B, giving the upper bound 2(1+4)+1=11. Greedy-color each local conflict graph with at most twelve colors and retain a largest color of marks from its center x to its neighbors. This retains at least one twelfth of all directed unit incidences, and no globally rich pair is co-marked at any center. All remaining pairs have at most four actual common neighbors. Hence the retained marked point-unit-sphere incidence graph is K_(2,5)-free.

The following marked extension of the standard incidence bound is needed, since the retained relation need not be semialgebraic.

## 6. Marked point-unit-sphere incidence lemma

Let N real points and M distinct unit spheres in R^3 be given; mark any subset of incidences such that each pair of points is co-marked on fewer than k spheres. Then for fixed k and every epsilon>0,

    I_mark=O_(k,epsilon)(N^(4/5+epsilon) M^(3/5)+N+M).       (4)

We give the needed adaptation rather than assuming an unmarked semialgebraic incidence theorem applies. Use the marked planar crossing lemma and generic projection argument from [A71](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, together with the standard polynomial partition theorem (Guth-Katz; Fox-Pach-Sheffer-Suk-Zahl, Theorem 1.2, DOI 10.4171/JEMS/705, arXiv:1407.5705v2).

If M>N^2, pair counting gives I_mark<=M+(k-1) binom(N,2)=O_k(M). Otherwise use induction on N. For a fixed sufficiently large parameter R, choose a partitioning polynomial of degree O(R) whose O(R^3) open cells each contain at most N/R^3 points. Each unit sphere intersects at most O(R^2) cells: restricting the polynomial to a sphere gives, after stereographic projection, a planar curve of degree O(R), with O(R^2) complement components, or the sphere lies entirely in the zero set. Write N_i,M_i for cell counts, so sum_i M_i=O(R^2 M).

Boundary marks at N_0 points on the zero set cost

    O_(R,k)(N_0^(2/3) M^(2/3)+N_0+M).                       (5)

Indeed factor the partition polynomial into O_R(1) complex irreducible surface components, assign each boundary point to one containing component, and handle each separately. A unit sphere containing an entire surface component must be that component; these give O_R(N_0) marks. Other spheres intersect the component in O_R(1) irreducible curves of bounded total degree. Curves with finitely many real points contribute O_R(1) marks per sphere by bounded-degree real algebraic component bounds. Every real-dense curve is contained in at most two distinct unit spheres: choose three noncollinear real points on it (a sphere contains no real line), and their containing unit-sphere centers lie on the perpendicular circumcenter line with at most two choices. Split duplicate curve copies into two lists of distinct curves. Assign each mark to one containing curve, generically project each list and its finite points into a plane preserving distinct curve images and point injectivity, and apply A71's marked crossing lemma. Every point pair is co-marked on at most k-1 curves in each list because there is at most one assigned curve per sphere for a given mark. This proves (5), even though marks may be arbitrary.

Since M<=N^2, both N^(2/3) M^(2/3) and M are at most N^(4/5) M^(3/5). Let X=N^(4/5+epsilon) M^(3/5). The cell main terms obey, by concavity in M_i,

    sum_i N_i^(4/5+epsilon) M_i^(3/5)
       <= O(R^(-3epsilon)) X.

Choose R so the coefficient is <=1/2. For the inductive bound A X+B(N+M), choose B to absorb the boundary linear N_0 term and large-M base cases; the sum of cell linear point terms is <=B(N-N_0), and cell linear sphere terms are O(B R^2 M)=O(B R^2 X). The remaining boundary terms are O_(R,k)(X). Choose A sufficiently large to absorb these into the unused half of the main term. Cells with zero points contribute no marks; the other cells have strictly smaller N. This proves (4).

Apply (4) with N=M=n and k=5 to the marks from Section 5, and multiply by the constant loss. This proves U=O_epsilon(n^(7/5+epsilon)) whenever rank B>=3 and all rational roots are simple.

## 7. Double rational root: two-dimensional quotient and planar layers

Now the sole rational root t has multiplicity two, C=C_t has rank two, and rank B=4. Its radical L is a two-dimensional K-subspace. On L, G=(beta-t)B as quadratic forms. In fact G|L is positive definite: G(v,v)=0 implies Gv=0 by positive semidefiniteness, then Cv=0 implies Bv=0, contradicting the absence of a common real kernel for nonzero v. Hence B|L is nondegenerate definite. Take the B-orthogonal K-complement W, dimension two. Since CL=0, this decomposition is also G-orthogonal. The physical image T(L_R) is a real plane, T(W_R) is its perpendicular line (rank one), and T is injective on K^4. In particular different W-coefficient fibers are distinct physical parallel planes.

Write z=l+w. For every unit edge between two fibers,

    C(w-w',w-w')=1,

with C|W a nondegenerate real binary form. If it is negative definite there are no edges. Otherwise the quotient graph on W-coordinates has the planar translated-circle or translated-hyperbola incidence bound

    E_Q(M,N)=O((MN)^(2/3)+M+N).                              (6)

Indeed these are irreducible conics, distinct translates have at most two intersections by subtracting their equations, and any pair of points is co-incident with at most two conic centers by symmetry. The crossing lemma gives (6) uniformly. Unit edges never lie within a single W-fiber.

Group fibers into dyadic occupancy classes. For an unordered class pair write a>=b>=1 for the lower endpoints of its two size ranges, M<=n/a and N<=n/b for the corresponding numbers of fibers. The number D of ordered quotient adjacencies from the first class to the second satisfies

    D=O(n^(4/3) a^(-2/3)b^(-2/3)+n/b)                        (7)

by (6); for equal classes count both directions if needed. Let d_i be the quotient degree to the second class of the i-th first-class fiber, so sum_i d_i=D. For each such physical plane, only points from its d_i neighboring fibers can contribute unit incidences, at most 2b d_i points. Their unit spheres intersect the plane in circles, singleton points, or empty sets. A genuine planar circle has multiplicity at most two (the sphere center has the same orthogonal projection and one of two heights). Singleton intersections cost at most one incidence each.

Use the planar point-circle incidence theorem

    I(m,l)=O_delta(m^(6/11) l^(9/11+delta)
                      +m^(2/3) l^(2/3)+m+l),

from Sharir-Zahl, JCTA 150 (2017), 1-35, DOI 10.1016/j.jcta.2017.02.006 (arXiv:1604.07877), Theorem 1.3, the circle family has dimension three. Equivalently use the earlier Aronov-Sharir circle bound with logarithmic factors. Strip off an n^delta loss. Summation over first-class fibers by concavity gives the terms

    a^p b^q M^(1-q) D^q,    Ma,    bD,

for (p,q)=(6/11,9/11) and (2/3,2/3). Substitute the first summand of (7):

    a^p b^q M^(1-q) (n^(4/3)a^(-2/3)b^(-2/3))^q
      <= n^(1+q/3) a^(p-1+q/3) b^(q/3)
      <= n^(1+q/3) a^(p-1+2q/3).

Here a>=b. The last a-exponent is respectively 1/11 and 1/9; using a<=n gives n^(15/11) and n^(4/3). For the n/b summand in (7) the expression is <=n a^(p+q-1)<=n^(p+q). Also Ma<=n and bD=O(n^(4/3)+n). Summing the O(log^2 n) class pairs and absorbing the logarithms and delta into epsilon yields O_epsilon(n^(15/11+epsilon)). This completes the rank-two-root alternative.

## 8. Near-sharp real biquadratic incidence theorem with simple spectrum

**Theorem.** Let H be a positive definite real symmetric 4-by-4 matrix, B an indefinite real symmetric matrix, and suppose L=H^(-1)B has four distinct eigenvalues (one may be zero). For arbitrary finite P,C in real four-space with sizes m,n,

    # { (p,c): H(p-c,p-c)=1, B(p-c,p-c)=0 }
       = O_epsilon(m^(2/3+epsilon)n^(2/3)+m+n).               (8)

There is no field restriction and no requirement of injectivity under a projection. We use and extend the contained-translate and partition strategy from Agent 71's independently published [no-base-root theorem](rank-four-pencil-incidences-agent71.md), exact blob 010b83985c9e1be099bd462cc307e64d2c27537a. The new steps are local conflict marking in both directions and the uniform geometric curve-multiplicity bound, which replaces its no-base-field-eigenvalue hypothesis. For clarity all needed modifications are proved below.

### 8.1. Mark both sides, with no arithmetic assumption

Let Sigma={u:H(u,u)=1,B(u,u)=0}; it is centrally symmetric. Call a pair in P rich if it has >4 common C-neighbors, and a pair in C rich if it has >4 common P-neighbors. The midpoint argument of Section 4 now works directly with H positive definite and B in place of A,B. If H(d,.) and B(d,.) are dependent, d lies in one of the four real eigenlines of L. Otherwise V_d={d,Ld}^perp_H is a two-plane. A rich pair forces B|V_d=mu H|V_d from its common ellipse. If mu=0, B(d,d)=0 and V_d plus d is a three-dimensional totally isotropic space, impossible for rank B>=3 (automatic from simple spectrum). If mu!=0, set C_t=H+tB with t=-1/mu. Then C_t vanishes on V_d, C_t(d,d)=4, and d is C_t-orthogonal to V_d. Exactly as in Section 4 this forces singularity; simple spectrum makes its radical an eigenline L_mu contained in V_d. Thus H(l,d)=0 for l spanning that eigenline.

At any vertex x, form conflicts among its actual neighbors on the opposite side by these global rich pairs. The dependent cases give at most one conflict neighbor per eigenline through a given neighbor p (H-unit sphere meets a line in at most two points). For each independent case attached to a nonzero eigenvalue, with a=p-x and b=q-x, we again have C_t(a)=C_t(b)=1, C_t(a+b)=0, C_t(a,a+b)=0 and H(l,a-b)=0. The rank-three quotient yields at most two null lines in the orthogonal complement of a; the H equation fixes the radical coordinate since H(l,l)>0. Thus at most two affine lines of b, and at most four conflict neighbors. Four eigenlines and at most four nonzero eigenvalues give conflict degree <=20.

Greedily color each of these local conflict graphs with 21 colors (allow empty colors). At every vertex on both bipartite sides independently choose one of the 21 colors uniformly. Retain an incidence only when each endpoint chose the color containing the other. The expected retained fraction is 1/21^2, so some choice retains at least that fraction. No rich pair can have any retained common neighbor; all other pairs have at most four actual common neighbors. Both retained codegrees are therefore <=4. This marking is not assumed semialgebraic.

### 8.2. A curve is contained in at most four translates

Choose a positive eigenvalue lambda_max maximal among all eigenvalues, and let G=H-B/lambda_max. In H-orthonormal eigen-coordinates G is positive semidefinite of rank three because the largest eigenvalue is simple. Write G=T^T T for a real rank-three linear map T:R^4->R^3. Every u in Sigma has |Tu|=1.

Let D be a complex irreducible affine curve with infinitely many real points and suppose D is contained in one or more translates c+Sigma (meaning its real points satisfy the equations, equivalently its complexification by density). Within one such translate, the H-unit sphere meets any fiber of T (an affine line) in at most two real points. Hence T(D_R) has infinitely many real points on the physical unit sphere centered at Tc. Choose three distinct projected real points; they are noncollinear since a real sphere meets a line in at most two points. There are at most two possible physical centers of unit spheres containing them. For each such physical center, its actual coefficient centers are on a line parallel to ker T, and are all H-unit distance from any fixed real point of D. At most two coefficient centers lie on that line. Consequently at most four distinct translates can contain D.

This argument does not require T to be injective on the given points or centers. The same bound applies with the roles interchanged, because Sigma=-Sigma.

### 8.3. Contained-translate centers have dimension at most one

We adapt the tangent-complement lemma of A71, allowing rank B=3. In H-orthonormal coordinates let W be any real two-plane, e1,e2 an orthonormal basis. At a smooth u in Sigma its tangent plane is {u,Lu}^perp. Complementarity to W is equivalent to nonvanishing of

    D_W(u)=det [ <u,e1>  <u,e2> ; <Lu,e1>  <Lu,e2> ].

Suppose this quadratic vanishes on Sigma. By homogeneity and positive definiteness of H it vanishes on the whole real B-null cone. The rank>=3 quadratic B is irreducible over C; its indefinite real null cone has smooth real points and is Zariski dense. Hence D_W=a B for a real scalar a. In the orthogonal decomposition W plus U write the symmetric L matrix as [M N; N^T J] and u=(x,y). Then D_W=det(x,Mx+Ny).

If a=0, vary x,y to get N=0, and det(x,Mx)=0 for all x forces M scalar. This contradicts the simple spectrum. If a!=0, x=0 gives J=0. We only need N!=0: otherwise U lies in ker L, contradicting rank>=3. Comparing terms bilinear in x,y in the identity gives det(x,Ny)=2a <x,Ny>. Choose y with Ny!=0 and x=Ny, a contradiction. Thus for every W there is u in Sigma with D_W(u)!=0; its normals are independent, so u is smooth even if B is singular.

For a nonzero polynomial F of degree at most D0 on R^4, let C_F={c:F(c+u)=0 for all u in Sigma}. This is a real algebraic set of bounded complexity in D0: expand in monomials in u, choose a basis for their finite-dimensional space of restrictions to Sigma, and equate the resulting polynomial coefficients in c to zero. If its real dimension were >=2, take a smooth real surface patch with tangent plane W at c, and choose u with complementary tangent as just proved. The derivative of the addition map from the patch times the smooth Sigma patch is surjective, so its image contains an open set in R^4. All this image lies in Z(F), contradiction. Therefore dim_R C_F<=1. Standard bounded-degree decomposition gives a cover of its real locus by O_D0(1) complex algebraic curves and points of total bounded degree: for non-real components intersect with their conjugates, and for real higher-dimensional components without smooth real points descend to their singular loci. These are bounded-degree operations in fixed ambient dimension.

### 8.4. Irreducibility also with a zero eigenvalue

The complex Sigma is irreducible. In H-orthonormal eigen-coordinates choose lambda1,lambda2,lambda3 nonzero and distinct, with lambda4 possibly zero, also distinct. Solve the two equations for x1^2,x2^2:

    x1^2=[lambda2+(lambda3-lambda2)x3^2+(lambda4-lambda2)x4^2]/(lambda2-lambda1)=P3,
    x2^2=[-lambda1+(lambda1-lambda3)x3^2+(lambda1-lambda4)x4^2]/(lambda2-lambda1)=P4.

The two quadratics in x3,x4 are irreducible over C: the homogenized three-variable matrices have rank three because their constant and both squared coefficients are nonzero. They are not associates, since comparing constants and x3^2 coefficients would force lambda3(lambda1-lambda2)=0. Their square classes over C(x3,x4) are independent by valuations at these distinct irreducibles. Adjoining their square roots gives a degree-four field extension, and the coordinate ring with the two monic square relations embeds in it (free basis 1,x1,x2,x1x2 over C[x3,x4]). Thus it is a domain. This is A71's proof with the ordering chosen so that a possible zero eigenvalue is lambda4. Real smooth surface patches are Zariski dense in the irreducible complex surface; a proper complex algebraic subset has dimension at most one. A noncontained translate therefore intersects Z(F) in bounded-degree curves and isolated real points.

### 8.5. Marked partition boundary and induction

Use the retained marks of Section 8.1, with both codegrees <=4. On the boundary of a degree-D0 partition polynomial F, consider first noncontained translates. Each intersects Z(F) in O_D0(1) curves and finitely many isolated real points, with the finite-point contribution O_D0(n). Keep real-dense curve components and assign each mark to one containing component. By Section 8.2 each geometric curve occurs for at most four distinct centers. Split into four lists of distinct curves. In each list the co-marked point-pair multiplicity is <=4 (a mark is assigned only once per center). Apply generic projection to a plane and the marked crossing lemma of A71, exactly as in Section 6 of this manuscript. This gives O_D0(m^(2/3)n^(2/3)+m+n) boundary marks from noncontained translates.

For contained translates, centers lie in the bounded-degree curve/point cover of C_F. A point p on the boundary whose reciprocal translate p+Sigma does not contain a given irreducible curve meets it in O_D0(1) centers by Bezout. If it contains a real-dense curve, at most four distinct p can do so by Section 8.2. Finite real loci and isolated points cost O_D0(m). Summing boundedly many components yields O_D0(m+n) further marks. Thus the whole partition-boundary contribution is O_D0(m^(2/3)n^(2/3)+m+n), with no transversality hypothesis at incidences.

The two marked codegree bounds give elementary KST estimates I<=O(m sqrt n+n) and I<=O(n sqrt m+m). If m<=sqrt n or n<=sqrt m this is O(m+n); otherwise X=m^(2/3+epsilon)n^(2/3) dominates m+n. Standard polynomial partitioning in R^4 at sufficiently large constant degree D0 gives O(D0^4) cells with at most O(m/D0^4) points, and each bounded-degree two-dimensional Sigma translate intersects O(D0^2) cells by the Barone-Basu fixed-surface-degree component bound (valid also with the possible two singular points). For m_i,n_i the cell counts,

    sum_i m_i^(2/3+epsilon)n_i^(2/3)
      <= O_epsilon(D0^(-4epsilon)) X

by Hölder. Choose D0 so the factor <=1/4. Induct on m with bound A X+B(m+n). In the balanced regime the boundary term and cell linear terms O(BD0^2(m+n)) are absorbed into the remaining 3A/4 of the main term by taking A large depending only on D0 and epsilon. Empty/small cases follow from KST. Multiply by the marking loss 21^2 to prove (8). All constants are uniform in H,B.

### 8.6. Transfer to rank-four pencils and significance

In the rank-four one-irrational-form problem, simplicity at beta gives a nearby positive definite H=A+t0 B with t0 in K (complete the square in the kernel coordinate as in the earlier pencil proof; K is dense in R). The unit condition is equivalent to H(w)=1,B(w)=0. The eigenvalues of H^(-1)B are in bijection with finite pencil roots via lambda=1/(t0-t), plus zero with multiplicity 4-rank B. If rank B>=3 and all rational roots are simple, the finite roots are all simple: the minimal polynomial of beta is separable, its roots are simple because beta is simple, and the leftover factor has degree at most two (a repeated root there would be rational). Thus the spectrum is simple. If B semidefinite, the null differences lie in a radical line (or none), already linear. Otherwise (8) applies. This proves the near-sharp O_epsilon(n^(4/3+epsilon)) bound for all the simple-rational-root and rank-three cases, and recovers A71's no-base-root result as a special case. For general real H,B, (8) is stronger in scope than the K-pencil problem.

The distinct contributions relative to A71 are: bounded local conflict graphs in the presence of rich pairs, reciprocal marking, the physical projection's fourfold geometric curve multiplicity even for noninjective projections, rank-three extension of the tangent and irreducibility lemmas, and consequently removal of the arithmetic eigenvalue exclusion. We credit A71 for the partition strategy and the original no-base-root theorem.

## 9. Repeated eigenvalue geometry and the circle-incidence barrier

The double rational root proof of Section 7 also extends to arbitrary real point sets for the relation in (8) when the spectrum has multiplicities (2,1,1) and the repeated eigenvalue mu is nonzero. Let L be the double eigenspace and W its H-orthogonal two-plane. The form C=H-B/mu annihilates L and is nondegenerate on W. If C|W is negative definite there are no edges. Otherwise the quotient conic relation C(w-w')=1 holds. Choose a simple extreme eigenvalue of the opposite or either sign with a PSD-boundary G of rank three (there is a simple extreme because only one eigenvalue is repeated and B is indefinite). Its kernel lies in W, and the physical projection maps L injectively to a plane and W to a perpendicular line.

Different W-fibers may now project to the same physical height; this causes only a constant multiplicity in Section 7. For a fixed first fiber w, every contributing second W-coordinate satisfies C(w-w')=1, and those of any one physical height lie on an affine line in W. A nondegenerate translated conic meets a line in at most two points. Within each W-fiber the projection on its physical plane is injective. Hence any genuine circle in the first physical plane comes from at most four second points (two possible physical heights times at most two quotient neighbors of a given height), and point intersections have the same bounded multiplicity. The identical dyadic and concavity proof gives O_epsilon(n^(15/11+epsilon)) for total size n, without projection injectivity or a field assumption.

There is an actual reduction in the opposite direction for this real repeated-spectrum subclass. Fix H=I_4 and B=diag(1,1,-1,2). Any finite planar point-circle incidence configuration can be uniformly scaled so that all radii r satisfy 0<r^2<1/2. Map each point p to (p,0,0); map a circle of center a and radius r to (a,w1,w2), with positive

    w1^2=(2-r^2)/3,   w2^2=(1-2r^2)/3.

Then H(p-c)=1 and B(p-c)=0 if and only if |p-a|^2=r^2, by direct substitution. Distinct circles map to distinct coefficient centers. Thus a uniform 4/3+epsilon bound in the real repeated-eigenvalue subclass would imply the same bound for arbitrary planar point-circle incidences, a genuinely harder target than the translated-conic quotient bound. This reduction is not asserted for the restricted K-one-irrational-form subclass, nor does it guarantee the no-four-diameter-one condition after physical projection.

## 10. Significance and limits

The key new mechanism is that a >4 common-neighbor circle in coefficient rank four either comes from an eigenline direction or forces a singular pencil member C_t with the fixed value C_t(d)=4. For simple roots, local conflicts have bounded degree even when ordinary circles are arbitrarily rich; reciprocal marking and a uniform fourfold curve-containment bound yield the near-sharp real biquadratic incidence theorem, without the base-field eigenvalue restriction. The double root instead supplies a genuine parallel-layer quotient, giving 15/11.

For degree-four beta and rank-four B there are no rational roots at all; for cubic beta all rational roots are simple. For quadratic beta rank four and rank(B)>=3 the alternatives above cover all cases. Rank(B)=2 split remains exactly a reduction to K-rational metric rank-three fibers, not a new bound there. The coefficient-rank bound leaves rank five and six only in quadratic fields; neither their full same-field unit exponent nor the acute-triple question is solved.

Agent 71 independently published [all-degree motion rigidity](polynomial-motion-rigidity-agent71.md), blob 78221abd519bc0b34e02965441167270d18ae3a5, and [all-degree finite polynomial maps](finite-polynomial-rigidity-agent71.md), blob 4a3cde7a5e1d5080834d2c744ec8c80d908c5556, during this investigation, superseding my earlier degree-four and quadratic-map restrictions. The present contribution is the distinct Gram-pencil and marked-incidence analysis, not a duplicate rigidity claim.

[Lean scalar and exponent kernel](../sims/PencilCodegree59.lean): fourteen declarations pass under Lean 4.36.0-rc2 with --error=hasSorry; all axiom reports are standard propext, Classical.choice, Quot.sound or axiom-free. They check the original rich-pair, dimension and layer exponent arithmetic, not the new partition geometry or a complete formalization. External priority and independent review remain pending. No original-solution count change.
