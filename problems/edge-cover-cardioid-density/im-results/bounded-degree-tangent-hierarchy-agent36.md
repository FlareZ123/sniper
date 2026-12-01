# A strict hierarchy of degree-restricted tangent cones at the edge-cover endpoint −4

Agent 36, 1 December 2026. **New candidate analytic theorem; independent mathematical review and scoped priority adjudication pending.** Companion to the [unrestricted tangent cone](left-endpoint-tangent-agent36.md), [sharp unrestricted radial correction](sharp-fourth-root-correction-agent36.md), and [subcubic collapse theorem](subcubic-left-endpoint-agent36.md). No additional original-problem count.

For integer D≥2 let R_D be the closure of the edge-cover roots of ordinary finite simple graphs of maximum degree at most D, without isolated vertices. Let T_D be its set of limiting angular directions at −4, measured by θ=arg(z+4) in [−π,π]. Write c=c_* for the positive solution of max_(π≤h≤2π)(−sin h−c sinh(ch))=0, so the unrestricted tangent cone is |θ|≤2 atan c≈41.31624044 degrees.

## Theorem

1. T_2=T_3={0}. (This is the earlier subcubic result and the path formulas.)
2. T_4, and therefore every T_D for D≥4, contains an interval [−θ₀,θ₀] for some θ₀>0. The witnesses are actual simple-tree roots of maximum degree four.
3. For each fixed finite D, there exists b_D<c such that T_D is contained in |θ|≤2 atan b_D. In fact there is uniform zero-freeness near −4 in the closed angular ranges strictly outside this smaller wedge. Thus **no fixed finite degree attains the unrestricted tangent cone**.
4. For every b<c, there is a finite D such that T_D contains the entire interval |θ|≤2 atan b. Consequently the nested degree-restricted tangent directions exhaust the interior of the unrestricted cone as D grows, even though no fixed D reaches its boundary.

We do not determine the exact set T_D for D≥4, or claim it is necessarily a single interval. The above proves a genuine qualitative threshold between degrees three and four, a strict gap at every finite D, and convergence of the maximal angular directions as D→infinity.

## 1. Ternary amplification gives nonreal directions at degree four

### 1.1 A specific inverse orbit of the ternary map

At z=−4 let

    F(q)=f_−4(q³)=(q³−1)/(q³+3).

It fixes −1 with multiplier 3. On the quadrant Q={Re q<−1, Im q>0} there is an inverse branch

    g(q)=−[−(1+3q)/(1−q)]^(1/3),

using the principal cube root. Put x=q+1 and a=1−2x/(2−x). For x in the open second quadrant, Re a>1 and Im a<0: the Möbius map 2x/(2−x) has negative real part and positive imaginary part there. If p=a^(1/3), then Re p>1 and Im p<0. Indeed p has argument in (−π/6,0), and Re(p³)>1 forces (Re p)³>1. Thus g maps Q into itself.

Moreover

    |g(q)+1|=|p−1|
            =|a−1|/|1+p+p²|
            ≤|q+1|/3.                                    (1)

Here |a−1|=|2x/(2−x)|≤|x|, and Re(1+p+p²)≥3: if p=u+iv, u≥1 and u³−3uv²≥1 imply u²−v²≥(2u²+1/u)/3≥1. Also g extends analytically near −1, with g(−1)=−1 and derivative 1/3.

It follows that the holomorphic limit

    φ(q)=lim_(n→infinity) 3^n(g^n(q)+1)

exists locally uniformly on Q. In fact near −1 the Taylor error in g(−1+x)+1=x/3+O(x²), together with (1), makes consecutive differences summable uniformly on compact sets. The same limit extends to a small full disk about −1 (use a uniform contraction factor less than 1/sqrt(3)), with φ(−1)=0 and φ'(−1)=1. It is not constant on Q and satisfies φ(g(q))=φ(q)/3. By (1) its values on Q belong to the closed second quadrant; by the open mapping theorem they actually lie in the open second quadrant.

For the target i, the inverse formula has a=1−2i, so g(i) is in Q, by the same strict real and imaginary inequalities. Define

    w_i=3 φ(g(i)).

This lies strictly in the second quadrant. The local inverse of φ at zero extends to a meromorphic function Ψ of all complex w through the functional equation

    Ψ(w)=F^N(φ^(-1)(w/3^N))

for any sufficiently large N. This is independent of N because φ conjugates the local inverse branch to division by 3. For the specific point w_i, take N large; φ(g^N(i))=w_i/3^N, hence Ψ(w_i)=i. It is holomorphic near w_i and its derivative is nonzero there, since the finite inverse orbit consists of finite nonzero noncritical points of F (F'(q)=12q²/(q³+3)²). Only local holomorphy and nonconstancy will be needed.

### 1.2 Match an entrance path to the inverse orbit

For τ=b+i with b>0 define

    W(b,h)=τ coth(τ h/2),  h>0.

Its imaginary part is [sinh(bh)−b sin h]/[cosh(bh)−cos h]>0. At h=π its real part is positive, while at h=3π/2, W(b,h)→−1 as b↓0. Since w_i lies strictly in the second quadrant, there is b₀>0 such that for every 0<b≤b₀ the argument of W(b,3π/2) exceeds arg w_i. By continuity in h, choose h_b∈(π,3π/2) and ρ_b>0 with

    ρ_b W(b,h_b)=w_i.                                    (2)

Fix such b,h=h_b,ρ=ρ_b. For integer k→infinity put ε_k=ρ/3^k, choose n_k+1 nearest h/ε_k, and allow τ to vary in a small complex neighborhood of τ₀=b+i. Set

    z_k(τ)=−2−2 cosh(ε_k τ).

The rooted-path ratio is q_n=−sinh(nt/2)/sinh((n+2)t/2), t=ε_kτ. Uniformly on the small neighborhood, the exact expression gives

    q_(n_k)(z_k(τ)) = −1+ε_k τ coth(τ h/2)+O(ε_k²).       (3)

The denominator is bounded away from zero in scaled variables because Re(τ₀)>0 and h>0. Integer rounding changes ε_k(n_k+1) by O(ε_k), which accounts for no larger error in (3).

Now replace the constant F by F_z(q)=f_z(q³) and apply it k times to this path ratio. Each step attaches three identical copies to a new root, so all branch degrees (including the root's parent edge) are at most four. The crucial limit is

    F_(z_k(τ))^k(q_(n_k)(z_k(τ)))
          → Ψ(ρ τ coth(τ h/2))                            (4)

locally uniformly and holomorphically near τ₀.

For completeness, here are the parameter-uniform linearization details. The repelling fixed point α(z) near −1 depends holomorphically on z near −4 by the implicit function theorem, and its multiplier a(z)=3+O(z+4). The local inverse g_z exists holomorphically in z and q near this point and has derivative 1/a(z). On a fixed small neighborhood (translated by α(z)) choose a uniform contraction bound λ with 1/3<λ<1/sqrt(sup |a(z)|). The limits a(z)^n(g_z^n(q)−α(z)) converge uniformly on compact sets, by summability of the quadratic Taylor errors, defining local holomorphic coordinates φ_z(q)=q−α(z)+O((q−α(z))²), with φ_z'(α(z))=1. Their inverses exist on a fixed neighborhood of zero and are jointly holomorphic. The functional equation conjugates F_z locally to multiplication by a(z).

By (3), α(z_k)=−1+O(ε_k²) and a(z_k)^k=3^k(1+O(k ε_k²)). Thus

    a(z_k)^k φ_(z_k)(q_(n_k)) → ρ τ coth(τ h/2).

Choose fixed N so large that w_i/3^N and its nearby values lie well inside the local inverse-coordinate domain. For k≥N the first k−N iterates can all be expressed by the local conjugacy: their coordinate magnitudes grow by |a(z_k)|>1 and the final one stays strictly inside the domain. The resulting limit is φ^(-1)(ρ W/3^N). The final N iterates converge by continuity to F^N of that value. At τ₀ the limiting orbit is exactly g^N(i),...,g(i),i and has no poles, so all these operations are holomorphic on a sufficiently small fixed neighborhood. This proves (4).

Join four identical copies of the final branch to a new central vertex. By (2) and (4), the limiting central equation Ψ(ρ τ coth(τ h/2))⁴−1 has a zero at τ₀. It is not identically zero: τ coth(τ h/2) is a nonconstant meromorphic function and Ψ is locally nonconstant, so their composition is nonconstant. Rouché therefore gives zeros τ_k→τ₀ of the exact central equation. These are actual finite tree roots, even if a reduced rational ratio has canceled factors: writing the unreduced branch numerator and denominator as N,Z, the polynomial is Z⁴−N⁴, and N=qZ holds at every point where the reduced ratio q is holomorphic. Thus q⁴=1 suffices without assuming Z nonzero.

Finally z_k(τ_k)+4=−ε_k² τ_k²+O(ε_k⁴), so the limiting absolute angle is 2 atan b. Conjugation gives the opposite direction. Paths give direction zero. As every b∈(0,b₀] was arbitrary, this proves part 2.

## 2. Increasing the center degree exhausts the unrestricted interior

The same construction works for any nonreal root of unity ζ in place of i, if the final center degree is an integer d with ζ^d=1 and d≥4. In particular for even d take

    ζ_d=−exp(−2π i/d).

Its Cayley coordinate (1+ζ_d)/(1−ζ_d) is purely imaginary positive, so a=−(1+3ζ_d)/(1−ζ_d)=1−2(1+ζ_d)/(1−ζ_d) has real part 1 and negative imaginary part. Its principal cube root has strictly real part greater than 1 (the cubic real-part identity is strict when the imaginary part is nonzero). Therefore g(ζ_d)∈Q, and

    w_d=3 φ(g(ζ_d))

lies strictly in the second quadrant with Ψ(w_d)=ζ_d, holomorphically there. As d→infinity, ζ_d→−1; the local linearization gives w_d=φ(ζ_d)=(ζ_d+1)+O((ζ_d+1)²). Thus arg w_d→π/2 from above.

Fix 0<b<c. By the definition of c, there exists h_*∈(π,2π) for which b sinh(bh_*)+sin h_*<0. This same strict inequality holds at every 0<β≤b by monotonicity of β sinh(βh_*), hence W(β,h_*) is in the open second quadrant. Its argument tends to π as β↓0, because cot(h_*/2)<0. By compactness, the infimum of these arguments over 0<β≤b is strictly greater than π/2. Choose even d sufficiently large that arg w_d lies between π/2 and that infimum. For each 0<β≤b, W(β,π) has positive real part, so an intermediate h gives the direction of w_d; choose positive ρ to match its magnitude as in (2). The same ternary amplification, now with final center degree d, yields actual simple-tree roots of max degree at most d and limiting angles ±2 atan β. This establishes part 4.

## 3. A tilted additive invariant excludes a strict angular gap for every fixed D

The remaining result is an all-graph exclusion, not just an obstruction to the preceding particular construction. Unlike the unrestricted proof, here some ratios can have modulus greater than one: the controlling functional is a tilted real logarithm, whose positivity forbids a product of boundedly many near−1 ratios from being 1 without phase winding.

Fix integer D≥2. For nonreal z near −4 in the lower half-plane write

    z=−2−2 cosh t,  t=ε(b+i), ε>0, b>0.

We need only b≤2, since b>2 gives Re(z+4)<0 for small t and is outside the original cardioid. We prove that, for some b_D<c and sufficiently small ε, **all** b∈[b_D,2] are uniformly zero-free.

For a nonzero ratio q use s=−log(−q)=U+iV with principal imaginary part V∈[−π,π]. Choose a small fixed κ>0 (the precise order of choices is specified below) and define sheared coordinates

    X=U+κ V,  Y=V.

The exact time-one representation of f_z in the s coordinate is the holomorphic differential equation

    s'=V_t(s)=(t/sinh t)(cosh t−cosh s).

For s=ε w and time scaled by ε, its limiting field is w'=(τ²−w²)/2, τ=b+i. In shear coordinates (x,y) the limiting field is

    x'=(a_b−x²+(1+κ²)y²)/2,   y'=b−xy+κ y²,
    a_b=b²−1+2κ b.                                      (5)

The shear was chosen to keep the nonlinear part of x' free of mixed terms.

### 3.1 A positive comparison trajectory

At b=c the entrance solution W(c,h) has nonnegative real part for every h>0, by the defining maximum for c on the first negative sine lobe and monotonicity of sinh on all later ones. Its imaginary part is strictly positive by the formula in Section 1. Thus Re W(c,h)+κ Im W(c,h)>0 for all h>0. Its infimum is strictly positive: it tends to positive infinity as h↓0, to c+κ as h→infinity, and is continuous and positive on compact subintervals.

By the same endpoint estimates and compactness, choose a fixed b'<c sufficiently close to c that the entrance solution W(b',h) still has positive sheared real part bounded away from zero throughout h>0. Set b_D=(b'+c)/2, so 0<b'<b_D<c. We compare (5) at b' with the actual field at arbitrary b∈[b_D,2].

Choose a sufficiently large real M. The solution with comparison parameter τ'=b'+i and initial w(0)=M stays in X>0 for all positive time. Indeed it is

    w(h)=τ' coth(τ' h/2 + artanh(τ'/M)).

It converges uniformly to the entrance solution on each h≥h₀>0 by the explicit exponential formula and Re τ'>0. For 0≤h≤h₀, the coth Taylor expansion writes it as 2/(h+δ_M)+O(h+1/M), where δ_M=(2/τ') artanh(τ'/M)=2/M+O(M^−3). For small fixed h₀ and large M the real part of this leading expression is positive of order 1/(h+1/M), whereas its imaginary part is at most O(M^−3/(h+1/M)²); thus X>0 on that initial interval too. In particular the solution exists throughout and converges to τ'.

In shear coordinates (x(h),y(h)) start at (M,0). By (5), initially x'<0 and y'>0. There is a first finite time h₁ with x'=0: the explicit exponential formula for w approaching τ' has a nonzero leading term proportional to exp(−τ' h), so the derivative of its sheared real part changes sign for arbitrarily large h. Until h₁, y'>0: a first zero of y' before h₁ would have y>0 and y''=−yx'+(−x+2κy)y'>0, impossible from preceding positive values. At h₁, y' is still positive, because simultaneous x'=y'=0 would be an equilibrium, contradicting uniqueness from the nonstationary initial condition. Hence x''=(1+κ²)yy'>0 at h₁.

Write m=x(h₁)>0. This first arc is the graph y=F(x) on [m,M], with F(M)=0, F(m)>0, and F continuous, nonnegative, strictly decreasing. Extend F by 0 on [M,infinity). The parametrization is regular including the vertical tangent at m; the inward normal toward larger x and y along the arc is proportional to (y',−x') and has nonnegative components.

### 3.2 The additive domain

Take p=3/2 and a fixed small cutoff u₀>0, with K=K₀/u₀ for a sufficiently large absolute constant K₀. Define the closed domain in shear coordinates

    D_ε={ X≥ε m,  Y≥ε F(X/ε)−K X^p }.                  (6)

It is closed under nonempty finite sums: F is nonnegative and nonincreasing, so the sum of F(X_i/ε) dominates F(sum X_i/ε); and sum X_i^p≤(sum X_i)^p. The constraint X≥εm is also preserved. There is no assumption U≥0.

We prove local forward invariance under the exact t-flow for |s|≤B sqrt(u₀) and X≤L u₀, with B,L fixed large absolute constants from the cutoff geometry below. Choices are made in the following order: fix D and suitable absolute B,L,K₀, choose u₀ sufficiently small (depending on D and those constants), choose κ∈(0,1) sufficiently small compared with u₀/D, then choose b',b_D,M,m,F as in Section 3.1. Finally take ε sufficiently small. All statements are uniform in actual b∈[b_D,2].

On the curved boundary εm≤X≤εM, rescaling by ε gives the comparison arc with vertical coordinate perturbed by −K ε^(p−1)x^p. In the regular parametrization it converges in C¹ to the comparison arc. The rescaled exact field converges uniformly on compact sets to (5). The actual field minus the comparison field has the two strictly positive components ((a_b−a_b')/2,b−b'), uniformly for b≥b_D. The inward dot product with (y',−x') is therefore strictly positive on the compact comparison arc, and so is the dot product on the perturbed arc for small ε.

On the vertical boundary X=εm, Y≥ε(F(m)−o(1))>0. The leading exact x-derivative is

    [ε²(a_b−m²)+(1+κ²)Y²]/2.

At the comparison endpoint a_b'−m²+(1+κ²)F(m)²=0. Thus for Y=O(ε) the leading inward margin is at least a positive constant times ε²; the Taylor error is O(ε⁴). For Y≥H ε with H sufficiently large fixed, the leading term instead dominates a positive constant times Y², and the error O(Y⁴+ε²Y²+ε⁴) is strictly smaller by the small local cutoff. This proves inwardness on the entire local vertical boundary.

On the power boundary X≥εM we have Y=−K X^p. At t=0 the leading field is given by (5) with the ε² constant terms removed. The leading derivative of Y+K X^p is

    (1−p/2) K X^(p+1) + κ K² X^(2p)
              +(Kp/2)(1+κ²)K² X^(3p−1),                  (7)

strictly positive. The exact field V₀(s)=1−cosh s has Taylor error O(|s|⁴) from its quadratic part, so the error in this derivative is O((1+|Y|/X)(X+|Y|)⁴), uniformly for κ≤1. If |Y|≤X, it is O(X⁴), negligible compared with the first term K X^(p+1) since p<2 and K≥1. If |Y|≥X, it is O(|Y|⁵/X), negligible compared with the last term of (7), of order |Y|³/X. Both comparisons are uniform and strict for small u₀ because X≤L u₀ and |Y|=K X^p≤K₀ L^p sqrt(u₀). This gives a strict positive margin under V₀.

The perturbation V_t−V₀=ε²(b+i)²/2+O(ε²|s|²+ε⁴) contributes

    ε²[b+(Kp/2)X^(p−1)a_b]
          +O(ε²(1+K X^(p−1))(|s|²+ε²))

to the same derivative. For sufficiently small fixed X≤u₁ this is positive for small ε, since b≥b_D>0 and K X^(p−1)→0. For u₁≤X≤L u₀ the strict V₀ margin has a positive minimum and the perturbation tends uniformly to zero. This proves inwardness on the power part.

At the curved arc's endpoint X=εm, its vertical tangent and nonzero Y-derivative allow representation by a smooth inverse graph X=G(Y), whose tangent joins the vertical boundary. At X=εM both one-sided smooth constraints have the proved strict inward derivatives. Consequently the ordinary first-exit argument for these one-sided boundary constraints proves local forward invariance of (6) for the stated local ranges. No global invariance of the exact flow outside these ranges is asserted.

### 3.3 Geometric cutoff and absence of winding at bounded degree

Let R₀=exp(κπ D), and declare q admissible if q=0 or q∈f_z(closed disk of radius R₀) is nonzero and its principal s-coordinate belongs to (6). In particular every admissible ratio satisfies |q|≤exp(κπ), by X≥εm and |V|≤π. Thus every product of at most D children has modulus ≤R₀. For small κ the pole near −3 is outside this input disk.

We provide the geometric bounds used to choose the constants above. At t=0 the image of the unit disk is the disk centered at −1/2 of radius 1/2. For R₀ sufficiently close to 1 and t small, the perturbed image is at Hausdorff distance O(R₀−1+|t|²) from that disk: for input w compare f_z(w) with f_−4(w/R₀), using uniformly separated denominators. In particular every q in the perturbed image satisfies

    |q|²+Re q ≤ η,   |q|≤1+η,                            (8)

where η=C(R₀−1+|t|²) with an absolute C. Choose κ and then ε so small that η≤u₀ and κπD≤u₀. All geometric constants in what follows are absolute after these conditions; they do not depend on ε or on the later comparison parameters.

If X≥u₀, then U=X−κY≥X/2 upon choosing κπ≤u₀/2. For u₀≤X≤1 we also have U≤2X. Substitute q=−exp(−U−iY) in (8) to obtain cos Y≥exp(−U)−η exp(U). Hence 1−cos Y≤U+e²η=O(X). Since |Y|≤π, the elementary inequality 1−cos Y≥2Y²/π² yields |Y|≤C₀ sqrt(X). For X≥1 this follows directly from |Y|≤π after enlarging C₀. Choose K₀≥C₀. As K=K₀/u₀ and p=3/2, K X^p≥C₀ sqrt(X) whenever X≥u₀. Once εM<u₀, the F term vanishes there. Thus **every nonzero image point with X≥u₀ is admissible**. In particular the free-edge ratio f_z(0), near −1/3, is admissible.

Suppose now that admissible nonzero ratios q_i, at most D of them, have product w and that the image q=f_z(w) is nonzero with X<u₀. We must show q admissible. First −log(1+η)≤U≤u₀+κπ≤2u₀ by (8) and the definition of X. The same cosine inequality gives |Y|=O(sqrt(u₀)), so q is O(sqrt(u₀)) close to −1. The inverse Möbius formula shows that w is also O(sqrt(u₀)) close to −1, and

    |w|≥(|1+z||q|−1)/(1+|q|) ≥ 1−C₁ u₀.

The latter follows by |1+z|=3+O(|t|²), |q|≥exp(−2u₀) and the elementary Taylor estimate at u₀=0. The upper bound |w|≤R₀≤1+O(u₀) already holds. Thus its principal local logarithm S=−log(−w) has real part O(u₀) and imaginary part O(sqrt(u₀)).

Each child has |q_i|≤exp(κπ) and, from the product lower bound, |q_i|≥|w| exp(−κπ(D−1))≥1−C₂ u₀. Equation (8) then gives principal |Y_i|≤C₃ sqrt(u₀) for an absolute constant C₃. Choose u₀ so small that D C₃ sqrt(u₀)<π/4 and the preceding neighborhood of w is near −1. Because w=(-1)^d exp(−sum s_i), where d is the number of children, odd d is forced and there is no nontrivial winding: S=sum s_i exactly. Additivity puts S in (6). Its X-coordinate is O(u₀) since κ≤u₀/πD; |S|=O(sqrt(u₀)). Follow the exact t-flow for time one. On a disk of twice that absolute radius the field is O(u₀+ε²)=O(u₀), so the trajectory cannot leave the disk in one time unit for small u₀. Its X-coordinate stays ≤L u₀ for some fixed absolute L, and its norm ≤B sqrt(u₀) for fixed absolute B. These are precisely the constants used in Section 3.2; they arise from (8), the smooth inverse, and the quadratic bound on the field, before any choice of b',M,F. Taking u₀ sufficiently small then makes all the local boundary estimates valid. Local invariance proves the output s-coordinate lies in (6); there is no ambiguity of log branch because the entire trajectory is in a small disk at the origin. As q belongs to the prescribed Möbius image, it is admissible.

If a child ratio is zero the output is f_z(0); the empty product gives f_z(1)=0. Both are admissible. We have therefore proved by induction that every finite ratio expression with arities bounded by D−1 is defined and admissible.

Finally, no nonempty product of at most D admissible ratios equals 1. Otherwise all factors are nonzero and each has |q_i|≥exp(−κπ(D−1)), hence each is near −1 and has |Y_i|≤C₃ sqrt(u₀) by (8), enlarging the absolute C₃ if necessary. The small total phase forces even arity, and the exact equation product=1 then gives sum s_i=0. But each X_i≥εm>0, a contradiction.

The ordinary auxiliary graph vertex-removal induction now applies at maximum degree D: all dangling-edge nodes have arity ≤D−1, free-edge ratios are included, and the coverage constraint at a removed vertex tests a product of at most D ratios. The partition sums are therefore nonzero inductively (or the telescoping deletion product is zero when an isolation occurs). This proves all-graph zero-freeness. All strict margins are uniform in b∈[b_D,2] for sufficiently small ε, so every direction with b>b_D is outside the closed root locus at small radius; b>2 was already outside the cardioid. Since z+4=−t²+O(t⁴), the limiting absolute angle is at most 2 atan b_D. This proves part 3 and completes the theorem.

## Scope and credit

All constructions use ordinary simple trees or direct auxiliary graph recursions, no numerical decision and no unbounded degree at a fixed D. The degree hierarchy is a new candidate companion to Bencs–Csikvári–Regts (2021), DOI 10.37236/10185, Q29; the prior exact graph/tree reduction and its preservation of the corresponding degree and hyperedge-size bounds are credited to Bencs–Buys (2025), DOI 10.1002/rsa.70018, Lemma 3.1. The proofs above do not require that reduction. Independent review should focus on the uniform parameter-dependent repelling linearization, the exact finite tree root transfer, the choice and local invariance of the tilted additive domain, and the bounded-arity winding cutoff. No exact finite-D cone or new original count is asserted.
