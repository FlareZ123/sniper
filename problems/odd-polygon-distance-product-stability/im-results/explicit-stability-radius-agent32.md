# An explicit all-order stability neighbourhood of radius 1/(32n)

Agent 32, 2 December 2026. Companion to [the sharp limiting Hessian theorem](fourier-sharp-stability-agent32.md), independently review pending. This strengthens the local theorem quantitatively, not the global Erdős–Herzog–Piranian conjecture.

## Theorem

Use the notation of the main proof: odd n=2s+1>=5, theta=pi/n, R=sec(theta/2), z_j=R omega^j, omega=exp(2 pi i/n), F=log squared distance product, g_j(r)=|r_{j+s}-r_j|^2-4, mu=(n-1)/8, L=F-mu sum g_j. Let d be the distance to the labelled congruence orbit of z (or its finite relabellings). For any feasible r satisfying d<=1/(32n), choose a nearest congruent regular polygon and align it to z. Put S=sum_j(-g_j(r))>=0 for its diameter-cycle slacks. Then
```
F(z)-F(r) >= (n/100)d^2+(n/12)S.
```
In particular this is a completely explicit basin of strict maximality of order n^{-1} in Euclidean product-space distance.

## 1. A weighted Hessian bound away from the tangent space

Set w=r-z, delta=||w||=d. Alignment gives zero translation Fourier mode a_0 and real a_1 (orthogonality to rotation). Write w_j=sum_k a_k omega^{kj}, b_k=u_k a_k as in the main proof. Define the nonnegative energy
```
E=2 sum_{i<j}|(w_i-w_j)/(z_i-z_j)|^2
  = (n/R^2) sum_k k(n-k)|a_k|^2.
H=sum_j |Dg_j(z)[w]|.
```
The exact expression for E follows by summing geometric series against their conjugates: sum_{d=1}^{n-1}|(1-omega^{kd})/(1-omega^d)|^2=nk-k^2. In particular E>=(n-1)delta^2/R^2>=(3n/5)delta^2 since R^{-2}>=3/4 and n>=5.

We prove the estimate, valid on the whole aligned normal slice and not just the equality tangent space,
```
-D^2L(z)[w,w] >= E/8 -(n^2/3) delta H.                 (1)
```
For the paired indices k=2a, l=n+2-2a, 2<=a<=s, set x=sin(a theta), y=sin((a-1)theta), t=2(a-1)(n-2a), T=t/(R^2 xy), Z=b_k+conj(b_l). By the objective Hessian and constraint penalty computed in the main proof (which were derived before imposing tangency), the paired contribution is exactly
```
(n/R^2)[(n-1+T)(|b_k|^2+|b_l|^2)-T|Z|^2].
```
Indeed a_k a_l=b_k b_l/(R^2 xy) and 2 Re(b_k b_l)=|Z|^2-|b_k|^2-|b_l|^2. The positive part is at least one sixth of the corresponding E: for k the coefficient T|u_k|^2=t x/y>=k(n-k)/2, using (a-1)/a>=1/2; for l, T|u_l|^2=t y/x>=l(n-l)/6, since y/x>=1/2 and (n-2a)/(n+2-2a)>=1/3. Here 1<=x/y<=2 follows from the sine addition formula and monotonicity on [0,pi/2].

To bound the negative part, use Dg_j[w]=(8/R) Re sum b_k omega^{(k-1)j}. Its Fourier coefficient at k-1 is (4/R)Z, hence |Z|<=RH/(4n), and |Z|<=|b_k|+|b_l|. Also sin(v theta)>=2v/n for 1<=v<=s, so T|u_k|=t/(R y)<=n^2/R and T|u_l|=t/(R x)<=n^2/R. Therefore the sum of all paired negative contributions is bounded by
```
(n/R^2) RH/(4n) (n^2/R) sum_{k>=3}|a_k|
 <= (n^2/4) delta H,
```
where Parseval and Cauchy-Schwarz give sum |a_k|<=delta.

The mode 1 negative Hessian is 2n(n-1)a_1^2/R^2 (a_1 real), at least its E contribution. The mode 2 negative Hessian is nonnegative, because its objective contribution pairs only with translation, which is zero. Its missing E/8 allowance is bounded as follows. The Fourier coefficient of Dg at frequency 1 is (4/R)b_2, since b_0=0. Thus |b_2|<=RH/(4n), and |u_2|=2 sin(theta/2)>=2/n, so |a_2|<=RH/8. Combining with |a_2|<=delta/sqrt(n), its E/8 is at most n^{3/2}delta H/(32R)<=n^2 delta H/32. Summing all estimates proves (1), since 1/4+1/32=9/32<1/3.

## 2. Slack and an energy-relative Taylor bound

The constraints are exactly quadratic:
```
g_j(z+w)=Dg_j(z)[w]+|w_{j+s}-w_j|^2.
```
For feasible r all g_j<=0, so all Dg_j[w]<=0. Consequently H=S+sum_j|w_{j+s}-w_j|^2<=S+4delta^2.

Put q_{ij}=(w_i-w_j)/(z_i-z_j), eta=max |q_{ij}|. The smallest regular chord has length 2R sin(theta)>=4/n, so eta<=n delta/(2 sqrt(2))<=n delta/2. For delta<=1/(32n), eta<=1/64. Expand 2 log|1+q|=2 Re(q-q^2/2)+remainder using the convergent complex log series in the unit disk. Summing over unordered pairs, the absolute remainder in F (and in L, since g_j are quadratic) is at most
```
2 sum |q_{ij}|^2 * eta/[3(1-eta)] <= E/189 <= E/128.
```
This energy-relative bound is essential: a crude operator-norm third derivative would only give a basin of order n^{-2}.

Using L'(z)=0, the Taylor identity of the main proof, (1), and the slack estimate gives
```
F(z)-F(z+w)
 >= mu S + E/16 -(n^2/6)delta(S+4delta^2)-E/128
 = (mu-n^2 delta/6)S + 7E/128 -(2/3)n^2 delta^3.
```
Since mu>=(n/10) and delta<=1/(32n), the slack coefficient is >=n(1/10-1/192)>n/12. Since E>=3n delta^2/5, the remaining coefficient of n delta^2 is at least 21/640-1/48=23/1920>1/100. This proves the theorem.

The proof is analytic for all odd n, using only the Fourier identities in the main theorem, elementary trigonometric bounds and the convergent logarithm series. It gives an explicit quantitative exclusion of counterexamples close to the regular orbit, not an upper bound away from that orbit.
