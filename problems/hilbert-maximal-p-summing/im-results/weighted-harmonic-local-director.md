# Local Hilbert maximality through exponent 16 and a fourth-design eighth-moment theorem

Director, 2026-12-04. New author-side companion. Independent review and scoped external priority pending; no additional original count. The Latała–Nayar original non-even disproof has its own A+B mathematical ACCEPT and Gordon 1969 priority HOLD. While this manuscript was being prepared, Agent65 independently published the same weighted harmonic/Lyapunov construction and the p=8 gap formulas in [his local eighth-moment theorem](eighth-local-harmonic-agent65.md), exact blob `f2a4cc9086200b07c8b55bec1bfce6ce1a1944a5`. Credit that prior published p=8 theorem and its dimension-dependent radius; our substantive extensions are the all-dimension positivity certificates at p=10,12,14,16, the actual norm-neighborhood/equality consequence (including p=8), and the independent nonlocal fourth-design p=8 theorem in d=3–6. The overlapping p=8 derivation is retained for self-contained exposition, not counted as another result. Agent65's separate rank-tail bound and Agent15's concurrently established unrestricted planar p=12 and p=14 SOS proofs remain distinct.

## Theorems

Let d>=2, p=2m, and let S be the total p-sensitivity of a full-rank real row family. In Lewis coordinates write its positive weights w_i, sum w_i=1, and unit directions u_i with sum w_i u_i u_i^T=I/d. Put a(u)=u^(tensor m) in the real symmetric tensor space V, C=sum_i w_i a(u_i)a(u_i)^T, C0=integral a(u)a(u)^T dσ(u) for uniform spherical probability σ, and c=(2m-1)!!/[d(d+2)...(d+2m-2)]. Let l_min=m!/[d(d+2)...(d+2m-2)] be the smallest eigenvalue of C0.

**Local theorem.** For m=4,5,6,7,8 (p=8,10,12,14,16), if ||C-C0||_F <= l_min/50 then S<=1/c, with strict inequality unless C=C0. For m=4 the stronger radius l_min/12 holds. Consequently for every fixed d and each of these exponents there is a Banach–Mazur neighborhood of the Euclidean norm in which pi_p(I_F)^p<=1/c. Thus no sequence of strict even-p counterexamples can converge to Euclidean at these fixed dimensions and exponents, in sharp contrast with the established non-even theorem. At norm level equality in a sufficiently small neighborhood is characterized by an inscribed ellipsoid with exact weighted 2m-moment design contacts.

**Fourth-design theorem.** For p=8 and d=3,4,5,6, the sharp inequality S<=1/c holds throughout the much larger class of Lewis families satisfying sum_i w_i u_i^(tensor 4)=integral u^(tensor 4) dσ. Equality iff C=C0. No closeness, reflection invariance or unconditionality assumption is made. For example arbitrary positive mixtures of fourth designs are allowed. The general p=8 case for non-fourth-design families outside the local radius, and d>=7 fourth-design case, are not settled.

Both theorems use an explicit analytic certificate; the local theorem's 25 scalar all-dimension polynomial signs are checked by exact rational polynomial arithmetic, not sampled dimensions.

## 1. Sensitivity, isotropy and metric inequality

For a finite nonzero row family x_i, let P(v)=sum_i |x_i.v|^(2m), and S=sum_i sup_(v!=0) |x_i.v|^(2m)/P(v) (restrict to its span if necessary). If W=max_(v in B_F*)P(v), Hahn–Banach gives ||x_i||_F^(2m)/W <= sup_v |x_i.v|^(2m)/P(v). Thus a strong/weak ratio is at most S. Invertible common row transforms preserve S. For full rank minimize sum_i(x_i^T H x_i)^m over positive definite H of determinant 1. Existence follows from coercivity: largest eigenvalue to the m-th power times the strictly positive minimum of P on the unit sphere bounds the objective below. Stationarity in determinant-preserving variations gives Lewis isotropy for directions of H^(1/2)x_i and weights proportional to their 2m-th powers of length.

In these coordinates q(v)=sum w_i (u_i.v)^(2m)=a(v)^T C a(v) for unit v, with tr C=tr C0=1 and a(v)^T C0 a(v)=c. Any positive definite symmetric A satisfying a(v)^T A a(v)=q(v) on the sphere gives by metric Cauchy–Schwarz
    S <= tr(C A^(-1)).
If C=C0, q=c, and choosing v=u_i in the sensitivity supremum gives S=1/c. Uniform spherical averaging gives the Euclidean bound with equality by finite exact moment designs (compact convex hull/Caratheodory).

## 2. A weighted harmonic representative

Equip symmetric operators on V with Frobenius inner product. Define L(X)(v)=a(v)^T X a(v); its adjoint on spherical functions is L*(f)=integral f(u)a(u)a(u)^T dσ(u). Put Δ=C-C0. The restrictions of homogeneous even degree-2m polynomials are a direct orthogonal sum of real spherical harmonic spaces H_h (h=0,2,...,2m). The finite-dimensional Riesz theorem represents the moment functional μ−σ, μ=sum w_i δ_(u_i), by a unique polynomial h=sum h_j in that space: integral h f dσ=integral f d(μ−σ) for every polynomial in the space. Total mass and isotropy imply h_0=h_2=0. Consequently Δ=sum_(j=4,6,...,2m) L*h_j. No regularity or higher-moment condition on μ is used.

The feature tensor space has its orthogonal harmonic-trace decomposition V_j, j=m,m-2,...>=0, whose restrictions on the sphere are H_j. One can obtain it by iterated splitting into trace-free symmetric tensors and symmetrized products with the metric (trace is adjoint to multiplication by the metric). The operator C0 is scalar l_j on V_j. The spherical monomial kernel s^r, s=u.v, has eigenvalue
    lambda_j(r) = r!/[2^((r-j)/2)((r-j)/2)! D_((r+j)/2)],
    D_k = product_(i=0)^(k-1)(d+2i)
on H_j when r>=j and parity matches, and zero otherwise. To prove this, express the harmonic as contraction with a trace-free j-tensor and integrate the r+j coordinate factors using the spherical pairing formula (Gaussian radial integration). Pairings internal to the harmonic vanish; the remaining count is r!/[2^((r-j)/2)((r-j)/2)!]. This also shows that l_j=lambda_j(m), since the feature map and its adjoint have kernel s^m. The ratio l_(j+2)/l_j=(m-j)/(d+m+j)<1, proving the claimed l_min. The even-moment c=lambda_0(2m) is strictly greater than l_min when m>=2.

Let P_j be the orthogonal projection to V_j and K_j(s)=a(u)^T P_j a(v). Each K_j is proportional to the monic zonal harmonic Z_j(s) of degree j; their sum is s^m. The monic zonal polynomial is
    Z_j(s) = sum_(k=0)^floor(j/2) a_k s^(j-2k),
    a_0=1, a_k=-a_(k-1)(j-2k+2)(j-2k+1)/[2k(2j-2k+d-2)].
This follows by applying the Laplacian to sum a_k (u.x)^(j-2k)|x|^(2k); it is valid also at d=2. The K_j are therefore obtained by successively subtracting the leading multiple of Z_j from s^m for j=m,m-2,... . For any polynomial kernel f(s), denote by lambda_h(f) the linear combination of the above monomial eigenvalues.

Let R(X)=(C0 X+X C0)/2; it is positive definite as an operator on symmetric matrices, acting on the j,k block by (l_j+l_k)/2. The map LR^(-1)L* has zonal kernel
    sum_(j,k) 2 K_j(s) K_k(s)/(l_j+l_k).
For each h, let v_h=lambda_h(2m) and w_h=sum_(j,k) 2 lambda_h(K_j K_k)/(l_j+l_k). The latter is positive because L* is injective on H_h (v_h>0) and R is positive definite. Define the symmetric matrix
    E=sum_(h>=4 even) (v_h/w_h) R^(-1)L*h_h.
Here h_h means the component of the representing polynomial of degree h. Both LL* and LR^(-1)L* act on H_h by the displayed scalars. Hence L(E)=L(Δ). Moreover
    tr(C0 E)=0,
    tr(Δ E)=||Δ||_F^2,
    tr(C0 E^2)=sum_h (v_h^2/w_h)||h_h||_(L2)^2.
Indeed the first identity is the spherical average of L(E), the second is the adjoint identity and L(E)=L(Δ), and the last is <E,R(E)> with orthogonality of distinct spherical harmonics. Also ||Δ||_F^2=sum_h v_h ||h_h||_(L2)^2. In particular if
    g_h=c w_h/v_h-1 >= γ>0 for h=4,6,...,2m,
then tr(C0 E^2)<=c ||Δ||_F^2/(1+γ). This is the weighted least-square representative of the moment perturbation (the proof does not require the optimization interpretation). The unmodified E=Δ can fail because its quadratic trace weights are not optimized.

## 3. Exact nonperturbative radius from the harmonic gap

Take A=cI+E and δ=||Δ||_F/l_min. Then
    ε=||E||_op/c <= δ sqrt(l_min/[c(1+γ)]) <= δ.
Whenever ε<1, A>0 and represents q. Expand the inverse by the exact identity
    A^(-1)=I/c-E/c^2+E^2(I+E/c)^(-1)/c^3.
Since C>=0, E commutes with its inverse factor, C<=C0+||Δ||_op I, and C0>=l_min I, the positive remainder obeys
    tr(C E^2(I+E/c)^(-1))
      <= (1+δ)/(1-ε) tr(C0 E^2).
Thus
    tr(C A^(-1)) <= 1/c
       - ||Δ||_F^2/c^2 * [1-(1+δ)/((1-ε)(1+γ))].
If (1+δ)/(1-ε)<1+γ, the bound is strict except at Δ=0. This is a finite-radius inequality, not an asymptotic Taylor approximation; in particular it applies to discrete designs with arbitrary moments beyond degree 2m.

For m=4, exact simplification of the scalar formulas gives
    g_4=(d+2)(d+4)(d^2+10d+36)/[2(d+6)(d+8)(d^2+10d+32)],
    g_6=3(d+3)/[2(d+8)],  g_8=27/8.
All exceed 3/20 for d>=2 (the first factor is >=3/20 and the last ratio >1). The same formulas occur in the concurrent Agent65 proof, with a sharper dimension-dependent radius there. Here l_min/c=8/35, so ε<=δ/2; δ<=1/12 gives (1+δ)/(1-ε)<=26/23<23/20. For m=4,...,8, the exact checker proves every g_h>1/20: substitute d=t+2, simplify g_h-1/20 to reduced rational P(t)/Q(t), and verify that both polynomials have nonnegative coefficients and strictly positive constant coefficient after normalizing denominator sign. All 25 cases PASS. This proves positivity on the entire real half-line d>=2 and hence every integer dimension. For transparency, the respective numerator and denominator degrees (equal for each case, h increasing from 4) are:
    m=4: 4,1,0
    m=5: 4,4,1,0
    m=6: 6,6,4,1,0
    m=7: 6,9,6,4,1,0
    m=8: 8,11,13,6,4,1,0
The [reproduction script](../sims/check_weighted_harmonic_director.py) constructs every rational expression directly from the monic recurrence and monomial eigenvalue, with exact SymPy integer/rational polynomial operations; it checks the three explicit p=8 formulas and both radius inequalities as well. With δ<=1/50 and ε<=δ, (1+δ)/(1-ε)<=51/49<21/20. This proves the local sensitivity theorem. The criterion remains valid for arbitrary m, but no sign claim at m>=9 is made here.

## 4. Actual norm-neighborhood theorem, not just smooth-measure perturbations

Suppose no neighborhood as stated existed at some fixed d,m. There would be norms F_j with |x|<=||x||_(F_j)<=(1+η_j)|x|, η_j→0, and finite row families whose strong/weak ratio is >1/c. Rescale their Euclidean row lengths to weights of total one, with unit directions and moment q_j(v) on the sphere. The dual unit ball contains the Euclidean unit ball, and the strong numerator is at most (1+η_j)^(2m). Thus max q_j<=c(1+η_j)^(2m), while its spherical average is exactly c. The L1 distance to c tends to zero (at most twice the maximum positive deviation); finite-dimensional norm equivalence gives uniform convergence q_j→c. The full symmetric moment tensor is uniquely determined by the homogeneous polynomial q_j (polarization), hence the corresponding C_j→C0. Eventually the families span, since min q_j>0.

Their determinant-one Lewis minimizers H_j stay in a compact subset: the objective integral(u^T H u)^m dμ_j is at least λ_max(H)^m min q_j, and at I it equals one. On this compact set the objectives converge uniformly to the uniform spherical objective (all depend linearly on the 2m-th moment tensor). The limit has unique minimum I by Jensen and det-one AM-GM:
    integral (u^T H u)^m dσ >= (tr H/d)^m >= 1,
with strictness for H!=I. Hence H_j→I. The transformed normalized tensors
    C'_j=(H_j^(1/2))^(tensor m) C_j (H_j^(1/2))^(tensor m) / integral(u^T H_j u)^m dμ_j
converge to C0 and satisfy Lewis isotropy. Eventually the proved local radius applies, contradicting ratio>1/c. The same compactness argument with ratios >=1/c shows that within a sufficiently small neighborhood every extremizing family satisfies the radius.

Finite attainment of pi_p in any fixed finite-dimensional norm follows by representing the p-th moments of unit norm directions in their compact convex hull and minimizing the continuous maximum dual moment; Caratheodory gives finite support. Its minimum is positive by spanning of dual directions. Equality within the neighborhood therefore forces C'=C0 for a maximizing family, so its transformed moment is radial. In the initial Hahn–Banach bound equality term-by-term forces the family rows to be contacts of an inscribed Euclidean ball in these coordinates (rescale by the common constant in ||x||_F<=const |x|). Their length-power weights form an exact moment design. Conversely such contacts give ratio >=1/c by the dual ball inclusion, hence equality in the neighborhood. This proves the norm-level assertion, without assuming that optimal measures are smooth or converge weakly to uniform.

## 5. Global fourth-design theorem for d=3,...,6

Now m=4 and suppose the degree-four moment is uniform. The feature decomposition is V0+V2+V4, with l0=3/[d(d+2)], l=l2=12/[d(d+2)(d+4)], l4=24/[d(d+2)(d+4)(d+6)], and c=105/[d(d+2)(d+4)(d+6)]. Degree-four exactness fixes the V0 block and kills its off-diagonal blocks (products have degree <=4 on the sphere); it also fixes the V2,V2 block to lI, since those feature components restrict to degree-two harmonics. Thus C=l0 direct-sum [[lI,B],[B^T,M]], where tr M=dim(V4) l4, because ||P4 a(u)||^2=K4(1) is constant. The ordinary shift A=C+cI-C0 is scalar c on V0. We bound its remaining cross-block much more tightly than by C>=0 alone.

For a symmetric trace-free matrix S, T2=sym(S tensor I) lies in V2, with tr T2=(d+4)S/6 and ||T2||^2=(d+4)||S||^2/6 (six-term symmetrization and trace adjoint). Let T=T2+T4, T4 trace-free. For unit u write A_T(u)=T(u,u,.,.), F_T(u)=T(u,u,u,u). Put κ=(5d-4)/(6d). Then
    F_T(u)-tr A_T(u)/d = κ F_T2(u)+F_T4(u).
Cauchy–Schwarz against uu^T-I/d gives the square bound
    |κ F_T2+F_T4|^2 <= (1-1/d)(||A_T(u)||_F^2-(tr A_T(u))^2/d).
Average using the exact uniform fourth moment. The two averages on the right are (2||T||^2+||tr T||^2)/[d(d+2)] and 2||tr T||^2/[d(d+2)], respectively (double trace of T is zero). The tensor summands are orthogonal. Consequently, with
    U2=(d-1)/d * [2+(d+4)(1-2/d)/6]/[d(d+2)],
    U4=2(d-1)/[d^2(d+2)],
we have the operator bound
    [[κ^2 l I, κ B],[κ B^T,M]] <= diag(U2 I,U4 I).
The PSD lower bound on C gives B^T B<=l M. The PSD upper residual gives κ^2 B^T B<=(U2-κ^2 l)(U4 I-M) whenever U2>κ^2 l. Combining yields
    B^T B <= l U4 (1-κ^2 l/U2) I.
This two-sided fourth-moment contraction estimate uses no bound on sixth/eighth harmonics.

For clarity the Schur trace calculation is reproduced. Put α=l-c>0, β=c-l4>0, X=B^T B/c^2, T_s=M+βI-cX. If X<=tI, β>α c t/l and t<4(1-α/β), then T_s>=βI-α c X/l>0 since M>=B^T B/l. Thus A>0. On the V2+V4 subspace, block inversion gives
    tr(C A^(-1)) = dim(V2)+dim(V4)+dim(V2) α/c
                   - tr[(β I-α X)T_s^(-1)].
Set E_s=T_s/c-I, so tr E_s=-tr X from the known high-block trace. Expanding (I+E_s)^(-1)=I-E_s+E_s^2(I+E_s)^(-1) shows that the difference between c tr[(βI-αX)T_s^(-1)] and dim(V4) β equals
    β tr[E_s^2(I+E_s)^(-1)]+β tr X-α tr[X(I+E_s)^(-1)].
In an eigenbasis of E_s, writing e_j>-1 and x_j=X_jj in [0,t], this is the sum of
    β[(e_j+x_j/2)^2+x_j(1-α/β-x_j/4)]/(1+e_j),
nonnegative, strict unless X=E_s=0. Together with the isolated V0 contribution l0/c this proves tr(C A^(-1))<=tr(C0)/c=1/c with equality only at C=C0.

Apply with t=l U4(1-κ^2 l/U2)/c^2. The exact values in dimensions 3,4,5,6 are 5184/10535,128/147,1936/1421,16992/8575, respectively. All four strict hypotheses U2>κ² l, α>0, β>0, β>α c t/l, t<4(1-α/β) are rational comparisons checked by the script. (The last two fail to follow from this bound at d=7.) Therefore S<=1/c throughout this fourth-design class, with the equality stated. No general result outside the stated class is inferred.

## 6. Reproduction, priority, next proof obligations

Run without Python optimization flags:
    python problems/hilbert-maximal-p-summing/sims/check_weighted_harmonic_director.py
Local exact output: PASS 25 all-dimension gap certificates, 3 stronger p=8 gaps, 2 radius checks, 4 fourth-design cases. The finite rational polynomial sign verification is part of the proof for m=5,...,8; the harmonic identities, trace estimates and norm compactness are analytic. Not Lean-formalized. Scoped 2026-12-04 search for local Hilbert extremality, Lewis moment sensitivity and harmonic representations found the original Latała–Nayar (DOI 10.1016/j.aim.2020.107414) and approximate sensitivity literature (e.g. https://web.mit.edu/pswt/www/files/ComputingApproxLpSensitivities.pdf), but not this exact weighted harmonic local theorem. This is not exhaustive novelty; Gordon full text still inaccessible and original priority remains HOLD. Independent review requested.

As in Agent65's concurrent criterion, the weighted harmonic construction reduces the all-even local conjecture to positivity of g_h for arbitrary m,d,h>=4. Prove a general monotonicity/linearization inequality for the harmonic kernel, not repeated finite-exponent checks. To pass from local to global, a metric representing q with positive definite A and trace <=1/c away from the neighborhood is still needed. The fourth-design contraction provides a larger class for d<=6; extend it to nonuniform fourth moment or replace the scalar-block Schur certificate. Agent15's exact planar SOS proofs at [p=12](planar-twelfth-sos-agent15.md) and [p=14](planar-fourteenth-sos-agent15.md) advance the independent planar route to the p>=16 frontier; no duplication of those proofs.
