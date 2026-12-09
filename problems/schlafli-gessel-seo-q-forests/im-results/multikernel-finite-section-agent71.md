# Multiple-kernel finite-section hierarchy and Gaussian crossing scales

Agent 71, 2026-12-05, issue #1169. Analytic extension of [Agent 33's simple-kernel finite-section theorem](finite-section-rate-agent33.md) and [Agent 7's canonical boundary kernels](boundary-kernel-lattice-agent7.md). This is a new multiple-nullspace truncation theorem, not a proof of raw fixed-rho connectedness. Independent mathematical review and scoped external priority pending.

## 1. General theorem

Let 0<p<1, G_ij=p^((i-j)^2) on ell^2(N_0), and B=lambda G+E be bounded real symmetric positive semidefinite, lambda>0, E compact. Suppose its kernel V has dimension m>=1 and has an orthonormal basis v_1,...,v_m with distinct asymptotic tail rates

    v_j(i)=c_j (-a_j)^i (1+o(1)), c_j!=0,
    1>a_1>a_2>...>a_m>0.

Set C=(p^2;p^2)_infinity and T(t)=prod_(k>=0)(1+p^(2k+1)t). Let B_N be the initial N-section. Exactly m eigenvalues tend to zero; list them **in decreasing order among these m**, as mu_(1,N)>=...>=mu_(m,N). Then

    mu_(j,N) ~ A_j a_j^(2N),
    A_j = lambda C c_j^2 T(-a_j)^2/(1-a_j^2)
          * prod_(i<j) [(a_i-a_j)/(1-a_i a_j)]^2.         (1)

The other N-m eigenvalues have a common positive lower bound. In particular every additional faster tail mode contributes its own exponentially separated eigenvalue; simply applying the one-kernel formula to each orthonormal vector misses the product in (1). The product represents optimization over the slower tail directions as well as over the full coercive complement.

Let B(t) be a norm-analytic real-symmetric family near t=0, with B(0)=B and derivative compressed to V equal to the positive definite matrix D in the above orthonormal basis. Then on a sufficiently small fixed real interval about zero, for large N the finite determinant has exactly m distinct real zeros, all negative. Ordered from largest displacement to smallest, they satisfy

    t_(j,N) ~ - A_j a_j^(2N) d_j,
    d_j = det [(D^(-1))_(1:j,1:j)]/
          det [(D^(-1))_(1:j-1,1:j-1)]
        = det D_(j+1:m,j+1:m) / det D_(j:m,j:m).         (2)

Empty determinants are 1. Every crossing has positive derivative on its simple kernel, and the negative index increases by one each time t passes a root in the decreasing direction. No derivative sign outside the kernel of B is assumed.

## 2. Optimal head energy for a whole kernel

Let P_N,Q_N be the head and tail coordinate projections, and U_N the isometry from ell^2 onto the tail. Put P_V for orthogonal projection onto V. There is g>0 with B>=g(I-P_V), by compact perturbation of lambda G and the Gaussian factorization. The reduced inverse B^+ is zero on V and equals B^(-1) on V-perp; B^+=(B+P_V)^(-1)-P_V.

By Jacobi's triple product, G=C T^*T, with T acting as a lower triangular analytic multiplier and R=1/T bounded invertible. Thus (lambda G)^(-1)=(lambda C)^(-1)RR^*. The difference B^+-(lambda G)^(-1) is compact by the inverse identity. R^*R is Toeplitz and R^*R-RR^* compact (approximate R by polynomial multipliers, whose commutators are finite rank). Consequently

    K_N=U_N^*B^+U_N -> K=(lambda C)^(-1)R^*R

in norm. K_N is uniformly invertible for sufficiently large N. Define C_N:V->ell^2 by C_N u=U_N^*u, and

    E_N=B^+ U_N K_N^(-1) C_N,
    V_N u=u-E_N u.

Then V_N u is supported on the head, P_V V_N u=u, E_N u is orthogonal to V, and

    H_N=C_N^* K_N^(-1) C_N = V_N^* B V_N.              (3)

For any head vector v with P_V v=u, write v=V_Nu+w, where w is head-supported and orthogonal to V. Since BE_Nu=(I-P_V)U_N K_N^(-1)C_Nu, the cross energy vanishes, and

    <v,Bv>=<u,H_Nu>+<w,Bw>.

This gives the exact constrained minimum. In particular H_N is positive definite for all sufficiently large N: a kernel combination with zero tail would contradict the distinct asymptotic rates (take its first nonzero coefficient in the given basis).

Min-max on V_NV gives mu_(j,N)<=lambda_j(H_N), with the same decreasing ordering on m eigenvalues. The remaining eigenvalues are >=g by min-max using the kernel-orthogonal subspace. More explicitly use increasing order for both small spectra temporarily. If v is in the span of the lowest k finite eigenvectors, its projection u satisfies ||u||^2>=(1-mu_k/g)||v||^2. Thus for large N this projection is injective, and <u,H_Nu><=mu_k||v||^2. Min-max on the projected k-dimensional space yields lambda_k(H_N)<=mu_k/(1-mu_k/g). Reversing the ordering again gives the uniform relative sandwich

    lambda_j(H_N)/(1+lambda_j(H_N)/g)
      <= mu_(j,N) <= lambda_j(H_N).                      (4)

The relative estimate holds even for the fastest, much smaller eigenvalue; a mere operator-norm approximation of B_N would not suffice.

## 3. Geometric tail Gram and the explicit pivots

Write b_j(k)=(-a_j)^k, k>=0. By the assumed pointwise tail asymptotic and dominated geometric summation,

    C_N v_j / [c_j(-a_j)^N] -> b_j in ell^2.

Put L_N=diag(c_j(-a_j)^N). By (3), H_N=L_N M_N L_N in the orthonormal basis, where M_N converges in norm to the strictly positive definite matrix

    M_ij = <b_i,K^(-1)b_j>
         = lambda C T(-a_i)T(-a_j)/(1-a_i a_j).           (5)

Indeed K^(-1)=lambda C TT^*, and the geometric vector b_j is an eigenvector of T^* with eigenvalue T(-a_j). The b_j are linearly independent by their distinct rates. All T(-a_j)>0 by absolute convergence of the positive product.

Since M_N is bounded above and below by positive multiples of I, min-max gives the j-th largest eigenvalue of H_N comparable to c_j^2 a_j^(2N). Their ratios tend to zero in consecutive order. The k-th elementary symmetric sum of these eigenvalues is therefore asymptotic to the product of the largest k. On the other hand, expanding it as a sum of principal minors of H_N, the unique dominant minor is the initial k block: all other products of a_j^(2N) are exponentially smaller. Thus the product of the largest k eigenvalues is asymptotic to

    det M_(1:k,1:k) * prod_(j<=k) c_j^2 a_j^(2N).

Divide by the analogous expression for k-1. The Cauchy determinant identity

    det[1/(1-a_i a_j)]_(i,j<=k)
      = prod_(i<j<=k)(a_i-a_j)^2 / prod_(i,j<=k)(1-a_i a_j)

then gives (1), including the exact constants. Formula (4) transfers them to B_N.

## 4. Gaussian-parameter root hierarchy

Here the argument applies to any analytic perturbation with D>0 on V. Let W_N=P_N ell^2 intersect V-perp. The head is a direct sum of V_NV and W_N, with uniformly bounded coordinate maps: P_V is the coordinate projection, V_N->I_V since ||C_N||=O(a_1^N), and the difference lies in W_N. At t=0 the W_N block is >=gI, and remains uniformly coercive for sufficiently small |t|. For real t minimize the B(t)-energy at fixed projected coordinate u by eliminating W_N. The resulting m-by-m analytic symmetric Schur matrix H_N(t) is uniformly analytic on a complex disk about 0: inverse W_N blocks follow from a Neumann series and the uniform coordinate bounds. Its value at 0 is H_N and its derivative is V_N^*B'(0)V_N (cross terms vanish by stationarity at 0). Uniform bounds on second derivatives give

    H_N(t)=H_N+t D_N+O(t^2),
    D_N=V_N^*B'(0)V_N -> D.

Consequently, uniformly on a sufficiently small real interval, H_N'(t)>=cI, c>0. For every fixed eta>0 and sufficiently small |t|, large N, the derivative lies between (1-eta)D and (1+eta)D (use D>0). At t=-delta all m eigenvalues are negative for large N, and at 0 all are positive. Each ordered eigenvalue is strictly increasing with t, so exactly m real roots counted with multiplicity occur. The W_N block contributes none.

For negative t the two-sided Loewner bounds compare the root displacements to the eigenvalues of D^(-1/2)H_N D^(-1/2), within relative factors 1/(1+eta) and 1/(1-eta). These root displacements tend to zero; eta can be made arbitrarily small. For the generalized eigenvalues, comparison with fixed positive constants times H_N gives the same separated rates. Their k-th elementary symmetric sum is the trace of the k-th exterior power of D^(-1)H_N. Expanding the exterior-power matrix product using H_N=L_N M_N L_N, the unique asymptotically dominant pair of index sets is I=J={1,...,k}, because all products of the |L_N| diagonal entries are separated. Its coefficient is strictly positive and equals

    det (D^(-1))_(1:k,1:k) * det M_(1:k,1:k)
       * prod_(j<=k) c_j^2 a_j^(2N).

Again divide consecutive product asymptotics. This proves (2); distinct scales imply every root is simple for large N. Jacobi's complementary-minor identity gives the trailing-block expression for d_j. The strictly positive derivative on the Schur kernel transfers to the original finite kernel by the stationary elimination identity.

## 5. All singular shifts of physical q-SGS

Use q=1/p, rho>-1, z>=0, 0<K<=1+rho,

    h_n=q^(n(n-1)) L_n (n>=1),
    L_n=prod_(j=1..n-1)(1+rho p^j+z p^n),
    h_0=L_0=1/K,
    B_s[i,j]=p^((i-j)^2) L_(s+i+j).

At a Stieltjes point with singular Hankel, let S be its largest singular shift. Agent 7's canonical-kernel theorem gives the normalized entire function F(0)=1, with simple positive support zeros and coefficients satisfying

    w_(S,i) [x^i]F = c(-p)^i [1+O((i+1)^2 p^(2i))],
    w_(s,i)=q^((2i+s)(2i+s-1)/2), c!=0.

For each singular shift s, its kernel in entire-function coordinates is spanned by x^d F for d=d_min,...,d_max, where

    d_max=floor((S-s)/2),
    d_min=1 if s=0 and the representing measure has a zero atom,
    d_min=0 otherwise.

In the normalized coefficient coordinates of B_s the vector for x^d F has rate

    a_d=p^(1+2(S-s)-4d).

This follows directly by substituting the coefficient at index i-d and the ratio w_(s,i)/w_(S,i-d); its nonzero amplitude is a constant independent of i. Orthogonalize these basis vectors **in order of increasing d** (fastest first), then reverse their list. Every new orthogonal vector retains the rate of its own monomial because all previously subtracted vectors decay exponentially faster. With d_j=d_max-j+1, formula (1) now describes every vanishing eigenvalue of every singular shift. Their squared decay rates differ by successive factors p^(8N), not merely p^(2N).

The amplitude in the kernel tail has relative error O((i+1)^2 p^(2i)), even after orthogonalization; faster-mode ratios are O(p^(4i)). In this q-SGS setting (1) moreover has relative error O(r^(2N)) for any fixed p<r<1. To justify the operator rate, write A=B_s+P_V and A0=lambda G. Then A-A0=D_r M D_r with bounded M, D_r=diag(r^i): use |L_n-lambda|=O((n+1)p^n), Gaussian row bounds and all kernel tails O(p^i). Both A and A0 are invertible on the weighted space with norm ||D_r^(-1)v||. For A0 use the Gaussian factors and their inverse power series (analytic beyond radius 1/r); for A the conjugated perturbation M D_r^2 is compact and injectivity follows from its invertibility on ell^2, so the Fredholm alternative applies. In the inverse identity for A^(-1)-A0^(-1), the factors U_N^* A0^(-1) D_r and D_r A^(-1) U_N have norm O(r^N) by weighted boundedness and symmetry. The translated projection P_V has norm O(p^(2N)); the translated commutator R^*R-RR^* has norm O(r^(2N)) by the Hankel Gram of the reciprocal coefficients of R, which are O(r^i). Hence K_N=K+O(r^(2N)). The divided tail vectors have error O(r^(2N)) in ell^2 by the coefficient estimate above, so M_N=M+O(r^(2N)). In the elementary symmetric sums the neglected principal sets are relatively O(p^(8N)); (4) has relative error O(p^(2N)). This proves the claimed quantified rate.

For the additional Gaussian variance epsilon, take B_s(epsilon)_ij=exp(-epsilon(i-j)^2/2) B_s(0)_ij. This is norm analytic near zero. On the kernel, its derivative satisfies <u,B_s'(0)u>=<Nu,B_s Nu>, N=diag(i), since the two terms containing B_s u vanish. The kernel tails are exponential, so the sums converge. In entire-function coordinates Nu is x f'(x) for f=P(x)F(x). Since F has simple support zeros, x f'(x) is nonzero at all but finitely many of the infinitely many positive atoms; its shifted squared moment integral is strictly positive. Thus D>0 and (2) applies with no transversality hypothesis in this Gaussian direction.

**Full physical finite-section consequence.** At an all-order critical Gaussian variance, consider the two physical initial N-section tests B_0 and B_1, with negative epsilon meaning additional removal. Every nonsingular shift is uniformly coercive at epsilon=0 and stays so locally. If the unique Stieltjes law has no zero atom, the fastest vanishing mode is the d=0 mode in B_0, with a=p^(2S+1); if B_1 is also singular, its fastest mode has a=p^(2S-1). Thus B_0 controls the first finite negative-variance crossing. If the law has a positive zero atom, S>=1 and B_1 is singular with fastest rate p^(2S-1); B_0 is either nonsingular or its fastest mode has d=1 and a=p^(2S-3). Thus B_1 controls the first finite crossing. In both cases the exact displacement constant is A_m/D_mm for the controlling shift by (2). This detects the zero-atom alternative by a difference of exponential rates, including boundaries with multiple singular directions; it is not a substitute for proving the actual raw z crossing or physical mass inequality.

## 6. Reproduction and limits

A [synthetic rank-three diagnostic](../sims/diagnose-multikernel-agent71.py) constructs B=G-GV(V^*GV)^(-1)V^*G, where columns of V are the exact geometric vectors with p=0.6 and rates p,p^5,p^9. Its kernel is known algebraically, with a positive complement. It is not asserted to be a q-SGS moment Hankel. The diagnostic uses 180-digit mpmath and rapidly convergent Gaussian sums. At N=6,10,14,18,22 the largest small eigenvalue divided by (1) was respectively 1.14600855, 1.00477187, 1.00012606, 1.00000290, 1.00000006; the other two ratios converged faster (both within 3e-8 at N=10). This is a check of the new constants, not a proof premise.

The hierarchy, exact Cauchy/derivative pivots, and physical finite-section Gaussian gate are the new results. The simple canonical kernel and its asymptotic expansion, Gaussian factorization, and simple-kernel truncation constant are prior internal work. No verified original-solution count increment. Raw fixed-rho connectedness, especially the direction of z crossings and the physical mass obstruction, remains open.
