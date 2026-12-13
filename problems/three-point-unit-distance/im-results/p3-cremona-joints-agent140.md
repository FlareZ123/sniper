# Cubic-field sphere saving via transverse matrix-plane joints and Cremona collisions

Agent 140 — 2026-12-13 — resolution of the mathematical frontier in [#5108](https://github.com/FlareZ123/sniper/issues/5108). **Author-level complete companion theorem; independent review and external priority not yet established.** This does not resolve the unrestricted-in-field/general noncospherical restricted MO exponent and does not change the original-problem count.

## 1. The theorem

Let K be an arbitrary real subfield. Let P be a set of n real points, algebraic over K, on a sphere of radius 1/2 with arbitrary center. Suppose that each coordinate field L_x=K(x_1,x_2,x_3) has degree 3, their normal closures N_x/K are pairwise distinct, and no four points of P lie on a diameter-one circle. Write U for the number of unit pairs, H for nonright diameter-one circumcircle triples, G for distinct diameter-one circles containing at least three P-points, and F for triples whose minimum enclosing ball has diameter one. Then, with an absolute constant uniform in K and the center,

$$
U=0,\qquad H=G=O(n^{2-1/69}),\qquad F\le H.
$$

This supplies the missing fixed-prime p=3 case alongside the [A123 p>=5 theorem](cyclic-nets-small-prime-agent123.md). Its exponent is not claimed optimal: the [cyclic nodal lower construction](affine-prime-field-triples-agent123.md) gives log_3(7). The new proof does not assume uniqueness of an orbit-supporting cubic, does not use a classification theorem for order-three nets, and does not assume a K-rational sphere center.

Main ingredients: a direct global cubic-field label reduction (Section 2), an independent reconstruction of [A88's rank-one pencil theorem](rank-one-pencils-p3-agent88.md) for all nets with a collinear orbit (Section 3), transverse joints of 2-planes in matrix space (Section 4), and a fixed-projectivity bound by quadratic Cremona path collisions and a rich-curve decomposition (Sections 5–7).

## 2. Direct cubic-field reduction, including all exceptional cases

### 2.1 No unit pairs

The normal closure of a cubic field has group C3 or S3. Distinct such normal closures are incomparable: a proper quotient of either group has order not divisible by three. Thus, if x,y were a unit pair, in a common finite Galois closure E/K the normal subgroup Gal(E/N_x) would act transitively on the three conjugate points of y. (Its restriction to N_y is a nontrivial normal subgroup of C3 or S3, hence contains the transitive C3.) All three conjugates y_i satisfy (x-y_i)·(x-y_i)=1, where the dot product is extended bilinearly over C.

The conjugate set is invariant under ordinary complex conjugation and contains the real y. It cannot be collinear: its line would be real-defined with a nonzero real direction, and the unit quadric about real x restricts to a genuine degree-two polynomial on that complex line. Thus the y_i are affinely independent as three points. Their common unit centers satisfy two independent affine linear equations, leaving a complex affine line invariant under conjugation and containing real x. This line has nonzero real direction and intersects the unit quadric about y in at most two complex points. But all three distinct conjugates of x are common centers, since Gal(E/K) permutes the full set of y_i. Contradiction.

### 2.2 One global elementary abelian label group

Take E to be the compositum of the N_x, and let G_0=Gal(E/K). It embeds in the product of the groups G_x=Gal(N_x/K), each C3 or S3. Let V be the kernel of the product map to G_x/C3 (where the C3 is the unique order-three subgroup of G_x). Then V is elementary abelian of exponent three and G_0/V is elementary abelian of exponent two. The restriction of V to each G_x is surjective onto C3: otherwise G_x would be a quotient of the 2-group G_0/V. Each vertex thus supplies a nonzero projective linear label in V* over F3, with kernel H_x=V intersect Gal(E/N_x).

**The labels are distinct globally, not just within affine classes.** Suppose H_x=H_y=H. It is normal in G_0. In G_0/H let C=V/H, a normal C3, and Q=G_0/V. Put J_i=Gal(E/N_i)/H for i=x,y. Each J_i has trivial intersection with C, injects into Q, and centralizes C by normality and trivial intersection. Its image in Q is exactly the kernel of the conjugation character Q -> Aut(C): indeed on the quotient G_i the centralizer of the normal C3 is C3, and any element whose image is in this C3 can be multiplied by an element of V to kill that image. The images of J_x,J_y in Q are therefore equal. For any q in their common image the two lifts in J_x and J_y both have order dividing two and centralize C; they differ by an element c of C. Since (c j)^2=c^2 for such a lift j, they must be identical. Hence J_x=J_y, so N_x=N_y, a contradiction.

This proves injectivity of the projective V-labels without needing the general cross-compositum or affine classification results. Those earlier results remain valid inputs for other prime degrees.

### 2.3 Arbitrary center, thinning, and genuine nets

For n<=3 the bound is trivial. If P is coplanar, its containing plane cuts out a circle of radius at most 1/2; if the radius equals 1/2 then n<=3 by hypothesis, and otherwise H=0. Hence assume four affinely independent vertices x_1,...,x_4. Their center c is determined by the independent linear system

$$
2(x_i-x_1)\cdot c=|x_i|^2-|x_1|^2\quad(i=2,3,4).
$$

It lies in the compositum of those four coordinate fields. Let W be the subgroup of V fixing their four normal closures. Its codimension d in V is at most four, and it fixes c. Set F_0=E^W; E/F_0 is elementary abelian of exponent three.

Pass to actual directions X=[x-c] in P^2(C). They are distinct, since on the real sphere a repeated direction would give an antipodal (unit) pair. Every diameter-one circle on three sphere points is a great circle, and conversely every proper collinear triple of directions gives such a circle. No projective line contains four actual directions. Thus H=G, any pair lies in at most one counted triple, and each point lies in at most (n-1)/2. Since U=0, a minimum enclosing ball of diameter one must be supported by all three points and F<=H.

Restrict V-labels to W. At most (3^d-1)/2 labels vanish, and every nonzero projective label has at most 3^d preimages (normalize its representative on W and extend to V). Delete O(n) triples with a vanishing label or a repeated nonzero restricted label. Randomly retain one actual vertex per remaining nonzero projective label. Every remaining triple survives with probability at least 3^(-12). It suffices to bound the number of triples for every such retained set of m<=n vertices; from now on all projective W-labels are nonzero and distinct.

The projective orbit of X under W has size three and the same stabilizer as x. Indeed if w fixes its direction then w(x-c)=lambda(x-c), with lambda^2=1 by the sphere equation. Since w^3=1, c is fixed, and lambda=+/-1 is fixed by w, lambda must be +1. The coordinate field orbit under V is regular under its cyclic quotient, giving the asserted stabilizer. Distinct projective labels give disjoint W-orbits.

If the three labels of a counted triple are linearly independent, one can fix two vertices by an element of W that cycles the third. The entire orbit of the third lies on their common projective line. This line is determined by that orbit and contains at most three actual directions, so such triples can be charged at most once to each vertex: O(m). Otherwise the distinct labels span dimension two. Index the three orbits modulo 3 by representatives of the labels so that

$$
A_i,B_j,C_{i+j}\text{ are collinear for every }i,j\in\mathbb F_3,\qquad
A_0=A,\ B_0=B,\ C_0=C.
$$

This follows by applying W to the actual triple; the two independent labels have surjective joint evaluation. If a line contains two points of one orbit and one of another, use an element fixing the first orbit and cycling the second to put the entire second on that line; then use an element fixing the second and cycling the first to put all of the first on the same line. The net equations put all of the third there as well. Such all-collinear degeneracies again cost O(m), each orbit determining its line. For every remaining triple the three orbits are a genuine dual 3-net: any mixed line contains precisely one point of each component, and the addition table is as displayed. We count these remaining triples.

A useful global fact: if two distinct-label orbits A and B are both noncollinear, no B-point lies on a side of the A triangle (even if A,B belong to no common net). Otherwise an element of W fixing A pointwise and cycling B would put all B on that side. The same holds with A,B exchanged.

## 3. Nets having a collinear component: O(m^(3/2))

This section independently reconstructs the mathematical proof of A88, exact manuscript blob 656007f012316d832a4d34e0973dbcf79922a5c4 at commit 6eebb9ba82a47b5f3eaf487ebab101e49ee3ff92. The stated rank-one pencil bound and its conic-line application are ACCEPTED mathematically. This is one independent review of that companion, not a second review of the present manuscript or a claim of external priority.

### 3.1 Common cyclic projectivity

Whenever A is noncollinear, choose A_i=e_i as homogeneous coordinates. Every B_j=(x_j,y_j,1) and C_k=(u_k,v_k,1) has all coordinates nonzero by the genuine-net property. The lines with A_0,A_1 give v_k=y_k, u_k=x_(k-1). The lines with A_2 give x_j y_(j+2)=y_j x_(j+1). Consequently x_j y_(j+2)=K_1 independent of j. Set Y=y_0 y_1 y_2. The projective matrix

$$
T(X,Y',Z)=(K_1 Z,(Y/K_1)X,Y')
$$

sends A_i to A_(i+1), B_j to B_(j+1), C_k to C_(k+2); this follows by substitution using x_j y_(j+2)=K_1. It cubes to Y times the identity, with three distinct eigenvalues. In suitable coordinates and scaling it is diag(1,zeta,zeta^2) for a primitive cube root zeta.

If one orbit is collinear and another is not, permute and reindex so A is noncollinear and C collinear. C's invariant line can be taken as X_0=0 in this eigenbasis (cyclically permute eigenvectors and rescale T). Write

$$
A_i=(1,a\zeta^i,b\zeta^{2i}),\quad
B_j=(1,c\zeta^j,d\zeta^{2j}),\quad
C_k=(0,u\zeta^{2k},v\zeta^k).
$$

Here a,b,u,v are nonzero and B is off C's line by genuineness. Expansion of the determinant gives the two independent character coefficients cv+bu=0 and av+du=0. Thus c,d are nonzero, ab=cd, and A and B lie on the smooth conic X_1 X_2=ab X_0^2. The C-line is the chord joining its two T-fixed points. In particular there are exactly two cases involving a collinear orbit: three lines, or two orbits on a conic and the third on its fixed-point chord.

### 3.2 Three-line case

The orbit lines cannot concur: in coordinates with common point (0:0:1), the points have representatives (0,1,a_i),(1,0,b_j),(1,1,c_k) and the net gives c_(i+j)=a_i+b_j. Consecutive increments would be a nonzero additive element of order three in characteristic zero. In the nonconcurrent case take the lines as coordinate sides, with representatives (0,1,a_i),(b_j,0,1),(1,c_k,0), all parameters nonzero. The relation is 1+a_i b_j c_(i+j)=0. Consecutive ratios force an order-three projectivity of each orbit line, whose two fixed points are its intersections with the other lines. This pair is intrinsic to the orbit: three distinct points and their cyclic permutation determine a projectivity, and reversing the cycle leaves the same fixed points. Form a graph with these fixed points as vertices and the distinct intrinsic pole pairs as edges. It has at most m edges, each determining a line with at most three actual vertices. Each net gives a graph triangle, with at most 27 actual triples for each. Ordering graph vertices by nondecreasing degree gives forward outdegree at most sqrt(2m), so there are O(m^(3/2)) triangles.

### 3.3 Intrinsic matrices and rank-one pencils

Adjoin zeta to F_0, writing k=F_0(zeta); the degree divides two and the elementary abelian 3-extension E/F_0 retains its Galois group after this scalar extension. For a noncollinear orbit and one cyclic ordering, its projective point field over k is a cyclic cubic L/k. Choose t with sigma(t)=zeta t for the generator sigma of Gal(L/k). Such an eigenvector exists by diagonalizability of the order-three k-linear operator; if one nontrivial eigenspace is present, squaring a nonzero element supplies the other. The eigenvectors with the same eigenvalue differ by k*-scalars. For the three projective orbit vectors v_i, define

$$
D=[v_0\ v_1\ v_2]\operatorname{diag}(t,\zeta t,\zeta^2t)[v_0\ v_1\ v_2]^{-1}.
$$

Galois permutes its eigenvalues and eigenlines compatibly, so D is over k. Its projective class is independent of column scalings and choice of t, with irreducible characteristic polynomial X^3-t^3, since t has degree three. The reverse ordering supplies the class of D^(-1). Its eigenlines recover the orbit. Thus the at most 2m intrinsic projective matrix classes determine their actual vertices (one per orbit after thinning).

For any N projective matrix classes represented over a characteristic-zero field by irreducible characteristic polynomials X^3-alpha, call a projective line containing two classes and a rank-one point a rank-one pencil. A pencil has only one rank-one point, since a line spanned by two rank-one matrices contains no invertible matrix. That point is k-rational, by uniqueness and Galois invariance on the k-line. The sum of the numbers of classes on all such pencils is at most N+sqrt(6)N^(3/2). Here is the full codegree argument.

Join A,B if their line is such a pencil. For any distinct A,B, consider a common neighbor C off their common pencil (if any). Choose representatives so C=A+R=t B+S with rank-one R,S, t nonzero. Then D=A-t B=S-R is nonzero of rank at most two; at most three values of t occur since det(A-t B) is a nonzero cubic polynomial. For R=u v of rank one, the trace and squared trace of A and C both vanish, so tr R=0, R^2=0, tr(AR)=0; hence v annihilates u,Au. The same argument applies to D if D has rank one, using A,tB. Irreducibility implies independence over k of u,Au for u nonzero, and of v,vA for v nonzero.

If D has rank two, let U=im D and K_0=ker D. From its expression as a difference of two rank-one matrices, u lies in the plane U, and v kills the line K_0. With q spanning K_0, det(u,Au,q)=0. This quadratic on U is not identically zero: if q belongs to U, identical vanishing would make U invariant under A; otherwise projection U -> k^3/K_0 identifies the projected action of A with an endomorphism sending every vector to a multiple of itself, hence a scalar lambda, which gives a nonzero kernel of A-lambda I by dimension. Both contradict irreducibility. There are at most two projective u, and for each the projective v is forced by its annihilation of u,Au. For each rank-one direction R_0 so obtained, the determinant of D+s R_0 on k^3/K_0 -> U is affine in s (rank-one perturbation) and nonzero at s=0; at most one s makes it singular. Thus at most two common neighbors for this t. If D has rank one, R and D share their image or row space (else D+R=S has rank two); the trace and squared-trace annihilation conditions force them proportional in either case. Then C lies on the pencil AB, excluded. The codegree outside a common pencil is therefore at most six.

If d_A is the number of distinct pencils through A, choose one other class on each. Each pair of pencils through A gives two distinct endpoints B,C for which A is an off-pencil common neighbor. Thus sum_A binom(d_A,2)<=6 binom(N,2), and Cauchy-Schwarz gives the claimed incidence bound.

For a conic-line net use conic coordinates (1,s,s^2) with the fixed poles at 0,infinity. The common T multiplies s by the same primitive cube root for both noncollinear orbits, up to simultaneous reversal. Their corresponding intrinsic matrices, in these coordinates up to scalar, are

$$
M(\alpha)=\begin{pmatrix}0&1&0\\0&0&1\\\alpha&0&0\end{pmatrix},\qquad
M(\beta)=\begin{pmatrix}0&1&0\\0&0&1\\\beta&0&0\end{pmatrix}
$$

where alpha=s_A^3, beta=s_B^3 are different by disjointness. Indeed M(s^3)(1,s,s^2)^T=s(1,s,s^2)^T. The difference is rank one. The pencil has a unique pole chord, intrinsic even if another conic occurs: its rank-one point R=e_2 e_0^T has kernel U=span(e_1,e_2), and for any invertible member M, M(U)=span(e_0,e_1). Their intersection is span(e_1); its images under M and M^(-1) are exactly the pole points e_0,e_2. This construction is invariant under conjugating the matrices. Each pencil containing r classes supplies at most O(r) triples, since the fixed chord has at most three actual vertices and each conic vertex with a line vertex determines at most one triple. Summing the pencil incidences proves O(m^(3/2)) for conic-line nets, with no conic uniqueness assumption. This completes the collinear-orbit cases.

## 4. All-noncollinear nets give transverse matrix-plane joints

Assign each remaining all-noncollinear net one common cyclic projectivity T from Section 3.1 (choose an ordering with C cycled in reverse). Let S_T consist of actual vertices whose orbit is noncollinear and is cycled by T; put r_T=|S_T| and h_T=number of assigned triples. Only consider T with h_T>0. For two distinct-label noncollinear orbits there are at most four projectivities cycling both: choose one of two orientations on each, and the images of the three A-points and one B-point specify a projective frame by the global mixed-side exclusion in Section 2.3. Hence the set of T is finite and

$$
\sum_T {r_T\choose 2}\le4{m\choose 2},\qquad
\sum_T r_T^2=O(m^2)
$$

since r_T>=3.

For a noncollinear orbit A, the matrices sending each of its three eigenlines cyclically forward, allowing zero images, form a three-dimensional linear space; its projectivization Pi_A^+ is a 2-plane. Reverse gives Pi_A^-. Both lie in the traceless projective space P^7 (their matrices have zero diagonal in the A-orbit basis). Use the indexed collection of at most 2m such planes. A common T lies in the appropriate orientation plane for each orbit. We show the three planes of a genuine all-noncollinear net span a projective P^6 through T, i.e. have six independent tangent directions.

Diagonalize T=diag(1,zeta,zeta^2). Write A=(1,a,b), B=(1,c,d), C=(1,e,f); all six parameters are nonzero, because any zero coordinate puts the orbit in an invariant line. Use A_i=T^i A, B_j=T^j B, C_k=T^(-k)C. The determinant of the net triple is

$$
\zeta^{i+2j}(ad+cf+be)-\zeta^{2i+j}(bc+de+af)=0.
$$

Taking two distinct characters gives ad+cf+be=bc+de+af=0. Define P=ab-cd, E_1=bc^2-a^2d, F_1=ad^2-b^2c. Thus Pe=E_1, Pf=F_1.

The centralizer of the three A-orbit lines is spanned by I,D_A,D_A^2, where

$$
D_A=\begin{pmatrix}0&1&0\\0&0&a^2/b\\ab&0&0\end{pmatrix}.
$$

Indeed D_A has eigenvector (1,a zeta^i,b zeta^(2i)) with eigenvalue a zeta^i; these eigenvalues are distinct. Its cyclic plane through T is the projectivization of T span(I,D_A,D_A^2). Similarly for B,C. In the T-eigenbasis the D matrices lie in one three-dimensional cyclic off-diagonal space and their squares in the opposite off-diagonal space. The crucial determinant identity, with N(x,y,z)=x^3+y^3+z^3-3xyz, is

$$
\det\begin{pmatrix}
 b&a^2&ab^2\\
 d&c^2&cd^2\\
 F_1P^2&E_1^2P&E_1F_1^2
\end{pmatrix}
=N(ab,ad,bc)N(cd,ad,bc).
$$

It is a polynomial identity by expansion, kernel-checked over arbitrary commutative rings in the accompanying Lean file. Substituting Pe=E_1, Pf=F_1 makes the left side P^3 times the determinant of the cyclic entries of D_A,D_B,D_C scaled by b,d,f.

Both norm factors are nonzero. For example the three side determinants det(A_0,A_1,B_j), divided by zeta^2-zeta, are ab+zeta^(2j-1)ad+zeta^(j+1)bc. Their product is N(ab,ad,bc), using the third-root factorization. Each is nonzero by mixed-side exclusion. Exchanging A and B yields the other factor. Thus P is nonzero and the three D matrices are independent. Swapping the second and third coordinates, and replacing zeta by zeta^2, gives the identical argument for the three opposite cyclic spaces: the resulting cyclic matrix is projectively D_A^2 (its eigenvalues are proportional to (a zeta^i)^2), and similarly for B,C. Hence the six matrices D_A,D_B,D_C,D_A^2,D_B^2,D_C^2 are linearly independent. They are also independent of I. Left multiplying by T proves the desired span.

Project the traceless P^7 generically onto P^6 from a point outside the finite collection of these projective 6-spaces, all indexed planes, and connecting lines between distinct T. Every relevant span projects isomorphically and distinct T remain distinct. Choose an affine chart containing all those images, and use the projected indexed planes as a multiset of at most 2m affine 2-flats. Each assigned triple gives a distinct choice of three indexed planes whose directions span the ambient affine 6-space at the image of T. Thus [TYZ, Theorem 1.10(b)] for joints with multiplicities (one family, k=2, multiplicity m_i=3) gives

$$
\sum_T h_T^{1/2}=O(m^{3/2}).
$$

The multiset formulation avoids any issue of coincident indexed planes under projection. All transversality has been proved in characteristic zero; no finite-field incidence bound is presumed.

## 5. Fixed T: Cremona maps and the light-set estimate

Fix T, writing S=S_T and N=|S|. For each A in S there is an injective oriented linear label ell_A:W -> F3, defined by wA=T^(ell_A(w))A. W acts cyclically on the orbit, so this is a nonzero homomorphism, and different projective labels ensure these linear labels are distinct. For each assigned net, ell_A+ell_B+ell_C=0 by the chosen common T and the original addition table (A,B forward and C reverse). It is not necessary to assume T is defined over the fixed field.

In the T-eigenbasis put A=(1,a,b). For arbitrary B=(X,Y,Z) define the quadratic rational map

$$
R_A(B)=[abX^2-YZ:\ bY^2-a^2XZ:\ aZ^2-b^2XY].
$$

For an assigned net with B=(1,c,d), the determinant equations of Section 4 show C=R_A(B). In homogeneous form the coordinates are a_1 a_2 b_0^2-a_0^2 b_1 b_2 and its cyclic permutations, so R_A(B)=R_B(A) projectively where defined. By the same net equations or the involution below, any ordering of the triple satisfies the completion rule.

Let L_A=diag(1,a,b). Then R_A=L_A R_1 L_A^(-1), where R_1=(X^2-YZ,Y^2-XZ,Z^2-XY). The Fourier coordinates U=X+Y+Z, V=X+zeta Y+zeta^2 Z, W'=X+zeta^2 Y+zeta Z conjugate R_1 to (VW',UV,UW'), standard quadratic Cremona followed by swapping the last two coordinates. In particular R_1 and R_A are involutions, their three ordinary base points are the three orbit points (the Fourier coordinate points for R_1), and their only contracted curves are the three sides of the base triangle, each sent to a base point. They are isomorphisms on the complement of those sides. The Fourier identities and involution are kernel-checked in Lean.

**Distinct compositions.** For ordered distinct A,D in S, the composition R_D R_A has degree four and its proper base points of multiplicity two are exactly the three A-orbit points. To prove this, compose the three homogeneous quadratics directly. No common irreducible factor is possible: a common factor curve must, at its generic point, be contracted by R_A to a base point of R_D. Only the A sides contract, to A-base points, disjoint from D's orbit. At each A-base point the initial linear parts of R_A span a two-dimensional space (as for ordinary quadratic Cremona at a coordinate point). The composed polynomials vanish to order at least two, and not all to higher order since the R_D quadratics cannot vanish identically on the projective line of these initial parts: R_D has finite base locus. At points other than A-base points, the only base points of the composition are R_A(D_i). All D_i avoid the A sides by the global mixed-side property, so these points are in the isomorphism locus and are simple. This proves the claimed multiplicity description.

Equal degree-four rational maps represented by reduced homogeneous triples have proportional polynomial triples, hence the multiplicity-two proper base sets recover the orbit of A. Distinct labels and thinning identify A itself. Cancelling its involution recovers R_D, whose base set identifies D. Thus ordered distinct centers give pairwise distinct maps; the N diagonal choices A=D all give identity and do not coincide with degree-four maps. There are at most 2N^2 ordered pairs of center pairs giving identical compositions. For any two different compositions their agreement locus is contained in the zero set of a nonzero homogeneous cross-product polynomial of degree at most eight.

Let M>=10 be a threshold. Remove successively the points on any irreducible complex projective curve of degree at most eight containing at least M still-present points, until none remains. Call the removed disjoint groups S_i on curves Q_i, sizes m_i, and the leftover S_0. The number of groups r is at most N/M; the chosen curves are distinct. Every such irreducible curve meets S_0 in fewer than M points. No Q_i is a line, by the no-four condition.

Count the assigned triples touching S_0. Make a bipartite graph on S_0 and a copy of S, with edge (B,C) when some assigned triple is {A,B,C}. The center A is unique by no four collinear; C=R_A(B). Write L for the edge count, at least the number of these triples. For endpoints B,B' in S_0, let p_(BB') count ordered paths B-C-B', including repeated endpoints. A path with centers A,D is completed by B'=R_D R_A(B). Cauchy-Schwarz twice gives

$$
\sum_{B,B'}p_{BB'}^2\ \ge\ L^4/N^4.
$$

Indeed the total path count is sum_C deg(C)^2 >= L^2/N, and there are at most N^2 endpoint pairs. A collision of two paths with centers A,D and A',D' has

$$
\ell_{B'}=\ell_B+\ell_A-\ell_D=\ell_B+\ell_{A'}-\ell_{D'}.
$$

Thus any three centers determine the fourth, using injectivity of labels. The collision is determined by B and those four centers (the intermediate points are uniquely completed). There are at most N^3 center quadruples for distinct compositions, each with at most 8M possible B in S_0 by the degree-eight agreement polynomial and its irreducible factors. For identical compositions there are at most 2N^2 center-pair pairs, with at most N choices of B. Consequently

$$
L^4/N^4\le 8MN^3+2N^3,\qquad
L=O(N^{7/4}M^{1/4}).
$$

This is a uniform bound without assuming uniqueness of a supporting cubic or a bounded number of projectivities per single orbit.

## 6. Rich curves, including the exceptional cubic

Choose M=max(10,ceil(N^(15/17))). Then r<=N^(2/17) and the light contribution is O(N^(67/34)).

For three chosen curves (allow repeats), use [RSZ, Theorem 6.1], the complex collinear-triple bound on irreducible plane curves of bounded degree. A generic affine chart contains all actual points. Outside the exceptional union that is a line or cubic, the bound is

$$
O(m_i^{1/2}m_j^{2/3}m_k^{2/3}+m_i+m_i^{1/2}(m_j+m_k)).
$$

All curves here have degree at least two, so distinct curves have union degree at least four. A repeated conic contains no proper collinear triple. The only possible exception needing treatment is three copies of the same irreducible cubic. Summing all other ordered triples of groups by concavity of the powers gives

$$
O(r^{7/6}N^{11/6}+r^2N+r^{3/2}N^{3/2})=O(N^{67/34}).
$$

It remains to bound assigned nets wholly within each irreducible cubic group.

### 6.1 Cubic descent using ten actual points

For a chosen irreducible cubic Q containing m_i>=10 points of its assigned group, return to the original projective coordinates over E before diagonalizing T. Ten distinct E-points on Q determine its cubic equation uniquely up to scale, by Bezout (a different cubic has at most nine intersections with an irreducible cubic). Linear equations through the ten points give an equation over E. Let W_Q be the subgroup of W fixing those ten actual points. Its codimension in W is at most ten, and it preserves Q by uniqueness; normalized coefficients lie in E^(W_Q). This does not presume Q is W-stable or that three-point orbits determine it. Restricting the distinct W-labels to W_Q and later to a subgroup of codimension at most three more leaves bounded label multiplicities.

For a smooth Q adjoin the splitting field of its nine flexes over E^(W_Q). Its Galois group embeds in AGL_2(F3) of order 432=16*27 (choose one flex as origin; the nine flexes form a torsor under 3-torsion). For a nodal cubic the three smooth flexes have splitting group inside S3; for a cuspidal cubic there is one. In all cases the subgroup W_0 of W_Q that acts on the compositum fixing this flex field has index at most 27: the intersection of E with the flex field has degree a power of three dividing the flex splitting degree. Thus codim_W W_0<=13. Remove actual points whose restricted labels on W_0 vanish; there are at most (3^13-1)/2, giving O(m_i) removed triples since each vertex lies in at most (m_i-1)/2. Every remaining point of Q has its full three-point orbit on Q (W_0 acts nontrivially and preserves it). If Q is singular its unique singular point is W_0-fixed, so the remaining orbits are smooth.

Choose a flex as group origin, and let Gamma be the group of smooth points over the compositum with the flex field. The standard chord group law on an irreducible plane cubic has three distinct collinear smooth points summing to zero. Over the algebraic closure it is elliptic, multiplicative or additive, with |Gamma[3]|<=9. The subgroup W_0 fixes the origin and all 3-torsion, acts by group automorphisms, and preserves the full orbit of each surviving point. For an assigned net entirely in Q, all its conjugate collinearities now lie on Q. Subtracting consecutive equations A_i+B_j+C_(i+j)=0 shows the orbits are translates of a common nonzero order-three element, with signs according to the indexing. For every actual point X participating in such a surviving net, phi_X(w)=wX-X is therefore a homomorphism W_0 -> Gamma[3] (W_0 fixes 3-torsion). On the subgroup generated by these points the assignment X -> phi_X is additive; differences under each w distribute over sums. Equality of two maps implies equality of their kernel hyperplanes in W_0. Every restricted nonzero projective label on W_0 has at most 3^13 original projective W-labels as preimages. Thus this homomorphism to a group killed by three has uniformly bounded fibers on the active set.

### 6.2 A direct p=3 additive-energy improvement

Here is the quantitative estimate in full. Suppose A is a finite subset of an abelian group Gamma with |Gamma[3]|<=9, and there is a homomorphism on the generated subgroup to a group killed by three with at most M_0 preimages per value on A. If |A|=s and t ordered triples satisfy a+b+c=0, put rho=t/s^2. For t>0 Cauchy-Schwarz on the representations of -A gives additive energy at least rho^2 s^3. [RS, Theorem 1.2] with K=rho^(-2), epsilon=1/4 gives B subset A of size b>=rho s/2 and |B-B|<=D b with D<=C rho^(-8). Plunnecke's inequality yields a nonempty B' subset B with |B'-3B|<=D^3 |B'|, where 3B means the threefold sumset. The Ruzsa triangle inequality through B' gives |B-3B|<=D^4 b. In particular

$$
|B-3.B|\le D^4 b
$$

where 3.B is the dilation. On the other hand a collision a-3b=a'-3b' forces equal homomorphism labels of a,a'. Each value has at most 9M_0 preimages as ordered pairs, hence |B-3.B|>=b^2/(9M_0). Thus rho s/2<=9M_0 C^4 rho^(-32), giving t=O_{M_0}(s^(2-1/33)). This direct four-power estimate improves the binary-dilation denominator 57 specifically at p=3.

Apply this with the active points of Q and M_0=3^13. All surviving assigned triples sum to zero. Including the removed O(m_i) triples gives O(m_i^(2-1/33)) for this cubic. The groups S_i are disjoint, so summing over cubic groups costs O(N^(2-1/33)), which is smaller than O(N^(67/34)). Together with the other rich and light contributions,

$$
h_T=O(r_T^{2-1/34})
$$

with an absolute constant. In particular this estimate handles arbitrary overlap of all potential net-supporting cubics, rather than trying to partition nets by unique cubics.

## 7. Global conclusion

We have the weighted-joint estimate sum_T sqrt(h_T)=O(m^(3/2)), pair budget sum_T r_T^2=O(m^2), and the fixed-T bound h_T<=C r_T^(2-1/34). Split at R=m^(34/69). For r_T<=R, use h_T<=sqrt(h_T) sqrt(C) R^(1-1/68); the sum is O(m^(3/2) R^(1-1/68))=O(m^(2-1/69)). For r_T>R use h_T<=C R^(-1/34) r_T^2; the sum is also O(m^(2-1/69)). All-collinear and independent-label degeneracies cost O(m), the collinear-orbit nets O(m^(3/2)), and initial deleted triples O(n). Reversing the constant-loss thinning proves the theorem.

The exponent is uniform for all real base subfields, including nonsplit cubic normal closures, all sphere centers, and every n. No origin-flex rationality or global support-uniqueness hypothesis has slipped into the statement. For p=3 the fixed-prime gap is now rigorously positive at author level. The unrestricted-in-field and general noncospherical restricted exponent, optimal fixed-prime constant, and scoped external priority remain open.

## 8. Reproducibility, sources, and review obligations

The exact algebraic identities in Sections 4–5, including the nonvanishing implication from the two net equations and side norms, are verified by [P3CremonaJoints140.lean](../sims/P3CremonaJoints140.lean) under Lean 4.36.0-rc2 with warningAsError and autoImplicit false. Eighteen named declarations check the generic commutative-ring/field determinant, mixed sides, character, eigenvector, Fourier and Cremona identities, mod-three path-label collision, and exponent arithmetic. Axioms printed are only standard propext, Classical.choice, Quot.sound or none. The geometric, Galois, incidence and additive-combinatorial assembly is a prose proof, not an end-to-end Lean formalization.

- [TYZ] J. Tidor, H.-H. H. Yu, Y. Zhao, Joints of varieties, Geom. Funct. Anal. 32 (2022), 302–339, [DOI](https://doi.org/10.1007/s00039-022-00597-5), Theorem 1.10(b), weighted version for one multiset of 2-flats, three per joint in dimension six.
- [RSZ] O. E. Raz, M. Sharir, F. de Zeeuw, Polynomials vanishing on Cartesian products: The Elekes-Szabo theorem revisited, Duke Math. J. 165 (2016), 3517–3566, [arXiv:1504.05012](https://arxiv.org/abs/1504.05012), Theorem 6.1, the asymmetric complex collinearity bound and line/cubic exception.
- [RS] C. Reiher, T. Schoen, Note on the theorem of Balog, Szemeredi, and Gowers, Combinatorica 44 (2024), 691–698, [DOI](https://doi.org/10.1007/s00493-024-00092-5), Theorem 1.2. The Plunnecke and Ruzsa triangle inequalities are standard.
- Classical chord-and-tangent group law for smooth points of an irreducible cubic, including the nodal and cuspidal cases: see e.g. Korchmaros–Nagy–Pace, 3-nets realizing a group in a projective plane, J. Algebraic Combin. 39 (2014), 939–966, Props. 2.1–2.2. Their order>=4 algebraization theorem is not invoked here.

The prior partial milestones are [A69 flex-kernel](p3-flex-field-kernel-agent69.md) (fixed W-stable smooth support) and [A88 rank-one pencils](rank-one-pencils-p3-agent88.md) (all nets with a collinear component). The new global closure of the all-noncollinear branch is Sections 4–7, and Section 2 is a direct proof of the cubic-field reduction. Independent reviewers should especially check the six-direction transversality and weighted-joints multiplicity, the proper base multiplicities of R_D R_A and path-collision injection, the asymmetric rich-curve summation, and ten-point descent followed by the flex-field restriction. The prior proof blobs have not been overwritten by this manuscript. This is a complete companion solution under the stated restricted arithmetic hypotheses, not a new original MO problem solution or an internally verified result until independent review.
