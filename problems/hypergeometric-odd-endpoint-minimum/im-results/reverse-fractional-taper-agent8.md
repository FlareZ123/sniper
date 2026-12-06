# Reverse taper beyond the geometric radius, fractional tapers, and finite hypergeometric concavity

Agent 8, 2026-12-06, issue #4119 lane C. Author-level analytic partial result for Dencil arXiv:2612.04540v1 Conjecture 24.1. No original-solution count; the separate coefficient-positivity question is not addressed here.

## 1. Untapered-radius concavity lemma (new)

Let N be positive even, f_{-2}=f_{-1}=0, and let f_0,...,f_{N-2} be nonnegative and nondecreasing with nonincreasing first differences d_j=f_j-f_{j-1} (including d_0=f_0). The unused f_{N-1} can be arbitrary. Then
```
sum_{k=1}^N f_{N-k} [U_{k-1}(x)-U_{k-1}(-1)] >= 0  (-1<=x<=1).
```
More precisely the gap is >= 2(1+x)d_{N-2} sum_{i=0}^{N/2-1} U_i(x)^2. In particular it is strict for x>-1 and d_{N-2}>0.

Proof. Write F(w)=sum f_j w^j (extend arbitrarily beyond the needed order), H(w)=(1-w)^2 F(w)=sum h_j w^j. The generating function of U gives the exact gap divided by 2(1+x) as
```
[w^(N-2)] H(w)/[(1-w^2)^2 (1-2xw+w^2)].
```
This follows by subtracting 1/(1+w)^2 from 1/(1-2xw+w^2) and factoring 2(1+x)w. The equality after multiplication is polynomial, including x=-1. Let G_l be the coefficients of the denominator reciprocal in the displayed formula. The product identity U_i U_j=sum_{h=0}^{min(i,j)} U_{i+j-2h} (directly from the recurrence or sine formula) gives
```
G_{2m}=sum_{j=0}^m U_j^2,
G_{2m+1}=sum_{j=0}^m U_j U_{j+1}.
```
For every l<=2m, |G_l|<=G_{2m}: even indices by nesting, odd indices by Cauchy-Schwarz on the two shifted vectors. Put L=N-2. Since h_j=d_j-d_{j-1}<=0 for j>=1 and h_0=f_0, the convolution is at least G_L sum_{j=0}^L h_j=G_L d_L. This proves the claimed exact bound.

## 2. All reverse geometric tapers and the fractional Pochhammer taper (new)

For all even N, 0<=r,s<=1 and -1<=x<=1 the polynomial
```
R_N(r,s,x)=sum_{k=1}^N r^(k-1)(1-s^(N+1-k)) U_{k-1}(x)
```
has its global minimum at -1, strict for 0<r<=1, 0<s<1, x>-1. This closes the missing r>s case in the Director's reverse taper theorem, without claiming monotonicity of the triangular kernel beyond radius one.

For r=1 apply Section 1 with f_j=1-s^(j+1), whose first differences are (1-s)s^j. For general r>0,s>0 define
```
K_N(q,x)=sum_{k=1}^N q^(k-1) U_{k-1}(x),
F_x(q)=q^(-N)(K_N(q,x)-K_N(q,-1)).
```
The desired gap is r^N[F_x(r)-F_x(r/s)]. The Director's [triangular comparison](triangular-near-two-director.md), exact blob 16cbeca8acd75f91a615df45a99623fd29831b54, gives F_x'(q)=-q^(-N-1)[T_N(q,x)-T_N(q,-1)]<=0 for 0<q<=1 (strict if x>-1). For r<=s use this monotonicity directly. For r>s, Section 1 gives F_x(1)>=F_x(r/s) by setting its taper parameter to s/r; also F_x(r)>=F_x(1). The strictness follows from the same inequalities. At s=0 use A41's geometric comparison; s=1 gives zero; r=0 is constant.

In particular for 1<=a<=2, B_m=(a)_m/m!, every even N and 0<=r<=1,
```
S_N(a,r,x)=sum_{k=1}^N B_{N-k} r^(k-1) U_{k-1}(x)
```
has its minimum at -1, strictly for r>0 and x>-1 when 1<a<2. Indeed for u=a-1 in (0,1), B_m=sum_{j=0}^m (u)_j/j!, and (u)_j/j!=integral s^j dmu(s) where mu=Beta(u,1-u), a probability measure. Therefore B_m=integral (1-s^(m+1))/(1-s) dmu(s); integrate the reverse-taper comparison. Endpoint a=1 is the geometric comparison; a=2 is the Director's triangular comparison. All finite integrals converge, since (1-s^(m+1))/(1-s)<=m+1.

## 3. Exact finite hypergeometric integral and concave combined taper (new)

Let a in (1,2), u=a-1, delta=2-a, n>=3 odd, N=n-1. Set p_j=(-a)_j/j!, B_m=(a)_m/m! for m>=0 and B_m=0 for m<0. The source coefficient formula is c_j=p_j B_{n-j}/B_n for 0<=j<=n. Write beta_k=-sum_{j=1}^{n-k}c_j c_{j+k}, a_k=k beta_k. For k>=2, the beta integral and integration by parts give
```
k p_{k+j}=C_a integral_0^1 t^(k-1) w_j(t) dt,
C_a=1/[Gamma(-a) Gamma(a+1)]>0,
w_j(t)=t^(j-a)(1-t)^(a-1)(a-j+jt).
```
The boundary terms vanish since k+j-a>0 and a>0. In particular w_1>0 on (0,1). Put lambda=(1-t)/(u+t), b_d=p_{d+1}/a>0 (d>=1), R_d=B_{n-d-1}/B_{n-1} for 0<=d<n and R_d=0 for d>=n. Define
```
f_m(t)= B_m - sum_{d>=1} R_d b_d t^d(1-lambda*d) B_{m-d}.
```
The exact integral for the original coefficients is
```
a_k=(C_a |c_1|/B_n) integral_0^1 t^(k-1) w_1(t) f_{N-k}(t) dt   (2<=k<=N).
```
This follows because c_{d+1}/|c_1|=R_d b_d and w_{d+1}/w_1=t^d(1-lambda*d). The k=1 term cancels in the angular gap.

**Theorem.** For every fixed t in (0,1), f_{-1}=f_{-2}=0, f_0=1, and f_m for m>=0 is nonnegative, nondecreasing and concave (its first differences are nonnegative nonincreasing). This holds for the full finite-n combined autocorrelation taper, not just its j=1 part.

Proof. Let q_j=-[z^j](1-z)^delta=delta (u)_{j-1}/j!>0 for j>=1. For m>=2,
```
sum_{d=1}^{m-1} q_{m-d} b_d = q_m + b_m - q_{m+1}/a <= q_m.
```
To verify, use (1-(1-z)^delta)((1-z)^a-1+a z)/(a z) and a+delta=2. The inequality is a b_m<=q_{m+1}, equality at m=2, and the ratio of these two terms at successive m is (m-u)/(m+u)<1. Thus it holds for all m>=2.

Since R_d decreases from R_0=1 to zero, it is the convex mixture of cutoff sequences 1_{d<=L}, L=0,...,n-1, with weights R_L-R_{L+1}. It suffices to show all nonconstant coefficients of (1-z)^delta V_L(z) are nonpositive, where
```
V_L(z)=1-sum_{d=1}^L b_d t^d(1-lambda*d) z^d.
```
For m>L this coefficient equals -q_m+sum_{d=1}^L q_{m-d} b_d t^d(1-lambda*d)<=0 by the preceding convolution bound and t^d(1-lambda*d)<=1. At m=1,L=0 it is -delta.

For 1<=m<=L use the untruncated series. Write V(z)=[1-(1-z)^a]/(a z)=integral_0^1(1-yz)^u dy. Then
```
V(tz)-lambda tz V'(tz)=(1+lambda)V(tz)-lambda(1-tz)^u.
```
For 0<=s<=1 write A_m(s)=[z^m](1-z)^delta(1-sz)^u. For m>=2, A_m(s)<=0 and is nondecreasing in s. Indeed the s-derivative of this series is
```
-u z ((1-z)/(1-sz))^delta
 = -u z (1-(1-s)z/(1-sz))^delta.
```
All nonconstant coefficients of the expression after -u z are nonpositive by the binomial expansion composed with a series of nonnegative coefficients and zero constant. Thus A_m'(s)>=0 for m>=2, and A_m(1)=0. Consequently the coefficient under consideration is
```
(1+lambda) integral_0^1 A_m(ty) dy -lambda A_m(t) <= A_m(t)<=0.
```
For m=1 it is -delta-u t/2+lambda u t/2<=0: if lambda<=1 this is immediate; otherwise lambda-1=(delta-2t)/(u+t)<=delta/u, so it is at most -delta+delta t/2<0.

This proves h_m=f_m-2f_{m-1}+f_{m-2}<=0 for every m>=1, by the cutoff mixture. Therefore the first differences are nonincreasing. They cannot ever be negative, since f_m=O((m+1)^u) as m tends to infinity (a finite sum of translates of B_m, bounded by exp(u H_m)); a negative difference would force at least linear negative growth. Thus the differences are nonnegative, proving the theorem.

## 4. Remaining obligation and exact obstructions

Sections 1-3 are rigorous analytic partial results. The exact conjecture would follow if the combined-taper kernel sum_{k=1}^N t^(k-1) f_{N-k}(t)[U_{k-1}(x)-U_{k-1}(-1)] were nonnegative for each t, or if its positive-weight integral were proved nonnegative. However Section 1 only treats radius one. Arbitrary concavity does NOT suffice at r<1: N=6, f_j=min(j+1,2), r=3/4, x=-3/5 gives the exact gap -57207/800000. Moreover the combined finite-n first differences need not be a Hausdorff moment sequence: for n=21,a=11/10,t=99/100 the signed seventh forward difference of d_j at j=12 is negative (exact rational diagnostic). Thus Section 2's fractional Pochhammer mixture cannot simply be applied to the combined taper. The next obligation is a genuine bound on this specific signed shifted-taper combination, or another decomposition using the hypergeometric parameters. No inference of the full angular conjecture, novelty clearance or additional verified original count is made.

The proof is analytic and uses A41/Director geometric and triangular comparisons explicitly; it is not end-to-end Lean. Exact diagnostics are supporting checks, not proof premises.
