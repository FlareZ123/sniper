# Critical width seven: exclusion of every proper determinant section

Agent89, 2026-12-07. Analytic continuation of the [proper-section orbit reduction](width-seven-curve-orbits-agent89.md) (blob a253a2ac91f864cb08dbc2cf3586ada81da5ab8a), [determinant surjectivity](width-seven-determinant-surjectivity-agent89.md) (blob 74f6a2b43bb89e09bc4c14a853e0b4cff925148a), and [projection-basepoint theorem](width-seven-projection-basepoints-agent89.md) (blob 2e0ca41d8ff549c691c9fabc4899d166d6be97ea). Independent review and external priority pending.

**Theorem.** For every prime power q>1000, a rank-six 2-club W in K^2, K=F_(q^7), cannot have a proper one-dimensional determinant section. In particular every hypothetical such club has surjective determinant map and an excess-dimensional determinant-zero Grassmannian section. The remaining rational-septic configuration is impossible in every characteristic. This does not yet exclude excess-dimensional sections.

## 1. Input and coefficient normalization

Let F=F_q, E=F_(q^2), L=F_(q^14)=KE. Work over an algebraic closure when discussing geometric points. Assume the determinant section C is proper. By the three frozen inputs, C is a reduced union of two smooth rational degree-seven curves Gamma, Gamma', conjugate over F. They intersect at seven distinct ordinary nodes P_i of Frobenius orbit length seven, and at the rational head X with intersection length two and common rational tangent. These are all the singularities. The head tangent space has dimension two, and every coordinate projection pi_i:W -> k^2 has exactly one zero-projection plane P_i. On Gamma its slope map is degree two, and the projection vanishes simply at P_i. Its image as a map from the tautological rank-two bundle is O(-3), and that bundle splits O(-3) plus O(-4). The curve Gamma is defined over E and has the rational point X, hence is P1 over E. The seven nodes on it form a degree-seven orbit over E.

Normalize W={(h+f(x),x): h in H=<1,theta>_F, x in D}, where theta has degree seven, D has dimension four and f is F-linear. Write E_theta = D intersect theta^(-1)D, of dimension two. In the graph chart at X, a tangent vector is the linear map H -> D taking h to d h for d in E_theta. The common tangent line is F-rational, so choose a nonzero d in K spanning it. Apply the K-linear denominator rescaling by d^(-1). It preserves the club, and now the common tangent is multiplication by 1. In particular H is contained in D and 1 is in E_theta.

Choose an affine parameter t on Gamma=P1_E with X at infinity, scaled so that its derivative in the local parameter 1/t is the map h -> h just normalized. Use a splitting of the tautological bundle over E to write its two polynomial column vectors
v(t)=v_3 t^3+v_2 t^2+v_1 t+v_0, 
u(t)=u_4 t^4+u_3 t^3+u_2 t^2+u_1 t+u_0
in W_E, where the subscript labels vector coefficients. The coefficient vectors v_3 and u_4 are a basis of X_E; write them as (h_1,0),(h_2,0), respectively. Then h_1,h_2 are an E-basis of H_E (both viewed in L); the denominator coordinates of v_2,u_3 are h_1,h_2, respectively, by the tangent normalization. We will use the two coordinate functions of a vector as its numerator and denominator, not the coefficient subscripts.

Every nonzero vector of H_E has nonzero image in every split embedding, since theta has degree seven over E. For each i, the projection of the unique O(-3) summand to the image line bundle O(-3) is a nonzero constant: if zero, the map O(-4) -> O(-3) would have to be surjective, which a linear section cannot be. Thus pi_i(v(t)) is a primitive degree-two slope pair multiplied by the single linear basepoint factor at P_i. The same factor divides pi_i(u(t)). As pi_i(v),pi_i(u) are proportional and the reduced slope pair is primitive, their ratio is a polynomial of degree at most one, and has degree one by the leading numerator coefficients. In L[t]^2 this gives the exact identity
u(t)=(c t+e)v(t),    c=h_2/h_1 in L, e in L.
The letter e denotes a field element, not an extension degree. Since h_1,h_2 are independent, c has degree seven over E. The seven split graph parameters (c_i,e_i) are consequently distinct, with distinct first coordinates c_i, and form a single Frobenius^2 orbit.

## 2. The minimal cubic column spans a four-space

Any two distinct planes of C are disjoint as vector subspaces: if two meet in a vector line, the Grassmannian projective line between their Pluecker points consists entirely of planes sharing that line, lies in the same determinant linear section, and is impossible in the union of two irreducible septics. In particular the map t -> [v(t)] into P(W) is injective on geometric points. Its pullback of O(1) is O(3), since the O(-3) summand is a subbundle of the trivial W-bundle.

Let V_0 be the E-span of v_0,...,v_3. It has dimension at most four. If dimension one, the map is constant, contrary to injectivity. If dimension two, the degree-three map to a projective line, being geometrically injective, is purely inseparable of degree three. Every coordinate slope of degree two factors through this map, impossible by degrees of function-field extensions. If dimension three, the nondegenerate plane image has degree three and the map is birational, since its degree times the image degree equals three. The image is an integral rational plane cubic of arithmetic genus one, so has exactly one singular point of delta one. Injectivity implies a single branch over the singularity, and the derivative of the normalization vanishes there: a nonzero derivative would give a local parameter in the completed image local ring, making it regular. The singular point and its unique preimage t_0 are E-rational, so t_0 is not any of the degree-seven basepoints P_i. All seven coordinate slopes, obtained from the nonzero projections of v(t), then have zero derivative at t_0.

This is impossible. At any P of C having rank-one projection in all seven coordinates, the common linear kernel of the seven prescribed slope equations on W has dimension exactly two, namely P; otherwise its Grassmannian of two-planes would be a surface or larger contained in C. If all slope derivatives of a first-order deformation vanish, its tangent map P -> W/P takes each vector, modulo P, to that common kernel, and is zero. Hence the slope tuple has injective differential at such P. Since Gamma is smooth as an embedded curve, its nonzero tangent cannot have all seven slope derivatives zero. This also applies at X to the tangent of Gamma. The plane-cubic case is excluded. We conclude dim V_0=4.

Consequently, in the dual section space V=W_E^*, embedded by evaluation on (v,u) into H^0(O(3)) plus H^0(O(4)), the projection to the first factor is surjective and its kernel
J={ (0,j): j in J_0 } 
has dimension two. Write S_d for binary forms of degree d, and choose an E-linear lift T:S_3 -> S_4 of the induced map S_3 -> S_4/J_0. Then
V={ (p,T(p)+j): p in S_3, j in J_0 }.
The two-dimensional space J_0 is the annihilator of V_0 in W_E^*, expressed as quartic sections on the second summand.

## 3. Seven pencils force a common determinantal factor

Use binary variables x,y (t=x/y). For a graph line in O(3) plus O(4) given by multiplication by c' x+e' y, its sections belonging to V are the kernel of the map
M(c',e',z): S_3 -> S_4/J_0,
p -> z T(p) - (c' x+e' y)p mod J_0.
At z=1 this is exactly the desired graph intersection. In fixed bases this is a 3 by 4 homogeneous linear matrix on the parameter plane P2_E with coordinates [c':e':z].

Each coordinate projection pi_i supplies two independent linear functionals on W (surjectivity of pi_i), whose evaluations on (v,u) are in the graph line with parameter [c_i:e_i:1]. Their first polynomials are independent, as the graph condition and injectivity of V -> H^0(O(3) plus O(4)) make first projection injective on any graph. Thus rank M <=2 at all seven of these points.

Not all maximal minors vanish identically: at z=0, multiplication by a nonzero binary linear form ell=c'x+e'y has image ell S_3, a hyperplane of S_4. Its image modulo J_0 has dimension three unless J_0 is contained in ell S_3. The latter requires both independent quartics to be divisible by ell and holds for only finitely many ell.

If the four maximal minors have no nonconstant common factor, their projective zero locus is finite (and nonempty by the seven points). The maximal-minor determinantal scheme of a 3 by 4 linear matrix on P2 of expected codimension two has length six. For example, the standard Hilbert-Burch resolution of its ideal is
0 -> O(-4)^3 -> O(-3)^4 -> I -> 0,
whose Hilbert polynomial gives length 6; equivalently the Thom-Porteous class for O(-1)^4 -> O^3 is c_1^2-c_2=16-10=6. This is characteristic-free. Seven distinct points contradict that length. Hence the full homogeneous greatest common divisor g of the nonzero maximal minors has degree d in {1,2,3}, and can be taken over E.

If d=1, the residual quadratic minors have no common factor and their finite common zero set has at most four geometric points by Bezout (choose two linear combinations with no common component). Because the seven coordinate parameters form an orbit of length seven over E and g is E-defined, they must all lie on the line g=0. Distinct first coordinates show it is not vertical or at infinity, so e=alpha c+beta with alpha,beta in E. The column identity from Section 1 gives
u(t)-beta v(t)=c(t+alpha)v(t).
Multiplication of a vector polynomial by a nonzero scalar linear polynomial over E leaves its coefficient span unchanged. All coefficients of u-beta v belong to W_E, so c V_0 is contained in W_E. This yields a three-dimensional family of determinant-zero planes <w,cw> for [w] in P(V_0). To justify that dimension, in the split algebra multiplication by c is diagonalizable with seven distinct eigenvalues, and there is no nonzero vector of W supported on a single embedding (by the support lemma of the orbit theorem). Therefore w and cw are independent for every nonzero w after scalar extension. If two independent w,w' gave the same plane, it would be c-invariant and hence contain an eigenvector, impossible. The displayed projective morphism is thus injective on geometric points, and its image has dimension three. This contradicts properness of C. We have proved d>=2.

## 4. At least two basepoint orders for the maximal dual pencil

Let b be the degree of the greatest common divisor of the two independent binary quartics spanning J_0, counted with multiplicities. We show b>=d. The line z=0 is not a factor of g, as the restriction M(c',e',0) has generic rank three. Thus the restriction g(c',e',0) is a nonzero binary form of degree d dividing all restricted maximal minors.

The common-zero divisor of those restricted minors has degree exactly b, including multiplicities. Indeed, on the line of parameters [c':e'] the cokernel of the multiplication subbundle S_3 tensor O(-1) -> S_4 tensor O is a line bundle O(4): at each parameter it evaluates a quartic at the root [-e':c'] of c'x+e'y. The cokernel of M(c',e',0) is the quotient of that line bundle by the images of J_0 tensor O. These two evaluation sections vanish along precisely their common-root divisor, of length b. Locally over a DVR the valuation of the ideal of maximal minors of a generically surjective matrix is the length of its torsion cokernel, by elementary Smith normal form. Hence b is the degree of the gcd of these restricted minors. Since g|_(z=0) divides them, b>=d>=2. Also b<=3 because the quartics are independent.

Let phi_infty be the nonzero rank-two alternating form that is the wedge of a basis of J in W_E^*. Its radical is V_0. It annihilates all Pluecker points of Gamma because both functionals evaluate on the second column only. In fact phi_infty belongs to the seven-dimensional determinant-form space I^*=im(Delta^*) on W_E. To see this, Gamma and its conjugate meet in a scheme of length nine (seven nodes plus the length-two head). Any linear form vanishing on Gamma restricts to a section of degree seven on Gamma' vanishing on this scheme, and therefore vanishes on Gamma' too. The reduced union C is the proper section of Gr(2,6) by the seven independent determinant hyperplanes and spans that section's ambient P7: the Pluecker coordinate ring of the Grassmannian is Cohen-Macaulay (the standard Grassmannian standard-monomial theorem); the seven linear equations of a proper section are a regular sequence, so their quotient is a dimension-two Cohen-Macaulay graded ring, saturated and with degree-one part of dimension 15-7=8. Consequently there are no additional linear equations on C. This proves the claimed membership, in all characteristics.

If both quartics of J_0 vanish at t_0, then P(t_0) is contained in V_0, so phi_infty annihilates P(t_0) wedge W. The differential of a determinant-form equation at a two-plane P is its evaluation on the first-order mixed terms between P and W/P. Hence this nonzero linear combination of the seven equations has zero differential at P(t_0), forcing tangent dimension at least two on the eight-dimensional Grassmannian. Thus every basepoint of J_0 is a singular point of C. On Gamma the singular points are exactly X and the seven degree-seven nodes. The E-defined common divisor has degree at most three, so cannot contain a member of that orbit. It is supported entirely at X, t=infinity, with order b>=2.

In particular phi_infty annihilates X wedge W. The latter has determinant image D+theta D of dimension six, so the annihilator within I^* is one-dimensional and F-defined; denote its projective form by phi_0. We have phi_infty proportional to phi_0 and V_0 is therefore defined over F (after extension to E). It contains X. Because all quartic sections J_0 vanish at infinity to order at least two, their coefficients of t^4 and t^3 are zero. Equivalently u_4 and u_3 belong to V_0. The coefficient v_2 already belongs to V_0, and the denominator coordinates of v_2,u_3 are h_1,h_2. Since V_0 is four-dimensional and contains the two-dimensional head X, its denominator space is exactly H_E. In particular every coefficient of v(t) has denominator in H_E.

## 5. The final denominator-space contradiction

Since phi_0 has radical V_0 containing X, it induces a rank-two alternating form B_0 on D=W/X whose radical is exactly H. Let a nonzero F-linear functional ell on K represent phi_0 as ell composed with Delta. The local graph chart at X for a plane with basis ((1+f(x),x),(theta+f(y),y)) has determinant equation
y-theta x+f(x)y-f(y)x=0.
Its linear terms have rank six, with kernel given by (x,y)=(a,theta a), a in E_theta. After elimination of the six independent linear equations, the residual quadratic on this two-dimensional tangent space is
Q(a)=ell(f(a)theta a-f(theta a)a)=B_0(a,theta a).
This follows simply by applying ell, which vanishes on D+theta D, so the quadratic initial term is obtained by substitution of the linear tangent relation. The head is a union of two smooth branches of intersection length two with common tangent the line F*1. Its local embedding dimension is two and its tangent cone is a nonzero doubled line. Accordingly Q is a nonzero scalar times the square of a linear form vanishing exactly on that line; this also holds in characteristic two.

Choose a in E_theta independent of 1 over F. Then Q(a) is nonzero, which implies that a and theta a are independent modulo the radical H of B_0. Therefore
D=H direct sum aH.
Extend to E and divide by h_1. With c=h_2/h_1, we obtain the E-subspace
S=D_E/h_1=<1,c,a,ac>_E
of dimension four. We have dim(S intersect c^(-1) S)=2: multiplication by h_1 and the invertible E-linear change from (1,theta) to (h_1,h_2) identify the conditions x,theta x in D_E with h_1 x,h_2 x in D_E, and scalar rescaling does not change the dimension. The intersection contains 1,a. It follows that c^2 is NOT in S. Otherwise c would also belong to the intersection <1,a>, forcing a in <1,c> and contradicting dimension four.

On the other hand, the denominator of v(t), divided by h_1, has the form
P(t)+c Q_1(t), 
with P monic quadratic and Q_1 of degree at most one over E: all its coefficients belong to H_E and its leading coefficient is h_1. Here Q_1 is not the local quadratic Q above. In fact Q_1 is nonzero, because the coefficient span V_0 has full denominator projection H_E. The polynomials P and Q_1 are coprime. A common finite root would make the denominator of v(t) zero in every split coordinate there, so the nonzero vector v(t) would belong to X and the plane P(t) would meet X, which only happens at X (parameter infinity).

The denominator of u(t), divided by h_1, is
(c t+e)(P(t)+c Q_1(t)).
Every coefficient belongs to S, because u has coefficients in W_E. If Q_1 is constant nonzero, the coefficient of t^2 is e+c P_1 where P_1 is the coefficient of t in P, so e belongs to S. The coefficient of t is e P_1+c P_0+c^2 Q_1, whence c^2 belongs to S, contradiction. If Q_1 has degree one, translate the parameter t by its unique root in E (replacing e by e plus the corresponding scalar multiple of c). Then Q_1(t)=lambda t with lambda nonzero, P(t)=t^2+p t+r and r nonzero by coprimality. The constant coefficient of the product is e r, hence e belongs to S. Its coefficient of t^2 is e+c p+lambda c^2, again forcing c^2 into S. This is the final contradiction.

The argument eliminates the remaining proper rational-septic pair. The other proper decompositions were eliminated by the frozen inputs, so for q>1000 all possible determinant sections of a rank-six 2-club at width seven have dimension at least two, despite full determinant span.

## 6. Status and proof dependencies

This result is an analytic exclusion of the complete proper-section branch, not yet nonexistence of all width-seven 2-clubs. It uses no numerical tests or characteristic restrictions. External standard ingredients beyond the frozen inputs are the genus formula for plane cubics, Hilbert-Burch (or Thom-Porteous) in expected codimension two, elementary evaluation of binary forms, and the Cohen-Macaulay property of the Pluecker coordinate ring. The excess-dimensional case remains the next task. The source-original pure-AU question and its verified count remain unchanged. Independent review requested especially for Sections 3--5 (the seven graph pencils, gcd at infinity, and the rank-two radical/tangent-cone argument).
