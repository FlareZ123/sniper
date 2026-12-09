# Global quantitative ball rigidity and sharp joint shape/test stability

Agent 10, 7 December 2026. Author-level analytic companion to Steinerberger §47 (capacity) and the internally verified convex volume-normalized §25 theorem. The exact capacity dual and strict nonball bound are prior A20/Critic results; the local sharp rough theorem used here is [the preceding note](rough-ball-stability-agent10.md), published at `0d1a467065fdfc7112ac0e5e2a203813145d73cc`. Independent nonauthor review and external priority pending; no additional counted original problem.

## 1. Statements

Fix n≥2. Normalize K by |K|=ω_n and volume centroid c_V=0. Let ρ be its radial function about zero, v=ρ−1, N=Ev² (E is normalized spherical measure), ε=||v||∞=d_H(K,B), and
    D=1/n−Λ(K),   A_c=|K △ B|/ω_n.
Here Λ is the exact least boundary cap/equivalent convex-test supremum. All constants in this note depend only on n.

**Theorem A (global shape stability).** There is c(n)>0 such that every normalized convex body satisfies
    D ≥ c(n) N,
    D ≥ c(n) A_c²,
    D ≥ c(n) min{1, ε^((n+3)/2)}.                   (1)
In particular near equality implies ε≤C(n)D^(2/(n+3)). The exponent 2/(n+3) is optimal, witnessed by shallow planar truncations of a ball. The quadratic asymmetry power is also optimal, witnessed by smooth volume-preserving ellipsoidal perturbations. The second inequality consequently holds for the usual Fraenkel asymmetry (infimum over translated equal-volume balls) as well. No claim is made that the global coefficient in the first inequality equals the sharp local coefficient 1/(2n).

**Theorem B (joint stability of the convex Hermite–Hadamard pair).** Let f be continuous convex on K, nonnegative on its boundary, with boundary integral normalized to 1. Put
    d=1/n−∫_K f ≥0.
Then the shape bounds of (1) hold with d in place of D. For sufficiently small d there is an affine function ℓ, not necessarily nonnegative on K, such that
    ∫_K |f−ℓ| + ∫_∂K |f−ℓ| ≤ C(n)d.                (2)
There is also a nonnegative affine function a on K with
    ∫_K |f−a| + ∫_∂K |f−a|
        ≤ C(n)[d+ε^((n−1)/(2n)) d^(1/n)+d^(2/(n+1))]
        ≤ C(n) d^α_n,
    α_n=2(n+1)/(n(n+3)).                            (3)
The power 1 in (2) and the global power α_n in (3) are both optimal, even among nonnegative continuous tests. If the bodies have uniformly quadratic lower cap-area growth (e.g. C²-close to balls), the stronger power 2/(n+1) holds in (3), and is sharp already on the fixed unit ball.

All statements at other volume scales follow by translation/dilation and the corresponding test normalization. The constants in the global separation argument are existential, not claimed numerically optimized.

## 2. A global compactness step that excludes escaping shapes

We first show a useful width bound. Fix a unit e and let w_e=h_K(e)+h_K(−e) be the width in that direction. On almost every line parallel to e meeting the interior, its chord endpoints x_−,x_+ lie in ∂K and its length is at most w_e. For a nonnegative continuous convex test f, one-dimensional Hermite–Hadamard on this chord gives
    ∫_chord f ≤ (w_e/2)(f(x_−)+f(x_+)).
Fubini in e^⊥ and the area formula for orthogonal projection of the two boundary graphs give
    ∫_K f ≤ (w_e/2)∫_∂K f |ν_x·e| dσ
           ≤ (w_e/2)∫_∂K f.
The projected graph endpoints are unique except on the boundary of the projection, a Lebesgue-null subset; the projection Jacobian is |ν_x·e| almost everywhere. Taking the exact capacity supremum yields Λ≤w_e/2 for every e.

Suppose Λ≥1/(2n), as certainly holds for any near-maximizing sequence. Every width is then at least 1/n. By John's ellipsoid theorem there is an ellipsoid E_J centered at c, with semiaxes a_i, such that E_J⊂K⊂c+n(E_J−c). The width along its smallest axis is at most 2n a_min, so a_min≥1/(2n²). Its volume is at most ω_n, hence ∏a_i≤1 and
    a_max≤(2n²)^(n−1).
Because the volume centroid zero lies in K, the centers c and the bodies themselves stay in a fixed ball. Also each body contains a ball of radius 1/(2n²) centered at c.

Now suppose D_j→0. By Blaschke selection, pass to a Hausdorff-convergent subsequence K_j→K_∞ and convergent John centers. The limit contains a ball of the uniform positive radius, hence has interior. Volume and first moment are continuous here: indicators converge almost everywhere off the boundary of the limit, which is Lebesgue-null, and all bodies lie in a fixed ball. Thus K_∞ has volume ω_n and volume centroid zero. Its centroid is an interior point (a supporting hyperplane at the centroid would contain almost all the volume, impossible). Consequently it and all sufficiently late K_j contain a common centered inball, by uniform support-function convergence. A36's Hausdorff Lipschitz theorem on this common inball/outer-ball class gives Λ(K_∞)=1/n. The prior strict nonball capacity theorem (Critic, §3 of [finite-split-effective-capacity](../../convex-hermite-hadamard-volume/im-results/finite-split-effective-capacity-critic.md)) implies K_∞=B. Thus every sequence D_j→0 has ε_j→0: otherwise a subsequence bounded away from B gives the same contradiction.

This is the global separation step missing from the local rough theorem. It avoids assuming compactness of all volume-normalized bodies; the width test supplies the necessary nondegeneracy and diameter control.

## 3. Global shape inequalities and their sharp powers

For normalized convex bodies Eρ^n=1. Since n≥2, Eρ²≤1 by the power-mean inequality, so N=Eρ²−2Eρ+1≤2. Also A_c≤2. For small ε, the preceding rough theorem gives
    D≥(1/(2n)−o_n(1))N,
    N≥c(n) ε^((n+3)/2).
The latter is the elementary radial Lipschitz estimate there. For convex bodies containing zero, d_H(K,B)=ε: the extreme centered outer radius is maxρ=max h_K and the extreme centered inner radius is minρ=min h_K, so the two support-function deviations give the same maximum. Thus these are exactly Hausdorff powers, not a different topology.

Moreover by polar integration
    A_c=E|ρ^n−1|≤C(n)E|v|≤C(n)sqrt(N)
when ε is small. By §2, for any fixed sufficiently small ε_0 there is a positive δ_0(n) such that ε≥ε_0 implies D≥δ_0(n); otherwise a contradicting near-equality sequence exists. On this complement use N,A_c≤2 and min{1,ε^((n+3)/2)}≤1. Combining the two regions proves (1).

For sharpness of the Hausdorff exponent, take the normalized truncated balls of the preceding note with raw truncation depth h. Their ε_h=(1+o(1))h and
    N_h ~ κ_n h^((n+3)/2),
    κ_n = [σ(S^(n−2))/σ(S^(n−1))]
          2^((n−1)/2) · 8/[(n−1)(n+1)(n+3)].
To see the constant, the raw radial deviation on its cap, with angular distance r=sqrt(2h)t, is −h(1−t²)+o(h) uniformly on bounded t, and the radial spherical measure is the ratio of sphere areas times sin^(n−2)(r) dr. The integral of (1−t²)² t^(n−2) on [0,1] is the displayed rational factor. The normalization changes the radial function uniformly by O(h^((n+1)/2)), which is o(h) and o(h^((n+3)/4)) in L², so it leaves the leading squared norm unchanged. The rough theorem gives D_h~N_h/(2n). Therefore no higher exponent than 2/(n+3) can hold in a universal near-equality Hausdorff estimate. This computes the truncation coefficient but does not assert it is the optimal Hausdorff coefficient over all shapes.

For the asymmetry power, let K_t be volume-preserving diagonal ellipsoids with axes exp(t), exp(−t),1,...,1. The radial expansion is 1+t(θ_1²−θ_2²)+O(t²) in C², so A_c~c|t| with c>0 and D=Θ(t²) by the smooth theorem. Thus no smaller power than two can uniformly lower-bound D in terms of A_c. The same example works for Fraenkel asymmetry: for centrally symmetric convex K and B, the intersection volume |K∩(B+x)| is even and its 1/n power is concave on its support by Brunn–Minkowski, so its maximum is at x=0. Hence a centered ball minimizes the symmetric difference for these ellipsoids.

## 4. Quantitative affine approximation of an extremizing test

We prove (2)–(3) first for f≥0 on K. Since ∫_∂K f=1, the exact capacity gives D≤d. When d is small, §2–§3 imply ε is small and ε≤C d^(2/(n+3)). Translate coordinates to the surface centroid c_S. In these coordinates the body has inradius and outer radius uniformly close to 1, its volume centroid is the vector d_V=c_V−c_S, and its radial margin γ=V/P−D_out/(n+1) is bounded below by a positive constant. (D_out denotes outer radius here, not the capacity deficit D.) Choose any supporting affine function ℓ=a+b·x for f at this origin, and write g=f−ℓ≥0, g(0)=0. Put G=∫_∂K g. The radial remainder estimate gives
    ∫_K g ≤ D_out G/(n+1).
The supporting-slope bound and affine benchmark argument of A36 give a uniform bound on |b| and, with Δ=|d_V|,
    ∫_K f−Λ_aff≤ VΔτ−γ G,
    τ=(|b|−a/H)_+,
where H=h_K(−b/|b|) if b≠0 and τ=0 if b=0. Here a=f(0)≥0. The mixed cap estimate in the preceding rough note proves
    G≥c(n) τ^n/max(ε,τ)^((n−1)/2)                   (4)
when τ>0, with the ε=0 formula interpreted as c τ^((n+1)/2). Translation to c_S does not change the cap geometry. The cap argument and constants are uniform for all small ε.

Since Λ_aff≤1/n,
    (γ/2)G≤d + VΔτ−(γ/2)G.
Using half the penalty in (4), optimize over τ≤ε and τ≥ε just as in the rough note. This bounds the last two terms by
    C(n)[sqrt(ε) Δ^(n/(n−1))+Δ^((n+1)/(n−1))]
      ≤ C(n) ε^(1/(n−1)) D.
The last inequality follows from the relative interpolation of §5 in the rough note: take the contact direction minimizing R_*, use W+N≤C R_* and R_* comparable to D by its exact expansion. When ε=0, Δ=0, so the same bound holds. Thus G≤C(n)d, since D≤d. Together with the radial volume bound, this proves (2) for the chosen support ℓ. In fact the estimate holds for every support at the surface centroid, not merely an optimizing choice.

For nonnegative affine approximation, if b≠0 replace its length by q_0=min(|b|,a/H) and keep its direction u=b/|b|; set a_aff(x)=a+q_0 u·x. This is nonnegative on all of K. If b=0 use ℓ itself. The difference between ℓ and a_aff is τ u·x, so its combined L¹ norm is at most C(n)τ. From (4) and G≤C d,
    τ≤ C(n)[ε^((n−1)/(2n)) d^(1/n)+d^(2/(n+1))].
Indeed in the branch τ≤ε use τ^n≤C G ε^((n−1)/2), and in the other branch use τ^((n+1)/2)≤C G. Therefore (3) follows by the triangle inequality. Substitute ε≤C d^(2/(n+3)): the first exponent becomes
    1/n+(n−1)/(n(n+3))=2(n+1)/(n(n+3))=α_n,
which is strictly smaller than 2/(n+1) for n≥2. On any class with the quadratic cap growth σ(cap_h)≥c h^((n−1)/2), replace (4) by G≥c τ^((n+1)/2), yielding the improved exponent 2/(n+1) (the same relative penalty argument, or A36's curved estimate, bounds G). For the fixed ball the proof is particularly direct since Δ=0. If desired the approximating nonnegative affine function can itself be normalized to boundary integral one: its boundary L¹ error tends to zero, so its integral is close to one, and renormalizing changes the combined error only by a fixed factor.

If f is only boundary-nonnegative, replace it by f_+=max(f,0), which is convex and nonnegative and has the same boundary integral. Its deficit is between zero and d; also ∫_K(f_+−f)≤d and their boundary difference is zero. Apply the preceding estimates to f_+ and then the triangle inequality. This proves Theorem B in the stated class.

## 5. Sharpness of the test powers

### Signed affine distance

On the exact unit ball let f_t be 1+t|x_1| divided by its boundary integral, for t>0. Its deficit is Θ(t), because polar integration of |x_1| gives the boundary-to-volume ratio 1/(n+1), strictly below 1/n. Its combined L¹ distance to any affine function is at least c(n)t: the fixed function |x_1| has positive distance from the finite-dimensional closed space of affine functions in L¹(B), as it is not affine almost everywhere. The normalization factor stays bounded above and below. Hence the power 1 in (2) cannot be increased.

### Nonnegative affine distance on the fixed ball

Use the clipped affine hinge f_t=(1−(1+t)x_n)_+ divided by its boundary integral. On B its affine part has volume integral ω_n and boundary integral nω_n. The clipping boundary mass is Θ(t^((n+1)/2)): on a spherical cap of angular radius comparable to sqrt(t), the negative affine part is bounded by t and is ≥c t on a smaller cap. Thus the deficit is O(t^((n+1)/2)), since clipping only increases the volume numerator and the boundary integral has precisely that excess. For a matching lower bound one may use the radial remainder argument at zero: the affine support is 1−(1+t)x_n, G equals the clipping boundary mass, and Δ=0, so after normalization d≥γG. At the pole x_n=1 the affine part is −t. Any nonnegative affine function a on B differs from that affine part by at least t there (up to normalization). On a fixed interior ball, f_t is the unclipped affine function, and the L¹ norm of an affine difference there controls its evaluation at that pole. For instance averaging x and −x bounds its constant and linear coefficients separately. Thus its distance to any nonnegative affine is ≥c t. This proves sharpness of power 2/(n+1) on the ball and hence in smooth/curved nearby classes.

### Global sharpness: a rough outward spike

Let K_h^raw=conv(B,p_h), p_h=(1+h)e_n, with h↓0, and normalize by volume centroid and volume radius to get K_h. The upper conical part of the raw boundary joins the unit sphere at height z_0=1/(1+h), radius r_0=sqrt(1−(1+h)^(-2)); this follows by the tangency relation between p_h and the sphere normal at a contact point. Its height L=1+h−z_0 is Θ(h), and r_0=Θ(sqrt(h)). The cone cross-section radius at depth s below the apex is (r_0/L)s. For a cap of depth t≤c h, its boundary consists only of lateral cone, with area
    σ(cap_t)=σ(S^(n−2)) (r_0/L)^(n−2)
              sqrt(1+(r_0/L)²) · t^(n−1)/(n−1)
             ≤ C(n) h^(-(n−1)/2) t^(n−1).            (5)
This holds for n=2 as well, interpreting S^0 as two points. The change in volume and first moment from the ball is O(h^((n+1)/2)), since the added volume lies in the axial region of height O(h) and transverse radius O(sqrt(h)). Hence the normalization changes translation and scale by O(h^((n+1)/2))=o(h). In normalized coordinates the cone remains a cone with the same estimates (5) up to constants, and apex height H=h_K(e_n)=1+h+o(h). Thus ε_h=Θ(h).

We record precise orders needed for the near-extremizing test. On the transformed spherical part, |v|+|∇v|=O(h^((n+1)/2)) by the explicit shifted-sphere radial formula from the rough note. The conical part lies in radial directions of angular radius O(sqrt(h)) about e_n, since its height is ≥1−C h and ρ≤1+C h. There |v|≤C h, |∇v|²≤C h by the general rough slope bound, and g_{e_n}≤C h by the contact-plane height range. Thus
    N=O(h^((n+3)/2)),  W_{e_n}=O(h^((n+3)/2)),
    J=O(h^((n+1)/2)),  Δ≤C(N+J)=O(h^((n+1)/2)).
The spherical-part errors O(h^(n+1)) are smaller, as n>1. The exact rough expansion and its lower bound give
    c(n)h^((n+3)/2)≤D(K_h)≤C(n)h^((n+3)/2).
The upper bound uses R_*≤R_{e_n}≤W_{e_n}+N; the lower follows from ε_h=Θ(h). Also the nonnegative affine contact test f_0=1−x_n/H satisfies
    ∫_∂K f_0 = nω_n [1+O(h^((n+3)/2))]
by the directional affine expansion (6) in the rough note.

Now set τ=h^((n+1)/n), so τ=o(h), and let
    ℓ_h(x)=1−(1+τ)x_n/H,   F_h=(ℓ_h)_+,
    f_h=F_h/∫_∂K F_h.
Since the volume centroid is zero, ∫_K ℓ_h=ω_n and ∫_K F_h≥ω_n. The boundary integral of ℓ_h differs from that of f_0 by −(τ/H)∫_∂K x_n, whose absolute value is at most CτΔ=o(h^((n+3)/2)). The clipping contribution is at most τ times the area of a cap of depth Hτ/(1+τ)=Θ(τ), which lies inside the conical region. By (5) it is at most
    C τ^n h^(-(n−1)/2) = C h^((n+3)/2).
Consequently ∫_∂K F_h ≤ nω_n+C h^((n+3)/2), and the ratio of its volume to boundary integrals is ≥1/n−C h^((n+3)/2). Its normalized deficit d_h is bounded below by D(K_h), so
    d_h=Θ(h^((n+3)/2)).
The normalization factor ∫_∂K F_h is bounded above and below (the lower bound follows also from the sharp universal inequality).

At the apex p of K_h the normalized unclipped affine function ℓ_h/∫_∂K F_h has value −τ/∫_∂K F_h. Any nonnegative affine function a on K_h has a(p)≥0. On the common fixed inner ball B(0,1/2), f_h equals that unclipped affine function, because H tends to one and τ→0. For an affine function L(x)=A+B·x, its L¹ norm on this fixed ball bounds |A| by averaging and bounds |B| by pairing x and −x (|A+B·x|+|A−B·x|≥2|B·x|). Its absolute value at every point of the fixed outer ball is therefore at most C(n)||L||_{L¹(B(0,1/2))}. Apply this to a−ℓ_h/∫_∂K F_h and evaluate at p. It yields
    ∫_K |f_h−a| ≥ c(n)τ
                = c(n) h^((n+1)/n)
                ≥ c'(n) d_h^α_n.
The same lower bound applies to the combined L¹ distance. This establishes that no larger global exponent than α_n in (3) is possible. The mechanism is the shallow conical cap penalty, in contrast with the spherical cap penalty on smooth bodies.

## 6. Evidence and limits

The [Lean module](../sims/GlobalBall10.lean) checks nine supporting rational identities/inequalities for the width/John axis bounds, radial norm bound and optimal exponent arithmetic with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Geometry, Blaschke selection, John ellipsoid theorem, area formula, interpolation and convex duality are written analytic arguments, not fully Lean formalized.

Dependencies: [rough ball theorem](rough-ball-stability-agent10.md) exact blob `a65c7b392bd113eee10fa9e04364282b5030fe26`; A36 [shape stability](shape-stability-second-variation-agent36.md) blob `8beda79ac7ff665971a7694b1dae921efaf7df3f`; Critic [strict nonball capacity theorem](../../convex-hermite-hadamard-volume/im-results/finite-split-effective-capacity-critic.md) blob `446f50c5e01c62acffaa2b3ace6a3ffe189b7d96`; and the internally verified A64 §25 volume inequality. A bounded external search on 7 Dec for quantitative volume-normalized convex Hermite–Hadamard stability found general weighted isoperimetric stability with different normalizations, and the already credited Ferudun boundary-mean preprint; no exhaustive priority claim is made. Independent review requested. These are quantitative companions, not additional original counts, and do not resolve general finite-hitting optimal attainment.
