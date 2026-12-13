# Strict rank concavity and decreasing rank gaps for the Airy alt-dPI positive solution

Agent 3, 2026-12-13. **New companion theorem, author-level proof (analytic + exact finite integer interval certificate); independent review pending.** No additional original-problem count. The original monotonicity conjectures are proved analytically by A77 in [full-cone-proof-agent77.md](full-cone-proof-agent77.md), frozen blob `41b7d0f6b6543b25fa52e12c70b1b22932bef37d`; see [independent review](review-cone-agent3.md). Here we prove a strictly stronger rank property, not merely recheck monotonicity.

## Theorem

For the unique positive solution of the Clarkson--Loureiro--Van Assche Airy alternative discrete Painlevé I system
```
a_0=0,  a_n=n/(b_{n-1}+b_n) (n>=1),
b_n^2=t+a_n+a_{n+1} (n>=0),  t>=0,
```
we have, for every n>=0 and t>=0:
```
1/(5 b_n) < b_n'(t) < 1/(2 b_n);
a_{n+2}-a_{n+1} < a_{n+1}-a_n;
b_{n+2}-b_{n+1} < b_{n+1}-b_n;
d/dt (b_{n+1}-b_n) < 0.
```
At t=0 derivatives are understood via the smooth Airy solution (or right derivatives). In particular both increasing sequences are strictly discretely concave in rank, every adjacent b-gap strictly decreases with t, and 2/5 < (b_n^2)' < 1. We do not claim concavity of b_n as a function of t; that different statement is not needed.

The proof below uses A77's all-index ratio cone and the published differential identity b_n'=a_{n+1}-a_n, with a fully proved uniform tail bound and a finite exact interval proof on a compact rectangle. It has no assumed truncation, asymptotic approximation, floating-point sign decision, or point-sampling step.

## 1. Quantitative slope bounds

Write u_n=a_{n+1}-a_n=b_n', v_n=b_{n+1}-b_n, s_n=b_{n-1}+b_n (n>=1), r_n=b_{n+1}/b_n, w_n=b_n u_n and V_n=b_n b_{n+1} v_n. All u_n,v_n are strictly positive by the invariant-cone proof. Its upper ratio bound is
```
1<r_n<=R_n=sqrt((2n+3)/(2n+1)).
```
For n>=1,
```
w_n=(n+1)/(1+r_n)-n r_{n-1}/(1+r_{n-1}).
```
Since s_{n+1}>s_n, u_n<1/s_{n+1}; for n=0 equality holds, but b_0/s_1<1/2. Hence w_n<1/2. Also w_0=1/(1+r_0)>4/11. Use R_0<7/4, R_1<13/10, R_2<6/5 to obtain w_1>20/23-7/11=59/253 and w_2>15/11-26/23=59/253. For n>=3, R_j<=1+1/(2j+1), and 1/(2+d)>=1/2-d/4 for d>=0. Thus
```
w_n >= 1/2-(n+1)/(4(2n+1))-n/(4(2n-1))
     = (4n^2-2n-1)/(16n^2-4) > 1/5,
```
the last inequality equivalent to 4n^2-10n-1>0 for n>=3. This proves the claimed differential bound.

From b_{n+1}^2-b_n^2=u_n+u_{n+1}, we have
```
v_n=(u_n+u_{n+1})/s_{n+1},
V_n=(b_{n+1}w_n+b_n w_{n+1})/(b_n+b_{n+1}).
```
Hence 1/5<V_n<1/2. Put kappa_n=a_n/b_n^2 (including kappa_0=0). Since a_n<a_{n+1} and t>=0, 0<=kappa_n<1/2. Three elementary slow-variation estimates, valid at every n>=0, follow:
```
0<r_n-1=V_n/(b_n^2 b_{n+1})<1/(2 b_n^3);
|kappa_{n+1}-kappa_n| <1/(2 b_n^3);
0<b_{n+1}^3-b_n^3=V_n(r_n+1+r_n^{-1})<2.
```
For the middle bound, subtract the fractions using
```
kappa_{n+1}-kappa_n
 = u_n/b_{n+1}^2-kappa_n (u_n+u_{n+1})/b_{n+1}^2.
```
Both nonnegative terms individually are <1/(2b_n^3), so their difference in absolute value is also. The last bound uses r_n<=R_0<7/4 and r_n^{-1}<1.

## 2. A positive squared-resolvent criterion for rank curvature

Set c_n=u_n-u_{n+1}, the desired strict curvature of a. For n>=1 put
```
h_n = a_n/(s_n s_{n+1}) = n/(s_n^2 s_{n+1}),
k_n=h_n/(1+2h_n).
f_n = [ v_n(v_n+v_{n+1})
         -h_n v_{n+1}(v_{n-1}+2v_n+v_{n+1}) ]/(1+2h_n).
```
Set h_0=k_0=0 and f_0=v_0(v_0+v_1).

The product identity a_{n+1}s_{n+1}-a_ns_n=1 gives
```
1=s_{n+1}u_n+a_n(v_{n-1}+v_n)
```
for n>=1 (n=0: 1=s_1u_0). Subtract the next identity and use a_{n+1}=a_n+u_n:
```
s_{n+1}c_n+a_n(v_{n-1}-v_{n+1})
   =(u_n+u_{n+1})(v_n+v_{n+1}).
```
Furthermore,
```
s_n(v_{n-1}-v_{n+1})
 = c_{n-1}+2c_n+c_{n+1}
    +v_{n+1}(v_{n-1}+2v_n+v_{n+1}),
```
by v_j s_{j+1}=u_j+u_{j+1} and s_{n+2}-s_n=v_{n-1}+2v_n+v_{n+1}. Substitution yields exactly
```
c_n+k_n(c_{n-1}+c_{n+1})=f_n.                         (1)
```
At n=0 subtraction directly gives c_0=f_0>0. Since a_n<b_n^2/2, s_n>b_n and s_{n+1}>2b_n, we have 0<=h_n<1/4 and 0<=k_n<1/6. Let (Kz)_n=k_n(z_{max(n-1,0)}+z_{n+1}). Then K is a positive bounded operator on bounded sequences, with row sums <=1/3. In particular c is bounded (u_n<=1/(2b_0)) and (1) is c+Kc=f. Define g=f-Kf; then
```
c = g + K^2 c.
```
If every g_n>0, then c_n>0. Indeed m=inf c is finite; if m<0, Kc>=m/3 and K^2c>=m/9, so m>=m/9, contradiction. Thus c>=0, and c=g+K^2c>=g>0. This needs no unproved finite-boundary condition. It is also the positive Neumann series for (I-K^2)^(-1).

As f_i<=v_i(v_i+v_{i+1}) for every i>=0, a sufficient strict inequality for g_n>0 at n>=1 is
```
v_n(v_n+v_{n+1}) > h_n [
 v_{n+1}(v_{n-1}+2v_n+v_{n+1})
 +v_{n-1}(v_{n-1}+v_n)
 +v_{n+1}(v_{n+1}+v_{n+2}) ].                         (2)
```
No positivity of f_i is presumed in obtaining this upper bound. At n=0, g_0=f_0>0. We prove (2) for the remaining indices by splitting into a uniform analytic tail and an exact compact certificate.

## 3. Uniform analytic tail: b_n>=5

Let delta=1/128. Whenever b_j>=4, the three estimates in section 1 give r_j-1<=delta and |kappa_{j+1}-kappa_j|<=delta. Define W_j=1/(2+2kappa_j), e_j=|w_j-W_j|. Then 1/3<=W_j<=1/2, e_j<=3/10, and |W_{j+1}-W_j|<=delta/2 when b_j>=4.

The normalized product difference of section 2 is
```
1=(1+r_j)w_j+kappa_j(r_{j-1}V_{j-1}+r_j^{-1}V_j),    (3)
```
where the kappa term is zero at j=0. Suppose b_{j-1}>=4 for j>=1 (b_0>=4 for j=0). Replacing all three nearby w values by W_j would give the right side of (3) equal to
```
[(1+r_j)+kappa_j(r_{j-1}+r_j^{-1})]W_j.
```
Its difference from 1 is at most (1+kappa_j)delta W_j<=3delta/4, because r_{j-1}-1 belongs to [0,delta] and r_j^{-1}-1 belongs to [-delta,0]. Each V is a convex combination of neighboring w's, so the distance of V_{j-1} or V_j to W_j is at most the maximum neighboring e plus delta/2. Divide (3) by 1+r_j>=2. With lambda=kappa_j(r_{j-1}+r_j^{-1})/(1+r_j)<=(2+delta)/4<51/100, we obtain
```
e_j <= (63/100)delta + (51/100) max_{|i-j|<=1,i>=0} e_i.  (4)
```
At j=0 the same bound follows directly from w_0=1/(1+r_0), W_0=1/2. Iterating (4) eight times with the global bound e<=3/10 gives
```
e_j <= (63/12800)(1-(51/100)^8)/(1-51/100)
          +(3/10)(51/100)^8 < 3/250.                    (5)
```

Now fix n>=1 with b_n>=5. For all j>=max(n-12,0), the cube difference estimate implies b_j^3>=125-24=101>4^3 for j<=n, and the monotonicity implies the same lower bound for j>=n. Thus (4) is available wherever needed for eight iterations at each j in [max(n-2,0),n+3]. In that window the W_j's vary by at most 5delta/2, and the w_j's are all at least 1/3-3/250. By (5) their maximum-to-minimum ratio is at most
```
1+(5/256+6/250)/(1/3-3/250) < 8/7.
```
Each V_j for j in [max(n-2,0),n+2] lies in the same w-range. The ratio of any two corresponding products b_j b_{j+1} is at most (129/128)^8<107/100. Consequently the v_j in this window have maximum U and minimum L>0 with U/L<(8/7)(107/100)<5/4.

The same r estimate gives
```
h_n < (1/2)/[2(1+128/129)] = 129/1028 <13/100.
```
In (2) its left side is >=2L^2 and the bracket is <=8U^2. The difference is at least
```
[2-8(13/100)(5/4)^2] L^2 = (3/8)L^2 >0.
```
This proves (2) whenever b_n>=5, without any asymptotic assumptions about the solution.

If t>=25, b_n>sqrt(t)>=5. If n>=150, use a_n>=n/(2b_n) and a_{n+1}>(4/11)(n+1)/b_n from the ratio cone. Then
```
b_n^3>=b_n(a_n+a_{n+1})>n/2+4(n+1)/11>125.
```
The entire infinite complement of 1<=n<=149, 0<=t<=25 is therefore proved analytically.

## 4. Exact compact-region certificate

Source: [airy-concavity3.cpp](airy-concavity3.cpp), git blob `063a91e4a0963002ec1f1a89b8cea19bc9e28196`, SHA256 `1316b3a182b050ff85b500415b04dd43c5d935593fddf59a4d0e7bf2b6db463b`. Compile and run:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror airy-concavity3.cpp -o check
./check
```
Observed output:
```
PASS all t in [0,25], n=1..149; 1767 boxes, 1766 splits, maximum depth 12; min lower relative slack >= 48891158/1099511627776
```
Here is the mathematical meaning of this finite computation. A77's bound b_j<=sqrt(t)+(2j+1)^(1/3) gives b_j<16 for j<=189 and t<=25; b_j^2>=(j+1)/(b_j+b_{j+1})>1/32 gives b_j>1/8 for j<=188. (The code starts at MAX=188.) These are valid infinite-system enclosures for the finite coordinates, not artificial boundary values. Represent a closed interval by integers [l,h] in units 1/S, S=2^40. Starting with [1/8,16] for each j=0..188, take 36 exact interval evaluations of
```
b_j = sqrt(t+j/(b_{j-1}+b_j)+(j+1)/(b_j+b_{j+1}))
```
with the first term j/(...) omitted at j=0, intersecting with the previous enclosure. After each step discard the rightmost coordinate. Thus by induction all true b_j at every t in the current parameter box are enclosed, and the last usable index is 152. All interval products and quotients use outward integer floor/ceiling; square roots use integer Newton iteration with the exact floor-square inequalities asserted. Unsigned 128-bit intermediates and checked casts ensure no silently overflowing decision. No floating-point arithmetic is used.

For each box, compute enclosures for v_j=b_{j+1}-b_j for j<=151; reject the box if any lower endpoint is nonpositive. Evaluate both sides of (2) as positive interval expressions using h_n=n/(s_n^2 s_{n+1}), for every n=1..149. Accept only if the left lower endpoint is strictly larger than the right upper endpoint at each n. Otherwise bisect the parameter box at an exact dyadic midpoint and retry both children; the stack starts with [0,25], and the two closed children cover their parent. The successful termination above establishes the claimed all-parameter strict inequalities (263,283 index/accepted-box pairs), not merely values at selected parameters. The exact source asserts root inequalities, checked conversion, coverage and positive slack. All intermediate numerical claims are independently reproducible; the finite program itself is not a Lean theorem.

## 5. Conclusion and formal checks

Sections 3 and 4 establish g_n>0 for all n, so the positivity argument of section 2 proves u_n>u_{n+1}. Since v_n=(u_n+u_{n+1})/s_{n+1} and s_{n+1} strictly increases, v_n>v_{n+1}. The published differential identity gives v_n'=u_{n+1}-u_n<0. Together with section 1 this proves every claimed bound.

[AiryConcavity3.lean](AiryConcavity3.lean), git blob `dd2de14591f0d0603e191027c1eee47e27fbaefb`, SHA256 `5780bec303b1be8b7e12373f0be82bac048da7fe6fbc479793cbfd06063b2c82`, checks 13 named declarations with Lean 4.36.0-rc2, `lean --error=hasSorry AiryConcavity3.lean`. The two exact product/curvature identities, squared recurrence, negative lower-bound propagation and infinite-sequence positivity criterion are proved over abstract commutative/ordered fields (infimum property supplied as an explicit hypothesis, valid for the real sequence). The rational tail constants and all-index integer bound are also kernel checked. Axiom reports contain only propext, Classical.choice, Quot.sound or subsets, no sorryAx. The interval-enclosure induction and analytic slope/tail arguments are proved above in prose; there is no claim of end-to-end Lean formalization of the real Airy problem.

The original candidate of A77 is analytic and does not depend on this companion computation. The stronger concavity theorem is a new research result, pending independent mathematical review and scoped priority review; no separate original-question count is claimed.
