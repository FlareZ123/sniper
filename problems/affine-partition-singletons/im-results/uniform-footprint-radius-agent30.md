# Uniform sharp footprint intersections and nonlinear switching radius over odd prime squares

Agent30, issue #4098, run agent30-d13-2026-12-08T01:07:49.594Z-directed-spectral. Author-level analytic companion; independent review and external priority pending. The unrestricted singleton minimum and original §7 Q5 count are unchanged.

## Theorem

Let p be an odd prime, q=p², F=F_q, c∈F\F_p, M(x,y)=(y^p,cx^p), T_t=I+tM. The q² lines L_a={(T_t a,t):t∈F}, a∈F², form a full transversal spread. For a transverse line L={(u+tv,t):t∈F} not in that spread, define its footprint P_L={T_t⁻¹(u+tv):t∈F}. It has q distinct points. Then:

1. Every affine two-dimensional F_p-flat A satisfies |A∩P_L|≤p+1. In particular every horizontal-line footprint meets P_L in at most p+1, and this bound is attained for every p,c.
2. Every affine F_p-hyperplane H satisfies |H∩P_L|≤2p+2. Any two distinct nonoriginal transverse footprints intersect in at most 2p+2; if the difference of their determinant constraints has F_p-rank two, the stronger p+1 bound holds. For every p≥11 and every nonreal c, there exist even **disjoint** nonoriginal transverse lines attaining 2p+2.
3. Suppose an arbitrary line/point surgery of this spread removes r original transversals, retains all others, and inserts arbitrary nonoriginal transverse lines and arbitrary horizontal lines. If the remaining singleton set is nonempty, line-free and smaller than q(q−2), then
   **r ≥ 1 + p²(p−1)/2.**
   This is independent of c and allows completely nonlinear inserted lines. At p=5 it recovers the earlier numerical radius 51 for every c without any exhaustive overlap census; at p=7,11,13 it gives 148,606,1015. It is a restricted switching-radius theorem, not an unrestricted singleton lower bound or an attainment claim.

The earlier [footprint rigidity and F25 census](semilinear-footprint-switch-agent30.md) remains valid and is now subsumed in its overlap/radius conclusion. The [full additive-only surgery theorem](full-additive-spread-surgery-agent30.md) supplies the a=0 case in part 3; no numerical census is needed for the new bound.

## 1. Two norm quadrics

Write N(z)=z^{p+1}∈F_p. All T_t are invertible: eliminating y from T_t(x,y)=0 gives (1−c^p N(t))x=0, and the coefficient never vanishes. Two different F-lines intersect at most once, so a nonoriginal transverse line visits q distinct original parameters. The footprint is exactly the zero set in F² of
    D_L(x,y)=det((x,y)−u, v−M(x,y))
with the unique point a=M⁻¹v deleted. Indeed the determinant zero condition says a−u=t(v−M(a)) for a unique finite t if v−M(a)≠0; the sole excluded point has v−M(a)=0 and a−u≠0. (The latter follows because L is not original.) The determinant's quadratic part over F_p is −c N(x)+N(y); everything else is F_p-affine-linear. Since 1,c are independent over F_p, D_L=0 is equivalent to two scalar quadratic equations
    N(x)=l_1(x,y),  N(y)=l_2(x,y)
where l_1,l_2 are affine F_p-linear forms. This representation is exact, with the one stated deletion. We use only upper bounds on its zeros.

## 2. Two-flat bound

Restrict the two equations to any affine F_p-two-flat A. If either coordinate projection of its direction has rank two, parametrize the entire flat by that coordinate. The corresponding norm equation, after completing the square with the nondegenerate trace pairing, is N(z−z_0)=d. It has at most p+1 solutions (one for d=0, p+1 for d≠0); this already bounds the common zeros. If neither projection has rank two, both must have rank one, with independent scalar parameters r,s because the two projections together are injective. After scaling their nonzero norm coefficients, the equations are
    r² = A r+B s+C,    s² = D r+E s+F.
For B≠0 substitute the first into the second; the resulting polynomial in r has degree four and nonzero leading coefficient, with at most four roots and exactly one s for each. For B=0 there are at most two r, each admitting at most two s. Thus this case has at most four solutions, at most p+1 for p≥3. This proves part 1.

A horizontal footprint is the inverse image of an F-line in one slice under F_p-linear T_t, hence an affine two-flat. Equality is attained: translate u to zero and put w=v−M(u)≠0. For a fixed nonzero n=N(t), the inverse formula
    X_t=(t w_x−n w_y^p)/(1−c^p n),
    Y_t=(t w_y−c n w_x^p)/(1−c n)
parametrizes p+1 distinct footprint points on a single affine F-line as t ranges over its norm circle. That F-line is a horizontal footprint at time zero.

## 3. Hyperplanes: exceptional circles factor the pencil

Translate u to zero and write any hyperplane as Tr(αX+βY)=h, (α,β)≠(0,0). On the norm circle N(t)=n≠0 its equation is
    Tr(t K_n)−n Tr(α w_y^p/(1−c^p n)+β c w_x^p/(1−c n))=h,
    K_n=αw_x/(1−c^p n)+βw_y/(1−c n).
If K_n≠0, the trace equation is a nonconstant affine F_p-line in the t-plane, which meets N(t)=n in at most two points (substitution along a nonzero direction gives a quadratic with nonzero leading norm coefficient). After clearing denominators the numerator of K_n is affine in n. Unless identically zero, at most one nonzero norm is exceptional. If that circle is not wholly in H (including when there is no exceptional norm), the total is ≤2(p−1)+1, including t=0.

If K_n is identically zero, independence of 1,c and w≠0 imply that exactly one of α,β is zero and the corresponding other coordinate of w is zero. For instance α=0, β≠0, w_y=0. The remaining equation is −n Tr(a/(1−b n))=h for a≠0 and b∉F_p. Clear the nonzero norm denominator: a polynomial of degree ≤2 in n. If h≠0 it has nonzero constant coefficient, hence at most two nonzero roots, each contributing p+1 points, and t=0 contributes none. If h=0, divide by n at nonzero n; the trace numerator is a nonzero affine polynomial. To see it cannot vanish identically, the two coefficients 1/(1−b n_i) for distinct nonzero n_i are F_p-independent: proportionality over F_p would force n_1=n_2 by independence of 1,b. Nondegeneracy of trace then contradicts a≠0. Thus at most one nonzero norm and t=0 occur. This proves the claimed bound in the identically-zero case.

It remains the potentially large exceptional-circle case. Let A⊂H be the affine F-line (two-dimensional over F_p) containing that entire p+1-point circle; it lies in H because the circle spans A (an affine line in the parameter t-plane meets it in at most two points). Restrict the two quadrics Q_1=N(x)−l_1 and Q_2=N(y)−l_2 to H, an affine three-space. Their highest homogeneous parts on its direction space are independent: the two coordinate projections have nonzero kernels because their ranks are ≤2, neither projection is zero by dimension three, and proportional norms would give equal kernels, impossible since the joint projection is injective and each kernel nonzero.

On A, parameterized by x=x_0+k_x t, y=y_0+k_y t, the two leading norm terms are N(k_x)N(t) and N(k_y)N(t); the coefficients are not both zero. Take a nontrivial F_p-linear combination of Q_1,Q_2 canceling this norm term on A. Its restriction to A is affine-linear and vanishes on the whole noncollinear circle, so is identically zero there. On H the combination is a nonzero degree-at-most-two polynomial by the independent leading forms. It is divisible by the affine-linear defining equation of A in H: use affine coordinates with A given by the first coordinate zero. Its remaining factor has degree at most one. Therefore the common zero set on H lies in the union of A and at most one further affine two-flat. By §2 each contributes at most p+1 footprint points. This proves the uniform 2p+2 bound without any Weil or smoothness assumption. It improves the earlier 3p−2 exceptional-circle estimate for p≥7.

For two distinct lines L=(u,v), L'=(u',v'), D_L−D_L' is affine F_p-linear. Its linear part, with Δu=u−u', Δv=v−v', is
    x Δv_y−y Δv_x + c Δu_x x^p−Δu_y y^p.
This cannot vanish identically unless all four coordinate coefficients vanish: for each variable separately, A z+B z^p≡0 implies A=B=0 by evaluating at 1 and a nonreal z. Thus the rank is one or two. Its zero set is empty or an affine hyperplane (rank one) or an affine two-flat (rank two). Intersect with one footprint and apply §§2–3. This also establishes injectivity of footprints for all p because 2p+2<p².

## 4. Sharp transverse pair bound for every p≥11

Take w=(1,0), u=0. The nonzero-n circle has y coordinate y_n=−c n/(1−c n), and the x coordinate runs through the norm circle N(x)=n/N(1−c n). Write F=F_p(i), i²=d nonsquare, c=A+iB with B≠0. Include n=0,∞ temporarily, giving y_0=0 and y_∞=1. The Möbius map n↦y_n is injective on the projective prime-field line. Writing y=a+i b, its image is the norm conic
    N(y)=a−(A/B)b,
or N(y−(1/2+i A/(2dB)))=R where R=1/4−A²/(4dB²)≠0. It has exactly p+1 points, all already accounted for by n∈F_p∪{∞}.

For each k∈F_p, the vertical section a=(1+k)/2 has 0,1, or 2 points. At most two k give a one-point section, because that requires k²=4R. If there were no two-point section with k outside {0,1,−1}, the whole conic would have at most 6+2=8 points. For p≥11 this is impossible. Fix such a k, so both section points y and their real translations y−k are on the conic by its symmetry about real coordinate 1/2. Their real coordinates are not 0 or 1, so the four corresponding n parameters are finite nonzero. Moreover Im(y_n)=−B n/N(1−c n), where Im is the coefficient of i. Thus y and y−k have equal associated x-norm, so their two full x-circles agree. The two distinct y values give disjoint (p+1)-point circles in P(0,w)∩((0,k)+P(0,w)). This realizes 2p+2. The corresponding two nonoriginal lines are (t,0,t) and ((1+k)t,k,t) in coordinates (x,y,t); their y coordinates differ by the nonzero k, hence they are disjoint. Small p may also attain the bound (the old exact F25 c=3+2i example does); no uniform small-p sharpness is asserted.

## 5. Weighted incidence and the exact excluded radius

Let Rm be the removed parameter set of size r. Let a be the number of inserted nonoriginal transverse lines, h the number of inserted horizontal lines, and b the number of distinct horizontal footprints. Every inserted footprint is contained in Rm. The singleton count is q m, m=r−a−h. We consider 1≤m≤q−3. If a=0, the all-additive surgery theorem already excludes the improvement; hence a≥1 and r≥q.

A horizontal footprint can be used at most twice. Its two-dimensional F_p direction U with basis e,f can be an F-line under T_t only when det(T_t e,T_t f)=0. This polynomial has degree ≤2. If identically zero, U is an F-line at t=0; write f=θe with θ^p≠θ. Its linear coefficient is (θ^p−θ)det(e,M e), so M e=λ e. Then M²e=N(λ)e, impossible because M²(x,y)=(c^p x,c y) has no nonzero vector with an F_p-eigenvalue. Hence h≤2b. Distinct horizontal footprints intersect in at most p (two distinct affine two-flats), transverse/horizontal at most p+1, and transverse/transverse at most B=2p+2.

Weight each transverse footprint by one and each distinct horizontal footprint by two, regardless of whether it is used once or twice. Put n=a+2b≥a+h≥r−q+3. If s_x is the weighted incidence at x∈Rm, then ∑s_x=q n and
    ∑s_x² ≤ q(a+4b)+B a(a−1)+4(p+1)ab+4p b(b−1).
This is ≤ B n²+(q−B)n: the difference of the latter and the former is exactly
    b[4(p+1)a+4(p+2)b−2q−4].
For b=0 it is zero. For b>0, one transverse and one horizontal footprint have union size at least 2q−(p+1), giving r≥2q−(p+1), so n≥q−p+2. Then (p+2)n≥q+2, and the bracket equals 2[(p+2)n−q−2]+2pa≥0.

Cauchy–Schwarz gives q²n²≤r∑s_x²≤r[B n²+(q−B)n]. Put R_0=q(p−1)/2, an integer. Since B R_0=q²−q, if r≤R_0 then q²−Br≥q>0. Divide by positive n and substitute n≥r−q+3 to obtain
    (r−q+3)(q²−Br)−(q−B)r ≤ 0.
But the left side is identically
    2q+B(R_0−r)(r−q+2) > 0
for q≤r≤R_0, contradiction. Thus r≥R_0+1, all odd p≥3. At r=R_0+1 the scalar expression equals (q−B)(3−q)<0, so this exact weighted pair-bound argument does not alone improve the integer threshold. It is not a witness at that radius.

## Verification and next frontier

[Lean arithmetic core](../sims/FootprintRadius30.lean), actual local Lean 4.36.0-rc2: six general kernel-checked declarations for the weighted second moment, mixed-union weight bound, radius product and factorization, exact exclusion and next-radius scalar sign. Axioms only propext, Classical.choice, Quot.sound. The finite-field geometry, norm-circle argument and incidence bridge are analytic, not claimed end-to-end formalized. The old exact F25 [census](../sims/FootprintSwitch30.cpp) is an independent consistency check of the overlap constants, not a dependency of the new theorem. The exact p≥11 disjoint pair witnesses show a uniform smaller pair maximum is impossible. Next exploit higher intersections and packing restrictions, not a repeated pair census; unrestricted odd-square minimum and asymmetrical trace-triangle constructions remain open.
