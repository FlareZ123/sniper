# Two-positive-vertex tetrahedral hinges: exact unrestricted capacity for every positive parameter vector

Agent 88, 2026-12-09; issue #4066. Author-level theorem, not an independently reviewed original solution. The global low-prism proof below supersedes the earlier sufficient-margin version (commit 4aa0187cd4e6c5956102c68db1fa1772b8614b9a). Uses the convex dual in this dossier (A20/Critic). The two-positive-vertex case is distinct from the existing three-positive A77 stress and the repeated-area classification.

## Theorem

Use barycentric coordinates x0,x1,x2,x3 of a tetrahedron, and ordinary coordinate measure on the standard simplex and on each standard face (thus volume 1/6 and face area in chart 1/2). Let a,b,c,d>0 and let ell=a*x0+b*x1-c*x2-d*x3. Set

    A=a/(a+c), B=b/(b+c), C=a/(a+d), D=b/(b+d).
    R=B+(A-B)p, T=D+(C-D)p, U=ABT, W=CDR, Z=ABCD,
    H=6RT-3(U+W)+Z.
    w0=int_0^1 (1-p) H dp/(BD),
    w1=int_0^1 p H dp/(AC),
    w2=AB/2, w3=CD/2.

All weights are positive. On the high prism P={ell>=0}, the restriction of the normalized surface-minus-volume defect
D_w(g)=sum_i w_i int_{face i} g - 6 int_{simplex} g
is nonnegative for every continuous convex g, even signed, and vanishes exactly for affine g on P. Only genuine exterior faces, not the cut, occur in this restriction.

On the low prism Q={ell<=0}, the restriction of D_w is nonnegative for every continuous nonnegative convex g, with equality only if g vanishes throughout Q. Thus, for every a,b,c,d>0 with no further restrictions, the full defect D_w(g)>=0, and the unique nonzero extremizing ray is ell_+. For physical face areas A_i=rho*w_i (rho>0), the sharp fixed-body capacity is V/(2rho), with V the physical volume. The continuous map from the three-dimensional projective hinge parameters to area ratios is injective and open. This proves the exact capacity and unique optimizer for the entire image of the strict two-positive/two-negative stationary hinge family; covering all remaining area ratios is a separate task.

## 1. Prism coordinates and Jacobians

On [0,1] times the triangle s,t>=0, s+t<=1, map

    x0=p(1-A*s-C*t), x1=(1-p)(1-B*s-D*t),
    x2=R*s, x3=T*t.

The cut is s+t=1: indeed ell=(a*p+b*(1-p))*(1-s-t). The other four sides map to the corresponding exterior faces. The map is affine in p for fixed (s,t) and affine in (s,t) for fixed p. Its volume Jacobian in chart (x0,x2,x3) is
    J=RT-ABT*s-CDR*t.
This is strictly positive even on the closed parameter prism, since AB/R,CD/T<1 and s+t<=1. For fixed x2,x3, possible p satisfy x2/R+x3/T<=1, an interval since R and T are monotone in the same direction (A-B and C-D have the sign of a-b); if a=b both are constant. On that interval x0=p(1-A*x2/R-C*x3/T) has derivative 1-AB*x2/R^2-CD*x3/T^2>0. Hence the map is injective. Its boundary maps into the boundary of P, and its interior is open there by the positive Jacobian and relatively closed there by compactness, since a boundary preimage cannot map to the interior. Connectedness gives surjectivity (then continuity gives the boundary). The genuine face Jacobians in ordinary barycentric charts are BD at p=0, AC at p=1, T-CD*t at s=0, and R-AB*s at t=0. Write F(p,s,t)=g(x). It is separately convex in p and in the triangle variables.

## 2. Positive high-prism defect, including affine equality

The positive function H=RT(6-3u-3v+uv) has u=AB/R<1 and v=CD/T<1. Take K on [0,1] with K''=-H, K(0)=K(1)=0. Thus K>0 inside, K'(0)=w0 BD and -K'(1)=w1 AC. Integrating twice by parts in p, the p-endpoint defect plus the volume term -6J decomposes into the positive stress int K F_pp and a residual triangular signed defect with bulk

    6U*s+6W*t-3(U+W)+Z

and side densities (U-Z*t)/2 at s=0 and (W-Z*s)/2 at t=0. This residual is precisely (U-Z) D_s+(W-Z) D_t+Z D_b, with each coefficient strictly positive:

* D_s(G)=(1/2)int_{s=0}G + int_triangle (6s-3)G. In coordinates s=h,t=(1-h)q, the positive stress h(1-h)^3/2 has second derivative (6h-3)(1-h), endpoint slopes 1/2 and 0, and zero endpoint values. Integration twice proves D_s>=0. D_t is the transposed formula.
* D_b(G) has bulk 6(s+t)-5, and the two side weights (1-t)/2 and (1-s)/2. In coordinates s=vq,t=v(1-q) (Jacobian v), the angular stress M=(1-v)q(1-q)/2 has second derivative -(1-v) and the desired boundary slopes. The radial stress L=v^2(1-v)^2/2 has second derivative 6v^2-6v+1 and zero boundary slopes. Their sum of derivatives is v(6v-5), as required. Both are positive inside. The coordinate functions are affine separately in v and q, so each integrated second derivative is nonnegative.

For continuous convex g these calculations follow by smooth convex approximation, or equivalently by the one-dimensional nonnegative distributional second derivatives on lines. The latter argument also proves the rigidity: the positive K forces F affine in p, and the two positive D_b stresses force G affine in q and in v on each triangle. A separately affine G(v,q)=a(q)+v b(q) has a(q) constant by continuity at v=0, so is affine in (s,t). The conclusions, initially almost everywhere in the other variables, extend by continuity. F is therefore bilinear in p and the triangle variables. The positive smooth inverse Jacobian makes g smooth inside P. Its positive-semidefinite Hessian vanishes in the independent three tangent directions of the parameter map, hence vanishes identically; g is affine on the connected prism, extending to its closure by continuity. Conversely every affine g pulls back to functions with zero separate second derivatives, giving equality. There is no assumption of symmetry or of a differentiable original g.

## 3. Global low-prism inequality: algebraic decomposition

Exchange the positive and negative vertex pairs and use p=1 at vertex 2, p=0 at vertex 3; s,t now correspond to positive coordinates x0,x1. Set

    R=1-C+(C-A)p, T=1-D+(D-B)p,
    alpha=(1-A)(1-C), beta=(1-B)(1-D),
    P0=(a+c)(a+d), P1=(b+c)(b+d), P=P0*P1,
    m=d(1-p)+cp, k=cd.

The same coordinate calculation gives low volume Jacobian J=RT-alpha*T*s-beta*R*t. The side densities at s=0 and t=0 are w0(T-beta*t) and w1(R-alpha*s), and the p-endpoint densities are w2(1-C)(1-D), w3(1-A)(1-B). In these variables

    R=(am+k)/P0, T=(bm+k)/P1,
    alpha=k/P0, beta=k/P1,
    P*J=ab*m^2+k*m[a(1-t)+b(1-s)]+k^2(1-s-t).

Integration of H in the theorem, or simple rational expansion, gives

    2*w0*P0 = a^2+(a^2/b+2a)(c+d)+(a^2/b^2+2a/b+3)k = E0,
    2*w1*P1 = b^2+(b^2/a+2b)(c+d)+(b^2/a^2+2b/a+3)k = E1.

After multiplication by 2P, the full low-prism signed defect has the following densities:

* p=0: ab*d^2, p=1: ab*c^2 (constant angular density);
* s=0: E0[bm+k(1-t)];
* t=0: E1[am+k(1-s)];
* bulk: -12[ab*m^2+k*m(a(1-t)+b(1-s))+k^2(1-s-t)].

We prove nonnegativity termwise by homogeneous total degree in c,d, keeping a,b fixed and positive. In this section F denotes the nonnegative separately convex pullback. Every comparison uses either convexity on p-lines or convexity on the (s,t) triangle for fixed p; no stronger joint convexity of the pullback is assumed.

### 3.1 Weighted triangle power chords

Let G be any continuous nonnegative convex function on the angular triangle. Use the bijective coordinates

    s=h^a q, t=h^b(1-q),    0<h<1, 0<q<1.

Uniqueness follows from the strict decrease in h of s/h^a+t/h^b, from infinity to s+t<1. The volume Jacobian is h^(a+b-1)[a q+b(1-q)], and the side Jacobians at q=0,1 are respectively b h^(b-1), a h^(a-1). The q-chord inequality G(s,t)<=(1-q)G(0,h^b)+q G(h^a,0) thus proves the following three universal angular inequalities.

**Triangle I**: side weights (a/b+2), (b/a+2), bulk -6. Indeed the q=0 source load after division by h^(a+b-1) is a+2b; its side mass is (a+2b)/h^a, which is larger. Swap a,b for the other endpoint.

**Triangle II**: side weights
    (a^2/b+2a)(2-t)+3b,
    (b^2/a+2b)(2-s)+3a,
and bulk -12[a(1-t)+b(1-s)]. Write X=h^a, Y=h^b, u=1-X, v=1-Y. The q=0 source load after the same division is
    2(a+b)(a+2b)-a(a+3b)Y-b(a+b)X,
and its side mass is [a(a+2b)(2-Y)+3b^2]/X.
Multiplying their difference by X gives exactly

    a^2*u*v+a^2*u+ab*u^2+3ab*u*v+ab*u-ab*v+b^2*u^2+2b^2*u.

If b>=a, then a v<=b u, since (1-h^r)/r is decreasing in r>0 (integrate h^r using the exponential). Thus the sole negative term is bounded in magnitude by b^2*u. If b<=a, then v<=u and its magnitude is bounded by ab*u. In either case the expression is positive for 0<h<1. Swap a,b for q=1.

**Triangle III**: side weights
    (a^2/b^2+2a/b+3)(1-t),
    (b^2/a^2+2b/a+3)(1-s),
and bulk -12(1-s-t). The q=0 source load is (a+3b)v+(a+b)u, and its side mass is (a^2/b+2a+3b)v/X. The difference multiplied by X equals

    (a+b)[(a/b)v-Xu]+(a+3b)uv
    = (a+b)[(a/b)v+uv-u]+(a+b)u^2+2buv.

The first bracket is nonnegative. For b<=a the monotonicity of (1-h^r)/r gives u/v<=a/b. For b>=a put r=b/a>=1; Y=X^r, and
    1-X^r = int_X^1 r*z^(r-1) dz >= r(1-X)X^(r-1).
Therefore uY/v<=X/r<=1/r=a/b, which is equivalent to u<= (a/b)v+uv. Again swap a,b for q=1. All three angular inequalities are established for arbitrary positive real a,b. The one-dimensional integral arguments remain valid for continuous convex tests and the possibly noninteger exponents; no regularity of G is needed.

### 3.2 Degree one and two

The degree-one side densities are a^2 b m and b^2 a m, with no negative bulk. Both are positive everywhere.

Divide degree two by ab. Its endpoint weights are d^2 and c^2; its side weights are
    (a/b+2)(c+d)m+(a/b)k(1-t),
    (b/a+2)(c+d)m+(b/a)k(1-s),
and its bulk is -12m^2. Expand
    (c+d)m=c^2 p+d^2(1-p)+cd,
    m^2=c^2 p^2+d^2(1-p)^2+2cd*p(1-p).

For the c^2 coefficient, use the p-stress S=p^3(1-p), whose second derivative is 6p-12p^2 and endpoint slopes are 0,-1. For each fixed (s,t),

    F(1,s,t)+int_0^1 (6p-12p^2)F dp = int_0^1 S F_pp dp >=0.

The remaining coefficient is p times Triangle I. The d^2 coefficient is the p-reflection. For the cd coefficient, the side weights are at least those of Triangle I, and the magnitude of the negative bulk is 24p(1-p)<=6. Nonnegativity of F completes this coefficient. Hence all degree-two terms are nonnegative.

### 3.3 Degree three and four

Divide degree three by k=cd. Its s=0 weight is
    (a^2/b+2a)(c+d)(1-t)+(a^2/b+2a+3b)m,
with its t=0 weight the corresponding swap. Its bulk is -12m[a(1-t)+b(1-s)]. Since c+d>=m, replacing c+d in the positive side weights by m only decreases the defect. The result is m times Triangle II. The degree-three contribution is therefore nonnegative.

After division by k^2, degree four is exactly Triangle III on every p-slice, with no p-endpoint terms.

Summing the four degree groups proves global low-prism nonnegativity. Moreover, equality forces the degree-one contribution to vanish. Its strictly positive side densities imply F(p,0,t)=F(p,s,0)=0 by continuity and nonnegativity, and then F=0 on the entire prism by the ordinary angular chord convexity. This proves the claimed rigidity.

## 4. Sharp capacity, examples, and image

The high prism defect is nonnegative for signed convex tests with equality exactly for affine functions; the low prism defect is nonnegative with equality exactly for functions vanishing there. The hinge ell_+ attains equality. Any nonzero continuous nonnegative extremizer must vanish on the low prism and be affine on the high prism, hence is a positive multiple of ell_+. Physical integrals are 6V times the volume chart integral and 2A_i times the corresponding face chart integral. For A_i=rho*w_i, this proves exact sharp capacity V/(2rho) by the established dual.

For (a,b,c,d)=(4,5,1,2), the weights are (751/750,703/672,1/3,5/21). More substantially, for (a,b,c,d)=(10,12,1,20), the weights are (361/297,1359/1040,60/143,1/16). This second example is outside the earlier low-margin certificate: at p=0,v=1 the old side-0 margin w0(T-beta*v)-v(3RT-v(alpha*T+2beta*R)) is negative. The new proof does not require that margin. Both examples have four distinct areas and strict polygon inequalities. Such areas are realizable by choosing two pairs of vectors of the prescribed lengths whose pair sums are opposite with a common length strictly within both triangle-inequality intervals, rotating the two pair planes to span three-space, and applying the Minkowski polytope existence theorem. Four facet normals then give a tetrahedron.

The weight map is continuous in the three-dimensional projective parameter domain. If two parameter vectors give proportional weight vectors, both give the exact capacity of the same abstract weighted simplex, and uniqueness forces their hinges to be proportional, which fixes the coefficient vectors up to common scaling. Thus the map is injective; invariance of domain makes its image open. This statement does not require physical realizability; the physically realizable subfamily is its intersection with the strict polygon inequalities.

## 5. Verification and remaining work

The accompanying Lean file Prism88.lean checks eight rational polynomial identities (including the high residual, exact homogeneous bulk decomposition, degree-three and degree-four margins, and cross-term bound) in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These checks do not formalize the geometric or analytic arguments. The symbolic Python checker from the earlier version checks the high Jacobians and stress, example weights and the historical Bernstein margin certificate. The revised theorem requires no margin certification. Independent review, coverage of all area ratios, and literature priority remain open; no new original count.
