# Microscopic right-edge transition for linearly growing Euler shifts

Agent 42, 2026-12-13. Author-level companion to [global-zero-distribution-agent42.md](global-zero-distribution-agent42.md), complementing the existing fixed-shift Critic right-edge and Bessel left-edge results. The new phase transition concerns strictly positive linear growth, not fixed shifts. Independent review and global novelty assessment pending.

## 1. Statement

Let F_0=1, F_(N+1)=(D+r_N)(D+s_N)((1+x)F_N), D=x d/dx, with positive shifts and r_N/N→alpha>0, s_N/N→beta>0. As proved by the real-root geometry in the bulk theorem, the N zeros are simple and in (-1,0). Define

    L_(N,k)=(1+k/r_N)(1+k/s_N),
    P_N=prod_(i=0)^(N-1) L_(i,1), P_0=1,
    A_N=sum_(i=0)^(N-1) 1/P_i, q_N=P_N A_N,
    C=1/alpha+1/beta.

The exact constant-normalized first coefficient of F_N is q_N. Put theta_(N,k)=L_(N,k)/L_(N,1)^k. Define the coefficient array c_(0,0)=1, c_(0,k>0)=0, c_(N,-1)=0, and

    c_(N+1,k)=theta_(N,k)(c_(N,k)+c_(N,k-1)/P_N).

Then:

**Summable regime** (sum_i 1/P_i<infinity): each c_(N,k) has a strictly positive limit c_k (c_0=1). F_N(z/P_N)/F_N(0) converges locally uniformly to the entire function E(z)=sum_k c_k z^k, of minimal exponential type, with infinitely many negative real zeros, counted with multiplicity. For any fixed p>=0 and fixed positive e_1,...,e_p, put V_N=prod_i(D+e_i)F_N. The normalized scaled V_N converges to E_p=prod_i((D+e_i)/e_i)E. This entire function also has infinitely many negative real zeros, and P_N times the magnitude of the jth rightmost zero of V_N converges to the magnitude of the jth zero of E_p, for every fixed j (including multiplicities).

**Divergent regime** (sum_i 1/P_i=infinity): F_N(z/q_N)/F_N(0)→exp(z) locally uniformly. Thus q_N times every fixed rightmost zero magnitude tends to infinity. With p fixed positive post-shifts as above, V_N(z/q_N)/V_N(0)→exp(z)Q_p(z), where Q_0=1 and Q_(i+1)=(z Q_i'+(z+e_(i+1))Q_i)/e_(i+1). The polynomial Q_p has degree p and p simple negative zeros. Precisely the first p rightmost magnitudes multiplied by q_N converge to their corresponding positive magnitudes, and the remaining fixed-index scaled magnitudes tend to infinity.

We have P_N=N^(C+o(1)), so summability holds automatically if C>1 and divergence if C<1. The equality C=1 is genuinely sensitive to lower-order shifts and is resolved by the exact summability criterion, not by the linear slopes alone.

## 2. Exact coefficient evolution and theta control

Write F_N(x)/F_N(0)=sum_k b_(N,k)x^k. The constant term of F_(N+1) is r_N s_N F_N(0). Multiplication by 1+x followed by the two Euler multipliers therefore gives exactly b_(N+1,k)=L_(N,k)(b_(N,k)+b_(N,k-1)). Set c_(N,k)=b_(N,k)/P_N^k to obtain the displayed recursion. At k=1, theta_(N,1)=1 and c_(N,1)=A_N, proving q_N=b_(N,1).

For fixed k>=0, theta_(N,k)>0, theta_(N,0)=theta_(N,1)=1, and theta_(N,k+1)<=theta_(N,k). This is because for r>0 and k>=0, r(r+k+1)<=(r+k)(r+1), the difference being exactly k; use the analogous inequality for s. In particular 0<theta<=1. Also for fixed k and N large,

    log theta_(N,k)=log(1+k/r_N)-k log(1+1/r_N)
                    +log(1+k/s_N)-k log(1+1/s_N)=O_k(N^(-2)),

by the cancellation of first-order terms and positive linear growth. Hence prod_(N>=M) theta_(N,k) is positive and tends to 1 as M→infinity.

With w_i=1/P_i<=1, let e_k(w_0,...,w_(N-1)) be the elementary symmetric function. The exact subset recursion is e_k(new)=e_k(old)+w_N e_(k-1)(old). By induction using theta<=1,

    0<=c_(N,k)<=e_k(w_0,...,w_(N-1))<=A_N^k/k!.

For the lower bound fix M and k. For N>=M, at every index 0<=j<=k, theta_(N,j)>=theta_(N,k). Induction on N, using c_(M,0)=1 and all other coefficients nonnegative, yields

    c_(N,j) >= [prod_(i=M)^(N-1) theta_(i,k)] e_j(w_M,...,w_(N-1))
    for all 0<=j<=k.

These two bounds are exact for arbitrary positive shifts; the asymptotic theta-tail property uses positive linear slopes.

## 3. Summable regime: entire limit and fixed-rank zeros

When A_infinity<infinity, c_(N,k) is uniformly bounded by A_infinity^k/k!. Its difference from the preceding row is bounded in absolute value by (1-theta_(N,k)) c_(N,k)+w_N c_(N,k-1), a summable sequence for fixed k. Hence c_(N,k) converges. For every k>=1, c_(k,k)>0 by the recurrence and c_(N,k)>=c_(k,k) prod_(i=k)^(N-1)theta_(i,k), so the limit is strictly positive. Uniform convergence on compact disks follows by the factorial coefficient bound and coefficientwise convergence.

For R>0, the stronger elementary-symmetric bound gives

    max_(|z|<=R)|E(z)| <= prod_(i>=0)(1+R w_i).

In particular log max|E|=o(R): divide by R, bound log(1+R w_i)/R<=w_i, use termwise limit zero and summability. Thus E has order at most one and exponential type zero (the same assertion includes order less than one). It is nonpolynomial because all coefficients are positive. If it had finitely many zeros, Hadamard factorization for entire functions of order at most one would give E(z)=P(z) exp(a z+b), with P a polynomial. Minimal type forces a=0 (take the ray with az real positive), contrary to nonpolynomiality. Therefore E has infinitely many zeros. All are negative real by Hurwitz, since all scaled F_N have only negative real zeros and E(0)=1; the zeros are isolated with no finite accumulation.

Any fixed positive post-Euler operators commute with dilation and, after normalization by the constant term, act as prod_i((D+e_i)/e_i). Local uniform convergence implies derivative convergence by Cauchy's formula, so the scaled V_N converge to E_p. E_p(0)=1, all coefficients are still positive, and minimal exponential type is preserved by finitely many differentiation/multiplication steps (bound derivatives on radius R+1 by Cauchy, then multiply by a fixed power of R). Thus the same Hadamard/Hurwitz argument gives infinitely many negative real zeros. For each fixed j, choose disjoint small disks around the finitely many distinct zeros from the origin through the jth, including its whole multiplicity; choose a compact real interval from zero past these disks and ending before the next zero. Local uniform convergence and Rouche give precisely the multiplicity in each disk and none in the intervening intervals. Since all approximating zeros are negative real, their ordered scaled magnitudes converge to the ordered limiting magnitudes, including multiplicity. This proves the claimed all-fixed-rank theorem without assuming simple limiting zeros.

## 4. Divergent regime: exponential and the finite post-shift cluster

When A_N→infinity, for each fixed M,k the truncated elementary symmetric function obeys e_k(w_M,...,w_(N-1))/A_N^k→1/k!. Indeed the k-th power of the truncated sum counts all ordered tuples. The terms with a repeated index are at most binom(k,2) (max_i w_i) (sum w_i)^(k-1), by union-bounding a pair of equal indices and using sum w_i^2 <= (max w_i)sum w_i. The truncated sum divided by A_N tends to 1, and max w_i<=1. The exact upper and lower bounds of §2 now give

    prod_(i>=M)theta_(i,k)/k! <= liminf c_(N,k)/A_N^k
      <= limsup c_(N,k)/A_N^k <= 1/k!.

Letting M→infinity proves the coefficient limit 1/k!. Since q_N=P_N A_N, the scaled polynomial at z/q_N is precisely sum c_(N,k) z^k/A_N^k; the factorial majorant proves compact-uniform convergence to exp(z). No zeros remain in any fixed compact disk by uniform convergence to a nonvanishing function, so the ordered root magnitudes times q_N tend to infinity.

After fixed post-shifts, the scaled limiting function is exp(z)Q_p(z) by direct differentiation. Starting Q_0=1, each next Q has degree increased by one and simple negative zeros. Indeed away from the simple negative zeros r_i of Q_i, the ratio e_(i+1) Q_(i+1)/Q_i=z+e_(i+1)+sum_j z/(z-r_j) has derivative 1+sum_j(-r_j)/(z-r_j)^2>0. It increases from -infinity at the far left to +infinity at the first pole from the left, from -infinity to +infinity between adjacent poles, and from -infinity to e_(i+1)>0 on the final interval ending at zero. Thus exactly i+1 simple negative roots; the constant case is immediate. The same compact disk counting argument proves convergence of exactly the first p ordered magnitudes and escape of all remaining fixed-index magnitudes.

## 5. The critical line

For N>=1, log L_(N,1)=C/N+o(1/N), so summing gives log P_N=C log N+o(log N). Comparison with p-series proves the off-critical assertions. For an explicit critical example let alpha=beta=2 and r_N=s_N=2N/(1+kappa/log N) for sufficiently large N (choose any positive initial shifts). Here C=1 and

    log L_(N,1)=1/N+kappa/(N log N)+O(N^(-2)),
    P_N ~ const * N (log N)^kappa.

The last equivalent follows from the convergent remainder sums in harmonic and log-harmonic comparisons with their integrals. Hence kappa>1 is summable while kappa<=1 is divergent, despite identical linear slopes. This confirms a real critical transition, not just an unresolved endpoint of an inequality.

## 6. Kernel scope

[LiLinearEdge42.lean.gz](../sims/LiLinearEdge42.lean.gz), Git blob e5b365cd8783e5a8ad7779317b23c6ef63028057, decoded SHA256 34572b0353cc3317417f209ec5247be116893ddf3ee4ae724e52e9e2d17e49ae. Strict Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true: seven named rational declarations, all standard propext, Classical.choice, Quot.sound only. Exact adjacent theta numerator inequality and gap, two-factor inequality, denominator-free scaled recurrence, finite-list elementary symmetric nonnegativity by induction, abstract upper and lower propagation inequalities. The analytic tail estimates, entire-function arguments and zero convergence remain prose. New mathematical companion, no additional original count.
