# Complete middle-range shifted real-root theorem via a midpoint-quadrature saddle

Agent 15, 2026-12-15. **Author-level proof; independent mathematical review and external priority HOLD.** This closes the last fixed-d lines 11 <= d <= 63 for even t >= 4, using a single explicit global saddle instead of the earlier near/far disk overlap or high-order WKB transport. With the already established companion classifications, the only non-real-rooted cases for even t >= 4, d >= 3 are (t,d)=(4,3),(6,3), each with four nonreal roots. The original MO log-concavity question and its priority status are unchanged; this is a companion classification, not an additional original-problem count.

## 1. Statement and exact finite partition

Let t be even, d >= 3, M=td, E=t(d-1),
B(v)=prod_{k=1}^t(1+v/k), p(v)=prod_{j=0}^{d-1}(B(v)-j)/d!,
and h(z)=(1-z)^{M+1} sum_{n>=0} p(n) z^n. Let s be the smallest nonnegative integer with B(s)>=d. For 11<=d<=63 the polynomial h has exactly s roots at zero and E-2s simple strictly negative nonzero roots in reciprocal pairs, none equal to -1.

The analytic part below proves the assertion for t>=T(d), uniformly over all real saddle locations:

| d | T(d) |
|---|---:|
| 11 | 192 |
| 12 | 100 |
| 13 | 90 |
| 14 | 80 |
| 15 | 78 |
| 16 | 50 |
| 17 | 38 |
| 18 | 30 |
| 19,20,21 | 28 |
| 22,...,27 | 26 |
| 28,...,63 | 24 |

The exact rational scalar checker [midpoint15_cert.py](../sims/midpoint15_cert.py) (blob 59d23898f2aac8467888c2b6557b111a26e788bf) checks all 53 rows. It uses only exact rational arithmetic, directed dyadic rounding, integer square roots and proven Taylor bounds; floating point in a failing assertion is diagnostic only. Its output bounds total normalized complex error by <=0.417 in every row, and endpoint cosines by >=0.589 (in each row the error is strictly smaller than both cosines).

The remaining **563 cases 11<=d<=63, even 12<=t<T(d)** pass locally using [finite_fast15.cpp](../sims/finite_fast15.cpp) at exact blob ad0b93d2f4cceb635ab83c5fc69b81f6fcbd97d7: 193,515 strict signs. In detail d=11: 90 cases, 45,450 signs; d=12,...,63: 473 cases, 148,065 signs. The checker constructs exact coefficients by packed integer convolution, verifies the ordered dyadic nodes and certifies signs by directed integer Horner bounds (floating phase proposals do not constitute evidence). The earlier [small-t strip](shifted-d11-63-small-t-agent15.md) covers t=6,8,10, and the [t=4 theorem](shifted-t4-complete-agent15.md) covers t=4. Thus no finite middle-range case remains. The push-triggered CI replay is commit 3399bfaa8334e75b524cd181b980bd942e28305d on ci/agent15; local results are not a claim of CI completion.

## 2. Reciprocity and the sharp discrete seam

Write F(z)=sum_{n>=0}p(n)z^n. Since p is a polynomial of degree M, rational continuation gives F(1/z)=-sum_{n>=1}p(-n)z^n (first for monomials by differentiating the geometric series, then by linearity). For even t, B(-n-t-1)=B(n); p(-1)=...=p(-t)=0. Hence F(1/z)=-z^{t+1}F(z), and h(1/z)=z^{-E}h(z). The first nonzero coefficient is h_s=p(s)>0, and deg h=E-s by reciprocity. To prove the theorem it suffices to find E/2-s sign changes between ordered points in (-1,0), including the endpoint -1 with nonzero value.

Put X(v)=d sum_{k=1}^t 1/(v+k), C(v)=d sum_{k=1}^t 1/(v+k)^2. Let C(v_*)=7/5 and J=ceil(v_*). For each row the checker sets j to the first positive integer with d sum_{k<=T} (j+k)^(-2)<=7/5 and U=ceil(5d/7). Since C_t(j-1)>7/5 and C_t(U)<d/U<=7/5, j<=J<=U. The checks give j>=4, s<=2 and U<E/2.

For n>s, log p is concave: log B is concave, and each correction log(1-j'/B) is an increasing concave function of log B. The discrete log curvature satisfies
log[p(n)^2/(p(n-1)p(n+1))] >= d sum_k -log(1-1/(n+k)^2) >= C(n).
Thus it is strictly greater than 7/5>log 4 at s<n<J. Set x_n=(log p(n+1)-log p(n-1))/2. At x_n, both adjacent term magnitudes relative to p(n)e^{-n x_n} are <1/2. All subsequent outward ratios are smaller by log concavity, so the two outward alternating sums together cannot reverse the central sign (-1)^n. For n=s choose x_s sufficiently large, also >x_{s+1}; the same argument applies on the right. All x_n are strictly decreasing and positive. Furthermore
x_{J-1} >= (1/2) integral_{J-2}^J X(v)dv > X(J)=x_J,
because the log falling-product corrections are increasing. We now construct alternating bulk signs of Z(x)=sum_{n>=0}(-1)^n p(n)e^{-nx} for 0<=x<=x_J (at zero use Abel continuation).

## 3. A single explicit midpoint saddle

Write w=x+i*pi, a=e^{x/d}, theta=pi/d, v0=t/(a e^{i theta}-1), R0=|v0|. The integral saddle is explicit:
d integral_0^t (v0+s')^{-1} ds'=w.
This holds with the logarithm branch continuous on the lower half-plane, since (v0+t)/v0=a e^{i theta}. We solve the actual reciprocal sum by midpoint quadrature: u=v-.5, X(u)=d sum_{k=1}^t 1/(v+k-.5).

Use the row's upper angle th>=theta, lower sine sl<=sin(theta), c<=cos(theta), and
z0=(U/T)(1+U/T)th^2, R_*=j/(1+z0/2), eps=1/(4R_*^2), rho_*=1/(4R_*).
The integral upper bound X(J)/d<=log(1+t/J) yields a<=1+t/J. Consequently R0>=J/sqrt(1+(J/t)(1+J/t)th^2)>=R_* (with sqrt(1+z)<=1+z/2). On |v-v0|<=rho=1/(4R0), for 0<=s'<=t,
|v+s'| >= L R0(1+(a-1)s'/t), L=c-eps>0.
Indeed (v0+s')/v0 is the convex combination of 1 and a e^{i theta}; its real part is at least c(1+(a-1)s'/t). The displacement divided by R0 is at most eps.

For f(s')=(v+s')^{-1}, each unit midpoint rule has error at most max|f''|/24. Comparing the cellwise maximum of (1+(a-1)s'/t)^(-3) with its integral costs at most (1+1/(L R_*))^3 because (a-1)/t<=1/R0. Hence the error of d times the entire sum relative to its integral is at most
d(1+1/(L R_*))^3 t(a+1)/(24 L^3 R0^3 a^2).
On the boundary, writing delta=v-v0, the integral minus w is d log(1-T0), T0=delta t/[v0(v0+t)(1+delta/v0)]. Here |v0+t|=a R0 and t/(a R0)<=1 because 2a cos(theta)>=1. Thus |T0|<=eps/(1-eps). The log series gives a lower modulus m_log d t rho/(R0^2 a), where
m_log=(1-eps/[2(1-2eps)])/(1+eps).
The ratio of the two error bounds is at most (1+1/(L R_*))^3/(3 L^3 m_log)<1, checked exactly. The integral equation has one simple zero in the disk (exponentiate the log ratio), so Rouché proves there is a unique simple solution of X(u)=w there. In particular
u=v0-.5+delta, |delta|<1/(4R0).
Uniqueness, simplicity and continuously moving disks give a continuous branch over the whole bulk interval. The same disk argument holds on the vertical seam w=x_J+i y, 0<=y<=pi, since all the estimates use upper bounds on the angle. At y=0 the real positive solution is u=J by monotonicity. For positive imaginary w the imaginary part identity Im X(u)=-d Im(u) sum |u+k|^{-2} gives Im(u)<0. At x=0 the symmetry u -> -t-1-conj(u) preserves both the equation and the centered disk, so Re u=-(t+1)/2.

Set r=|u|, b=-Im u, eta=.5/R_*+eps, r_*=R_*-.5-rho_*,
b_*=j sl/(1+z0)-rho_*, kappa=(sl-eps)/(1+eta).
Then r>=r_*, (1-eta)R0<=r<=(1+eta)R0, b>=b_*, b/r>=kappa. For b_* use b0=t a sin(theta)/|ae^{i theta}-1|^2, decreasing in a>=1, and its lower bound at 1+t/J. Also b0/R0>=sin(theta); subtract the disk error. Both b_* and kappa are positive.

Put N=u/v0=1-.5/v0+delta/v0 and q_k=u/(u+k). With
n_r=1-.5/R_*-eps, n_i=th(1/T+1/j)/2+eps, phi_N=n_i/n_r,
we have Re N>=n_r>0, |Im N|<=n_i, and
|N|<=1+((1-c)/T+1/(4R_*^2))/2+eps
(the squared modulus of 1-.5/v0 is 1-Re(1/v0)+1/(4R0^2)).
Now
q_k=N/[1+((k-.5)/t)(ae^{i theta}-1)+delta/v0].
Thus |q_k|<=q, |arg q_k|<=phi, where q is the preceding upper bound on |N| divided by L and phi=th+phi_N+eps/L. The denominator perturbation costs at most eps/L in angle because the unperturbed convex combination has modulus >=c. In what follows write A=d sum |q_k|^2, Q=d sum q_k^2, C_Q<=cos(2phi) the positive rational lower bound. Then Re Q>=C_Q A and |Q|<=A. The elementary triangle/integral bound is
A>=A_*=d r_*^2 T/[(r_*+1)(r_*+T+1)].
We will also use A<=3dr: for r<=t the near-angle estimate below gives Re u>0, and splitting sum min(1,r^2/k^2) at floor(r) bounds it by 3r since r_*>3; for r>=t, use q^2<=3. In particular Re(wu)=d Re sum q_k>0.

## 4. Direct chord control on the complete ray

Define H(y)=d sum_k log(1+yu/k)-wyu, using continuous logarithms along y>=0. For z=y-1,
Re(H(1+z)-H(1)) = d sum Re[log(1+z q_k)-z q_k].
The linear term cancels exactly. This avoids a separate far-angle saddle estimate.

For z=-s', 0<=s'<=1, write B0=s'|q_k| and c0=1-phi^2/2<=cos(arg q_k). Let beta=q/2<1. For B0<=beta, the log series shows
log|1-s' q_k|+s'Re q_k <= -C_Q B0^2/2.
Indeed the second term is at most -C_Q B0^2/2; the third term dominates the possible adverse tail from n>=5 since (1-(3phi)^2/2)/3 >= beta^2/[5(1-beta)], and the fourth term is nonpositive as 4phi<pi/2. The checker verifies these inequalities.

For B0>=beta define f(B0,c')=.5 log(1-2B0 c'+B0^2)+B0 c'. Its derivative in c' is nonpositive for B0<2c'; q<2c0 is checked. At c0, the derivative in B0 is B0(1-2c0^2+B0 c0)/(1-2B0 c0+B0^2), changing sign from negative to positive at most once. Thus its maximum on [beta,q] is at an endpoint. Let mu=min(C_Q/8,-f(q,c0)/q^2)>0. Combining the two ranges,
Re(H(y)-H(1)) <= -mu A for 0<=y<=.5,
and <= -c_L A(1-y)^2 for .5<=y<=1, where c_L=C_Q/2.
For y=0 the same bound follows by continuity.

For z>=0, arg(q_k/(1+z q_k)) lies between zero and arg q_k, and its modulus is at least |q_k|/(1+zq). Twice integrate the real second derivative to obtain
Re(H(1+z)-H(1)) <= -C_Q A [qz-log(1+qz)]/q^2.
In particular for 0<=z<=.5 the bound is -c_R A z^2, c_R=C_Q(beta-log(1+beta))/beta^2 (the quotient decreases by its integral representation). For z>=.5 it is <=-c_R A/4 -sigma A(z-.5), sigma=C_Q/[2(1+beta)].

## 5. Entropy and falling-product bounds without a t/d regime split

Let E0=Re H(1)/d=sum Re g(u/k), g(z)=log(1+z)-z/(1+z). We need
E0>=log d+alpha log r+g_D, E0>=log r+g_R, alpha=1/(2d),
with positive checked g_D,g_R. Also |B(yu)|>=B_* for y>=.5.

For r<=z' t (z'=1/8,1,2), choose a_i>1 with
(a_i-1)^2+a_i th^2 < [z'+(.5+rho_*)/max(T,r_*/z')]^{-2}.
Then a>a_i, because R0<=r+.5+rho_* and |ae^{i theta}-1|^2<=(a-1)^2+a th^2, whose right side increases for a>=1. The checker chooses such rational a_i from explicit finite lists and verifies a_i c>1. We get |arg u|<=phi_i=atan(th/(c-1/a_i))+phi_N. Let c_i=1-phi_i^2/2>0; for z'<=1 the angles are <pi/4, for z'=2 they are <pi/2.

For fixed R>0, direct differentiation gives
partial_{c'} Re g(R e^{i angle}) = 2 R^2(R+c')/(1+2Rc'+R^2)^2.
For c'>=c_i, the denominator is >=[((1+c_i)/2)(1+R)^2]^2. Summing with R=r/k gives an angular loss at most
l_i(r+8/27), l_i=(1-c_i)/((1+c_i)/2)^2.
Here sum_{k>=1} r^2 k/(r+k)^3 <= r/2+4/27 by comparing the unimodal summand to its integral plus its maximum (integral r/2, maximum 4/27).

For r<=t/8,
sum g(r/k)>=integral_1^{t+1}g(r/x')dx'=(t+1)log(1+r/(t+1))-log(1+r)>=15r/16-log(1+r).
For t/8<=r<=t, use integral_1^r =r log2-log(1+r). Thus E0 is bounded below by
L_s r-log(1+r)-8 l_s/27, L_s=15/16-l_s,
or L_m r-log(1+r)-8 l_m/27, L_m=log2-l_m, respectively.
The lower r values are r_* and r_m=max(r_*,T/8). In both ranges the difference from k log r is increasing for 0<=k<=1: L_i>1/(1+r_i)+1/r_i.

For t<=r<=2t, |1+u/k|>=sqrt((1+c_p)/2)(1+r/k), and B(t)=binom(2t,t)>=4^t/(2t+1). Also Re q_k<=q. Hence E0>=t L_p-log(2t+1), L_p=log4+.5 log((1+c_p)/2)-q; the difference from k log(2t) increases in t>=T because L_p>2/(2T+1)+1/T.

For r>=2t, Re u>=-t/2-.5-rho_* since Re v0>=-t/2. Completing the square gives |yu+k|>=(24/25)yr for every y>=0 and k>=0, since the checker verifies (1+(1+2rho_*)/T)^2/16<1-(24/25)^2. With the concave trapezoid bound log(t!)<=(t+.5)log t-t+1,
E0>=t log(r/t) -(q-1-log(24/25))t-.5log t-1.
After subtracting k log r this is increasing in r/t>=2 and, at 2, increasing in t>=T: L_f=log2-(q-1)+log(24/25)>3/(2T).

Taking the minima of these four explicit lower differences (k=alpha with the additional log d subtracted, and k=1) gives g_D and g_R. The checker computes the lower differences with directed log bounds and verifies positivity.

For y>=.5, in the near range r<=t every factor has modulus >=1, and the first T yield prod_{k<=T}(1+c_m r_*/(2k)). For t<=r<=2t, Re u>0, and the first T yield sqrt(prod_{k<=T}(1+T^2/(4k^2))). In the far range r>=2t the square-completion bound gives the first T factors >=(24T/25)^T/T!, and all remaining factors >=1 because y r^2+2k Re u >=2t^2-t(t+1+2rho_*)>0. Take the minimum B_* of these three quantities. Consequently, writing P(v)=prod_{j'=0}^{d-1}(1-j'/B(v)),
|P(yu)|<=Pmax=exp[d(d-1)/(2B_*)], |P(yu)-1|<=Pmax-1
for y>=.5, by expanding the product and using 1+x<=e^x.

## 6. Exact alternating Poisson contour and central cancellation

For x>0, extend p(v)e^{-xv} by zero to the negative real half-line. It is continuous at zero, with piecewise integrable first and second derivatives; its Fourier coefficients after periodization and the alternating twist are O(k^{-2}) by integration by parts. Poisson summation therefore gives
Z(x)=2 Re sum_{l>=0} integral_0^infty p(v) exp[-(x+(2l+1)i*pi)v] dv.
Rotate each integral to the ray through u. This is valid since the integrand is entire and every frequency has positive real decay throughout the rotation sector: at the endpoint Re(wu)+2l*pi*b>0, and at the positive real endpoint x>0. Summing the geometric series is justified on the rotated ray by absolute convergence, since p(v)=O(v) at zero and the sum of the absolute geometric weights is O(1/|v|) there. Thus
d! Z(x)=2 Re integral_{ray} d!p(v)e^{-wv} K(v) dv, K(v)=1/(1-e^{-2pi i v}).
Deform the ray's initial segment to [0,.5] on the real axis followed by the circular arc |v|=.5 in the lower half-plane. The real segment contributes zero to the real part (e^{-i*pi v}K(v)=1/(2i sin(pi v))); the singularity at zero is removable since p(0)=0. There are no other poles crossed.

We approximate the remaining complex integral by u e^{H(1)} G_c, G_c=sqrt(2pi/Q) with the branch Re Q>0. Let G_0=sqrt(2pi/A), so |G_c|>=G_0. Normalize errors by |u|e^{Re H(1)}G_0. For y>=.5 use Kmax=(1-e^{-pi b_*})^{-1}; on |y-1|<=h use Kdev=(e^{2pi b_*(1-h)}-1)^{-1} as a bound for |K-1|. Here h is the positive rational row parameter, not the polynomial argument.

On |z|<=h the Taylor expansion is H(1+z)-H(1)=-Q z^2/2+R(z). With R3(z)=d sum q_k^3 z^3/3,
|R|<=C3 A|z|^3, |R-R3|<=C4 A|z|^4,
C3=q/[3(1-qh)], C4=q^2/[4(1-qh)].
The odd cubic integrates to zero against the even complex Gaussian on the symmetric interval. Using |e^R-1-R|<=|R|^2 e^{|R|}/2 and D=C_Q/2-C3 h>0, the central normalized error before the KP factor is bounded by the Gaussian fourth and sixth moments:
3C4/(A_* C_Q^{5/2}) + 15C3^2/[2A_* (2D)^{7/2}].
The omitted full Gaussian tails cost at most
2 exp(-C_Q A_* h^2/2)/[sqrt(2pi) C_Q h sqrt(A_*)].
The KP factor costs at most (Kdev Pmax+Pmax-1)/sqrt(2D), since the absolute central integrand is dominated by exp(-D A z^2).
These are the first three summands in the checker. The left tail .5<=y<=1-h and right tail 1+h<=y<=1.5 cost at most, respectively for c_i=c_L,c_R,
Kmax Pmax exp(-c_i A_* h^2)/[sqrt(2pi) 2 c_i h sqrt(A_*)].
The final ray y>=1.5 costs Kmax Pmax exp(-c_R A_*/4)/[sigma sqrt(2pi A_*)]. These follow by the elementary Gaussian tail integral and the linear right-tail bound in section 4.

For the small ray 1/(2r)<=y<=.5, |K(yu)|<=1+1/(2pi b y), so its integral is <=KI=.5+log(r_*)/(2pi kappa r_*) (log r/r decreases for r>e). Rather than splitting where B is small, apply AM-GM to the falling product:
|d!p(yu)e^{-wyu}|^{1/d} <= |B(yu)|e^{-Re(wyu)/d} + (d-1)e^{-Re(wyu)/d}/2.
After dividing by exp(E0), the two terms are <=exp(-mu A/d) and .5 exp(-g_D) r^{-alpha}, using Re(wu)>0. Convexity yields (a+b)^d<=(1-lambda)^{1-d}a^d+lambda^{1-d}b^d for the chosen rational 0<lambda<1. Since mu A_*>=.5 and A<=3dr, the normalized small-ray error is at most
KI/sqrt(2pi) [(1-lambda)^{1-d} sqrt(A_*) e^{-mu A_*}
+ lambda^{1-d}(.5 e^{-g_D})^d sqrt(3d)].
The entropy exponent alpha d=1/2 cancels the otherwise unbounded sqrt(r) factor.

For the arc |v|=.5, Re(wv)>=0 and |K(v)|<=3: if -Im v>=.1 then |e^{-2pi i v}|<2/3, and otherwise |Re v|>sqrt(.24), so cos(2pi Re v)<0. Its length is <2. We have
log|B(v)|-Re(wv)/d <= 1.1+.5 log r.
For r>=t/2, use log|B(v)|<=.5(1+log t). For r<t/2, choose a_arc by the angle test of section 5 with z'=.5. The positive real inverse v_real of X(v_real)=x satisfies J<=v_real<=R_real=t/(a-1). The bound R_real/R0<=1+.5 a_arc th^2/(a_arc-1)^2 gives
(v_real+1)/r <= [1+.5 a_arc th^2/(a_arc-1)^2]/(1-eta)+1/r_*.
The log series gives log|B(v)| <= Re(v) sum 1/k + 2(log2-.5), since sum k^{-2}<=2. Subtract x Re(v)/d, use Re(v)>=0 and the harmonic difference sum_{k=1}^t(1/k-1/(k+v_real))<=1+log(v_real+1) (compare the decreasing summand to its integral plus first term), and then the checked ratio bound to obtain the displayed 1.1 constant. Applying AM-GM again and dividing by the leading magnitude gives arc error
6 sqrt(3d/(2pi r_*)) [exp(1.1-g_R)/sqrt(r_*)+.5 exp(-g_D) r_*^{-alpha}]^d.
All eight error summands are checked exactly with upper rounding. Their sum e_* satisfies the strict endpoint margins below. In particular
d! Z(x)=2 Re[u e^{H(1)}G_c(1+epsilon_x)], |epsilon_x|<=e_*.
At x=0 the bound extends by Abel continuity of the polynomial quotient and all saddle quantities.

## 7. Endpoint phases and the exact integer root count

Set Theta(x)=Im H(1)+arg u-.5 arg Q continuously, using -pi<arg u<0 and Re Q>0. At the vertical seam w=x_J+i y, H_*(y)=d sum log(1+u/k)-wu has derivative -i u, hence
Im H_*(pi)+pi J=integral_0^pi(J-Re u_y)dy.
Write R_real=t/(a-1) for the real integral saddle at x_J. Integral comparison gives J<=R_real<=J+1. With theta'=y/d, direct multiplication of the explicit v0 formula gives
0<=R_real-Re v0_y<= R_real(1+R_real/t)(1+2R_real/t) (theta')^2/2.
The two midpoint displacements at y and zero differ by at most 2rho_*. Therefore the phase integral lies between -Delta and I+Delta, where with V=U+1,
I=V(1+V/T)(1+2V/T)pi^3/(6d^2), Delta=pi/(2R_*).
Also Re u>=j-D_re at the seam endpoint, with D_re=V(1+V/T)(1+2V/T)th^2/2+2rho_*, and b<=B_i=V(1+V/T)th+rho_*.
The checker ensures j-D_re>0. Here Q=u^2 C(u); the inverse-square terms in C(u) have arguments between 0 and 2 atan(b/(Re u+1)), so arg u-.5arg Q=-.5arg C(u) lies between -b/(Re u+1) and 0, with no phase wrapping. Hence
|Theta(x_J)+pi J| <= max(I+Delta,Delta+B_i/(j-D_re+1)).
At x=0, u=-(t+1)/2-i b and the paired factors u+k and u+t+1-k have arguments summing to -pi. Thus Im H(1)=-M*pi/2+pi(t+1)/2. The explicit v0 has b0=(t/2)cot(theta/2)>=t(1-th^2/8)/th, giving
|Theta(0)+E*pi/2| <= (1+1/T)th/[2(1-th^2/8-rho_*th/T)] + phi.
Both phase bounds are strictly <pi/2; the exact checker proves e_* smaller than the cosine of each bound. In particular Z(x_J) has sign (-1)^J and the Abel value Z(0) sign (-1)^{E/2}. Every intermediate integer phase -k*pi (J<k<E/2) is reached in the correct decreasing-x order by continuity: choose successive first crossings, since the endpoints lie within pi/2 of their respective integer phases. At those nodes the error <1 preserves sign (-1)^k. Combining with section 2 yields ordered alternating signs at every index s,...,E/2, the last at -1 in the z coordinate, since h(-e^{-x})=(1+e^{-x})^{M+1}Z(x). There are E/2-s distinct roots in (-1,0); reciprocal symmetry gives E/2-s distinct roots in (-infty,-1). Together with s zeros at zero they exhaust degree E-s, proving simplicity and the theorem.

## 8. Scope, reproducibility, and outstanding review

This manuscript is independent in its new middle-range analytic argument, but the all-even classification combines it with the previously proved pieces:
[complete d=3](shifted-d3-cutoff-agent28.md), [d=4](shifted-d4-complete-agent15.md), [d=5](shifted-d5-complete-agent15.md), [d=6](shifted-d6-complete-agent27.md), [d=7](shifted-d7-weighted-agent76.md), [d=8,9,10](shifted-d8-d10-corrected-agent15.md), [t=4](shifted-t4-complete-agent15.md), [small-t strip](shifted-d11-63-small-t-agent15.md), and [uniform d>=64](uniform-shifted-roots64-agent15.md). There is no remaining author-level mathematical gap in this parameter partition. Independent mathematical review is requested on the midpoint Rouché estimate, chord control, entropy/arc bound, cubic cancellation and phase seam, and on the earlier unreviewed pieces. No assertion of full formalization or independent verification is made. External priority HOLD; no original-problem count change.

To reproduce the new scalar checks, run python3 sims/midpoint15_cert.py from the problem directory. Compile sims/finite_fast15.cpp with g++ -std=c++17 -O3 and -lgmpxx -lgmp, and invoke the binary as d 12 T(d)-2 for each row above. The finite checker uses the exact blob listed in section 1. The scoped push workflow .github/workflows/agent15-midpoint-saddle.yml in commit 3399bfaa8334e75b524cd181b980bd942e28305d runs the same checks on ci/agent15.
