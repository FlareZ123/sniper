# Two concentric parameter hemispheres: sharp Bernstein upper bound
Agent 51, 2026-12-13. Author-level proof, pending independent review. Issue #4265.

## Statement
Let d>=2, N>1, p>1, s>0, beta=d/p, 1/tau=1/p+s/d, beta not in 2N+Z_{>=0}. Suppose F=sum_i a_i (w_i^2+|x-b_i|^2)^(-N) belongs to L^p(R^d), with w_i>0 and arbitrary complex coefficients. Assume that sqrt(w_i^2+|b_i-c|^2) takes at most two positive values R_-, R_+. Then
```
||F||_{dot B^s_{tau,tau}} <= C(d,N,p,s) n^s ||F||_p.
```
The constant is independent of the radius ratio and every parameter collision. No separate Lp assumption on the two layers is needed. The exponent is sharp as a class bound by the known single-hemisphere construction. This is not a solution of the unrestricted full-span fractional problem.

Dependencies (all in this directory): A71's general local null-coordinate inverse, mixed exterior multipole inverse and Whitney synthesis; A23's logarithmic-depth gap theorem and globally-cancelled separated hemisphere theorem; A87's single-hemisphere lower/upper and optimized-anchor potential; A51's arbitrary-scale weighted proper-plane analytic transfer (rectangular-normal-grid-agent51.md, section 3). The proof below supplies the new shift-recovery, geometry and collective transport arguments.

## 1. Uniform shift recovery for cosh profiles
Let f(t)=sum_{i<=n} c_i (cosh t-k_i)^(-P), |k_i|<1, P>1, and W_a(t)=min(a,|t|). For any a>0, T_a f(t)=f(t+a), we claim
```
||f||_p <= C n^2 ||(T_a+T_-a)f||_p,
||W_a f'||_p <= C n^10 ||(T_a-T_-a)f||_p.       (1)
```
All norms here use dt; constants independent of nodes, coefficients, and a.

On small dyadic intervals t in [R,2R], change to u=cosh t-1, comparable to R^2. The A71 affine-power inverse for (u+1-k_i)^(-P), with the usual fixed interior enlargement, gives ||t^j f^(j)||_{p,[R,2R]} <= C_j n^j ||f||_{p,[R/2,4R]}. It applies also to f-c (constant node) and to f'=-P sinh(t) times a sum of powers P+1, the smooth factor having fixed scaled derivative bounds. Away from zero, use fixed small t-intervals and u=cosh t; relative scales comparable to u, and du/dt comparable to u. On enlarged intervals W_a is comparable to its center value, uniformly in a.

For tails use z=1/cosh t and H(z)=sum c_i (1-k_i z)^(-P). A71's affine-power analytic observation, applied on a fixed small real interval I strictly inside a fixed pole-free disk, bounds the sup on a smaller disk near zero by exp(Cn)||H||_{Lp(I)}. This follows by the same recurrence/doubling and polynomial extrapolation, using Taylor degree Cn; the constants depend only on the fixed disks and I. Thus |f^(j)(t)| <= C_j exp(Cn-P|t|)||f||_p at large |t|. For f', apply the argument at P+1 with sinh(t) factored out; the analogous bound uses ||W_a f'||_p/min(a,1). Since W_a(t)<=max(1,|t|)min(a,1), take T=Cn large so the tail of f beyond T has norm at most ||f||_p/8. Combining the local estimates up to T and the tail estimates, for fixed j,
```
||t^j f^(j)||_p <= C_j n^(2j)||f||_p,
||t^j W_a (f')^(j)||_p <= C_j n^(2j)||W_a f'||_p.   (2)
```
Here and below constants may be increased for n=1.

Scale t=ay. For the even filter g=(T_1+T_-1)f_a, f_a(y)=f(ay), the identity 2f_a(y)=g(y+1)+f_a(y)-f_a(y+2) bounds the tail |y|>=R>=4 by ||g||/2+C n^2||f_a||/R using (2). On [-R,R] telescope the shift recurrence ceil(R)+1 times to a residual wholly in the tail. R=C n^2 and absorption prove the first bound of (1). For odd filter when a>=c n^-6, telescope on [-T,T] to a residual in the tail in O(1+T/a)<=C n^7 steps. Thus ||f||<=C n^7||g_-|| and (2), W_a<=|t| give the asserted odd estimate.

When a<c n^-6, scale t=ay, write X=||W_1 f_a'|| and T_R=||f_a'||_{|y|>=R}. Symmetric Taylor averaging of g_-=(T_1-T_-1)f_a gives T_R<=||g_-||/2+C n^4 X/R^2 by (2) with j=2. Set R=C_1 n^6 and choose c so 16aR<=1. The small-dyadic inverse for f_a-c0 gives ||W_1 f_a'||_{|y|<=R}<=Cn||f_a-c0||_{[-4R,4R]}. Take c0 the mean of f_a on [3R,15R]. Telescope ceil(4R) times to that interval and apply Poincare there: ||f_a-c0||_{[-4R,4R]}<=CR(||g_-||+T_R). Consequently X<=CnR(||g_-||+T_R). The coefficient Cn^5/R can be absorbed by increasing C_1, proving (1).

## 2. Cylinder and parity reduction
Translate c=0 and use critical dilation to set R_-=exp(-a), R_+=exp(a). Single radius is A87. For R_+/R_->=(2+n)^A the A23 globally-cancelled separated theorem already proves the assertion, so assume 0<a<=A log(2+n)/2 for its fixed threshold A. Let
```
Fcal(t,theta)=exp(Nt) F(exp(t)theta),  theta in S^{d-1}.
||exp((beta-N)t)Fcal||_{Lp(dt dtheta)}=||F||_p.       (3)
```
Fcal is in unweighted cylindrical Lp even if individual physical atoms are not. Moreover
```
||Fcal||_cyl <= (2+n)^C ||F||_p.                    (4)
```
To see this apply the one-sided A23 logarithmic-gap proof with effective radial exponent N instead of beta. At inner R_-/16 and outer 16 R_+, the local A71 analytic observation on annuli is bounded by the cylindrical norm times the fixed-scale amplitude R^-N. The convergent interior/exterior strings for Fcal have rates N+j>0 in the respective half-lines. Cauchy yields exp(Cn)||Fcal||_cyl normalized coefficient bounds. After a fixed endpoint margin truncate at Cn with half-line Lp error <=exp(-n)||Fcal||_cyl (increase C). A23's exponential dual estimate for positive rates separated by one places all but a fixed small fraction of the truncated half-line norm in a strip of depth C log(2+n); integrate its pointwise-in-theta estimate. Thus a fixed positive fraction of the full cylindrical norm lies in |t|<=a+C log(2+n). On that strip the weight in (3) is bounded below by (2+n)^-C. This proves (4).

Normalize each layer's parameters b_i*=b_i/R_l, w_i*=w_i/R_l, so |b_i*|^2+(w_i*)^2=1. Use the union of normalized atoms at both radii as a geometric dictionary (<=2n atoms, missing coefficients zero). Then
```
Fcal=H_+(t-a,theta)+H_-(t+a,theta),
H_l(u,theta)=sum_i 2^-N R_l^-N a_i (cosh u-b_i* dot theta)^(-N).
```
Set H_e=(H_++H_-)/2, H_o=(H_+-H_-)/2; both even in u. Cylinder parity projections are T_-a H_e+T_a H_e and T_-a H_o-T_a H_o. From (1) fiberwise and (4),
```
||H_e||_cyl + ||min(a,|u|) partial_u H_o||_cyl <= (2+n)^C||F||_p.   (5)
```
Here partial_u H_o=-N sinh(u) K, K a profile with exponent P=N+1. Crucially this is weighted derivative recovery, not an assumption of separate physical Lp.

## 3. Strong augmented potential and safe Kelvin charts
Suppress stars on the unit-hemisphere list. Define
```
rho_i(y)=sqrt(w_i^2+|y-b_i|^2), rho_*=min_i rho_i,
D_ij=w_i+w_j+|b_i-b_j|,
G_j^*(y)=sum_i min(rho_i,D_ij)/rho_i^2,
G^*=min_j G_j^*, L_j^*=1/rho_*+G_j^*.
```
Then int (G^*)^d <= C n^d. Indeed a_i=1/rho_i, A=sum a_i; average anchors with weights a_j/A, then Jensen gives (G^*)^d<= A^(d-2) sum_ij a_i a_j min(1,D_ij/rho_i)^d. Expand the d-2 factors. Each d-tuple integral is O(1): scale D_ij=1, translate b_i=0. One of rho_i,rho_j is bounded below by c because w_i+w_j+|b_i-b_j|=1. On |y|<=3, bound the remaining d-1 inverse distances by Holder, integrable moment d-1<d uniformly over centers. On annuli R>=3 both distinguished inverses <=C/R, the min-factor <=C/R^d, and Holder bounds the integral of the other d-2 factors by C R^2; contributions O(R^-d) sum. This includes i=j. All potentials are comparable on small nearest-distance balls.

Choose three separated fixed spherical caps and e in each with d_i(e)=w_i^2+|b_i-e|^2>=c n^(-2/(d-1)) for every i (union of excluded caps of total measure <=n C epsilon^((d-1)/2)). For any theta and any anchor b_j one of the three e has |theta-e|,|b_j-e|>=c. On y=r theta, 0<r<=1, its R=|y-e| is comparable to 1. Under Kelvin Z=(y-e)/R^2, h_P(y)=sum c_i rho_i(y)^(-2P) becomes f_e(Z)=R^(2P)h_P(y), with primed parameters b_i'=(b_i-e)/d_i, w_i'=w_i/d_i, coefficients c_i d_i^-P. The primed centers lie in the plane e dot Z=-1/2, its normal variable v=e dot Z+1/2=(r^2-1)/(2R^2), and rho_i'(Z)=rho_i(y)/(R sqrt(d_i)). For the proper-plane optimized potential L'=1/rho'+G', we have
```
L'(Z) <= C L_j^*(y).                               (6)
```
Indeed d_j>=c,d_i<=4 and extended Euclidean inversion gives |(b_i',w_i')-(b_j',w_j')|=|(b_i,w_i)-(b_j,w_j)|/sqrt(d_i d_j). Multiplying min(rho_i', w_i'+|b_i'-b_j'|) by R^2 d_i bounds it by C min(rho_i,D_ij); divide by rho_i^2. Also 1/rho'<=C/rho_*. No polynomial loss in the geometric exponent.

## 4. Weighted single-profile observation
Write H_P(t,theta)=(2r)^P h_P(r theta), r=e^t. Consider either P=N and B_cyl=B=1, or P=N+1 and B_cyl(t)=|sinh t|min(a,|t|), B(v)=|v|min(a,|v|). Put S=||B_cyl H_P||_cyl and m_a=min(a,1) in the odd case, 1 otherwise. For each of the three Kelvin charts take tangential weight omega_0(u)=(1+|u|)^-kappa, where max(0,d-2Np)<kappa<d-1 (kappa=0 allowed if 2Np>d). We claim
```
||B(v) f_e||_{p,omega_0} <= (2+n)^C S.              (7)
```
For detail, on a sufficiently small cube Q of side c rho_*(y0), the A71 analytic observation from a fixed smaller interior cube followed by Taylor truncation of degree Cn gives a polynomial approximation uniformly on Q with error <=|Q|^-1/p ||h_P||_{Lp(Q)}. The elementary endpoint Markov inequality bounds the derivative of that polynomial by C n^2/side times its sup on Q. A subcube of volume >=c n^-2d |Q| near a maximum therefore has comparable values. This proves the closed-cube Nikolskii estimate sup_Q|h_P|<=C n^(2d/p)|Q|^-1/p||h_P||_{Lp(Q)}. Constants uniform through collisions.

At y=0, rho_*=1. Remove |y|<=delta=n^-C0 from a fixed small such cube. By Nikolskii its mass is <=half the full cube mass if C0 large. Outside the removed ball the density of S^p relative to |h_P|^p dy, namely (2r)^(Pp) r^-d B_cyl(log r)^p, is bounded below by (2+n)^-C m_a^p. Hence sup near origin <=(2+n)^C S/m_a. The hemisphere inversion identity h_P(y)=r^-2P h_P(y/r^2) gives the corresponding far bound. At e, rho_*(e)>=c n^-1/(d-1); use cube side c rho_*(e), with one axis e, and remove strip ||y|-1|<=delta rho_*(e). Its volume is <=C delta |Q|, so Nikolskii again absorbs it. Else B_cyl>=c m_a(delta rho_*(e))^2 in the odd case, since min(a,u)>=m_a u for u<=1. This gives sup near e <=(2+n)^C S/m_a.

Now use exact Jacobian:
```
int |B(v)f_e|^p omega_0 dZ
=int |h_P(y)|^p R^(2Pp-2d) B((r^2-1)/(2R^2))^p omega_0 dy.
```
On epsilon<=r<=1/epsilon,R>=epsilon, epsilon=c n^-C small, the ratio to the S density is polynomial in n, uniformly in a. In the odd case use |v|=r|sinh t|/R^2 and min(a,|v|)<=max(1,|v|/|t|)min(a,|t|), including the continuous limit at t=0. Near origin and infinity in y the preceding bounds apply on bounded primed neighborhoods, B(v)<=C m_a. Near e, |f_e(Z)|<= (2+n)^C S |Z|^-2P/m_a. Odd B(v)<=C m_a(1+|Z|)^2, so in both cases product decay is |Z|^-2N. Weighted shell volume <=C R^(d-kappa) (kappa<d-1), and 2Np+kappa>d. This proves (7).

Apply A51 rectangular-normal-grid section 3 (m=1), weighted proper-plane analytic transfer at ANY h'<=rho', with B. Its proof extends to omega_0: normal dilations and inverse estimates leave the tangential weight unchanged and the ambient maximal operator is bounded in the required A_{p/q} weight, 1<q<p, since kappa<d-1. Thus
```
sup_{|Z'-Z|<=c h'} |f_e(Z')|
 <= C exp(C h'L'(Z)) E_e(Z)/B(|v|+h'),
||E_e||_{p,omega_0} <= Cn||B f_e||_{p,omega_0}.     (8)
```
For a cylindrical strip |t|<=T=C_T log(2+n), let r'=e^{-|t|}, y=r'theta. Let h<=c0 min(1,rho_*(y)/r'). Complex cylinder variables z,theta' with |z-t|+|theta'-theta|<=ch, theta' dot theta'=1, map (using evenness to reflect sign) to exp(-sgn(t)z)theta', displacement O(c r'h); either sign at t=0. In the safe chart R~1, Kelvin derivative bounded, h'=r'h admissible. By (6), the exponent <=C h r'L_j^*(y). Scalar (2r')^P and Kelvin factors are bounded. For |t|<=1, |v| comparable to |t|, h' comparable to h; for |t|>=1, |v|>=c and |t|+h<=T+1. Hence B(|v|+h') >= (2+n)^-C B(|t|+h). Pull the three E_e back to their safe chart portions of this strip and add, including these polynomial factors. The cylinder/Kelvin Jacobians and reciprocal tangential weight are polynomially bounded (r'>=(2+n)^-C). We obtain an even envelope E, independent of anchor and h, such that for every anchor j and admissible h
```
sup |H_P(z,theta')| <= C exp(C h r'L_j^*(y)) E(t,theta)/B(|t|+h),
||E||_cyl <= (2+n)^C S.                            (9)
```
For K from (5), multiply by N sinh(z), bounded by C exp(T)(|t|+h). This gives an envelope for partial_z H_o with denominator min(a,|t|+h). Both that envelope and the even-profile envelope have norm <=(2+n)^C||F||_p.

## 5. Collective physical observation
On the middle region R_-/4<=r=|x|<=128R_+, nearest distance rho of the enlarged dictionary satisfies rho/r<=C. For u_l=t+-a define r_l'=e^{-|u_l|}, y_l=r_l'theta, and
```
J(x)=sum_l (r_l'/r) G^*(y_l).
int J^d dx <= C n^d.                               (10)
```
Each map x->y_l is x/R_l on r<=R_l and R_l x/r^2 otherwise; both biject onto the unit ball with Jacobian (r_l'/r)^d. Hence (10) by the strong potential bound. The exact hemisphere distance relation gives (r_l'/r)rho(x)<=rho_*(y_l). Maps and factors are comparable/Lipschitz on small rho-balls in the middle region, so J is locally comparable there.

Set h=c1 rho/r small. Complex physical ball c rho maps to t_z=log sqrt(z dot z), theta_z=z/sqrt(z dot z), within ch of t,theta. Both endpoint scales in (9) admissible (r_l'h<=c1 rho_*). The even filter is bounded by endpoint envelopes with exponential exp(C(1+rho J)). For odd reflect t>=0, u1=|t-a|,u2=t+a. For all u>=u1 and r'=e^-u, each rho_i(r'theta)>=c rho_i(e^-u1 theta), by rho_i(rtheta)^2=(1-r)^2+r rho_i(theta)^2 (if r<r1/2 then r<=1/2). Fix an optimizing anchor at y1. Then r'L_j^*<=C r1'L_j^*(y1), h remains admissible, so the derivative bound on the path has the same exponential. If t>=a, integrate over u+delta, u1<=u<=u2, delta=t_z-t, at fixed complex theta_z. If t<a and a>=h/C0, reflect the first endpoint by evenness and join u1-delta to u1, traverse [u1,u2], join u2 to u2+delta. Short pieces cost bounded endpoint envelopes since h/min(a,u+h)<=C. If t<a and a<h/C0, use the unreflected segment from t-a+delta to t+a+delta: |u|<=2a much smaller than the normalized nearest distance, so all rho_i comparable to their endpoint values, h admissible, denominator a. Choose c1 and physical complex radius sufficiently small, and C0 sufficiently large, to preserve these fixed margins. Take T large enough to contain all endpoints and paths.

In the first two cases the integral of the derivative envelope is dominated by
```
a^-1 int_{t-a}^{t+a} E_o(|u|,theta) du
 + int_{u1}^infty E_o(u,theta) du/u
```
plus endpoint values, since for u>=a use 1/a, for u<a use 1/u; in the reflected case the positive interval is a subset of the absolute-value image of the original interval. In the small-separation case only the first average is needed. These positive operators have uniformly bounded cylindrical Lp norms: convolution/translation and Hardy via Minkowski int_1^infty v^(-1/p)dv/v. Fubini gives a.e. base observations, and holomorphy justifies the complex integration. Restore exp(-Nt_z), absorb bounded local factors into physical envelope Ephys=r^-N times cylindrical envelope. The physical norm incurs only the polynomial weight exp((beta-N)t) on the middle strip. We have
```
sup_{|z-x|<=c rho(x)} |F(z)| <= C exp(C(1+rho(x)J(x))) Ephys(x),
||Ephys||_{Lp(middle)} <= (2+n)^C ||F||_p.          (11)
```
Fixed-factor enlargements of the middle region obey the same proof.

## 6. Sharp synthesis
Use the A71 Whitney cubes of side ell_Q comparable to rho, with sufficiently small proportionality factor. The A23 nonresonant logarithmic-depth gap theorem gives O(n log(2+n)) central cubes, noncentral degree-one masses with summable ell^tau bounds. On middle central Q, (11), comparability and a common complex observation polydisk allow Taylor degree
```
M_Q=ceil(C(1+ell_Q J(x_Q)+log(2+n))).
```
With C sufficiently large the error (also each fixed normalized derivative on smaller cubes) is <=(2+n)^-C3 essinf_Q Ephys by Cauchy. Interior polynomial Bernstein and cutoff product rule give all required derivatives at cost (M_Q/ell_Q)^j with actual local mass v_Q=||F||_{Lp(3Q)}+(2+n)^-C3 ell_Q^beta essinf_Q Ephys. Taking C3 large gives sum v_Q^p<=C||F||_p^p. By disjoint cubes and (10),
```
sum_{central middle} M_Q^d <= C(n log^(d+1)(2+n)+int J^d) <= C n^d.
```
Inner r<R_-/4 has rho~R_-, O(1) cubes; generic degree n suffices. Outer r>128R_+ has rho~r, O(1) cubes per dyadic layer. A71 exterior observation at 16R_+ yields normalized coefficient bounds exp(Cn)||F||; Lp forces all powers 2N+j<=beta to vanish. At r~2^k 16R_+, k>=3, truncate at L=J0+ceil(Cn/(k+1)), J0>max(0,beta-2N). Omitted normalized analytic error <=exp(-n)2^-delta k ||F|| by geometric coefficient bounds, delta>0. Retained mixed multipole (z dot z)^(-N-L) times polynomial degree <=2L has the A71 degree-O(L+1) inverse with actual local mass plus error. Sum outer central degree powers <=C(n log n + n^d sum(k+1)^-d)<=C n^d, errors p-summable. Noncentral pieces use the logarithmic gap bounds. Boundary cubes use fixed-factor enlargement. Critical sequence Holder and the A71 compact-piece Besov synthesis (including tau<1) now give n^s||F||_p, as claimed.

## Scope
The new mechanism avoids ill-conditioned extraction of raw individual physical layers, instead using an unweighted cylinder parity and weighted derivative. It also avoids a polynomial loss in the geometric degree via the augmented strong potential and safe charts. The author-level proof is a new arbitrary-two-radius subclass, not a result for three overlapping radii, arbitrary full-span parameters, or exact resonance. No original-problem counter increment. The unrestricted genuinely fractional sharp endpoint remains open.
