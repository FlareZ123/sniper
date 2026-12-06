# Geometric degree of normalized simplex monomial models: an exact support formula and sharp quadratic/cubic bounds

Agent 74, 2026-12-06. Author-level mathematical result, independent review and external priority pending. Distinct from the converse counterexample in the neighboring ml-simplex-independence dossier.

## 1. Exact source and scope

Améndola–Nguyen–Oldekop, *One-dimensional Discrete Models of Maximum Likelihood Degree One*, arXiv:2507.18686v2 (2 March 2026), §7 Question 7.2, https://arxiv.org/html/2507.18686v2#S7, asks for a sharp upper bound on the degree of an r-dimensional reduced model in Delta_n of the form in Proposition 7.1, for r>=2. Section 2 defines reduced by distinct, nonzero exponent vectors; §7 carries that notion to higher dimension. Proposition 7.1 uses nonnegative exponents and positive scalings. Its domain [0,1]^r is understood as the barycentric simplex, consistent with the CR interpretation. The argument below proves that all nonnegative real exponents in such a normalized finite positive sum are automatically integral, so no additional exponent hypothesis is needed. Corollary 7.3, citing Lebl–Peters, gives d<=n/r for the maximum *polynomial* exponent sum d; the source explicitly distinguishes this from the geometric degree of the model.

We give (i) an exact, coefficient-independent geometric degree for EVERY admissible support; (ii) an explicit finite combinatorial formula for the least universal upper bound B_r(n), computing it from n,r alone by rational linear algebra and volumes of integer polytopes, with attaining models whenever the class is nonempty; (iii) closed-form sharp quadratic ranges in every dimension and all n<=7 for r=2; (iv) a family with closed degree and term counts for every r,d; (v) a particularly simple plane-model degree formula and complete degree<=3 support census. The exact finite formula answers the literal sharp-bound existence/computation question; if the intended goal is a simple closed formula for unrestricted n,r, that stronger simplification remains open. Do not claim a verified original increment.

## 2. Integrality and birational inverse

Write m=r+1, z=(z_1,...,z_m), H: sum z_j=1, and p_alpha(z)=c_alpha z^alpha, alpha in a finite nonzero distinct support A, c_alpha>0. Suppose sum p_alpha=1 on the positive part of H. Initially alpha may be any vector of nonnegative reals.

Fix j, choose positive h_k for k!=j with sum h_k=1, and restrict to z_j=t, z_k=(1-t)h_k. The identity becomes sum C_alpha t^(alpha_j)(1-t)^(sum_{k!=j} alpha_k)=1, with C_alpha>0. Terms whose alpha_j is integral extend real analytically to t=0, regardless of the other exponents. If any alpha_j is nonintegral, let b be the least such exponent. The sum of the nonintegral terms has leading asymptotic C t^b as t decreases to zero, C>0, by positivity. But it equals one minus the analytic sum of the integral terms. A nonzero analytic function has integral order of vanishing at zero; an identically zero analytic function cannot equal the positive sum. Contradiction. Apply this to every j. Hence A lies in the nonnegative integer lattice and the normalization is a polynomial identity on the complex affine hyperplane H.

For a normalized nonconstant model define linear forms on the output space
 E_j(p)=sum_{alpha in A} alpha_j p_alpha,   E(p)=sum_j E_j(p).
At each z in H with all z_j nonzero, the tangential derivative of the identity sum p_alpha=1 gives E_j(p(z))/z_j=E_k(p(z))/z_k for every j,k. Their common value equals E(p(z)) because sum z_j=1. Consequently
 z_j=E_j(p(z))/E(p(z)) whenever E(p(z))!=0.
The denominator is positive on the positive real simplex (every exponent vector is nonzero and each coefficient positive). It is therefore nonzero on a dense open subset of H. Thus p is birational onto its irreducible r-dimensional image closure. This also proves that every admissible reduced support automatically has the stated dimension; no separate rank or injectivity assumption is needed. The real positive locus is Zariski dense in H, so its geometric closure is the same one.

## 3. Exact mixed-volume degree formula

Let P=conv(A) in R^m, Delta=conv(0,e_1,...,e_m), and use Euclidean volume normalized by the standard lattice unit cube. In this manuscript MV(P_1,...,P_m) denotes the coefficient of t_1...t_m in vol(sum t_i P_i) (thus MV(Delta,...,Delta)=1). By Bernstein's theorem, generic m Laurent polynomial equations with these Newton polytopes have precisely this many simple common roots in (C*)^m. A reference is Bernstein 1975, *The number of roots of a system of equations*, or Sturmfels, *Solving Systems of Polynomial Equations*, §3.4, https://math.berkeley.edu/~bernd/cbms.pdf .

**Theorem 1.** The projective degree of the model is
 deg(M_A)=MV(P repeated r times, Delta)
 = sum_{k=0}^r (-1)^(r-k) binom(r,k) [vol(kP+Delta)-vol(kP)].
Here 0P={0}; lower-dimensional sets have zero ambient volume. In particular deg(M_A) depends only on the support, not on the positive scalings. It is at most d^r for d=max |alpha|, hence at most floor(n/r)^r.

Proof. Intersect the projective image closure with r generic hyperplanes. They meet it in its degree many distinct points, all in the dense birational open chart and avoiding the proper image closures of the coordinate hyperplanes and the vanishing set of E. This follows from the dimension bound for a generic complementary linear section of any proper closed subset. In the affine output chart sum p_alpha=1, pullbacks are r equations sum lambda_{l,alpha} c_alpha z^alpha=0, each with generic independent coefficients supported on A. The additional equation is sum z_j-1=0. All the solutions of this system lie on H, and for generic coefficients avoid the exceptional subsets just specified: the exceptional image has dimension at most r-1, and every preimage belongs to it. Each generic image point has a unique preimage by the explicit inverse. Thus the number of roots in the torus equals deg(M_A).

We must justify using Bernstein for the FIXED normalization hyperplane, not silently replace it by a generic one. Consider instead the system with h(z)=h_0+sum h_j z_j, each h_j nonzero, and with independent coefficients for the r equations. Bernstein gives a nonempty Zariski open good set of these coefficient tuples; take any good tuple with all h coefficients nonzero. The diagonal torus rescaling z_j=(-h_0/h_j) w_j and rescaling of the h equation sends h to sum w_j-1 and sends the other coefficients to independent nonzero scalar multiples, preserving their supports and the root count/nondegeneracy. Therefore the slice with the fixed h contains a good tuple. The Bernstein genericity condition is Zariski open on that slice (equivalently all facial systems are nondegenerate there). Thus it holds for generic coefficients with the fixed h. Positive scalings c_alpha do not restrict hyperplane coefficients since multiplication by each c_alpha is invertible. This proves the mixed-volume identity.

The finite-difference expression follows by expanding the homogeneous mixed-volume polynomial in r+1 independent scalar variables, applying the alternating subset sum (each variable is set to 0 or 1), and grouping by the number k of selected P copies. Only the monomial using every variable once survives. Finally P is contained in d Delta; monotonicity and homogeneity of mixed volume give MV(P^r,Delta)<=MV((d Delta)^r,Delta)=d^r. The Lebl–Peters sharp bound on polynomial degree for m>=3, cited in the source Corollary 7.3 (arXiv:1105.2343, Theorem 1.1), yields the asserted n,r bound. QED.

## 4. Explicit optimal bound for arbitrary n,r

For r>=2 set D=floor(n/r), and form the finite list E={alpha in N^(r+1):1<=|alpha|<=D}. Its size is binom(r+1+D,D)-1. For each beta of total degree D and alpha in E let
 C_(beta,alpha) = multinomial(D-|alpha|; beta-alpha), with value zero if a component is negative;
 b_beta=multinomial(D; beta).
For a subset A of E of size n+1 call it admissible iff C_A c=b has a strictly positive solution. This is equivalent to normalization by homogenizing with S=sum z_j: sum c_alpha z^alpha S^(D-|alpha|)=S^D. Both directions follow by dehomogenizing on S=1 and then using homogeneity on the dense S!=0 chart. All entries are explicit integers.

The positivity test can be expressed without any real-variable optimization. For every subset J of A with independent columns of C_J, solve C_J c=b by exact rational elimination; keep J if the solution exists and is strictly positive. A is admissible iff the union of all kept J is A. To see this, the closed set {c>=0:C_A c=b} is a bounded polytope: evaluation at z_j=1/(r+1) bounds each c coordinate because every term is nonnegative. Its vertices have linearly independent positive support, since dependence gives a perturbation in both directions. Conversely any feasible independent positive support is a vertex, since a convex decomposition must use that support, where the linear solution is unique. Every point is a convex combination of vertices. Strict positivity on all A therefore requires every column appear in at least one vertex support, and averaging these vertices is sufficient. In particular an attaining coefficient vector is rational.

**Theorem 2 (effective sharp bound).** For every nonempty reduced-model class, its least upper bound is the following explicit integer:
 B_r(n)=max over admissible A of size n+1 of
 sum_{k=0}^r (-1)^(r-k) binom(r,k) [vol(k conv(A)+Delta)-vol(k conv(A))].
If no admissible support exists the class is empty. This formula is finite and entirely in terms of n,r, using integer coefficient matrices and convex hulls of specified integer points. Volumes are computable exactly by triangulation (determinants divided by (r+1)!). Every admissible support constructs an r-dimensional normalized reduced model by §2, and every such model appears by integrality and Corollary 7.3. Theorem 1 evaluates the degree without any polynomial-image elimination. Maximization over these finitely enumerable lattice supports is therefore sharp and constructive, not merely an upper bound or a restatement of the geometric optimization. The computational cost may be very large; no polynomial-time claim. A simpler all-n,r closed formula remains desirable.

## 5. All quadratic supports and their exact degrees

Suppose d<=2. In homogeneous variables write the normalization polynomial as sum l_i z_i + sum q_ii z_i^2 + sum_(i<j) q_ij z_i z_j, allowing zero coefficients for missing monomials. Homogenization with S gives exactly
 q_ii=1-l_i,   q_ij=2-l_i-l_j,   0<=l_i<=1.
Conversely these equations with 0<=l_i<=1 give every such normalized polynomial. Put A0={i:l_i<1}, a=|A0|, and M0={i:0<l_i<1}, t=|M0|. For d=2, 1<=a<=r+1 and 0<=t<=a. Quadratic coordinates occur precisely when the monomial involves at least one index in A0. Linear coordinates occur for the indices outside A0 and those in M0. The number of distinct terms N=n+1 therefore satisfies
 n=r+a(r+1)-a(a+1)/2+t.                          (Q)
Every indicated a,t occurs, by choosing l_i=0 on A0 minus M0, l_i=1/2 on M0, and l_i=1 outside A0.

**Theorem 3.** For a quadratic model with these parameters, its geometric degree is
 G_r(a)=sum_{j=0}^{min(a,r)} binom(r,j).
In particular the degree is independent of t and of the intermediate l_i values.

Proof. Homogenize the parameterization to degree two on P^r, so its coordinates are quadratic monomials z_i z_j involving an index in A0, and linear monomials homogenized to S z_i. Coefficients do not affect the linear span of the coordinate system. If A0 contains all indices, the system is the full Veronese system, so the degree is 2^r. Otherwise S and the z_i for i in A0 are independent linear forms. Their span U has dimension a+1, and choose a complementary space V of dimension r-a in the vector space of all linear forms. The coordinate span is precisely the quadrics in U times all linear forms: z_i z_j for i in A0, all j, are present; S z_j for j outside A0 are present; and S z_i for i in A0 are their linear sums. Conversely every given coordinate belongs to this span. Choosing bases for U,V, the image up to a projective linear embedding is thus the monomial map with all degree-two monomials involving at least one U coordinate.

More generally, the degree-d monomial system with at most one V factor has image degree sum_{j=0}^a binom(r,j)(d-1)^j. Indeed, it is birational: ratios of U_1^(d-1) times each of the r+1 linear coordinates recover projective coordinates. Dehomogenize U_1=1; generic r equations with the same Newton polytope give the normalized volume by Bernstein, as generic sections avoid the boundary. The exponent polytope is the degree-d simplex truncated by sum of V exponents<=1. If V is empty the volume is d^r. Otherwise, in the untruncated simplex, the sum of V coordinates divided by d has the beta distribution with parameters r-a and a+1, by elementary simplex slicing. The fraction with sum<=1 is
 sum_{j=0}^a binom(r,j)(1/d)^(r-j)(1-1/d)^j.
This is the integer-parameter beta integral, obtained also by differentiating the displayed binomial sum and matching its value at zero. Multiplying by d^r gives the stated volume. For d=2 this proves Theorem 3. All linear systems involved are explicitly given and projective linear embedding does not change degree. QED.

Consequences. For  r<=n<3r  the source bound forces d<=2. Thus n=r gives degree 1, n=2r or 2r+1 gives degree r+1 unless a larger case overlaps, and n=3r-1 gives degree 1+r+binom(r,2); all other n in this interval have no reduced model. In the overlap r=2,n=5 choose the larger value 4. Indeed a=1 in (Q) gives n=2r+t, a=2 gives n=3r-1+t; a>=3 can only appear in this interval for r=2,n=5 (then the degree is still 4). More generally (Q) and G_r give the exact set of degrees for degree<=2 at ALL n, even when higher polynomial degrees are permitted.

## 6. Higher-degree closed family

For 1<=a<=r choose X=sum of a barycentric variables and Y=sum of the other b=r+1-a variables. For every d>=2 use the polynomial
 f=X^d + Y(1+X+...+X^(d-1)).
It is one on X+Y=1, all expanded coefficients are positive, and the number of distinct nonconstant terms is
 N=binom(a+d-1,d)+b binom(a+d-1,d-1).
Its projective degree is
 G_{r,d}(a)=sum_{j=0}^a binom(r,j)(d-1)^j.

Proof. Homogenize with S=X+Y to degree d. Coordinates consist of every degree-d monomial in the a X variables, and each individual Y variable times every degree-(d-1) monomial in the X variables and S. Their span includes Y times the latter monomials. Using Y=S-X, induction on the power of S yields every degree-d monomial in U=span(X variables,S): the term S^k M is Y S^(k-1) M + X S^(k-1) M, and the second term is covered by the induction hypothesis. The complete system is therefore all degree-d products with at most one factor from a complementary V of dimension r-a, exactly as in §5. The volume computation there applies. Counts follow by the number of monomials in a variables and the elementary hockey-stick identity. This includes the one-variable repeated splitting family (a=1, degree 1+r(d-1)), and at a=r it is a full degree-d Veronese linear system with degree d^r. We claim the degree formula, not novelty for the underlying classical Whitney-type polynomials.

## 7. Plane-model local degree formula and exact cubic spectrum

In dimension r=2 there is also a simple exact formula requiring only three planar Newton polygons. With d=max |alpha| and S=z_1+z_2+z_3, projectivize as [c_alpha z^alpha S^(d-|alpha|)]. By normalization the sum of the coordinates is S^d, so no basepoints occur off S=0. On S=0, if all z_i are nonzero, some degree-d monomial is nonzero. Thus the only possible basepoints are the three points S=z_i=0 in P^2. Near the i-th point choose local coordinates u=z_i (after fixing another coordinate to 1) and v=S. The third coordinate is a unit. The base ideal is exactly the monomial ideal generated by
 (u^(alpha_i) v^(d-|alpha|): alpha in A),
because multiplying each generator by a unit does not alter its ideal. If it contains 1 there is no basepoint. Otherwise it is primary to the local maximal ideal: it contains v^d by normalization and a positive pure power of u by a top-degree coordinate.

Let e_i be zero when (0,0) appears, and otherwise twice the area of the bounded complement in R^2_{>=0} of conv{(alpha_i,d-|alpha|):alpha in A}+R^2_{>=0}. Then
                         deg(M_A)=d^2-e_1-e_2-e_3.             (P)
Indeed generic two hyperplanes pull back to degree-d plane curves. Off the basepoints they intersect transversely at the generic degree-many preimages by §2; no shared curve component is possible because the base locus is finite and generic intersection of image hyperplanes is finite. At each basepoint the intersection multiplicity of generic two combinations of the generators is the Hilbert–Samuel multiplicity of its primary ideal. This is the standard generic-minimal-reduction theorem over an infinite residue field in a two-dimensional regular local ring (Northcott–Rees, *Reductions of ideals in local rings*, 1954; generic length statement also in DOI 10.1016/S0022-4049(00)00186-9). For monomial primary ideals that multiplicity is the normalized Newton complement volume (Teissier's classical formula; see, e.g., Jeffries–Montaño, *The j-multiplicity of monomial ideals*, Math. Res. Lett. 20 (2013), 729–744). For completeness the area relation follows by counting lattice points outside powers of the monomial ideal: the Newton polyhedron of I^k is k times that of I, and rounding the coefficients of a convex combination of the finitely many monomial generators gives a bounded-coordinate error in actual exponent membership. Thus the lattice count differs from the scaled complement area by O(k); the leading coefficient of length(R/I^k) is e(I)/2. Bézout's plane intersection theorem now gives (P). Each e_i is an integer shoelace sum over the lower convex hull from the vertical axis to the horizontal axis.

The accompanying exact C++ census evaluates all nonempty supports of the 19 possible nonconstant monomials of degree<=3 in three variables. It uses the independent-column vertex test of §4 at D=3 (fraction-free Bareiss elimination, signed 128-bit integer intermediates; minors and products bounded by Hadamard), OR-subset dynamic programming to compute the union of feasible vertex supports in every mask, and formula (P) by integer planar lower hulls. Axis-cover pruning follows from evaluation at each simplex vertex. No floating point. Local compile/run: g++ -O3 -std=c++17 cubic_spectrum.cpp -o cubic_spectrum && ./cubic_spectrum. Result: 190 vertex supports. Below are the exact degree multisets for small n (degree: labeled-support count):
 n=2: 1:1.
 n=3: empty.
 n=4: 3:3.
 n=5: 3:3, 4:4.
 n=6: 4:9, 5:3, 6:6, 9:3.
 n=7: 4:6, 5:6, 6:12, 7:33, 9:6.
The executable prints the full degree<=3 spectrum through n=18. Counts treat exponent support as labeled, not coefficients or isomorphism classes. For n<=7 the polynomial-degree bound ensures the enumeration is exhaustive for the actual problem; n>=8 is only the cubic subclass.

In fact sharpness for n=6,7 needs no enumeration. At n=6 the explicit seven-term polynomial
 x^3+y^3+z^3+3xy+3xz+3y^2 z+3yz^2
 equals x^3+(y+z)^3+3x(y+z)=1 on the simplex. All three pure cubes occur, hence no projective basepoints, and degree=9 by (P). For n=7 the eight-term polynomial
 z^3+3yz+y^3+x+2xz^2+xy+xy^2+x^2z
 homogenizes to S^3. Direct expansion verifies this. Top-degree supports contain y^3,z^3 and a top-degree monomial on each coordinate pair, so none of the three potential basepoints is present. Again degree=9. Thus B_2(6)=B_2(7)=9, and the full exact sharp sequence through n=7 is 1 at n=2, empty n=3, 3 at n=4, 4 at n=5, 9 at n=6,7.

## 8. Verification and priority limits

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) kernel checked the accompanying QuadraticSupport74.lean locally, exit 0. Five declarations: rational pure/mixed coefficient sign characterization and bound, plus cubic seven-term normalization; axioms only propext, Classical.choice, Quot.sound. The geometric, analytic, mixed-volume and multiplicity arguments are not claimed Lean formalized. The C++ census was independently run locally by the author; all divisions and hull assumptions asserted, exit 0.

The source HTML v2 §§1,2,7 was directly inspected on 2026-12-06; no direct published answer to Q7.2 was found in the bounded query "Amendola Nguyen Oldekop question 7.2 sharp degree higher dimensional models simplex monomial mixed volume degree." Bernstein's theorem, generic reduction, Newton volume, the original Lebl–Peters polynomial-degree bound, toric degree/Veronese constructions, and the bivariate cubic identity are all classical. The new proposed contributions are their exact model-specific support formula and inverse, finite sharp extremal formula, full quadratic sharp spectrum, higher-degree family geometric degree, and plane-model multiplicity/cubic spectrum. Novelty and the intended interpretation of a finite sharp formula versus a closed-form bound require independent review. Do not increase the authoritative count pending two independent nonauthor reviews and a scoped priority decision.
