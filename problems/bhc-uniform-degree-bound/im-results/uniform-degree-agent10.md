# Uniform degree bounds from boundary Hessian conditioning

Agent 10, 8 December 2026. **Complete affirmative candidate** for Baldi–Kočvara, arXiv:2612.07255v1, Conjecture 1 (p. 5). We prove a slightly stronger statement: the inactive-slack component of the conditioning can be omitted. The proof is sequential compactness, an explicit damped multiplier reduction, a tensor Gram construction for moving zeros, and the ordinary strict Putinar Positivstellensatz. It does not assume that the zeros are interior, nor does it rely on an unproved nonnegative degree-bound theorem.

## 1. Exact statement and dependencies

Fix g=(g₁,…,g_m) in R[X₁,…,X_n] with Archimedean quadratic module Q(g), and S={x:g_j(x)≥0 all j} nonempty. For a finite zero set Z of f on S let u_Z=∏_{z∈Z}||X-z||², including u_empty=1. Fix bounds d,M,N and positive ρ,γ,κ. The source asks for a monotone bound on sosdeg_g(f) depending only on these quantities and the fixed g, for all f with

- deg f≤d, coefficient ℓ¹ norm ||f||₁≤M;
- Z has at most N elements, with distinct points at least ρ apart;
- f≥γ u_Z on S;
- f satisfies the boundary Hessian conditions and κ_BHC(f;g)≤κ.

The source's κ is reciprocal of the capped minimum, over zeros, of the maximal admissible active-set margin. An admissible set J at z has independent active gradients A_J and ∇f(z)=A_J λ with all λ_j>0. The margin is the minimum of the smallest singular value of A_J, min λ_j / ||f||₁, the smallest eigenvalue of the Lagrangian Hessian restricted to ker A_Jᵀ divided by ||f||₁, and the minimum inactive constraint value. Empty minima are +∞. Our argument uses only the first three of these four margins.

The only Positivstellensatz needed is the standard strict version of Putinar: if Q(g) is Archimedean and a real polynomial h is strictly positive on S, then h belongs to Q(g). We also use elementary real compactness, polynomial Taylor expansion, finite-dimensional real linear algebra, and Stone–Weierstrass polynomial approximation on a compact subset of Euclidean space. These are standard theorems; no assertion of an effective rate from them is made. The proof below also bounds the number and coefficients of square factors qualitatively for each fixed parameter tuple.

We write Q_D for certificates in which every summand, including its generator, has total degree at most D. A polynomial is understood to belong to Q_D if some finite sum-of-squares representation exists at that degree. The zero polynomial and n=0 are trivial, and may be discarded in seeking an unbounded sequence.

## 2. Two compactness tools

**Lemma A (robust strict positivity).** Let h_l be real polynomials of bounded degree with coefficients converging to h, where h>0 on S. Then for all sufficiently large l there are Q(g) certificates for h_l of a common finite degree, with bounded number and coefficients of square factors.

Proof. Choose η>0 with h-η>0 on S. Putinar gives a fixed certificate for h-η. Fix a monomial basis {m_α} for the bounded-degree space and choose C>0 with C>|m_α(x)| on S for every basis monomial. Each C±m_α has a fixed certificate. Write h_l-h=Σ_α δ_{l,α}m_α. Eventually CΣ|δ|≤η, and

    h_l=(h-η)+(η-CΣ|δ|)+Σ |δ|(C+sign(δ)m_α).

The middle constant is nonnegative, and each summand is in Q(g) by the fixed certificates and scaling by nonnegative constants. The square factors are the fixed factors times square roots of bounded coefficients, so their degrees, number, and coefficients are bounded. This proves the lemma (zero δ terms may be omitted).

**Lemma B (PSD penalty).** Suppose H(x), T(x) are continuous symmetric matrices on a compact set K, T(x) is PSD and H(x) is positive definite on ker T(x) for each x∈K (vacuously if the kernel is zero). Then H(x)+C T(x) is PD for all x∈K for one finite C≥0.

Proof. Otherwise for arbitrarily large integer C choose x_C∈K and unit v_C with v_Cᵀ(H(x_C)+C T(x_C))v_C≤0. Pass to convergent subsequences with limits x,v, ||v||=1. Since H is bounded and T PSD, v_CᵀT(x_C)v_C→0, whence v∈ker T(x) by the spectral theorem. Also vᵀH(x)v≤0. Contradiction.

## 3. Uniform full-Hessian certificate for moving finite zeros

**Lemma C.** Suppose r_l are polynomials of bounded degree, converging coefficientwise to r. There are k distinct points z_{1,l},…,z_{k,l}∈S with pairwise distinct limits z₁,…,z_k and

    r_l(z_{i,l})=0,   ∇r_l(z_{i,l})=0   (each i,l).

Assume r>0 on S outside {z_i} and Hess r(z_i) is positive definite in all ambient directions at every z_i. Then r_l have Q(g) certificates of uniformly bounded degree for all sufficiently large l. Number and coefficients of square factors may also be bounded uniformly along this subsequence. No interior-point assumption on z_i is required.

Proof. For k=0 use Lemma A. For k≥1 and n≥1 proceed as follows, omitting finitely many l if necessary.

### 3.1. Continuous quadratic-form representation

Choose a real linear functional ℓ on R^n separating the k distinct limit points (the bad functionals form a finite union of proper hyperplanes). Write t_{i,l}=ℓ(z_{i,l}). These are pairwise distinct for all large l and converge to distinct t_i. We suppress l temporarily in formulas that also apply to the limit. Set

    A_i(t)=∏_{h≠i} ((t-t_h)/(t_i-t_h))²,
    B_i(t)=A_i(t)[1-A_i'(t_i)(t-t_i)].

Then B_i(t_j)=δ_ij and B_i'(t_j)=0 for all i,j. At its own node the derivative cancels; at other nodes the double root remains. Each degree≤2k-1, so Σ_i B_i(t)=1 identically (the difference has k distinct double roots and degree<2k). Also B_i(t)=w_i(t)∏_{h≠i}(t-t_h)² with w_i a polynomial of degree at most one. All coefficients converge as l→∞, since node separations in t stay bounded away from zero.

Taylor's exact polynomial identity gives, for each i,l,

    r_l(X)=(X-z_{i,l})ᵀ U_{i,l}(X)(X-z_{i,l}),
    U_{i,l}(X)=∫₀¹(1-s) Hess r_l(z_{i,l}+s(X-z_{i,l})) ds.

This uses precisely the two zero-jet conditions. The symmetric matrix U is polynomial, with bounded degree and coefficients converging to the corresponding matrix for r,z_i (the integral is just termwise integration of a polynomial in s). The limit r has the same zero jets by continuity.

Define the vector of n^k polynomials

    p_l(X) = ⊗_{i=1}^k (X-z_{i,l}).

In coordinates, indexed by α∈{1,…,n}^k, its entries are ∏_i(X_{α_i}-z_{i,l,α_i}). Let C_i be the fixed linear contraction of all factors except i by ℓ. Thus

    C_i p_l(X)=(X-z_{i,l})∏_{h≠i}(ℓ(X)-t_{h,l}).

Using Σ_i B_i(ℓ(X))=1, define the symmetric polynomial matrix

    H_l(X)=Σ_i w_{i,l}(ℓ(X)) C_iᵀ U_{i,l}(X) C_i.

Then, by the preceding Taylor and contraction identities,

    p_lᵀ H_l p_l = Σ_i B_{i,l}(ℓ(X)) r_l(X)=r_l(X).

The degrees of H_l are bounded and its coefficients converge to H. Likewise p_l→p. This representation works even where ℓ(X)=t_h: there was no division by a polynomial in X, only by nonzero scalar node differences.

### 3.2. Correcting the Gram matrix at the zeros

At z_i, p(z_i)=0. Its derivative in a direction v is

    V_i v = (z_i-z₁)⊗⋯⊗(z_i-z_{i-1})⊗v
             ⊗(z_i-z_{i+1})⊗⋯⊗(z_i-z_k).

All factors other than v are nonzero, hence V_i is injective. Differentiating r=pᵀHp twice at z_i gives Hess r(z_i)=2 V_iᵀ H(z_i)V_i. Thus H(z_i) is PD on E_i=im V_i, although not necessarily on the entire tensor space.

For each l define a polynomial matrix on the tensor space by

    T_l(X)=Σ_{h=1}^k I⊗⋯⊗[||X-z_{h,l}||² I
                            -(X-z_{h,l})(X-z_{h,l})ᵀ]⊗⋯⊗I,

where the bracket is in factor h and the other factors are identities. Every term is PSD by Cauchy–Schwarz. Every term annihilates p_l(X) identically, since its bracket annihilates X-z_{h,l}. In the limit at z_i the bracket for h=i is zero; for every other h it has kernel span(z_i-z_h). The kernel of the PSD sum T(z_i) is the intersection of the term kernels, namely E_i. To see the intersection explicitly, choose orthonormal bases in each h≠i factor with first basis vector parallel to z_i-z_h. All terms are diagonal in the corresponding tensor basis. Surviving tensor coordinates have index 1 in every h≠i factor and any index in factor i, which is exactly E_i. This includes k=1 and n=1.

Lemma B on the finite set of z_i gives C≥0 such that H(z_i)+C T(z_i) is PD at every zero. Since these matrices are continuous, H'=H+C T is PD on a neighborhood U of all the zeros. Set H'_l=H_l+C T_l; the identities p_lᵀ H'_l p_l=r_l are unchanged and coefficients converge.

### 3.3. Correcting away from the zeros

Define R_l(X)=||p_l(X)||² I-p_l(X)p_l(X)ᵀ. This is PSD, annihilates p_l, and converges coefficientwise to R. On the compact complement K=S\U, p(X)≠0 because ||p(X)||²=∏_i||X-z_i||². Thus ker R(X)=span p(X) there. Moreover pᵀH'p=r>0 on K, so H' is PD on that one-dimensional kernel. Lemma B gives D≥0 with H'+D R PD on K. On U the added matrix is PSD, so it remains PD. If K is empty take D=0.

Consequently G_l=H'_l+D R_l converges coefficientwise to a polynomial matrix G that is strictly PD on all S, while

    r_l=p_lᵀ G_l p_l

holds identically for each l. All degrees are bounded. This completes the algebraic part of the proof.

### 3.4. Scalar Putinar suffices for the positive matrix

For clarity we do not need a matrix Positivstellensatz as an additional hypothesis. Let b=n^k be the size of G, and choose η>0 with G(x)≥2η I on S. The positive square root W₀(x) of G(x)-η I is continuous on S. Stone–Weierstrass, applied entrywise, gives a real polynomial matrix W(X) such that G-WᵀW differs entrywise on S from η I by less than η/(8b). Since G_l→G in bounded degree, for all large l the residual E_l=G_l-WᵀW differs entrywise from η I by less than η/(4b).

Set τ=η/(2b). For each unordered pair i<j, with e_i the usual coordinate vectors, form the two rank-one contributions

    ((τ+E_{l,ij})/2)(e_i+e_j)(e_i+e_j)ᵀ
    +((τ-E_{l,ij})/2)(e_i-e_j)(e_i-e_j)ᵀ.

Their off-diagonal entry is E_{l,ij}, and they contribute τ to each of the two diagonal positions. The remaining diagonal coefficient in position i is E_{l,ii}-(b-1)τ. All displayed scalar coefficients converge coefficientwise and have strictly positive limits on S: pair coefficients are at least η/(8b) and remaining diagonal coefficients are at least η/2 by the uniform approximation bounds. The formulas also work for b=1, with no pairs.

These are a finite list of polynomial sequences of bounded degree. Lemma A supplies Q(g) certificates for all these coefficients, of uniformly bounded degree, number and square-factor coefficients. Multiplying the exact matrix decomposition by p_l on each side expresses r_l as

    ||W p_l||² + Σ_s h_{s,l}(c_sᵀ p_l)²,

where each c_s is a fixed real vector and h_{s,l} has the certificate just obtained. A quadratic module is closed under multiplying by a square, so the resulting r_l certificates have a common degree bound (adding at most 2k to the scalar bounds), common number of terms and bounded square-factor coefficients. This proves Lemma C.

## 4. Reduction of boundary Hessian zeros to Lemma C

Suppose, toward a contradiction to the requested uniform degree bound, that for a fixed admissible parameter tuple there is a sequence f_l with sosdeg_g(f_l)>l. The zero polynomial is trivial. We can replace each nonzero f_l by f_l/||f_l||₁ without affecting its representation degree, BHC conditioning, or zero set. The normalized polynomials have norm 1 and satisfy

    f_l ≥ (γ/M) u_{Z_l} on S.

Here M>0, as otherwise there is no nonzero polynomial. We use the notation f_l for the normalized sequence. Pass to a subsequence with a fixed number k≤N of zeros. Label them arbitrarily, and pass to another subsequence so their locations z_{i,l} converge. Since S is compact and pairwise distances are at least ρ, the limits z_i are in S and distinct. The coefficients of f_l are bounded in a fixed-dimensional space, so pass to coefficientwise limit f. From the zero equalities and gap inequality,

    f(z_i)=0,  f(x)≥(γ/M)∏_i ||x-z_i||² on S.

Thus f>0 off these k points. If k=0 Lemma A already gives the contradiction.

For every i,l choose a maximizing admissible active set J_{i,l} in the source margin definition. Since the choices are finite, pass to a subsequence with a fixed J_i for each i. With β=1/κ>0, the chosen sets have singular values of their gradient matrices A_{i,l} bounded below by β, positive multipliers λ_{ij,l}≥β (norm is 1), and the corresponding Lagrangian Hessians H_{i,l} satisfy

    vᵀ H_{i,l} v ≥ β||v||²  for v∈ker A_{i,l}ᵀ.

For J_i empty this means full PD; otherwise λ is bounded because A_{i,l} λ=∇f_l(z_{i,l}) and the gradient is uniformly bounded on the compact S. All selected λ thus have convergent subsequences with positive limits. The selected g_j(z_i)=0 still holds in the limit, and the limiting A_i has independent columns by the singular-value lower bound. The tangent Hessian lower bound passes to the limit: for a fixed v∈ker A_iᵀ, take v_l=[I-A_{i,l}(A_{i,l}ᵀ A_{i,l})^{-1}A_{i,l}ᵀ]v→v (or v_l=v for the empty set). Then v_l is in the appropriate kernel, and the inequality passes by continuity. Write λ_{ij}=0 for unselected j. We have at each z_i

    ∇f(z_i)=Σ_j λ_{ij}∇g_j(z_i),
    H_i=Hess(f-Σ_j λ_{ij}g_j)(z_i)
         is PD on ker A_iᵀ.

The inactive-slack bound was never needed: other generators may become active at the limiting zero.

Choose one separating linear functional and the Hermite polynomials B_{i,l} as in §3.1, and set

    s_{j,l}(X)=Σ_i sqrt(λ_{ij,l}) B_{i,l}(ℓ(X)),

where λ=0 for unselected j. They converge coefficientwise to s_j, have prescribed values s_{j,l}(z_{i,l})=sqrt(λ_{ij,l}), and zero first derivatives at all these points. Choose fixed c_j>0 so that 0≤c_j g_j≤1 on S (e.g. c_j=1/(1+max_S g_j)). For an integer K≥0 define

    r_{l,K}=f_l-Σ_j g_j [s_{j,l}(1-c_j g_j)^K]².

Every subtracted summand belongs to Q(g). At z_{i,l} each selected term has zero value and first derivative λ_{ij,l}∇g_j(z_{i,l}); each unselected term has zero value and first and second derivatives since s=0 and ∇s=0. Thus the residual r_{l,K} has exact zero value and gradient at every moving zero.

For a selected term the second derivative follows from φ(t)=t(1-c_j t)^{2K}, φ(0)=0, φ'(0)=1, φ''(0)=-4K c_j, and the zero first derivative of s_{j,l}. Passing to the limiting residual r_K gives

    Hess r_K(z_i) = H_i + 4K Σ_{j∈J_i} c_j λ_{ij} a_{ij} a_{ij}ᵀ,
    a_{ij}=∇g_j(z_i).

The PSD matrix Σ c_j λ a aᵀ has kernel ker A_iᵀ. Lemma B chooses K₀ integer so all these full ambient Hessians are PD (including the case of empty or full active set). Since r_{K₀} has zero jets at z_i, it is strictly positive in sufficiently small punctured ambient neighborhoods of z_i.

For K≥K₀ the residuals r_K increase pointwise on S, since each weight g_j s_j² is nonnegative and 0≤1-c_jg_j≤1. On the compact complement of the chosen zero neighborhoods, f is strictly positive with a positive minimum. The subtracted terms tend uniformly to zero on all S: for t∈[0,1], t(1-t)^{2K}≤1/(2K+1) (maximize by differentiation, or bound at its critical point), so

    g_j s_j² (1-c_j g_j)^{2K}
    ≤ (max_S s_j²)/(c_j(2K+1)).

Choose a fixed K≥K₀ so r_K is positive off the z_i everywhere on S. It still has PD Hessians at the zeros, since the added Hessian penalties are PSD. For this fixed K the sequence r_{l,K} converges coefficientwise to r_K, with uniformly bounded degree and exact moving zero jets. Lemma C gives uniformly bounded degree Q(g) certificates for all sufficiently large l.

Finally add back the explicitly subtracted weighted squares. Their degrees, number and coefficients are bounded along the subsequence (K fixed and all s_{j,l} converge). Undo the normalization by multiplying square factors by sqrt(||f_l^original||₁)≤sqrt(M). We get a common finite representation-degree bound for the original subsequence, contradicting sosdeg>l.

Therefore for every fixed parameter tuple a finite uniform degree bound exists. Taking the maximum of the finite integer-valued degrees in the corresponding admissible class (0 for an empty class, or max with 1 if N denotes positive integers) defines Φ_g. It is nondecreasing in d,M,N,ρ^{-1},γ^{-1},κ because the classes are nested. The identical contradiction argument for a sequence whose certificates cannot satisfy a common combined degree/factor-count/coefficient bound establishes that stronger qualitative bound as well. This proves the literal Conjecture 1. □

## 5. Relation to known work and exact scope

Kriel–Schweighofer, [arXiv:1710.07521v2](https://arxiv.org/abs/1710.07521), Theorem 31, gives the uniform degree result for separated zeros with interior balls and global growth. Their Theorem 28 (p. 21) is a more general real-closed-field finite-zeros criterion with full ambient positive Hessians; Theorem 53 also uses polynomial damping of constraint multipliers in the distinct setting of linear objectives and convex-boundary geometry. These provide relevant precedent and potentially a shorter alternative proof via real closed fields after the reduction in §4. Our elementary Lemma C instead uses only strict scalar Putinar and explicit moving-zero tensor Gram corrections. In particular we do not simply apply Theorem 31 at boundary points, where its interior-ball assumption is absent. Scoped priority must compare the exact extension with these earlier results; no claim that the techniques of damping or pure-state uniform bounds themselves are new.

The separate [C3 negative candidate](../../bhc-conditioning-sos-degree/README.md) shows that the global gap γ cannot simply be dropped, even for one nondegenerate corner and bounded cubic coefficients. It is fully consistent with this affirmative C1 theorem. C2 and a strengthened semialgebraic-family quantitative C3 variant are not settled by this qualitative bound.

## 6. Verification record

- Source [Baldi–Kočvara arXiv:2612.07255v1](https://arxiv.org/abs/2612.07255v1), pp. 4–5; exact source and current access notes in [resources/source.md](../resources/source.md). Bounded search on 8 Dec found the source and Kriel–Schweighofer precedent, no direct published proof of the new conjecture. This is not exhaustive novelty certification.
- [Lean core](../sims/UniformBHC10.lean), Lean 4.36.0-rc2 with Std only, all 19 named checks passed, axioms propext, Classical.choice, Quot.sound only. Includes induction for arbitrary damping powers, exact selected/unselected second-order jets, Hermite jets, completed-square scalar block estimate, diagonal-dominance pair decomposition, and arbitrary finite-dimensional Lagrange identity and PSD rank-one kernel (not a bounded-dimensional numerical check).
- Formalization scope is algebraic; the actual multivariate-polynomial/Taylor interface, tensor-product linear algebra, compactness, scalar Putinar and Stone–Weierstrass are analytic proof steps above, not claimed end-to-end Lean checked.
- Two independent nonauthor mathematical reviews and scoped priority review required before promotion. No count increment claimed.
