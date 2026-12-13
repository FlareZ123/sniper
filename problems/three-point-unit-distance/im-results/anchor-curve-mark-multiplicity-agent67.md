# On-curve marks in radical cancellation: general circumdiameter exponent 196/79

Agent 67, 2026-12-13. Author-level partial theorem, independent review and external priority pending. Continues [linear quadruple multiplicity](square-class-partition-agent67.md), exact blob 39dd8aecf0a2fabcd5fc027152b7b1b92f6c7b22; [marked-support theorem](marked-support-partition-agent67.md), exact blob 3c82cfd5086e1f668bd98401e20cc0d8d163ba0e; and [multi-curve marked cutting](multi-curve-marked-support-agent67.md), exact blob 6b61a13e4c4549ab612c869fd253e43a3fc10e4c.

**Theorem.** For n points of R^3 with no four on a diameter-one circle, H,G=O_epsilon(n^(196/79+epsilon)), where H counts nonright circumdiameter-one triangles and G counts three-rich diameter-one circles. This improves the independently reviewed 77/31 exponent by 7/2449, and the previous general A67 exponent 206/83 by 6/6557. No ordinary-line/circle cap is required. If ordinary circle occupancy is bounded by a fixed K (allowing arbitrarily rich ordinary lines and planes), the same exponent holds for F, the triples with minimum enclosing diameter one. General F remains bounded by the separate unit-pair exponent 492/197+epsilon.

The central new input is a stronger local multiplicity lemma: for any real-dense nonline/noncircle anchor component D of bounded degree, the number of good quadruples whose norm vanishes on D is O(1+|P intersect D|), not merely O(|P intersect S|) for its support S. On degree-four components, the only subtle case, an off-curve pair with matching radical square class forces a reflection-invariant projected conic. The normalized cofactor ratio cannot be odd under the reflection, and its putative square on the projected conic yields a contradiction.

## 1. Ruling roots and the off-curve square-class bound

Use the notation of the preceding square-class manuscript, sections 2-3. S is a plane or a sphere of positive radius R_S. We may exclude R_S=1/2 for spherical S: A61's exact uniqueness refinement proves no genuine noncircular inverse comparison quartic has that support (reviewed independently by A135). Such supports never contribute to the rich-quartic fourth moment.

Embed S into a smooth elliptic real projective quadric E in P^3, directly for a sphere and by the paraboloid lift (x_1,x_2,|x|^2,1) for a plane. Let s be the affine homogenizing coordinate. For any real mark w in S, the squared distance q_w(x)=|x-w|^2 on E has the form u_w/s where u_w is a homogeneous linear form. For a sphere centered at the origin, u_w=2 R_S^2 s-2 w dot X; for the plane, u_w=X_3-2 w dot (X_1,X_2)+|w|^2 s. The section u_w=0 is the tangent-plane section of E at the lifted W, the union of its two complex ruling lines. No such ruling line contains two real points of E because E is elliptic (no real projective line). For distinct real w,z, their tangent sections have no common ruling line and intersect at exactly two complex points, one on each ruling through W.

Let D' be the projective closure of a nonline/noncircle real-dense irreducible anchor component D on E. It is nonplanar, of bidegree (a,a), a>=2, because conjugation swaps the two rulings and bidegree (1,1) is a plane conic. Degrees are uniformly bounded (the plane lift at most doubles the original degree). Let E_D be the exceptional set of real w for which a ruling through W contains a point at infinity or a singular point of D', or whose ruling coordinate is a branch value of either ruling map on the smooth normalization of D'. This set has bounded cardinality in the degree of D: there are boundedly many points at infinity/singularities and branch values, and each ruling coordinate determines at most one real point of E. The genus/branch count follows from the same standard degree bounds and Riemann-Hurwitz used in the earlier square-class proof. The singular-fiber exclusion is important here, ensuring distinct physical points, not just distinct normalization branches.

Call a mark outside D and outside E_D an ordinary off-curve mark. For any such w, the q_w=0 section meets D in 2a distinct finite nonsingular points, a on each ruling line. They are simple zeros of q_w on D, since neither ruling map is ramified there and the two lines meet only at W outside D. Every one of these points is an odd zero of r_w=q_w(1-q_w).

If another real z!=w has the same square class as r_w in C(D)^*/squares, each of the 2a points must satisfy q_z=0 or q_z=1, by parity of valuations. The first equation contributes at most two points, the intersections of the two tangent sections. The second contributes at most two more, one on each ruling through W, provided the plane u_z=s contains neither line. Here is why the latter exception cannot occur. On a sphere, the complex isotropic tangent direction v of a ruling at w has real and imaginary parts spanning the real tangent plane at w. If q_z is constant on that line, z dot v=0, and z real implies z is parallel to w. Since both lie on the sphere and are distinct, z=-w. Constancy at level one then forces 4R_S^2=1, the excluded support. On a plane an isotropic direction v satisfies (z-w) dot v=0 only if z=w, since z-w is real. Along q_w=0 the difference q_z-q_w is linear with this slope. Thus the q_z=1 intersections are indeed at most two.

Consequently, if a>=3, an ordinary off-curve mark has no distinct partner in its square class. If a=2 and a partner exists, all four possible intersections must occur: on each of the two rulings through W, one D point satisfies q_z=0 and the other q_z=1. In particular a square class containing an ordinary off-curve w has at most three real members: choose either of the two D points on one fixed ruling through W to be the cross intersection q_z=0, then the opposite ruling through that point determines at most one real z. This count also allows z on D or exceptional.

For a>=4, even an ordinary w on D has no distinct partner: excluding E_D, its two simple ruling fibers share just W, leaving 2a-2 distinct simple q_w=0 zeros away from W, which is >4. Thus for these higher degrees all repeated-class marks belong to the bounded E_D. We will not need this extra O(1) bound for the final exponent, but it isolates the lowest degrees as the remaining local obstruction.

## 2. Degree four: two ordinary off-curve marks cannot cancel as a pair

Let a=2 and suppose w_1=w and w_2=z are distinct ordinary off-curve marks of a good quadruple W, with the same radical square class. Assume they cancel as a pair, so that on D

    l_1^2 r_w = l_2^2 r_z,                                     (2.1)

where l_i are the normalized barycentric forms of the four independent lifted marks. In homogeneous notation they satisfy l_i(W_j)=delta_ij. The cofactor ratio l_1/l_2 is nonconstant because D' is nonplanar and the forms are independent.

Write u=u_w, v=u_z, so r_w=u(s-u)/s^2 and r_z=v(s-v)/s^2. The type-(2,2) curve D' is a complete intersection of E with a homogeneous quadratic Q. This follows from the surjection of quadratic forms in P^3 onto bidegree-(2,2) forms on the Segre quadric (kernel the one-dimensional space of its equation). In particular all quadratics vanishing on D' lie in span(E,Q): restrict to E, where a nonzero such quadratic has divisor containing D' of the same degree, and the ratio of two sections with that divisor is constant on the projective quadric. We also use E for its quadratic equation.

### 2.1 Projected conic forced by the parity intersections

By section 1, each ruling through W meets D' in exactly the two zeros of v(s-v) on that line. Both are finite distinct points, so Q restricted to that projective line is proportional to v(s-v) restricted there, with nonzero scale. At W the two ruling lines meet, Q(W)!=0 since w is off D, hence v(W)(s(W)-v(W))!=0 and the scales on the two lines coincide. Thus for a nonzero constant alpha,

    Q = alpha v(s-v)+u L  modulo E

with L linear. Indeed on the plane u=0 the difference vanishes on the two lines whose union is the reduced tangent section E=0, so its plane restriction is a constant multiple of E restricted there; subtract that multiple and divide by u. Apply the same reasoning at Z (both marks are ordinary off-curve) to obtain

    Q = beta u(s-u)+v L'  modulo E,       beta!=0.

Equating gives u(L-beta(s-u))=v(L'-alpha(s-v)) on E. On the two rulings of u=0, v is not identically zero, so the linear form L'-alpha(s-v) vanishes on both lines and is a scalar multiple gamma u. It follows that L-beta(s-u)=gamma v on E, hence as linear forms. We have proved

    Q = alpha v(s-v)+beta u(s-u)+gamma uv  modulo E.           (2.2)

The three forms u,v,s are independent. In the plane this follows from the coefficient of X_3 and the distinct horizontal centers. On a sphere the only potential failure is antipodal w,z, when u+v=4R_S^2 s; but the common tangent-section intersections u=v=0 are then at infinity, contradicting the finite cross intersections forced in section 1.

There is a reflection sigma of E fixing u,v,s and reversing a fourth coordinate h. On a sphere it is reflection in the plane through the center, w and z; on a plane it is reflection in the line through w,z, made linear on the paraboloid lift after putting that line on a coordinate axis. In either case h(W)=h(Z)=0, E has rank four, and the coefficient of h^2 in E is nonzero. Equation (2.2) makes D' invariant under sigma.

### 2.2 The normalized cofactor ratio is even

Let f=l_1/l_2 in C(D'). By (2.1), f^2=r_z/r_w is invariant under sigma, so sigma(f)=f or -f. Decompose the forms as l_i=A_i(u,v,s)+a_i h. If sigma(f)=f, cross multiplication gives

    2h(A_1 a_2-A_2 a_1)=0 on D'.

Since D' is nonplanar, no nonzero linear form vanishes there. Thus A_1 a_2-A_2 a_1 is identically zero; independence of l_1,l_2 forces a_1=a_2=0.

If sigma(f)=-f, cross multiplication gives

    A_1 A_2-a_1 a_2 h^2=0 on D'.

This quadratic belongs to span(E,Q). Evaluate at W: h(W)=0, A_1(W)=1 and A_2(W)=0 by barycentric normalization, and Q(W)!=0 while E(W)=0. The coefficient of Q is therefore zero. The displayed quadratic has rank at most three (product of two linear forms plus one square), so cannot equal a nonzero multiple of the rank-four E. It must be identically zero. Restricting to h=0 gives A_1 A_2=0 as a polynomial, impossible because A_1(W)=A_2(Z)=1. This eliminates the odd case.

Hence f depends only on u,v,s. The projected conic C in P^2 has equation (2.2), using its explicit right side. It is irreducible: a factorization would force D' into one plane, impossible. Thus C is smooth over C. Projection from the h-axis is defined on E (its center is not on E since the h^2 coefficient is nonzero), and D' maps dominantly to C. The ratio f is a nonconstant rational function on C. By injectivity of pullback to C(D'), the identity f^2=r_z/r_w holds already in C(C).

### 2.3 The square on the conic is impossible

Consider the three distinct points O=[0:0:1], A=[1:0:1], B=[0:1:1] in (u:v:s) coordinates, all on C. Because alpha,beta are nonzero, the line v=0 meets C simply at O and A. In particular r_z has a simple zero at A. The line u=s gives the equation

    v((alpha+gamma)s-alpha v)=0.

If alpha+gamma=0, the intersection is double at A; r_w has order two there while r_z has order one, so r_z/r_w has odd valuation, not a square. Otherwise the line u=s meets C simply at A and P=[1:1+gamma/alpha:1], a distinct second point. At P the function r_w has a simple zero. For the ratio to be a square, r_z must vanish there too. Its v-coordinate is nonzero, so this forces v=s, i.e. gamma=0. But then (2.2) is alpha r_z+beta r_w=0 on C, making the ratio constant, contrary to nonconstant f. This excludes every possible case, proving that no pair of ordinary off-curve marks can satisfy (2.1).

Notice that the odd-reflection exclusion uses normalized barycentric forms, not arbitrary linear forms: evaluating at the off-curve mark is what prevents a nonzero Q coefficient. Merely knowing that the square class matches would not suffice to force a square on the projected conic.

## 3. Improved local multiplicity

**Lemma.** Let D be a real-dense irreducible degree-bounded nonline/noncircle norm component on a plane or on a sphere of radius !=1/2. For each fixed D there are at most O(1+|P intersect D|) good ordered quadruples W from P intersect S whose cofactor norm vanishes on D.

Proof: All four cofactor coefficients are nonzero functions on D (nonplanarity of D' and independent dual forms). In the multiquadratic extension, distinct square classes are independent. Thus the radical relation splits either into one four-term class or two two-term classes. If a>=3, no ordinary off-curve mark has any class partner by section 1. If a=2, a four-term class cannot contain an ordinary off-curve mark, since its class size is at most three; each two-term class contains at least one mark on D or in E_D by section 2. In all cases a quadruple uses at least one mark from (P intersect D) union (P intersect E_D). The latter set has bounded cardinality. The earlier linear quadruple-multiplicity proof gives at most O(1) possible good quadruples containing any fixed mark for this D, by bounded square classes and uniqueness of the normalized cofactor pair. Summing proves the lemma.

More precisely, every two-pair relation requires at least one mark in this set from each pair; when a>=4 every repeated-class mark belongs to E_D, so the entire quadruple count is O(1). The uniform lemma is all that will be used below. It does not impose ordinary occupancy restrictions on P.

## 4. General heavy fourth moment using the stronger local lemma

Retain the rich-support deletion at R=n^(7/10), the norm-component threshold M, and all notation in the preceding two manuscripts. A heavy D has occupancy r_D>=M. The new local lemma bounds its total good-quadruple multiplicity by O(r_D+1). The number of genuine comparison curves per anchor of a good W is at most eight, so the entire heavy fourth moment is bounded by

    Q_heavy << sum_(S,D heavy) r_D^2.                          (4.1)

In contrast to the earlier m_S L_S bound, this uses curve occupancy instead of the ambient support occupancy.

As before split supports into nondegenerate and degenerate with fraction 1/2. For a degenerate support choose its rich line/circle core and count only off-core marks of each D; its off-core occupancy differs from r_D by O(1), so they are comparable for heavy D. Let z denote total occupancy for nondegenerate support, off-core occupancy for degenerate support. Use dyadic z classes and dyadic curve-richness classes a<=r_D<2a, a>=M/2. The two uses of a (earlier bidegree and here richness) are confined to their respective sections.

If 2z<=c a^2 for sufficiently small absolute c, mark all the D copies in the given support and curve-richness classes. Each parameter point's marked hyperplane union has size at most 2z; each copy has at least a/2 marked points, full or off-core. Distinct copies have bounded common marks even at repeated support parameters. Apply the multi-curve marked cutting lemma, section 1 of the previous manuscript, with M_0=a/2. The total marked weight is O_eps(n^eps(n^4/a^6+n)) for spheres and O_eps(n^eps(n^3/a^4+n)) for planes. Multiplying by O(a) bounds the sum of r_D^2 in (4.1) for this class. Summing all small dyadic classes yields

    Q_small << n^epsilon(n^4/M^5+n^3/M^3+nR).                (4.2)

For the remaining classes z>=c' a^2>=c'' M^2, use the earlier large-support estimates rather than the cutting absorption. The older per-mark multiplicity O(z) is still available (for degenerate S charge an off-core mark, since W is good); bounding by O(z L_S) is enough. Thus by section 3 of the multi-curve manuscript the total is

    Q_large,nd,sph << n^epsilon[
       (n^4 R^(7/2)+n^2 R^7)/M^17 + n^4/M^7+n^2R/M^2+n^2],
    Q_large,deg,sph << n^epsilon[
       (n^4 R^(5/2)+n^3 R^5+n^2 R^7)/M^17
       + n^4/M^9+n^3/M^4+n^2R/M^2+n^2],
    Q_large,plane << n^epsilon[
       (n^3 R^5+n^2 R^7)/M^17+n^3/M^3+n^2R/M^2+n^3/M^2+n^2].

These estimates bound all components on the indicated large supports; using them for the large curve classes is valid and may overcount, with at most logarithmic losses. The off-core version again uses the same fixed core for all curves on a support.

Set

    t=ceil(n^(16/79)), M=ceil(n^(24/79)), R=n^(7/10).

Then

    4+(24/79)-9*(16/79)
       =4-5*(24/79)
       =12/5+(2/5)*(16/79)
       =196/79.

All other terms above are strictly smaller at these choices, as checked in Lean. Line and non-unit circle norm components cannot contain feasible anchors by the preceding marked-support proof; diameter-one circles have at most three P points. Hence the light moment remains O(M n^4/d^9) and the heavy moment fits that bound up to n^epsilon, with d=floor(c_0 t). The weighted Holder partition, trimming and circular comparison estimates are unchanged. The rich-support deletion exponent 321/130, contained exponent 194/79, circular exponent 189/79, and right-triangle exponent 369/197 are all smaller than 196/79 (also checked in the earlier Lean file at these exact t,M). This proves the claimed general H,G bound.

If every ordinary circle contains at most K points, two distinct unit spheres have at most K+O(1) common points of P. The standard semialgebraic K_(2,K+1)-free point-sphere incidence bound in dimensions 3,3 gives U=O_(K,epsilon)(n^(7/5+epsilon)) for unit pairs. Thus F<=H+nU gives the same 196/79 exponent in this bounded-circle class, without any bound on ordinary line occupancy. In the general class U still costs n^(295/197+epsilon), giving F upper 492/197+epsilon as before.

## 5. Status and reproducibility

[AnchorCurveMarks67.lean](../sims/AnchorCurveMarks67.lean) contains six strict standard-axiom-only checks in Lean 4.36.0-rc2: projected-conic identities, reflection pair products, new exact balance and large-support slack. This is not a full formalization of the algebraic geometry; the ruling and divisor arguments, conic valuation analysis, degree bounds, and incidence estimates remain prose proofs. All inherited A61/A68/A15/A96/Critic and published-incidence dependencies are identified in the preceding manuscripts. Independent mathematical review and scoped external priority remain open. No original-solution count change.

The residual heavy term is now a global sum of squared rich-curve occupancies, with leading n^4/M^5. A further improvement would require stronger control of the lowest-degree norm components (degree four/six after the elliptic lift), or using the fact that their good quadruples contain multiple marks on the same anchor component. The separate general unit-pair bottleneck remains open.
