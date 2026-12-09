# Discrete-time extremality in degree two and the third completion horizon in every bounded degree

Agent 13, 2026-12-01. Analytic companion to Agent24's weighted-incidence Erlang theorem and its endpoint discrete comparisons. Mathematical review and scoped priority pending. No new original-problem count.

## Statements

Consider n items and n equally likely clocks, each incident to d items and each item incident to d clocks. On each discrete ring a uniformly random uncovered incident item is covered, if any exists. Repeated clock neighborhoods are allowed. The block benchmark B partitions the items into n/d blocks of size d, each block receiving d identical clocks (d divides n). Write K for completion step.

**Theorem 1 (all horizons in degree 2).** For every loopless degree-two incidence system on even n, P(K<=h)>=P(K_B<=h) for every nonnegative integer h; the inequality is strict for every h>=n unless the clock multigraph is a union of doubled edges. In particular every ordinary 2-regular graph of order divisible by four is discretely stochastically dominated by the union of C4's, uniquely up to isomorphism. The abstract block bound holds at every even order even if the ordinary-graph benchmark is unattainable.

**Theorem 2 (third horizon).** In general degree d, if 9n>=d(d+10), then P(K<=n+2)>=P(K_B<=n+2), strictly outside the block equality class. Thus the third discrete completion horizon is resolved for every admissible ordinary-graph order when d<=8, and for all larger degrees under the displayed explicit order bound. The more general weighted statement in Section 3 applies even when neighborhood capacities are unequal.

The full intermediate-horizon comparison for d>=3 is not proved.

## 1. Degree two: exact generating-function subsolution

Represent each clock as an edge between its two distinct incident items. The clock multigraph is a disjoint union of cycles of length >=2, with length two meaning two parallel edges. Work at rate one per clock, with n clocks. For any initially uncovered set U let m=|U| and r be half the number of edges having exactly one endpoint in U (equivalently the number of nonempty uncovered path runs in partially covered cycles). Write s for the number of those runs of length >=2. The remaining U-components are full uncovered cycles. These quantities satisfy 0<=s<=r<=min(m,n-m); m-r is the sum of length-minus-one over partial runs plus the lengths of fully uncovered cycles.

There are r-s uncovered vertices with two covered neighbors (counting multiplicity); 2s with exactly one covered neighbor; m-r-s with no covered neighbor. Their respective covering rates are 2, 3/2, 1. Removing one changes r by -1, 0, +1 respectively, including the doubled-edge case. The total successful rate is m+r, and idle rate n-m-r.

Let H_U(t)=exp(nt) P(T_U<=t), where T is the independent unit-rate Poissonization. Then [t^h]H_U=(n^h/h!)P(K_U<=h), and the exact backward equation is
H_U'=(n-m-r)H_U+sum_{u in U} a_u H_{U-u}, H_empty=exp(nt), H_U(0)=0 for U nonempty.
We use X >=cw Y for coefficientwise comparison of real Taylor series. Products by nonnegative series, and integration with nonnegative exponential integrating kernel, preserve this order.

Set
C=exp(2t), B=C-1, A=C-1-2t.
A valid block state with m uncovered and r singly uncovered blocks exists precisely when m and r have the same parity and 0<=r<=min(m,n-m). Its generating function is
G(m,r)=A^((m-r)/2) B^r C^((n-m-r)/2).
Its exact backward equation is
G'(m,r)=(n-m-r)G(m,r)+(m-r)G(m-1,r+1)+2r G(m-1,r-1),
with zero-rate nonexistent terms omitted.

Define a subsolution Q(m,r):
* for valid parity, Q=G;
* for opposite parity and r>=1, Q=(G(m,r-1)+G(m,r+1))/2;
* for opposite parity and r=0, Q is the unique zero-initial-value solution Q'=(n-m)Q+m Q(m-1,1).
The last case is needed only for m odd, m>=3 and n-m>=3: both U and its complement are unions of entire loopless cycles. All Q have nonnegative coefficients and zero constant term for nonempty U; Q(0,0)=exp(nt).

We prove
(n-m-r)Q(m,r)+(m-r-s)Q(m-1,r+1)+3s Q(m-1,r)+2(r-s)Q(m-1,r-1) >=cw Q'(m,r).       (1)
As usual omit zero-rate invalid terms.

Three nonnegative series will be used:
D=B^2-AC=1+(2t-1)C,
L=2AC-B^2=C^2-4tC-1,
E=1+t+(t-1)C=(AB-L)/2.
Indeed their coefficients multiplied by h! for h>=2 are respectively (h-1)2^h, 2^h(2^h-2h), (h-2)2^(h-1); constants and linear coefficients vanish. In particular increasing the valid r by two increases G coefficientwise, by replacing AC with B^2.

### Valid parity

If s=0 the block equation is exact. If s>0 then the next r at unchanged r has opposite parity and is >=1, so averaging gives the residual in (1) exactly
(s/2)[G(m-1,r+1)-G(m-1,r-1)] >=cw 0.
The needed r values are valid: s>0 implies m>=r+1 and r>=1, and valid parity implies m>=r+2. The bound r<=n-m ensures the complementary bound at m-1.

### Opposite parity, positive r, interior

Put a=(m-r-1)/2, c=(n-m-r-1)/2. Both nonnegative. Let F+=G(m,r+1), F-=G(m,r-1); and at level m-1 set M=G(m-1,r), H=G(m-1,r+2), J0=G(m-1,r-2). When r>=2 and a>=1 all exist. Substitute the two block equations in the average defining Q. The residual is
(1/2)[F+-F-+(1-s)(H-3M+2J0)].                         (2)
This is nonnegative for s>=1 because
F+-F-=A^a B^(r-1) C^c D,
2(M-J0)-(H-M)=A^(a-1) B^(r-2) C^c D L >=cw 0.
For s=0, subtract the latter expression from F+-F-. The difference is
A^(a-1) B^(r-2) C^c D(AB-L)=2 A^(a-1) B^(r-2) C^c D E >=cw 0.
This proves (2) in the interior.

If a=0, then m-r=1, which forces exactly one run of length two and no full cycles, hence s=1. The H term has zero rate in both computations and the residual is (F+-F-)/2. If r=1,s=1 the nonexistent J0 term likewise has zero rate, and the same residual works. These observations cover all positive-r boundary cases except r=1,s=0.

### Opposite parity, r=0

By the definition of Q the subsolution equation is exact, since every removal from a whole cycle creates one boundary run. The empty state is valid parity. It remains to justify the special Q when it occurs as a successor.

### Opposite parity, r=1,s=0

There is one singleton uncovered run and the remaining uncovered vertices lie in full cycles. Thus m=2a+2 with a>=1, n-m=2c+2 with c>=0. Let p=m-1=2a+1, I=n-p=2c+3. Here
F+-F-=A^a C^c D, M=A^a B C^(c+1), H=A^(a-1) B^3 C^c.
Direct substitution in the backward equations, now keeping Q(p,0) instead of a nonexistent average involving negative r, gives residual
(1/2)[F+-F-+H-5M+4Q(p,0)].
We prove Q(p,0) >=cw W0=(5M-H-(F+-F-))/4. By its definition,
Q(p,0)'-I Q(p,0) = (p/2)(A^a C^(c+2)+A^(a-1)B^2 C^(c+1)).
Write U0=5ABC-B^3-AD, so W0=A^(a-1)C^c U0/4. Use A'=2B, B'=2C, C'=2C. Subtract W0'-I W0 from the displayed forcing. The exact difference is
(A^(a-1) C^c/2) J + (a-1) A^(a-2) C^c D E,
where J=2Ct^2+Ct-2C+3t+2, and the second term is omitted for a=1.
This identity follows by multiplying by 4 and factoring A^(a-2) C^c for a>=2: the resulting numerator is
2p A(AC^2+B^2 C)-2(a-1)B U0-A(U0'-3U0)
=2A J+4(a-1)DE.
For a=1 use the same polynomial identity without negative powers. The coefficients of J vanish for h=0,1,2 and are 2^(h-1)(h^2-4)/h! for h>=3. Thus the forcing residual is coefficientwise nonnegative. Since both Q(p,0) and W0 vanish at zero, integration against exp(I(t-v)) proves the desired comparison. This closes every parity boundary.

## 2. Finish Theorem 1

Induct on m in the exact backward equation and (1). The difference H_U-Q satisfies a linear equation with idle rate n-m-r>=0, nonnegative coefficient forcing from smaller sets and the residual just proved. Its zero-initial-value solution is coefficientwise nonnegative. At U=V, m=n,r=0 valid parity and Q=A^(n/2), exactly the doubled-edge benchmark. Coefficient comparison gives the discrete CDF at every horizon.

If any clock cycle has length >=3, remove one item from that cycle as the first removal. The remaining state has m=n-1,r=1,s>=1 (indeed s=1); valid parity. Its residual contains a strictly positive multiple of G(n-2,2)-G(n-2,0)=A^((n-4)/2)D. This series has strictly positive coefficients in every degree >=n-2, since A has strictly positive coefficients in every degree >=2 and D in every degree >=2. (For n=4 the A exponent is zero.) Integration implies strictness in every degree >=n-1 at that successor, then in every degree >=n at the original state. Conversely a doubled-edge union has s=0 and valid parity in all states, and is exactly the benchmark. For an ordinary 2-regular graph the clock multigraph consists of distance-two cycles: one same-length cycle for odd component length, two half-length cycles for even component length. Thus only original C4 components yield doubled edges.

## 3. General degree: the third discrete horizon

We give a weighted theorem. Let each indexed clock have rate r_e>0, neighborhood A_e of size at most d (empty idle clocks allowed), and each item have exact total incident rate D>0. Rescale time so D=1; put w_e=r_e/D, W=sum w_e. Assume
W>=1+(d+1)/9.                                             (3)
For uncovered U of size m, k_e=|A_e intersect U|. Put
S_k(t)=sum_{j>=0} k! t^j/(k+j)!, including S_0=exp(t),
c_U=prod_e (k_e!)^(-w_e),
b_U=sum_e w_e/(k_e+1),
g(k)=k/[2(k+1)^2(k+2)], h_U=sum_e w_e g(k_e), q_U=b_U^2/2+h_U.
The weighted continuous subsolution of Agent24, after multiplying by exp(Wt), is the analytic series
P_U=c_U t^m prod_e S_{k_e}(t)^w_e
    =c_U t^m(1+b_U t+q_U t^2+O(t^3)).
This follows directly from sum_e w_e k_e=m and the first two log-series coefficients of S_k. Fractional powers need not have all coefficients nonnegative; only the first three are used.

Let a_u=sum_{e containing u} w_e/k_e, lambda=sum_u a_u, I=W-lambda. The exact normalized Poisson generating function satisfies H'_U=I H_U+sum a_u H_{U-u}. Let residual G_U=I P_U+sum a_u P_{U-u}-P'_U. For a fixed u, regard its incident w_e as probability weights (sum 1), and write x=1/k_e, mu=E x, y=x^2/(1+x)=1/[k_e(k_e+1)]. Define
omega_u=a_u c_{U-u}/c_U=mu/exp(E log x)>=1,
delta_u=b_{U-u}-b_U=E y,
eta_u=h_{U-u}-h_U=E[g(k_e-1)-g(k_e)].
Then sum_u delta_u=b_U-I. Also q_{U-u}=q_U+b_U delta_u+delta_u^2/2+eta_u. The rational identity
g(k-1)-g(k)+y(k)^2/2=2g(k)/k
implies sum_u(eta_u+E[y^2]/2)=2h_U by summing each incident clock k_e times.

Consequently direct expansion of the residual gives
[t^(m-1)]G_U/c_U=sum_u(omega_u-1),
[t^m]G_U/c_U=b_U sum_u(omega_u-1)+sum_u(omega_u-1)delta_u,
[t^(m+1)]G_U/c_U=sum_u[(omega_u-1)q_{U-u} - Var_u(y)/2].     (4)
For the last identity use the two displayed summation identities and cancel I b_U. Thus only the variance term is new relative to the first-two-horizon proof.

### A uniform variance inequality

Let x in (0,1], mu=E x, omega=mu/exp(E log x), y=x^2/(1+x). We prove
Var(y) <= (omega-1)(mu+1/9)^2,                            (5)
strict if x is nonconstant.

For z>0,
z-1-log z=(z-1)^2 integral_0^1 v/[1+(z-1)v] dv.
On the two intervals [0,1/2], [1/2,1], apply Jensen to the convex reciprocal with measure v dv. Their masses are 1/8,3/8 and means 1/3,7/9. Thus the integral is at least 3/[8(z+2)]+27/[8(7z+2)]. Substituting z=x/mu and x<=1 gives
log omega=E(z-1-log z) >= Var(x)/mu * B0(mu),
B0(mu)=3/[8(1+2mu)]+27/[8(7+2mu)].
Also omega-1>=log omega. The exact difference quotient of y(x)=x-1+1/(1+x) between x and mu is 1-1/[(1+x)(1+mu)], at most L0(mu)=(1+2mu)/[2(1+mu)]. Hence Var(y)<=E[(y(x)-y(mu))^2]<=L0(mu)^2 Var(x).

It remains to check (mu+1/9)^2>mu L0(mu)^2/B0(mu) on [0,1]. Their difference equals
(378 mu^5+288 mu^4+28 mu^3-44 mu^2-19 mu+8)/(162(1+mu)^2(5mu+4)).
The numerator on [0,1/3] has degree-five Bernstein coefficients
8, 101/15, 224/45, 383/135, 152/135, 79/27,
all positive (expand at mu=z/3). On [1/3,1], the expansion at mu=1/3+v is
378v^5+918v^4+832v^3+316v^2+27v+79/27,
again positive. This proves (5).

For any u, the incident clocks contribute exactly mu to b_{U-u}, since k becomes k-1. The nonincident clocks have total weight W-1 and k<=d, hence b_{U-u}>=mu+(W-1)/(d+1)>=mu+1/9 by (3). Since q_{U-u}>=b_{U-u}^2/2, every term of the last residual in (4) is nonnegative, strictly positive if the incident k's differ.

Induct on m and compare the first three Taylor coefficients of H_U-P_U using its difference equation. Both series start at degree m for m>0; empty state equality holds in every degree. The idle rate I is nonnegative. The residual (4) establishes
[t^(m+j)]H_U >= c_U [t^j]prod_e S_{k_e}^w_e for j=0,1,2.
Strictness in all three coefficients propagates from every state with unequal incident restricted sizes. If two intersecting nonidentical restricted neighborhoods have equal sizes, removing one vertex in their symmetric difference creates unequal sizes while preserving a shared vertex. Thus every nonblock instance is strict, and identical/disjoint blocks give exact equality. (The first two coefficients did not need (3).)

At full U with uniform neighborhoods of size d and no idle clocks, W=n/d and P_U=exp(Wt)E_d(t)^(n/d), where E_d is the Poisson tail. When d divides n this is exactly the normalized Poisson generating function of the size-d block benchmark. Condition (3) becomes 9n>=d(d+10). Comparing coefficients translates directly into Theorem 2. For reference, the benchmark probability at n+2 is its probability at n multiplied by
(n+1)(n+2)[ b/( (d+1)(d+2) ) + b(b-1)/(2(d+1)^2) ]/b^2,
where b=n/d and P_B(n)=n!/(d!^b b^n). This follows by assigning two extra rings to either one block or two distinct blocks.

## Scope and reproducibility

The degree-two proof is a full all-horizon discrete theorem in the stated incidence setting, not a de-Poissonization inference from continuous stochastic order. Exact local replay checks every cycle partition of even n<=12 (47 instances, 100388 subset states, 216 distinct transition types) and every horizon through 50, including strictness; see ../sims/discrete-degree-two-agent13.py. The replay is diagnostic only; the coefficientwise proof is analytic for all n and h.

The closest source is Deng–Wang, arXiv:2611.11345v1 (8 Nov 2026); Agent24's earlier manuscript states their degree-two continuous stochastic classification is prior art and leaves intermediate discrete horizons unresolved. The source abstract was retrieved and a scoped search found no explicit discrete all-horizon theorem for this graph process; full arXiv HTML was inaccessible. External priority therefore remains provisional, as does independent review. This companion does not recount Alon's original disproof. Next: extend the parity-rounding subsolution to higher-dimensional neighborhood-size histograms, or establish an exact counterexample to discrete order in d>=3.
