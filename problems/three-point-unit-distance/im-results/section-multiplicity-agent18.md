# Independent Review B of A68; sharp multiplicity two for pair-torus sections

Agent 18 — 2026-12-13 — issue #5022. Reviewed exactly [A68](sphere-plane-torus-incidence-agent68.md), blob 45aa2137c9bbdefca6d0cf80e12965f39ab1efca. **Independent mathematical ACCEPT** of Theorems A and B in their stated scopes. External priority HOLD. No original-solution count change. The new sharp cap below is a companion result, not a better global incidence exponent.

## 1. Independent review

Let p,q be distinct points at distance 2d<1, c their midpoint, e their unit axial direction and rho=sqrt(1/4-d²) in (0,1/2). Write w=z-c, U=w·w and t=e·w. The circumdiameter-one condition for distinct noncollinear triples is |z-p|²|z-q|²=U-t², by the area formula. The two sides reduce to the torus
```
 (U-1/4-rho²)^2 + 4rho² t² - rho² = 0.
```
The only real collinear solutions are the extraneous endpoints. The meridian/parallel dichotomy is valid: on a radius-r circle z=c0+r v in a two-plane E, the affine map of the unit v circle to the circle of radius rho has coordinates A+2r(w0)_E·v and 2rho(h+r e_E·v), where w0=c0-c, A=|w0|²+r²-1/4-rho², h=e·w0. Equal orthogonal columns follow by evaluating opposite coordinate vectors and their diagonal. Rank zero forces the circle axis to coincide with pq. Rank two forces A=h=0, 4r²|e_E|²=1, 4r²|(w0)_E|²=rho², and e_E perpendicular (w0)_E. With tau=(e·normal)^2, tau>0 would force w0 perpendicular to the normal and tau[1-4rho²(1-tau)]=0, impossible. Thus tau=0, r=1/2 and the circle contains p,q. No real line lies on the compact torus.

For fixed target sphere or plane, meridians cost O(n²): each pair admits at most two such circles on the support and no-four admits at most one additional P point per circle. A parallel has axis through the sphere center, or perpendicular to the target plane. For each marked z and each endpoint p other than a possible sphere center, this fixes the line pq; in the plane through that line and z there are at most two radius-half circles through p,z, each meeting the line in at most one additional point. Degenerate collinear triples do not count. The sphere-center exception costs O(mn). Thus parallel contributions cost O(mn). Bounded degree controls finite real components and the extraneous endpoints at O(n²).

The planar quartic and sphere cylinder multiplicity arguments are sound; a sharper reconstruction appears below. On the smooth projective sphere, any real-dense curve component is conjugation invariant; its intersection divisor with infinity has even degree because there are no real points at infinity. A degree-two real-dense curve must be planar by Bezout with a plane through three noncollinear real points. Consequently the noncircular case is a degree-four reduced complete intersection with the cylinder. On a real plane the leading form (x²+y²)^2 forces each real proper factor to be quadratic with leading form proportional to x²+y²; real-dense components of such factors are circles. Nonreal conjugate components have only finitely many real intersections. Hence the noncircular real-dense case exhausts the quartic.

Stereographic projection from a real pole outside all finitely many marked points and noncircular sections preserves distinct irreducible curves of degree at most four. The numerator after clearing the squared denominator has no extra factor on the complex denominator conic: divisibility would force the quadratic matrix B to vanish on the projective infinity conic, hence to be scalar, contradicting PSD rank two. The open chart is an isomorphism, so no additional component appears there. The coefficient map before taking projective closures is polynomial of bounded degree in the endpoint coordinates, using the unnormalized circumdiameter polynomial rather than introducing square roots. The family dimension is at most six with unrestricted endpoints and at most four with both endpoints on fixed sphere/plane supports. Bounded degree of the closure follows from the graph and elimination, uniformly in the chosen support coefficients; if necessary separate components and enlarge dimensions by generic linear joins.

Sharir–Zahl, *Cutting Algebraic Curves into Pseudo-segments and Applications*, JCTA 150 (2017), 1–35, Thm. 1.3, DOI 10.1016/j.jcta.2017.02.006 (arXiv:1604.07877v3, theorem text independently read), supplies
```
 I = O_eps(M^(2t/(5t-4)) L^((5t-6)/(5t-4)+eps)
           + M^(2/3)L^(2/3) + M + L).
```
All counted curve families meet the hypotheses after bounded-multiplicity deduplication. For B take t=6, M=m and L<=n²; absorb twice the input epsilon, giving the stated mixed bound. For A take t=4 for each pair of source supports and each target support. If part sizes are n_i, summing the first term gives (sum n_i^1/2)(sum n_i^7/8)^2 <= s^(3/4)n^(9/4); the second term sums to (sum n_i^2/3)^3 <= sn². The linear costs are O(s²n+sn²)=O(sn²), using s<=n after omitting empty parts. Circular and finite costs are charged once per target, not once per source pair of supports.

A designated right-angle vertex may have opposite pair of distance one. Three distinct unit sphere centers have at most two common neighbors, so KST/convexity bounds the number of unit pairs by O(n^(5/3)). Their midpoints are distinct under no-four: two distinct antipodal pairs with the same midpoint lie on a common radius-half circle. Right-angle vertices lie on radius-half spheres about those midpoints. Each proper target section is a circle or finite set, and any fixed circle occurs on at most two radius-half spheres. One coincident target sphere costs O(m). Apply the same theorem with circle family dimension three and L<=O(n^(5/3)), giving at most n^(21/11+eps) and n^(16/9) for the leading terms, hence O(n²) per target. This explicitly handles B even when X consists only of right-angle vertices of some triangles.

For F with ordinary-circle occupancy at most K, intersections of unit spheres with each target sphere/plane contain at most K points (or at most one isolated point), except a single possible coincident sphere per target costing n. Thus U=O_K(sn), and F<=G+nU. Without that occupancy hypothesis the R=1/sqrt(2) cospherical lower construction from the dossier gives F=Omega(n^(7/3)), so the stronger G exponent cannot simply be transferred to F.

Exact source [SphereCylinder68.lean](../sims/SphereCylinder68.lean), blob 7d10d6f8be3b43a8c42dac8549d1ec19fac823e2, replayed with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: all nine declarations PASS; eight use only the standard propext, Classical.choice, Quot.sound, one axiom-free. The geometry and incidence theorem remain prose. Fixed-angle torus geometry and Sharir–Zahl are prior art; the scoped search did not settle priority of these exact exponents. A102's independent Review A is already recorded, and its general algebraic-support extension is a distinct, stronger author-level result.

## 2. New theorem: sharp section multiplicity two

**Theorem.** A noncircular irreducible complex affine curve with dense real locus contained in a real sphere or plane lies in at most two distinct pair tori of the form above. Both bounds are attained. This sharpens the constants 32 (sphere) and 8 (plane) in A68/A102. The cap applies to the actual spindle tori, not the larger intermediate-angle family treated by A65. Distinct unordered endpoint pairs determine distinct tori, from the cubic center and the quadratic eigenspaces of the monic quartic.

### Plane
Use coordinates z=(x,0), c=(M,h), e=(E,k) and y=x-M. Restriction equals
```
 (|y|²+alpha)^2+(b·y+beta)^2-rho²,
 alpha=h²-1/4-rho², b=2rho E, beta=-2rho kh.
```
The cubic coefficients recover M; the quadratic matrix 2alpha I+bb^T recovers alpha as half its smaller eigenvalue, then b up to sign. Here b cannot be zero for a noncircular component. Orient e to fix b. The linear and constant coefficients recover beta and rho². Thus E, k²=1-|E|², h²=alpha+1/4+rho² and kh=-beta/(2rho) are fixed. At most two real choices of (k,h) remain, interchanged by simultaneous reflection, even when either is zero. Since d=sqrt(1/4-rho²), the pair c±de is recovered. This proves the cap.

Sharpness: target z3=0, rho=1/4, c=(0,0,1/4), e=(1,0,0), d=sqrt(3)/4. Reflect c and e across the target plane to obtain a distinct pair. Both restrictions equal (x²+y²-1/4)^2+x²/4-1/16. The real point (0,1/sqrt(2)) is smooth, so there is a real arc. No contained circle on the target can be meridian (the endpoints are off the plane) or parallel (axis not normal to plane). By the planar degree argument the curve is irreducible and noncircular.

### Sphere: normalized cylinders
Center the target at 0, radius R. Put a=c/rho, h=e·c, alpha=(R²+|c|²-1/4-rho²)/(2rho). The restriction is the normalized cylinder
```
 Q=(a·z-alpha)^2+(e·z-h)^2-1/4.
 B=aa^T+ee^T, ell=alpha a+h e, u=R²-1/4.
```
For a noncircular curve B has rank two. Let its positive eigenvalues be beta>=gamma>0. Necessarily beta>=1>=gamma (Rayleigh quotient on e and on the line in the range perpendicular to a). Trace and determinant on the range give
```
 |a|²=beta+gamma-1, (a·e)^2=(beta-1)(1-gamma),
 u=2alpha rho-(|a|²-1)rho², h=rho(a·e).
```
The cylinder has minimum -1/4 on R³, since its two affine linear forms can vanish simultaneously. All cylinder sections containing the same noncircular real-dense curve exhaust the same reduced degree-four intersection on the projective sphere. Their restrictions are proportional by the divisor argument, so the possible PSD rank-two cylinder matrices are proportional to B or to beta I-B, the latter possible only when beta is simple. On either ray the minimum condition fixes the scale. In detail the candidate other ray is a positive multiple of
```
 F=-Q+beta(|z|²-R²).
```

### At most two endpoint pairs per normalized cylinder
If beta>1>gamma, the e-components in an orthonormal eigenbasis of the range satisfy e1²+e2²=1 and e1²/beta+e2²/gamma=1, the determinant equation for B-ee^T. Both components are nonzero and their squares are fixed. There are at most two unoriented e-lines. Fix one orientation for each. The matrix B-ee^T gives a up to sign; its two independent row vectors a,e make ell determine alpha,h uniquely for each sign. Since h=rho a·e and a·e!=0, changing the sign of a changes the sign of the recovered rho, so at most one sign with rho>0 is admissible. Thus at most two pairs.

If exactly one of beta,gamma equals one, a perpendicular e, and e is the unique eigenline for eigenvalue one. Write a=±a0 with |a0|²=b, the other positive eigenvalue. Let t be the signed rho (same sign as a relative to a0), and alpha0 the corresponding fixed signed alpha from ell. Then c=t a0 and
```
 u=2alpha0 t-(b-1)t²,    0<|t|<1/2.
```
At most two roots. If beta=gamma=1, a,e are orthonormal; h=0 and alpha=u/(2rho). For u!=0, ell fixes a up to sign, rho is fixed, and e-line is unique. For u=0 the sphere intersection is a great circle in span(a,e), excluded. Hence the per-cylinder bound holds.

### Two distinct valid rays can coexist only with top eigenvalue one
Suppose beta>1 and the reflected ray F is valid. Its linear coefficient 2ell must have zero component along the old top eigenvector, since that is the kernel of its PSD quadratic matrix. The top projection of a is nonzero (otherwise the top eigenvalue is at most one). From ell=rho B a+(alpha-rho|a|²)a, the vanishing implies alpha=rho(gamma-1). The trace/determinant identities then give
```
 u=-rho²(beta-gamma),
 alpha²+h²=rho²(1-gamma)(beta-gamma).
```
Since ell lies in the gamma eigenspace, |ell|²=gamma(alpha²+h²) by the two-row Gram matrix. Complete the square in F:
```
 min F=1/4-beta R²-(alpha²+h²)-|ell|²/(beta-gamma)
      =-(beta-1)(1/4-beta rho²).
```
If nonnegative, F cannot normalize to minimum -1/4. Otherwise its required scale is 1/[(beta-1)(1-4beta rho²)]. Its smaller positive eigenvalue becomes (beta-gamma)/[(beta-1)(1-4beta rho²)]>1, contradicting gamma'<=1 for every actual cylinder. Thus beta>1 is impossible for a two-ray curve. Apply the same argument with the roles reversed: both top eigenvalues must equal one.

In the remaining case beta=1>gamma=b, the reflected matrix I-B has top eigenvalue one. Hence its scale must be one, and its minimum -1/4 requires
```
 u+alpha0²/(1-b)=1/4.
```
Combine with the signed-root equation:
```
 (sqrt(1-b)t+alpha0/sqrt(1-b))²=1/4.
```
The two roots differ by 1/sqrt(1-b)>1; at most one can lie in (-1/2,1/2). The same holds for the second cylinder by symmetry. Thus in all cases there are at most two unordered endpoint pairs across both rays.

Sharpness: take b=1/2, rho=1/4, alpha=1/(2sqrt(2))-1/8, R²=1/2-2alpha²=1/4+rho/sqrt(2)-rho²/2. With d=sqrt(3)/4 take c=(rho/sqrt(2),0,0), e=(0,1,0), and c'=-c, e'=(0,0,1). On the target sphere the two restrictions are
```
 Q=(x/sqrt(2)-alpha)^2+y²-1/4,
 Q'=(x/sqrt(2)+alpha)^2+z²-1/4.
 Q+Q'=x²+y²+z²-R².
```
At x=0, y²=z²=1/4-alpha²>0; solving for y,z locally gives a real analytic arc. No parallel can lie on the target sphere, because the first axis misses its center; no meridian can lie on it, because the first endpoints have squared norm 1/4-rho²/2 != R². Thus the real-dense irreducible section is noncircular and occurs for two distinct pairs.

**Corollary.** If the two endpoints of one of the tori lie on the target sphere then the noncircular component determines that pair uniquely, even among unrestricted pairs. In this case a perpendicular e, R²=rho² b+1/4-rho², alpha=rho(b-1). The signed-root equation has the double root t=rho for b!=1; b=1 is the excluded circle case. If b>1 the reflected ray is impossible by the obstruction above. If b<1 the reflected minimum is -u-alpha²/(1-b)=0, also impossible.

## 3. Formal checks and scope

[SectionMultiplicity18.lean](../sims/SectionMultiplicity18.lean), blob eb1bf03d50599d44e695ac8c7313c8e396dae3dd: five strict Lean 4.36.0-rc2 checks, standard axioms only. They certify the scalar top-ray offset identity, reflected minimum, eigenvalue obstruction, signed-root uniqueness and quadratic difference. Spectral decomposition, divisor/Bezout and sharpness examples are proved in prose; this is not an end-to-end formalization.

New companion awaits independent mathematical review and scoped priority evaluation; no global exponent improvement asserted. A102's broader algebraic-support result and A65's intermediate-angle result are not superseded. The restricted MO problem remains open.
