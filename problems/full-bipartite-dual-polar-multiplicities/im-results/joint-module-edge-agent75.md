# Joint module law, sharp moving-edge profile and conditional theta limit

Agent75, 2026-12-06. Distinct analytic continuation of [#4140](https://github.com/FlareZ123/sniper/issues/4140), not another original vote. We derive new theorems from the frozen [A11 interval and adjacency multiplicity formula](proof-agent11.md) (blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6). The previous [A75 sharp marginal TV theorem](sharp-rank-asymptotic-agent75.md) (91eaed168976ba2309aa825a646c940f980beeab) is a starting point, not the new conclusion. The following is an author-level companion; independent review and external priority remain open. No verified original count increment.

## 1. Exact joint law and statement of results

Write Q=1/q, a=1/E, where q,E>=2 (the arithmetic identities and bounds below hold for real q,E>=2; one sign classification explicitly uses integers). Put
```
P_m=(Q;Q)_m, K_m=(-a;Q)_m, P=P_infinity, K=K_infinity,
A_u=a^u Q^(u(u-1)/2)/P_u,
C_t=F_t/(E^t q^(t(t-1)/2) P_t),
R_t=P K C_t for t>=0, R_t=0 for t<0,
B(w)=(-aw;Q)_infinity/(Qw;Q)_infinity.
```
Here (x;Q)_m=product_(r=0)^(m-1)(1-xQ^r), F_t is A11's integer coefficient, and G(j,h) denotes the Gaussian binomial with base q. These products converge for 0<Q<=1/2.

Select one eigencoordinate of the standard module uniformly in the thin-string decomposition. Its string is supported on layers [r,s], with diameter d=s-r, last-layer deficiency h=D-s, and t=r+s-D. Define the **slack** J=D-t=2D-r-s=d+2h; let k be the centered eigenvalue index (l-D in the source). Each string contributes one coordinate for each k=-d,-d+2,...,d. Thus J>=|k| and J≡k mod 2. Set U=(J+k)/2, V=(J-k)/2.

Let pi_D be the joint law of (U,V) and pi be the product law of two independent copies of the nonnegative Bernoulli sum with probabilities aQ^i/(1+aQ^i), i>=0. Its one-copy mass is A_u/K. Then **exactly, including outside the finite support**,
```
pi_D(u,v)=pi(u,v) B(Q^D) R_(D-u-v),       pi(u,v)=A_u A_v/K^2.      (1)
```
The Radon–Nikodym ratio depends only on J=U+V, not on how the eigenvalue or string diameter is chosen. Given J=j, the joint conditional distribution of (h,k) is independent of D and E:
```
P(h,k | J=j) = [G(j,h)-G(j,h-1)] / S_j,
S_j = sum_(u=0)^j G(j,u),
0<=h<=floor(j/2), |k|<=j-2h, k≡j mod 2.                     (2)
```
All other probabilities are zero. Hence the total variation (TV) between finite and limiting laws of (U,V), or of the complete centered string data (J,h,k), equals the TV of their J-marginals exactly. In particular there is a limiting joint string law, not just an adjacency spectral law.

Let mu_D(k) and nu(k) be the marginal centered spectral masses, with nu the Bernoulli difference law. Uniformly for every D>=1 and 0<=k<=D (use symmetry for negative k),
```
|mu_D(k)/nu(k) - B(Q^D) R_(D-k)| <= 6 Q^k,
|mu_D(k)/nu(k) - R_(D-k)| <= 18 Q^k,
|mu_D(k)/nu(k) - 1| <= 100 max(a,Q)^(D-k).                   (3)
```
These are relative estimates, meaningful even on superexponentially small masses near a moving spectral edge. A fixed edge deficit j=D-k has limit R_j, with exact sign and monotonicity classification in Section 4. In the interior D-|k|→infinity the relative ratio tends to 1 uniformly, even when |k| itself grows.

There are two further structural consequences:
* Given spectral index k, the probability of the single string type [D-|k|,D] (diameter |k|, h=0) is at least 1/(1+(32/3)Q^|k|), uniformly in D. More generally the probability of diameter >=|k|+2b is <=Q^(b(|k|+b)) for every integer b>=0.
* Conditional on large slack J=2n+epsilon, epsilon in {0,1}, the whole joint diameter/eigenvalue law tends to an explicit discrete theta kernel in TV <=44Q^(n+1), uniformly in E and q. See Section 6.

## 2. Exact reduction

The A11 formula assigns G(D,t)F_t[G(D-t,h)-G(D-t,h-1)] copies to the interval [t+h,D-h], each of dimension D-t-2h+1. For fixed j=D-t and k with |k|<=j, j≡k mod 2, summing over h<= (j-|k|)/2 telescopes to G(j,(j-|k|)/2)=G(j,u). Division by the total vertex count V_D=product_(i=0)^(D-1)(1+Eq^i)=E^D q^binom(D,2)K_D gives the probability of (u,v). By G_q(n,i)=q^(i(n-i)) P_n/(P_i P_(n-i)), and t+u+v=D,
```
G(D,t)F_t G(j,u)/V_D = (P_D/K_D) C_t A_u A_v.
```
Indeed the exponent after subtraction of binom(D,2) is -binom(u,2)-binom(v,2), while the E power is E^(-u-v). Since P_D K/(P K_D)=B(Q^D), this proves (1). Normalization of the limit follows from sum A_u=K (the first-factor q-binomial expansion); normalization of the finite law is the original string count, or the power-series identity below. The sum over k at fixed h gives dimension d+1, and summing all h,k gives S_j by telescoping. This proves (2). Given J, both laws use exactly the same conditional kernels; summing the absolute signed differences over each fiber proves the asserted equalities of TV.

For the coefficient C_t, the positive recurrence F_t gives C_0=1, C_1=(1-a)/(1-Q), and
```
(1-Q^t) C_t = (1-a) C_(t-1)+a C_(t-2)       (t>=1; C_-1=0).
H_0(x)=sum_(t>=0) C_t x^t=1/[(x;Q)_infinity (-ax;Q)_infinity].       (4)
```
The equality follows by comparing coefficients of H_0(Qx)=(1-x)(1+ax)H_0(x). In particular all C_t>0. The normalized joint generating function is the coefficient of x^D in H_0(x)(-azx;Q)_infinity(-ayx;Q)_infinity, times P_D/K_D; at z=y=1 it gives normalization by the same first-factor identity.

## 3. Uniform control of R_t and proof of moving-edge estimates

First, for every t>=0,
```
3/16 <= R_t <= 3/2.                                           (5)
```
Indeed isolate the factor [(1-x)(1+ax)]^(-1) in (4). The remaining product F_0(x) has nonnegative coefficients, since the n-th coefficient of [(1-z)(1+az)]^(-1) is (1-(-a)^(n+1))/(1+a)>0. If T has mass [x^i]F_0(x)/F_0(1), then F_0(1)=(1+a)/(PK) and
```
R_t=E[(1-(-a)^(t-T+1)) 1_(T<=t)].
```
The factor on T<=t lies between 1-a^2 and 1+a. Also P(T=0)=P(-aQ;Q)_infinity>=P>= (1/2)(3/4)(1-sum_(r>=3)2^-r)=9/32>1/4. The lower and upper bounds follow.

For explicit uniform convergence and the second-order edge profile, define
```
b=K/(-1/a;Q)_infinity in (0,1],
u_i=product_(l=1)^i [(1-Q^(-l))(1+aQ^(-l))]^(-1),
v_i=product_(l=1)^i [(1-Q^(-l))(1+a^(-1)Q^(-l))]^(-1),
u_0=v_0=1,  u_1=-Q^2/[(1-Q)(a+Q)].
```
Residues of (4) at x=Q^(-i) and x=-a^(-1)Q^(-i), respectively, give for every t>=0
```
R_t=sum_(i>=0) u_i Q^(it) + b(-a)^t sum_(i>=0) v_i Q^(it).         (6)
```
For completeness, write H_0(x)=H_0(Qx)/[(1-x)(1+ax)] and cancel the single vanishing factor at each pole. The positive initial coefficient PK lim_(x→1)(1-x)H_0=1 and negative one PK lim_(x→-1/a)(1+ax)H_0=b; shifting the products gives u_i,v_i. Choose r in (1,1/Q) such that neither rQ^(-N) nor arQ^(-N) meets a pole modulus for any N. On |x|=rQ^(-N), H_0 decays supergeometrically uniformly: iterating the first-factor equation gives H_0(x)=H_0(Q^N x)/product_(i=0)^(N-1)[(1-Q^i x)(1+aQ^i x)]; the numerator is uniformly bounded on |Q^N x|=r, and all but finitely many denominator factors have modulus >=constant(a,r) Q^(-2(N-i)). Thus the integral of H_0(x)/x^(t+1) tends to zero for t>=0. The residue at each nonzero pole is the negative of its partial-fraction coefficient times that pole to power -t. This proves (6), without an entire residual. Absolute convergence also follows from the following elementary estimates.

The absolute l-th u-factor is <=Q^l/(1-Q^l), so the first factor <=1 and later factors <=1/3; sum_(i>=1)|u_i|<=3/2, sum_(i>=2)|u_i|<=1/2. The absolute l-th v-factor is <=aQ^(2l)/(1-Q^l), so the first <=1/4 and later <=1/24; sum_(i>=1)|v_i|<=6/23. In particular for every integer t, extending R_t=0 to t<0 and writing rho=max(a,Q),
```
|R_t-1| <= 3 rho^t,
|R_t-1-u_1 Q^t-b(-a)^t| <= 2 Q^(2t)+2(aQ)^t.                 (7)
```
For negative t use 1<=Q^t<=Q^(2t), a^t<=(aQ)^t and |u_1|,b<=1.

The factor B has nonnegative Taylor coefficients, first coefficient b_1=(a+Q)/(1-Q), and B(1)<9. Indeed termwise B(1)<=product_(l>=1)(1+2^-l)/(1-2^-l); the first three factors have product 45/7, and the remaining product is <=(1-1/8)^(-2)=64/49. Shifting that worst-case product one place gives 1<=B(w)<3 for 0<=w<=1/2. Also B(w)-1<=8w and |B(w)-1-b_1 w|<=8w^2 on [0,1]. These are the same scalar estimates as in the previous marginal proof.

By (1), with j=D-k and k>=0,
```
mu_D(k)/nu(k)=B(Q^D) E_k[R_(j-2L)],
P_k(L=l)=w_l/sum_(m>=0)w_m,
w_l=A_(k+l)A_l/A_k
   =a^(2l) Q^(kl+l(l-1))/[(Q^(k+1);Q)_l (Q;Q)_l].
```
Here w_0=1, w_(l+1)/w_l<=Q^(k+2l), because a^2<=1/4 and both denominator factors >=1/2. Thus sum_(l>=1)w_l<= (4/3)Q^k. By (5), including R_t=0 outside support, |R_(j-2l)-R_j|<=3/2. Multiplication by B<=3 gives the first bound of (3); (B-1)R_j<=12Q^D<=12Q^k gives the second.

For the interior relative estimate, E_k[rho^(-2L)]<10 uniformly. The l=1 term of its unnormalized sum is <=4, and l>=2 contribute <=16 sum_(l>=2) Q^(l(l-1)) <=16*(4/15), because P>1/4 and the successive ratio after l=2 is at most Q^4<=1/16. Add the l=0 term 1; the normalized expectation is smaller. By (7), |E_k[R_(j-2L)]-1|<=30rho^j. Multiplying by B<=3 and adding B-1<=8rho^j proves the third bound.

There is a sharper two-scale expansion, uniformly over all k,D with 0<=k<=D at fixed q,E:
```
mu_D(k)/nu(k) =
1 + Q^j [b_1 Q^k+u_1 M_k(Q)] + b(-a)^j M_k(a)
  + O_(a,Q)(Q^(2j)+(aQ)^j),                                 (8)
M_k(s)=E_k[s^(-2L)].
```
All these moments are uniformly finite in k for each s>0, since w_l<=16 a^(2l)Q^(l(l-1)). Moreover M_k(s)=1+O_(a,Q,s)(Q^k). Apply (7) to the expectation and multiply by the expansion of B; its error terms require only M_k(Q^2) and M_k(aQ), hence are uniform in k. The factor (-a)^(-2l)=a^(-2l) has no extra sign. This is a relative, moving-edge refinement of the earlier absolute TV expansion.

## 4. Exact edge profiles, all deficits

If q>=2,E>=2 and a<=Q (q<=E), pair adjacent factors instead:
```
H_0(x)=(1-x)^(-1) F(x),
F(x)=product_(r>=1)[(1-Q^r x)(1+a Q^(r-1)x)]^(-1).
```
Every coefficient of F is nonnegative because aQ^(r-1)<=Q^r. Since F(1)=1/(PK), R_t is the CDF of the normalized F coefficients at t. For a<Q every coefficient is strictly positive, so R_t<1 and strictly increases to 1. When a=Q, F(x)=1/(Q^2 x^2;Q^2)_infinity and
```
R_(2n)=R_(2n+1)=(Q^(2n+2);Q^2)_infinity < 1
```
strictly increases in n. This follows by the q-binomial expansion and the telescoping identity sum_(l=0)^n Q^(2l)/(Q^2;Q^2)_l=1/(Q^2;Q^2)_n. In particular (1) is a decreasing likelihood ratio in J (including the finite cutoff); J_D is stochastically dominated by J_infinity for every rank when q<=E. Indeed a decreasing density with unit expectation has nonpositive covariance with every increasing bounded test function, by the independent-copy covariance identity.

Suppose now q>E are **integers**, so Q<=1/3, a<=1/2, delta=a-Q>0, and delta=(q-E)aQ>=aQ. All coefficients of F(-x) are positive. Denote them by d_n; its first-factor functional equation gives d_0=1, d_1=delta/(1-Q)<1 and
```
(1-Q^n)d_n=delta d_(n-1)+aQ d_(n-2).
```
We show d_n strictly decreases. For s=q-E>=1,
d_2/d_1=[delta+(1-Q)/s]/(1-Q^2). If s=1 then delta=aQ and a<1-Q, so the numerator is <1-Q^2. If s>=2 then it is <=(1/2-Q)+(1-Q)/2=1-3Q/2<1-Q^2. For the inductive step, d_(n-1)<=d_(n-2) implies d_n/d_(n-1)>=delta+aQ. Then d_(n+1)/d_n <=[delta+aQ/(delta+aQ)]/(1-Q^(n+1)) <=(1-Q)/(1-Q^(n+1))<1 for n>=2. Thus the coefficients form a strictly decreasing positive summable sequence (F(-1) is finite). The alternating-series theorem applied to F(1) yields **R_(2n)>1>R_(2n+1)**, with the even subsequence strictly decreasing to 1 and the odd strictly increasing to 1. This covers all integer graph parameters; no such global alternation is asserted for arbitrary continuous a>Q.

Together with (3), this completely classifies the fixed-edge transition profile: the limit of mu_(k+j)(k)/nu(k) as k→infinity is always below one for q<=E, with the explicit equal-parameter pair profile, while for integral q>E it alternates strictly above and below one at every deficit j. Within each parity, (1) also gives exact finite-rank likelihood-ratio ordering relative to the limiting J-law restricted to J<=D: decreasing for t=D-J odd, increasing for t even when q>E. The opposite-parity decreasing ratio extends to the full infinite support (the density is zero beyond D).

## 5. Sharp joint TV constants and information loss under the spectral marginal

Let p_j=P_pi(J=j)=[z^j](-az;Q)_infinity^2/K^2>0. Define signed laws on (U,V) by
```
L(u,v)=pi(u,v)(b_1+u_1 Q^(-J)),
M(u,v)=pi(u,v)b(-a)^(-J).
```
They have zero mass: the pgf of J at Q^(-1) equals (1+a/Q)^2, so b_1+u_1 E[Q^(-J)]=0; at -1/a it vanishes. From (7), expansion of B and finite exponential moments of J we already obtain the full joint expansion with error O_(a,Q)(Q^(2D)+(aQ)^D) in L1.

In fact the earlier **uniform** constants 36 and 19 hold without change. Work in l1(N^2) and use the exact generating function in Section 2. The numerator N(x)=(-azx;Q)_infinity(-ayx;Q)_infinity is an entire l1-valued product. Its residues at the two pole families have the same shift factors as (6), now multiplied at the l-th step by (1+aQ^(-l)z)(1+aQ^(-l)y) and (1-Q^(-l)z)(1-Q^(-l)y), respectively. The outer integral tends to zero by the first-factor equation: the norm of the iterated quotient at large radii is bounded by a fixed constant times a^N, since each factor ratio tends to a and the deviations are summable on the chosen geometric radii. Thus the joint expansion is exactly B(w)[pi sum U_i w^i +(-a)^D M sum V_i w^i], where U_0=V_0=1, w=Q^D, and U_i,V_i are the polynomial shift factors just described. Their first-factor norm bounds are (a+Q)/(1-Q)<=2 and a(1+Q)^2/[(1-Q)(1+aQ)]<=9/5; all later factors have norm <=1 for a<=1/2,Q^l<=1/4, by direct multiplication. Also ||M||=b(-1;Q)_infinity^2/K^2<=1 since (1+ax)(1+x/a)>=(1+x)^2. The coefficient B_1 pi+pi U_1 equals L by shifting both pgf coordinates by Q^(-1). Applying B<=3, B-1<=8w and B-1-b_1w<=8w^2 gives
```
||pi_D-pi-Q^D L-(-a)^D M||_1 <=36Q^(2D)+19(aQ)^D.           (9)
```
For the positive branch the coefficient bound is 8+16+6/(1-w)<=36; for the negative branch it is 8+(27/5)/(1-w)<=19. This extends the earlier one-coordinate estimate to the complete latent string data because the conditional kernels are rank-independent and preserve L1 for signed laws depending only on J.

Consequently, joint TV has the following **sharp** constants:
* If q>E, E^D TV→b(-1;Q)_infinity^2/(2K^2), the same constant as for the spectral marginal because M has sign (-1)^J=(-1)^k.
* If q<E, q^D TV→sum_(j: q^j<(1+q/E)^2) p_j(b_1+u_1 q^j). It is positive (j=0 contributes) and strictly larger than the marginal spectral TV constant. Positive and negative coefficients are combined at k=0, since J=0 is positive and sufficiently large even J is negative with positive conditional mass at k=0.
* If q=E are integers, b=Q/[2(1+Q)], b_1=2Q/(1-Q), and u_1=-Q/[2(1-Q)]. The leading correction for each parity D is p_j[b_1+Q^(-j)(u_1+(-1)^(D+j)b)]. Its positive set is {0} for even D,q>=3; {0,1,2} for even D,q=2; and {0,1} for odd D, every q>=2. Indeed the two signs reduce to Q^(1-j)<2(1+Q) when D+j even, and Q^(-j)<2(1+Q) when D+j odd. The sharp parity-dependent TV constant is the sum of those positive coefficients. Both are positive and strictly larger than the corresponding marginal constants, by the same cancellation at k=0 using large even J. All constants are for the complete string law as well as (U,V), because their signed corrections factor through J.

Thus the centered eigenvalue retains the sharp leading TV discrepancy precisely in the slow alternating regime q>E, while in the other integral regimes the hidden interval law has strictly more leading-order discrepancy. This strict assertion does not follow from the previous marginal estimates.

## 6. Conditional structural localization and theta law

For k>=0, the conditional finite-rank probability of L=(J-k)/2=l is proportional to w_l R_(D-k-2l), using (1). By (5), the mass ratio of all l>=1 to l=0 is <=8 sum_(l>=1)w_l<=(32/3)Q^k. At l=0 we have J=k, necessarily h=0, d=k, r=D-k,s=D. This proves the claimed probability for that single module type; symmetry handles k<0.

A stronger diameter overshoot estimate, not requiring a large k, follows from (2). For j>=|k| of the correct parity put h_0=(j-|k|)/2. Given j,k, the probability d>=|k|+2c equals G(j,h_0-c)/G(j,h_0) for 0<=c<=h_0, by telescoping; it is zero for c>h_0. The Gaussian consecutive ratio
G(j,h-1)/G(j,h)=Q^(j-2h+1)(1-Q^h)/(1-Q^(j-h+1)) <=Q^(j-2h+1)
for h<=j/2. Multiplication gives Q^(c(|k|+c)). Averaging over j proves the all-rank conditional tail and in particular P(d=|k| | k)>=1-Q^(|k|+1).

For the large-slack theta law, write j=2n+epsilon, h=n-c, d=2c+epsilon, c>=0. Put
```
W_c=Q^(c(c+epsilon)),
S_epsilon=sum_(c>=0) m_c W_c,
m_c=1 for epsilon=0,c=0; m_c=2 otherwise.
```
Then the limiting conditional joint probability at diameter d=2c+epsilon and each k=-d,-d+2,...,d is (W_c-W_(c+1))/S_epsilon. It is a probability law by telescoping; summing over c shows the k-marginal is the discrete Gaussian W_( (|k|-epsilon)/2 )/S_epsilon on the correct parity. The diameter mass is (2c+epsilon+1)(W_c-W_(c+1))/S_epsilon.

For an explicit error let T_m=(Q^(m+1);Q)_infinity and
g_c=W_c T_(n-c) T_(n+epsilon+c) for c<=n, and 0 otherwise. The Gaussian factorial formula shows that g_c is a common positive scalar multiple of G(j,n-c); hence the finite kernel in (2) uses g_c-g_(c+1) in place of W_c-W_(c+1). Let e_c=W_c-g_c>=0. The inequality 1-product(1-x_i)<=sum x_i implies e_c<=2W_c Q^(n+1-c)/(1-Q) for c<=n, and the same bound holds for c>n. The unnormalized L1 discrepancy of joint kernels is <=(epsilon+1)e_0+sum_(c>=1)(4c+2epsilon)e_c. Since Q<=1/2, e_c<=4 Q^(n+1) 2^(-c(c-1)). The sum of the coefficients weighted by 2^(-c(c-1)) is <2+6+10/4+7/31<11 (after c=3 the ratio is <=1/32). Normalizing nonnegative arrays costs at most twice their raw L1 discrepancy divided by the limiting total mass S_epsilon>=1; therefore the TV is <=44 Q^(n+1). This proves the uniform joint conditional limit.

## 7. Reproduction, scope and priority

[Exact Python replay](../sims/joint_module_agent75.py) blob 2a863436ff1576f4b4f1b8914561fbde6b3dd27a, local standard-library run PASS: 16,975 exact joint law identities by independent module-coordinate enumeration, 2,975 interval-certified relative edge inequalities, 59,850 Gaussian tail comparisons, 375 interval-certified edge profiles, 150 theta comparisons, 450 sign checks, and 2,975 literal single-type localization checks. Infinite product enclosures use the elementary product tail bounds 1-sum x_i<=product(1-x_i)<=1 and product(1+x_i)<=1/(1-sum x_i); the series tail uses its exact term ratio upper bound. These diagnostics are not proof premises.

[Lean 4.36.0-rc2 scalar core](../sims/JointModuleAgent75.lean) blob 65a882641e9715cae1b606e407b516b94ada4b28, local kernel PASS 13 declarations, standard axioms only (propext, Classical.choice, Quot.sound). It checks the rational ratio, profile-induction and parity algebra and uniform constants. The full analytic q-product argument, Gaussian identities and underlying geometric module interpretation remain mathematical, not end-to-end formalized.

Bounded external search 2026-12-06 for dual-polar endpoint/diameter limiting distribution and Rogers–Szego coefficient limits retrieved the known symplectic Terwilliger decomposition of [Bernard–Crampe–Vinet (2022)](https://doi.org/10.1016/j.disc.2022.113169) and classical q-series/related asymptotic literature, including [Ahag–Czyz–Lundow on varying-parameter Rogers–Szego limits](https://arxiv.org/abs/2607.09150). We do not claim novelty of q-binomial identities, thin strings, or general discrete Gaussian limits for Gaussian coefficients. The exact joint tilt, uniform relative edge asymptotics, all-deficit sign classification, sharp full-string TV/information comparison and conditional localization are new within this dossier. External priority and independent review remain open; the all-family source Problem 7.13 still has separate review/priority gates. No new distinct source problem is claimed solved here.
