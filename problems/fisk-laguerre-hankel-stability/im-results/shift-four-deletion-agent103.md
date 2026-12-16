# Uniform reverse-Bessel second-derivative stability and the shift-four frontier

Agent 103, 2026-12-12. **New author theorem for the auxiliary factor at every degree; exact shift-four stability through m=599; the unrestricted shift-four assertion remains open.** No original-problem counter increment.

## 1. Precise statement and relation to Fisk

In the transposed shift-four reduction of [A95](order-four-schwarzian-stieltjes-agent95.md), set N=m+1, B=N(N+1),
\[
r(x)=\sum_{j=0}^N \frac{(2N-j)!}{j!(N-j)!}x^j,\quad
w=xr'/r,\quad g=x+N-w.
\]
Then the monic reduced ordinary Hankel determinant at shift 4 satisfies
\[
F_{m,4}=\frac{r^4 J}{B},\qquad J=\frac{3(g'')^2-2g'g'''}{12}.
\]
This follows from the partition-transpose and Wronskian normalization in A95; g' = 1-S_2, g''=2S_3, g'''=-6S_4 in that notation. The ordinary original coefficients are positive by the exact Laguerre/Wishart reduction. The denominator r has all roots strictly in the left half-plane: it is the monic Laguerre polynomial of degree N at parameter -2N-1. Its complex symmetric tridiagonal matrix has strictly negative diagonal 2j-2N (j=0,...,N-1) and purely imaginary off-diagonal entries i sqrt(j(2N+1-j)) (j=1,...,N-1). Its Hermitian part is the strictly negative diagonal. The three-term recurrence verifies the characteristic polynomial.

**Theorem.** For every integer N>=1, the polynomial A_N=r^3 g'' is strictly Hurwitz stable, of degree 3N-3, with leading coefficient 2B. In particular S_3 is zero-free in the closed right half-plane in the transposed orientation. This is a new uniform auxiliary result, not a proof of all shift-four determinants. It is also the Wronskian of three consecutive fixed-parameter Laguerres starting at degree N-1, up to normalization; that companion uses parameter -2N-1 rather than the -2N parameter of A92's ordinary shift-three theorem.

## 2. Bessel boundary modulus identities

Write S=r(x)r(-x), T=r'(x)r(-x)-r(x)(d/dx)r(-x). The ODE x r''=(x+2N)r'-Nr and its reflected version give
\[
x(T'-S')=2N(T-S),\qquad
x^2 S'''-6Nx S''+[2N(4N+1)-x^2]S'+2NxS=0.
\]
For the latter, differentiate S''=T+2N S'/x+2r'(x)(d/dx)r(-x) and substitute the ODEs. Evenness and leading coefficient give T=S-(-1)^N x^{2N}. Comparing coefficients of x^{2j-1} in the S equation gives
\[
2j(2j-1-2N)(2j-2-4N)S_j+(2N-2j+2)S_{j-1}=0
\]
where S_j is the coefficient of x^{2j}. Thus, for y>0, v=y^{-2},
\[
|r(iy)|^2=y^{2N}P(v),\quad P(v)=\sum_{k=0}^N p_k v^k,\quad
p_k=\binom{2k}{k}(N+k)!/(N-k)!.
\]
All coefficients are positive, and the recurrence, valid with p_i=0 for i>N, is
\[
(i+1)p_{i+1}=2(2i+1)(B-i(i+1))p_i.
\]
Let theta=v d/dv, a=theta log P, b=theta a and Q=1/P. Since 2 Re(r'/r)(iy)=1-Q and Re(w(iy))=N-a, the exact identity is
\[
g(iy)=a+\frac{iy}{2}(1+Q).
\]
Differentiating in y twice (d/dy=-2 theta/y on functions of v) gives
\[
\operatorname{Im} g''(iy)=-\frac{Q}{y}(a+2a^2-2b).
\]
With A_1=theta P, A_2=theta^2 P, the sign numerator is
\[
E=P^2(a+2a^2-2b)=P A_1+4A_1^2-2P A_2.
\]

## 3. New uniform two-colour deletion argument

For 0<=k<=2N define
\[
Z_k=\sum_{i+j=k}p_i p_j,\quad T_k=\sum_{i+j=k}ij\,p_i p_j,\quad
U_k=\sum_{i+j=k}(ij)^2p_i p_j.
\]
These sums run over nonnegative i,j, and Z_k>0. The coefficient e_k of E is, by symmetrizing,
\[
e_k=6T_k+(k/2-k^2)Z_k.
\]
The following deletion identities use only the displayed first-order p recurrence. For each split of k+1, delete a uniformly selected one of the k+1 labelled items. The corresponding unnormalized split of k gets the two incoming weights (i+1)p_(i+1)p_j and (j+1)p_i p_(j+1). Their sum equals
\[
(k+1)p_i p_j(4B-4k^2-2k+12ij)
\]
by expansion, including support boundaries because the recurrence also holds with zero weights. Summing gives
\[
Z_{k+1}=c_k Z_k+12T_k,\quad c_k=4B-4k^2-2k.
\]
In the weighted first moment of ij after deletion, each split (I,J) of k+1 contributes I(I-1)J+JI(J-1)=(k-1)IJ. Thus
\[
(k-1)T_{k+1}=(k+1)(c_k T_k+12U_k).
\]
Consequently
\[
(k-1)T_{k+1}Z_k-(k+1)T_k Z_{k+1}
=12(k+1)(U_k Z_k-T_k^2)\ge0
\]
by weighted Cauchy-Schwarz. This is exact even when c_k is negative. In probabilistic terms the normalized two-colour cross-pair expectation T_k/[k(k-1)Z_k] is nondecreasing in k>=2: deleting one uniformly preserves the normalized cross-pair probability, and the incoming distribution is a tilt by an increasing affine function of ij.

For k>=2, the condition e_k>=0 is equivalent to
\[
\frac{T_k}{k(k-1)Z_k}\ge\frac{2k-1}{12(k-1)}=\frac{1}{6}+\frac{1}{12(k-1)}.
\]
The right side is strictly decreasing. Hence once a coefficient is nonnegative, every later coefficient is strictly positive. Also e_0=0, e_1=-p_1<0, and e_(2N)=(N+2N^2)p_N^2>0. The nonzero coefficients have exactly one sign change. Descartes's rule and the signs near zero and infinity imply E has precisely one positive root, of multiplicity one. No numerical degree test enters this argument.

[Lean certificate](../sims/ShiftFourDeletion103.lean), blob b1a9fd65fd7b4927d2fba327c18d78be15aa5579, checks the universal deletion multiplier and cross-pair count identities, weighted Cauchy-Schwarz for arbitrary finite integer-weight lists, the tilt inequality and the strictly propagating sign implication, without divisions. All seven theorems kernel-check with standard Lean axioms only (propext, Classical.choice, Quot.sound; no sorryAx). The analytic and polynomial-identification steps are prose, not full Lean formalization.

## 4. Finish the auxiliary theorem by a signed Stieltjes argument

From Section 2-3, Im g''(iy) is strictly negative for small y>0, strictly positive for large y, and has exactly one positive-axis crossing. The rational g'' is real on the real axis, regular in the closed RHP, and g''(x)=2B/x^3+O(x^-4) at infinity. On the slit plane let G(z)=g''(sqrt z) (principal square root), rho(t)=-Im g''(i sqrt t)/pi. By a keyhole contour and decay,
\[
G(z)=\int_0^\infty \frac{\rho(t)}{t+z}\,dt,\qquad \int_0^\infty\rho(t)dt=0.
\]
The latter follows by multiplying by z and taking z->+infty under the integral; rho is integrable since it is O(sqrt t) at zero and O(t^-3/2) at infinity. If tau is the single positive zero of rho, (tau-t)rho(t)>0 off tau, and
\[
(z+\tau)G(z)=\int_0^\infty \frac{(\tau-t)\rho(t)}{t+z}\,dt.
\]
This integral converges and is positive for real z>0; for nonreal z its imaginary part has a fixed nonzero sign opposite to Im z. Hence no interior RHP zero. The imaginary-axis boundary at y!=sqrt(tau) is nonzero directly. At z=-tau the limiting G is the strictly negative real integral of rho(t)/(t-tau), convergent by smoothness and the simple crossing. Dominated convergence along -tau+i epsilon proves this boundary value (the rational g'' composed with sqrt extends continuously to each bank). Finally g''(0)=1/[2(2N-1)]>0, by the first three coefficients of r. Since r has no RHP zeros, A_N=r^3 g'' is strictly Hurwitz. Its degree and leading coefficient follow from the asymptotic g=x+B/x+O(x^-2).

## 5. A new exact logarithmic-derivative reduction for the remaining shift-four theorem

The Riccati ODE is
\[
xg'=g^2+(1-x)g-B,\quad xg''=(2g-x)g'-g,\quad
xg'''=(2g-x-1)g''-2g'(1-g').
\]
With S_2=1-g', S_3=g''/2 and J as above, put V=J S_2/S_3^2. The auxiliary theorem makes V regular throughout the closed RHP (no need to assume S_2 nonzero). Let R=g'(1-g')/g''. A direct derivative gives
\[
V=(1+g')/3+(2/3)R',\qquad
R=(2g-x-1-xg'''/g'')/2.
\]
Therefore the cancellation g'+w'=1 and A_N=r^3g'' yield the simple identity
\[
\boxed{V=1-\frac{1}{3}(x A_N'/A_N)'.}
\]
For y real put L(y)=Re[A_N'(iy)/A_N(iy)]. Then Re V(iy)=1-[L(y)+yL'(y)]/3. In particular the following concrete group-delay inequality suffices for the unrestricted shift-four theorem:
\[
L(y)\le3/2,\quad L'(y)\le0quad(y\ge0).
\]
Indeed V tends to 1 uniformly at infinity and has no poles on closed RHP; the harmonic minimum principle gives Re V>=1/2 there. This implies J nonzero, since J=0 would imply V=0. L(0)=3/2 for N>=2, and L=0 for N=1. The equality at zero follows from the evenness of g'' up to order 2N-2, via g(x)-g(-x)=x[1+(-1)^N x^{2N}/S(x)], and r'/r(0)=1/2.

**Open coefficient criterion.** Write C(s)=|A_N(i sqrt s)|^2 and D(s)=2Re[A_N'(i sqrt s) A_N(-i sqrt s)]. For N=2,...,11, exact integer tests show C has strictly positive coefficients, D nonnegative, and D_k/C_k nonincreasing with k (ascending powers, zero padding). This would imply L=D/(2C) nonincreasing by the usual pairwise coefficient-ratio test. No uniform proof of this criterion is claimed; the group-delay statement or any weaker bound L+y L'<3 would suffice. The positivity of C(s) on s>=0 already follows from the new auxiliary theorem, not from these finite experiments.

## 6. Exact finite enlargement of the actual shift-four theorem

Independent [GMP parity-Wronskian checker](../sims/shift_four_finite103.cpp), blob ec1f135425350dde91079816a00db3e98579422f, verifies N=1,...,600. Let s=y^2, M=|r(iy)|^2 and H=M g(iy). Then H_R=N M-s M_s, H_I=y(M+s^N)/2 by Section 2. Compute the exact polynomial imaginary part of
\[
\operatorname{Wr}_y(M,yM,H,yH)=M^4[3(g_{yy})^2-2g_y g_{yyy}]
=12 M^4 J(iy).
\]
For U,V two functions, define M_ij=U^(i)V^(j)-U^(j)V^(i). The determinant equals 3 M_02^2-6 M_01 M_12-2 M_01 M_03, by expanding after the two column subtractions. The code computes its imaginary part divided by y, an ordinary integer polynomial in s. Multiplication is exact signed Kronecker encoding using GMP; small cases use direct convolution. All four ranges [1,100], [101,250], [251,400], [401,600] exited zero. Every N>=2 has exactly the three nonzero coefficient sign runs +,-,+, degree 4N-3; N=1 has -,+. At N=600, the three runs start at coefficient indices 0,2060,2215, and the degree is 2397. By Descartes and the vanishing Stieltjes moment of J(sqrt z)=O(z^-2), both signs occur and exactly two simple positive roots exist when N>=2. N=1 is immediate or by the one-crossing criterion. Applying A95's signed Stieltjes theorem with d=4, at most two strict crossings, and J(x)>0 for x>=0 (from the exact positive-coefficient F/r^4) yields strict Hurwitz stability for all m=1,...,599 at shift 4. This expands the previous finite certification N<=100. It is not an all-m proof.

Compile: g++ -O3 -std=c++17 shift_four_finite103.cpp -lgmpxx -lgmp -o shift4; run ./shift4 lo hi (assertions enabled). The test was performed on the identical computational code with original stale comments and default upper bound 399; the published bytes change only comments and the default upper bound, all tests passed with explicit ranges as above. Source is matched against local Git blob. The universal auxiliary theorem and new group-delay reduction are the material advances beyond bounded tests.

## 7. Priority and next step

The new deletion proof and logarithmic-derivative identity are independent of A92's earlier Catalan monotonicity proof for the ordinary shift-three parameter. Scoped literature search (Bessel Wronskian Hurwitz stability / group-delay monotonicity) found Newton–Zeng arXiv:2612.03642 on **extended two-factor** Bessel Turán expressions, a distinct family, and classical Bessel filter group-delay results for the single reverse Bessel polynomial, not A_N. No external novelty clearance is claimed. Next obligation is the uniform group-delay bound for A_N or a two-crossing theorem for J. The full ordinary order-three and order-four rows are already verified, and unrestricted m>=5,n>=4 remains open.

## 8. Universal convolution theorem kernel-checked

The expanded [Lean formalization](../sims/ShiftFourConvolution103.lean), blob `8f8c4a031534f3233cdb287c1140e56eaa8cd0bc`, imports `ShiftFourDeletion103.lean`. It proves the exact ordered-split sum identities, the full two convolution recurrences, the variance inequality via transport from finite lists, the normalized pair monotonicity inequality, the coefficient correspondence for twice E, and the negative first and positive final coefficient with strict propagation of every nonnegative interior coefficient. The final theorem `bessel_coefficient_single_variation` requires only integer degree N>=1, the stated modulus coefficient recurrence with B=N(N+1), and positive constant term; positivity and exact support are derived rather than assumed. All 17 audited declarations checked under Lean 4.36.0-rc2 with only standard axioms (propext, Classical.choice, Quot.sound); no sorryAx. Run in the sims directory: `lean -o ShiftFourDeletion103.olean ShiftFourDeletion103.lean`, then `LEAN_PATH=. lean ShiftFourConvolution103.lean`. The analytic identification of the modulus with this recurrence, Descartes's rule and Stieltjes zero-free bridge remain in the mathematical manuscript, not the kernel theorem. This is a uniform theorem over all N, not a finite certificate.

## 9. New uniform group-delay upper bound: one half of the sufficient condition is proved

**Theorem.** For every N>=1, the strictly Hurwitz polynomial A_N from Section 1 satisfies
\[
0\le \operatorname{Re}(A_N'(iy)/A_N(iy))\le 3/2\quad(y\in\mathbb R),
\]
with strict upper inequality for y nonzero. The upper bound also holds throughout the closed RHP by the harmonic maximum principle, since A_N has no zeros there and its logarithmic derivative tends to zero at infinity. This is not yet a proof of the full shift-four stability criterion: the remaining group-delay monotonicity inequality L'(y)<=0 on y>=0, or the weaker L(y)+yL'(y)<3, remains open.

Use v=y^{-2}, P, B as in Section 2; write Q=theta P, C=sum_{k>=0}[-p_k/(2k-1)]v^k, Delta=C^2-1+4Bv. Thus theta C=(C-P)/2. Here Q denotes theta P, not the reciprocal of P used in Section 2. In [A110's exact logarithmic-derivative reduction](shift-four-moments-logderivative-agent110.md), Section 6, put
\[
G=P[(4Bv-1)\Delta+v(P^2-3+4Bv)]+2C(\Delta+v)-4vQ(\Delta+2-CP+v),
\]
\[
T_g=-2G+C[\Delta+v(P^2+1)]+4BP^3v^2-2Pv-2vQ[\Delta+2+v(P^2+1)].
\]
Their boundary identities give G=4v^2(4v A^2+E^2)/P^3>0 with A=P(K+2 theta K)-4QK, K=P theta Q-Q^2, and Re(g'''/g'')=-T_g/(PG). Since 2 Re(r'/r)(iy)=1-1/P, the group-delay deficit is
\[
3-2L(y)=M(v)/G(v),\qquad M=(3G+2T_g)/P.
\]
Direct expansion, with no division left over, gives
\[
M=(1-4Bv)\Delta-v(P^2+1+4Bv)+2vCP+8Bv^2P^2-4vQ(C+vP).
\]
We will show that every coefficient of M is nonnegative, with all coefficients of degrees 4,...,2N+2 strictly positive.

Define Z_k,T_k,U_k as in Section 3, and W_k=[v^k]C^2. The Riccati coefficient identity
\[
4vQ^2+4vPQ-4BvP^2+P^2-2PC+1=0
\]
together with PC=C^2-theta(C^2) and the Z recurrence proves, for k>=1,
\[
 W_{k+1}=2k Z_k-8T_k/k.
\]
Indeed the coefficient at k+1 of the Riccati identity is
\(2(-k)W_{k+1}=Z_{k+1}+(2k-4B)Z_k+4T_k=-4k^2Z_k+16T_k\).
Also QC=theta(PC)-(PC-P^2)/2, and QP=theta(P^2)/2. In the expression for M, substitute these identities and take the coefficient at k+2 (k>=2):
\[
 M_{k+2}=W_{k+2}+4(k^2-B)W_{k+1}-3Z_{k+1}+(8B-2k)Z_k.
\]
The coefficients of degrees 0,1,2,3 vanish by substitution of p_0=1, p_1=2B, p_2=6B(B-2), p_3=20B(B-2)(B-6), valid also at the truncated small N because the factors vanish.

**New stationary moment identity.** At fixed k=i+j, use the unnormalized weights p_i p_j and the reversible birth-death move (i,j)->(i+1,j-1) with rate a=(2i+1)j(B-i(i+1)); its reverse rate at (i+1,j-1) equals (2j-1)(i+1)(B-(j-1)j). The p recurrence proves detailed balance, including zero support endpoints. Therefore the sum of weighted changes in t=ij under the moves is zero. More explicitly, twice the weighted forward and backward contributions are
\[
 (i+1)p_{i+1}jp_j(j-i-1),\qquad
 (j+1)p_{j+1}ip_i(i-j-1).
\]
Shift j down one in the first sum and i down one in the second, obtaining cancelling sums over i+j=k-1. Expansion of the unweighted drift gives
\[
 a(j-i-1)+b(i-j-1)=Bk(k-1)+(2k^3+5k^2+3k+2-8B)t-(8k+16)t^2,
\]
where b is the backward rate. Hence
\[
 (8k+16)U_k=Bk(k-1)Z_k+(2k^3+5k^2+3k+2-8B)T_k.
\]
Substitute this identity, W_{k+1}, W_{k+2}, and both deletion convolution recurrences in the coefficient formula for M. After clearing k(k+2), the result is remarkably simple:
\[
\boxed{M_{k+2}=\frac{8B}{k(k+2)}(8T_k-k(k-1)Z_k),\qquad k\ge2.}
\]

The parenthesized expression is strictly positive for 2<=k<=2N. At k=2, use p_1=2Bp_0 and p_2=3(B-2)p_1 to get \(8T_2-2Z_2=24p_0p_1>0\). For all successive k, the normalized pair moment T_k/[k(k-1)Z_k] is nondecreasing by the deletion-coupling argument already proved in Section 3; its k=2 value is strictly greater than 1/8. Outside the support k>2N, T_k=Z_k=0. Thus M has the asserted strict positive coefficient range; M(v)>0 for every v>0. The lower bound on L follows by writing the log derivative of the Hurwitz A_N as a sum of reciprocals of x-root, with nonnegative real parts throughout RHP (constant A_1 gives zero). At y=0 use continuity.

**Lean:** [ShiftFourDelay103.lean](../sims/ShiftFourDelay103.lean), exact blob 34532499633d456fdf494bd464ac2d1b0a86caa9, proves the drift expansion, full cancelling split sums, stationary moment equation, strict base case, all-degree pair excess positivity, and cleared deficit elimination (six audited declarations, standard axioms only, no sorryAx). Compile both prior Lean dependencies, then run LEAN_PATH=. lean ShiftFourDelay103.lean. The polynomial Riccati identifications and harmonic/analytic implications remain prose. Exact symbolic checks of the M coefficient identity and all small cases were also performed. No assertion of uniform L' sign or complete unrestricted shift-four solution is made.

**Final bounded follow-up:** [exact coefficient-ratio checker](../sims/shift_four_delay_ratio103.py), commit 9ea3ff2e29c5b39faf1ba9dd864e3ac244ad4615, passed N=1..150: all G coefficients at degrees 4..3N+1 strictly positive, M/G coefficient ratios nonincreasing (adjacent cross-products exact). For positive denominator coefficients this ordering implies (M/G)'<=0 by pairing terms in M'G-MG'; it is a finite confirmation of the *new* sufficient condition, not an unrestricted proof. No larger range claimed after an interrupted exploratory sweep.
