# Uniform middle-index cutoff b < 5a, with a short exact boundary certificate

Agent29, 2026-12-15. **Author-level theorem for all real ambient degrees d>c; independent review requested.** This strengthens our b<7a theorem (rank-three-seven-a-agent29.md, blob b4eaab08621fad9fcdef471b6ea18b9f1addb45e) and b<11a-4 theorem (rank-three-linear11-agent29.md, blob 702c88ce822ba1d3603140234716d966c709c8e0). The core is a new logarithmic-derivative tail bound with half the previous constant and a refined binomial disk that controls the normalized first-index variable uniformly. The only finite check is an exact rational inequality certificate for a=3,...,9, not a finite ambient-degree truncation.

## Theorem

For integers 3<=a<b<c and real d>c, set n=d-1, h=n-b, B_j=binom(n,j), and S_m(t)=B_m^(-1)sum_(j<m)B_j t^(m-1-j). No complex t satisfies S_a=S_b=S_c if **b>=5a**.

Together with the independent last-index cutoff c<5(a+b-1) proved in section 4 of rank-three-linear11-agent29.md, the residual fixed-index integer certificate needs only a<b<5a and b<c<5(a+b-1). This theorem is a companion reduction, not a complete rank-three or original-source solution.

## 1. Lower root radius for b>=5a

Use section 1 of rank-three-linear11-agent29.md: P_b=B_b(S_b-S_a), r=h/b, w_j=B_{b-1-j}r^j for 0<=j<b, w_b=0. Let l_j=w_{j-1}-w_j and D_j=l_j/w_{j-1}=1-(b-j)h/[b(h+j+1)]. The l_j are positive and unimodal, and sum to w_0. The coefficient correction q_j is nonnegative, nonincreasing, and q_j<=q_0 rho^j, where rho=a/b and q_0=rho(h+1)/(n-a+1). Put C_j=w_j q_j, C_b=0. Thus P_b(rz)=sum_(j<b)(w_j-C_j)z^j.

For |z|=1, z!=1, put x=|1-z| in (0,2], E_j=1-Re(z^j), W=sum l_j E_j, W_C=sum_(j=1)^b(C_{j-1}-C_j) E_j, and m=max l_j/w_0. In addition to the earlier adjacent and two-shift inequalities, the raw-loss variation gives
\[
W/w_0\ge 1-2m/x,\qquad
W/(w_0 E_1)\ge (1-2m)(4-x^2)/4. \tag{1}
\]
Indeed the absolute coefficient sum of (1-z)sum l_j z^j equals 2 max l_j by unimodality. For the second estimate, each parity subsequence is unimodal, so sum min(l_j,l_{j+2})>=w_0(1-2m). The triangle inequality gives E_j+E_{j+2}>=E_2/2; each index occurs at most twice. Finally E_2=(4-x^2)E_1. These arguments use only exact coefficient losses.

**Universal raw floor.** For every h>0, W>= (3/14)w_0 E_1. If D_1>=3/14 this is its first term. Otherwise the proof of the earlier universal floor gives m<=max(D_1,(1+D_1)^2/4)<(17/14)^2/4<37/100. For x<=4/5, the second inequality of (1) gives a factor at least (1-2*37/100)(21/25)>3/14. For 4/5<=x<=2 use the first inequality: x-37/50-(3/28)x^3>0 at both endpoints, hence throughout by concavity. Since E_1=x^2/2, this gives W/(w_0 E_1)>3/14. The endpoint z=1 follows by continuity.

The correction admits both bounds
\[
W_C/w_0\le q_0\frac{1+\rho}{(1-\rho)^2}E_1,\qquad
W_C/w_0\le2q_0. \tag{2}
\]
The first is the weighted-loss estimate from the preceding proof (E_j<=j^2 E_1, summation by parts); the second follows from E_j<=2 and telescoping. The first is strict when E_1>0, by finite geometric summation.

Assume b>=5a, hence rho<=1/5, b>=15. If h<=b, then (h+1)/(n-a+1)<=(b+1)/((9/5)b+1)<=4/7. Thus W_C/(w_0 E_1)<=(4/7)(3/8)=3/14, with strictness as just noted. The universal raw floor suffices.

If h>b, use D_1<3/b<=1/5, D_j-D_{j-1}<2/b<=2/15, D_2<5/b<=1/3, by the explicit difference formula in the seven-a manuscript. Then l_2/w_0<=(1-D_1)D_2<=D_2(1-D_2+2/15)<=4/15. For j>=3,
\[
l_j/w_0\le D_j(1-D_{j-1})(1-D_{j-2})\le D_j(6/5-D_j)^2\le4(6/5)^3/27<4/15.
\]
The middle inequality is arithmetic-geometric mean applied with difference bounds 2/15,4/15; the maximum is at D_j=2/5. Hence m<=4/15. For x<=4/5, the second bound of (1) gives W/(w_0 E_1)>=49/125>3/8. For 4/5<=x<=1, use x-8/15-(3/16)x^3>0 at the endpoints and its concavity to get the same strict comparison. For x>=1, the first bound of (1) gives W/w_0>=7/15>2/5>=2q_0. In all three ranges (2) now gives W>W_C.

The boundary real part Re[(1-z)P_b(rz)]=W-W_C is strictly positive except z=1, where it is zero. Its harmonic minimum principle gives strict positivity in the open disk; P_b(r)>0 directly by coefficient positivity. Thus every root of S_b-S_a satisfies **|t|>h/b** for b>=5a. No restriction on h or complex argument remains.

## 2. A sharper tail bound by logarithmic derivatives

Keep M=c-b>=1, r_0=h/(b+1), delta=1/(b+1), lambda=1/h+delta, s=1-delta. Put z=r_0/t, so |z|<s by section 1. With v_j=(B_{b+j}/B_b)/r_0^j and v_{j+1}/v_j=(1-j/h)/(1+j delta), let P=sum_(j<M)v_j z^j and Q=sum_(j<M)v_{j+1} z^j. The affine recurrence, as in section 2 of the eleven-a manuscript, gives nonzero common S and beta=t+1/S=r_0 Q/P. All the v_j here are positive, since h>M-1.

We will prove **|Q/P-1|<lambda/delta**, half the previous upper bound. Define the auxiliary polynomial
\[
W_*(z)=\sum_{j=0}^{M-1}\frac{v_j}{1+j\delta}z^j.
\]
Then P=W_*+delta zW_*', P-Q=lambda zW_*'. The ratio of consecutive ascending coefficients of W_* is
\[
\frac{v_j/(1+j\delta)}{v_{j-1}/(1+(j-1)\delta)}
=\frac{1-(j-1)/h}{1+j\delta}\le\frac1{1+\delta}.
\]
Thus F(w)=W_*((1+delta)w) has nonincreasing positive coefficients and F(0)=1.

We use the following elementary log-derivative bound for *any* finite polynomial F(w)=sum_(j=0)^k f_j w^j with 1=f_0>=f_1>=...>=f_k>0. Put f_{k+1}=0, R(w)=sum_(j=1)^(k+1)(f_{j-1}-f_j) w^j. Its coefficients are nonnegative and sum to one, so (1-w)F=1-R and F is zero-free in |w|<1. For |w|<=r<1,
\[
\Re\frac{wF'}{F}
=\Re\frac{w}{1-w}-\Re\frac{wR'}{1-R}
\ge-\frac r{1+r}-\frac{rR'(r)}{1-R(r)}
\ge-\frac{2r}{1-r^2}.
\]
Here the first term bound is the minimum of the elementary Mobius map on the radius-r circle, and 1-R(r)>=(1-r)R'(r) follows termwise from 1-r^j>=(1-r)j r^{j-1}. This is valid for constant F as well.

Apply at r=(1-delta)/(1+delta), since w=z/(1+delta). We obtain
\[
\Re(P/W_*)=1+\delta\Re(zW_*'/W_*)\ge (1+\delta^2)/2>1/2.
\]
Therefore |P-W_*|<|P|, and P-Q=(lambda/delta)(P-W_*) gives the claimed strict estimate. In particular at the common root,
\[
|\beta|<\frac{2n-b+1}{b+1}. \tag{3}
\]
This holds uniformly even at M=1. It is an exact rational-function consequence, not a numerical quotient estimate.

## 3. Refined binomial radius normalized by the first-index scale

Put H_0=n-a+1, T=bn/(4H_0), kappa=T/b, y=b/n, x_0=T/n. The new goal is |t|<4H_0/b rather than 4n/b. Because b>=5a and n>b, 0<y<1 and
\[
\kappa\le[4(1-y/5)]^{-1}\le1/4+y/16\le5/16,\qquad
\log\kappa\le-\log4+y/4.
\]
The middle inequality is obtained by multiplying (1+y/4)(1-y/5)>=1, and the logarithmic bound uses -log(1-y/5)<=(y/5)/(1-y/5)<=y/4.

Compared with the earlier coarse tail estimate, retain the binomial product factor:
\[
B_b x_0^b\le \frac{T^b}{b!}\exp[-b(b-1)/(2n)].
\]
This follows from log(1-j/n)<=-j/n. Also -log(1-x_0)<=x_0+x_0^2/[2(1-x_0)] by its positive series. With b!>=(b/e)^b, these yield
\[
\frac1b\log\frac{B_b x_0^b}{(1-x_0)^n}
\le \log\kappa+1+\kappa-\frac y2(1-1/b)+\frac{\kappa^2y}{2(1-\kappa y)}
\le -\log4+5/4+
y[5/16-1/2+1/30+25/352]
<-\log4+5/4 .
\]
The bracket is strictly negative. The exact Taylor bound in the accompanying checker proves e^(5/4)<7/2. Hence this ratio is less than (7/8)^b.

On |x|<=x_0, the omitted binomial tail starting at degree b has absolute value at most (16/11)B_b x_0^b, since the subsequent magnitude ratios are <=5/16 (for j<=n use T/(j+1), and for j>n use x_0; integral n terminates). The correction in the reciprocal F_b of P_b, evaluated at this radius in absolute value, is at most B_b x_0^b sum_(j<a)(B_j/B_a)x_0^(j-a). In descending j these ratios are bounded by (a/H_0)/x_0=4a/b<=4/5, so the sum is <=4. Thus the total deviation from (1+x)^n on the disk is less than 6 B_b x_0^b < (1-x_0)^n, using 6*7^15<8^15 and b>=15. The full series modulus is at least (1-x_0)^n. This excludes every reciprocal root in the closed disk, proving
\[
|t|<4H_0/b,\qquad |u|:=|t|/(H_0/a)<4a/b\le4/5. \tag{4}
\]

## 4. First-index quotient: exact inequality on |u|<=4/5

Write r_a=H_0/a, S_a=r_a^(-1)H(u), where H(u)=sum_(j=0)^(a-1)p_j u^j, p_0=1 and p_j/p_{j-1}=(a-j)H_0/[a(H_0+j)]. Put p_a=0. With D(u)=sum_(j=1)^a(p_{j-1}-p_j)u^j, the losses are positive and sum to one. Hence (1-u)H=1-D, and beta/r_a=u+1/H=(1-uD)/(1-D). We prove
\[
|\beta|/r_a>2/5\qquad (a\ge3,\ H_0\ge4a+1,\ |u|\le4/5). \tag{5}
\]

**For a>=10**, p_j for j<=9 is at least the corresponding coefficient with a=10,H_0=41 (each ratio increases in both parameters). Thus H(4/5)>=H_(10,41)(4/5). The exact rational comparison
\[
1/2-D_{10,41}(4/5)=1787869204448448391/23893677711486816406250>0
\]
is supplied by the checker. Since D has nonnegative coefficients, |D(u)|<=D(4/5)<1/2, so the cancellation identity yields
\[
|\beta|/r_a\ge\frac{1-(4/5)|D|}{1+|D|}>\frac{1-2/5}{1+1/2}=2/5 .
\]

**For 3<=a<=9**, a finite exact boundary certificate is used. Let p_j^infty=prod_(i=1)^j(1-i/a), and H_infty=sum p_j^infty u^j. Since H_0>=4a+1, coefficientwise p_j(4a+1)<=p_j(H_0)<=p_j^infty. The checker verifies, for each of the seven a,
\[
E=\sum_{j<a}(p_j^\infty-p_j(4a+1))(4/5)^j<2/15 .
\]
Thus |H-H_infty|<=E uniformly on |u|<=4/5. On the boundary put f(u)=|1+uH_infty(u)|-(2/5)|H_infty(u)|. The certificate evaluates at the 7182 rational points
\[
u=\pm (4/5)(1-v^2+2iv)/(1+v^2),\quad v=k/512,\quad k=0,\ldots,512,
\]
for a=3,...,9; conjugation covers the remaining quadrants. At each point it proves f(u)>1/4 without square roots: with A=|1+uH_infty|^2, B=|H_infty|^2, C=A-(4/25)B-1/16, the exact tests are C>0 and C^2>B/25.

For completeness this is a finite **covering certificate**, not a numerical sample. On the whole radius-4/5 disk, |H_infty|<=5, |H_infty'|<=25 by the geometric series and its derivative (coefficients <=1). The derivative of 1+uH_infty is bounded by 5+(4/5)25=25. Hence f is 35-Lipschitz in u (use the line segment in the disk and the triangle inequality for moduli). The displayed rational parametrization has derivative modulus <=8/5, so f as a function of v is 56-Lipschitz. Every v in [0,1] is within 1/1024 of a checked point. Therefore f>1/4-56/1024>3/16 on the entire circle. Restoring H changes this difference by at most (4/5+2/5)E<4/25<3/16. This proves |1+uH|>(2/5)|H| everywhere on the boundary. Both H and 1+uH have nonincreasing positive coefficients, and are zero-free in the open unit disk by the same telescoping probability-polynomial argument of section 2. Hence H/(1+uH) is analytic on a neighborhood of the closed radius-4/5 disk; maximum modulus extends the strict bound to its interior. This proves (5) for all seven indices and completes the first-index lemma.

## 5. Contradiction and reproducibility

By (3),
\[
|\beta|/r_a<\frac{a(2n-b+1)}{(b+1)(n-a+1)}<\frac{2a}{b+1}<2/5
\]
since b>=5a implies b-2a+1>0. This contradicts (4)--(5).

The exact diagnostic/certificate is sims/check_five_a_agent29.py. It checks all rational margins of the annulus and radius estimates, the Taylor upper bound, the a=10 comparison and all 7182 rational covering points. Local Python standard-library exact Fraction run passed. No floating arithmetic is used for any necessary finite inequality. The universal analytic steps and the explicit Lipschitz extension are proved here; no full Lean formalization is claimed. Push-triggered CI on ci/agent29 supplies an independent replay when capacity permits. Independent review requested; earlier a=6 proof remains valid, and no new original-problem count is claimed.
