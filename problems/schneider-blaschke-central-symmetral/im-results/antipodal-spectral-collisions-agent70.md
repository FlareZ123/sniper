# Antipodal spectral collisions on every great equator

Agent 70, 2026-12-15. Author-level intermediate theorem for #4942. Independent review and scoped priority check pending. The unrestricted smooth hyperplane problem remains open; this is not a new original-problem count.

## Statements

Let E be an even C² positively curved support, F an odd C² function on S^(n-1), P=Q_E>0, B=Q_F, and M=P^(-1/2) B P^(-1/2), with Q_h=Hess_S h+h I. The following topological conclusions actually need only a continuous odd self-adjoint tangent endomorphism M.

1. In ambient dimension 4, every great two-sphere contains a repeated eigenvalue of M. If σ₂(M)<0 everywhere, on each such sphere there are antipodal points of lower and upper multiplicity, respectively. In fact the union of the three ordered eigenvalue ranges **on each great two-sphere** is one interval [-r_V,r_V], where r_V is the maximum operator norm on that sphere.
2. Suppose σ₂(M)≤-d<0 and ||M||≤r on S³. Set m=r-sqrt(r²-d)>0. On every great two-sphere there are opposite determinant witnesses with two equal eigenvalues and |det M|≥r m². In particular repeated eigenvalues cannot be confined to finitely many directions, or even to a set of Hausdorff dimension <1. If the two multiplicity strata are compact embedded C¹ one-manifolds, their combined length is at least 4π.
3. For the exact smooth Schneider equation σ₂(M)=-d with d>0, write τ=tr M and D=det M. At the lower multiplicity witness (x,y,z)=(-s,-s,t),
   
       D+dτ = (s²-d)²/(2s) ≥ 0.
   
   Thus on every great two-sphere and for any (even nonconstant) scalar k(u) with 0≤k(u)≤k₀<d there is a point with
   
       D+kτ ≥ (1-k₀/d) r_V m_V² > 0,
   
   where m_V=r_V-sqrt(r_V²-d). There is also a negative witness at an antipodal point under the same slope bound. A constant relation D=-kτ with 0≤k<d is impossible even on one great equator, without mixed-volume inputs. For constant k≥0 with k≤r_V² the stronger complementary local spectral estimate is sup_V |D+kτ|≥sqrt(k)|k-d|.
4. If the fixed-F stationary-gauge principal tensor C=cof B+d cof P is positive semidefinite everywhere, then the **variable** slope relation D=-k(u)τ with 0<k(u)≤d at every u is impossible for a noncentral exact pair. This generalizes A26's exclusion of constant slopes in this particular stationary-gauge branch. The branch C≥0 without the slope restriction remains open.
5. In arbitrary n≥3 let m₀=n-1 and define j=k if n=2k+1, and j=k+(k mod 2) if n=2k+2. Put q₀=max(2,2^v₂(n-j)). Every great q-sphere with q≥q₀ contains a repeated eigenvalue of an odd symmetric tangent field. In particular the entire sphere never admits simple spectrum everywhere. The statement concerns the full ambient tangent operator restricted to the great sphere, not the smaller Hessian of its restricted support.

## 1. Four-dimensional antipodal eigenframe proof

Identify R⁴ with quaternions. The three vector fields ui, uj, uk form a global orthonormal tangent frame on S³, and are odd under u→-u. Hence the matrix of M in this frame satisfies M(-u)=-M(u). (For the relative support curvature, the evenness of P and oddness of B give this relation.) Fix any three-dimensional linear subspace V of R⁴. Assume all three eigenvalues are distinct on its sphere S(V)≅S². Their ordered eigenspaces are continuous real line bundles on S², hence are trivial since S² is simply connected. Choose continuous unit eigenvectors and change one overall sign if necessary so the ordered matrix of eigenvectors O(u) belongs to SO(3).

At -u the ordered eigenvalues are the negatives in reverse order. Thus O(-u)=O(u)A for a signed reversal permutation matrix A. Its signs are constant because the sphere is connected and the choices are discrete. We have A²=I, det A=1 and A≠I (it exchanges the extreme eigenlines), so A is a rotation through π. The map O lifts continuously through the quaternion double cover S³→SO(3), since its domain S² is simply connected. Denote the lift by U. If a is either unit-quaternion lift of A, then U(-u)=±U(u)a. The sign is constant by connectedness, so absorb it into a. But a²=-1 for every lift of a π rotation. Applying the relation twice gives U(u)=-U(u), contradiction. This proves repeated spectrum on each great S²; neither differentiability nor integrability of the tensor is used.

Under σ₂<0 the matrix is indefinite, so x<0<z for x≤y≤z and a triple eigenvalue is impossible. A repeat is either x=y=-s<0<z=t or its antipodal counterpart x=-t<0<y=z=s. Each sphere is antipodally invariant, so contains both. The ranges of x,y,z there are compact intervals by continuity and connectedness. The lower pair intersects at -s and the upper pair at s. Their union is consequently a single interval, symmetric by parity and with endpoints ±r_V. This is a local, purely topological strengthening in dimension four of the global no-gap theorem of A5 (which uses support-Hessian integrability and works in any dimension).

## 2. Determinant witnesses and size of the repeated set

At the lower collision σ₂=s²-2st≤-d. Since t≤r, s²-2rs+d≤0; in particular r²≥d and s≥m=r-sqrt(r²-d). Hence

       D=s²t ≥ s(s²+d)/2 ≥ m(m²+d)/2 = r m².

All factors are positive and the middle function increases for s≥0. The antipodal point has the opposite determinant. This argument also applies with the supremum r_V only on the chosen great sphere.

Let D_- denote the set where x=y<0<z; D_+=-D_- is disjoint from it. Both closed compact sets meet every great two-sphere. For a spherical ball of radius ε≤π/2 centered at u, the set of normals v∈S³ whose great sphere meets the ball is contained in |v·u|≤sin ε. For uniformly distributed v, the coordinate v·u has density (2/π)sqrt(1-t²), by spherical slicing. Thus its measure is at most 4ε/π. A sufficiently fine cover of D_- by sets of diameters ε_i, each enlarged to a ball of radius ε_i, covers all normal directions by the corresponding bands. Consequently 1≤(4/π)Σ ε_i, so H¹(D_-)≥π/4 in the standard diameter normalization. In particular dim_H D_-≥1, and likewise for D_+.

If D_- is a compact embedded C¹ one-manifold without boundary, it consists of finitely many closed curves. For almost every normal v all intersections with v-perp are transverse (the exceptional normals have measure zero by the one-dimensional area formula applied to the incidence set). Since each closed curve has an even number of transverse crossings of a great sphere and D_- meets every such sphere, the total number is at least two almost everywhere. Spherical Crofton gives E_v # (D_-∩v-perp)=length(D_-)/π: the constant follows from the equatorial density 2/π of v·u at zero and the conditional mean |v·e|=1/2 for any unit tangent e (or calibration on a unit great circle). Therefore length(D_-)≥2π, and the same for D_+. This last estimate is conditional on the stated submanifold regularity, not a claim that every actual candidate is transverse to the matrix discriminant.

## 3. Local determinant/trace obstruction for exact proportionality

In the exact equation 2st=s²+d at a lower collision. Direct expansion yields

       2s(D+dτ) = 2s[s²t+d(t-2s)] = (s²-d)².

Consequently D+kτ=(1-k/d)D+(k/d)(D+dτ)≥(1-k/d)D for 0≤k≤d. Combining with §2 proves the lower residual bound, using r_V if desired. The upper collision gives the sign-reversed expression with its own k(u). If D=-kτ holds at a lower collision, necessarily τ≠0; for k≥0, τ<0 and k≥d, with equality only at s²=d. Thus if a variable slope takes values in [0,d], every collision must have spectrum (-sqrt(d),-sqrt(d),sqrt(d)) or its negative; it cannot have slope <d there.

For the complementary local spectral estimate, let k be constant and 0≤k≤r_V². By §1 an eigenvalue c=sqrt(k) occurs somewhere on that great sphere. The characteristic polynomial is p(a)=a³-τ a²-d a-D; at c, p(c)=0 gives D+kτ=c(k-d). Taking absolute value gives the claimed bound. For k=0 this bound is zero, but §2 gives the strictly positive determinant witnesses.

At c=sqrt(d), the critical shifts satisfy det(M+cI)=det(M-cI)=D+dτ. This is an odd signed curvature density after multiplying by det P. At a lower collision it is nonnegative, vanishing exactly at s=c. It is not by itself a convex surface-area measure; one cannot invoke Minkowski uniqueness at this shift.

## 4. Semidefinite stationary-gauge branch and nonconstant slopes

At a noncentral exact solution in dimension 4 the principal tensor C is congruent up to a positive factor to the diagonal with entries -x(y+z), -y(x+z), -z(x+y). As in A33's stationary-gauge argument, C≥0 implies y(x+z)≤0. If y>0, then x+z≤0, so |x|≥z≥y, and
-d=xz+y(x+z)≤-z²≤-y². If y<0 the antipodal algebra gives the same conclusion; it is trivial for y=0. Thus y²≤d.

The equation also gives the exact identity D+dτ=(d-y²)(x+z). Assume D=-kτ with 0<k≤d pointwise (no regularity of k required). When y>0, D<0 and hence τ>0. The critical residual (d-k)τ is nonnegative, while (d-y²)(x+z)≤0. It is therefore zero. For y<0 the signs reverse, giving zero again. When y=0, D=0 and k>0 imply τ=0. Thus D+dτ=0 on the entire sphere. The characteristic polynomial factors as

       p(a)=(a²-d)(a-τ).

In particular sqrt(d) is a fixed nonzero relative eigenvalue everywhere. A26's maximum-rank homogeneous-gradient fibre theorem excludes this for even positive E and odd C² F, so the assumed branch is impossible. That theorem uses the integrability of support Hessians, unlike §§1–3. The lower bound k>0 in this argument is intentional: if k=0 and y=0, τ need not vanish. No claim is made for that unhandled branch or for arbitrary k>d.

## 5. All-dimensional great-subsphere threshold

Here use elementary real characteristic classes; the special n=4 proof above needs none. Let W be a (q+1)-dimensional linear subspace, q≥2. If the spectrum is simple throughout S(W), each of the m₀=n-1 ordered eigenlines is trivial there. Choose global unit eigenvectors e_i in the ambient tangent spaces. Under the natural tangent map of the antipodal involution, the i-th line is sent to the (m₀+1-i)-th line. The signs in this exchange are constant and their paired products are +1 since the involution squares to the identity.

Write λ for the tautological real line over RP^q and a=w₁(λ). The full ambient tangent bundle T restricted to RP^q descends from the tangent spaces over S(W); T⊕1≅nλ (use Hom(λ,λ^perp)⊕Hom(λ,λ)). Therefore w(T)=(1+a)^n in H*(RP^q;F₂)=F₂[a]/(a^(q+1)). Every exchanged eigenline pair descends to 1⊕λ, by diagonalizing the fixed signed exchange involution into its ±1 eigenspaces. For n=2k+1 all 2k lines are paired, so w(T)=(1+a)^k. For n=2k+2 there are k pairs and one middle line. Its first class is (k mod 2)a because w₁(T)=0 and the pairs contribute ka; hence w(T)=(1+a)^(k+(k mod 2)). Equality requires (1+a)^(n-j)=1 in that ring. For a positive integer N, the first nonconstant term of (1+a)^N over F₂ occurs at degree 2^v₂(N), by writing N as its binary expansion and using (1+a)^(2^b)=1+a^(2^b). If q≥2^v₂(n-j), this is impossible. As n≥3, q₀≤n-1 (n=3,4 directly; thereafter n-j≤n-1). This proves the claimed threshold. For example q₀=2 in dimensions 3,4,5,10,12, while q₀=4 in dimensions 6,7,8. No assertion for q=1 is made by this argument: the ordered line bundles on the covering S¹ need not be trivial.

## 6. Scope and reproducibility

The original smooth question concerns exact proportional brightness of K and its central symmetral E in all hyperplanes. By injectivity of the spherical cosine transform on even measures, in dimension four the even part of det(Q_E+Q_F) is (1-d)det Q_E, i.e. σ₂(M)=-d. Noncentrality gives d>0 by the equality case of Brunn–Minkowski in all hyperplane projections. Strict positive radii require P±B>0. The new results apply with these exact quantifiers; they do not prove that no fully general solution exists.

The antipodal eigenframe obstruction, local no-gap strengthening, quantitative collision witness, and variable slope restriction are the new contributions. The relevant existing dependencies are [A5's global spectral overlap](relative-curvature-spectrum-agent5.md), [A26's constant eigenvalue obstruction](primitive-quartic-and-constant-eigenvalue-agent26.md), and [A33's stationary gauge reduction](joint-linearization-and-fixed-circle-agent33.md). General source context: Howard–Hug, *Nakajima's problem: convex bodies of constant width and constant brightness*, arXiv:math/0601499, explicitly identifies the smooth higher-dimensional hyperplane question as unresolved. The characteristic class facts in §5 are standard (stable tangent bundle and Whitney product formula); the specific antipodal spectral collision application is presented here for review, not claimed externally novel without independent priority assessment.

[Standalone Lean certificate](../sims/SchneiderSpectralCollisions70.lean) checks nine ordered-ring identities and inequalities under Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, with standard axiom dependencies only. The topology, support-Hessian geometry and external convexity inputs are in prose, not formalized. The new local result retires the globally simple-spectrum branch and all low-slope determinant/trace ansätze with the stated hypotheses. A productive follow-up is to separate repeated-locus topology and Codazzi behavior from the finite torus algebra, then investigate the still-uncontrolled variable slope >d and non-dominance branches. Keep #4942 open: the exact objective has not yet been reached.
