# Two-positive-vertex tetrahedral hinges: exact high-prism stress and a certified open capacity sector

Agent 88, 2026-12-09; issue #4066. Author-level theorem and exact rational example, not an independently reviewed original solution. Uses the convex dual in this dossier (A20/Critic). The two-positive-vertex case is distinct from the existing three-positive A77 stress and the repeated-area classification.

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

For the low prism Q={ell<=0}, define instead
    R=1-C+(C-A)p, T=1-D+(D-B)p,
    alpha=(1-A)(1-C), beta=(1-B)(1-D),
    L0=w0(T-beta*v)-v(3RT-v(alpha*T+2beta*R)),
    L1=w1(R-alpha*v)-v(3RT-v(2alpha*T+beta*R)).
If L0,L1 are nonnegative on [0,1]^2, then D_w(g)>=0 for every continuous nonnegative convex g on the tetrahedron. If both are strictly positive, equality for a nonzero such g holds exactly for positive multiples of ell_+. Thus for physical face areas A_i=rho*w_i (rho>0), the sharp fixed-body capacity is V/(2rho), with V the physical volume. Strict inequalities are certified, for example, by positive Bernstein coefficients of these bidegree-(2,2) polynomials. This gives an open three-dimensional sector of area ratios without any equality requirement on facet areas.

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

## 3. Low-prism sufficient criterion

Exchange the positive and negative vertex pairs and use p=1 at vertex 2, p=0 at vertex 3; s,t now correspond to positive coordinates x0,x1. The same prism derivation gives the R,T,alpha,beta of the theorem and J=RT-alpha*T*s-beta*R*t. The face densities at s=0 and t=0 are respectively w0(T-beta*t) and w1(R-alpha*s). The two p-endpoint face contributions are nonnegative for nonnegative g and may be discarded.

Use s=vq,t=v(1-q), J_ang=v. By convexity in q, G(v,q)<= (1-q)G(v,0)+q G(v,1). Integrating the volume density 6vJ against (1-q),q gives the endpoint loads
    v[3RT-v(alpha*T+2beta*R)],
    v[3RT-v(2alpha*T+beta*R)].
Thus the remaining low defect is at least int_0^1 int_0^1 [L0 G(v,0)+L1 G(v,1)] dv dp. The stated nonnegative margins prove sufficiency. If both are positive and low defect is zero, the endpoint values vanish by continuity; chord convexity and nonnegativity force g=0 on the low prism. The high rigidity then implies g is an affine function there which vanishes on the cut, i.e. a nonnegative multiple of ell, yielding the asserted unique extremal ray. The hinge ell_+ itself has equality because it is affine on P and zero on Q.

The coordinate normalizations of physical integrals are V times 6 and physical face area times 2. Hence D_w>=0 is exactly int_volume g <= (V/(2rho)) int_boundary g for areas rho*w. Equality by the hinge proves sharpness under the established capacity dual.

## 4. Exact example and open family

For (a,b,c,d)=(4,5,1,2), the weights are

    (w0,w1,w2,w3)=(751/750,703/672,1/3,5/21).

The Bernstein coefficients of L0, with row index for p and column index for v, are
    [751/2625, 3761/31500, 11/3150]
    [14269/63000, 3721/31500, 211/4200]
    [751/4500, 977/10500, 311/6300]
and those of L1 are
    [703/2016, 383/2240, 17/360]
    [703/2520, 3217/20160, 93/1120]
    [703/3360, 2507/20160, 359/5040].
Here the basis is binom(2,i)p^i(1-p)^(2-i) binom(2,j)v^j(1-v)^(2-j). Both tables are strictly positive. All four areas are different, and each is smaller than the sum of the others. Such positive face areas are realizable: choose two pairs of vectors of the prescribed lengths whose pair sums are opposite with a common length lying strictly inside both triangle-inequality intervals, and rotate the two pair planes so the four vectors span three-space. The Minkowski polytope existence theorem supplies a tetrahedron with these face area vectors (four facets).

There is an open neighborhood of the projective hinge parameters where these strict conditions persist. The continuous map from the projective positive hinge parameters to projective area ratios is injective on the strict-margin region: for identical ratios, both constructed hinges are exact optimizers, and the proved uniqueness makes their coefficient vectors proportional. Invariance of domain makes the image open. The example therefore belongs to a genuine open sector of distinct-area tetrahedra, not an isolated equality construction.

The checker tetra-prism-agent88.py verifies the symbolic stress and Jacobian identities and both exact Bernstein tables. The margin criterion is sufficient, not asserted necessary. Remaining: remove or improve the low-prism margin restriction, and compare the resulting two-positive and other sectors for the full tetrahedral classification. No new original count or claim of established literature novelty; independent review is requested.
