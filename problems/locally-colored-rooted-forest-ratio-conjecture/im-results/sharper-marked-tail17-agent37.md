# Adjacent colour monotonicity for every cap s >= 17

Agent 37, 2026-12-15. Author-level theorem; independent mathematical review pending. This supersedes the cutoff 24 in [the previous marked-tail proof](sharp-marked-tail-agent37.md). It uses the independently successful saturated 11/10 contour [run 49439831086](https://github.com/FlareZ123/sniper/actions/runs/49439831086), the earlier analytic marked-source identities, and new exact rational and finite integer checks. The new scalar script and all seven finite cases passed locally. Replay push head 99fa91ae6cbfc896524420646d77bd203313ce0f; CI status separately tracked. No additional original-problem count.

**Theorem.** For every integer s>=17 and every n>=s+1, R_(n,s)>R_(n,s-1). In conjunction with the [low-cap crossover theorem](low-cap-crossover-agent37.md), the only as-yet unclosed adjacent caps s>=3 are 8..16.

## 1. Analytic inputs and improved saturated cut jump

Use the notation of [marked-tail-effective-agent37.md](marked-tail-effective-agent37.md) and [sharp-marked-tail-agent37.md](sharp-marked-tail-agent37.md). For the actual weighted family, G_lambda=y-Psi_lambda and

    D_lambda = x^(-(s+1)) (dot T_lambda - L_lambda x dot F_lambda)
             = ((1-L_lambda x F_lambda) U + F_lambda(h_Y-L_lambda)V)/G_lambda,y,
    U=dot h/x^s, V=dot E/x^s.

All evaluations in this formula are at the tree root. The numerator vanishes at the moving critical point, since h_Y=L_lambda there. The quotient is regular in its square-root parameter. The apparent pole at zero is removable by the marked size minimum s+1. The preceding marked-multiplicity argument gives |V|<=4r^s and |U-a_s/x^s|<=16r^s whenever |x|<=r, r^2<3/40 and the absolute group sum is <4. The subordinate exponents E,A0 differ from saturation by at most 4r^(2s), by coefficientwise telescoping of the established pointed-count bound.

Use the successful strengthened saturated cover, R=down(11r0/10), ca=r0+down(.002), cb=r0+down(.004) in units 2^-72. On its nonlocal cells |G_inf,y|>=.001; in the base local disk the earlier proof gives |G_inf,y|>sqrt(|x-rho|). Its certified outer |T_inf|<.6 and the analytic real-cut trap .48<u<=tau<.56, 0<v<.3 together imply |T_inf|<2/3 on the entire slit disk by maximum modulus. The critical brackets used below are .23868<rho<.23869, .55418<tau<.55421, 1.803<1/tau<1.805. All decimal constants in this manuscript are rationals.

We improve the analytic real-bank jump from the earlier 21/20 contour to this full 11/10 contour. Put T=u+iv, Y=exp(u+E_inf(x)), w=x-rho, d=tau-u and b=E_inf(x)-E_inf(rho). The phase and modulus equations from [the extended-cut proof](universal-cut-extension-agent37.md) apply unchanged to the larger trap. In particular 0<=b<=.54w, d<=.08, Yu between 1-1.45v^2 and 1, and

    w <= x log(x/rho)
      <= x(1/(2u^2)+1/(2tau))v^2 < .81v^2.

Since Y=exp(-d+b)/tau, the scalar bounds give 1.67<Y<1.83. For p=xY/(rho/tau), p>=Yu and

    p <= (1+w/rho)/(1-.54w) <= 1+4v^2.

The phase lower bound Yu>=1-1.45v^2 and Yu=(1-d/tau)exp(-d+b) imply d<=b-log(1-1.45v^2)<2.2v^2. The exact modulus equation is

    log(x/rho)+A0(x)-A0(rho)
      = log(u/tau)+.5 log(1+v^2/u^2)+1/tau-Y cos(v).

As in the extended-cut proof the sum log(u/tau)+1/tau-Y is bounded below by
-d^2/[2tau^2(1-d/tau)]-d^2/(2tau)-b/[tau(1-b)]. Use d^2<=.08(2.2)v^2, .5 log(1+v^2/u^2)>=v^2/(2tau^2)-v^4/(4tau^4) (or the lower endpoint tau<.55421), and Y(1-cos v)>=1.67(v^2/2-v^4/24). With A0'<=.72, the scalar test gives v^2<6.2w. In particular v<.1 for x<=.24.

Write A=1-p exp(iv), C=1-TF, alpha=Y sin(v)/x. The numerator A conj(C) has real and imaginary parts

    P=(1-p)(1-Yu)+(p+Yu)(1-cos v)+Yv sin v,
    W=(Yu-p) sin v+Yv(cos v-p).

The preceding bounds imply P/v^2 >= Plo(v,Ylo), where Plo is the explicit decreasing expression in the scalar verifier; -13.7v^3<W<2.66v^3, 6.25v<alpha<2.31. On alpha<=1, v<.16, P>2.46v^2 and cos(alpha)>=1/2, tan(alpha)>=alpha give P sin(alpha)+W cos(alpha)>.83v^3. On 1<=alpha<pi/2 use tan(alpha)/alpha>=1.5 (tan is convex and tan(1)>1.5): P>1.98v^2 and sin(alpha)>=5/6 give the numerator >.42v^2>.83v^3. At alpha=pi/2 this remains true by continuity or directly. On pi/2<=alpha<2.31, sin(alpha)>.7, cos(alpha)<=0 and W<2.66v^3 give >.58v^2>.83v^3. Also |C|^2<11v^2 and |M_inf|>exp(1.24)>3.4, using the positive real subordinate tail in the exponential defining M_inf. Consequently Im D_inf>.25v on the entire cut.

For v<=.05, d<=2.2v^2 gives Y>1.79 and x<.241. For v<=.1 the corresponding bounds are Y>1.76 and x<.247. The same calculation, with the sharper P, alpha, cos(alpha), denominator and M bounds in the scalar test, yields respectively Im D_inf>6v and Im D_inf>3v. These stronger near-endpoint margins, not subtraction of two nearly equal original forest coefficients, drive the improvement.

## 2. Source and analytic root perturbations

All constants below are evaluated at S=17 in the exact scalar verifier; they bound every s>=17. Factoring the singleton in the group cycle index gives a_k/x^k as the sum through k of coefficients of

    C_lambda(z)=exp(z V_1 + sum_{j>=2} z^j V_j/j),
    V_1=(F_lambda-1-x)/x,
    V_j=(F_(lambda^j)(x^j)-1-x^j)/x^j.

If |x|<=r and |V_1|<=c, the positive majorant has cycle coefficients c,6r^j/(1-6r^j) for j>=2. Its value M and tail T_s after s are certified by the finite Euler recurrence and exponential bound c_tail of the previous proof. On a domain including x=0, we may instead use the same normalized envelope at radius r if merely |F-1|<=r(1+c): dominate the unnormalized group cycles by the coefficients obtained by substituting r z. This does not divide by zero.

The omitted h tail starts at s, h_Y at s-1, h_YY at s-2. At fixed x,y, comparison to the saturated full group exponential, including the subordinate errors, gives
|G_lambda-G_inf|<=g, |G_lambda,y-G_inf,y|<=g_y, with

| domain | r | c | M | g | g_y |
|---|---:|---:|---:|---:|---:|
| critical box and near real cut | .241 | 2.6 | 20 | 8r^s | 64r^s |
| global strip of root disks | .264 | 3.4 | 64 | 32r^s | 256r^s |
| far real cut | .264 | 3.6 | 64 | 32r^s | 256r^s |

Indeed the tail bounds for Psi and Psi_y are M r^(s+1)/(1-r) and F_abs M r^s/(1-r); the full-group subordinate errors add at most 64r^(2s), 256r^(2s), respectively. Here F_abs<1.85 locally, <2.1 globally and the full absolute group sum is <4. In the critical box |x-rho|<=.001, |y-tau|<=.02 the previous bound |V_1|<2.6 remains valid. Crucially, differentiating h twice before bounding gives the sharper local
|G_lambda,yy-G_inf,yy|<600r^s: Psi_yy=x(F h_Y+F^2 h_YY), and its omitted terms have bound M(F_abs+F_abs^2/r)r^s/(1-r). The full-group subordinate change contributes <1024r^(2s), by the exponential bounds (|F change|<=8r^(2s), |full H change|<=48r^(2s), |H|<4, |F|<2). This avoids the much larger previous Cauchy bound for G_yy. Cauchy on the smaller half-box still gives g_x=2000g and g_xy=200000g. The global group envelope uses |y|<=2/3+.00002 and E_abs<.072, so |F-1|<1.1<.264(1+3.4).

Put eta=9*64(.241)^s. The same critical contraction as in the cap-24 proof, now with g_yy=600r^s, shows that both critical coordinates shift by <eta and |L_lambda-L_inf|<40eta. For the local square-root chart x_lambda=rho_lambda(1-t^2), y_lambda=tau_lambda+t u, use the integral formula for K_lambda=G_lambda/t^2 from that proof. At |t|<=.01 the saturated root satisfies |u_inf+a|<.05, .6<a<.8, |K_inf,u|>1. The new K error bound is

    k_d = 8eta + .25(g_x+74eta) + .9^2(g_yy+1020eta)/2.

With d_u=2k_d the inequality k_d+5d_u^2/2<d_u certifies a unique perturbed root there by Rouche. At corresponding chart points on |t|=.01, let dx=2eta, dy=eta+.01d_u. Then the earlier derivative majorants give
dd=g_y+5dy+10dx, dF=2(dy+dx/2+4r^(2s)), dA=40eta*.25*2+3dx*2+3*.25*dF, and dU=T_s+40000dx+2000dy+2^18 r^(2s)+16r^s.
Here the M derivatives are Cauchy bounds on the local half-box. The exact quotient difference inequality of the cap-24 proof, using |A_inf|<.011, |G_inf,y|>.01, |M_inf|<20, |F|<2, |h_Y|<4 and |L|<3, gives the new chart error <.008. Both quotients are analytic at t=0 with real coefficients. Thus the imaginary difference at t=-iw, 0<w<=.005, is bounded by 200*.008 w<3w by Cauchy; Im D_inf>6v>3w because -Re u_inf>.5. This proves strictly positive weighted local cut jump, including arbitrarily close to its own critical endpoint.

For global continuation outside |x-rho|<.000004, the saturated derivative is at least .001 by the successful strengthened contour and its local derivative estimate. Use Rouche at each actual saturated root on the y circle of radius eg=.00002. The global g plus 6eg^2/2 is <.001eg, because the majorant G_yy<6 holds for |x|<=.264, |y|<=.668. Each disk contains a unique simple weighted root; they glue by continuity and uniqueness to the branch through zero. The local weighted chart covers the omitted disk (eta<.000001). At x=rho(1-.005^2), the two real chart coordinates differ by at most dt=eta/(.23868*.009)<.001. Cauchy on |t|<=.006 applied to u_inf+a (bounded by .05 on the .01 disk) gives |u_inf'|<=12.5<13. Hence the local root differs from the global saturated root by at most eta+.005d_u+dt(.9+.006*13+d_u)<eg. This glues the moving chart to the global unique root; analytic continuation on the connected overlap gives the upper and lower banks. There are no additional denominator zeros on the slit disk.

## 3. Nonlocal real cut, outer contour, finite closure

Consider x>=rho_lambda(1+.005^2). Since rho_lambda>=rho, v>.0027, and |G_inf,y|>=Y v cos v>1.59v. For x<=.24 the preceding v<.1 and Y<=exp(.54(.24-.23868))/.55418<1.807 imply |V_1|<2.59 at the saturated root, hence <2.6 throughout its eg disk (including the subordinate shift). We use d=.004, |A_inf/G_inf,y|<1.25, and refine the weighted y disk to eps=.00000015. For x>=.24, v>.04, d=.06, |A_inf/G_inf,y|<1.62, and |V_1|<3.6 on the eg disk (Y<=1.83, v<=.3); use eps=.00000018. The A/C bounds follow from |A|< (1+4v+4v^2)v. In each region g+YY eps^2/2<d eps (YY=5,6 respectively), so the unique actual weighted root is in the smaller disk.

Put dd=g_y+YY eps, dm=d-dd, dA=r(2*40eta+6(eps+4r^(2s))), dU=T_s+M*2/.23868*eps+2^18r^(2s)+16r^s. Here |F|<2 throughout these real-bank root disks, the M_y bound is M*2/.23868, and the M subordinate difference bound is inherited. If |A_inf/G_inf,y|<=q, the same exact quotient difference identity gives

    |D_lambda-D_inf| <= (qd+dA)dU/dm + dA M/dm + qM dd/dm
                       + 2*7*4r^s/dm.

Use M=20,64 and their exact positive envelope tails. The scalar checks give <.0162 in the near region (actual bound <.007596), <.008 in the far region (actual bound <.005888). Since v>.0027, the near jump exceeds .0162 if v<=.05 and exceeds .15 otherwise. The far jump exceeds .25*.04=.01. Thus both weighted jumps are positive. On [ca,cb], x>.24, x-rho>.0019, v>.048 and the weighted jump exceeds .25*.048-.008=.004.

On the outer circle |x|>.262 and |F-1|<1.1, so |V_1|<5.3 and the scalar majorant at r=.264 gives M<512. Thus |U|<512+16r^s, |V|<=4r^s, |F|<2.1, |h_Y|<4, |L|<3 and |G_lambda,y|>.001-256r^s-6eg. Direct substitution bounds |D_lambda|<2^22. The bounded critical chart permits the slit coefficient integral, with no endpoint residue. The positive jump, the central interval length >.0019, cb<.25, pi<4 and R/cb>1.08 give

    [x^k]D_lambda > cb^(-k)/150000 - 2^22 R^(-k) > 0  (k>=400).

The last exact power inequality is in the scalar script. Integrate the marked identity for n=s+1+k over lambda in [0,1]. Since L_lambda is increasing and dot f coefficients are nonnegative, the new tree increment is strictly larger than L_(s-1) times the forest increment at n-1. The old ratio is strictly below L_(s-1), proving strict adjacent comparison for n>=s+401, uniformly in s>=17.

For s>=24 the prior theorem already covers all small excesses. For s=17..23 run the exact packed-convolution engine at N=s+401. Its recurrence was independently compared to the quadratic reference; it tests every nonsaturated cross-product exactly and uses no approximate integers. Local runs returned FINITE_CROSS_PASS at (s,N)=(17,418),(18,419),(19,420),(20,421),(21,422),(22,423),(23,424), followed by SHARPER_MARKED_TAIL_FINITE_PASS. The rational verifier returned SHARPER_MARKED_TAIL_SCALARS_PASS S=17 cutoff=400. This completes the stated all-order theorem, with the inherited saturated cover and previous finite-margin argument explicitly retained. Independent review of the analytic steps and external priority remain open.

Reproduce: in sims, python sharper_marked_tail17_agent37.py; g++ -O3 -std=c++17 finite_cap_online_agent37.cpp -lgmpxx -lgmp -o /tmp/cap; for s in 17 18 19 20 21 22 23; do /tmp/cap "$s" "$((s+401))"; done.
