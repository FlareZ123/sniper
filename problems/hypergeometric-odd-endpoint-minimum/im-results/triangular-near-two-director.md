# Triangularly tapered Chebyshev kernels and the all-degree near-two endpoint theorem

Director, 6 December 2026. **Author-level analytic partial result** for Dencil arXiv:2612.04540v1, Conjecture 24.1. Independent review and external priority remain pending. The separate §24 coefficient-positivity candidate of Agent44 is not this theorem.

## Statement

For even N>=2 define, for 0<=r<=1 and -1<=x<=1,
```
K_N(r,x) = sum_{k=1}^N r^(k-1) U_(k-1)(x),
T_N(r,x) = sum_{k=1}^N (N+1-k) r^(k-1) U_(k-1)(x).
```
Here U_j are the Chebyshev polynomials of the second kind. Then T_N(r,x)>=T_N(r,-1), strictly for 0<r<=1 and x>-1. For 0<=r<=1/16 its gap is at least (N-1)r(x+1).

For the source hypergeometric polynomial P(z)=2F1(-alpha,-n;1-alpha-n;z)=sum c_j z^j, beta_k=-sum_{j=1}^{n-k} c_j c_(j+k), Q=sum_{k=1}^{n-1} k beta_k U_(k-1), let n>=3 be odd, N=n-1, H=H_(n+1)=sum_{j=1}^{n+1} 1/j, and S=N(N+1)/2-1. Set
```
eta_n = 3/[512 (4+12H) S].
```
For every 2-eta_n<=alpha<2 and -1<x<=1,
```
Q_(alpha,n)(x)-Q_(alpha,n)(-1) >= (3/512)(2-alpha)(x+1)>0.
```
At alpha=2 Q is constant. In particular the normalized limiting gap at alpha=2 is at least 3(x+1)/256 uniformly in n. This gives a new nonempty O(1/(n^2 log n)) band at the other end of the parameter interval for every odd degree, complementing [A41's near-one band](geometric-near-one-agent41.md).

## 1. Elementary Chebyshev bounds

Write c=-x, z=1-c=x+1 and E_j(c)=j-U_(j-1)(c). All E_j are nonnegative on [-1,1]. For 0<=d<=1 and N even put W(d)=Nd-U_(N-1)(d), E(d)=E_(N+1)(d). We have
```
0<=W(d)<=2Nd,
W(d)<=E(d),
W(d)<=[N(N^2-4)/3](1-d),
E(d)-W(d)<=N(N+2)(1-d).                 (1)
```
Indeed if d=cos(theta), 0<=theta<=pi/2, then |sin((N/2)2theta)|<= (N/2)sin(2theta), giving |U_(N-1)(d)|<=Nd, including endpoints. Also
U_N(d)-U_(N-1)(d)=cos((N+1/2)theta)/cos(theta/2)<=sqrt(2/(1+d))<=2-d<=N+1-Nd.
The middle inequality follows on squaring from (2-d)^2(1+d)-2=(1-d)(2+2d-d^2)>=0. This proves W<=E. The standard bound |U'_(j-1)(d)|<=j(j^2-1)/3 follows by writing U_(j-1)(cos(theta)) as the sum of the j exponentials of frequencies j-1,j-3,...,1-j; the derivative of cos(m theta) with respect to d is bounded by m^2. Since W(1)=0, integration of W'>= -N(N^2-4)/3 proves the third bound. For the last, write C_N(d)=cos(N theta), the first-kind polynomial; U_N=d U_(N-1)+C_N. Hence
E-W=N(1-d^2)-(1-d)W+1-C_N <= N(N+2)(1-d),
using |C_N'|<=N^2.

For completeness the untapered comparison of A41 is immediate from these bounds. For 0<r<1, put D=1-2rx+r^2, D0=(1+r)^2, and K0=K_N(r,-1)=[1-r^N(N+1+Nr)]/D0. The recurrence for U gives
D(K_N(r,x)-K0)=r^N[E_(N+1)(c)+r E_N(c)]+2rz K0.
If c>=0, E_N(c)>=Nz; if c=-d<0, E_(N+1)(c)=E(d)>=W(d), E_N(c)=N+U_(N-1)(d), so E_(N+1)+r E_N>=rNz. Thus the gap is at least 2rz[K0+Nr^N/2]/D. The bracket times 2D0 equals 2(1-r^N)-Nr^N(1-r^2)>0, by the binomial inequality r^(-N)>=1+N(1-r)/r. Continuity covers r=0,1. We will use the nonnegative comparison only.

## 2. Triangular kernel: exact reduction

The finite geometric sum or twice multiplying by D yields
```
D^2 T_N(r,x) = N-2(N+1)rx+(N+2)r^2
             +r^(N+1)[U_(N+1)(x)-2r U_N(x)+r^2 U_(N-1)(x)].
A := T_N(r,-1)
   = [N+(N+2)r-r^(N+1)(N+2+Nr)]/(1+r)^3.
```
For 0<r<1 write e=1-r. Factoring its numerator,
```
A/e = [N(1+r) sum_{j=0}^N r^j +2 sum_{j=1}^N r^j]/(1+r)^3
    >= N r^(N/2)[(N+1)(1+r)+2 sqrt(r)]/(1+r)^3
    >= N(N+2)r^(N/2)/4.                 (2)
```
The first inequality is arithmetic-geometric mean separately on the two sums. For the second, 2 sqrt(r)>=(1+r)r (put s=sqrt(r) and use s(1-s)(s^2+s+2)>=0); then
4(N+1+r)-(N+2)(1+r)^2=(1-r)[3N+2+(N+2)r]>=0.

The U recurrence gives the exact deficit identity
E_(N+2)(c)+2r E_(N+1)(c)+r^2 E_N(c)
=2(N+1)z+2(c+r)E_(N+1)(c)-(1-r^2)E_N(c).
Subtracting the endpoint numerator, and using D0^2-D^2=4rz(D0-rz), gives
```
D^2(T_N(r,x)-A)/r
 = z B(z)+r^N[2(c+r)E_(N+1)(c)-(1-r^2)E_N(c)],
B(z)=4(D0-rz)A-2(N+1)(1-r^N).
```
At x=1, c=-1 and z=2, E_(N+1)(-1)=0 and E_N(-1)=2N. Directly from the finite polynomial, T_N(r,1)-A is strictly positive, since every even k contributes 2k(N+1-k)r^(k-1) and odd k contributes zero. Therefore
B(2)-r^N N(1-r^2)=D(r,1)^2[T_N(r,1)-A]/(2r)>0.
Also B(z)=B(2)+4r(2-z)A. It suffices (strictly for z>0) to show that
```
R=4rz(1+c)A
  +r^N[(1-r^2)(Nz-E_N(c))+2(c+r)E_(N+1)(c)] >=0.       (3)
```

If c>=0, then Nz-E_N(c)=-W(c). When 2(c+r)>=1-r^2, (1) shows the bracket is nonnegative. Otherwise c<1/2 and r<sqrt(2)-1<1/2; W(c)<=2Nc<=2Nz, and the negative term is bounded in absolute value by 2Nz r^N. By (2) the positive first term is at least z N(N+2) r^(N/2+1)(1-r)>=2Nz r^N (N>=2, 1-r>1/2).

If c=-d<0, then Nz-E_N(c)=W(d)>=0 and E_(N+1)(c)=E(d). When d<=r the bracket is nonnegative. For d>r put delta=1-d (so z=1+d). The bracket equals
```
(1-r^2)W-2(d-r)E=(2delta-e^2)W-2(d-r)(E-W).
```
Since 2(d-r)<=z e (difference (1+r)(1-d)>=0), (1) bounds it below by
-delta[e^2 N(N^2-4)/3+ze N(N+2)].
The positive first term of (3) is 4rz delta A, at least
r^N delta z e N(N+2) r^(1-N/2) by (2). The elementary binomial inequality r^(-(N/2-1))>=1+(N/2-1)e leaves enough to pay for the e^2 term, because
z N(N+2)(N/2-1)>=N(N^2-4)/3
for z>=1, N>=2. Thus (3) holds in every case.

This proves the strict comparison for 0<r<1. The endpoint r=0 is constant; r=1 follows by continuity, or directly from
T_N(1,x)=[N+1-U_N(x)]/[2(1-x)]=2(1+x)sum_{j=0}^{N/2-1} U_j(x)^2,
with removable endpoint and T_N(1,-1)=0. The sum contains U_0^2=1, so strictness holds for x>-1.

For r<=1/16, the k=2 term changes by 2(N-1)rz. All k>=3 together have absolute change at most
(N-1)z sum_{k>=3} r^(k-1) k(k^2-1)/3
=2(N-1)rz[(1-r)^(-4)-1]<=(N-1)rz,
since (16/15)^4<3/2. This gives the quantitative assertion.

A useful reverse-taper corollary: for 0<t<=s<=1, the kernel with coefficients t^(k-1)(1-s^(N+1-k)) also has its minimum at -1. In fact F(r)=r^(-N)[K_N(r,x)-K_N(r,-1)] has derivative -r^(-N-1)[T_N(r,x)-T_N(r,-1)]<=0 on (0,1], and the desired difference is t^N[F(t)-F(t/s)]. This argument does not cover t>s. One cannot extend the triangular theorem to arbitrary r>1: exact N=10,r=3/2,x=17/20 gives gap -18878204389509/512000000000<0.

## 3. Uniform positive limit at alpha=2

Set eps=2-alpha. For j>=3 write c_j=eps h_j(eps); h_j=0 for j>n. The exact hypergeometric coefficient formula gives
```
h_j(eps)= [(2-eps)(1-eps)/(j(j-1)(j-2))]
           product_{i=1}^{j-3}(1+eps/i)
           product_{l=n-j+1}^n l/(l+1-eps).
h_j(0)=2(n-j+1)/[(n+1)j(j-1)(j-2)]  (3<=j<=n).
|c1(0)|=2n/(n+1), c2(0)=(n-1)/(n+1).
```
Here c1(0), c2(0) mean alpha=2 (eps=0), and c1 is negative, c2 positive. For k>=2, B_k(eps)=beta_k/eps extends continuously:
B_k=|c1|h_(k+1)-c2 h_(k+2)-eps sum_{j=3}^{n-k}h_j h_(j+k).
The k=1 term cancels in the endpoint difference. Thus d_k=k B_k(0) is
```
d_k=2/(n+1)^2 [2n(n-k)/((k-1)(k+1))
               -(n-1)(n-k-1)/((k+1)(k+2))]
   =2/(n+1)^2 [(n-k) a_k+b_k],
a_k=2n/((k-1)(k+1))-(n-1)/((k+1)(k+2)),
b_k=(n-1)/((k+1)(k+2)).
```
For k>=2 both are positive moments:
a_k=integral_0^1 r^(k-1) f(r) dr, b_k=integral_0^1 r^(k-1) g(r) dr,
where
f(r)=n(r^(-1)-r)-(n-1)r(1-r)=(1-r)[n/r+n-(n-1)r]>0,
g(r)=(n-1)r(1-r)>=0.
The singularity of f at 0 is harmless in the difference because the k=1 term vanishes. Since n-k=N+1-k, the normalized limiting gap is exactly
```
L_n(x) = lim_(eps downarrow 0) [Q(x)-Q(-1)]/eps
       = 2/(n+1)^2 integral_0^1 { f(r)[T_N(r,x)-T_N(r,-1)]
                          + g(r)[K_N(r,x)-K_N(r,-1)] } dr.
```
Both integrands are nonnegative by Sections 1–2. On 0<r<=1/16, r f(r)>=n(1-2r^2)>=n/2. Retaining only that part of the T contribution proves
L_n(x)>=[n(n-2)/(16(n+1)^2)]z>=3z/256.
The final inequality is 16n(n-2)-3(n+1)^2=(n-3)(13n+1)>=0.

## 4. Explicit finite-epsilon band

Let H=H_(n+1). For 0<=eps<=1/(6H), comparison of h_j(eps) with h_j(0) shows
```
|h_j(eps)-h_j(0)|<=6 eps H h_j(0),  h_j(eps)<=2h_j(0).
```
Indeed their ratio is (1-eps/2)(1-eps) product_i(1+eps/i) product_l(1-eps/(l+1))^(-1). Its lower bound is 1-3eps/2 and its upper bound is exp(3 eps H)<=2 (use -log(1-v)<=2v for v<=1/2). The upper deviation is at most 6 eps H, by exp(v)-1<=2v for 0<=v<=1/2. The inequalities include indices >n by extension by zero. Consequently h_j<=4/[j(j-1)(j-2)] and sum_{j>=3}h_j<=1.

The elementary factors c1=-(2-eps)n/(n+1-eps) and c2=(2-eps)(1-eps)n(n-1)/[2(n+1-eps)(n-eps)] have |c1|<=2, c2<=1, | |c1(eps)|-|c1(0)| |<=eps and |c2(eps)-c2(0)|<=3eps. For the latter, differentiate the two factors: the first has absolute derivative <=3/2, the second is <=1 and has derivative <=1/(n+1-eps)+1/(n-eps)<=1. For k>=2, inserting these bounds in B_k gives
```
|B_k(eps)-B_k(0)|
 <= eps[(12H+1)h_(k+1)(0)+(6H+3)h_(k+2)(0)
               +sum_{j>=3}h_j(eps)h_(j+k)(eps)]
 <= eps(36H+12)/[k(k-1)(k+1)].
```
Here both h_j(0) terms are bounded by 2/[k(k-1)(k+1)] and the last sum by 4/[k(k-1)(k+1)]. Apply the Chebyshev derivative bound in Section 1 to k times this error. With S=sum_{k=2}^N k=N(N+1)/2-1,
```
abs( [Q(x)-Q(-1)]/eps - L_n(x) ) <= eps (4+12H) S z.
```
At eps<=eta_n the right side is at most 3z/512; also eta_n<=1/(6H) for N>=2. The uniform lower bound of Section 3 now gives the stated strict finite band. At alpha=2 c_j=0 for j>=3, hence only k=1 can contribute and Q is constant.

## 5. Evidence and limits

[Lean scalar core](../sims/HyperNearTwoDirector.lean) kernel-checks ten rational algebra and inequality declarations with Lean 4.36.0-rc2 (only propext, Classical.choice, Quot.sound). The trigonometric identities, analytic integrations and all-degree proof are written above, not an end-to-end Lean theorem. [Exact rational diagnostic](../sims/check_near_two_director.py) checks 3,816 kernel identities/comparisons and 112 literal finite-band instances, all PASS; these diagnostics do not replace the proof for all real parameters. The exact original statement follows the dossier and A41's source transcription; no fresh primary-page image or exhaustive priority search is claimed. In particular the middle parameter interval for n>=85 is still open, and the separate Agent44 coefficient-positivity original requires A/B. The new triangular comparison and reverse taper for t<=s provide a possible route via positive moment decompositions; the r>1 counterexample shows that the unrestricted taper route needs additional structure. No new verified-original increment.
