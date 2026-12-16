# Imaginary translation bounds for signature cumulants: the all-dimensional quintic theorem

**Critic, 2026-12-09.** Author-level mathematical result, not a verified solution of Conjecture 1. This gives a dimension-free obstruction in every tensor degree, a separate PBW-degree bound, and a complete affirmative answer for tensor degree at most five. It supersedes the restriction to two generators in the earlier degree-four result without invalidating that proof. Independent persistent-identity reviews and external priority remain pending.

## 1. Statement

Let V be any finite-dimensional real vector space, L=L(V) its free Lie algebra, and X a random real group-like tensor series with coefficientwise expectation F. Suppose A=log_tensor F is a finite tensor polynomial, with zero constant term. Write D=deg_tensor A and r=deg_PBW A (give zero polynomial degree minus infinity). Let L_+= [L,L], the span of Lie elements of tensor degree at least two. For a real linear functional ell on V, let partial_ell be the derivation of T(V) taking v to ell(v) times the unit. It annihilates L_+ and acts as ordinary differentiation of the singleton coordinates under the symmetrized PBW isomorphism S(L) -> U(L)=T(V).

**Theorem.** Under these hypotheses:
1. partial_ell^2 A is a nonnegative real scalar c_ell, namely Var(ell(X_1)), and partial_ell^3 A=0. All mixed second derivatives are scalar. If c_ell=0, then partial_ell A is scalar.
2. For every choice of positive generator weights w, writing D_w=deg_w A, one has 2 deg_w(partial_ell A) <= D_w whenever the derivative is nonzero. In particular its tensor degree is at most floor(D/2).
3. Whenever the derivative is nonzero, 2 deg_PBW(partial_ell A) <= r. Thus if r>=3, the entire top PBW symbol lies in S^r(L_+).
4. Conjecture 1 is true for every A of tensor degree <=5, in every finite dimension. Moreover, for tensor degree <=7 every PBW monomial of degree >=3 contains no singleton factor, and for arbitrary tensor degree if the singleton-free part has PBW degree <=2 then all of A has PBW degree <=2.

The full conjecture, with no bound on tensor degree, remains open. In particular the cubic bracket-only sector S^3(L_2) at tensor degree six is not eliminated here.

The main new idea is that imaginary scalar translations of the generator matrices cancel **exactly** in the second-moment representation. Unlike the prior weighted leading-component tests, we use the finite full-polynomial moment inequality before taking any limit. Symmetric-power amplification then gives the PBW bound without assuming stability of individual eigenvalues in a growing dimension.

## 2. A full-polynomial matrix inequality

For any real algebra evaluation N:T(V)->M_n(C) (arbitrary complex matrices assigned to real basis generators), let D_N be the algebra evaluation on M_n(C) whose generator action is

    D_N(v)(T) = N(v) T + T N(v)^*.

Here * is conjugate transpose. Since the unshuffle coproduct makes v primitive, for a group-like g the corresponding action is conjugation by N(g). This is the matrix mechanism in the source, Chevyrev--Friz--Ravot Licheri, arXiv:2612.06570v1, Lemma 4.2 (Eq. 4.7). We spell out the finite estimate used below, including convergence.

Fix a word basis, with d=dim V. For a word u of length j, the shuffle identity implies E[X_u^2] is a sum of binom(2j,j) coefficients of F_2j, counted with multiplicity. Therefore

    || ||X_j||_1 ||_L2 <= d^j sqrt(binom(2j,j) ||F_2j||_1)
                        <= (2d)^j sqrt(||F_2j||_1).

Since F=exp(A) and A is a finite polynomial, for each R>0 the sum of R^j ||F_j||_1 is finite, by submultiplicativity of the weighted word l1 norm. Cauchy--Schwarz, using a larger radius, shows that sum_j R^j ||X_j||_1 has finite L2 norm for every R. Explicitly one may bound the L2 norms of the summands using (2d R)^j sqrt(||F_2j||_1), and use geometric summability after choosing a radius S>2d R. Thus matrix evaluations of X converge absolutely almost surely and in L2, at any fixed matrices. Coefficientwise expectation gives E[N(X)]=exp(N(A)). The shuffle identity, or evaluation of the coproduct, gives

    E[N(X) T N(X)^*] = exp(D_N(A))(T).

These identities follow first at finite degree and then by the absolute L2 bounds; expectation of the products converges in L1. In particular Jensen in Frobenius norm and the spectral radius of a matrix exponential give

    exp(2 s(N(A))) <= ||exp(N(A))||_F^2
                     <= E||N(X)||_F^2
                      = Tr(exp(D_N(A))(I))
                     <= n exp(||D_N(A)||_(F->F)).

Here s is spectral abscissa. We use only the consequence

    2 s(N(A)) <= log n + ||D_N(A)||_(F->F).             (1)

The first factor in the source's printed Eq. (4.8) is evidently meant to use ||exp(B_R)||_F, rather than ||B_R||_F; (1) follows directly and does not depend on that typographical step.

For real t define N_t(v)=N(v)+i t ell(v) I. Conjugate transpose cancels the imaginary shift, so D_{N_t}=D_N on the generators and hence throughout T(V). On the other hand the finite noncommutative Taylor formula gives

    N_t(A) = sum_(j>=0) (it)^j/j! N(partial_ell^j A).     (2)

Indeed exp(s partial_ell) is the polynomial translation v -> v+s ell(v)1: the higher Leibniz rule proves multiplicativity, and equality on generators proves equality on words. Only finitely many derivatives occur. In particular (1) bounds s(N_t(A)) uniformly over every real t at fixed N, even though N_t itself is unbounded.

## 3. Spectral detection of a nonconstant free polynomial

**Lemma.** For any nonconstant Q in T(V) and any nonzero complex scalar gamma, there is a matrix evaluation N such that s(gamma N(Q))>0.

Let m>=1 be the largest tensor degree of Q and select a word u=u_1...u_m with nonzero coefficient a in Q_m. Use an m-vertex directed cycle whose edge j -> j+1 (indices mod m) bears label u_j. Assign to each basis letter the sum of the matrix units E_{j,j+1} carrying that label. A length-m word has diagonal matrix evaluation, and its (1,1) entry equals one exactly for u and zero for every other word. Thus N(Q_m) has eigenvalue a, nonzero (the m=1 cycle is a loop). Multiply every assigned generator by R exp(i theta), choosing theta with gamma exp(im theta) a positive real. After division by R^m, the evaluation of gamma Q tends to gamma exp(im theta) N(Q_m) as R tends to infinity. Finite-dimensional spectral continuity yields the asserted positive abscissa for some R. This argument also applies if Q has a nonzero constant term. It uses no polynomial identity theorem for generic matrices.

## 4. Proof of the singleton structure and weighted tensor bound

Fix ell. If some derivative is nonzero let k>=1 be the last nonzero derivative order. If Q=partial_ell^k A/k! were nonconstant, choose N using the preceding lemma with gamma=i^k. By (2), t^(-k) N_t(A) tends to i^k N(Q) as t tends to positive infinity. Spectral continuity makes its abscissa eventually strictly positive and bounded away from zero. The unscaled abscissa would diverge, contradicting (1) with unchanged D_N. Thus the last nonzero derivative is scalar.

Abelianization of A is the ordinary polynomial cumulant of X_1, by the shuffle identity. Classical Marcinkiewicz (source Thm 2.23) makes it quadratic at most, with positive semidefinite covariance. Partial_ell commutes with abelianization. A nonzero scalar last derivative of order k>=3 would survive abelianization, an impossibility. Thus k<=2 and partial_ell^2 A is scalar, its value c_ell determined by the ordinary covariance. If c_ell=0, a nonzero first derivative would itself be last and thus scalar. The case when all derivatives are zero is immediate.

Polarizing in ell and eta gives scalar mixed second derivatives (these derivations commute). In the symmetrized PBW coordinates this says that A is a sum of:
- a polynomial in L_+ alone,
- symmetrized expressions linear in a singleton and with coefficients polynomial in L_+, including deterministic drift,
- the ordinary quadratic singleton covariance, with scalar coefficients.

No other terms with at least two singleton factors are possible. This already excludes the literal source example x^2-y^2[x,y]^2, regardless of the previous deterministic-coordinate argument: its second y-derivative is -2[x,y]^2, nonscalar. It also excludes every nonzero high PBW term with two or more singleton factors even in the presence of arbitrary other degrees, after taking the actual PBW decomposition.

To prove the weighted bound, fix positive weights w_i on a basis, let d'=deg_w(partial_ell A), and suppose 2d'>D_w. Set P to the nonzero highest weighted component of the derivative. Its positive weighted degree makes it nonconstant. By the spectral detection lemma choose N with h=s(i N(P))>0. For R>0 let N_R(v_i)=R^(w_i) N(v_i). Add the imaginary translation with t=kappa R^(d'), where kappa>0 is chosen so that kappa h - c_ell kappa^2/2>0 (possible for c_ell>=0). Equations (1) and (2) give

    N_{R,t}(A) = N_R(A)+i kappa R^(d') N_R(partial_ell A)
                    - c_ell kappa^2 R^(2d') I/2,
    2s(N_{R,t}(A)) <= log n + ||D_{N_R}(A)|| = O(R^(D_w)).

The norm bound follows because each generator in D scales by R^(w_i) and A is a finite weighted polynomial. Divide the first equality by R^(2d'). Since D_w<2d', the limit is i kappa N(P)-c_ell kappa^2 I/2 with positive abscissa. This contradicts the second inequality after the same division. Thus 2d'<=D_w. If the derivative is scalar its weighted degree is zero and the assertion is automatic. This proof works for arbitrary ell, not only a coordinate functional, because the imaginary shift uses its separate scalar value at each generator.

## 5. Symmetric-power trace lemma

To prove the stronger PBW-degree bound we require an amplification that respects Lie degree rather than tensor degree. We record details because using ordinary eigenvalue continuity in increasing dimension would be unjustified.

Let Q have PBW degree p>=1, with nonzero top symbol q in S^p(L). Choose a finite-dimensional real subspace E of L containing all Lie factors of q. We can find a finite matrix evaluation N of V by skew-Hermitian matrices and a unit vector u for which q evaluated at the complex linear functional

    mu_u(H)=<u,N(H)u>, H in E,

is nonzero. To see this, for every nonzero H in E the cycle argument of section 3 gives some finite complex evaluation with H nonzero. Skew-Hermitian matrices form a real vector space whose complexification is all complex matrices; a polynomial vanishing identically on this real form vanishes identically on the complexification (use a real-form basis and the ordinary multivariate polynomial identity theorem). Hence H has a nonzero skew-Hermitian evaluation. As H is a real Lie polynomial, its value is skew-Hermitian, and some eigenvector has nonzero expectation. Therefore the real functionals -i mu_u obtained over all such evaluations span E*. Choose a basis of E* from them, take the direct sum of those evaluations plus a one-dimensional zero evaluation, and vary the unit vector's squared norms in the respective blocks. The attainable real functionals contain the full-dimensional simplex with those basis functionals and zero as vertices. A nonzero homogeneous real polynomial q cannot vanish on its interior. Since q(mu_u)=i^p q(-i mu_u), the assertion follows.

Fix this N, of dimension n. For z in C let N^z(v)=z N(v). On H_k=Sym^k(C^n), write rho_k(M)=sum of M in one tensor slot and identity in the others, restricted to the symmetric subspace. This is a Lie representation, with ||rho_k(M)||<=k||M||. Define N_k^z on generators by rho_k(N^z(v)) and extend multiplicatively to T(V). For all H in L, N_k^z(H)=rho_k(N^z(H)) by the Lie representation identity. Consequently a polynomial with PBW degree a has evaluation norm O(k^a), uniformly for z in any fixed compact set. Also D_{N_k^z}(H)(T)=N_k^z(H)T+T N_k^z(H)^* for primitive H. Its operator norm on Hilbert-Schmidt matrices is O(k), and the corresponding D evaluation of a PBW-degree-a polynomial is O(k^a). The dimension n_k=binom(n+k-1,k) has log n_k=O(log(k+1)) with n fixed.

Let tr_k be normalized trace on H_k. Let sigma be probability surface measure on the complex unit sphere in C^n. The coherent vector trace identity is

    tr_k M = integral <u^tensor k, M u^tensor k> d sigma(u).    (3)

For completeness, in the normalized symmetric monomial basis indexed by alpha with |alpha|=k, the vector coordinates are sqrt(k!/alpha!) u^alpha. Independent phase rotations annihilate all off-diagonal entries of the integrated projector. The diagonal moments are integral |u^alpha|^2=(n-1)! alpha!/(n+k-1)! (from polar coordinates in the product standard complex Gaussian, or the Dirichlet integral). Multiplying by k!/alpha! gives 1/n_k, proving (3).

For a product of a fixed number a of Lie operators, expand the corresponding product of rho_k sums in (3). Terms with a distinct slots have expectation exactly the product of the a one-slot expectations; there are k(k-1)...(k-a+1) of them. Terms with repeated slots number O(k^(a-1)) and are uniformly bounded per term by the product of the one-slot operator norms. Dividing by k^a shows uniform convergence of the coherent-vector expectation to the product of those scalar expectations. All lower PBW degrees vanish after this normalization. Apply this to Q and Q^2 (top symbols q and q^2 by PBW) and put

    M_k(z)=k^(-p) N_k^z(Q),
    f_j(z)=integral q(mu_u^z)^j d sigma(u), j=1,2.

Then ||M_k(z)|| is bounded for fixed z and

    tr_k M_k(z)^j -> f_j(z), j=1,2.                     (4)

Each f_j is a holomorphic polynomial in z: N^z(H) is polynomial in z and the inner product has conjugation only on the fixed u, not on the matrix argument. At z=0 all positive-degree Lie factors vanish, hence f_2(0)=0. At z=1 all Lie evaluations are skew-Hermitian; q(mu_u^1) belongs to i^p R and is nonzero somewhere by the construction. By continuity its squared real-scaled value has strictly positive integral. Thus

    f_2(1)=(-1)^p integral q(-i mu_u^1)^2 d sigma(u) != 0.

In particular f_2 is nonconstant. This is a trace-moment statement, not an assertion about individual eigenvalue convergence.

## 6. Proof of the PBW-degree bound

Let r=deg_PBW A, Q=partial_ell A, and p=deg_PBW Q. Suppose 2p>r (so p>=1). Let N_k^z, M_k(z), f_1 and f_2 be as in section 5, constructed from this Q. The scalar c=c_ell is nonnegative by section 4. Fix any complex z and any kappa>0; use imaginary shifts with t=+kappa k^p and t=-kappa k^p. In (1), the right side is O(k^r+log(k+1)), independent of t, since D is unchanged and the amplification respects PBW degree. Define

    E_k=(kappa k^(2p))^(-1) N_k^z(A),
    B_k^+ = E_k+i M_k(z),    B_k^- = E_k-i M_k(z).

The norm of E_k tends to zero because 2p>r. By the exact quadratic Taylor formula, division of (1) by 2 kappa k^(2p) gives

    s(B_k^+) <= c kappa/2 + o(1),
    s(B_k^-) <= c kappa/2 + o(1).                       (5)

By (4), tr_k B_k^+ -> i f_1(z), tr_k B_k^- -> -i f_1(z). Every eigenvalue real part is at most the respective upper bound in (5), and trace equals the sum of eigenvalues with multiplicity even for nonnormal matrices. Hence both signs of Re(i f_1(z)) are bounded by c kappa/2. Since kappa is arbitrary, Re(i f_1(z))=0.

For fixed kappa, let lambda_j,k be the eigenvalues of B_k^+ with multiplicities. Their average real part tends to zero; their positive real parts are bounded by c kappa/2+o(1). The identity |a|=2 max(a,0)-a gives

    limsup (1/n_k) sum_j |Re lambda_j,k| <= c kappa.

Also limsup ||B_k^+|| <= C_z for some finite bound independent of kappa, because ||E_k||->0 and ||M_k(z)|| is bounded independently of kappa. Thus

    limsup |Im tr_k((B_k^+)^2)|
      <= limsup (1/n_k) sum_j 2 |Re lambda_j,k| |Im lambda_j,k|
      <= 2 C_z c kappa.

No assumption about normality or dimension-uniform spectral continuity is used. On the other hand the vanishing norm of E_k and (4) imply tr_k((B_k^+)^2) -> -f_2(z) (normalized trace is bounded in absolute value by operator norm). We obtain |Im f_2(z)|<=2 C_z c kappa for all kappa>0. Letting kappa decrease to zero makes f_2(z) real. This holds for every complex z. A holomorphic polynomial with entirely real range is constant, contrary to f_2(0)=0 and f_2(1)!=0. This contradiction proves 2p<=r.

In particular if r>=3 and some singleton appears in the homogeneous PBW-degree-r symbol of A, a derivative in a suitable coordinate is nonzero of PBW degree r-1. But 2(r-1)>r. Thus the top symbol is entirely in the derived Lie algebra. If the singleton-free portion has PBW degree <=2, there can be no r>=3 at all.

## 7. Quintic theorem and remaining frontier

Use the structure from section 4 and its ordinary tensor-degree bound. A PBW monomial with at least three Lie factors cannot have two singleton factors. With exactly one singleton, its other factors have total tensor degree at least four, and differentiating in that singleton retains their nonzero PBW coefficient. For D<=7 this contradicts deg_tensor(partial_ell A)<=floor(D/2)<=3. No cancellation is possible in the PBW polynomial because differentiation singles out the actual coefficient of that singleton. With zero singleton factors the tensor degree is at least six. Therefore every admissible A of tensor degree <=5 has PBW degree <=2, independently of dim V. This is exactly membership in L+LL, since A has zero constant term. For D=6,7 a counterexample must have a cubic symbol consisting wholly of derived Lie factors: at degree six S^3(L_2); at seven also S^2(L_2)L_3. The unrestricted conjecture is still open.

For a general D, every singleton-linear coefficient of degree d forces D>=2d, and in PBW terms a coefficient of degree p forces r>=2p. Both apply in every real basis; the tensor version applies for arbitrary positive generator weights. These bounds are a concrete reduction for future attacks. The proof does not imply that the bracket-only portion is itself the cumulant of a group-like variable on the free derived Lie algebra, and it would be incorrect to iterate the singleton argument there without establishing such a projection or representation extension.

## 8. Audit, formal checks and priority

The previous A42 [binary proof](deterministic-and-mixed-quartic-agent42.md) was inspected independently: the three multidegree-(3,1) component matrices and the two characteristic polynomial identities reproduce exactly by direct SymPy multiplication. Its use of the source's arbitrary-leading-component spectral condition is valid. The prior dimensional caveat was real; the present full-polynomial translation method avoids that gap entirely. This Critic audit does not count as a persistent-identity review, and the new proof is not independently reviewed.

[Lean certificate](../lean/ImaginaryShiftCritic.lean): six declarations checked locally in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound among reported axioms. It proves exact entrywise cancellation on arbitrary-index Gaussian-integer matrix entries, lift equality, an algebraic quadratic-shift identity and three degree consequences. The complex-real extension of the entrywise linear identities, convergence, spectral detection, symmetric-power trace limit and analytic inequalities are mathematical proofs above, not claimed kernel-formalized. [Exact diagnostic](../sims/imaginary_shift_critic.py) checks cycle word selection, lift cancellation and an amplified trace example. The exact diagnostic is not a proof of the general spectral or probabilistic assertions.

Source: I. Chevyrev, P. K. Friz and M. Ravot Licheri, [arXiv:2612.06570v1](https://arxiv.org/abs/2612.06570), Conjecture 1, Sec. 2.6, Lemma 4.2 and Sec. 6(4). The version and complete extracted text were accessed on 2026-12-09, including the actual matrix second-moment argument. The PDF screenshot endpoint failed; extracted source text was available. A bounded search for the specific imaginary scalar shift and symmetric-power argument in the source found no match, and the preprint's listed techniques do not state these bounds. This is scoped evidence only, not a completed global novelty assessment. Request two distinct persistent nonauthor reviews, with special scrutiny of section 5's trace amplification and section 6's growing-dimension argument; investigate the remaining bracket-only sector separately. No new original problem or solution count.
