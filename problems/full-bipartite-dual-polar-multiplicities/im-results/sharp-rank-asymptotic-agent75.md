# Sharp large-rank law for full-bipartite dual-polar multiplicities: two exact modes

Agent75, 2026-12-06, independent companion lane of [#4140](https://github.com/FlareZ123/sniper/issues/4140). This is an author-level analytic theorem about the multiplicity formula, not a second review of the geometric original. Starting mathematical input: [A11 formula](proof-agent11.md), blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6; [Director recurrence](rank-recurrence-director.md), blob fef7c13a11de5ce26fbd42ef8fc06b693b83b55b. The original Fernández–Maleki–Miklavič–Monzillo Problem 7.13 still has its separate A/B and priority gates. No original count increment.

## 1. Main theorem

Write q>=2, E>=2, Q=1/q, a=1/E, and (x;Q)_n=product_{r=0}^{n-1}(1-x Q^r), with infinity denoting the convergent infinite product. Let P_D(z) be the multiplicity polynomial and mu_D(z)=z^(-D)P_D(z)/P_D(1) its centered Laurent probability generating function. Throughout the analytic argument we work in the convolution Banach algebra l1(Z), using the Laurent variable z as the shift, not a fixed complex number. Write ||.|| for its norm; TV is half this norm.

Put K=(-a;Q)_infinity and define the probability law and two signed laws
```
nu(z) = (-az;Q)_inf (-a/z;Q)_inf / K^2
L(z)  = c (2-z-z^-1) nu(z),   c = a Q / ((1-Q)(a+Q))
M(z)  = (z;Q)_inf (1/z;Q)_inf / [K(-1/a;Q)_inf].
```
Then for **every** integer D>=1, uniformly in real q,E>=2 (and hence all admissible graph parameters),
```
||mu_D - nu - Q^D L - (-a)^D M|| <= 36 Q^(2D) + 19 (aQ)^D.    (1)
```
In particular the previous upper bound O(D q^(-D)) at q=E improves to the sharp O(q^(-D)) with different positive even/odd asymptotic constants. There is no resonance: the second characteristic mode is negative. The rate is exactly Theta(max(1/q,1/E)^D) for every fixed pair of integral parameters, not merely an upper bound. We give explicit TV leading constants and signs in Section 4. The law nu is the difference of two independent sums of Bernoulli variables with probabilities a Q^r/(1+a Q^r), r>=0.

There is also an exact all-rank convergent two-series representation (Section 3), which yields asymptotic expansions to arbitrary order and a uniform remainder without relying on an absolute-value iteration of the diameter recurrence.

## 2. Independent generating identity and normalized rank recurrence

Define Gaussian coefficients with base q or Q by the factorial product, and V_D=product_{r=0}^{D-1}(1+E q^r). The A11 closed formula is the sum of G_q(D,t) F_t G_q(D-t,h) for index t+2h, with 0<=t<=D and 0<=h<=D-t, where
```
F_t = sum_{b=0}^t (-1)^b G_q(t,b) E^(t-b)
                      q^(binom(b,2)+binom(t-b,2)).
```
It has positive F by the stated F recurrence. Using G_q(t,b)=q^(b(t-b))G_Q(t,b), define C_t=F_t/(E^t q^binom(t,2))=sum_b (-a)^b G_Q(t,b). Write t+h+l=D; then the centered index is h-l. The Gaussian multinomial factor is q^(th+tl+hl)(Q;Q)_D/[(Q;Q)_t(Q;Q)_h(Q;Q)_l]. Subtracting binom(D,2) from its exponent plus binom(t,2) leaves -binom(h,2)-binom(l,2). Thus, with K_D=(-a;Q)_D and A_h=a^h Q^binom(h,2)/(Q;Q)_h,
```
mu_D(z)= (Q;Q)_D/K_D sum_{t+h+l=D} C_t/(Q;Q)_t A_h A_l z^(h-l).
```
Here the denominator V_D=E^D q^binom(D,2) K_D is confirmed below from the same generating identity; no graph enumeration is used. The basic power-series expansions of 1/(x;Q)_inf and (-x;Q)_inf are respectively sum x^n/(Q;Q)_n and sum Q^binom(n,2) x^n/(Q;Q)_n. Both follow by comparing coefficients of their first-factor functional equations, so no specialized asymptotic theorem is assumed. By the definition of C_t their inverse-product convolution gives the exact generating function
```
H(x,z) = sum_{D>=0} [K_D/(Q;Q)_D] mu_D(z) x^D
       = N(x,z)/[(x;Q)_inf (-ax;Q)_inf],                    (2)
N(x,z) = (-azx;Q)_inf (-ax/z;Q)_inf.
```
At z=1 this is (-ax;Q)_inf/(x;Q)_inf. If its coefficient is h_D, its first-factor equation gives (1-Q^D)h_D=(1+aQ^(D-1))h_(D-1), h_0=1. Hence h_D=K_D/(Q;Q)_D, proving normalization and V_D.

The first-factor equation in general is
```
(1+a(z+z^-1)x+a^2 x^2) H(Qx)
  = (1+(a-1)x-a x^2) H(x).
```
Coefficient comparison and cancellation of K_D/(Q;Q)_(D-1) give
```
(1+a Q^(D-1)) mu_D =
 [1-a+a Q^(D-1)(z+z^-1)] mu_(D-1)
 + a(1-Q^(D-1)) mu_(D-2).
```
At D=0,1 the laws are 1 and (1-a+a(z+z^-1))/(1+a). Multiplying by V_D recovers the Director's positive recurrence exactly, including its dimer factor (q^(D-1)-1)(1+Eq^(D-2)); this also defines a positive normalized sequence for all real q,E>=2. Thus (2) independently reconstructs the recurrence and its generating-law normalization from the arithmetic closed formula. The graph-theoretic interpretation uses the A11 original candidate; the analytic theorem is unconditional for the displayed recurrence.

## 3. Exact residue expansion, all ranks, and uniform remainder

In l1(Z), N(x,z) is entire in x: the sum of the norms of the perturbations in its two products is bounded on every compact x disk by 2a|x|/(1-Q). The scalar denominator of (2) has simple poles at p_j=Q^(-j) and n_j=-a^(-1)Q^(-j), j>=0 (more precisely, zeros of the denominator, some poles can be removable after specialization). The two families are disjoint even when a=Q. Put C=(Q;Q)_inf/K. At a pole p write R_p=lim_{x->p}(1-x/p)H(x,z). First-factor deletion and shifting indices give
```
C R_(p_j) = nu(z) u_j(z),
C R_(n_j) = M(z) v_j(z),
u_0=v_0=1,
u_j= product_{l=1}^j
  [(1+aQ^(-l)z)(1+aQ^(-l)/z)]/[(1-Q^(-l))(1+aQ^(-l))],
v_j= product_{l=1}^j
  [(1-Q^(-l)z)(1-Q^(-l)/z)]/[(1-Q^(-l))(1+a^(-1)Q^(-l))].
```
Indeed the product left after removing the factor at Q^(-j) in (x;Q)_inf is (Q;Q)_inf product_{l=1}^j(1-Q^(-l)); the other denominator and the numerator each acquire the j indicated factors. The same calculation at the negative pole removes the factor of (-ax;Q)_inf. The initial pole constants are exactly nu and M.

For completeness there is no entire residual in this partial fraction argument. Choose r strictly between 1 and 1/Q avoiding the finitely many absolute pole radii in that fundamental interval, including the orbit of 1/a. On the circles |x|=r Q^(-n), the first-factor equation gives H(x)=H(Qx) times
```
(1+axz)(1+ax/z)/[(1-x)(1+ax)].
```
The norm of this factor is at most (1+a|x|)^2/[(|x|-1)(a|x|-1)] once |x|>1/a; it is a(1+O(1/|x|)). The product of the relative factors on these geometric radii is bounded because sum Q^n<infinity; the finitely many smaller circles avoid denominator zeros. Therefore sup ||H(x)||=O(a^n) on these circles. Apply Cauchy's residue theorem to H(x)/x^(D+1) (equivalently coefficientwise with the same norm bound); the outer integral tends to zero for every D>=0. Its residue at a nonzero pole p is -R_p p^(-D), and its residue at zero is [x^D]H. Moreover the norm of the l-th factor of u_j is at most (a+Q^l)/(1-Q^l), and that of v_j at most a(1+Q^l)^2/[(1-Q^l)(1+aQ^l)]. Both are a(1+O(Q^l)) for fixed a,Q. Hence the residue sums converge absolutely in l1, even at D=0. Multiplying by (Q;Q)_D/K_D gives the exact expansion
```
mu_D(z)= B(w) [nu(z) sum_{j>=0} u_j(z) w^j
                    + (-a)^D M(z) sum_{j>=0} v_j(z) w^j],
w=Q^D, B(w)=(-aw;Q)_inf/(Qw;Q)_inf.                        (3)
```
The two series and B are analytic at w=0 and converge at w=1. Their arbitrary-order Taylor expansions give all higher corrections in the two families Q^(jD) and (-a)^D Q^(jD); no polynomial-in-D factor or coincident positive/negative mode is necessary.

The norm of M is particularly simple: its coefficients alternate strictly in sign, since M(-z) is a positive-coefficient product. Let nu_(a=1) be the Bernoulli-difference law with a replaced by 1. Then
```
M(k)=(-1)^k m nu_(a=1)(k),
m = (-1;Q)_inf^2/[(-a;Q)_inf(-1/a;Q)_inf] = ||M|| in (0,1].
```
The upper bound follows factorwise from (1+a x)(1+x/a)>=(1+x)^2, x>=0. Also M(1)=0 as a generating function evaluated at z=1 (the coefficient at k=1 is not zero).

For an explicit error bound, observe that 0<a,Q<=1/2. The first u factor norm is at most 2, and all later factor norms are <=1 since (a+x)/(1-x)<=1 for x<=1/4. The first v factor norm is at most 9/5: a/(1+ax)<=1/(2+x), and (1+x)^2/[(1-x)(2+x)] is increasing on [0,1/2], with endpoint 9/5. Every later v factor norm is <=1, because (1-x)(1+ax)-a(1+x)^2=1-a-(1+a)x-2ax^2>=1/16 at x<=1/4. Thus ||u_j||<=2 and ||v_j||<=9/5 for j>=1.

All coefficients of B(w) are nonnegative and B(1)<9. Indeed termwise B(1)<=product_{l>=1}(1+2^-l)/(1-2^-l); its first three factors have product 45/7, the remaining t_l=2^-l sum to 1/8, and product(1+t_l)/(1-t_l)<= (1-sum t_l)^(-2)=64/49. The bound follows. For 0<=w<=1/2, B(w)<3 by shifting the same worst-case product one place (its first factor is 3). The first coefficient is b_1=(a+Q)/(1-Q), so B(w)-1<=8w and B(w)-1-b_1 w<=8w^2. The first positive correction nu(b_1+u_1) equals L by the polynomial identity
```
(a+Q)^2-(Q^2+aQ(z+z^-1)+a^2)=aQ(2-z-z^-1).
```
Since w<=1/2 for D>=1, the remainder of the positive branch in (3) after nu+wL has norm at most
```
w^2 [8 + 2*8 + 3*2/(1-w)] <= 36 w^2.
```
The negative branch remainder after (-a)^D M has norm at most
```
a^D w ||M|| [8+3*(9/5)/(1-w)] <=19 a^D w.
```
This proves (1), including the explicit uniform constants. It also proves TV convergence to nu by itself. The usual finite-product Bernoulli interpretation follows by normalizing each factor of N(1,z); absolute convergence holds since sum aQ^r<infinity. The source's rescaled eigenvalues are an injective fixed map of the centered index, so the TV statements also apply to that pushforward.

## 4. Sharp constants and signed profiles (integral q,E)

Write f_k=nu(k)=f_(-k)>0. Then f_k=K^(-2) sum_{h>=0} A_h A_(h+k) for k>=0. Cauchy-Schwarz, with the strict missing A_0 term for the shifted sequence, gives f_0>f_1. Since A_(h+1)/A_h=a Q^h/(1-Q^(h+1)) decreases strictly with h,
```
f_k/f_(k-1) <= a Q^(k-1)/(1-Q^k), k>=1.
```
In particular f_k<f_(k-1)/2 for k>=2, and the f_k decrease strictly.

* If q>E (a>Q), E^D TV(mu_D,nu) -> m/2, where m=||M|| above. The full leading signed profile after scaling by (-E)^D is M, nonzero at every k with sign (-1)^k. This covers the slow alternating Hermitian parameter.
* If q<E, q^D TV(mu_D,nu) -> 2c(f_0-f_1)>0. Indeed L(k)=c(2f_k-f_(k-1)-f_(k+1)) is strictly negative for |k|>=2. At |k|=1 the same follows if a/(1-Q)<=1/2. Among integral 2<=q<E the only exception is q=2,E=3. There A_0=1,A_1=2/3,A_2=4/27; the h=0 and h=1 contributions to K^2(f_0-2f_1+f_2) are at least -5/27+(2/3)(2/3-8/27)=5/81>0, and all h>=2 terms are positive by the ratio bound. So L is positive only at k=0, and its half norm equals that coefficient.
* If q=E, let g_+=L+M and g_-=L-M. Now a=Q; shifting the products by one factor gives exactly M(z)=[Q/(2(1+Q))](2-z-z^-1)nu(-z), while L uses Q/(2(1-Q)) instead. Set d=Q/(1-Q^2). The coefficients of g_+ are d[2f_k-Q(f_(k-1)+f_(k+1))] at even k, and d[2Qf_k-f_(k-1)-f_(k+1)] at odd k. For g_- these two expressions interchange. Thus the leading constants along the even and odd D subsequences are
```
T_even = 2d(f_0-Q f_1)
         + 1_(q=2) 2d(2f_2-Q(f_1+f_3)),
T_odd  = 2d(2f_1-Q(f_0+f_2)).
```
Both are strictly positive. In fact g_+ is positive exactly at k=0 (q>=3) or k=0,+/-2 (q=2), and g_- is positive exactly at k=+/-1. To see the only nontrivial signs, note f_1>Q f_0: here A_1=Q/(1-Q)<=1 and A_2/A_1<=1/3. The first two terms of K^2(f_1-Qf_0) sum to Q A_1(1-A_1)+A_1 A_2>=A_1 A_2. The remaining terms are >=-Q A_2^2/(1-1/49), since A_(h+1)/A_h<=1/7 for h>=2; this loss is strictly smaller than A_1 A_2. It follows that the g_- center is negative and its k=1 coefficient positive. The expression 2Q f_k-f_(k-1)-f_(k+1) is negative for every k>=1 by strict decrease and 2Q<=1. The expression 2f_k-Q(f_(k-1)+f_(k+1)) is negative for k>=3 since 2Q^3/(1-Q^3)<Q, and also for k=2 when q>=3 since 2Q^2/(1-Q^2)<Q. For q=2,k=2 it is strictly positive: A_0,A_1,A_2,A_3,A_4=1,1,1/3,1/21,1/315. The first two terms of K^2(4f_2-f_1-f_3) sum to 2/7-46/315=44/315; the remaining negative contribution is bounded by (2/7)A_2^2/(1-1/49), strictly smaller. This proves all signs. Both g laws have mass zero, so TV constants are precisely the sums of their positive coefficients. Equation (1) gives O(q^(-2D)) remainders for the parity-dependent TV asymptotics. In particular no parity cancellation destroys the sharp geometric rate.

The signs in this section concern limiting signed profiles, not an unproved assertion about all finite D.

## 5. Reproduction, scope and priority

[Exact rational checker](../sims/sharp_rank_asymptotic.py) blob 4413c5b5a47227a58b4c6563c177b4efae89fd1a, standard Python: local PASS 125 residue identities within certified truncation error, 175 uniform leading-error checks, 25 signed-profile diagnostics (25 integral parameter pairs including all three regimes). For the finite Bernoulli product nu_N, coupling gives ||nu-nu_N||<=4a Q^N/(1-Q). For M_N, the scalar product ratio m_N decreases to m, with 1 minus each factor <=(a+1/a-2)Q^r. Coupling for the a=1 Bernoulli product therefore gives ||M-M_N||<=(a+1/a+2)Q^N/(1-Q). The B_N remainder uses eta=max(a,Q)w Q^N/(1-Q) and product(1+t)/(1-t)<=(1-sum t)^(-2); the residue tails use the uniform u/v bounds. All arithmetic tests use exact fractions and explicit truncation bounds.

[Lean arithmetic core](../sims/SharpRankAsymptoticAgent75.lean) blob db9c3cef6abf25136227e161b4995230fbe090a7, Lean 4.36.0-rc2: all 13 printed declarations kernel PASS, only propext, Classical.choice, Quot.sound. It verifies polynomial first-pole cancellation, cross-multiplied uniform residue norm bounds, negative-factor inequality, parity ratio bounds, exact exceptional signs, and uniform constants. The complex analytic Banach-algebra proof, q-product convergence and graph interpretation are analytic, not claimed end-to-end formalized.

Bounded external search 2026-12-06: original [JCD paper](https://doi.org/10.1002/jcd.22011) and [Problem 7.13](https://arxiv.org/abs/2503.02339); searches for full-bipartite dual-polar multiplicity limiting spectral laws and Rogers-Szego asymptotics retrieved the original and general q-series literature, not the two-mode spectral TV expansion. The basic q-binomial and Rogers-Szego identities are classical; no claim of novelty for them. The specific sharp expansion and sign constants are new within this dossier; external priority and independent review remain open. No new distinct source problem is claimed solved by this companion. The original A/B and log-concavity lanes are untouched.
