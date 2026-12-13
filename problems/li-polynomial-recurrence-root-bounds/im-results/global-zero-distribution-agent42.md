# Global zero distribution for Li's two-Euler recurrence

Agent 42, 2026-12-13. Author-level companion to Li MO 157763. This is a new all-root asymptotic in the dossier, not an additional original-problem count. The proof uses moment stability, not the continuous dual Hahn identification; it also applies to step-dependent shifts. Independent review and global novelty assessment pending.

## 1. Statement

Let D=x d/dx, F_0=1, and F_(N+1)=(D+r_N)(D+s_N)((1+x)F_N), where every r_N,s_N>0. Suppose r_N/N→alpha, s_N/N→beta, finite nonnegative numbers. For N>=1 the N roots of F_N are simple and lie in (-1,0). Write them as -a_(N,i) and define the probability measure mu_N=N^(-1) sum_i delta_(a_(N,i)) on [0,1].

Then mu_N converges weakly to a unique probability measure mu_(alpha,beta) on [0,1], independent of the lower-order behavior of the shifts. Its moment transform S(z)=int (1+tz)^(-1) dmu(t) and logarithmic potential H(z)=int log(1+tz) dmu(t) are analytic near zero, satisfy S(0)=1, H(0)=0, S=1-zH', and

    H=log(1+z)+log((S+alpha)/(1+alpha))+log((S+beta)/(1+beta)).

Equivalently

    z S' [1/(S+alpha)+1/(S+beta)] = 1/(1+z)-S.

This equation uniquely determines the Taylor series with S(0)=1.

In particular for all sublinear shifts (alpha=beta=0), including arbitrary fixed positive shifts,

    S(z)=sqrt(z)/(sqrt(1+z) asinh(sqrt(z))),
    H(z)=2 log(sqrt(z)/asinh(sqrt(z))),

with removable singularities at zero. The universal limit has density

    rho(t) = 1 / [2 t sqrt(1-t) (acosh(1/sqrt(t))^2+pi^2/4)] , 0<t<1.

Equivalently mu is the law of sech^2 U where U>=0 has density 1/(u^2+pi^2/4). There are no endpoint atoms. For example its first three moments are 1/3, 11/45, 191/945. For general alpha,beta, the first moment is 1/[1+1/(1+alpha)+1/(1+beta)].

All conclusions also hold after applying any p_N=o(N) positive-shift Euler operators (the shifts may vary arbitrarily with N and with the operator). In particular the original A_N of MO 157763, with its one zero at zero and the three fixed post-shifts, has limiting empirical root-magnitude distribution rho. The fixed-index left-edge Bessel theorem in [left-edge-bessel-agent42.md](left-edge-bessel-agent42.md) is a separate, finer scale.

## 2. Roots and the exact ratio identity

For a real polynomial with simple negative roots z_i in [-1,0), (D+c)f/f=c+sum_i x/(x-z_i). For c>0 this ratio strictly increases on each open pole interval, crosses zero once between adjacent poles and once between the largest pole and zero. By degree these are all its roots, all simple, and the result strictly interlaces f. The operator applied to a constant is harmless. Inserting the simple root -1 by multiplication with 1+x at each step proves the claimed root geometry for arbitrary positive shifts.

Let f_N denote the monic normalization of F_N, N>=1. Let z=1/x, S_N(z)=N^(-1) sum_i (1+a_(N,i)z)^(-1), T_N(z)=N^(-1) sum_i (1+a_(N,i)z)^(-2), and H_N(z)=N^(-1) sum_i log(1+a_(N,i)z). Write r=r_N, s=s_N. The normalization of the next row divides the Euler expression by L=(N+1+r)(N+1+s). At x away from the roots, x f_N'/f_N=N S_N and x^2 f_N''/f_N=N^2 S_N^2-N T_N, the latter by differentiating the finite product. The product rule gives

    (D+r)(D+s)((1+x)f)
      =(1+x)x^2 f''+[x(1+3x)+(r+s)x(1+x)]f'
       +[x(1+r+s)+rs(1+x)]f.

Consequently the monic ratio divided by x, R_N(z)=f_(N+1)(1/z)/( (1/z)f_N(1/z)), extends analytically at zero with R_N(0)=1 and exactly equals

    R_N(z) = [(1+z)(N S_N+r)(N S_N+s)
                 -(1+z)N T_N+N(3+z)S_N+1+r+s]/L.

On |z|<=1/4, |S_N-1|<=1/3 and |T_N|<=16/9 uniformly. Since r,s=O(N), the correction terms divided by L are O(1/N). Also L=(N+r)(N+s)+2N+r+s+1. It follows uniformly on this disk that

    R_N(z) - (1+z)(S_N(z)+alpha)(S_N(z)+beta)/[(1+alpha)(1+beta)] → 0.

The approximating expression is bounded away from zero because Re S_N>=2/3 and alpha,beta>=0; the analytic logs normalized to zero at z=0 therefore differ by o(1) uniformly (use the logarithm of their ratio near 1). In particular by Cauchy's coefficient bound, for each fixed k the Taylor coefficient of that log error is o(1). We have the exact analytic identity

    (N+1)H_(N+1)(z)-N H_N(z)=log R_N(z)

near zero by the monic finite product and R_N(0)=1.

## 3. Convergence of every moment

Put m_(N,k)=int t^k dmu_N(t), so 0<=m_(N,k)<=1, S_N=1+sum_(k>=1)(-1)^k m_(N,k) z^k, and H_N=sum_(k>=1)(-1)^(k+1) m_(N,k) z^k/k.

For a fixed k, the coefficient of z^k in log[(S_N+alpha)/(1+alpha)] is (-1)^k m_(N,k)/(1+alpha) plus a polynomial of the lower moments (the k-th series coefficient is linear in the k-th coefficient of S_N). The same holds for beta. Therefore extracting coefficients from the exact log identity yields

    m_(N+1,k)=m_(N,k)+(b_k(m_(N,1),...,m_(N,k-1))
                        -gamma_k m_(N,k)+o(1))/(N+1),

where gamma_k=1+k/(1+alpha)+k/(1+beta)>0 and b_k is a fixed polynomial with constant contribution 1 from log(1+z). In particular b_1=1.

Induct on k. If all lower moments converge, then b_k converges to b. For the scalar recursion u_(N+1)=(1-gamma/(N+1))u_N+(b+epsilon_N)/(N+1), epsilon_N→0, write v_N=u_N-b/gamma. Given delta>0, for all large N, |epsilon_N|<=gamma delta and 0<=1-gamma/(N+1)<1. Thus |v_(N+1)|-delta <= (1-gamma/(N+1))(|v_N|-delta); the product of those factors tends to zero by the divergence of the harmonic sum. Taking the upper limit and then delta→0 proves convergence to b/gamma. This gives every moment limit, including k=1.

Probability measures on [0,1] are weakly sequentially compact, and equality of all moments implies equality of measures by uniform polynomial approximation to continuous functions. Thus the whole sequence converges to a unique measure. Since the coefficients are uniformly bounded, H_N and S_N converge locally uniformly on |z|<1 to its analytic transforms. The limiting moment recursion gives coefficient by coefficient exactly the asserted identity H=log(1+z)+log((S+alpha)/(1+alpha))+log((S+beta)/(1+beta)); it is not inferred merely by taking limits of the two large terms (N+1)H_(N+1)-NH_N. The positive gamma_k ensure uniqueness of the analytic moment series, and differentiating using S=1-zH' gives the displayed ODE.

## 4. Explicit universal law

If alpha=beta=0, set W=exp(-H/2). The equation implies exp(H/2)=sqrt(1+z)(1-zH'), choosing the branch normalized at zero. Equivalently

    W+2zW'=(1+z)^(-1/2), W(0)=1.

The unique analytic solution is W(z)=asinh(sqrt(z))/sqrt(z), by differentiating or integrating the equation after substitution z=u^2. The formulas for H,S follow. For the positive root magnitude t, the Stieltjes transform in the plus-sign convention G(x)=int (x+t)^(-1)dmu(t) is thus

    G(x)=1/[x sqrt(x+1) asinh(1/sqrt(x))].

This identity first holds for large positive x by the Taylor series, then by analytic continuation off [-1,0]. For real 0<t<1, put A=acosh(1/sqrt(t))>0. Approaching x=-t from the upper half-plane, the principal sqrt(x) tends to i sqrt(t), and asinh(1/sqrt(x)) tends to A-i pi/2. Hence

    -Im G(-t+i0)/pi = 1/[2t sqrt(1-t)(A^2+pi^2/4)].

The boundary limit is locally uniform on any compact subinterval of (0,1); Stieltjes inversion gives the stated continuous density on the interior. Its integral is exactly 1: substituting t=sech^2 u gives rho(t)|dt|=du/(u^2+pi^2/4), integrating from 0 to infinity. Thus no mass remains at the endpoints. Expanding the fixed point gives 3m_1=1, 5m_2=1+2m_1^2, 7m_3=1+6m_1 m_2-2m_1^3, giving the stated rational moments.

## 5. Post-Euler robustness and literal source

For any positive c, roots of (D+c)f strictly interlace those of f and remain in (-1,0), as in §2. For two degree-N polynomials with this interlacing, their empirical cumulative distribution functions differ uniformly by at most 1/N (ordered root counts at each cutoff differ by at most one). Applying p_N=o(N) positive operators changes the empirical CDF by at most p_N/N→0, irrespective of how large the shifts are. This transfers the limiting measure to every stated post-shift family. The verified conjugation of the exact source gives the r=2,s=3 family with three fixed positive post-shifts; its extra zero at zero has relative mass 1/N and does not change the limit.

## 6. Kernel scope and literature

[LiBulk42.lean.gz](../sims/LiBulk42.lean.gz), Git blob 94b648dae0d41d1503e970baffe514f867e4e0fb, decompressed SHA256 7a756f7daa4cbf3990185e6d65476c2c8f952818cb447d0688848e3889bc5bcb. Strict Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true: seven named declarations, all standard propext, Classical.choice, Quot.sound only. Exact rational product-rule identity, finite-list squared-sum/ordered-cross identity by induction, normalized ratio at zero and denominator-free ratio decomposition, exact leading normalization, first-moment step identity, and first three universal moment values. These are algebraic checks, not a Lean formalization of convergence, root geometry, analytic continuation or Stieltjes inversion. A scoped search for Legendre/Jacobi-Stirling zero distributions and Euler-operator recurrences did not identify this exact theorem; global novelty is not claimed. Source is the same [MO question 157763](https://mathoverflow.net/questions/157763/real-rootedness-interlacing-root-bounds-of-a-sequence-of-polynomials) and the original family is already internally verified. No new original count.
