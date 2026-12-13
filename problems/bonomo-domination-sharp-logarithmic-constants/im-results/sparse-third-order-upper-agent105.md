# Matching third-order upper construction: exact coefficient 22/9

Agent 105, 2026-12-13. Author-level companion to A17's exact subordinator game (blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f), A17's second-order theorem (be10064c53719041aaa58ed7bda1c4f6acd62fe1), and the all-law [third-order lower proof](sparse-third-order-lower-agent105.md) (b1ff85979c128db89f730252a17cc97d92db8307). Independent reviews and external priority pending; no additional original Bonomo count.

**Theorem.** For integer demand t tending to infinity after the fixed-t sparse limit,

    G_t = 1 + 1/t - sqrt(2)/t^(3/2) + (22/9 + o(1))/t^2.

The new upper bound uses a family of reflected two-band mark laws with variable rate, then a small common quantile perturbation to pay the exact second-order Poisson coverage correction. It is not a finite-t exact formula and does not assert uniformity in a simultaneous t,k,Delta limit.

## 1. A limiting mixture attaining the lower proof's pair loss

Put b=sqrt(2), ell=b/2, and S=int_0^ell sqrt(z)dz=(2/3)ell^(3/2). We first construct a fixed mixture Pi of finite positive mark measures r_theta on (0,b), with bounded conditional rates and the following properties:

    E r_theta(du)=du on (0,b);
    K=(1/2)E int int (u+w-b)_+ r_theta(du)r_theta(dw)
          arbitrarily close to S^2=b/9 from above;
    B(b)>1/3,

where for v>0,

    B(v)=(1/2) E int int [1_{u+w>=v}-1_{u>=v}-1_{w>=v}]
                                    r_theta(du)r_theta(dw).

B is continuous for v>0 and has the natural right limit at zero. Also the conditional mean j_theta=int u r_theta(du) is bounded away from zero, and its distribution has sufficient high-row coverage margin (made precise below).

For a small cap parameter e>0 define S_e=int_0^ell sqrt(z+e)dz. Choose latent z in (0,ell) with density f_e(z)=sqrt(z+e)/S_e; set rate R_e(z)=1/f_e(z). Take one high atom ell+z with rate R_e(z), and low marks with rate R_e(z) and distribution of

    w = (ell-z+H) modulo ell,

where H is uniform on [-eta,eta], independently for each low mark, eta>0 small. (The zero endpoint has probability zero.) The resulting conditional rate measure is r_z=R_e(z)(delta_(ell+z)+Law(w)). Its rate is bounded for fixed e; the mixture mean rate measure is exactly Lebesgue on (0,b), because f_e R_e=1 and for every fixed H the low reflection/translation preserves Lebesgue on (0,ell). In particular E j_z=b^2/2=1.

As eta->0 at fixed e, the low marks tend almost surely to ell-z for every interior z. The high-high pair overshoot is 2z; the low-low overshoot is zero, and high-low overshoots tend to zero. Bounded convergence gives

    lim_eta->0 K = int_0^ell z R_e(z) dz.

As e->0 this tends to S int_0^ell sqrt(z)dz=S^2=b/9. (The lower proof's pair Cauchy bound also ensures K>=S^2 for any such aggregate law.) To see the endpoint coefficient, when eta<z<ell-eta the high-high pair covers b and each high-low pair covers b with probability 1/2. Neither individual mark covers b. Consequently B(b)>=int_eta^(ell-eta) R_e(z)dz, whose iterated limit is int_0^ell S/sqrt(z)dz=2S sqrt(ell)=2/3. Thus B(b)>1/3 for sufficiently small parameters. The averaged pair-sum intensity has no atoms: high-high sums equal 2(ell+z) with z continuously distributed, and all other pair types include a low mark with a density. The averaged individual mark intensity weighted by conditional total rate has no atoms either (bounded rates and aggregate Lebesgue). This proves continuity of B on (0,infinity) and at zero with its right-limit convention.

The conditional means j_z>=ell*min_z R_e(z)>0, and their limit in distribution, first eta->0 then e->0, is

    J0=b S/sqrt(z)=2/(3r),  r=sqrt(z/ell) has density 3r^2 on (0,1).

Indeed the limiting reflected mean is b R_e(z); f_e tends in L1 to f_0, and for interior z the mean converges. The survival function of J0 is 1 up to 2/3 and (2/(3y))^3 for y>=2/3. For every y>0, it strictly exceeds (1-y)_+: for y<=2/3 the gap is y; for 2/3<=y<=3/4 the survival is >=(8/9)^3>1/3; for 3/4<=y<=1 it is >=8/27>1/4; beyond 1 it is positive. Its distribution is continuous. Hence on every fixed compact subinterval of (0,infinity) there is uniform positive margin, which persists for sufficiently small e,eta and a sufficiently small upward shift in y. We will use this for y in [y0,2]. The constants can be chosen without circularity: restrict e initially to a small interval so ell min R_e has a common lower bound j_*>0 (limit ell*b/3=1/3), and choose y0>0 sufficiently small depending only on j_*,b. Then choose e,eta small for the stated cost, endpoint and mean-margin properties. Weak convergence to the continuous limiting distribution gives uniform survival convergence.

## 2. First-row correction and aggregate quantile perturbation

Fix any D>22/9. Choose e,eta as in Section 1 so that D>7/3+K/b. Set B0=B(b)>1/3. Choose a bounded Lipschitz h on [0,b], uniformly slightly above

    h0(v)=1-D+v(b-v)-B(v).

More precisely take a sufficiently small sigma>0 and a piecewise-linear approximation so that sigma<=h(v)-h0(v)<=2sigma, with h(b)<0 and

    int_0^b h(v)dv < -b.

This is possible since B is continuous including the right-limit convention and

    int_0^b B(v)dv = -K,

by integrating the three indicators (all individual marks are <=b). Hence int h0 = b(4/3-D)+K < -b. Extend h constantly beyond b. For s=sqrt(t) sufficiently large define the aggregate tail

    T_s(v)=(b-v+h(v)/s)_+, v>=0.

It is continuous, strictly decreasing until it becomes zero, since h is Lipschitz, and has endpoint b+O(1/s) strictly below b. Its total mass T_s(0)=b+O(1/s). Let r_s^av be the atomless measure with this tail, and let Q_s be the increasing quantile map carrying uniform probability du/b on (0,b) to r_s^av/T_s(0). Uniform comparison of their distribution functions, using the strictly positive near-unit slope, gives sup_u |Q_s(u)-u|=O(1/s). Define the perturbed conditional measures

    r_{s,z} = (T_s(0)/b) (Q_s)_* r_z.

Their aggregate is exactly r_s^av. Conditional rates stay uniformly bounded, marks are <=b, and means j_{s,z}=int u r_{s,z}(du) converge uniformly in z to j_z, so retain a common positive lower bound (reduce j_* if necessary in its initial choice).

Let B_s(v) be the analogue of B(v) with r_{s,z}. The displacement of each mark is O(1/s), the uniform rate multiplier tends to one, and the original averaged pair-sum and rate-weighted individual mark measures have no atoms. Their distribution functions are uniformly continuous (finite measures supported on a compact interval). Thus

    sup_{v>0} |B_s(v)-B(v)| -> 0.                            (1)

For x>=0 let S_x be the sum of marks in the mixture of Poisson laws of intensity x r_{s,z}. Expanding the conditional Poisson series through exactly two jumps, the rate bound gives, uniformly in v>0 and 0<=x<=1,

    P(S_x>=v) >= x T_s(v)+x^2 B_s(v)-K0 x^3                 (2)

for a fixed finite K0. This follows by multiplying the one- and two-jump terms by exp(-x R), Taylor expanding with bounded remainder, and ignoring all nonnegative >=3 terms. No Taylor expansion at a discontinuity of a conditional threshold law is required.

## 3. Strategy, cost and required coverage

For sufficiently large integer t set s=sqrt(t),

    C_s=1+1/s^2-b/s^3+D/s^4.

Use original mark sizes u/(t s) with rate measure s r_{s,z}(du) per unit row mass p, and common deterministic excess drift d_s/t, where d_s=exp(-c0 s/4) for a positive constant c0 to be chosen in the large-row proof. Then

    t X_p = d_s p + S_x/s,  x=s p,
    E m = 1+(d_s+int_0^infty T_s(v)dv)/t.

All marks are <=1 for sufficiently large t. By Section 2, int T_s=1+s^(-1)int_0^b h(v)dv+O(s^(-2)): clipping modifies only a width O(1/s) endpoint interval with height O(1/s). Since int h<-b, the mean cost is <=C_s for sufficiently large s.

It remains to show all row penalties <=C_s t(1-p). For p<1 write t(1-p)=n+delta with n=ceil(t(1-p))-1 and 0<delta<=1; set v=s delta. As in A17, it suffices to prove

    P(t X_p>=delta) >= p-delta+(b/s-D/s^2)(1-p) = H.        (3)

This includes rows with integer remaining demand (delta=1). If H<=0 the assertion is automatic. Otherwise v<b+x for large s, and there is integer j>=1 with tp=j-delta, i.e.

    J=s x=j-v/s.                                           (4)

We treat small, intermediate and large x with constants independent of s and p. For sufficiently large s, H<=(b-v+x)/s-D/s^2 (subtract the nonnegative term (b/s-D/s^2)p).

## 4. Small row masses: 0<x<=epsilon

Choose epsilon>0 sufficiently small as detailed below. Ignore the nonnegative drift, and apply (2). For j=1, x=(1-v/s)/s and v<=b+1/s. Uniformly on this domain T_s(v)=b-v+O(1/s), and T_s(v)>=b-v+h(v)/s. Multiplying (2) by s and using (1) gives

    s P(S_x>=v) >= b-v+[h(v)-v(b-v)+B(v)]/s+o(1/s)
                  >= b-v+(1-D+sigma/2)/s.

For v<=b the second inequality uses h>=h0+sigma; for v slightly above b use continuity. On the other hand s H<=b-v+x-D/s<=b-v+(1-D)/s. Hence (3) for the first lattice row.

For j>=2 we have J>=2-(b+epsilon)/s. Fix a small kappa>0. If v<=b-kappa, write w=b-v>=kappa. By T_s>=w-O(1/s), bounded B_s and (2), choosing epsilon small enough and then s large enough yields P>=3 x w/4. Since J>=1.9 for large s, this is at least (w+x)/s (equivalent to (3/4-1/J)w>=1/s). Thus (3) in this region.

For the remaining small rows, v in [b-kappa,b+epsilon], choose kappa and epsilon sufficiently small for continuity of B and h at b. In (2), absorb the cubic term into x^2 to get

    P >= x (w+h(v)/s)_+ + B_* x^2,

where B_* can be chosen arbitrarily close below B0 by first choosing kappa,epsilon small then s large (using (1)), and h(v)>=h(b)-xi with arbitrarily small xi>0. Multiplying by s^2, the required upper bound on s^2 H is sw+J-D. The difference is at least

    B_* J^2 - J + D+h(v),

whether sw+h(v) is nonnegative or negative: in the first case the extra term is (J-1)(sw+h(v))>=0; in the second the required sw is <=-h(v). At J=2 and B_*=B0, h(v)=h0(b), this quadratic equals 3 B0-1>0. By choosing all perturbations small, it remains positive at J=2-o(1), with derivative 2 B_* J-1>0 throughout J>=2-o(1). This proves (3) uniformly for later lattice rows, including the truncated one-jump tail. The endpoint condition B0>1/3 is essential in this argument.

## 5. Intermediate and large row masses

All conditional means j_{s,z} are >=j_*>0 and rates bounded by R_max. Thus for some u0>0 the conditional intensity on marks >=u0 is bounded below by j_*/(2b): choose u0<=j_*/(2R_max), so smaller marks contribute at most j_*/2. For epsilon<=x<=L, with any fixed L, positivity of H implies v<b+L. A fixed sufficiently large number of marks >=u0 covers v, and its Poisson probability is bounded below uniformly by a positive constant using intensity >=epsilon*j_*/(2b). The RHS H is O(1/s) uniformly here. This proves (3) for large s.

For x>=L set y=v/x=delta/p. Positivity of H gives y<1+b/x<=2 once L is large. The required probability is P(d_s+S_x/x>=y). Conditionally the mean of S_x/x is j_{s,z}, and its variance is (int u^2 r_{s,z})/x<=K1/x for a constant K1.

For small y we use a uniform exponential bound. With theta=1/b and k=(1-exp(-theta*b))/b>0, the chord bound 1-exp(-theta*u)>=k*u on [0,b] implies

    P(S_x/x<y) <= exp(x(theta*y-k*j_*)).

Choose y0>0 so theta*y0<=k*j_*/2 and put c0=k*j_*/2>0 (the common lower bound j_* can be fixed before e,eta as in Section 1). For y<=y0 the bound is exp(-c0*x). If y<=d_s, deterministic drift already covers. Otherwise when p<=1/2, H<=1/2+b/s, and choose L so exp(-c0 L)<1/4. If p>=1/2, x>=s/2 and

    1-H=(1-p)(1-b/s+D/s^2)+p*y >= d_s/2.

Our drift d_s=exp(-c0*s/4) is larger than 2 exp(-c0*s/2) for sufficiently large s, so the failure probability is <=1-H. Thus (3) uniformly for small y, including p arbitrarily close to one.

For y in [y0,2], Section 1 and uniform convergence of j_{s,z} give fixed zeta,margin>0 such that

    P_z(j_{s,z}>=y+zeta) >= (1-y)_+ + margin

for all large s. To justify the shift at endpoint 2, use the continuous limiting survival on the slightly larger compact interval [y0,3] and take zeta small. Conditional Chebyshev gives P(S_x/x>=y)>=P_z(j_{s,z}>=y+zeta)-K1/(x zeta^2). Choose L large enough to keep the latter error below margin/2. Since H<=p(1-y)+b/s <=(1-y)_++b/s, (3) follows for sufficiently large s. The finite L is then used in the intermediate proof. The constants epsilon,L and the threshold for s depend on D and the chosen fixed mixture, not on p.

## 6. Conclusion and scope

The constructed mixture has mean cost <=C_s and expected penalty <=C_s t(1-p) simultaneously for every p, including p=1 (automatic) and p=0 (automatic). For any finite rational adversary, averaging its objective over this mixture proves its infimum <=C_s times the fractional denominator. A17's exact game yields G_t<=C_s. We used continuous latent and mark distributions only to establish existence in the exact game; rational finite approximation/rounding for fixed t and any strictly larger factor follows from that theorem.

Since D>22/9 was arbitrary, limsup t^2(G_t-1-1/t+b/t^(3/2))<=22/9. Together with the preceding all-law lower result this proves the claimed exact third-order expansion. The reflected high/low pairing is what saturates the unavoidable top-half pair overshoot: simply mixing rates on a common uniform mark distribution gives the weaker upper coefficient 5/2.

The companion SparseThirdUpper105.lean checks the endpoint quadratic, truncated-tail algebra, aggregate-cost identity and exact coefficient arithmetic under Lean 4.36.0-rc2 with standard axioms only. The probabilistic construction and asymptotic estimates are prose, not fully Lean-formalized. The sharp finite-t values, fourth-order behavior, two independent mathematical reviews and external priority remain open.
