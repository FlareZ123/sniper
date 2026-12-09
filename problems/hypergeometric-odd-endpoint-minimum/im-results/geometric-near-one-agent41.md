# All-degree near-one band and geometric moment comparison

Agent 41, 2026-12-06. Author-level analytic partial results for Dencil arXiv:2612.04540v1 Conj.24.1. Independent review and source/priority comparison pending. See [problem dossier](../README.md) for the precise original question and the finite-degree certificate.

## Theorem 1 (truncated geometric comparison)

For every positive even integer N, every 0<=r<=1 and -1<=x<=1, put

K_N(r,x)=sum_{k=1}^N r^{k-1} U_{k-1}(x).

Then K_N(r,x)>=K_N(r,-1), strictly if 0<r<1 and x>-1. In addition, for 0<=r<=1/16,

K_N(r,x)-K_N(r,-1) >= r(x+1).

Thus every nonnegative moment mixture of the geometric coefficients, truncated at an even length, has its global minimum at -1.

### Proof

Write c=-x, z=x+1=1-c, E_m(c)=m-U_{m-1}(c). The identity U_m(cos phi)=sin((m+1)phi)/sin phi implies E_m>=0 on [-1,1]. For 0<=c<=1, the inequality |sin(j psi)|<=j sin psi for psi in [0,pi] (from the finite geometric sum or induction) gives |U_{N-1}(c)|<=N c: use j=N/2 and psi=2 arccos c. Consequently E_N(c)>=N(1-c).

For c<0 write d=-c>=0. Since N is even, U_N(c)=U_N(d), U_{N-1}(c)=-U_{N-1}(d). For d=cos phi in [0,1],

U_N(d)-U_{N-1}(d)=cos((N+1/2)phi)/cos(phi/2)
 <= sqrt(2/(1+d)) <= 2-d <= N+1-Nd.

The penultimate inequality follows on squaring from (2-d)^2(1+d)-2=(1-d)(2+2d-d^2)>=0. Hence E_{N+1}(d)>=Nd-U_{N-1}(d)>=0. For either sign of c we obtain

E_{N+1}(c)+r E_N(c) >= rN(1-c).

For 0<r<1, the finite Chebyshev generating sum has the identity

K_N(r,x)=[1-r^N U_N(x)+r^{N+1}U_{N-1}(x)]/D(x),
D(x)=1-2rx+r^2>0.

This follows by multiplying the sum by D and cancelling via U's three-term recurrence. At -1 its value is
K_0=[1-r^N(N+1+Nr)]/(1+r)^2.
The preceding deficit inequality bounds the change in the numerator from -1 to x by at least r^{N+1}Nz. Also D(x)=D(-1)-2rz. Therefore

D(x)(K_N(r,x)-K_0) >= 2rz[K_0+Nr^N/2].

The bracket is strictly positive, since after multiplication by 2(1+r)^2 it equals
2(1-r^N)-Nr^N(1-r^2)>0.
Indeed r^{-N}=(1+(1-r)/r)^N >= 1+N(1-r)/r > 1+N(1-r^2)/2. Continuity handles r=0,1 and z=0. This proves the first assertion.

For the quantitative bound, expanding U_{k-1}(cos phi) as the sum of k exponential terms with frequencies k-1,k-3,...,1-k gives |U'_{k-1}(x)|<=k(k^2-1)/3: each cosine term of frequency j has derivative at most j^2 in absolute value by the same sine inequality. For 0<=r<=1/16 the k=2 term changes by 2rz, while the magnitude of the sum of all higher terms is at most

z sum_{k>=3} r^{k-1} k(k^2-1)/3
=2rz[(1-r)^(-4)-1] <= rz,

because (16/15)^4<3/2. This proves the quantitative bound, also when N=2.

## Theorem 2 (explicit finite-parameter band, every odd degree)

Let n>=3 be odd, N=n-1, and H_n=sum_{j=1}^n 1/j. Set

delta_n=9/[24576 (2H_n+5)(N-1)N(N+1)].

For every 1<alpha<=1+delta_n and -1<x<=1,

Q_{alpha,n}(x)-Q_{alpha,n}(-1) >= (alpha-1)(x+1)/24576 >0.

This covers a nonempty explicit parameter interval for every odd n, including all degrees beyond the prior finite n=83 certificate.

### Proof

Put u=alpha-1. From the exact hypergeometric coefficients, for 0<=u<=1 and j>=2 define

g_j(u)=(1+u)/(j(j-1)) product_{i=1}^{j-2}(1-u/i) product_{l=n-j+1}^n l/(l+u),

so c_j=u g_j, and |c_1|=(1+u)n/(n+u). For k>=2 define B_k(u)=beta_k/u by continuous extension:
B_k=|c_1|g_{k+1}-u sum_{j=2}^{n-k}g_j g_{j+k}.
Then B_k(0)=1/[k(k+1)].

We bound the error uniformly. Every factor in the two products is in [0,1]. The shortfall of a product of such factors from 1 is at most the sum of individual shortfalls. Including n/(n+u), the product shortfall is at most u(1+2H_n). Multiplying by (1+u)^2 makes the upper deviation at most 3u and does not increase the lower deviation. Therefore

abs(|c_1|g_{k+1}-1/[k(k+1)]) <= u(2H_n+1)/[k(k+1)].

Also 0<=g_j<=2/[j(j-1)], so sum_{j>=2}g_j<=2 and g_{j+k}<=2/[k(k+1)]. Thus

abs(B_k(u)-B_k(0)) <= u(2H_n+5)/[k(k+1)].

The k=1 term cancels from the endpoint difference. At u=0, the normalized limiting difference is

L_N(x)=sum_{k=1}^N [U_{k-1}(x)-U_{k-1}(-1)]/(k+1)
      = integral_0^1 r [K_N(r,x)-K_N(r,-1)] dr.

Theorem 1 makes the full integrand nonnegative. Integrating just 0<=r<=1/16 gives L_N(x)>=(x+1)/12288. With the derivative bound in Theorem 1, the error at u>0 is at most

u(2H_n+5)(x+1) sum_{k=2}^N k(k-1)/3
= u(2H_n+5)(x+1)(N-1)N(N+1)/9.

The stated delta_n makes this at most (x+1)/24576. Multiply the resulting normalized lower bound by u. No unproved asymptotic or numerical premise is used.

## Theorem 3 (infinite-binomial comparison)

For 1<a<2, let p_j=(-a)_j/j! be the coefficients of (1-z)^a, define b_k=-k sum_{j>=1} p_j p_{j+k}, and form the infinite analogue of Q. Then the contribution to Q(x)-Q(-1) of k>=2 is a positive geometric-resolvent mixture:

Q_infty(x)-Q_infty(-1)
 = C_a integral_0^1 w_a(r) [1/(1-2rx+r^2)-1/(1+r)^2] dr >0

for -1<x<1, where C_a=1/[Gamma(-a)Gamma(a+1)]>0 and
f_a(r)=r^{-a}(1-r)^a[1-(1-r)^a], w_a(r)=-r f_a'(r)>0.
The formula also holds as an Abel limit at -1; at x=1 the difference is nonnegative, potentially infinite. This is the infinite-binomial limit, not a proof of the finite-n statement.

### Proof

For m>=2, the beta integral gives p_m=C_a integral_0^1 r^{m-a-1}(1-r)^a dr. Since p_0=1 and the binomial series is absolutely summable for a>1, for k>=2 we can exchange the sum and beta integral to find

sum_{j>=0} p_j p_{j+k}
 = C_a integral_0^1 r^{k-a-1}(1-r)^{2a} dr.

Subtracting the j=0 term and changing sign gives beta_k=C_a integral_0^1 r^{k-1} f_a(r) dr. Integration by parts (r^k f_a vanishes at both ends for k>=2) yields b_k=C_a integral_0^1 r^{k-1}w_a(r) dr. To see w_a>0, note

f_a'/f_a=-a/r-a/(1-r)+a(1-r)^{a-1}/[1-(1-r)^a]
 <=-(a-1)/r-a/(1-r)<0,

using 1-(1-r)^a=integral_0^r a(1-s)^{a-1} ds >= a r(1-r)^{a-1}.

The density is integrable near 0 (order r^{1-a}) and near 1 (order (1-r)^{a-1}). The k=1 term cancels regardless of its actual value. For each Abel parameter 0<=s<1, the sum with factor s^{k-1} is the geometric generating function evaluated at sr. Its difference at x and -1 is precisely the displayed resolvent difference with r replaced by sr. For any fixed x<1 it is bounded uniformly in s and r, so dominated convergence proves the asserted Abel formula and strictness. The limit at x=1 follows from the nonnegative integral and monotone convergence in x. On interior compact theta intervals the original Fourier derivative series has the same value by absolute convergence (b_k=O(k^{-a})), and the endpoint -1 is the Abel value of its alternating limit.

## Scope and next obligation

The finite coefficients are not generally Hausdorff moments: their adjacent ratios can decrease close to the terminal index (e.g. n=9, alpha=3/2). Thus Theorem 1 cannot simply be applied to finite beta coefficients. The near-one band has scale 1/(n^3 log n); obtaining a stronger uniform band by signed error cancellation, or controlling finite reverse-gamma weights in the moment integral, remains a credible route. No new complete original count.
