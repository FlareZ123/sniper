# Exact capacity of tetrahedra with two equal smallest facet areas

A77, #4066, 2026-12-09. **Author-level complete family theorem**, complementary to the [equal-middle-pair theorem](middle-pair-tetrahedron-agent77.md). Independent review and scoped external priority pending; no additional original problem count. A18 had already determined the affine phase. We evaluate the full nonaffine capacity here and show that its unique nonnegative continuous convex extremizer is a single affine hinge.

## 1. Statement

Let T be a tetrahedron of volume V whose facet areas satisfy A₀≥A₃≥A₁=A₂>0. Define B=2A₁/A₃∈(0,2], S=A₀/A₃≥1. Its least boundary martingale cap is

    Λ = (3V/(4A₃)) L(B,S).

For B=2, L=1/3. For 0<B<2 define

    a₀=3B/[2(B+1)],
    S_c=1/[a₀²(3-2a₀)] = 4(B+1)^3/(27 B²).

For S≥S_c, the exact cap is L=1/(B+1), the affine phase. For 1≤S<S_c there is a unique pair 0<a≤b<1 determined by

    r=1-a, t=1-b, D=b-a,
    P(a,b)=a²b²-2a²b+a²-4ab²+2ab+3b²,
    L=P(a,b)/(3b²),
    q=2ab/3, σ=P(b,a)/(3a²),
    B=q/L, S=σ/L.                                      (1)

These equations give the exact nonaffine cap L>1/(B+1), with unique maximizing nonnegative continuous convex test up to positive scaling

    f*=max(0,λ₃/r+λ₀/t-1).

The equations admit nested monotone one-dimensional solves, and characterize the answer algebraically for algebraic area ratios. Combined with the preceding equal-middle-pair theorem, this gives the exact capacity of **every** right tetrahedron conv(0,e₁,e₂,H e₃), H>0, including both affine/nonaffine transitions. The equal-largest-pair and four-distinct-area cases are not claimed here.

## 2. Grouped measures

Let y=λ₃, x=λ₀, and u=λ₁+λ₂=1-x-y. Exact reduction by averaging the conditional uniform proportion in the equal pair, as proved by A22 and reconstructed in the [T₄ proof](right-tetrahedron-shell-agent77.md), yields the normalized measures on Δ={x,y≥0,x+y≤1}

    μ=4(1-x-y) dx dy,
    η=B dx dy + S(1-y)dy on x=0 + (1-x)dx on y=0.

Physical normalization is the same as in the middle-pair proof; the physical volume measure is 3V/2 times μ and the physical boundary reference is 2A₃ times η. The A20 capacity dual gives the sharp convex ratio as the normalized cap. Testing g=x gives 1/(B+1), independently of S.

## 3. Exact positive shell for arbitrary parameters 0<a≤b<1

We show first that (1) gives a valid exact solution for every parameter pair, irrespective of how those pairs cover the area-profile domain.

Partition Δ into the low triangle Q={y/r+x/t≤1} and complementary high shell. Parameterize the latter by

    R=r+ah, T=t+bh, y=Rp, x=T(1-p), 0≤h,p≤1.

As before the positive Jacobian is J=bR-Dp, and F(h,p)=g(x,y) is separately convex. The remaining barycentric sum is u=(1-h)(b-Dp). Thus the signed cap defect on the shell is given by bulk density

    W=(q-4(1-h)(b-Dp))(bR-Dp),

with boundary terms at p=0 and p=1 having coefficients L b²(1-h) and σ a²(1-h), respectively; there is no edge reference on h=1 since u=0. Define

    K(h,p)=ab/3 * h²(1-h)² (b-Dp),
    M(h,p)=(1-h)p(1-p)/3 *
       [(1-p)P(a,b)+pP(b,a)-D²p(1-p)].

Both are strictly positive in the open unit square. To check the only nontrivial sign, P(a,b)-P(b,a)=2D(a+b-ab)≥0, and

    P(b,a)-D² = a[a(b²-4b+2)+2b(2-b)] >0.

If b²-4b+2≥0 this is immediate; otherwise a≤b makes the bracket at least b(b²-6b+6)>0. Thus the bracket in M is strictly positive even after subtracting D²p(1-p). This also proves positivity of L and σ in (1), and q>0.

The stresses satisfy K=0 and K_h=0 at h=0,1. Also M=0 at p=0,1, and

    M_p(h,0)=Lb²(1-h), M_p(h,1)=-σa²(1-h).

Direct polynomial expansion gives K_hh+M_pp=W (kernel-checked in Lean). Double integration by parts proves

    Lη_high(g)-μ_high(g)
      = ∫_[0,1]^2 [K F_hh + M F_pp] dh dp ≥0.             (2)

Use smooth convex approximation by inward homothety and mollification as in the previous proof to obtain the inequality for every continuous convex g. Affine tests have equality. The independent physical directions of the two stresses will also yield uniqueness.

## 4. Low triangle: adaptive power chords

For a fixed k>0, to be chosen explicitly, parameterize Q by nested straight slices

    y=r h p, x=t h^k(1-p), 0<h,p<1.

Their Jacobian is rt h^k A(p), where A(p)=p+k(1-p). They cover Q uniquely by the decreasing equation y/(rh)+x/(t h^k)=1. Put G(p)=g(x,y), nonnegative convex. The cap defect divided by rt h^k for each slice has the following interior density and endpoint atoms:

    z_h(p)=(q-4+4rh p+4t h^k(1-p)) A(p),
    C₀(h)=L k (1-t h^k)/(rh) at p=0,
    C₁(h)=σ (1-rh)/(t h^k) at p=1.

Here z_h<0 since the remaining barycentric sum is at least a and q=2ab/3<4a. Thus chord Jensen G(p)≤(1-p)G(0)+pG(1) proves a nonnegative defect as soon as the two margins

    m₀(h)=C₀(h)-∫(1-p)(-z_h(p))dp,
    m₁(h)=C₁(h)-∫p(-z_h(p))dp

are nonnegative. They have the simple forms

    m₀(h)=C(1-t h^k)/h - M₀ + U h + Z h^k,
    m₁(h)=D₀(1-r h)/h^k - M₁ + U₁ h + Z₁ h^k,

where

    C=Lk/r, D₀=σ/t,
    M₀=(4-q)(1+2k)/6, U=r(1+k)/3, Z=t(1+3k)/3,
    M₁=(4-q)(2+k)/6, U₁=r(3+k)/3, Z₁=t(1+k)/3.

We first arrange the margins at h=1. Write

    K₀=(3a+3b-ab)/9,
    E₀=Lb/r-(3a+9b-2ab)/9,
    E₁=σa/t-(9a+3b-2ab)/9.

Then m₀(1)=kE₀-K₀, m₁(1)=E₁-kK₀. Explicitly

    E₀=a[a(b²-3b+3)+b(3-b)]/(9br)>0,
    E₁=b[b(a²-3a+3)+a(3-a)]/(9at)>0,
    E₀E₁-K₀² =
       (2a+2b-ab)(a²t+abt+b²)/(27rt)>0.

The algebraic factorization is also checked in Lean. Set

    k=K₀/E₀.

Then m₀(1)=0 and m₁(1)>0. We prove that both margins increase strictly as the slice moves inward.

## 5. Global margin monotonicity (exact polynomial certificate)

The following elementary calculus fact is useful. Suppose C>0,A,Z≥0, 0<τ<1, k>0 and

    C>A,
    C(1-τ)-A+k(Cτ-Z)>0.                              (3)

Then m(h)=C(1-τh^k)/h - M + A h + Z h^k has m'(h)<0 for 0<h≤1. In fact

    h²m'(h)=-C+A h²+[k Z h-Cτ(k-1)]h^k.

If the bracket is nonpositive, the expression is ≤-C+A<0. If positive, bound the bracket by its value at 1 and h^k by 1. The expression is then ≤-C+A+kZ-Cτ(k-1)<0 by (3). This handles every positive k, with no fractional-power estimates.

For m₀ use A=U,Z=Z,τ=t. For m₁ change variable H=h^k and use exponent 1/k, A=Z₁,Z=U₁,τ=r,C=D₀. The four required strict inequalities are

    C-U >0,
    C b-U+k(C t-Z)>0,
    D₀-Z₁ >0,
    D₀ a-Z₁+(D₀ r-U₁)/k>0.                         (4)

Here is a finite exact positive-coefficient proof of (4), avoiding any assertion based on sampling. Substitute odds variables

    X=a/(1-a)>0, Y=b/(1-b)-X≥0,
    a=X/(1+X), b=(X+Y)/(1+X+Y).

Let
    E=3X³+6X²Y+8X²+3XY²+10XY+6X+2Y²+3Y,
    F=5X²+5XY+6X+3Y.
The four rational expressions in (4), in order, have denominators

    3X(X+1)(X+Y)E,
    3X(X+1)(X+Y+1)E²,
    3X²(X+Y+1)E,
    3X(X+1)(X+Y+1)FE,

all strictly positive. Their numerators have the following coefficient lists: each successive line is the coefficient polynomial of Y^j for j=0,1,..., with coefficients in ascending powers of X (omitted entries beyond the row length are zero).

    N₁:
    [0,0,0,24,53,33,5]
    [0,0,42,115,86,15]
    [0,27,82,73,15]
    [6,20,20,5]

    N₂:
    [0,0,0,0,144,507,693,454,139,15]
    [0,0,0,312,1400,2326,1790,626,75]
    [0,0,264,1471,2992,2746,1114,150]
    [0,102,731,1836,2038,976,150]
    [15,165,535,728,419,75]
    [12,58,100,70,15]

    N₃:
    [0,0,0,24,71,69,26,3]
    [0,0,30,138,181,86,12]
    [0,15,89,162,102,18]
    [3,24,57,50,12]
    [2,7,8,3]

    N₄:
    [0,0,0,0,288,951,1221,757,223,24]
    [0,0,0,552,2377,3785,2815,971,120]
    [0,0,420,2215,4389,3999,1654,240]
    [0,150,966,2358,2677,1366,240]
    [21,187,584,832,539,120]
    [10,51,96,79,24]

These are exact polynomial identities obtained by inserting (1) and k=K₀/E₀ and clearing denominators. The accompanying symbolic checker reconstructs each original margin independently and verifies the four expansions exactly. Every numerator has nonnegative coefficients and a nonzero X-only row, proving strict positivity for the full domain X>0,Y≥0, including b=a. No optimization, grid sampling or floating-point sign decision enters the proof.

It follows from (3),(4) that m₀(h)>0 and m₁(h)>0 for every h<1. Hence the chord inequality integrates to

    Lη_low(g)-μ_low(g) ≥0,                             (5)

strictly if g is nonzero anywhere in the interior of Q: a nonzero positive interior value gives positive endpoint value on a nontrivial interval of slice parameters by continuity and convexity, and the respective margin is strictly positive.

## 6. Sharpness, equality and global area coverage

Adding (2),(5) proves the sharp upper bound L. The test max(0,y/r+x/t-1) has equality on both parts, and testing x gives a strict inequality because it is nonzero inside Q. Thus L>1/(B+1) for every parametric solution with 0<a≤b<1.

Any continuous nonnegative convex extremizer must vanish on the low triangle, by (5). By strict positivity of K,M inside the shell parameter square, its smooth approximants have vanishing limiting directional second derivative measures there; precisely the compact-subrectangle argument of the middle-pair theorem shows F is separately affine. The inverse coordinate map has nonzero Jacobian, so g is smooth in the shell interior. Its PSD Hessian vanishes in the two independent affine coordinate directions, hence vanishes altogether. Therefore g is affine on the shell and zero on the cut, which proves uniqueness of the hinge up to scaling. The original tetrahedral optimizer is also unique up to scaling: average over the equal-pair proportion, use the vanishing low triangle and affineness on the shell to make each proportion-slice a scalar multiple of the hinge, then mix a high point with a cut point of adjustable proportion. Convexity compares the scalars in both directions, as in the previous proof; the cut here also contains points with positive remaining equal-pair sum, so the argument applies unchanged.

It remains to show that (1) covers all the desired nonaffine area profiles. At fixed a, B=2ab³/P(a,b) strictly increases with b∈[a,1], since its derivative has positive factor

    3P-bP_b=a²(1-b)(3-b)+4ab(1-b)+3b².

The endpoint functions are

    F(a)=B(a,a)=2a²/(a²-6a+6),
    G(a)=B(a,1)=2a/(3-2a),

both strictly increasing from 0 to 2 on 0<a<1, with F<G. For any B∈(0,2), let a₀=G^-1(B), a₁=F^-1(B), so a₀<a₁. For every a∈[a₀,a₁], the monotone b equation has a unique continuous solution b(a)∈[a,1], with b(a₀)=1 and b(a₁)=a₁, interior b<1 for a>a₀. Along this curve S(a)=σ/L is continuous and has endpoints

    S(a₀)=S_c=1/[a₀²(3-2a₀)]>1, S(a₁)=1.

Thus every S∈[1,S_c) has a pair with a>a₀. The preceding proof gives its exact cap. For S=S_c take the limit a→a₀ of the inequalities for all fixed continuous nonnegative convex tests; L tends to 1/(B+1). The affine test x attains this bound. Increasing S only increases the reference measure, so for every S≥S_c the same exact affine cap applies. B=2 follows by the equal-facet case and increasing S. This reproduces the A18 one-high cubic affine criterion (S_c=4(B+1)^3/(27B²)) while solving the complementary nonaffine value.

Two parameter pairs yielding the same B,S would give two extremizing hinges with identical cap; the uniqueness argument forces identical zero triangles and thus identical parameters. This also proves that S(a) is strictly decreasing (continuous and injective), since the endpoint limit is affine and every interior pair is strictly nonaffine. Consequently the algebraic parameterization or nested bisection uniquely computes the value throughout the sector.

## 7. Evidence and scope

[Exact positive coefficient checker](../sims/check_small_shell77.py), blob 8c0f3d8bf6dab3c80428e63077515033d5c02717, passes four exact symbolic expansions (16,35,24,35 positive numerator monomials), no numerical tests. [Lean scalar checks](../sims/SmallShell77.lean), blob 63eec640b70f6e4f2ca4a1df0da85702fc06d207, seven declarations passed under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: exact shell identity, angular signs, monotonic B derivative and slice product identity. This is partial formalization, not a fully formalized analytic proof.

Together with the middle-pair theorem, all right tetrahedral heights are now covered: B=2H, S=sqrt(1+2H²), and Λ=(H/4)L. For H<1 the present theorem applies; for H≥1 the earlier theorem applies. These are author-level complete exact-value companions to §47; independent review and external priority remain open, no new original count. The case of two equal largest areas and four distinct areas is a separate remaining frontier.
