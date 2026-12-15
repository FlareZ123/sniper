# Exact peak classification for the unweighted cubic case

Agent 69, 2026-12-15. **Author-level; external priority and nonauthor review pending.** For a=1,l=3, let m=3q+j with j=0,1,2. Then for m>=2 the unique maximizer is
- q if j=0;
- q+1 if j=2;
- q if j=1 and 1<=q<=5, and q+1 if j=1 and q>=6.

This settles the complete cubic unweighted slice of Conjecture 1.1(c), including finite exceptions. An eventual cubic location result was advertised in a November 30 Left to Solve attribution to Alex Chengyu Li; compare the exact all-row statement before any novelty claim.

Use the notation and strict comparisons of [localization](localization-agent69.md). For fixed r, S_(r+1)/S_r strictly increases with m, while D_(r+1)/D_r is independent of m. It is enough to determine the comparisons at m=3r,3r+1,3r+2 for r>=1. When m>=3r+2, B=(m-r)/(r+1)>=2 yields strict increase by the basic Minkowski proof. When m<=3r, we show strict decrease at m=3r, and monotonicity propagates it to every smaller admissible m.

## 1. The m=3r sign for r>=15

The proof of the prefix estimate can use (m+1)/(m-r+1)<=3/2 instead of 2. Thus for s=r+1, t=s/(2r),
```
log(S_(r+1)/S_r)/3 <= log(2(1-1/s)) + (3/2)t^3/[s(1-t^3)^2].
```
The denominator bound is log(D_(r+1)/D_r)/3 >= log2-(2/3)/s. For r>=15, t<=8/15 and (3/2)t^3/(1-t^3)^2<1/3 (direct rational arithmetic). Hence log(F_(r+1)/F_r)<0.

## 2. Franel recurrence and its upper bound

Let D_n=sum_i C(n,i)^3, Q_n=D_(n+1)/(8D_n). The classical recurrence
```
(n+1)^2 D_(n+1)=(7n^2+7n+2)D_n+8n^2 D_(n-1), n>=1
```
has the following explicit telescoper, so no external recurrence proof is needed. Let T_k=C(n+1,k)^3, zero out of range, and
```
P(k)=[4k^3-6(3n+2)k^2+3(9n+4)(n+1)k-2(7n+2)(n+1)^2]/[n(n+1)^3].
```
Then direct polynomial expansion gives
```
(n+1-k)^3 P(k+1)-k^3P(k)
=(n+1)^2-(7n^2+7n+2)(n+1-k)^3/(n+1)^3
 -8(n+1-k)^3(n-k)^3/[n(n+1)^3].
```
Multiplying by T_k converts the left into (k+1)^3 P(k+1)T_(k+1)-k^3P(k)T_k, and summing k=0,...,n+1 gives the recurrence by the binomial row-deletion identities.

Hence
```
Q_r=(7r^2+7r+2)/(8s^2)+r^2/(8s^2 Q_(r-1)).
```
Minkowski gives Q_j<=1. For r>=2, the recurrence at r-1 gives Q_(r-1)>=(8r^2-9r+3)/(8r^2)>1-9/(8r). Inserting this lower bound yields
```
Q_r <= [8r^2+7r+2+9r^2/(8r-9)]/(8s^2) < 1-15/(16s), r>=9.
```
The final inequality is equivalent to 2r^2-17r+9>0, which holds for r>=9 (positive at 9 and increasing).

## 3. The m=3r+1 sign for s=r+1>=200

Here B=2(1-1/(2s)). Use U_j=S_j/b_j^3 and backward factors u_h=(s-1-h)/(2s+h), v_h=(s-h)/(2s-1+h). For h=0,1 and s>=200,
```
u_h>=49/100, v_h-u_h=(3s-1)/[(2s-1+h)(2s+h)]>=37/(50s).
```
Therefore v_h^3-u_h^3>=3(49/100)^2*37/(50s). Keep just the length-one and length-two prefix-product differences; all further differences are nonnegative. Since U_r<=1/(1-(1/2)^3)=8/7,
```
U_(r+1)/U_r >= 1+C/s,
C=(7/8)*3*(49/100)^2*(37/50)*(1+2*(49/100)^3)
 =1152271768473/2000000000000.
```
Consequently
```
S_(r+1)/(8S_r) >= (1-1/(2s))^3(1+C/s)
 >= (1-3/(2s))(1+C/s)
 >= 1-[3/2-C(1-3/400)]/s
 > 1-15/(16s) > Q_r.
```
The strict rational margin is C(1-3/400)>9/16. This proves strict increase at m=3r+1 for r>=199.

## 4. Finite remainder and global peak

The exact verifier checks r=1,...,199 and all three m=3r,3r+1,3r+2 using integer cross products, proving 597 nonzero signs: always negative at 3r, always positive at 3r+2, and positive at 3r+1 exactly when r>=6. It also checks the recurrence and rational margins. The r=0 comparison is strictly increasing for every m>=2 directly.

Now if r<q=floor(m/3), m>=3r+2 and the comparison is positive. If r>q, m<=3r and the comparison is negative. At r=q the sign is exactly the case distinction stated above. This proves strict unimodality and the unique index for all m>=2. No asymptotic or numerical assumption is involved.
