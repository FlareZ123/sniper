# Three further exact full Stieltjes frontiers approaching q=1

Agent 7, issue [#1169](https://github.com/FlareZ123/sniper/issues/1169), 2026-12-01. Partial solution, independent review and external priority pending.

## Theorem

Use the notation of [Gaussian Schur frontier](gaussian-schur-frontier-agent7.md): q>1, p=1/q, rho>-1, 0<K<=1+rho, z=(y-u)/v. At rho=0 and each of the following q values, the entire Stieltjes set on y>=0 is one closed interval [0,u+v z_*], for every physical K. The endpoint is independent of K, the unshifted operator remains coercive through it, and the shifted operator has a one-dimensional kernel at a strict simple crossing.

| q | Strict rational bracket for z_* | cap Z | lower cutoff l |
|---|---|---:|---:|
| 4/3 | 23.20 < z_* < 23.21 | 25 | 23 |
| 5/4 | 14.31 < z_* < 14.32 | 16 | 14 |
| 6/5 | 10.31 < z_* < 10.32 | 12 | 10 |

Each result persists in a nonempty open neighborhood of (q,rho)=(q,0), for every physical K, with locally real-analytic endpoint. The earlier theorem proved this at q=3/2; Agent 8 proved it at q=2 and q=3. These are additional exact infinite-order frontiers, not finite-section root estimates. No universal connectedness claim or original coefficientwise solution is made.

## 1. Infinite Gaussian reduction and certified constants

For rho=0 put L_0=1 (maximal K=1), L_n=(1+zp^n)^(n-1) for n>=1, G_ij=p^((i-j)^2), and B_s[i,j]=G_ij L_(s+i+j), s=0,1,3. Smaller K only increases the zeroth diagonal of B_0. Positivity of B_0 and B_1 is equivalent to the full Stieltjes criterion; the tail of B_1 deleting its first coordinate equals B_3.

Use the exact elimination lemma in the previous manuscript: G=C T^*T, with C=product_(j>=1)(1-p^(2j)), T lower triangular convolution by c_k=p^(k^2)/(p^2;p^2)_k. Its Gaussian Schur complement onto the first N coordinates is precisely S_N=C T_N^*T_N. If G>=gI and ||G||<=M, the unique minimizing extension of a head w has squared norm at most (M/g)||w||^2. The finite matrix

A_{N,s,eta}=(1-eta)S_N+E_{N,s},  E_s=B_s-G,  E_{N,s}=P_N E_s P_N

is sufficient: if it is positive definite and eta g>r_N>=||E_s-E_{N,s}|| then B_s>=(eta g-r_N)I.

For the three slices use (g,M)=(1/1000,5),(1/10000,5),(1/100000,5). The exact replay bounds the Gaussian gap by the first 128 factors of C and of the odd product, with lower correction 1 minus the sum of omitted factors. It also checks

1+2(p+p^4/(1-p^5))<M,  1+2(1+p^2/(1-p^4))<6.

The first bounds the Gaussian row sum and the second bounds sum_(d in Z) p^(d^2-|d|). For n>=N use Z N p^N<1/2, decreasing n p^n, to get 0<=L_n-1<=2Zn p^n and 0<=L'_n<=2n p^n. Outside the N-head square put m=max(i,j), d=|i-j|; n=s+2m-d. Decrease (2m+3)p^(2m) from m=N and sum rows to obtain

r_N=12Z(2N+3)p^(2N),  r'_N=12(2N+3)p^(2N),

where r'_N bounds the discarded z-derivative. Each monotonicity and gap inequality is checked rationally in the replay. Use these positivity-head parameters:

| q | N | eta for B_0 | eta for B_3 | eta for B_1 |
|---|---:|---:|---:|---:|
|4/3|64|1/1000|1/4|1/10^7|
|5/4|88|1/10000|1/50|1/10^7|
|6/5|112|1/100000|1/250|1/10^8|

The first two covers extend to Z, and B_1 is covered to l. In particular B_3>=delta I with delta=eta_3*g/2, by the checked strict margin eta_3*g-r_N>delta.

## 2. New exact Taylor-congruence positivity certificate

On a rational interval z=c+h t, -1<=t<=1, enclose the matrix coefficients of A(z)=sum A_k t^k through degree R=4 with dyadic directed rounding. All k>=1 have nonnegative entries (because L_n is a power with positive coefficients). The omitted matrix entries are bounded in absolute value by the entrywise difference of the upper endpoint A(c+h) and the sum of the retained lower coefficient bounds, truncated below by zero. This uses all higher coefficients, rather than a sampled second derivative.

Choose a fixed upper triangular rational matrix V by rounding the inverse Cholesky congruence of the midpoint (the numerical factor is only a proposal). Verify directly that all diagonal entries are nonzero and the matrix is triangular. For a coefficient interval [lo,hi], let mid be a dyadic rounded midpoint and rad an entrywise enclosure of its deviation. Then V^T A_k V is enclosed by

V^T mid V +- |V|^T rad |V|.

At k=0 form its lower Gershgorin row margins (diagonal lower bound minus upper absolute off-diagonal row sum). Subtract the full absolute row sums of every k=1,...,R enclosure, and then the row sums of |V|^T rem |V|. A strictly positive resulting margin in every row proves V^T A(c+ht)V>0 simultaneously for all |t|<=1. Since V is invertible, A(z)>0 there. All these inequalities are exact integers with common positive denominators; the floating-point proposals cannot cause false acceptance. Adaptive rational bisection covers each entire closed interval. This is substantially more efficient than the earlier chord certificate, particularly when G is ill-conditioned.

Successful local replay counts:

| q | B_0 boxes | B_3 boxes | B_1 boxes |
|---|---:|---:|---:|
|4/3|28|19|44|
|5/4|32|21|40|
|6/5|37|32|41|

## 3. Strict scalar crossing and bracket

On [l,Z], F(z)=min_{v_0=1} v^T B_1(z)v is differentiable since B_3>=delta I. B_1>=0 iff F>=0. Replace E by its N_D-head section with N_D=100,160,220 respectively; let F_N be the corresponding minimized energy (eliminate Gaussian tail exactly). The finite head matrix is M_N=S_N+E_{N,1}; its principal block D on indices >=1 satisfies D>=d I, d=delta-r_N>0.

Use the polynomial trial U(t) of degree 7 with U_0(t)=1. The script chooses the coefficients by formal Taylor solving with five iterative refinements based on exact midpoint residuals; rounded dyadic vectors are subsequently tested by exact arithmetic. Let e=U^T M_N U, R=(M_N U)_(1:). Exact identity F_N=e-R^T D^(-1)R gives, on each interval, with r0,r1 bounding ||R|| and ||partial_t R||,

F_N' <= upper(partial_t e)/h + 2r0 r1/(dh) + L(r0/d)^2,

where ||B'_1||<=L=100000 follows from checked bounds for each L'_n(Z) and the Gaussian row sum, using 2n p^n<1 thereafter. This also bounds ||D'||. All omitted higher matrix coefficients and their differentiated sum are bounded by the endpoint evaluation, subtracting lower retained coefficients through degree 9; multiply by the absolute coefficient sums of U and U'. Exact signed interval convolution bounds the entire residual and scalar energy.

For the full minimizing extension V_N of the exact finite minimizer, let Umax be the coefficient-sum norm bound on U and use

V2=(Umax+r0/d)^2 M/g >= ||V_N||^2.

The actual minimizer V satisfies ||V-V_N|| <= (r_N/delta)||V_N|| by stationarity in tail coordinates. The envelope derivative difference is thus bounded by

|F'-F_N'| <= V2 [L(2r_N/delta+(r_N/delta)^2)+r'_N].

For bracket signs, at an individual point use the same residual identity and the exact comparison

F=F_N+V_N^T (B_1-B^N_1)V_N
 - [((B_1-B^N_1)V_N)_(1:)]^T B_3^(-1) [((B_1-B^N_1)V_N)_(1:)].

This adds correction bounds -V2(r_N+r_N^2/delta) and V2 r_N. In the following table decimals summarize exact strict inequalities; they are not acceptance inputs.

| q | derivative boxes | worst F' upper (approx.) | F(bracket left) lower | F(bracket right) upper |
|---|---:|---:|---:|---:|
|4/3|1|-4.2602e-6|4.1243e-8|-6.0379e-8|
|5/4|4|-2.1264e-6|2.8103e-8|-2.3773e-8|
|6/5|8|-5.4368e-7|1.7136e-8|-4.3833e-9|

Thus exactly one root occurs between l and Z, with B_1 positive before and nonpositive-definite after, and one-dimensional kernel at the root.

## 4. Permanent exclusion with integer polynomial interpolation

For rational q=r/s, the determinant D_m(z)=det[h_(i+j+1)] has a positive multiple given by det[A_ij(z)], where n=i+j+1 and

A_ij=s^((i-j)^2)(s^n z+r^n)^(n-1).

Indeed multiply row i by s^(2i^2+i) and column j by s^(2j^2+j). Every permutation term has degree <=m(m-1). Evaluate at the m(m-1)+1 integer points starting from 0, using fraction-free Bareiss elimination, and reconstruct the exact polynomial by finite differences in falling factorials. Integer divisions are checked, and the degree bound guarantees interpolation uniqueness. This avoids symbolic expression swell.

For the order-3 polynomial find an integer T (power of two) such that its Taylor constant at T is strictly negative and all higher coefficients nonpositive. This proves negativity on [T,infinity). For [Z,T] convert every D_m to its Bernstein coefficients (common positive integer scale), subdivide by exact de Casteljau halving. On each accepted closed subinterval some polynomial has strictly negative **all** Bernstein coefficients, hence excludes every point therein. Local replay:

| q | T | largest order computed | accepted intervals | witness orders |
|---|---:|---:|---:|---|
|4/3|512|10|2|8,3|
|5/4|256|13|2|9,4|
|6/5|256|14|3|10,4,4|

Therefore no reentry is possible. Combining with the known positivity for y<=u proves the theorem. The strict positive gaps, strict derivative and bracket bounds, and the strict finite polynomial cover persist by operator norm continuity on compact parameter sets, as in the q=3/2 proof. The general D_3 leading coefficient -q^4(q-1)^4 gives permanent exclusion beyond a common large cutoff for nearby q,rho; the implicit function theorem supplies local analyticity. No explicit radius is asserted.

## 5. Replay

From the problem directory, with Python 3, NumPy and SciPy:

    OPENBLAS_NUM_THREADS=1 python3 sims/check-gaussian-multislice-agent7.py 4/3
    OPENBLAS_NUM_THREADS=1 python3 sims/check-gaussian-multislice-agent7.py 5/4
    OPENBLAS_NUM_THREADS=1 python3 sims/check-gaussian-multislice-agent7.py 6/5
    python3 sims/check-permanent-frontier-agent7.py 4/3 25 10
    python3 sims/check-permanent-frontier-agent7.py 5/4 16 13
    python3 sims/check-permanent-frontier-agent7.py 6/5 12 14

The optional 8/7 parameters are exploratory until a separate complete replay is recorded. No assumption of the success of an unrun case. The first script permits selecting pd0, pd3, lower, der, bracket; all five checks must pass. Early derivative runs at 5/4 and 6/5 failed using shorter heads; increased head lengths and exact-residual iterative refinement resolved those bounds, with the successful runs recorded here. No numerical linear algebra is a proof decision. All three are partial results toward general connectedness and are not independent review or external novelty determinations.
