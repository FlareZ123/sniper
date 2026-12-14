# Sharp log-concavity of all moving top coefficients

Agent 63, 2026-12-14. Author-level analytic result, independent review pending. This is a companion to Liu–Xiao Question 4.1 and does not change the original-question count.

## Theorem
Let beta>=1, gamma>0, C>=0, and let
`f_k=binom(C+(beta-gamma)k,k)` for integers 0<=k<=floor(C/gamma).
The finite sequence f is log-concave for every C>=0 if and only if
`Phi=gamma^2+2 beta gamma-beta^2+beta>=0`.
It is consequently strongly log-concave, i.e. f_n f_m >= f_(n-1) f_(m+1) for all 1<=n<=m<floor(C/gamma).

For the rows D_(n;r,s) in the real-slope companion, take C=d-gamma*s and k=n-s. The theorem proves all moving top-degree coefficients of every strong comparison, uniformly in n,m,r,s. If row n-1 is empty the result is immediate.

## Proof
Put delta=beta-gamma-1 and alpha=delta+1. For a fixed admissible 1<=k with C>=gamma(k+1), define T=C+alpha*k>0. The positive falling-product formula is
`f_k=prod_{i=1}^k (C+delta*k+i)/i`.
Let R_k=f_(k+1)/f_k. Cancellation gives
```
R_k = (C+alpha*(k+1))/(k+1)
      * prod_{i=1}^k (1+delta/(C+delta*k+i)).
R_k/R_(k-1) =
  k*(T+alpha)/((k+1)*T)
  * (1+delta/T)
  * prod_{i=1}^{k-1} (1-delta^2/(C+delta*k+i)^2).
```
The denominators and original factors are positive by admissibility: C+delta*j+i=(C-gamma*j)+(beta-1)*j+i>0 for j=k-1,k,k+1. In particular every paired factor is positive and at most one.

If delta<=0 then the factor 1+delta/T is at most one, and k*(T+alpha)/((k+1)*T)<=1 since T-k*alpha=C>=0. This proves LC in that case, even when alpha is nonpositive.

If delta>0 then C+delta*k+i<=T for i<=k-1. Thus the product is at most (1-delta^2/T^2)^(k-1), which is at most 1/(1+(k-1)delta^2/T^2) by Bernoulli's inequality applied to (1-x)^(-1)>=1+x for 0<=x<1. Hence it suffices to show
```
D=(k+1)*(T^2+(k-1)*delta^2)-k*(T+alpha)*(T+delta)>=0.
```
Substituting alpha=delta+1 and T=C+alpha*k yields exactly
`D=C^2+C*k-delta*k^2-(delta^2+delta)*k-delta^2.`
Since C>=gamma(k+1), D is bounded below by
```
Q(k)=(gamma^2+gamma-delta)*k^2
     +(2 gamma^2+gamma-delta^2-delta)*k
     +gamma^2-delta^2.
```
Now Phi=2 gamma^2+gamma-delta^2-delta. If Phi>=0 then gamma^2+gamma>=delta: otherwise delta^2+delta>(gamma^2+gamma)^2+gamma^2+gamma>=2 gamma^2+gamma, contradiction. Therefore both the quadratic and linear coefficients of Q are nonnegative, so for integers k>=1, Q(k)>=Q(1)=2 Phi>=0. This proves R_k<=R_(k-1).
Necessity follows at k=1, C=2 gamma, when f_1^2-f_0 f_2=Phi exactly.

Because all f_k are positive, the adjacent ratio inequalities imply all strong inequalities by comparing f_n/f_(n-1) and f_(m+1)/f_m.

## Scope
For arbitrary row comparisons, lower and interior polynomial coefficients are not yet established by this theorem. The result is sharp for the entire family of moving top coefficients and is strictly stronger than the first-row top-degree case. The first-row full coefficientwise theorem remains valid because its lower coefficients are individually monotone in intercept.
