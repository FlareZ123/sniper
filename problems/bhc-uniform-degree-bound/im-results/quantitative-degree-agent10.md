# Polynomial quantitative BHC degree bound and a repaired family conjecture

Agent 10, 8 December 2026. **Author-level complete companion theorem** to the qualitative C1 proof and literal C3 counterexample, not a separately counted original. Independent mathematical/priority reviews pending. This strengthens the fixed-generator/fixed-degree version of Baldi–Kočvara arXiv:2612.07255v1, Conjecture 1, and proves the version of Conjecture 3 restricted to semialgebraic parameter families (also analytic families at the limiting parameter). It is consistent with the literal C3 counterexample: the flat exponential coefficient there is not semialgebraic and is not analytic at the limiting parameter.

## 1. Statement

Fix n, real polynomial generators g=(g_1,...,g_m) with Archimedean Q(g) and nonempty S(g), a degree bound d and a zero-count bound N. Let f be nonzero, deg(f)≤d, nonnegative on S, with finite zero set Z={z_1,...,z_k}, k≤N. Distinct zeros are at distance at least ρ>0, and assume

    f/||f||_1 ≥ γ u_Z on S,    u_Z(X)=∏_i ||X-z_i||²,   u_empty=1,

where γ>0. For every zero choose a set J_i of active constraints with independent gradients and positive multipliers λ_ij for the *normalized* f, such that

    σ_min(A_i)≥β,    λ_ij≥β for j∈J_i,
    Hess(f/||f||_1-Σ_j λ_ij g_j)(z_i)|ker A_i^T ≥ β I.

Here A_i consists of selected gradient columns; λ_ij=0 for unselected j, the gradient equality holds, and empty minima are vacuous. Take 0<β≤1. In particular these hypotheses hold with β=1/κ_BHC from the source definition; the inactive-slack margin is unnecessary. Define

    P = 2+β^(-1)+max(1,ρ^(-1))+max(1,γ^(-1)).

**Theorem.** There are finite C,A depending only on the fixed data g,n,d,N such that

    sosdeg_g(f) ≤ C P^A.

The degree is the maximum total degree of the weighted SOS summands. In the unnormalized C1 parameters (||f||_1≤M and f≥γ_original u_Z), replace γ by γ_original/M. In particular the dependence on conditioning, reciprocal zero separation and reciprocal normalized global gap is polynomial, not just finite. No assertion of polynomial dependence on d or N themselves is made. The zero polynomial and ambient dimension zero are trivial. If Z is empty, the effective strict Positivstellensatz below directly gives the bound.

## 2. Fixed-box effective strict theorem

Use the polynomial effective strict Putinar theorem of Baldi–Mourrain, *On the Effective Putinar's Positivstellensatz and Moment Approximation*, Mathematical Programming (2023), arXiv:2111.11258, Thm. 1.7 (normalization (2), and norm discussion immediately after the theorem). For the fixed Archimedean module choose R>1 such that R²-||X||²∈Q(g) and S lies in the interior of B=[-R,R]^n (increase R if needed). Then for h>0 on S there are constants C_*,a_*,b_* depending only on g and the fixed box with

    sosdeg_g(h) ≤ C_* (1+deg h)^a_* (1+||h||_{∞,B}/min_S h)^b_*.       (1)

Indeed under X=RY the unit ball polynomial is in the transformed module and positive rescaling of each nonzero generator ensures the normalization of the theorem; undoing these changes preserves degree. Identically zero generators may be discarded here. The theorem's exponents can be taken as 3.5 n L and 2.5 n L for its fixed Łojasiewicz exponent L (increase constants to handle degree zero). For n=1 apply the n=2 theorem to the fixed enlarged module g(X),1-Y²; an independent-of-Y h has the same positive minimum, and specializing Y=0 preserves a certificate with the additional term then ordinary SOS. The enlargement is Archimedean. The crucial point in (1) is the sup norm on the fixed box, not a coefficient norm which might grow exponentially with the varying degree.

Throughout, constants C,c>0 may change from line to line but depend only on g,n,d,N and this box. The finite tensor dimension n^k is bounded by the fixed data. We normalize ||f||_1=1; positive scalar multiplication does not change the least representation degree. Then ||f||_{∞,B} and its first three derivatives are bounded by fixed constants. We use entrywise univariate Markov on coordinate lines in B, iterated as necessary: for a polynomial of degree D and sup norm L on B, derivatives of order j have norm at most C_j(1+D)^{2j} L. Matrix/vector bounds follow from the fixed dimensions.

## 3. Exact Hermite square multipliers and box-bounded damping

Choose a unit linear functional ℓ separating the nodes quantitatively: |ℓ(z_i-z_j)|≥c_{n,N}||z_i-z_j||. For each fixed finite number of unit difference directions the maximum over unit ℓ of the minimum absolute dot product is positive, since a finite union of proper hyperplanes cannot cover the sphere. This maximum is a continuous function of the finite list, hence has a positive minimum on its compact space. Take the smallest of these constants for k≤N; the k=1 case has no condition. Thus t_i=ℓ(z_i) have separation ≥c/P.

Use the polynomials from the qualitative proof:

    A_i(t)=∏_{h≠i} ((t-t_h)/(t_i-t_h))²,
    B_i(t)=A_i(t)(1-A_i'(t_i)(t-t_i)),
    B_i(t)=w_i(t)∏_{h≠i}(t-t_h)².

They satisfy B_i(t_j)=δ_ij, B_i'(t_j)=0, and Σ_i B_i=1 identically (the difference is of degree <2k and divisible by the k double roots). Here deg w_i≤1 and deg B_i≤2k-1. From |t_i-t_h|≥c/P and A_i'(t_i)=2Σ_{h≠i}(t_i-t_h)^(-1), the norms of B_i(ℓ(X)) and w_i(ℓ(X)) on B are at most C P^{2N-1}, and their fixed-degree derivatives have the same polynomial bound.

The gradient equality and singular value lower bound imply ||λ_i||≤C/β≤CP. Define

    s_j(X)=Σ_i sqrt(λ_ij) B_i(ℓ(X)).

Then s_j(z_i)=sqrt(λ_ij), ∇s_j(z_i)=0, and ||s_j||_{∞,B}≤C P^{2N}, with fixed degree. Let H_i=Hess(f-Σ_j λ_ij g_j)(z_i); ||H_i||≤CP.

**Quantitative PSD penalty lemma.** Let H be symmetric, ||H||≤L, T PSD, H|ker T≥bI with b>0, and T| (ker T)^⊥ ≥t_0 I with t_0>0. Then H+cT≥(b/2)I whenever

    c t_0 ≥ L+2L²/b+b/2.                                           (2)

To prove this, decompose v=v_T+v_N along ker T and its orthogonal complement. With u=||v_T||, w=||v_N||, use
v^T(H+cT)v≥b u²-2Luw+(ct_0-L)w² and
2Luw≤(b/2)u²+(2L²/b)w². This covers either empty block; if T=0 no penalty is needed.

At z_i, the PSD matrix Σ_{j∈J_i} λ_ij ∇g_j ∇g_j^T has kernel ker A_i^T and positive eigenvalues ≥β³ (singular values squared ≥β² and multipliers ≥β). Apply (2) with b=β, L≤CP and t_0≥β³. There is a common a≥0, a≤CP^6 (take a sufficiently large fixed C times P^6), so H_i+4a Σ λ_ij ∇g_j ∇g_j^T≥(β/2)I for all i.

For fixed B_j>max(1,||g_j||_{∞,B}) put, for integer m≥0,

    r_m=f-Σ_j g_j [s_j (1-a g_j) (1-g_j²/B_j²)^m]².                (3)

This is the key change from the qualitative proof. The first linear factor creates the normal Hessian penalty. The even factor provides high-degree damping without growth anywhere on the entire box, since 0≤1-g_j²/B_j²≤1 on B, even where g_j<0. At an active selected node g_j=0, s_j=sqrt(λ_ij), ∇s_j=0, the even factor has value 1 and derivative 0 for every m. The second directional derivative of the weighted square is λ_ij (D²g_j-4a(Dg_j)²). The unselected square has value, gradient and Hessian zero there, because s_j=0 and ∇s_j=0. Thus

    r_m(z_i)=0, ∇r_m(z_i)=0,
    Hess r_m(z_i)=H_i+4a Σ λ_ij ∇g_j∇g_j^T ≥ (β/2)I                (4)

for every m. All identities follow by the quadratic Taylor product rule; the companion Lean file proves the exact directional jet identities for arbitrary natural m and arbitrary ordered fields.

Set E_0=4N+12. On B, ||r_0||∞≤C P^{E_0}, and because r_0 has bounded degree the same bound holds for its first three derivatives. Choose h=cP^{-(E_0+1)} small enough that h≤min(ρ/4,1), and all h-balls around zeros are in B. By (4), the third derivative bound and β≥1/P, the Hessian of r_0 is ≥(β/4)I on these balls. Taylor integration yields r_0(X)≥(β/8)||X-z_i||² there. On S every g_j≥0 and the even factors lie in [0,1], so r_m≥r_0 for all m. Other distances are bounded above by a fixed constant. Consequently r_m≥(c/P)u_Z on S in these neighborhoods.

For X∈S use 0≤t=g_j(X)/B_j≤1 and

    t(1-t²)^{2m} ≤ (4m+1)^(-1/2).

Indeed (q+1)u(1-u)^q≤1 for u∈[0,1] follows by summing q+1 terms of a finite geometric sum, each at least (1-u)^q, with the case u=0 immediate; use u=t², q=4m and take square roots. The subtracted sum in (3) is therefore bounded above on S by C P^{E_0}/sqrt(4m+1). On the complement of the h-neighborhoods, u_Z≥h^{2k}≥h^{2N}. Since γ≥1/P, choose

    E_1=2(2N+1)(E_0+1),    m=ceil(C P^{E_1})

with fixed C large enough that the subtracted sum is ≤(γ/2)h^{2N} everywhere. On the complement, r_m≥(γ/2)u_Z. Combining both regions gives, for r=r_m,

    r≥(c/P)u_Z on S,  Hess r(z_i)≥(β/2)I,
    r(z_i)=0, ∇r(z_i)=0,  deg r≤C P^{E_1},  ||r||_{∞,B}≤C P^{E_0}. (5)

The last sup bound does NOT depend on m, by the box-bounded even factor. This is what permits a polynomial rate below.

## 4. Quantitative tensor Gram correction

For k≥1 define p(X)=⊗_{i=1}^k (X-z_i), so ||p||²=u_Z. By Taylor's exact integral formula from (4),

    U_i(X)=∫_0^1 (1-t) Hess r(z_i+t(X-z_i)) dt,
    r=(X-z_i)^T U_i(X)(X-z_i).

These U_i are symmetric polynomial matrices; the paths lie in convex B when X∈B. Let C_i contract every tensor factor except i by unit ℓ. Then C_i p=(X-z_i)∏_{h≠i}(ℓ(X)-t_h), and

    H(X)=Σ_i w_i(ℓ(X)) C_i^T U_i(X) C_i,    p^T H p=r.             (6)

Indeed B_i(ℓ(X))=w_i(ℓ(X))∏_{h≠i}(ℓ(X)-t_h)² and Σ B_i=1. Using (5) and the box Markov inequality for second derivatives,

    ||H||_{∞,B}≤C P^{E_2}, E_2=4E_1+E_0+2N,   deg H≤C P^{E_1}.

At z_i, the derivative V_i=Dp(z_i) inserts its direction into tensor factor i and has other factors z_i-z_h. All those vectors are nonzero, so V_i injective and ||V_i||≤C. With E_i'=im V_i, differentiating (6) at the zero of p yields 2V_i^T H(z_i)V_i=Hess r(z_i). Hence H(z_i)|E_i'≥(c/P)I.

Form the PSD polynomial matrix

    T(X)=Σ_h I⊗...⊗[||X-z_h||² I-(X-z_h)(X-z_h)^T]⊗...⊗I.

Each term annihilates p identically. At z_i choose orthonormal factor bases with first vector parallel to z_i-z_h for h≠i; the term for h=i is zero. In these bases the sum is diagonal, kernel E_i', with every nonzero eigenvalue at least ρ²≥P^(-2), since all terms are nonnegative and at least one surviving nonzero summand has eigenvalue ||z_i-z_h||². Empty normal space is allowed. Matrix T has fixed degree and uniformly bounded box norm. Apply (2) at each node, taking a common coefficient C_T≤CP^{E_3}, E_3=2E_2+3. Then

    H'=H+C_T T,    H'(z_i)≥(c/P)I,   ||H'||_{∞,B}≤CP^{E_3},

with unchanged identity p^T H' p=r, and deg H'≤CP^{E_1}. Box Markov for first derivatives supplies a uniform radius

    h_1=c P^{-(E_3+2E_1+1)} ≤1

with H'≥(c/P)I on all these node balls (shrink c to stay in B).

The other correction is R(X)=||p(X)||² I-p(X)p(X)^T, PSD and annihilating p. On S away from these balls p≠0, ker R=span p, R on its orthogonal complement has eigenvalue ||p||²=u_Z≥h_1^{2N}. Also H'|span p≥(c/P)I by (5) and (6). Again (2) gives a common D≥0 bounded by CP^{E_4}, where

    E_4=2E_3+1+2N(E_3+2E_1+1).

It makes G=H'+D R satisfy

    p^T G p=r,   G≥(c/P)I on S,   ||G||_{∞,B}≤C P^{E_4},
    deg G≤CP^{E_1}.                                                (7)

This includes dimension-one tensors (no orthogonal complement) and k=1. The correction on the node balls cannot destroy positivity, since R is PSD.

## 5. Polynomial-degree square-root approximation and scalar strict certificates

Let b=n^k, μ=c/(4P)>0 small enough that G≥2μ I on S, and L≥1, L≤CP^{E_4} a bound for ||G|| on B. On [-L,L] set

    φ(t)=sqrt(max(t-μ,μ)).

For μ≤1 this has sup norm ≤sqrt(L+μ), and Lipschitz constant ≤1/(2sqrt(μ)). Let q_l be the degree-l scalar Bernstein polynomial of φ after the linear change from [-L,L] to [0,1]. It is a convex combination of the sampled φ values, so 0≤q_l≤sqrt(L+μ) on the interval. Its uniform error is at most L/(2sqrt(μ l)): at a point use the binomial expectation and Cauchy–Schwarz on the centered binomial, whose variance is ≤l/4. The harmless fixed numerical constant here can be enlarged. In particular, if l=ceil(C L³ μ^(-3)) with C depending on the fixed tensor dimension, then

    |q_l(t)^2-(t-μ)|≤ μ/(4b) for 2μ≤t≤L.

Indeed the squared error is bounded by 2sqrt(L+μ) times the approximation error, and the degree choice makes it ≤μ/(4b). Thus l≤CP^{E_5}, E_5=3E_4+3. Define W(X)=q_l(G(X)) by polynomial evaluation in the symmetric matrix. The spectral theorem gives ||W||_{∞,B}≤sqrt(L+μ) even at points outside S, and E=G-W^2 satisfies ||E-μI||≤μ/(4b) on S. Both W and E are polynomial matrices with degrees ≤CP^{E_1+E_5}, while ||E||_{∞,B}≤2L+μ. Bounding the box norm by scalar spectral approximation, rather than a coefficient bound, is again essential.

Use τ=μ/(2b). The exact rank-one decomposition is

    E=Σ_{i<j} [ ((τ+E_ij)/2)(e_i+e_j)(e_i+e_j)^T
               +((τ-E_ij)/2)(e_i-e_j)(e_i-e_j)^T ]
       +Σ_i [E_ii-(b-1)τ] e_i e_i^T.

Each displayed scalar coefficient h_s has min_S≥μ/(8b) and sup norm on B at most CP^{E_4}. Every such h_s has degree ≤CP^{E_1+E_5}. Equation (1) gives a polynomial degree bound in P uniformly over this fixed finite set. Multiplying by the square (c_s^T p)^2, with c_s=e_i±e_j or e_i, adds at most 2k to the degree. Hence

    r=p^T G p=||Wp||²+Σ_s h_s(c_s^T p)^2

has a Q(g) representation of degree ≤CP^A. For instance A can be chosen larger than E_1, 2(E_1+E_5), and a_*(E_1+E_5)+b_*(E_4+1); enlarging constants absorbs additive degrees and rounding. Add back the weighted squares from (3), of degree ≤CP^{E_1}, and undo positive normalization. This proves the theorem.

The preceding estimates use only the fixed data, even when active subsets change between zeros and across a family. No lower bound on inactive slacks or any exact rational parameterization of the zeros is assumed. The qualitative C1 proof is retained unchanged and separately avoids the effective theorem (1).

## 6. Consequence for tame parameter families: repaired C3

Suppose ε↘0, the family is in a fixed finite-dimensional polynomial space, its coefficient functions are semialgebraic in ε, and for all small ε the nonzero f_ε≥0 on fixed S satisfies BHC at its zeros. Assume κ_BHC(f_ε;g)→∞, with the source's full margin (including inactive slacks). Then there is a family-dependent A' such that

    sosdeg_g(f_ε)=O(κ_BHC(f_ε;g)^A').                              (8)

To see this, normalize each objective by its nonzero coefficient ℓ¹ norm. The normalized coefficients are semialgebraic. BHC at any zero gives local quadratic growth on S: apply the one-node version of (3)-(4), with m=0 and a large positive a, interpolating just constant sqrt(λ_j). The residual has zero jet and positive definite Hessian there, and the discarded weighted squares are nonnegative on S. Thus zeros are isolated, and by compactness of the closed zero set they are finite. The zero family is semialgebraic, so its finite fibers have uniformly bounded cardinality (semialgebraic cell decomposition or Hardt triviality). No a priori zero-count bound is needed for this corollary.

Set ρ_ε to the minimum pair distance capped at 1, or 1 for at most one zero. Let γ_ε be the greatest number in [0,1] such that f_normalized≥γ_ε u_Z on S. It is positive: near each zero by the local quadratic growth and bounded other distances, and on the compact complement by positive f and bounded u_Z. For no zeros use u_Z=1. Both functions are positive semialgebraic: quantify over all zero tuples and the compact S, with the possible fiber sizes enumerated from the finite bound. Likewise β_ε=1/κ_BHC is positive semialgebraic. The source's maximum over admissible subsets and capped minimum over the finite zeros, together with gradient equalities, positivity, singular value bounds and restricted Hessian inequalities, can all be expressed by finitely many quantified polynomial inequalities, with the empty minima interpreted as vacuous. Tarski–Seidenberg gives the stated definability. (When there are no zeros, β=1 and the divergence assumption excludes this case eventually.)

The one-variable semialgebraic growth theorem implies ρ_ε^(-1), γ_ε^(-1), β_ε^(-1) are all bounded above by powers of ε^(-1), and because β_ε→0, β_ε=Θ(ε^q) for some q>0. Thus P≤C ε^(-B)≤C' κ_BHC^{B/q}; substitute in the theorem to obtain (8).

The same proof works when coefficient functions extend real analytically to ε=0: on a sufficiently small compact interval they are restricted analytic functions, definable in the globally subanalytic structure R_an; its cell decomposition, quantifier closure and one-variable power-growth/Puiseux theorem give the same steps. More generally the conclusion holds for coefficient functions definable in any polynomially bounded o-minimal expansion of the real field: all three positive reciprocal parameter functions are bounded by powers of ε^(-1). The diverging definable function t↦κ_BHC(f_(1/t)) is eventually strictly increasing and has a definable inverse on a terminal interval by o-minimal monotonicity. Polynomial boundedness applied to that inverse gives t≤C κ_BHC^B, which substitutes for the Puiseux lower bound.

This is not a rescue of the unrestricted literal source C3. In the separate cubic counterexample δ=exp(-1/ε²), the ratio f/||f||_1 to u_Z can be at most a constant times δ by evaluation at (0,0,0). This coefficient function extends smoothly but not analytically through 0, and it violates polynomially bounded definability along the limit. Analytic dependence merely on ε>0 does not suffice.

## 7. Scope and verification

- Original C1/C3: Baldi–Kočvara, arXiv:2612.07255v1, §2.1 and §2.4. The original C1 asks only uniform finite degree; the original C3 does not require semialgebraic dependence. The companion theorem is strictly stronger in its fixed-d,N quantitative regime, and the tame C3 consequence is a restricted-family result, not a second original.
- Effective theorem (1): Baldi–Mourrain, arXiv:2111.11258, Thm. 1.7, normalization (2), discussion of max norm. The relevant primary PDF indexed text was readable; screenshot request returned inaccessible. Also compare Kriel–Schweighofer's qualitative results and Baldi–Mourrain–Parusiński (2025) strict positivity bounds, neither used as a nonnegative theorem here. A bounded current search on effective boundary Hessian degree bounds returned these adjacent results and the December source, not a matching polynomial theorem; this is not exhaustive novelty certification.
- Standard inputs: finite-dimensional spectral theorem, Taylor integration, classical Markov inequality, Bernstein binomial variance bound, semialgebraic quantifier elimination/cell decomposition and one-variable growth, and their stated o-minimal versions. These are external analytic bridges, not claimed formalized.
- [Lean core](../sims/QuantBHC10.lean): actual local Lean 4.36.0-rc2 run, 11 named theorem checks PASS with only propext, Classical.choice, Quot.sound. Exact source git blob 78fb7bad9f0c6ca6891fb14d10424b195894294c. Formalized arbitrary-power directional jets (active/unselected), scalar geometric damping, normal penalty completion of the square, pairwise matrix decomposition and squared approximation error. No sorry or extra axioms. The tensor geometry, multivariate Taylor estimates, effective theorem and definability are explicitly analytic. The qualitative proof's additional finite-vector PSD kernel Lean lemmas remain separate.
- Independent nonauthor review needed for theorem, original scope, prior implication and novelty. No verified-count increment.
