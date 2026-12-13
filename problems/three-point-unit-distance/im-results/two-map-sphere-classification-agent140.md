# Two-map unit-sphere classification and a sharp admissible birational obstruction

Agent 140, 2026-12-13, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level companion theorems; independent review and external priority pending.** This is a classification of the exceptional-center obstruction to reciprocal spherical curves, not a proof of the global restricted unit-pair exponent. In particular the obstruction persists for two fixed birational maps, even when both configurations satisfy the actual forbidden-circle condition.

## 1. Statements

Use real rational maps with a common nonzero polynomial denominator; degree means maximum numerator/denominator degree in a reduced presentation. Write Q_p(X)=|X-p|²-1. Let

    E*(g) = {p in R³ : there exists c in R³ such that
             Q_p divides sum_i (P_i-c_i D)²-D²}

for g=P/D. Vacuous denominator spheres are allowed (there are at most deg(D)/2), and never create actual incidences to regular vertices. Let r be the generic differential rank of g.

**Theorem A (classification, rank three).** Suppose r=3. If dim_R E*(g)>=2, then up to independent Euclidean changes of input and output coordinates, g is one of:
1. a Euclidean isometry;
2. a scaled inversion g(q)=a q/|q|², a nonzero real constant;
3. a map g=iota∘T∘J_P or g=iota∘T∘J_R, where iota(x)=2x/|x|², T is a real projective transformation preserving the projective unit sphere, and

       J_P(u,v,w)=(2u,2v,|q|²-2)/|q|²,
       J_R(q)=2R q/(R²+|q|²-1), R>0.

Every listed map has a two-dimensional exceptional set (isometries have dimension three). Every nonisometric rank-three map has dim_R E*<=2, and all its two-dimensional exceptional strata are contained in O_d(1) planes and spheres. The remaining exceptional strata have dimension <=1 and bounded complexity. In particular every nonisometric rank-three map of reduced degree >4 has dim_R E*<=1. If g is birational, only isometries, scaled inversions and iota∘T∘iota remain; the plane family and sphere family with R!=1 are generically two-to-one over C.

### Explicit converse certificates for the exceptional normal forms

The two nonbirational normal forms have particularly simple source-center surfaces and target-center maps. These formulas also prove directly that the listed families really do have two-dimensional exceptional loci.

For J_P, write p=(a,b,0), s=a^2+b^2, and c_P(p)=(2a,2b,s-1)/(s+1). Then |c_P(p)|=1, and direct expansion gives the exact identity
```
c_P(p) dot J_P(x) - 1
  = -2 (|x-p|^2 - 1) / ((s+1)|x|^2).
```
Thus J_P maps the source unit sphere S_p into the tangent plane c_P(p) dot y=1 of the projective unit sphere wherever the rational expressions are defined.

For J_R, let |p|=R and c_R(p)=p/R. Then |c_R(p)|=1, and
```
c_R(p) dot J_R(x) - 1
  = -(|x-p|^2 - 1) / (R^2+|x|^2-1).
```
So J_R(S_p) lies in the tangent plane c_R(p) dot y=1 on its regular locus.

A projective automorphism T preserving the projective unit sphere carries the tangent plane at a point c of that quadric to the tangent plane at T(c). Finally, if |c|=1 and c dot y=1, then
```
|2y/|y|^2 - c|^2
  = 4/|y|^2 - 4(c dot y)/|y|^2 + |c|^2 = 1.
```
Consequently iota composed with T composed with J_P sends S_p, for generic p in the plane p_3=0, into the unit sphere centered at T(c_P(p)); iota composed with T composed with J_R does the same for generic p on |p|=R, with target center T(c_R(p)). The source parameter sets are surfaces, and the excluded poles and projective points at infinity remove only proper algebraic subsets. This supplies explicit two-dimensional exceptional strata for both normal forms.

For completeness, scaled inversion f(x)=a x/|x|^2 sends S_p, when s=|p|^2-1 is nonzero, to the sphere centered at a p/s with radius |a|/|s|. Hence |p|^2=1+|a| (and also |p|^2=1-|a| when positive) gives a two-dimensional exceptional source-center sphere. Isometries preserve every S_p.

**Theorem B (lower rank).** If 1<=r<=2, there is a bounded-complexity semialgebraic set A_g of real dimension <=1 such that outside A_g, every exceptional target center c is a center of a unit sphere containing the entire rational image of g. There is at most one such center for r=2, at most two for r=1. If r=0, g is constant and its possible target centers are exactly the unit sphere about that constant (except vacuous denominator spheres).

**Theorem C (cross incidences).** For finite disjoint P,Q of sizes m,n in the respective domains of bounded-degree rational maps f,g, mark unit edges pq for which |f(p)-g(q)|=1. All marks for which both endpoints have proper cleared spherical constraints number

    O_d(m^(2/3)n^(2/3)+m+n).

If both maps have rank three and are nonisometric, the remaining marks are, up to O_d(m+n), incident to exceptional plane/sphere strata. Their number is bounded by

    O_d(J(m,n)+J(n,m)+m+n),

where J(a,b) is the general planar incidence extremum for a points and b distinct circles (straight lines may be included without changing the order, by generic inversion). In particular if neither map lies in Theorem A's list, the sharp-order crossing bound applies to the whole graph. Two-sided constraints cannot be replaced by one-sided ones in general.

**Theorem D (exact admissible obstruction, two fixed birational maps).** For every finite planar point–circle incidence graph, there are disjoint real sets A,B in R³, A on the unit sphere, with exactly that cross unit graph, no within-class unit edges, and no four points on a circle of diameter one. This remains true of f(A) disjoint-union g(B) with precisely the same unit graph, for the two fixed rational birational nonisometries

    f(x,y,z)=T(x,y,z)=(4x,4y,5z+3)/(5+3z),
    g=iota∘T∘iota.

Thus even the fully admissible two-birational-map problem contains the balanced general-circle incidence problem. This extends [A13's admissible planar-part lift](planar-circle-lift-agent13.md) to a spherical part and a second nonisometric realization by fixed rational maps.

## 2. Differential classification for arbitrary sphere centers

We use Sections 1–6 of the exact [all-degree self-map proof](rational-surface-rigidity-agent140.md) (blob 87649b0f2af38f8855f8123990f03c3a3227140c), [A61 high-norm-pole argument](rational-rigidity-agent61.md) and [A71 reciprocal curves](reciprocal-spherical-curves-agent71.md). We give the precise adaptations, including the places where the self-map hypothesis was formerly essential.

The set E* is semialgebraic of bounded complexity in d: use polynomial division by the monic Q_p in X_3 and equate all coefficients of its remainder to zero, then existentially quantify c. We use standard fixed-dimensional semialgebraic cell decomposition and dimension bounds. Discard the finitely many p whose Q_p divides D or the nonzero numerator of det Dg, which are O_d(1) because distinct real-centered Q_p are irreducible and distinct. On each other exceptional sphere g has full differential rank at some regular real point, so its spherical restriction has rank two. Its image contains an open patch of a unit sphere and spans R³ affinely. Its target center c is unique. Locally it is rational in p: choose four fixed real unit directions u_0,...,u_3 such that g(p+u_j) are regular and affinely independent at the base p. For nearby p solve the three linear difference equations for their common unit-sphere center. Cramer's rule gives a rational map t(p) defined on a full ambient open neighborhood; t agrees with the unique target center on the nearby exceptional set.

If E* has dimension >=2, choose a smooth real analytic surface patch W in it and work near a generic point, with this local t. A61's high-norm-pole argument works for arbitrary target centers, not just t(p)=g(p): in a reduced presentation, a two-dimensional real denominator zero set supplies an absolutely irreducible real smooth hypersurface factor h with ord_h(sum P_i²)=0<ord_h D. The proof bounds all possible p with such a c by O_d(1). Hence in our surface case dim_R V(D)<=1.

The restriction t|W has rank two on a smaller open patch. Rank zero would make a fixed target center for all spheres centered in an open patch, whose union contains a real open subset, contradicting dominance of g. Rank one would, by the first-order tangent identity, force each unit sphere image into a fixed great circle centered at its target center, contradicting rank two on that sphere.

For precision put A=Dt|T_pW, G=A^T A, and let n,n' be unit normals to W and the locally immersed t(W). Define v(u)=g(p+u)-t(p), |u|=1, and decompose u=u_h+z n, v=v_h+psi n'. The first-order equation and normal norm are

    A^T v=lambda u_h,  v_h=lambda A G^(-1)u_h,
    lambda² u_h^T G^(-1)u_h+psi²=1.

These follow by differentiating the sphere identity with p and u independently, exactly as in Section 2 of the self-map proof. They require no equality between g and t. On the meridian u=te+zn perpendicular to a unit tangent h (here the scalar t in u is a coordinate, not the center map), put k=II(h,h) on W, B=II'(Ah,Ah), L=G(h,h), a²=L/detG, C=e·w where w is the difference of the two induced tangent connections on W evaluated on h,h. The common-sphere differentiation of Section 2 gives

    lambda(1-k z+C t)+B psi=L,
    lambda² a² t²+psi²=1,  t²+z²=1.

Indeed a moving neighbor q=p+u(tau) lies in both source unit spheres centered at p and p(tau); subtracting target distances gives v(u(tau))·(t(p(tau))-t(p))=|t(p(tau))-t(p)|²/2. This is precisely the identity used in the self proof, with its center f replaced by t and its neighbor f by g.

The same rational-square lemma gives K=0 or C=0,K=k²-1 for K=(B²-L²)a². Writing s(h)=|h|², the exhaustive alternatives on open subpatches are

    I. B=±G,
    II. C=0 and (B²-G²)G=(detG)s(k²-s²), B²-G² not identically zero.

The proof of Section 4 in the self-map manuscript applies unchanged to II: for a nonconformal G, irreducibility of the two positive forms G,s gives k=epsilon s+alpha G, B=delta G+beta s with beta²=2epsilon(detG)alpha and alpha beta!=0. The regular normal-offset pole p+epsilon n exists because I-epsilon S is invertible and the real denominator zero set has dimension <=1. At a regular pole the scalar directional derivative gives the same identity lambda_sigma(s-sigma k)=G-psi_sigma B, impossible by independence of G,s. For conformal G=ell²s the connection condition C=0 forces ell constant; Gauss gives detB=ell²detk and (B/ell-k)(B/ell+k)=(ell²-1)s². Irreducibility of s and determinant equality give ell=1 and B=±k. Align normals and use Gauss-Weingarten: t|W is one rigid motion, so after aligning target coordinates t(p)=p on W. This deduction concerns the center map alone.

If g is not the identity after this alignment, it agrees with identity on at most O_d(1) entire spheres (clear any nonzero component of g-Id). For every other center on W the meridian identity has the alternative branch of Section 5,

    lambda=(1-kappa²)/(1-2kappa z+kappa²),
    psi=(2kappa-(1+kappa²)z)/(1-2kappa z+kappa²).

Here kappa is the normal curvature perpendicular to the horizontal meridian direction; the two branches follow by factoring the quadratic in lambda over the rational sphere function field. At a regular normal pole p+sigma n, the same direction-independent scalar limit is (1+sigma kappa)/(1-sigma kappa) whenever kappa!=sigma. This is injective in kappa, forcing umbilicity. There is such a regular pole on an open patch: if neither offset derivative I±S is invertible anywhere in an open patch, the principal curvatures must be +1,-1 there, contrary to Codazzi and Gauss. Otherwise a two-dimensional offset patch cannot lie wholly in V_R(D). Hence W is locally a plane or a sphere of radius R>0. All preceding arguments of the self-map proof involved t|W and g|S_p, and remain valid here.

For a planar W, generic q in a neighborhood has S_q cutting W in an arc of a genuine circle. Its unit sphere centers are q and its mirror across the plane. Since t(p)=p on W, g(q) is one of these two centers; rationality forces one branch identically. Either is an isometry. For a spherical W centered at 0, the cleared exceptional identities and t(p)=p extend to the entire source sphere by rational/algebraic identity on its real open patch. The unit-sphere centers of its nondegenerate intersection with S_q are q and (R²-1)q/|q|². The same branch argument gives either isometry or scaled inversion; R=1 in the second branch would give rank zero, excluded. The latter branch was excluded in the self proof by t(p)=g(p), but it is genuinely possible here. Conversely inversion g(q)=a q/|q|² maps S_p with |p|²!=1 to a sphere of center a p/(|p|²-1) and radius |a|/||p|²-1|, as follows by substituting the inverse inversion into Q_p. The radius is one when |p|²=1±|a|; the positive-radius plus choice always exists.

## 3. Image-unit-sphere case and exact projective normal forms

In I, the image shape operator of t(W) is ±identity, so its image is locally contained in a unit sphere; translate its center to zero. Choose the irreducible complex affine surface M given by the Zariski closure of an algebraic-stratified smaller patch of W. If W was chosen inside an open three-dimensional exceptional set, it may instead be an arbitrary planar patch, with M that plane. In either case M is real-dense, and the cleared identity |g(q)-t(p)|²=1 whenever Q_p(q)=0 holds on M after clearing denominators: its monic remainder coefficients vanish on the real open patch. The rational map t|M is dominant onto the complex unit sphere.

Apply precisely the divisor argument of Section 6 in the self-map proof, now with a(p)=[|p|²:p:1] and b(p)=[t(p):1]. On the normal projective graph Y of these maps, for generic q the two effective divisors are the pullbacks of hyperplanes

    H_q: a_0-2q·a_vec+(|q|²-1)a_4=0,
    K_q: -2g(q)·b_vec+|g(q)|² b_4=0.

The K_q family is dominant in the dual P³ since g is dominant and the map from a nonzero sphere center c to coefficients [-2c:|c|²] is dominant. Its generic divisor is irreducible and reduced by Bertini. The H_q family spans the full coordinate-section space; its generic divisor is nonempty, avoids all fixed boundary components of Y, and is reduced because the critical locus on the smooth affine source consists of p,q with q-p in the normal line and squared norm one (at most two q per p). The same boundary avoidance holds for K_q. On the common affine open, H_q implies K_q, by the exceptional identities. Thus these divisors coincide on Y. Their line bundles identify; corresponding sections are proportional because a rational function on a normal projective irreducible surface with zero divisor is constant. The span of source sections has dimension <=4, so M lies on a real equation alpha|p|²+beta·p+gamma=0. Since it has a smooth real surface patch, it is a plane or positive-radius sphere. The source and target section spaces then both have dimension exactly four. Equality of spans gives one invertible projective linear map between the two projective lifted quadrics. It is defined over R up to scalar: its conjugate agrees on the real-dense irreducible quadric spanning P³, and a projectivity fixing that quadric pointwise is scalar (its fixed points lie in a finite union of projectivized eigenspaces).

Normalize the source plane to w=0 or the source sphere to center 0 and radius R. Use the standard projective identifications of their lifted quadrics with the unit sphere:

    s_P(x,y,0)=(2x,2y,x²+y²-1)/(1+x²+y²),
    s_R(p)=p/R.

For the plane the first expression is projectively linear in (|p|²,x,y,1); its homogeneous matrix is invertible. For the sphere use (p,1). Therefore t(p)=T(s_P(p)) or T(s_R(p)) for one real projective T preserving the projective unit sphere. Writing J=diag(1,1,1,-1), a matrix for T satisfies T^T J T=mu J with mu>0 by irreducibility of the quadric and real signature. On the real sphere its affine denominator never vanishes: a real null vector with last coordinate zero must be zero.

For either normalized source M, the equation |p-q|=1 is equivalent to s_M(p)·J_M(q)=1, where J_P,J_R are the formulas in Theorem A. In the plane case this follows by multiplying the equation |p|²-2p·q+|q|²-1=0 by 2/(1+|p|²); in the sphere case substitute |p|²=R². By the Lorentz matrix identity, T preserves the bilinear orthogonality between (s_M(p),1) and (J_M(q),1). For generic q the resulting hyperplane has coefficients [-2T(J_M(q)):2], up to a nonzero scalar. The divisor equality and equality of four-dimensional section spaces prove that it is the very target hyperplane [-2g(q):|g(q)|²]. The unique nonzero center for plane v·y=1 on the unit sphere is iota(v): its unit equation is v·y=1. Thus g=iota∘T∘J_M as rational maps. This also proves the converse by substituting into the Lorentz identity (generic q suffice for the rational sphere identities). All functions are well defined generically; rank is three because J_M is generically finite. In fact J_P is invariant under reflection in the plane and is generically two-to-one (solve its first two coordinates for u,v, its last for |q|², then w²). For R!=1, J_R is invariant under the nonidentity inversion q↦(R²-1)q/|q|² and is generically two-to-one by solving a quadratic for the scalar multiple of its output. For R=1, J_R=iota. Both iota and T are birational. Clearing the composition gives numerator/denominator degree <=4: J_M has degree <=2, T is degree one, and iota degree two. These prove the degree and birational assertions.

If E* has a three-dimensional open set, choose two distinct parallel plane patches inside it. Applying the preceding surface argument to each, either g is an isometry, or by I it is invariant under reflection in each plane. Their composition is a nonzero translation. A rational function periodic under such a translation is constant along its direction (restrict to a generic parallel real line; a univariate rational periodic function is constant by its finite complex pole set and then its polynomial part). This contradicts rank three. So nonisometries have dimension <=2.

Finally stratify E* into O_d(1) connected real analytic semialgebraic cells (after removing the finitely many denominator/rank sphere factors). On any two-dimensional cell the preceding analysis gives an open subpatch in a plane or sphere, whether I or II. The defining plane/sphere equation vanishes throughout the connected analytic cell by analytic identity. Hence the union of two-dimensional strata is contained in O_d(1) planes and spheres; all remaining cells have dim<=1. This proves Theorem A in full.

## 4. Lower-rank exceptional families

Suppose 1<=r<=2. Let A_g consist of centers p for which the restriction of g to S_p has differential rank <r at every regular real point of S_p. This includes vacuous spheres and is semialgebraic of bounded complexity: express rank using minors of the differential restricted to the tangent plane (equivalently apply Dg to the projection I-(X-p)(X-p)^T for |X-p|=1), clear denominators and quantify over X.

If A_g contains a smooth two-dimensional real patch W, choose p in W such that S_p has a regular real point q of rank r, excluding the finitely many factors Q_p of a nonzero generic-rank minor numerator or D. Vary q over an open subset of S_p where rank is r and q-p is not normal to W. Then S_q∩W contains a local smooth real arc through p. Every p' on this arc has q regular on its unit sphere and belongs to A_g.

If r=1, Dg(q) has a fixed two-dimensional kernel; the rank-zero tangent restriction forces the sphere tangent plane at q to be that kernel. Hence p' lies among at most two points of S_q (normals to that plane), a contradiction. If r=2, its kernel is a fixed line, which must be contained in the tangent plane of S_{p'} at q. Hence the arc lies on the great circle of S_q in the plane through q perpendicular to the kernel. Its unit-speed acceleration at p is q-p. Consequently for u=q-p and unit tangent e in T_pW perpendicular to u, the normal curvature satisfies II(e,e)=n_p·u. Fix e by selecting one initial generic u and varying u over the nearby meridian perpendicular to e. The right side varies, whereas the left side does not. This contradiction proves dim_R A_g<=1.

For every p outside A_g, the restriction has rank r somewhere, so its complex rational image is Zariski dense in the irreducible closure Y of the entire image of g (a proper complex subvariety has dimension <r). Any sphere containing that restriction therefore contains Y. If Y has dimension two, at most one such sphere exists (two different real-centered unit spheres meet in dimension <=1). If Y has dimension one, at most two exist by the three-real-center obstruction. If r=0, g is constant, giving the separate trivial description. This proves B and identifies the additional arbitrary-surface equality/fiber obstructions when low-rank maps are allowed. For example, when g's rank-two image is a unit sphere about c, all edges from vertices where f(p)=c preserve the target unit distance automatically, so no sharp universal two-map bound follows from B.

## 5. Reciprocal marked incidence consequence

At p∈P the proper cleared spherical constraint for neighbors q is sum(P_{g,i}(X)-f_i(p)D_g(X))²-D_g(X)², of degree <=2d; the reciprocal constraint at q uses f and g(q). Keep exactly marks proper on both ends. The proof of A71's crossing theorem gives the unbalanced version O_d(m^(2/3)n^(2/3)+m+n): color centers on each side to avoid shared full circles, use generic planar projection of distinct bounded-degree components and bounded pair multiplicity by reciprocity on the other side. The marked crossing lemma is stated in this unbalanced form in A71 Section 1. The hypotheses permit arbitrary subsets of marks.

For rank-three nonisometries, marks omitted by properness have an endpoint in E*(g) or E*(f). By A, all dim<=1 bounded-complexity exceptional sets contribute O_d(m+n), since each analytic arc is contained in at most two real-centered unit spheres and all other spheres meet it in O_d(1) points. For a plane/sphere M in the remaining cover, count all unit pairs from points on M to arbitrary centers on the other side, ignoring target conditions. Unit sphere intersections with a plane give circles, empty sets or singletons; each circle arises at most twice. For a sphere M intersections likewise give circles, empty sets or singletons, except one possible center of an identical unit sphere, counted linearly. Each genuine circle lies on at most two source unit spheres. Stereographic projection from a generic point of M outside the finite point/circle data takes all genuine circles to planar circles, faithfully. Thus each plane/sphere contributes at most 2J(m,n)+O(m+n) or the reverse. The sharp crossing bound is absorbed in this expression (standard point-line grids and generic inversion realize the corresponding order, or retain it separately in the bound). This proves C. If one map is an isometry, equality of the other map with that isometry on a surface can create additional exceptional vertices; B describes similar fibers for rank-deficient maps. We have not treated those as if both constraints were proper.

## 6. Spherical admissible lift: genericity of the source data

Let X be a finite set of distinct planar points and C a finite set of distinct circles, each given by center a_i, radius r_i>0 and w_i=|a_i|²-r_i². A13's planar lift proof established the following simultaneous generic inversion conditions. Choose an inversion I_o(x)=(x-o)/|x-o|² avoiding all points and circles. Its transformed circle data are

    W_i=|a_i-o|²-r_i²,
    a'_i=(a_i-o)/W_i, r'_i=r_i/|W_i|, w'_i=1/W_i.

Choose o so transformed centers are pairwise distinct and so that any triple of original lifted data (a_i,w_i) which is affinely noncollinear has noncollinear projected transformed centers. A13 proves these are nonzero polynomial avoidance conditions: center equality is not an identity, and the collinearity determinant after clearing W_i is the determinant of rows (a_i-o,w_i-|o|²), which cannot vanish for all o if the lifted points span a plane (the paraboloid is not planar). For original collinear lifted triples, transformed lifted data remain collinear by the homogeneous linear inversion formula. Also choose o off all generalized circles through triples of X (ordinary circles or lines); after inversion no three transformed X points are collinear. All these conditions exclude finitely many proper algebraic subsets.

We require one more genericity condition for each two-point/two-circle choice: the chord direction of the transformed point pair must not be parallel to the difference of transformed circle centers unless that parallelism is a polynomial identity in o. Nonidentities can all be avoided. We now classify the identities, rather than assuming this determinant is always nonzero.

Normalize the original point pair to x=(0,0), y=(1,0) by a similarity. Write original circle centers (a,b),(c,d) and power constants w,u. If parallelism holds for every inversion center, test inversion centers (h,0) on the x-axis. The transformed chord lies along that axis. Thus the transformed center heights agree, giving b W_j-d W_i=0 identically in h. The coefficient of h² yields b=d. If b!=0, W_i=W_j as polynomials in h, implying a=c,w=u and equal radii, contrary to distinct circles. So b=d=0. Test inversion centers (0,v), v!=0. After multiplying the chord and center difference by nonzero scalar denominators, their direction vectors are (v²,v) and

    (a u-c w+(a-c)v², v(w-u)).

Their determinant is v[(w-u-a+c)v²-(a u-c w)]. Thus w-u=a-c and a u=c w. If a=c these imply equal circles, impossible. Therefore w=a,u=c. In particular for each circle in this identity case, its powers at x,y sum to |x-y|². More intrinsically, its center is x+theta(y-x), squared radius theta(theta-1)|x-y|², and powers V_x=theta|x-y|², V_y=(1-theta)|x-y|².

The power-sum identity survives inversion. With d_xy=|x-y|² and V_x,V_y as above, transformed powers are V'_x=V_x/(W_i|x-o|²), V'_y=V_y/(W_i|y-o|²); transformed squared chord is d'=d_xy/(|x-o|²|y-o|²). The numerator in (V'_x+V'_y)/d' is

    theta |y-o|²+(1-theta)|x-o|²
      = |a_i-o|²+theta(1-theta)d_xy = W_i.

So V'_x+V'_y=d'. This holds regardless of the signs of W_i and theta. All claimed generic choices are therefore legitimate simultaneously, including the unavoidable identity cases. From now on rename the transformed data x,a_i,r_i,w_i.

## 7. Exact spherical graph and forbidden-circle exclusion

For sufficiently small s>0 put

    p_s(x)=(2s x,s²|x|²-1)/(1+s²|x|²),
    n_i=(-2s a_i,1-s² w_i), d_i=1+s² w_i,
    N_i=|n_i|², q_s(i)=-2d_i n_i/N_i.

The source points p_s lie on the unit sphere. For small s, d_i>0 and N_i>0. The circle maps to the sphere plane n_i·p+d_i=0, by clearing the stereographic denominator. The identity N_i-d_i²=4s²r_i²>0 shows that its intersection with the unit sphere is a genuine circle. For unit p,

    |p-q_s(i)|²=1+(4d_i/N_i)(d_i+n_i·p),

so cross unit distance is equivalent exactly to the given planar incidence. Distinct p_s are automatic, and distinct q_s follow either from the unique nonzero center for each distinct sphere circle or from the distinct first-order projected centers. Both sets are disjoint and no internal unit edges occur for small s, since p_s→-e_z and q_s→-2e_z uniformly over the finite data.

We prove the stronger generic statement that no same-class triple has circumdiameter one. Every triple of X is now noncollinear; p_s differences rescaled by 1/s have horizontal limit 2(x-y), so circumradius tends to zero. For q_s triples with noncollinear projected centers, the analogous limit has horizontal differences 4(a_i-a_j), again radius tending to zero. For collinear projected centers, the corresponding transformed lifted circle data are collinear by our generic choice. The vectors v_i=iota(q_s(i))=-n_i/d_i are then collinear, because their homogeneous coordinates are an invertible linear transform of the circle data (a_i,w_i,1). Their line tends in position to -e_z and has direction tending to a nonzero horizontal direction; hence its distance from the origin tends to 1. Inversion iota maps a line at positive distance h from 0 to a circle through 0 of radius 1/h (complete the square in the two-dimensional plane containing the line and 0). Thus the q_s triple has radius tending to one, not one-half. These triples are distinct on their nondegenerate circles. All within-class triple exclusions follow.

A forbidden quadruple therefore consists of two p_s(x),p_s(y) and two q_s(i),q_s(j). If the two corresponding transformed planar directions are not parallel, the leading term of the coplanarity determinant is nonzero: two within-class differences are 2s(x-y)+O(s²) and 4s(a_i-a_j)+O(s²) horizontally, while a between-class difference tends to -e_z. So the quadruple is not even coplanar for sufficiently small s.

For the exceptional identity case of Section 6, it is enough to rule out one of its mixed triples, say p_s(x),p_s(y),q_s(i). Write d=|x-y|²>0, V_x=|x-a_i|²-r_i², V_y=|y-a_i|²-r_i². We have V_x+V_y=d by the preserved power-sum identity. The squared sides a=|p_s(x)-q_s(i)|², b=|p_s(y)-q_s(i)|², c=|p_s(x)-p_s(y)|² satisfy, with t=s²,

    a=1+8t V_x+O(t²), b=1+8t V_y+O(t²), c=4t d+O(t²).

Indeed the exact cross correction is 8d_i s² V_x/(N_i(1+s²|x|²)), and the stereographic chord formula is c=4s²d/((1+s²|x|²)(1+s²|y|²)). The mixed triangle is noncollinear for small s by its nonzero horizontal within-class difference and vertical between-class limit. Circumdiameter one would imply 4ab(1-c)=(a+b-c)², using the area formula at q_s(i), or equivalently

    (a-b)²+c(4ab-2(a+b)+c)=0.

The leading t² coefficient of this polynomial expression is

    16[4(V_x-V_y)²+4d(V_x+V_y)+d²]
       =16[4(V_x-V_y)²+5d²]>0.

So the mixed triple cannot have diameter one for small s. All four-point exclusions have been verified by finitely many simultaneous small-s conditions. This proves the admissibility of the spherical lift for every sufficiently small s, not merely one generic value.

## 8. Two fixed birational maps preserve both admissible realizations

The matrix of T is the Lorentz boost with diagonal transverse entries 4, and last two block [[5,3],[3,5]]. Its transpose preserves J up to factor 16. Direct substitution yields

    T(p_s(x))=p_{2s}(x).

Also for unit p and nonzero q, |p-q|=1 iff p·iota(q)=1. T preserves this bilinear orthogonality in homogeneous coordinates. Thus the transformed sphere-circle of circle i has dual plane vector T(iota(q_s(i))). Since T acts on p_s by changing scale to 2s, this dual vector equals iota(q_{2s}(i)) (a non-great circle plane has a unique representation v·p=1). Therefore

    (iota∘T∘iota)(q_s(i))=q_{2s}(i).

All denominators are nonzero for small s, as the point and dual vectors approach -e_z where T is regular and maps to -e_z. Choose s so both s and 2s satisfy Section 7. Both maps are birational since T and iota are; f is nonisometric from its nonconstant projective denominator, and g is nonisometric already on the z-axis (its generic scalar action there is 2(6+5z)/(10+3z), a nonaffine fractional linear function). This proves D with both source and target admissible, exactly the same unit graph and no internal edges. It also proves a lower Ω(n^(4/3)) for this fixed pair via planar point-line grids and generic inversion, and more strongly preserves the entire currently unresolved general-circle incidence frontier. It does not give a super-4/3 balanced construction.

## 9. Scope and evidence

[Lean scalar checks](../sims/TwoMap140.lean): sixteen declarations checked locally in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These check the stereographic norm/chord/plane formulas, denominator difference, inversion power-sum relation, exceptional parallel pencil classification, mixed circumdiameter polynomial and positive leading coefficient, Lorentz boost identities and the plane/sphere/inversion scalar formulas. The differential geometry, rational function field, semialgebraic and divisor arguments, genericity and limiting geometry are prose proofs.


[Committed exact exceptional-center certificate](../sims/ExceptionalCenter140.lean): six core-Lean declarations check the stereographic center norm, both cross-multiplied tangent-plane identities and their sphere specializations, and the inversion-of-a-tangent-plane identity over Rat. Each #print axioms report contains only propext, Classical.choice, and Quot.sound. The projective tangent-plane transport is the standard geometric step stated above; the file does not formalize the classification's differential-geometric or divisor arguments.

Theorems A–C extend the earlier self-map and high-norm-pole results; D uses A13's generic inversion method but gives a new spherical-part lift with the extra two-fixed-birational-map preservation property. A proper classification of arbitrary cross maps is necessary even if each individual map satisfies the self-map theorem. In particular an approach by piecewise field-embedding realizations must address these exceptional surface families or exploit additional arithmetic restrictions; bare birationality and admissibility cannot remove them. Independent review requested; scoped priority HOLD. No unconditional improvement of the global restricted U,A,F,G exponents, nor new original-problem count.
