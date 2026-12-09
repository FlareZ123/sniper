# Complete repeated-area tetrahedron capacity: the equal-largest-pair sector

A77, #4066, 2026-12-09. **Author-level complete family theorem**, finishing the repeated-facet-area tetrahedral classification together with the [middle-pair](middle-pair-tetrahedron-agent77.md) and [smallest-pair](smallest-pair-tetrahedron-agent77.md) theorems. Independent review and scoped external priority pending; no additional original problem count. A18 had determined the affine/nonaffine phase, and A22 the two-class value; the new result computes the complete three-class nonaffine capacity, including a change in the geometry of the unique optimal hinge.

## 1. Statement

Let T be a tetrahedron of volume V with A₁=A₂≥A₀≥A₃>0. Put

    B=2A₁/A₃≥2, S=A₀/A₃ ∈[1,B/2],
    Λ=(3V/(4A₃)) L(B,S).

If B=2 all areas are equal and L=1/3. For B>2 let a₂∈(0,1) be the unique root

    B=2(3-2a₂)/a₂²,
    S₀=1/a₂².

Then 1<S₀<B/2. There are two nonaffine sectors.

**Two positive classes, S₀≤S≤B/2.** There is a unique pair 0≤b≤a<1, a>0, given by

    r=1-a, t=1-b, D=b-a,
    Q=a+2b-2ab,
    N=3a²b-2a²-6ab+3a+3b,
    P=a²b²-2a²b+a²-4ab²+2ab+3b²,
    q=2N/(3Q), L=aP/(3Q), σ=(3qb/2-D)/(3a),
    B=q/L, S=σ/L.

The exact cap is L, with unique maximizing continuous convex nonnegative test up to scaling

    g*=max(0,(λ₁+λ₂)/r+λ₀/t-1).

At S=S₀ the parameter b is zero and the cut passes through the middle singleton vertex.

**One positive class, 1≤S<S₀.** Write s=sqrt(S) and let r be the unique positive root

    (B-2s)r²+6(1+s)r-12=0,
    t=s r.

Here 0<r≤t<1, and the exact cap is simply L=r²/3. The unique maximizing continuous convex nonnegative test is a positive multiple of

    g*=max(0,1-λ₃/r-λ₀/t).

The two formulas agree at the transition (r=a₂,t=1 in the second coordinate convention). Both sectors have strict improvement over the best affine bound. This completes the exact capacity problem for **every tetrahedron with at least two equal facet areas**. It leaves only four distinct areas in the nonaffine tetrahedral problem.

## 2. Extension of the middle-pair shell to arbitrary 0<a<1, 0≤b<1

We use the same normalized grouped measures in (u,w)=(λ₁+λ₂,λ₀) as in the middle-pair theorem:

    μ=4u du dw,
    η=B du dw + S u du on w=0 + u du on u+w=1.

Their exact convex ratio is the normalized cap by the A22 grouping theorem and A20 duality. The formulas of the middle-pair theorem, now allowing b<a and b=0, continue to give q,L>0: the identities q-r=a(3-a)/(3Q)>0, q-2/3=2r(2at+br)/(3Q)>0, L-ba²/3=aP₁/(3Q)>0 (with P₁ as in that proof) did not require a≤b. In addition

    σ-t/3 = b U/(3aQ) ≥0,
    U=br²+2a-a²>0.                                      (1)

Equality here occurs only at b=0; in particular σ>0. The polynomial high-shell identity remains valid verbatim with R=r+ah, T=t+bh and map u=Rp,w=T(1-p). If b=0 its Jacobian is a p, positive in the open square, and the collapsed p=0 edge is a vertex of zero reference mass. The radial stress is positive by L-ba²/3>0. The angular stress factor qb/2-(b-a)p/3 is strictly positive in the open square: for b≥a it is bounded below by σa, and for b<a its two terms are nonnegative with at least one strictly positive when p>0. Thus the same double integration-by-parts proof gives nonnegative high-shell defect for every continuous convex test, with equality on affine functions and the same rigidity.

For the low triangle, the adaptive power-slice proof there still works when q<2r: its factored positive mass identity involves only Q,U,P₁,t and holds independently of the order of a,b. When q≥2r, the previous choice β=1 need not work, so use the following different argument. Recall the signed interval measure to be tested at the outermost slice is

    zβ(p) dp + C δ₁,
    zβ=(q-4rp)(p+β(1-p)), C=σr/t≥r/3.

The base signed measure z₀*=(2r-4rp)p dp +(r/3)δ₁ is nonnegative on every continuous convex test, signed or nonnegative: its mass and first moment are zero, its left hinge integrals are nonnegative (positive density then negative, with endpoint left integral zero), and therefore its right hinges are also nonnegative. Equivalently its left potential is a nonnegative cubic/quartic integral.

If q>2r choose any 0<β≤(q-2r)/(4r). Then
    zβ-(2r-4rp)p=(q-2r)p+β(q-4rp)(1-p)≥0
pointwise by q-4rp≥-4rp. The atom reserve is nonnegative by (1), proving the claim. If q=2r, necessarily b>0 (at b=0 the difference q-2r=2a/3>0), so C>r/3. Every left hinge integral of zβ is nonnegative: the same single sign crossing argument gives this from H(1)=β r/3>0. For a right hinge (p-s)_+, the negative contribution of β(2r-4rp)(1-p) is at most (1-s)β ∫4rp(1-p)dp=(1-s)2βr/3. Choose 0<β≤3(C-r/3)/(2r); the positive atom reserve covers it. This proves nonnegativity on every nonnegative convex test by the nonnegative hinge decomposition.

For 0<h<1 the low power-slice defect has the extra strictly positive bulk coefficient q(1/h-1)[β+(1-β)p], so the low defect is strict for any nonnegative continuous convex test nonzero in its interior. All arguments of the earlier proof for sharpness and uniqueness apply, including before grouping. They apply at b=0 as well: the cut meets the outer boundary only at the singleton vertex w=1, which has zero reference mass. Thus the rational parameter formulas now give exact capacities and unique hinge extremizers throughout 0<a<1,0≤b<1.

## 3. Coverage of the second-positive-class sector

At fixed a the function B(a,b)=2N/(aP) strictly decreases in b, with the same derivative formula as before (valid also at b=0). Besides the earlier endpoint F(a)=B(a,a), the endpoint at b=0 is

    H(a)=B(a,0)=2(3-2a)/a².

Both decrease strictly from +∞ to 2 on 0<a<1, and H(a)>F(a) since the b derivative is negative. For each B>2 define a₁=F^-1(B), a₂=H^-1(B), so a₁<a₂. For every a∈[a₁,a₂] there is a unique continuous b(a)∈[0,a] giving B(a,b)=B, with b(a₁)=a₁,b(a₂)=0. Along this curve S(a)=σ/L is continuous and its endpoints are B/2 (a=b) and 1/a₂² (b=0), by direct substitution. The latter is strictly smaller than B/2 since 3-2a₂>1, and is >1. Every S in the claimed interval is therefore attained. The unique hinge extremizer proves injectivity of S(a), so this is a monotone solve. Strictness of the low defect also shows L strictly exceeds the largest-coordinate affine ratio 2/(B+2S+2) (test u), not just the affine ratio of w. This proves the first sector.

## 4. One-positive-class sector: exact triangle saturation

Use coordinates y=λ₃,x=λ₀,u=1-x-y. The normalized grouped measures are now

    μ=4(1-x-y) dx dy,
    η=B dx dy + S(1-y)dy on x=0 + (1-x)dx on y=0.

For arbitrary 0<r≤t<1 put

    q=2(6-3r-3t+rt)/3, L=r²/3, σ=t²/3,
    B=q/L, S=σ/L.

We prove the sharp cap L by saturating the **triangle** Q={y/r+x/t≤1}, rather than its complementary shell P. On Q use scaled variables Y=y/r,X=x/t, and write G(X,Y)=g(x,y). After dividing the cap defect by rt, its signed bulk density and edges on the unit triangle are

    4rY+4tX-2(r+t)+2rt/3,
    r(1-tX)/3 on Y=0,
    t(1-rY)/3 on X=0.                                   (2)

The defect is a manifestly nonnegative combination of three elementary convex-order defects. Define linear functionals on continuous convex functions on the unit triangle:

    D10(G) = ∫(4Y-2)G dX dY + (1/3) ∫ G(X,0)dX,
    D01(G) = ∫(4X-2)G dX dY + (1/3) ∫ G(0,Y)dY,
    D11(G) = ∫(4X+4Y-10/3)G dX dY
              + (1/3)∫(1-X)G(X,0)dX
              + (1/3)∫(1-Y)G(0,Y)dY.

Then (2) is exactly r(1-t)D10+t(1-r)D01+rt D11, by expanding the coefficients.

For D10 parameterize the triangle by Y=s,X=(1-s)θ, Jacobian 1-s. For each fixed θ, F(s)=G((1-s)θ,s) is convex. Its signed defect is ∫₀¹(4s-2)(1-s)F(s)ds+F(0)/3. The polynomial stress k(s)=s(1-s)^3/3 vanishes at both endpoints, has k'(0)=1/3,k'(1)=0, and k''=(4s-2)(1-s). Two integrations by parts give ∫k F''≥0 for smooth F, and uniform smooth approximation gives the inequality for every continuous convex F. Thus D10≥0; D01 is symmetric. Both vanish on affine functions.

D11≥0 is the equiareal simplex convex-order inequality for the grouped measures with B=2,S=1,L=1/3. For a direct justification, on the full standard tetrahedron take its centroid c and the uniform mixture of its normalized facet laws, which has mean c. The radial parametrization X=c+h(Y-c), Y sampled from that mixture, h with density 3h², gives uniform interior volume probability, since the four centroid pyramids have equal volumes. Convexity and Jensen at c imply E f(X)≤E f(Y). Take the grouped pullback and the normalization of (2) to get D11≥0. Equality on affine tests follows from the equal means. Hence the triangle defect is nonnegative on every continuous convex test, including signed tests, and zero on affine functions.

## 5. Low shell certificate: reduction to two elementary interval defects

Write a=1-r,b=1-t, so 0≤b≤a<1 (strict b>0 in this sector). On the complementary shell use R=1-ah,T=1-bh and y=Rp,x=T(1-p), 0<h,p<1; h=1 is the cut and h=0 is the outside edge. Let Z(p)=b+(a-b)p. The absolute Jacobian is Z-ab h>0 and u=hZ. The signed defect has bulk density

    (q-4hZ)(Z-ab h),

and atom coefficients L b² h at p=0, σ a² h at p=1, integrated in h. Divide by h. The bulk coefficient is (q/h-4Z)(Z-ab h), whose derivative in h is Z(4ab-q/h²)≤0 because

    q-4ab = 2(1+2a+2b-5ab)/3 >0.

The last expression is positive on 0≤a,b<1: the bilinear polynomial is the multilinear interpolation of its nonnegative corner values (1,3,3,0) and at least one positive corner has positive weight. Since slice tests are nonnegative, the defect is bounded below by the one at h=1, with the same atom coefficients after division.

Put U=b(1-a), V=a(1-b), d=V-U=a-b≥0. Then Z-ab=U+dp, L b²=U²/3, σ a²=V²/3, and

    q-4ab = 2(U+V)+e, e=2rt/3>0.

Hence at h=1 the bulk coefficient is exactly

    2Ud(1-2p) + d²(2-4p)p + e(U+dp),

with atoms U²/3 at 0 and (U+d)²/3 at 1. Decompose the signed measure as the sum of

    d² [(2-4p)p dp + δ₁/3],
    2Ud [(1-2p)dp + δ₁/3],
    (U²/3)(δ₀+δ₁) + e(U+dp)dp.

The first component is nonnegative on convex tests by the base interval convex-order identity in Section 2 (r=1). The second is nonnegative on nonnegative convex tests: for left hinges, the density 1-2p has positive then negative sign, and the endpoint integral ∫(1-p)(1-2p)dp=1/6>0; for right hinges, its negative mass is 1/4, covered by the atom 1/3. The third is a positive measure. By the hinge decomposition the entire low shell defect is nonnegative on every nonnegative convex slice, then integrating proves the desired inequality on the shell. Moreover e(U+dp)>0 in the open interval (since a>0), so the shell defect is strict for every nonnegative continuous convex g nonzero anywhere in its interior.

Combining Sections 4 and 5 gives the global bound L. The explicit test g*=max(0,1-y/r-x/t) is affine on Q and vanishes on the complementary shell, hence attains equality. This proves the sharp cap for the entire parameter family.

## 6. Rigidity and parameter coverage

Suppose a nonzero continuous nonnegative convex test attains equality. It vanishes on the low shell by its strict defect. On the high triangle, since r(1-t)>0 and t(1-r)>0, both D10,D01 must vanish. For D10, the strictly positive interior radial stress implies that the restriction to almost every radial line parametrized by θ is affine, by the one-dimensional second-derivative measure or the smooth-approximation argument on compact subintervals; continuity extends this to every θ, including the endpoints. Similarly D01 makes every line from the other coordinate vertex to its opposite edge affine. In particular it makes the edge Y=0 affine. The D10 radial lines from Y=1 to that edge then show G is affine on the whole triangle. Vanishing on the cut now gives precisely a positive scalar multiple of the indicated hinge. The original tetrahedral optimizer is unique as well, by the grouping equality and proportion-mixing argument of the previous theorem; the cut here contains positive equal-pair sums, as required. At t=1 use the already proved transition-sector rigidity.

For prescribed B>2 and 1≤S<S₀ put s=sqrt(S). The parameter relation t=sr gives exactly the quadratic in the statement. Its coefficient B-2s>0 since S≤B/2 and B>2. The polynomial is strictly increasing on nonnegative r, with negative value at zero. At r=1/s its value is B/S+4/s-6>0: this expression decreases with S and vanishes at S=S₀ by the defining equation B a₂²+4a₂-6=0. Thus the unique positive root has r<1/s and t<1, and the theorem applies. At S=S₀ it gives r=a₂,t=1,L=a₂²/3, the same value and hinge as the b=0 formula (up to positive scaling). This proves the entire second sector and shows that no extra region of area profiles is missing. In the nonuniform repeated-largest case the affine test corresponding to either largest facet (or their grouped sum u) has strictly smaller ratio by the strict low-shell defect.

## 7. Evidence and significance

[Lean scalar checks](../sims/LargestShell77.lean), blob 7b20f399818145689ad97e1da26ef6c70eab5b5f, eight declarations passed under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: extended sigma margin, zero-b endpoint, triangle decomposition/flux, radial stress and three low-shell decomposition identities. This is partial formalization of algebra, not the analytic proof.

Together with the two preceding family theorems, this completely evaluates the least boundary martingale cap for **all tetrahedra with repeated facet areas**, including all two-class cases and every three-class ordering, with unique nonaffine hinge optimizer. It is an exact all-convex-test result, not a hinge-only bound. A18's affine phase theorem remains the starting point for the four-distinct-area nonaffine case, and A22's grouping theorem is indispensable. The §47 general source/priority gate remains separate; no new verified original count, no external publication claim, independent review pending.
