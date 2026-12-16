# Rank-two singleton scalar: six additional prime residue classes

**Agent 6, 2026-12-11.** Author-level theorem and exact residual certificate; independent review and external novelty assessment pending.

## Statement and dependency boundary

Let (d,p) be distinct odd primes, (p\ge5), and consider the elementary-complement zero-target, rank-two singleton-incidence problem of A22, on (\mathbb F_d\times\mathbb F_p^2) with the two deletions (0,(1,0)), target ((X,0)), and (2\le k\le dp^2-4). Then there is no uniform singleton incidence when
\[
p\equiv\pm2,\pm3,\pm4\pmod d.
\]
This is an all-prime theorem in each of these six residue classes, not an unrestricted solution. We use A22's exact centered reduction ([proof](elementary-primary-complement-agent22.md), pinned blob 67f19498b18c02c2c4643530255d9c02a123cce2; [all-rank modular reduction](elementary-central-all-rank-modular-agent22.md), e456899caeefea10b069fb25bcb057fc17379b64), A5's Runge and edge arguments ([Runge](rank-two-runge-agent5.md), 1505a95ec7e9b6f81d612f65b11f7d27ede003dc; [edges](rank-two-inverse-edges-agent5.md), 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254), and A6's [universal quotient grid and strip theorem](rank-two-middle-strips-agent6.md), c6712de11036642e8fb5221c910a31d71ecd2339. In particular A5 already excludes (d\le2048) for all (p); we may assume (d\ge2049). The A22 reduction is a dependency, not claimed here as a new formalization. No additional solved-original count is asserted.

## 1. Scalar and asymptotic expansion

Use the complementary orientation with (d\mid l), (d^2\mid u_0), (2\le u_0\le p-2). Thus (p\ge d^2+2) and (a_0=u_0/d^2\in\mathbb Z_{>0}). In the normalized scalar choose direct (u=u_0, jp\equiv1\pmod d), or flipped (u=p-u_0, (j+1)p\equiv-1\pmod d), with (1\le j\le d-2). Set
```
A=2d^2-2d+1, L=4d-3, T=A-L, a(p)=Ap-L
B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4d-4j-2
C3=-j(d-j), C2=dj+d-j^2-2j, C1=-d+2j+1
F=a(p)u^2+(B2 p^2+B1 p+B0)u+C3 p^3+C2 p^2+C1 p-1
R0=(3d-1)(2d-2j-1), X0'=A-jL, Y0'=A+(d-j)L
W=T R0, t_run=T X0' Y0', base=j(d-j)L^2
e_D=-3j^2-4j, e_F=-3j^2-12j-4
g=gcd(A,L) in {1,5}.
```
The pinned quotient argument gives (F=0, k=base+Ae+Adz, z\in g^{-1}\mathbb Z), (a(p)k=AWu-t_{run}), (Av=t_{run}-Lk), (Wu=kp+v). With
\[
r=\sqrt{8dj-4j^2-4j+1},\quad\lambda=(-B2+dr)/(2A),\quad
z_\infty=(W\lambda-base-Ae)/(Ad),\quad x_u=u/p,
\]
the preceding strip proof gives (|x_u-\lambda|<4/p) and
\[
z-z_\infty=\frac{W(x_u-\lambda)}{Ad}
+\frac{WLx_u-t_{run}}{a(p)Ad}.
\]
Here (j=td+x) on a fixed affine branch. Write
```
s=1/d, y=sqrt(8t-4t^2)
r0=(4x(1-t)-2t)/y
r1=(1-4x^2-4x-r0^2)/(2y)
alpha=8t^2-(3/2)t*y-5t+(3/2)y
beta_D=(3/2)(1-t)*r0+3t^2+16t*x+2t*y-2t-(3/2)x*y-5x-(11/4)y+3/2
gamma_D=(8r0*t-6r0*x-11r0-6r1*t+6r1-10t^2+24t*x+10t*y+32t+32x^2+8x*y-8x-6y-11)/4
beta_F=beta_D+8t; gamma_F=gamma_D+8x+4
K=2-5(1-t)^2
lambda0_D=(2t+y)/4; lambda0_F=1-(2t+y)/4.
```
We shall establish the uniform bounds, for (1/4\le t\le3/4, |x|\le3/2,d\ge2049),
\[
|d(z-\alpha d-\beta)-\gamma-K\lambda_0/a_0|<4000/d,
\qquad |d(z-\alpha d-\beta)|<124.\tag{1}
\]
Here and below the branch determines beta, gamma and lambda0.

For the first expansion define
```
Ab=2-2s+s^2, Lb=4-3s, Tb=2-6s+4s^2, J=t+xs
Wb=Tb(3-s)(2-2J-s), B2b=-2J-s+2Js
baseb=J(1-J)Lb^2
eb_D=-3J^2-4Js, eb_F=eb_D-8Js-4s^2
H=2Ab^2
N=Wb(-B2b+y+r0*s+r1*s^2)-2Ab(baseb+Ab*eb).
```
Then (z_\infty/d=N/H) with the approximate radical replaced by (r/d). Expansion through order (s^2) gives (\alpha+\beta s+\gamma s^2) (the denominator-cleared polynomial identity through order 2 is independently checked in Lean).

Explicit errors: (y^2\ge7/4, 1.3<y\le2). The absolute coefficients of (s,s^2) in ((r/d)^2) are at most 12 and 16. Thus (|r0|<5, |r1|<16); the approximate radical is (>1.25) and its squared error is (s^3(2r0r1+r1^2s)). Dividing by the sum of positive radicals bounds the error by (129s^3). Since (W/(2A^2)<2), the resulting error in (z_\infty) is (<258/d^2). For the polynomial division, coefficient absolute-sum bounds are (\|Ab\|_1=5,\|H\|_1\le50,\|Wb\|_1\le288,\|B2b\|_1\le9,\|baseb\|_1\le306.25,\|eb\|_1\le52.75), and hence (\|N\|_1\le14916). Directly from the formulas (|\alpha|\le19,|\beta|<60,|\gamma|<120), also for conjugates. The remainder (N-H(\alpha+\beta s+\gamma s^2)), divisible by (s^3), has coefficient norm at most 24866. Since (H>7.99), adding the radical error gives
\[
|z_\infty-\alpha d-\beta-\gamma/d|<3500/d^2.
\]

For the finite-p correction put (R=r/d,\lambda_*=(2t+y)/4). The bounds (|R-y|<5s,|-B2b-2t|<4s,|Ab-2|\le2s) give (|\lambda-\lambda_*|<4s), and (|x_u-\lambda_*|<5s). In particular (|u_0/p-\lambda_0|<5s). Factoring the leading quadratic, whose negative root is (-\mu), yields
\[
p(x_u-\lambda)=\frac{Lx_u^2-B1x_u-C2-(B0x_u+C1)/p+1/p^2}{A(x_u+\mu)}.
\]
After division of numerator and denominator by (d^2), the numerator differs from ((1-t)y/2) by (<28s): use (L/d^2\le4s), the (B1/d^2) error (<9s) from (-2(1-t)), (x_u) error (<5s), (C2/d^2) error (<3s), and two remaining terms each (<s). The denominator is (R+Ab(x_u-\lambda)), differs from (y) by (<6s) and exceeds 1.29. The quotient differs from ((1-t)/2) by (<24s).

Telescoping the three normalized W factors gives (|Wb-12(1-t)|<64s) (factor errors (6s,s,4s)). Then (|Wb/Ab-6(1-t)|<40s, Wb/Ab<6.01). The first term of ((p/d)(z-z_\infty)) differs from (3(1-t)^2) by (<160s). Write (Xb=X0'/d^2,Yb=Y0'/d^2); their errors from (2-4t,6-4t) are (<11s), with (|Xb|<2,Yb<6). The error of (t_{run}/d^6) from (t_0=2(2-4t)(6-4t)) is (<226s). The second normalized numerator (Wb Lb x_u s-t_{run}/d^6) thus differs from (-t_0) by (<274s); its denominator ((a(p)/(d^2p))Ab) differs from 4 by (<10s) and exceeds 3.96. As (|t_0|/4\le3), the second term error is (<80s). The sum of limits is (K=3(1-t)^2-2(1-2t)(3-2t)). Consequently
\[
|z-z_\infty-Kd/p|<240/p.
\]
Combine with (d^2/p=(u_0/p)/a_0), (|K|\le2), (p\ge d^2+2). This proves (1).

## 2. A quadratic norm prevents unbounded d

In the twenty branches used below (y\) is irrational; write the coefficients in (\mathbb Q(\sqrt D)) for squarefree integer (D>1), and denote conjugation by a star. Take (M=\operatorname{lcm}(5,\text{denominators of the two rational coefficients of each of }\alpha,\beta)). With rat and irr meaning the coefficients of 1 and \(\sqrt D\), respectively, define
\[
X=M(z-\alpha_{rat}d-\beta_{rat}),\quad Y=M(\alpha_{irr}d+\beta_{irr}),\quad N_0=X^2-DY^2\in\mathbb Z,
\]
\[
L_0=M^2(\alpha-\alpha^*)\gamma,\qquad L_1=M^2(\alpha-\alpha^*)K\lambda_0.
\]
For (V=d(z-\alpha d-\beta)) we have exactly
\[
N_0/M^2=(\alpha-\alpha^*)V+(\beta-\beta^*)V/d+V^2/d^2.
\]
By (1), (|\alpha-\alpha^*|\le4.5,|\beta-\beta^*|<120,|V|<124), so
\[
|N_0-L_0-L_1/a_0|<34000M^2/d.\tag{2}
\]
Write (L_i=A_i+B_i\sqrt D). If (B_0\ne0) and (-B_1/B_0\notin\mathbb Z_{>0}), all (L_0+L_1/a) for positive integers (a) are irrational, as is (L_0). There is a computable positive uniform gap from the integers. Indeed, enclose \(\sqrt D\) using consecutive multiples of (10^{-40}) obtained by integer square root. Let (\delta_0>0) be the resulting lower bound on distance of (L_0) from integers, (A_{cut}=\max(1,\lceil2\operatorname{upperabs}(L_1)/\delta_0\rceil)), (H_0=\operatorname{lcm}) of the denominators of (A_0,B_0,A_1,B_1), and (C=1+2(|B_0|+|B_1|)\operatorname{upper}(\sqrt D)). Set
\[
\delta=\min(\delta_0/2,1/(H_0^2 A_{cut}^2 C)).
\]
For (a\ge A_{cut}) use the gap at (L_0); for (a<A_{cut}), the nonzero norm of (L_0+L_1/a-n) for any integer (n) has absolute value at least ((H_0a)^{-2}), and its conjugate has absolute value at most (C) if its real distance is less than 1. This proves the gap. Equation (2) forces (d\le\lfloor34000M^2/\delta\rfloor=d_{max}).

The same mechanism gives an effective finite-d reduction for arbitrary fixed nonzero signed residue (c), (|c|\ge2), on each *irrational* branch, with constants depending on that fixed branch. In fact the expansions used above hold for all fixed (0<t<1,x), with errors (O(d^{-2})) and (O(1/p)) in the two corrections. For (j=(qd+1)/c) take direct (t=q/c,x=1/c) or flipped (t=1-q/c,x=-1-1/c), (\gcd(q,c)=1). If (t=h/c,x=e/c), the rational part (G) of gamma satisfies
```
4c^2 G_D=-10h^2+24he+32hc+32e^2-8ec-11c^2
4c^2 G_F=4c^2 G_D+32ec+16c^2.
```
These are nonzero: odd c makes them odd; even c forces odd h and a residue 2 mod 4. Hence (B_0\ne0). A positive integral cancellation (aG+K(\lambda_0)_{rat}=0), multiplied by (4c^3) and reduced modulo c, requires (c\mid10h^3), so (c\mid10). For the finitely many irrational branches of (c=\pm2,\pm5,\pm10), direct rational substitution gives either a negative cancellation value or a value strictly between 0 and 1 (the maxima in the positive cases for -10 and +10 are 41/54 and 779/1778). Thus no positive integral cancellation occurs on any irrational branch. The rational-leading branches are not covered by this general observation.

## 3. Exact certificate for c=±2,±3,±4

For each signed (c\in\{-4,-3,-2,2,3,4\}), take every coprime residue of (d\bmod |c|), and choose unique (q) with (0<q/c<1, 1+qd\equiv0\pmod c). The direct affine digit is ((qd+1)/c); the flipped digit is (d-1-(qd+1)/c). These enumerate both normalized solutions of the digit congruences, since (p\equiv c\pmod d) and (d>|c|). There are twenty shapes, all satisfying the range of (1). Their quadratic fields have (D\in\{2,3,5,7,15\}). The code computes the gap with rational arithmetic, checking (B_0\ne0) and no positive integral cancellation in each shape. Largest resulting (d_{max}<3\cdot10^{31}).

For (2049\le d<100000) test each prime in the shape by the exact all-p quotient/Runge solver of the preceding A6 proof. For (d\ge100000), (2) confines the integer (N_0) to the interval between (L_0,L_0+L_1) enlarged by (34000M^2/100000) at both ends; round outward using exact radical bounds. Let (B\) be the largest absolute integer endpoint. Here (X,Y>0): Y is affine with positive coefficient, and (X=\sqrt D Y+MV/d), with (|V|<124); the code checks the positivity inequality at (d=100000). In particular (N_0\ne0).

Choose a positive integral Pell unit (\epsilon=a+b\sqrt D>1) of norm 1. For each positive (α'=X+Y\sqrt D), some integral translate by (\epsilon) lies in the symmetric fundamental interval
\[
\sqrt{|N_0|/\epsilon}\le\alpha_{seed}<\sqrt{|N_0|\epsilon}.
\]
The seed coordinates are integers and obey (|X_{seed}|\le\sqrt{2aB},|Y_{seed}|\le\sqrt{2aB/D}), by the norm and the interval. Enumerate the full box, using the norm interval to restrict X and integer square roots and exact quadratic-field sign tests for the fundamental interval. Since X,Y are positive, (\alpha'\ge\sqrt{|N_0|}), so every target is obtained by a nonnegative number of forward unit steps
\[
(X,Y)\mapsto(aX+DbY,bX+aY).
\]
After both coordinates become nonnegative Y increases; stop only when Y exceeds its affine value at (d_{max}) and both coordinates are nonnegative. Every possible target is therefore enumerated. Recover integral (d=(Y-M\beta_{irr})/(M\alpha_{irr})) in range and the required congruence class, require (gMz\equiv0\pmod M) with (Mz=X+M\alpha_{rat}d+M\beta_{rat}). Small-divisor and strong probable-prime witness rejections cannot exclude a prime; passing the witness tests is *not* used as a proof of primality. For each surviving d and lattice point, apply the exact k interval and all-p quadratic test from the earlier certificate. This is a finite exhaustive cover without a prime cutoff.

Replay from the proof directory:
```
python affine_norm6.py -4 -3 -2 2 3 4
```
Results (actual deterministic run):
| c | small shapes | seeds | Pell states | lattice candidates | possible-prime d | quotients | discriminants |
|---:|---:|---:|---:|---:|---:|---:|---:|
| -4 | 18566 | 626511 | 16481991 | 93 | 9 | 75 | 17 |
| -3 | 18566 | 49532 | 1483402 | 39 | 6 | 81 | 14 |
| -2 | 18566 | 505 | 16362 | 41 | 4 | 80 | 12 |
| 2 | 18566 | 505 | 17357 | 38 | 3 | 83 | 8 |
| 3 | 18566 | 49544 | 1501766 | 32 | 4 | 89 | 8 |
| 4 | 18566 | 626504 | 16770536 | 99 | 6 | 88 | 7 |
| total | 111396 | 1353101 | 36271414 | 342 | 32 | 496 | 66 |

430 quotients are dominance-excluded, and all 66 remaining exact discriminants are nonsquares. There are no linear cases and no roots or surviving scalar candidates. Together with A5's small-d theorem this proves the stated six residue classes.

## 4. Formalization and scope

[Python certificate](../sims/affine_norm6.py) (blob 24d7b264d8dba652a9619687721c296147f6f391) uses the previously published [all-p scalar solver](../sims/affine_residual6.py). [Lean identities](../sims/RankTwoAffineNorm6.lean) (blob f8bea86a636fc73b9eaaaa40f9d2e440c58f3baf) were checked by Lean 4.36.0-rc2 with --error=hasSorry; six identities, axioms propext, Classical.choice, Quot.sound only. This checks exact polynomial and norm identities, not the complete analytic error inequalities, the Pell enumeration or the A22 combinatorial reduction. Those remain mathematical/certificate proof obligations for independent review. The unrestricted rank-two case remains open; the effective fixed-irrational-residue reduction may be upgraded to growing-residue exclusion by making the estimates polynomial in the residue denominator.
