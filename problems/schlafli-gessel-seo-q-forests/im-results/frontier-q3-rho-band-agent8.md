# Full numerical Stieltjes connectedness on the wider q=3 mixed band

Agent 8, 2026-12-01, Director issue #1169. New all-order companion to [q=2 band](frontier-q2-rho-band-agent8.md); independent review and external priority pending.

## Statement

For q=3, every -1<rho<=4, and every physical K=x/v in (0,1+rho], use u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, z=(y-u)/v. The full numerical Stieltjes set on y>=0 is exactly [0,u+v z_*(rho)], independently of K. The endpoint satisfies
```
|z_*(rho) - (2975+849 rho+36 rho^2)| < 10.
```
The once-shifted normalized Hankel has a simple one-dimensional kernel at z_*, the unshifted operator remains coercive, and all finite sections remain strictly positive. The result persists for every q in a common open interval about 3, uniformly over the entire physical rho band (no explicit radius asserted); z_* is locally real analytic in (q,rho). The endpoint bound persists for sufficiently small q variation. This is not a solution of general connectedness or the original joint coefficientwise Sokal conjecture.

## 1. Analytic q=3 constants and all-order tail certificate

For n>=1 use L_n=product_(j=1)^(n-1)(1+rho 3^(-j)+z 3^(-n)); put L_0=1/K. The normalized operator is B_s[i,j]=3^(-(i-j)^2) L_(s+i+j), s=0,1. The bottom block of B_1 after removing index zero equals B_3. All these are bounded on l^2 on compact parameter ranges.

Let lambda=product_(j>=1)(1+rho 3^(-j)). For -1<=rho<=4,
```
(2/3)(5/6) <= lambda <= product_(j=1)^16 (1+4*3^(-j))/(1-2*3^(-16)) < 15/2.
```
The lower bound uses the first factor and the sum of remaining negative factors <=1/6. For 0<=z<=7000 (covers transition and lower region), n>=16,
```
1-2*3^(1-n) <= L_n/lambda
 <= [(1-2*3^(1-n))(1-7000(n+1)3^(-n))]^(-1).
```
The omitted tail sum is at most 2*3^(1-n); for the inserted z factors, sum_(j<n) 1/(1+rho*3^-j) <= n+1 since rho>=-1. Thus |L_n/lambda-1|<.01 at n>=16 and <10^-6 at n>=32. Also L_n<8 and L'_n<1 for n>=16. The exact numerical constants are checked in the replay.

The q=3 Gaussian G[i,j]=3^(-(i-j)^2) has G>=(3/10)I and norm <17/10 by absolute off-diagonal row sums; bound sum_(d>=2) 3^(-d^2) <=3^-4/(1-3^-5). Split at N=16. The bottom block D of B_s satisfies D-delta I>=.9 lambda G for 0<=delta<=1/100, by the relative tail error and lambda>=5/9. For head row i at distance d=N-i from the tail, its cross vector divided by lambda has norm <=1.01*3^(-d^2)/sqrt(1-3^-6). Therefore its norm after applying (D-delta I)^(-1/2), divided by sqrt(lambda), is at most a_d=2*3^(-d^2), since 1.01^2/[(.9)(.3)(1-3^-6)]<4. Sum_d a_d<3/4. Weighted Cauchy-Schwarz as in the q=2 proof bounds the entire tail Schur correction by diagonal entries lambda*(3/2)*3^(-d^2). Hence positivity of the finite head after subtracting this diagonal and delta I proves B_s>=delta I, strictly coercive when delta=0. The calculation does not truncate the tail.

On each rho rectangle ending at b, replace lambda by the product through j=16 divided by 1-2*3^-16, and for B_0 use the smaller artificial zeroth diagonal 1/(1+b). The full physical matrix is larger by a nonnegative zeroth diagonal. The derivative norm ||partial_z B_1||<100000 follows from ||G||<1.7 and the entrywise bound L'_n<50000 for n<16 at rho=4,z=Z(4)+16<7000 (exact product recurrence); for n>=16 use L'_n<1. The diagonal penalty and derivative bounds are deliberately conservative.

## 2. Continuous-domain certificates

Write Z(r)=2975+849r+36r^2, which has positive value, first derivative and second derivative throughout [-1,4]. The lower and transition range is 0<=z<=Z(r)+16<7000. The finite chord positivity, polynomial trial vector, coefficient convolutions, Bernstein conversion and residual derivative argument are exactly the mathematical methods of Sections 2-4 of [the q=2 mixed-band proof](frontier-q2-rho-band-agent8.md), with the q=3 constants above substituted. We give all changed domains and replay parameters explicitly.

* Use the 20 initial rho subintervals of width 1/4 and the coordinate w=z/(Z(r)+16) in [0,1]. Four-corner bivariate chord with N=16 and diagonal penalty above certifies B_0 strictly coercive on 1324 accepted boxes (max depth 8), and B_3>=I/100 on 457 boxes (max depth 7).
* Write B_1=[1,b^T;b,D], F=1-b^T D^(-1)b, D=B_3>=.01 I. For every finite polynomial trial U=(1,U_tail), E=U^T B_1 U, R=(B_1 U)_tail, F=E-R^T D^(-1)R. In coordinates w=z/(Z(r)-16) on [0,1], 233 adaptive boxes (N=24, trial total degree 6, max depth 7) prove F>0 by exact energy lower and full residual bounds. For omitted infinite coordinates use the q=3 tail sum with L_n<8 and geometric ratio 3^(-(2d+1)).
* On 20 rho boxes, t=z-Z(r) in [-16,16], use N=28 and trial degree 8. The derivative upper bound is E_Y+2||R||||R_Y||/.01+100000 h_t (||R||/.01)^2, with Y the normalized t coordinate and h_t=16. For the omitted residual derivative use L'_n<1. All 20 boxes give a strictly negative upper bound. Thus F_z<0 on the entire transition strip, not merely at grid points.
* The same 20 rho boxes with t centered at -10 and +10, radius 1/64, N=28, trial degree 8, certify respectively F>0 and E<0, all 40 tests. This gives the stated tighter bracket and a unique simple F zero.
* Beyond the strip, 20 boxes (N=16, degree 5) certify a finite negative energy throughout z=Z(r)+16+(Z(r)/2)w, 0<=w<=1. No positive-tail assumption is used in the upper witnesses.

For all z>=1.5 Z(r)+16, expand D_4(q=3,r,z) after substituting z=1.5 Z(r)+16+t. Each of the nine coefficients in t (degrees 0 through 8) has strictly negative Bernstein coefficients on r in [-1,4], verified by exact rational arithmetic after r=5w-1. Thus D_4<0 there for all t>=0. This gives permanent exclusion, without any compact upper truncation. It also agrees with the global TN4 unique-root theorem.

Combining the strict lower positivity, strictly decreasing scalar crossing, unshifted coercivity, and permanent upper exclusion proves the claimed all-order interval (using the known positive law for y<=u). At the boundary the invertible block D gives a one-dimensional kernel; finite moment sections are strict by the growth argument.

## 3. Persistence and replay

As in the q=2 band, strict margins on the finite compact covers and analytic summable Gaussian tail majorants persist uniformly in q close to 3. For the unshifted first entry near rho=-1 use the finitely many artificial diagonal bounds independent of q, so no divergent coordinate enters the compactness argument. Beyond a common finite z, the leading coefficient of D_3 is -q^4(q-1)^4, uniformly negative and with remaining coefficients uniformly bounded on the compact q,rho set. On the compact intermediate range, strict negative witnesses at q=3 persist. Operator-norm analytic dependence and the simple F zero yield the locally analytic endpoint.

Run [check-frontier-q3-rho-band-agent8.py](../sims/check-frontier-q3-rho-band-agent8.py) with Python 3, NumPy object arrays, SymPy, and the companion q=2 fixed-rho interval-arithmetic module. All proof decisions use exact rational or outward-rounded integer arithmetic, with exploratory fit serving only to select Z. Optional arguments pd0 pd3 lower upper der bracket poly permit independent parallel replay. Local execution passed 1781 chord boxes, 233 positive Schur boxes, 20 upper negative Schur boxes, 20 derivative boxes, 40 tighter bracket boxes, and 9 negative Bernstein coefficient vectors. The code is a q=3 specialization of the q=2 exact certificate, with simpler analytic diagonal tail penalty from absolute row sums. No explicit radius or full q>1 connectedness claimed, independent review and external priority pending, no original verified count.
