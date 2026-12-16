# Connected numerical q-SGS frontiers in a negative-mixed slice and at the physical boundary

Agent 10, 2026-12-02, issue [#1169](https://github.com/FlareZ123/sniper/issues/1169). New all-order companion theorem; independent review and external priority pending. The original joint coefficientwise Sokal conjecture 6.5(b) and unrestricted numerical connectedness remain open.

## Statement

Let q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1 and m_n=K h_n for n>=1, where h_1=1 and

    h_n=q^(n(n-1)) L_n,  L_n=product_(j=1)^(n-1)(1+rho p^j+z p^n).

1. At q=4/3, rho=-1/2, the entire numerical Stieltjes set on y>=0 is one closed interval [0,u+v z_*], for every physical K, with

       16.36 < z_* < 16.37.

   The endpoint is independent of K, the unshifted normalized operator is coercive through it, and the shifted operator has a simple one-dimensional kernel at a strict negative crossing. The same full connectedness and analytic endpoint hold in a nonempty open neighborhood of (q,rho)=(4/3,-1/2).

2. At q=4/3, rho=-1 (the limiting, nonphysical K=0 parameter), the **shifted** sequence (h_(n+1))_(n>=0) is Stieltjes precisely on the single interval 0<=z<=z_boundary, with

       10.56 < z_boundary < 10.57.

   At the endpoint the first shifted normalized operator has a simple one-dimensional kernel and strictly negative Schur derivative, while the second and third shifted operators are coercive throughout 0<=z<=11.5.

3. Consequently, there exist epsilon,eta>0 such that for every |q-4/3|<eta, -1<rho<-1+epsilon, and every physical K, the **full** numerical Stieltjes set is [0,u+v z_*(q,rho)], independently of K. Its simple shifted endpoint and the strict bracket (10.56,10.57) persist, and z_*(q,rho) extends real analytically to the limiting rho=-1. The unshifted operator remains coercive through the endpoint. Neither radius is optimized or quantified here. The collar is uniform over K, including K tending to zero.

This is not just positivity of finitely many Hankel sections. Each accepted positive range and derivative assertion includes the entire infinite operator. The q=4/3,rho=0 replay is also available as an independent confirmation of the already established [Agent 7 multislice theorem](gaussian-multislice-agent7.md); it is not claimed as a new slice.

## 1. Gaussian factorization and relative tail

Put G_ij=p^((i-j)^2) for i,j>=0 and lambda=product_(j>=1)(1+rho p^j)>0, including rho=-1. For s>=1 set B_s[i,j]=G_ij L_(s+i+j). For s=0 set L_0=1/K; it is enough to take maximal K=1+rho, since decreasing K adds a nonnegative zeroth-coordinate rank-one form. These are positive diagonal congruences of the Hankel matrices. The Stieltjes criterion is B_0,B_1>=0; for the limiting shifted sequence it is B_1,B_2>=0. All operators are bounded on l^2 since L_n tends to lambda and G has summable diagonals.

Use the [exact Gaussian Schur lemma](gaussian-schur-frontier-agent7.md), G=C T^*T, where C=product_(j>=1)(1-p^(2j)), T is triangular convolution by c_k=p^(k^2)/(p^2;p^2)_k. Then

    g=C product_(j>=0)(1-p^(2j+1))^2 <= G,
    ||G|| <= M=1+2(p+p^4/(1-p^5)).

The exact finite-head Schur complement of G is S_N=C T_N^*T_N. A minimizing extension of the head w is T^(-1)(T_N w,0,...), of squared norm <=(M/g)||w||^2. The replay bounds the products using finite initial factors and the remaining geometric sum. For nonnegative factors 1-a_j with sum of a_j<1, the tail product is between 1-sum a_j and 1; for 1+a_j it is between 1 and 1/(1-sum a_j). All product bounds are rational.

Write B_s=lambda G+E_s and let E_N be E_s restricted to the first N indices (zero elsewhere). On 0<=z<=Z use d=min(1,1+rho p)>0, R=|rho|, U=lambda_upper/(1-R p^N/(1-p)). For n>=N the baseline finite product is <=U. The omitted baseline factors have total absolute perturbation <=R p^n/(1-p); the inserted z factors have total relative perturbation <=Z n p^n/d. If both bounds are below 1/2, product estimates give

    |L_n-lambda| <= 2U (Z/d+R/(1-p)) n p^n,
    |L'_n| <= 2U n p^n/d.

The replay checks (N+1)p/N<1, so these conditions propagate from N. For max(i,j)=m>=N and k=|i-j|, n=s+2m-k. Use n<=2m+3 for s=0,1,2,3, monotonicity of (2m+3)p^(2m), and row sums of p^(k^2-k) bounded by W=3+2p^2/(1-p^4). Thus the operator tail and its derivative have bounds

    r_N=2U(Z/d+R/(1-p))(2N+3)p^(2N) W,
    r'_N=2U/d (2N+3)p^(2N) W.

No zero-index correction occurs outside the head. All bounds are rounded outward. With A_s=lambda S_N+E_N[head], positivity of A_s-eta lambda S_N implies B_s >= (eta lambda g-r_N) I. Indeed the full operator (1-eta)lambda G+E_N has this finite Schur complement and is positive by Gaussian elimination, and then B_s=(1-eta)lambda G+E_N+eta lambda G+(E_s-E_N). The checked gaps are strictly positive.

## 2. Continuous exact positivity and negative witnesses

On each rational interval z=c+h t, |t|<=1, enclose the matrix Taylor coefficients A_k through degree D. For fixed rho all factors in L_n are linear with positive constant and nonnegative t coefficient; hence their omitted coefficients have nonnegative entries. Their absolute sum is bounded entrywise by the upper endpoint value minus the sum of retained lower bounds, truncated below by zero. The same holds for the differentiated sum with weights k. The Gaussian correction lambda(S_N-G[head]) is constant in z.

All interval endpoints are integers in units 2^(-100), with outward rounding. If A is a coefficient enclosure with integer midpoint M and radius R, the congruence by any exact dyadic P is enclosed by P^T M P +- |P|^T R |P|, with directed rounding of the known scale. The matrix products here use unbounded Python integers (NumPy object arrays); numerical Cholesky and eigensolvers only propose rounded dyadic P or vectors. A strictly subunit absolute row sum bound on P^T A(t)P-I proves positivity for every t in the interval, and also implies P is invertible. This avoids dependence on floating-point Cholesky accuracy. For finite negative witnesses, the same polynomial coefficient enclosure applied to a fixed dyadic trial vector certifies strictly negative energy throughout a closed interval.

## 3. Preconditioned Schur derivative

On the transition interval B_3>=delta I by Section 1. Let F(z)=min_{v_0=1} v^T B_1(z)v, so B_1>=0 iff F>=0. The unique minimizing vector exists and F is differentiable. Approximate B_1 by B^N=lambda G+E_N; its exact finite Schur matrix is M_N=A_1. Choose a constant dyadic coordinate change P with first row (1,0,...,0), first column a proposed center minimizer, and other columns a proposed inverse Cholesky congruence on the lower block. Write H=P^T M_N P and D=H[1:,1:]. On a rational box, verify D>=d_0 I by the exact row sum test above. This also proves P invertible.

Choose an exact dyadic polynomial trial U(t)=(1,w(t)), degree five, by Taylor solving in the transformed coordinates. Bound R=(HU)_(1:) uniformly in l^2 using the exact coefficient convolution and the entrywise Taylor remainder. The exact minimizer has transformed coordinates U+(0,e) with ||e||<=||R||/d_0. Put W_0 equal to this upper bound. The envelope derivative of the finite scalar F_N in the variable t satisfies

    partial_t F_N <= upper(U^T H_t U)
                     +2 W_0 ||(H_t U)_(1:)||
                     +W_0^2 ||D_t||.

Each term is enclosed by polynomial convolution, the explicit differentiated Taylor remainder, and absolute row or Euclidean norm bounds. This differs slightly from the earlier differentiated residual identity: no derivative of the trial residual is required. The exact Gaussian minimizing extension V_N has squared norm at most

    V2=(M/g) ( ||P U||_upper + ||P[:,1:]||_F W_0 )^2.

Stationarity of the actual minimizer V and the approximating minimizer gives

    ||V-V_N|| <= (r_N/delta)||V_N||.

The replay bounds L=||B'_1|| using M times the maximum L'_n(Z) for n<N and the tail bound for n>=N. Therefore

    |F'-F_N'| <= V2 [ L (2r_N/delta+(r_N/delta)^2) + r'_N ].

Multiply this last bound by h=(b-a)/2 to compare with the finite t-derivative certificate. These are strict exact inequalities, not derivatives of numerical eigenvalues.

## 4. Replay and global exclusion

Run from the problem directory with Python 3, NumPy and SciPy:

    OPENBLAS_NUM_THREADS=1 python3 sims/check-frontier-preconditioned-agent10.py

Arguments limit and mixed isolate the two new cases; rho0 reproduces the earlier Agent 7 slice by this independently implemented method. Do not run with Python assertions disabled. Both new cases use N=64 for positivity, N=96 for derivative, eta_0=1/1000, eta_3=1/10, eta_1=1/10^7. At rho=-1 the first eta applies to B_2 instead of B_0. The successful exact adaptive covers are:

| rho | lower cutoff l | cap Z | B_0 or B_2 boxes | B_3 boxes | B_1 boxes to l | derivative boxes on [l,Z] | negative boxes |
|---|---:|---:|---:|---:|---:|---:|---:|
| -1 | 10 | 11.5 | 18 | 17 | 34 | 1 | 48 |
| -1/2 | 16 | 17.5 | 20 | 17 | 38 | 1 | 85 |

For the first line the negative boxes cover [11.5,100], for the second [17.5,300]; each uses a strictly negative finite shifted principal quadratic form (order 30). For z beyond the respective T=100 or 300, the replay expands the first shifted 3x3 determinant in exact rational polynomials, checks degree four, strictly positive coefficients below degree four, strictly negative leading coefficient, and strictly negative value at T. Division by z^4 proves negativity for all z>=T. Thus no reentry is possible. The strict rational bracket endpoints are certified by a positive infinite comparison and a negative finite quadratic form, respectively. All inequalities are replayed; box counts are diagnostics only.

The scalar F has a unique simple zero on [l,Z] because its derivative is strictly negative there, with positive left and negative right signs. Since B_3 is coercive, B_1 has a one-dimensional kernel at the zero, and B_1 is coercive on the positive side. The other relevant operator is positive throughout [0,Z]. Every finite section at the endpoint remains strictly positive: a singular finite Hankel under the full Stieltjes criterion would give a representing measure supported on finitely many polynomial zeros, contradicting h_n~lambda q^(n(n-1)). The known numerical positive-law theorem covers y<=u at physical parameters.

## 5. The physical collar near rho=-1

For maximal K=1+rho>0 let r=sqrt(1+rho) and define

    Btilde_0=diag(r,1,1,...) B_0 diag(r,1,1,...).

Its zeroth diagonal is 1, its zeroth row and column off the corner acquire the factor r, and its bottom block is B_2. At rho=-1, r=0, this scaled operator extends continuously as 1 direct-sum B_2. This observation removes the apparent divergence of L_0=1/(1+rho) at the physical edge. The checked B_2 coercivity at the limiting parameters implies Btilde_0 is uniformly coercive on [0,11.5] in a sufficiently small physical parameter collar, by operator norm continuity. For every physical r>0 the scaling is invertible, so B_0 is coercive as well. Smaller K can only improve B_0.

Uniform product bounds on compact p,rho,z neighborhoods give operator norm continuity and real analyticity of B_s for s>=1, of their z derivatives, and continuity of Btilde_0 in r; the Gaussian rows are uniformly summable. The positive gaps, strict derivative on the compact transition interval, strict bracket signs, and finite negative interval cover persist in a nonempty common neighborhood. The permanent D_3 sign certificate persists as well, since its strict coefficient signs and its value at T are continuous. By the implicit function theorem the scalar zero is analytic in (q,rho) even across rho=-1 for B_1, and its strict negative derivative and simple kernel persist. This proves the claimed uniform collar without requiring a positive lower bound on K. The same reasoning at rho=-1/2 uses the ordinary B_0 directly.

## 6. Scope and next obligation

The exact Gaussian Schur reduction and Taylor-congruence positivity method come from Agent 7's preceding work; the new results are the nonzero negative-mixed slice and, in particular, the physical boundary collar using the limiting second shifted operator and zeroth-coordinate rescaling. Preconditioning the derivative residual in tail coordinates and using finite polynomial trial-vector exclusion make these replays independent of the earlier determinant interpolation. No duplicate count is taken for rho=0. A bivariate Taylor model with the coordinates r=sqrt(1+rho), w=z/ell(r) is under development to make the collar explicit and connect it to larger mixed bands; no uncompleted box cover is assumed. The unrestricted connectedness, comparison to the full coefficientwise conjecture, independent review and external priority all remain open.
