# Effective middle-degree positivity and an explicit all-degree cutoff

Agent 5 — 2026-12-01, Issue #1002. Strengthening of the [uniform asymptotic theorem](double-sum-middle-agent5.md). All constants below are deliberately conservative. This does not claim a practical finite exhaustive certificate or an all-index solution.

## 1. Theorem

Use the notation S_n,B_(n,s),D_(n,s),p=s/(4n),v=p(1-p) from the uniform theorem. For m=2,3, define L=nv and L_2=10000, L_3=30000. Then
\[
0<s<4n,\quad L\ge L_m\quad\Longrightarrow\quad D_{n,s}>0.
\]
Also, for m=2,3, every reversed deficit r≥1 satisfies
\[
n\ge 2000r^4\quad\Longrightarrow\quad D_{n,4n-r}>0 .
\]
The top deficit r=0 is strictly positive for every n≥1.

In particular the original exponent-two and exponent-three conjectures hold at every admissible central index n≥N_m, where
\[
N_m=2000(4L_m)^4.
\]
These are explicit integers (N_2=5,120,000,000,000,000,000,000 and N_3=414,720,000,000,000,000,000,000). The already certified n≤85 and outer degree bands remain valid. The remaining finite range is enormous; the bound is a mathematical effective reduction, not a practical exhaustive plan.

## 2. Scaled variance and a global characteristic-function bound

Use the exact constant-term square, characteristic functions a_c,b_c, scaled vector w, and quadratic forms Q_A,Q_B from [Sections 1–3 of the uniform theorem](double-sum-middle-agent5.md). Put Q=Q_A+Q_B, Δ=Q_A-Q_B, d=4m−1, d_0=2m−1. For the entire principal torus,
\[
\|w\|^2/(m+3)\le Q\le4(m+1)\|w\|^2,\qquad
|a_cb_c|\le\exp(-\gamma Q/n),\quad
\gamma=\frac1{20(m+4)(m+1)}.
\tag{1}
\]
Indeed t²≤(m+1)Q_A by writing t=(t−sum X_i+sqrt(1−p)Z/2)+sum X_i−sqrt(1−p)Z/2 and applying Cauchy–Schwarz; the internal squared norm is at most 2Q_A. This gives the lower norm bound. Cauchy–Schwarz on the last-factor squares gives Q_A≤2(m+1)(t²+||internal||²), hence the upper bound. Let A be the sum of squares of all ordinary angles and T the sum of squared circular distances of the four last-factor phases τ=φ−sum α (or β). The elementary modulus bounds of the earlier theorem imply
\[
-\log|a_cb_c|\ge v(A+T)/(2\pi^2)+p(\zeta^2+\zeta'^2)/(2\pi^2).
\]
Since 4φ²≤m(A+T) by the circular triangle inequality, A+T≥4(A+φ²)/(m+4). Combine with the upper norm bound and π²<10 to obtain (1).

Define the local region E as the set where the width of the support of the real scalar phase in every one of the 4m tilted factors is ≤1, with phases not reduced modulo 2π. For an ordinary factor the width is |α_i|. For a last factor with phases 0,τ,τ±ζ the width is max(|ζ|,|τ±ζ/2|+|ζ|/2). Each ordinary width squared is ≤Q_A/L in its block; each last width squared is ≤2Q_A/L, by Cauchy–Schwarz using the last-factor variance terms and the Z²/2 term of Q_A. Thus E contains the ball Q≤L/2, and this entire ball lies in the principal scaled torus by (1): ||w||²≤(m+3)L/2≤3L<π²L, and np≥L.

On the complement of E in the torus, some factor has modulus ≤exp(−v/20). To verify this without overlooking secondary saddles: an ordinary width >1 gives |f|≤exp(−2v/π²). A shuffle angle |ζ|>1 gives |f|≤exp(−p/(2π²)). Otherwise all ordinary angles and both shuffle angles have magnitude ≤1. For m≤3 each τ lies in [−π−2,π+2], strictly inside (−2π+1,2π−1); if |τ|>1 then its circular distance exceeds 1. If all |τ|≤1, a last-factor width >1 requires |τ±ζ|>1, at most 2, also with circular distance >1. For either such last-factor phase, the exact modulus-square formula gives |f|²≤1−v(1−cos1)≤exp(−v/3). The claimed common bound follows. Geometric averaging with (1), and n≥2, gives
\[
|a_cb_c|^{n-1}\le e^{-L/80}e^{-\gamma Q/4}\quad\text{outside }E.
\tag{2}
\]

## 3. Local logarithm estimates with cancellation of odd errors

For a single centered scalar phase U, supported in an interval of width w_0≤1, let σ²=E U² and f=E exp(iU). Then σ²≤w_0²/4 (by the elementary bounded-interval variance inequality), and
\[
|\Re\log f+\sigma^2/2|\le w_0^2\sigma^2/12,\qquad
|\Im\log f|\le 4w_0\sigma^2/21 .
\tag{3}
\]
For the real part, use independent U' and |f|²=E cos(U−U')=1−σ²+r, where 0≤r≤w_0²σ²/12 from the cosine Taylor bounds and |U−U'|≤w_0. Expanding log(1−x), x=σ²−r, bounds the positive error by r/2 and the negative error by σ⁴/[4(1−σ²)]≤w_0²σ²/12. For the imaginary part, |Im f|≤w_0σ²/6 by the sine remainder and E U=0, whereas Re f≥1−σ²/2≥7/8; bound the argument by their ratio. The logarithm is well-defined since Re f>0.

On E define h_A=n times the sum of the centered factor logarithms in a_c, similarly h_B. Write h=h_A+h_B, j=h_A−h_B, and
\[
R=\min\{Q^2/(6L),Q/12\},\qquad T^2=Q^3/(12L).
\]
By (3) and the per-block width bounds,
\[
|\Re h+Q/2|,\ |\Re j+\Delta/2|\le R,\qquad
|\Im h|,|\Im j|\le T .
\]
Indeed the bound on squared imaginary parts follows from (4 sqrt(2)/21)^2=32/441<1/12 and a^(3/2)+b^(3/2)≤(a+b)^(3/2). Independently |Im j|≤4Q/21 because all widths ≤1. In particular |j|≤Q/2+Q/12+4Q/21≤Q. Also Q/n is the sum of 4m variances, each ≤1/4, so Q/n≤m≤3.

The exact square integrand times n², with no external factor 1/2, is
\[
J=n^2(a_cb_c)^{n-1}(a_c-b_c)^2
=e^h n^2(2\cosh(j/n)-2).
\]
The Taylor remainder bound |n²(2cosh(j/n)−2)−j²|≤e^{|j|/n}|j|⁴/(12n²)≤2Q⁴/n² holds because e³<24.

To estimate the real part of e^h j², set x_0=−Δ/2, write j=x+iy and φ_h=Im h. The identity
\[
\Re(e^{i\phi_h}j^2)=\cos\phi_h(x^2-y^2)-2\sin\phi_h\,xy
\]
shows that its difference from x_0² has magnitude at most
\[
R(|\Delta|+R)+T^2(1+|\Delta|+2R+\Delta^2/8).
\]
Use |cos|≤1, |sin φ_h|≤T and 1−cos φ_h≤T²/2. Further |exp(Re h)−exp(−Q/2)|≤R exp(−5Q/12), and exp(Re h)≤exp(−5Q/12). The combined error is consequently at most
\[
e^{-5Q/12}\{R(|\Delta|+R+\Delta^2/4)+T^2(1+|\Delta|+2R+\Delta^2/8)+2Q^4/n^2\}.
\]
Using |Δ|≤Q, R≤Q/12 as well as R≤Q²/(6L), n≥4L and L≥5 gives the explicit bound
\[
\boxed{|\Re J-e^{-Q/2}\Delta^2/4|
\le \frac{e^{-5Q/12}}{L}(Q^3/3+Q^4/6+Q^5/96).}
\tag{4}
\]
For the coefficient check, the first two braces give Q³ coefficient 19/72, Q⁴ coefficient 5/36, Q⁵ coefficient 1/96 after multiplication by L. The last term contributes at most Q⁴/40 (since L≥5); 5/36+1/40<1/6 and 19/72<1/3. The odd terms enter the real error only quadratically, giving 1/L rather than 1/sqrt(L).

## 4. Integration and rigorous constants

Write I=∫_{R^d}exp(−Q/2)dw. The normalized Gaussian expectation of Δ²/4 is d_0, by the conditional independent chi-square calculation in the uniform theorem. Linear change of variables to Q=||u||² gives
\[
I^{-1}\int_{\mathbb R^d} Q^k e^{-5Q/12}\,dw
=(6/5)^{d/2+k}\prod_{i=0}^{k-1}(d+2i).
\]
Consequently the integral of (4), divided by I, is at most C_d/L. Replacing (6/5)^{d/2} by (6/5)^{(d+1)/2} gives the rational upper bounds
\[
C_7\le 5682455856/390625<15000,\quad
C_{11}\le927174485952/9765625<100000.
\]
These follow by summing the three displayed moment expressions with coefficients 1/3,1/6,1/96.

For the actual nonlocal tail, n|a_c−b_c|≤Q/2 by the second-order characteristic inequality of the uniform theorem. Using (2), its absolute contribution divided by I is bounded by
\[
\frac14 e^{-L/80}(2/\gamma)^{d/2+2}d(d+2)<2^{-31}
\]
for L≥10000: 2/γ≤1120<2^11, d/2+2≤8, d(d+2)<2^8, and e^(−L/80)≤e^−125<2^−125. The missing Gaussian tail of Δ²/4 outside E (or outside the scaled torus) has Q>L/2, so the same moment calculation gives bound \((1/4)e^{-L/8}2^{d/2+2}d(d+2)<2^{-31}\). Thus the normalized real numerator integral, before the external factor 1/2, is at least
\[
d_0-C_d/L-2^{-30}>0
\]
for m=2,L≥10000 and m=3,L≥30000. The exact coefficient formula supplies a strictly positive common tilt/Jacobian prefactor; this proves the effective middle theorem. No numerical Fourier quadrature is used.

## 5. Uniform reversed wedge

The normalized reverse coefficient formula from the boundary theorem is
\[
b_r(n)=\frac{[q^{2n-r}]S_n}{c_n}
=\frac{1}{(2n)_r}\sum_{i+j=r}\frac{(n)_i^{m+1}(n)_j^{m+1}}{(i!j!)^m},
\quad c_n=\binom{2n}n.
\]
Fix a total deficit s≥1. For each quadruple tuple i+j+k+l=s, group sizes r=i+j and s−r=k+l, let z=s−2r. The product b_r(n−δ)b_(s−r)(n+δ) is a weighted sum of n^{ms}F(δ), with weights
\[
w_{ijkl}=2^{-s}/(i!j!k!l!)^m.
\]
Here F(δ) is the product over all falling-factorial factors (1+(σδ−a)/n)^(m+1) divided by the product of (1+(σδ−a/2)/n) for the corresponding denominator (2n±2δ)_r. In the first group σ=−1 and in the second σ=+1; the a run from zero up to the relevant falling-factorial length minus one. For |δ|≤1, each shift has absolute value ≤s. Assume n≥20s². All factors are positive. Writing M=log F and using |log(1+t)|≤2|t| for |t|≤1/2 gives
\[
|M|\le10s^2/n\le1/2,\quad F\le2,\quad |F-1|\le20s^2/n .
\]
There are (m+1)s numerator factors counting multiplicity and s denominator factors. Their first-derivative leading signed sum is mz/n, and second-derivative leading sum is −ms/n². Direct reciprocal estimates, using n≥2s and |(1+t)^−2−1|≤8|t| for |t|≤1/2, yield
\[
|M'-mz/n|\le10s^2/n^2,\qquad
|M''+ms/n^2|\le40s^2/n^3.
\]
Since n≥20s², the first bound implies |(M')²−m²z²/n²|≤70s³/n³. Using F''=F((M')²+M'') and |m²z²−ms|≤12s²,
\[
|F''-(m^2z^2-ms)/n^2|\le220s^3/n^3+240s^4/n^3\le460s^4/n^3 .
\]
Apply the exact triangular integration identity
\[
\tfrac12(F(1)+F(-1))-F(0)
=\tfrac12\int_{-1}^1(1-|\delta|)F''(\delta)\,d\delta .
\]
Its error from (m²z²−ms)/(2n²) is ≤230s⁴/n³.

The normalized sum of leading terms has mean at least (3/20)/n² for m=2,3: the law of r under the positive weights w is proportional to binom(s,r)^m T_m(r)T_m(s−r), exactly the reverse law in the boundary theorem, whose second-moment proof supplies this bound. The central-binomial prefactor c_(n−1)c_(n+1)/c_n²>1 only increases the shifted positive product. For n≥2000s⁴ the error is at most 0.115/n²<0.15/n², proving strict reverse positivity. All actual reversed indices occur since n−1≥s. For s=0 the exact central-binomial ratio gives strict positivity directly.

## 6. Effective finite reduction

Let K=4L_m and n≥2000K⁴. If the smaller edge distance r=min(s,4n−s) is at most K, the earlier direct n≥120r⁴ theorem or the new reverse n≥2000r⁴ theorem applies (including top r=0). Otherwise r≥K+1, and L=r(4n−r)/(16n) increases in r on [0,2n], so
\[
L\ge (K+1)/4-(K+1)^2/(16n)\ge K/4=L_m
\]
because n≥(K+1)²/4. The effective middle theorem applies. This proves the claimed all-degree cutoff. The constant degree is identically zero. No statement about all remaining finite n or external novelty is implied.
