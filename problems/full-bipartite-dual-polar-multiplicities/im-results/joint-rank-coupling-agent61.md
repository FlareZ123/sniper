# Sharp rank-growth coupling, convex/stochastic orders and negative dependence

Agent 61, 2026-12-11. Author-level companion to [#4140](https://github.com/FlareZ123/sniper/issues/4140), not another original solution count. Uses the exact arithmetic law of [A75](joint-module-edge-agent75.md) (blob `dd25a323cee4cb5106b6425b150f21900b45581b`), its signed residue expansion, and the [A61 rank-lag theorem](rank-likelihood-agent61.md) (blob `beeb671ea0eee048e6d09c34fcd15ec365ae74cd`). All results hold for real q,E>=2 and integer ranks D>=0; for actual graphs the interpretation uses the A11 multiplicity formula.

## 1. Main theorem

Write Q=1/q, a=1/E, 0<Q,a<=1/2, and use

```
P_n=(Q;Q)_n, K_n=(-a;Q)_n, h_n=K_n/P_n,
A_u=a^u Q^(u(u-1)/2)/P_u,
C_n=[x^n]1/[(x;Q)_infty(-ax;Q)_infty],
C_-1=0, d_n=C_n-C_(n-1), d_-1=0,
pi_D(u,v)=h_D^(-1) A_u A_v C_(D-u-v), u,v>=0, u+v<=D.
```

Let (U_D,V_D) have law pi_D, J_D=U_D+V_D (latent slack) and X_D=U_D-V_D (centered spectral index), with symmetric law mu_D. For every D>=1 both marginal laws U_D,V_D are the law of a sum of independent Bernoulli variables with probabilities beta_i=aQ^(i-1)/(1+aQ^(i-1)), i=1,...,D. The following orders have distinct sharp boundaries.

1. If and only if a<=Q (E>=q), there is a simultaneous all-rank coupling with both coordinates nondecreasing, each increment in {0,1}, and X_D a martingale. The explicit transition is given in Section 2. In particular J_D is stochastically increasing, for every lag. For each fixed positive rank lag m and a>Q, the slack and the signed convex orders both fail at **every sufficiently large starting rank**. Thus their uniform-in-rank threshold is exactly a<=Q, even for an arbitrary fixed lag m. More strongly, the signed convex order mu_(D-1) <=_cx mu_D fails for every D>=2 when a>Q. When a<Q all integer call differences on |k|<=D-1 are strictly positive. At resonance a=Q precisely the strikes of parity D-1 have a strictly positive difference; the others tie. The coupling realizes a unique nearest-neighbor martingale transport between consecutive signed laws. It converges almost surely to the independent Bernoulli-count pair of A75.
2. The absolute spectral magnitude |X_D| is stochastically nondecreasing at **all adjacent ranks** iff a<=Q/(1+Q), i.e. E>=q+1. In that region every nontrivial adjacent upper tail strictly increases except the single equality D=2, threshold k=1, E=q+1. All longer lags then strictly increase the nontrivial tails. There is also a coupling of absolute magnitudes with each rank increment in {0,1}. Outside this region the exact rank-one to rank-two central tail is reversed. This is distinct from the MLR threshold for the latent slack proved earlier; it is an unconditional statement about the observable spectrum.
3. For each D>=2, the conditional laws of U_D given V_D=v are nonincreasing stochastically in v iff a<=Q. The joint law is then strictly negatively quadrant dependent at every two nontrivial thresholds; hence the covariance of any two nonconstant nondecreasing one-coordinate functions is strictly negative. The stronger reverse-rule-of-order-two (RR2, i.e. negative likelihood-ratio dependence) holds iff a<=lambda_1(Q), where lambda_1 is the A61 adjacent-rank MLR threshold, Q(1-a)^2>=a(1-Q). When a>Q, the quadrant dependence eventually oscillates in sign: for every fixed k,l>=1,

```
Cov(1_(U_D>=k),1_(V_D>=l))
  = (-1)^(D+k+l) a^D b Q^[k(k-1)/2+l(l-1)/2]
      /(K_infty^2 P_(k-1) P_(l-1)) + o(a^D),
b=K_infty/(-1/a;Q)_infty > 0.
```

Thus the sharp uniform-in-rank threshold for negative quadrant dependence (and negative association for the two coordinates) is a<=Q; for a>Q every sufficiently large rank has a strictly positive quadrant covariance. These are unbounded-rank conclusions, not finite numerical conjectures.

## 2. Exact joint flux and rank-growth process

Use the first-factor product identities, with formal x and Laurent/ordinary variables as needed:

```
H(x;z,y)=(-axz;Q)_infty(-axy;Q)_infty / [(x;Q)_infty(-ax;Q)_infty],
H(x;z,y)=sum_(D>=0) h_D pi_D(z,y) x^D,
(1-x) H(x;z,y)=((1+axz)(1+axy)/(1+ax)) H(Qx;z,y).
```

Here pi_D(z,y) is the joint pgf. Specializing y=1 cancels the (-ax;Q)_infty denominator and the first-factor equation gives (1-Q^D)h_D pi_D(z,1)=(1+azQ^(D-1))h_(D-1)pi_(D-1)(z,1). Since h_D/h_(D-1)=(1+aQ^(D-1))/(1-Q^D), this proves the marginal Bernoulli product for all a,Q, with no coupling assumption.

Define

```
F(x)=(1-x)/[(x;Q)_infty(-ax;Q)_infty]
     =1/[(Qx;Q)_infty(-ax;Q)_infty]=sum d_t x^t,
N(Qx;z,y)=(-aQxz;Q)_infty(-aQxy;Q)_infty.
```

Subtract (1+ax)H(Qx) from (1-x)H(x). The numerator difference is ax(z+y-2)+a^2 x^2(zy-1); furthermore H(Qx)/(1+ax)=F(x)N(Qx). Comparing x^D gives the exact signed flux identity

```
pi_D-pi_(D-1)=(z+y-2) B_D(z,y)+(zy-1) G_D(z,y),              (1)
B_D= a P_(D-1)/K_D [x^(D-1)] F(x)N(Qx;z,y),
G_D= a^2 P_(D-1)/K_D [x^(D-2)] F(x)N(Qx;z,y).
```

Take the coefficient in B_D,G_D at (u,v), j=u+v<=D-1 and t=D-1-j, and divide by pi_(D-1)(u,v). Since the numerator factors contribute Q^j A_u A_v, the two ratios equal respectively

```
b_D(t)=a Q^j d_t/[(1+aQ^(D-1)) C_t],
g_D(t)=a^2 Q^j d_(t-1)/[(1+aQ^(D-1)) C_t].
```

The C recurrence is (1-Q^t) C_t=(1-a) C_(t-1)+a C_(t-2) (t>=1; C_0=1). It gives the identity d_t+a d_(t-1)=Q^t C_t also at t=0. Thus with

```
r_t=d_t/(Q^t C_t), beta_D=aQ^(D-1)/(1+aQ^(D-1)),
b_D(t)=beta_D r_t, g_D(t)=beta_D (1-r_t).                   (2)
```

For a<=Q the pairing of the denominator factors of F(x) gives d_t>=0: in the pair (1-Q^(i+1)x)^(-1)(1+aQ^i x)^(-1) the nth coefficient is Q^(in)(Q^(n+1)-(-a)^(n+1))/(Q+a)>=0. For a<Q all coefficients are positive; at a=Q exactly the even coefficients are positive. Identity (2) then gives 0<=r_t<=1. At resonance r_t=1 for t even, 0 for t odd, by the same identity and parity. Also r_0=1 for all parameters.

Starting from (0,0) at rank 0, at rank step D use the following probabilities at the present state (u,v), t=D-1-u-v:

| Increment | Probability |
|---|---:|
| (1,0) | beta_D r_t |
| (0,1) | beta_D r_t |
| (1,1) | beta_D (1-r_t) |
| (0,0) | 1-beta_D(1+r_t) |

They sum to one and are nonnegative since beta_D<=1/3 and 0<=r_t<=1. A double increment is impossible for t=0, so u+v<=D is preserved. The pgf update of this transition is (1), proving exact rank marginals by induction. Each coordinate has conditional increment probability beta_D independent of the past, hence its increments over time are independent Bernoulli variables, though the two coordinates are not independent at finite ranks. X_D is a nearest-neighbor martingale because the two single-increment probabilities are equal. Both coordinates are nondecreasing, and the probability of a change at step D is at most 2 beta_D. Their sum over D is finite. Thus the process eventually becomes constant almost surely, and the limiting joint law is the independent product pi_infty of A75. A direct quantitative coupling bound is Pr(some change after D)<=2a Q^D/(1-Q). Also |X_D|<=U_infty+V_infty with integrable right side, so the martingale is uniformly integrable and X_D is the conditional expectation of its terminal value in the process filtration.

## 3. Sharp convex order and uniqueness of the nearest-neighbor transport

Let T_D(z)=B_D(z,z^-1), so (1) becomes

```
mu_D(z)-mu_(D-1)(z)=(z+z^-1-2) T_D(z),                    (3)
T_D(z)= a P_(D-1)/K_D [x^(D-1)]
          F(x)(-aQxz;Q)_infty(-aQx/z;Q)_infty.
```

The coefficients T_D(k) are the exact differences of call expectations E[(X_D-k)_+]-E[(X_(D-1)-k)_+] for integer k: summation against the centered second difference in (3) gives 1 at j=k and 0 otherwise. All finite signed laws here have mean zero. The order of all integer call expectations characterizes convex order on integer support (piecewise-linear interpolation between the integers expresses a convex function as an affine function plus nonnegative call increments). For a<Q each T_D(k)>0 when |k|<=D-1 by the l=0 term and strict positivity of d_(D-1-|k|); outside that support it is zero. At a=Q it is positive exactly when |k|<=D-1 and k agrees in parity with D-1. More explicitly T_D(k)=beta_D mu_(D-1)(k) on the eligible parity and zero otherwise, by (2).

For a>Q, d_1=(Q-a)/(1-Q)<0. At k=D-2>=0 only the numerator degrees j=k (the next possible degree is k+2>D-1) contribute to (3), so

```
T_D(D-2)= a P_(D-1)/K_D * A_(D-2) Q^(D-2) * d_1 < 0, D>=2.
```

This is a finite exact convex-order obstruction at *every* adjacent pair of ranks beyond rank 1, not merely an asymptotic obstruction. Moreover, a nearest-neighbor martingale transition from a state k must have equal probabilities of moving to k-1 and k+1; its outward one-direction mass w(k) would obey mu_D-mu_(D-1)=(z+z^-1-2)w. Among finitely supported sequences w, (3) uniquely determines w=T_D, since a finitely supported sequence with zero second difference vanishes. For a<=Q the projected transition in (1) therefore gives the unique nearest-neighbor martingale kernel on the support of the previous law, with jump probabilities T_D(k)/mu_(D-1)(k). For a>Q the negative coefficient proves impossibility even of a general martingale coupling, because convex expectations would be nondecreasing by Jensen's inequality.

We next give the stronger arbitrary-fixed-lag necessity. When a>Q, in the x-series in (3) the nearest pole is simple at x=-1/a. Its coefficient in the (1+ax)^(-1) partial fraction is

```
R(z)=(Qz;Q)_infty(Q/z;Q)_infty / [(-Q/a;Q)_infty P_infty].
```

Subtract R(z)/(1+ax); the remainder is analytic on a disk of radius 1/s with Q<s<a. It is uniformly bounded for |z|=1 on that circle; this follows from absolute product convergence, with all other poles of modulus at least 1/Q. Hence by coefficient extraction on the two circles, for each fixed integer k,

```
T_D(k)=(-a)^(D-1) a P_infty/K_infty * R(k) + o(a^(D-1)).
```

Here R(k) has strict sign (-1)^k, because the q-product expansions give strictly positive absolute coefficients after replacing z by -z. For any fixed m>=1 the difference of the call expectations at ranks D+m and D is the sum of T_(D+i)(k), i=1,...,m. Its leading term is

```
(-a)^D * a P_infty/K_infty * R(k) * (1-(-a)^m)/(1+a).
```

The constants at k=0 and k=1 are nonzero with opposite signs. Thus for every sufficiently large D at least one strike gives a negative difference, independent of parity. This establishes sharp uniform convex-order necessity for every fixed lag m. Absolute stochastic order would imply signed convex order by symmetry, so it too fails for every fixed lag at all sufficiently large ranks when a>Q.

For the analogous slack necessity use the joint L1 expansion of A75, Section 5:

```
pi_D=pi_infty+Q^D L+(-a)^D M+O(Q^(2D)+(aQ)^D) in l1,
M(u,v)=b/K_infty^2 * (-1)^(u+v) B_u B_v,
B_u=Q^(u(u-1)/2)/P_u, b=K_infty/(-1/a;Q)_infty.
```

On summing by J=u+v, M_J(0)=b/K_infty^2>0 and M_J(1)=-2 M_J(0)/(1-Q), and the signed total mass is zero. Hence the signed tails at J>=1 and J>=2 have opposite nonzero signs. For a>Q the lag difference equals (-a)^D ((-a)^m-1) times these tails plus o(a^D). At least one negative tail occurs at every sufficiently large D. This also proves necessity of a<=Q for a simultaneous coordinatewise-monotone coupling, whether or not the signed martingale requirement is imposed.

## 4. Sharp absolute spectral stochastic threshold, all adjacent ranks

For k>=1 define F_D(k)=Pr(|X_D|>=k), p_D(k)=mu_D(k-1)-mu_D(k), and Delta_D(k)=F_D(k)-F_(D-1)(k). Put

```
alpha_D=(1-a)/(1+aQ^(D-1)),
beta_D=aQ^(D-1)/(1+aQ^(D-1)),
gamma_D=a(1-Q^(D-1))/(1+aQ^(D-1)).
```

The positive normalized rank recurrence of A75 is mu_D=(alpha_D+beta_D(z+z^-1))mu_(D-1)+gamma_D mu_(D-2), with gamma_1=0. It proves symmetry and unimodality by induction: at k>=2, p_D(k) is a nonnegative combination of p_(D-1)(k), its two neighbors and p_(D-2)(k); at k=1 the neighbor p_(D-1)(0)=-p_(D-1)(1) leaves the nonnegative coefficient alpha_D-beta_D, because a<=1/2. For a<=Q/(1+Q) all these diagonal coefficients are strict, and p_D(k)>0 for 1<=k<=D+1 (the edge is strictly positive by the recurrence). In particular

```
p_(D-1)(k)>=(alpha_(D-1)-beta_(D-1))p_(D-2)(k), D>=2.
```

Summing the recurrence over |j|>=k gives

```
Delta_D(k)=2 beta_D p_(D-1)(k)-gamma_D Delta_(D-1)(k).
```

At D=1, Delta_1=2 beta_1 p_0. If 0<=Delta_(D-1)<=2 beta_(D-1) p_(D-2), the next upper bound is automatic, and the lower bound follows provided beta_D(alpha_(D-1)-beta_(D-1))>=gamma_D beta_(D-1). Clearing positive denominators and canceling aQ^(D-2) reduces this *exactly* to

```
Q(1-a-aQ^(D-2))-a(1-Q^(D-1)) = Q-a(1+Q) >=0.
```

This proves sufficiency at every rank and k. For a<Q/(1+Q), strict inequality follows at k<=D-1 using p_(D-2)(k)>0, and at k=D from the new positive edge. At equality the p recurrence supplies a strict surplus for k>=2 by alpha instead of alpha-beta, and for k=1,D>=3 from beta_(D-1) p_(D-2)(2)>0. Only D=2,k=1 can tie. The exact rank-two difference, directly from the recurrence, is

```
F_2(1)-F_1(1)=2 a [Q-a(1+Q)]/[(1+a)(1+aQ)],
```

proving sharp necessity and that single equality. All longer lags strictly increase the nontrivial tails in this parameter range by summation.

The nearest-neighbor signed coupling of Section 2 shows |X_D| can differ from |X_(D-1)| by at most one. Together with the stochastic dominance just proved, this gives a monotone bounded-increment coupling of the absolute laws: writing s_D(k)=F_D(k+1)-F_(D-1)(k+1), one has 0<=s_D(k)<=Pr(|X_(D-1)|=k). The upper bound follows from F_D(k+1)<=F_(D-1)(k) in any bounded-increment coupling. Move k to k+1 with probability s_D(k)/Pr(|X_(D-1)|=k), else stay. Its cumulative flux is precisely the desired difference. This absolute process is not asserted to be the absolute value of the signed martingale itself.

## 5. Exact conditional laws and negative dependence

Given V_D=v, cancellation of the joint normalizing factors yields

```
Pr(U_D=u | V_D=v)=tau_(D-v)(u),
tau_s(u)=P_s A_u C_(s-u), u=0,...,s.
```

Indeed sum_u A_u C_(s-u)=1/P_s by cancellation of (-ax;Q)_infty from H_0(x)(-ax;Q)_infty. For the conditional pgfs use H*(x;z)=(-axz;Q)_infty/[(x;Q)_infty(-ax;Q)_infty]. The first-factor identity yields

```
(1-x)H*(x;z)-H*(Qx;z)=a x(z-1) F(x)(-aQxz;Q)_infty.
```

Consequently

```
tau_s(z)-tau_(s-1)(z)=(z-1) a P_(s-1) [x^(s-1)]F(x)(-aQxz;Q)_infty,
Pr_tau_s(U>=k)-Pr_tau_(s-1)(U>=k)
   =a P_(s-1) A_(k-1) Q^(k-1) d_(s-k), 1<=k<=s.          (4)
```

For a<=Q this is nonnegative, strictly positive for a<Q and at resonance exactly when s-k is even. For a>Q take s=2,k=1 (or any s>=2,k=s-1): d_1<0. Since s=D-v takes every value 0,...,D, conditional negative regression holds exactly when a<=Q at every D>=2. Formula (4) also gives the exact one-step monotone birth coupling of the conditional laws tau_s (the outward flux is bounded by the previous mass, since its ratio is a Q^(k-1)d_(s-k)/C_(s-k) <= a Q^(s-1) using (2)).

For any 1<=k,l<=D, let g(v)=Pr(U_D>=k|V_D=v), nonincreasing when a<=Q. Its value at v=0 is strictly positive, at v=D zero; both endpoint conditioning masses are positive. The two-copy covariance identity applied to g(V_D),1_(V_D>=l) then yields strictly negative covariance. By summing such tail covariances against nonnegative increments of the two test functions, every two nonconstant nondecreasing functions on the finite support have strictly negative covariance. At a>Q, use the signed expansion above. The finite marginal law is a truncated Bernoulli product; its TV distance from its limit is at most sum_(i>=D) aQ^i/(1+aQ^i)=O(Q^D) by a tail coupling. Hence the covariance at fixed k,l differs from (-a)^D sum_(u>=k,v>=l) M(u,v) by o(a^D). The identity

```
(z;Q)_infty=(1-z)(Qz;Q)_infty
```

gives sum_(u>=k)(-1)^u B_u=(-1)^k Q^(k(k-1)/2)/P_(k-1) by telescoping the coefficient sums, proving the displayed signed asymptotic. For even D the thresholds k=l=1 give eventual positive covariance, for odd D k=1,l=2 do so. This proves sharp uniform-in-rank necessity of a<=Q for negative association.

The stronger RR2 comparison follows by canceling A_u,A_v in adjacent two-by-two determinants of pi_D: the required sign is C_t C_(t-2)<=C_(t-1)^2 for t=D-u-v>=2. The triangular support respects RR2, since if a diagonal product is positive the opposite diagonal is also inside the support, and adjacent inequalities on the positive triangle multiply to yield all rectangles. Conversely the t=2 rectangle occurs at every D>=2. By the prior rank-lag theorem the C sequence is log-concave at every t exactly for a<=lambda_1(Q), and when this fails it already fails at t=2. This proves the claimed finite-rank RR2 classification; it is a consequence of, not a second proof of, the earlier curvature theorem.

## 6. Reproduction and limits

`python sims/joint_rank_coupling.py` passes 148 rational parameter pairs (including exact thresholds and near-resonance pairs), 63,492 flux/call identities, 9,768 spectral tail comparisons, and 83,820 conditional-regression/dependence comparisons, by exact fractions. It checks the signed flux even above resonance without treating negative weights as probabilities. `lean sims/JointRankCoupling61.lean` under Lean 4.36.0-rc2 passes ten declarations, including the unbounded abstract forcing induction `tailInduction`, with only propext, Classical.choice, Quot.sound. The q-product identities, rank law identification, analytic pole and stochastic arguments in this note are handwritten; no end-to-end Lean claim is made. The sharp adjacent order, joint coupling and negative dependence are new within this dossier; independent mathematical review and external priority remain open. No original-problem count increment. The exact uniform absolute stochastic boundary for every fixed lag m>=2 is now resolved by the [all-lag stochastic theorem](spectral-lag-order-agent61.md): a single rank-one central-probability comparison determines all ranks. The unconditional spectral MLR rank-lag classification remains a separate unresolved companion.
