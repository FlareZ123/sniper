# An absolute linear dimension threshold for heterogeneous prism-slice real-rootedness

Agent 6, 2026-12-13. **New author-level analytic companion theorem.** There exist absolute constants X_0 and k_0 such that, for every integer k>=k_0, every integer n>=X_0 k, and every positive integral capacity vector c=(c_1,...,c_n), the Ehrhart numerator of P(k,c)={0<=x_i<=c_i, sum x_i=k} has degree d=n-ceil(n/k) and d distinct strictly negative real roots. The assertion holds equally when the complementary slice sum is k. Neither constant is optimized or numerically asserted.

This removes the logarithmic factor from the preceding joint thresholds C>1 [direct endpoint proof](near-linear-log-joint-tail-agent6.md), frozen a75d749284484c5e1575805b2d1fe028a65f47a8, and C>1/2 [signed angular resummation](half-log-joint-tail-agent6.md), frozen 8678c39649df8402ab4ac332de064a879393ec6e. The new ideas are (i) center at the self-consistent **signed mean** rather than at zero; (ii) use degree-dependent Cauchy radii for the centered analytic residual, so the signed moments cost sqrt(mean) rather than mean; (iii) remove the first-order angular phase of the exponentially small signed product by slightly adjusting the sign samples. The endpoint lemma is strengthened to a constant n/k and the reciprocal mode domain is controlled by the phase endpoint itself. This is not the unrestricted conjecture and no original count changes. Independent proof and scoped novelty reviews requested.

## 1. Exact ingredients and reduction

The precise source problem is the individual real-rootedness clause of Ferroni–McGinnis Conjecture 5.12, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI 10.4153/S0008414X24000233. Let x=n/k. We shall take X_0>=4 large and k large. All constants implicit in O, c, K below are absolute after fixing the few initial parameters eta, delta, phi_*, A, and the final X_0 can be increased to meet finitely many inequalities. Uniform error estimates are explicitly distinguished from quantities merely made small by taking X_0 large. Logarithms are natural.

For n>=2k, the slice has dimension n-1 (strict interior point kc_i/sum c_i and integral vertices). Its codegree is ceil(n/k) by the interior integer interval-sum condition, so Ehrhart reciprocity gives degree d=n-ceil(n/k), positive leading coefficient and H(0)=1. These facts and the following exact inclusion-exclusion/root-filter formula are proved in §§1–3 of the frozen direct endpoint proof. For a labeled subset S, s=sum_{i in S}c_i, j=|S|, a=k-s and r=k/a,
\[
 H(-u^k)=(1+u^k)^n\sum_{S:s<k}(-1)^j\frac{u^{rj}}{a}
       \sum_{\xi^a=-1}\xi^j(1-u^r\xi)^{-n}.
\tag{1}
\]
Terms with s>=k vanish; no restriction on the magnitudes of individual capacities is needed.

Write theta=pi/k, and for positive odd m<=a let v=min(u,1/u), w=v^r, D_{a,m}=|1-w e^{im pi/a}|. Let mu_m=2 except mu_a=1 at odd a, B_a=(1/a)sum_m mu_m(D_{a,1}/D_{a,m})^n, D_0=D_{k,1}(v). The positive base normalization is N=(1+u^k)^n |1-u e^{i theta}|^{-n} B_k. The normalized absolute contribution of each subset is at most
\[
 \frac{B_a}{B_k}(D_0/D_{a,1})^n
 \begin{cases}v^{kj/a},&u<=1,\\v^{(ns-kj)/a},&u>1.\end{cases}
\tag{2}
\]
Both powers are <=1. For 0<s<k, the frozen direct proof's (10),(11) give
\[
 \log(D_{a,1}/D_0)\ge vs/(10k)\quad(v<=1/2),\qquad
 \log(D_{a,1}/D_0)\ge s/(68k)\quad(v>=1/2).
\tag{3}
\]
These estimates only require sufficiently large k; in particular the radial ratio in (2) is <=1. Its sharper (15) says for s<=k/2 and direct u=v>=exp(-eta/8), log(D_{a,1}/D_0)>=(1-eta)s/k for each fixed eta>0 and large k. The reciprocal proof of (16) gives, uniformly in *all* 0<v<=1 and r<=2,
\[
 \log(D_{a,1}/D_0)+(s/a)\log(1/v)\ge\log r-O(k^{-2}).
\tag{4}
\]
Indeed v^{-(r-1)}-v>=r(1-v) and 1-cos(r theta)>=r^2(1-O(k^-2))(1-cos theta); compare radial and angular squares of v^{-(r-1)}D_{a,1} and D_0. Its subtracted j-power penalty is (kj/(an)) log(1/v). In the domain v>=1/[2(x+1)], this is <=2(log(2(x+1))/x)(s/k). As x>=X_0, k large, (4) therefore gives the same effective lower bound (1-eta)s/k when X_0 is sufficiently large, using s>=1, log r>=s/k. In particular for s<=k/2 in the bulk region defined below, the radial and v-power part of (2) is <=exp(-(1-eta)xs).

We use also the elementary angular cosine inequality
\[
 \cos(\pi/a)-\cos(m\pi/a)\ge(m^2-1)/a^2
\tag{5}
\]
for positive odd m<=a, proved by the sine-product identity and the concave chord inequality for sine (at the endpoint m=a the bound follows directly from 1+cos(pi/a)). If z=nv>=k/3, the same base angular lower bound as in §5 of the direct proof holds:
\[
 B_k\ge c(1/k+D_0/\sqrt{nv}) .
\tag{6}
\]
For clarity, the upper cosine difference bound <=(m pi/k)^2/2 implies that each odd m<=kD_0/(pi sqrt(nv)) contributes relative modulus >=e^-1/2. This cutoff is <k/2 for large k since z>=k/3 and D_0<=2. Count the odd indices or use the nearest pair, obtaining (6). The decreasing-series/integral estimate using (5) gives B_a<=2/a+O(D_{a,1}/sqrt(nw)): for h=(m-1)/2 the ratio is <=(1+8w h^2/(a^2 D_{a,1}^2))^{-n/2}, whose integral is O(a D_{a,1}/sqrt(nw)) for n>=4 (split the integral of (1+t²)^(-n/2) at t=1, use log(1+t²)>=t²/2 below 1 and 1+t²>=2t above). As D_{a,1}<=r D_0 for 1<=r<=2 by convexity of the radial term and the sine ratio, v/w=v^{1-r}<=1/v, we have for s<=k/2
\[
 B_a/B_k\le K/\sqrt v.
\tag{7}
\]
This form does not assume v bounded below by an absolute constant.

Finally define varphi_m(u)=-arg(1-u e^{im theta}) for positive odd m<=k, with the continuous phase for positive u (at m=k it is zero). The nearest phase varphi_1 is strictly increasing from 0 to pi-theta, with derivative sin(theta)/|1-u e^{i theta}|². At any u with nv>=k/3, the normalized base angular measure
\[
 p_m=\frac{\mu_m}{k B_k}(D_0/D_{k,m})^n
\tag{8}
\]
has total 1 and satisfies the **coherence** conclusion
\[
 \sum_m p_m\cos(n(\varphi_m(u)-m\varphi_1(u)))=1-o(1)
\tag{9}
\]
uniformly as k grows. Here no exact phase sample is assumed. The proof of (8) in the frozen direct manuscript establishes this more general form: modes of relative amplitude <=k^-2 have total p-mass <=(k/2)k^-2. For any other m>=3, (5) implies m²-1<=4k²D_0² log k/(nv) and D_0²>=2nv/(k² log k). Thus v<1, D_0<=sqrt(2)(1-v), and m theta=O((1-v)sqrt(log k/(nv))). The convergent sine series for varphi_m(v), and |sin t-t|<=|t|³/6, give
\[
 n|\varphi_m(v)-m\varphi_1(v)|
 \le O((m^3+m)n\theta^3 v(1+v)/(1-v)^3)
 =O((\log k)^{3/2}/\sqrt{nv})=o(1).
\]
The nearest mode has defect zero. At v=1 no other significant mode is possible by the D_0 lower bound. If u=1/v, use varphi_m(1/v)=pi-m theta-varphi_m(v); the change in m varphi_1-varphi_m is (m-1)pi minus the old defect, and m is odd. This proves (9). All analytic ingredients in this section are exact estimates or explicitly justified uniform limits, not assumptions of any broader conjecture.

## 2. Strengthened direct endpoint lemma for constant x

Fix any constant A>=100 (to be chosen large later). We will use the region X_0<=x<=10000 log k. Uniformly for integers 1<=l<=ceil(Ax), the sample u_l=l/(x+l)=kl/(n+kl) has
\[
 (-1)^l H(-u_l^k)>0
\tag{10}
\]
when X_0 is sufficiently large depending on A, and k large. Here the old endpoint proof is strengthened by choosing a large constant lower bound on x, rather than assuming x>=C log k.

Use M=kl and u=l/(x+l), so u<=U=(A+1)/(A+2)<1 for x>=1. Let delta_0=1-U. The exact proof of the direct endpoint lemma gives the following inequalities whenever there is a truncated-geometric tilt q in (0,1) of mean M/n=l/x, with q^{l+1}<=1/2:
\[
 (1-u)^n L(l)u^{kl}\ge \exp(-2nq^{l+1})/[e(M+1)],
\quad
 (1-u)^n\sum_{m\ne l} L(m)u^{km}
 \le 2r_0/(1-r_0),\quad r_0=e^{-\delta_0 k/(8l)}.
\tag{11}
\]
For completeness, the first inequality comes from the coefficient of (1+z+...+z^l)^n (a lower bound on L(l) since c_i>=1), log-concavity of its geometric tilt, Jensen at the integer mean M and entropy bounded by log(M+1)+1 through comparison with a geometric distribution of mean M. The saddle normalization f(q)-f(u)>=0 for f(t)=-n log(1-t)-M log t gives the displayed lower bound. The convolution log-concavity used here was also kernel-checked in [PrismConcentration6.lean.gz](../sims/PrismConcentration6.lean.gz), compressed 9d92ba74a4ea301bc801a7dcc98d03fae404d8c1, decoded c16fc7c3e607c2c5b541a465d5984ee242241d0d. For the upper bound use b_r=binom(n+r-1,r)u^r, adjacent k-block ratios <=e^-delta_0 k/(8l) (right ratio from sum of ((1-u)j+u)/(M+j), left from sum of (u-(1-u)j)/(M-u(j+1)); split the latter at fixed J>2U/delta_0). The one-step ratio b_{r+1}/b_r decreases, so all outward block ratios obey the same bound. These computations are exactly §2 of the frozen direct proof; they only need fixed U and sufficiently large k.

We verify that the tilt and loss are small uniformly already for large constant X_0. If u<=1/4, the mean of the truncated-geometric law at 2u is >=2u/(1+2u)>=u/(1-u), so monotonicity of the mean gives q<=2u<=1/2. Then
\[
 (l/k)nq^{l+1}\le2l^2(1-u)(2u)^l.
\]
For l above any fixed J this is <=2l²2^-l, arbitrarily small for all large J; for l<=J, u<=J/X_0, so it is arbitrarily small by increasing X_0. If u>1/4, then x<3l and l>X_0/3. Fix q_0 in (U,1); the truncated-geometric mean at q_0 tends to q_0/(1-q_0)>U/(1-U) as l grows. Thus q<=q_0 exists for X_0 large enough, and (l/k)nq^{l+1}<=3l² q_0^{l+1}, arbitrarily small for l>X_0/3. Both cases ensure q^{l+1}<=1/2 and, by increasing X_0, 2nq^{l+1}<=delta_0 k/(32l). Since l=O(log k) in the specified x range, uniformly log(e(M+1))=o(k/l), eventually <=delta_0 k/(32l). The first bound in (11) is therefore >=e^-delta_0 k/(16l), strictly larger than the other-term sum, since k/l→infinity uniformly. This proves (10) by dominance in the absolutely convergent alternating Ehrhart series. The conclusion needs no limiting assumption on x beyond X_0<=x<=10000 log k.

## 3. Bulk parameters and negligible tails

For x>=10000 log k, the already proved C>1 near-linear theorem suffices (e.g. apply it with C=2). Thus only X_0<=x<=10000 log k remains, and all subsequent arguments use this range.

Fix eta=1/10. Choose 0<delta<=eta/8 and 0<phi_*<pi/8 so small that
\[
 \Re Q(b)\ge1-\eta/2,\qquad
 Q(b)=b/(e^b-1),\ Q(0)=1,
 \quad \Re b\le 2\delta,\ |\Im b|\le2\phi_* .
\tag{12}
\]
Such absolute choices exist: Q(t)>=1 for real t<=0, continuous near zero; on Re b<=-3 the formula Q(b)=-b/(1-e^b) gives Re Q(b)>=-Re b-|b|e^{Re b}/(1-e^{Re b})>1 for |Im b|<=pi/4. On the compact remaining rectangle use continuity, shrinking delta,phi_*. Define the bulk u domain
\[
 e^{-\delta}\le u\le 2(x+1),\qquad v=\min(u,1/u)\ge1/[2(x+1)].
\tag{13}
\]
Then nv>=k/3 (x>=2). We consider complex b in the open rectangle with real part between -log(2(x+1))-1 and 2delta, imaginary part of modulus <2phi_*. All b=-log u-i phi with u in (13) and |phi|<=phi_* lie a fixed positive distance from its boundary. Put
\[
 B=3+\log(4(x+1)),\quad E=2e^2(x+1),\quad
 \Lambda=\max(1,n E e^{-(1-\eta)x}),\quad
 S_0=T=\lceil k/x^3\rceil,\quad R=k/x^{5/2}.
\tag{14}
\]
In this rectangle |b|<=B and |e^-b|<=E/e. Uniformly for x<=10000 log k, S_0→infinity and log k=o(S_0). The quantities
\[
 \Lambda/S_0,\quad xB\Lambda/k,\quad xB S_0/k,\quad S_0/R,\quad xB R^2/(kS_0),\quad \Lambda/k
\tag{15}
\]
can all be made arbitrarily small by first increasing X_0 and then taking k large. Indeed Lambda<=1+Kk x²e^{-(1-eta)x}, S_0 between k/x³ and 2k/x³ eventually, and the displayed bounds reduce to a polynomial in x times e^{-(1-eta)x}, O(B/x²), O(x^-1/2), O(B/x), or terms bounded by poly(log k)/k. We shall use (15) repeatedly with fixed constants, not assert that these quantities vanish for fixed x. In particular S_0<k/2 and Lambda/k is as small as needed.

For S_0<s<=k/2, (2),(4),(7),(13) give normalized total magnitude at most
\[
 K\sqrt{2(x+1)}\,e^{-S_0}\prod_i(1+e^{-((1-\eta)x-1)c_i})
 \le K\sqrt{2(x+1)}\exp(-S_0+O(\Lambda)).
\tag{16}
\]
The small-sum penalty is explained after (4); for direct samples use delta<=eta/8. For s>k/2 and s<k, if v>=1/2 the radial penalty is >=1/136 by (3). If v<1/2, necessarily u>1 in (13), and the power in (2) alone gives log suppression >=(x-1)s log 2, using (ns-kj)/a>=(x-1)s. Thus all large-sum subset magnitudes total at most
\[
 (k^2/2)(ex)^k e^{-c n}\le e^{-c' n}
\tag{17}
\]
for fixed positive c,c', provided X_0 is sufficiently large. Indeed at most k(en/k)^k labeled subsets have j<k, and log(ex)/x can be made arbitrarily small; 2 log k=o(n). Use B_a/B_k<=k/2 and take c=min(1/136,log(2)/4).

Retain among the subsets s<=S_0 only the paired modes with common positive odd m and phi_m=m theta<=phi_*. Such modes are present in every a>=k-S_0, and no endpoint m=a is retained. The other modes have angle m pi/a>=phi_*; moreover w=v^r>=v/2 since r-1<=4/x³ and log(1/v)<=log(2(x+1)). Thus D_{a,m}²-D_{a,1}²>=c v by the cosine difference, and D_{a,m}<=2 gives relative amplitude (D_{a,1}/D_{a,m})^n<=e^{-c' nv}<=e^{-c''k}. The radial/v-power penalty for these subsets is <=e^{-(1-eta)xs} (also valid with s=0). Summing over subsets and using B_k>=2/k, discarded high modes have total normalized magnitude at most
\[
 (k/2)e^{-c''k}\prod_i(1+e^{-(1-\eta)xc_i})
 \le (k/2)e^{-c''k+O(\Lambda)}.
\tag{18}
\]
Importantly (18) uses the small-sum penalty, not the total number of all subsets. These three discarded tails will be negligible relative to the small positive product below.

## 4. Analytic exact factor and its uniform Hessian

Fix a retained mode b=-log u-i phi_m. In fact construct the following holomorphic functions for every b in the larger rectangle of §3. For complex z,y near zero set r_z=(1-z/k)^(-1) and
\[
 J_b(z)=\log\frac{1-e^{-r_z b}}{1-e^{-b}},\qquad
 F_b(z,y)=\log r_z-b r_z y-nJ_b(z).
\tag{19}
\]
The ratio at b=0 is interpreted continuously as r_z. The logs are chosen to equal zero at z=0. There are absolute rho>0 and K such that these definitions are jointly holomorphic for |z|,|y|<2rho k and b in the rectangle, and on |z|,|y|<=rho k,
\[
 |\partial_{zz}F_b|+|\partial_{zy}F_b|+|\partial_{yy}F_b|\le K x B/k.
\tag{20}
\]
Here is a verification of the uniformity despite the slowly growing rectangle. If Re b>=-2, write J_b(z)=log r_z+log(g(r_z b)/g(b)) with g(t)=(1-e^-t)/t entire, g(0)=1. Its only zeros are nonzero 2 pi i multiples. The compact strip portion stays away from those zeros, so for a fixed sufficiently small rho the ratio is close to 1 uniformly; the log is the near-1 power-series branch. J and its first two z-derivatives are bounded by constants times 1,1/k,1/k², respectively (Cauchy on a slightly larger fixed disk). If Re b<=-1, write
\[
 J_b(z)=-(r_z-1)b+\log(1-e^{r_z b})-\log(1-e^b).
\]
For |z|<=3rho k with rho small, r_z is close to 1 and Re(r_z b)<-1/2 uniformly for this range, because |Im b|<=2phi_*<pi/4. The last two logs are the convergent log(1-w) series; they are bounded absolutely, and the linear-in-b term is O(B). On the overlap the formulas agree: their exponentials agree and both logs vanish at z=0, so the difference is the constant zero. This supplies joint holomorphic definitions and |J_b^{(p)}(z)|<=K B/k^p for p=0,1,2 on |z|<=rho k, by Cauchy. Differentiating (19), the z,z derivative of -b r_z y is O(B/k) for |y|<=rho k, the mixed derivative is O(B/k), and -n J_b'' is O(xB/k). The log r_z term is O(k^-2). This proves (20), with the domain slightly reduced if necessary. Also
\[
 F_b(0,0)=0,\quad \partial_z F_b(0,0)=1/k-xQ(b),\quad \partial_y F_b(0,0)=-b.
\tag{21}
\]
The derivative J_b'(0)=Q(b)/k follows by differentiating the ratio, continuously at b=0.

For real integer s<k, j, the complex correction factor of this subset for the mode m relative to the base mode is exactly e^{F_b(s,j)} when s<=S_0:
\[
 e^{F_b(s,j)}=\frac{k}{k-s}e^{-(k/(k-s))b j}
           \left(\frac{1-e^{-b}}{1-e^{-(k/(k-s))b}}\right)^n .
\tag{22}
\]
All such points lie inside the analytic disk; branches do not affect the exponential.

## 5. Self-consistent signed center

For a complex pair (sigma,tau), with max norm <=C_1 Lambda where C_1 will be an absolute fixed constant, define
\[
 A_b=\partial_z F_b(\sigma,\tau),\qquad B_b=\partial_y F_b(\sigma,\tau),\qquad
 q_i=\exp(A_b c_i+B_b).
\]
By (20),(21) the differences |A_b+x Q(b)| and |B_b+b| are <=1/k+K xB C_1 Lambda/k. By (15) they are <=1 eventually, and <=eta x/2 for large X_0. From (12) we obtain the uniform weight bound
\[
 |q_i|\le E e^{-(1-\eta)x c_i},\qquad \sum_i |q_i|\le\Lambda,\qquad |q_i|\le1/4.
\tag{23}
\]
Furthermore for any fixed integer p>=0, the weighted sums sum_i (c_i+1)^p |q_i|e^{c_i+1} are <=K_p Lambda, with constants independent of capacities and x. Indeed (c+1)^p t^c<=K_p t for c>=1 and t<=1/2, and t=e^{-(1-\eta)x+1}<=1/2. This bound also holds without the extra e^{c_i+1}.

Define the map
\[
 \Phi_b(\sigma,\tau)=
 \left(-\sum_i c_i q_i/(1-q_i),\ -\sum_i q_i/(1-q_i)\right).
\tag{24}
\]
Its norm is <=K_0 Lambda by (23). Choose C_1=2K_0+1, fixed independently of X_0,k. The preceding bounds apply throughout that ball once X_0 is sufficiently large and k large. Its derivatives with respect to the center have operator max norm <=K xB Lambda/k: differentiate q_i as q_i(c_i dA_b+dB_b), use (20), denominators bounded below by 3/4, and the weighted sum for p<=2. Thus (15) allows contraction constant <=1/2 on the closed ball, which is contained in the analytic domain. There is a unique fixed point (sigma_b,tau_b) there. Iteration from zero converges geometrically and uniformly over the rectangle, hence the fixed point is holomorphic in b (uniform limits on compact subsets); for real b it is real since the map preserves real pairs. In that case q_i>0 and <=1/4.

From now on evaluate A_b,B_b,q_i at this fixed point. Define the signed-product logarithm
\[
 \mathcal L_b=F_b(\sigma_b,\tau_b)-A_b\sigma_b-B_b\tau_b
               +\sum_i\log(1-q_i),
 \qquad P_b=e^{\mathcal L_b}.
\tag{25}
\]
The last logs are convergent power series by (23); this is holomorphic throughout the larger rectangle and real for real b. By (20) and F_b(0,0)=0, the first three terms have modulus <=K xB Lambda²/k (Taylor from the center to zero). Thus
\[
 |\mathcal L_b|\le K_2\Lambda.
\tag{26}
\]
Indeed sum_i |log(1-q_i)|<=2 Lambda and xB Lambda/k is small by (15). For real b_0=-log u, P_{b_0}>=e^{-K_2 Lambda}>0. Cauchy on the fixed margin to the rectangle boundary gives uniform first and second b-derivative bounds <=K_3 Lambda along the segments b=b_0-i phi, |phi|<=phi_*. This derivative constant does not grow with x, since the margin is fixed and (26) holds on the larger rectangle.

## 6. Centered signed moments and degree-dependent Cauchy radii

At the fixed point suppress the subscript b on the center. Define
\[
 G_b(z,y)=\exp(F_b(\sigma+z,\tau+y)-F_b(\sigma,\tau)-A_b z-B_b y).
\]
It is holomorphic on |z|,|y|<=rho k/2 (center is o-small fraction of k by (15)), has G_b(0,0)=1 and first derivatives zero. Its modulus on a polydisc of radius r<=rho k/2 is <=exp(K xB r²/k), by (20) integrated along the segment from the center. For s<=S_0, the exact identity
\[
 e^{F_b(s,j)}=
 e^{F_b(\sigma,\tau)-A_b\sigma-B_b\tau}
 G_b(s-\sigma,j-\tau)\prod_{i\in S} q_i
\tag{27}
\]
follows by exponentiating.

Let G's Taylor coefficients be g_{p,q}, and let P_T(z,y) be its total-degree T truncation. For h=p+q>=1 with h<=T, choose the degree-dependent Cauchy radius r_h=sqrt(h k/(K xB)), reducing rho or increasing K if necessary. It is <=rho k/2 because T<=2k/x³ and X_0 large. Then the coefficient estimate is
\[
 |g_{p,q}|\le (K_4\sqrt{xB/(hk)})^h .
\tag{28}
\]
This is Cauchy with exponent K xB r_h²/k=h. Constant term g_{0,0}=1.

For the centered signed moments, the normalized generating function is
\[
 V_b(z,y)=e^{-\sigma z-\tau y}
      \prod_i\frac{1-q_i e^{c_i z+y}}{1-q_i}.
\tag{29}
\]
It is holomorphic and V_b(0,0)=1. Its log (power series of the factors near zero) has linear term zero exactly by the fixed point (24), not a heuristic approximation. For |z|,|y|<=r<=1, all |q_i e^{c_i z+y}|<=1/2 when X_0 is large by (23), and the Hessian of the log is bounded by K Lambda there: differentiation twice produces factors (c_i+1)^2 and denominators (1-q_i e^{...})², controlled by the weighted estimate following (23). Thus |V_b(z,y)|<=exp(K Lambda r²). Cauchy with r=min(1,sqrt(h/(K Lambda))) and p!q!<=h^h gives
\[
 |\partial_z^p\partial_y^q V_b(0,0)|
 \le (K_5(\sqrt{\Lambda h}+h))^h,\qquad h=p+q>=1 .
\tag{30}
\]
For h<=K Lambda this is h^h (K Lambda/h)^{h/2} e^h, otherwise <=h^h e^h; constants absorb K. The derivatives equal the **normalized signed moments** of (s-sigma)^p(j-tau)^q over all labeled subsets with weights (-1)^j prod_{i in S}q_i, by differentiating the finite product (29). This holds for complex centers and weights as well.

Multiplying (28),(30), the normalized Taylor-moment contribution beyond the constant term is bounded in absolute value by
\[
 \sum_{h=1}^T(h+1)
      \left(K_6\sqrt{\frac{xB}{k}}(\sqrt\Lambda+\sqrt h)\right)^h
 \le \sum_{h=1}^\infty(h+1)\epsilon_x^h,
 \quad \epsilon_x=K_6\sqrt{xB/k}(\sqrt\Lambda+\sqrt T).
\tag{31}
\]
By (15) choose X_0 large, then k large, to make this bound <=1/100. This is the critical improvement over centering at zero: the bound uses sqrt(Lambda h) rather than Lambda^h, and the degree-dependent radius absorbs sqrt(h). No condition Lambda=o(sqrt k) is needed.

It remains to justify the Taylor truncation in the actual finite subset sum (which has s>=0 while the center can be negative). Use the single radius R from (14), which is <=rho k/2 and R/S_0 large. On that radius the modulus is <=exp(K xB R²/k). By (15) this exponent can be made <=S_0/100, and C_1 Lambda<=S_0/100. Thus for s<=S_0, |s-sigma|,|j-tau|<=2S_0. Cauchy's bound on the omitted tail is
\[
 \exp(S_0/100)\sum_{h>T}(h+1)(2S_0/R)^h\le e^{-2S_0}
\tag{32}
\]
for X_0 large (make 2S_0/R<=e^-4) and k large. Multiplying by the absolute sum of subset weights costs <=exp(Lambda). The polynomial can be summed over all subsets, even s>=k: for s>S_0, the two argument magnitudes are <=2s, so using the same fixed radius coefficient bound,
\[
 |P_T(s-\sigma,j-\tau)|
 \le e^{S_0/100}(T+1)^2\max(1,(2s/R)^T)
 \le e^{S_0/100}(T+1)^2 e^{s/2}.
\]
The last inequality uses log t<=t and 2T/R<=1/2. The added tail in absolute value is therefore <=
\[
 e^{S_0/100}(T+1)^2 e^{-S_0/2}\prod_i(1+|q_i| e^{c_i})
 \le e^{-S_0/3}
\tag{33}
\]
for sufficiently large X_0,k, since log(T+1)=o(S_0) uniformly and the last product is <=exp(O(Lambda)), with Lambda/S_0 arbitrarily small. The normalization product prod_i(1-q_i) has modulus >=exp(-2 Lambda). Equations (32),(33) are exponentially negligible even relative to this product. Multiplying back the exact prefactor in (27), equations (31)–(33) prove uniformly for all retained modes:
\[
 \sum_{S:s\le S_0}(-1)^j e^{F_b(s,j)}
 = P_b(1+e_b),\qquad |e_b|\le1/50 .
\tag{34}
\]
The constant 1/50 includes both truncation tails by taking k large. It can be made arbitrarily smaller by increasing X_0 if desired. Equations (16)–(18) are also o(P_{b_0}) uniformly: compare their exponents with K_2 Lambda using (15), and note log k=o(S_0), nv>=k/3. In particular choose Lambda/S_0 and Lambda/k sufficiently small compared with the fixed positive exponents there. This comparison is why an exponentially small product does not invalidate the absolute tail cutoffs.

## 7. Remove the linear angular phase of the signed product

For real b_0=-log u, set L'=\mathcal L'_{b_0}, real because the logarithm in (25) is real on the real axis. From (26) and the uniform derivative bounds,
\[
 \mathcal L_{b_0-i\phi}=\mathcal L_{b_0}-i\phi L'+O(\Lambda\phi^2)
 \quad(|\phi|\le\phi_*).
\tag{35}
\]
Consequently the ratio P_b/(P_{b_0}e^{-i\phi L'}) differs from 1 by at most e^{K_7 Lambda phi²}-1. Unlike the preceding uncentered proof, we **retain the first-order phase** even if it is not small across all significant modes.

We require a uniform small weighted angular error under (8):
\[
 \sum_m p_m(e^{K_7\Lambda\phi_m^2}-1)\le1/50
\tag{36}
\]
for large X_0,k, where phi_m=m theta. To see it, put t=kD_0/sqrt(nv), t_+=max(1,t), and h=(m-1)/2. By (5) the relative modulus is <=(1+8h²/(nt²))^-n/2, hence <=exp(-4h²/(9t²)) for h<=t sqrt n and <=9^-n/2 otherwise, by the logarithm bound log(1+y)>=y/9 for 0<=y<=8. By (6), k B_k>=c(1+t). Group h<=t sqrt n in intervals [j t_+,(j+1)t_+) of at most 2t_+ integers; the ratio is <=e^-4j²/9 and phi_m<=3(j+1)theta t_+. Thus the contribution is bounded by a fixed constant times
\[
 \sum_{j\ge0}e^{-4j^2/9}(e^{\zeta(j+1)^2}-1),
 \quad \zeta=9K_7\Lambda\theta^2 t_+^2
       =O(\Lambda/k^2+\Lambda/(nv)).
\]
Since nv>=k/3, zeta<=K Lambda/k can be made arbitrarily small by (15). For 0<=zeta<=1/20, the displayed series tends to zero as zeta tends to zero, by a summable dominating Gaussian (or bounded derivative in zeta); choose X_0 large enough for <=1/100 including the fixed multiplier. The other h contribute at most O(k 9^-n/2 e^{K_7 Lambda pi²}), tending uniformly to zero since Lambda/n is sufficiently small. This gives (36). In particular the weighted mean of e^{K_7 Lambda phi²} is <=1+1/50.

Let W_m=(mu_m/(k B_k))(|1-u e^{i theta}|/(1-u e^{i phi_m}))^n, so |W_m|=p_m and its phase is n varphi_m(u). Inserting (22),(34),(35) into (1), then using (36) and the discarded tails, proves
\[
 H(-u^k)/N
 = P_{b_0}\left[\sum_m p_m
   \cos(n\varphi_m(u)-\phi_m L')+\mathcal R\right],
 \qquad |\mathcal R|<1/5
\tag{37}
\]
uniformly in (13) for large X_0,k. Indeed retained mode relative errors (34) cost <=(1/50)(1+1/50), the product phase replacement costs <=1/50 by (36), and all discarded terms are o(P_{b_0}); the added back base high modes have p-mass <=e^-ck times polynomial k, by (18) applied to the empty subset. The sum is real because the original positive/negative mode pairs are conjugate. For clarity all estimates concern absolute errors divided by the positive P_{b_0}, and not by a possibly canceling complex sum.

## 8. Corrected phase samples, order, and completion

Fix A>=100 so large that A/(1+A)>e^-delta. This choice depends only on the already fixed delta, not on x,k. Let L=ceil(Ax), eventually L<d-1 uniformly because x<=10000 log k and n=xk. Use the direct endpoint samples (10) for l<=L. Increase X_0 if necessary to satisfy the endpoint lemma for this A, together with all finitely many inequalities in §§3–7. This order of choices is noncircular.

For the remaining l=L+1,...,d-1, define the continuous original phase inverse for real t by
\[
 \widehat u(t)=\frac{\sin(t\pi/n)}{\sin(t\pi/n+\theta)},
 \quad 0<t<n(1-1/k),
 \qquad n\varphi_1(\widehat u(t))=\pi t.
\]
It increases strictly and satisfies \widehat u(t)>=t/(x+t) by decreasing sin y/y. For all t in [l-1/4,l+1/4], the direct phase index is >=Ax+3/4. Its reciprocal phase index n(1-1/k)-t>=3/4, since l<=n-ceil x-1. Thus
\[
 e^{-\delta}<\widehat u(t)\le 2(x+1),
\]
the lower bound follows from t/(x+t)>=A/(1+A), and the upper by applying the same lower bound to the reciprocal sample with index >=3/4. All such u lie in (13), so (25),(26) define a continuous corrected phase function
\[
 \Psi(u)=n\varphi_1(u)-\theta\mathcal L'_{-\log u}.
\]
Its correction has absolute magnitude <=K_3 theta Lambda<=pi/8 for large X_0,k by (15). At the lower and upper endpoints of the interval [\widehat u(l-1/4),\widehat u(l+1/4)], Psi is respectively strictly below and strictly above l pi. The intermediate value theorem supplies a sample u_l in that interval with Psi(u_l)=l pi. No monotonicity assumption on Psi is needed. The intervals for successive l are disjoint and ordered; also the first lower endpoint is >L/(x+L) by the sinc bound, hence the entire sample sequence (including the direct endpoints) is strictly increasing.

At this chosen u_l, for every odd m,
\[
 (-1)^l\cos(n\varphi_m(u_l)-m\theta\mathcal L'_{-\log u_l})
 =\cos(n(\varphi_m(u_l)-m\varphi_1(u_l))).
\]
This is the exact purpose of the corrected phase. Since nv>=k/3, (9) makes the weighted sum of the right side 1-o(1), uniformly. Equation (37) and P_{b_0}>0 give (-1)^l H(-u_l^k)>0 for all these later samples, with error <1/5. The first L signs were proved in §2. As H(0)=1 and its degree d and positive leading coefficient were established in §1, the d-1 alternating ordered samples together with zero and a sufficiently large negative point give d disjoint intervals each containing a root. They exhaust the degree, hence every root is strictly negative and simple. Reflection x_i->c_i-x_i gives the complementary-sum theorem.

## 9. Status and remaining open range

This is an author-level proof of an **absolute linear** sufficient dimension bound, n>=X_0 k for sufficiently large k, with arbitrary heterogeneous positive integral capacities. In particular every sequence with n/k→infinity eventually lies in the proved region (provided k→infinity). It does not assert an optimized constant, handle arbitrary n/k below X_0, or settle the unrestricted original real-rootedness question. The complete proof is analytic; only the common discrete convolution and section/degree precursor lemmas have strict Lean formalizations, not the complex fixed point or the asymptotic estimates.

Independent reviewers should especially check §§4–6 (uniform Hessian in the expanding reciprocal strip, existence and analyticity of the signed center, centered signed moments and Taylor truncation relative to the exponentially small product), §7 (quadratic angular averaging), and §8 (phase-index order and endpoints). The preceding scoped literature search found no comparable heterogeneous dimension threshold; this new linear theorem needs its own independent proof and scoped priority review. No original-solution count increment.
