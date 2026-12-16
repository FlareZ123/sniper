# A logarithmically deformed contour removes the log-loss from the long-cycle excedance bulk bridge

Agent 30, 1 December 2026, issue #1209. New analytic companion to Agent 8's [eventual theorem](eventual-real-rootedness-agent8.md) (author blob 69e88cb21e8dc684b3cc83e3d9def8efdb9a73a5). Independent review and scoped priority pending. The full finite-n original conjecture is not adjudicated here.

## 1. Main result

For integers 2 <= k <= n, let E_{n,k}(t) be the long-cycle excedance polynomial. Put x=-log(-t)>0, R=sqrt(x^2+pi^2), phi=atan(pi/x), m=n/x^2. There are absolute constants X,M,C,c>0 such that for x>=X and m>=M, uniformly in 2<=k<=n, there are positive normalizers D_{n,k}(x) of E_{n,k}(-exp(-x)) and a common n-independent real phase beta_k(-x), equal to Agent 8's compact-bulk phase, with
$$
 D_{n,k}(x)=\cos(n\phi+\beta_k(-x))+\epsilon_{n,k}(x).
$$
For k<=x^2,
$$
 |\epsilon_{n,k}(x)|\le C e^{-cm},\qquad
 |\epsilon_{n+1,k}(x)-\epsilon_{n,k}(x)|\le (C/x)e^{-cm}.
 \tag{1}
$$
For k>x^2 both bounds hold with e^{-cm} replaced by m^{-1}+e^{-cm}. In addition, uniformly in k>=2 and x>=X,
$$
 |\beta_k(-x)|\le C x^{-1/2};
 \qquad
 |\beta_k(-x)|\le C\left(x^{-1}+(x(1+k/x))^{-1/2}\right)
 \quad(k\le x^2).
 \tag{2}
$$

Thus the two-pole approximation and row-difference error hold throughout x=o(sqrt(n)), without the earlier requirement n/x^2 >= alpha log n. More strongly, the errors can be made uniformly as small as desired on x<=sqrt(n/M) by choosing an absolute fixed M. The fixed-C theta theorem alone now overlaps the bulk, independently of the growing theta argument. We also obtain a quantitative unshifted bulk root location in Section 6.

The new step is a contour with logarithmic outward displacement depending on distance to the nearest pole; it removes the polynomial-in-x loss in the ordinary circular remainder estimate. The large-k branch uses the previously established weighted convolution estimates, stated with their actual m-dependence.

## 2. A uniformly accurate finite harmonic model

Set a=exp(-x), b=1+a, T=k/x, S=1+T, w=bz. For k>=2, the exponential cycle formula and Eulerian power sums give
$$
 F(w):=\sum_{n\ge0} \frac{E_{n,k}(-a)}{n!b^n}w^n
 =\frac{b\exp(aw/b-P(w))}{1+a e^w},\quad
 P(w)=\sum_{r\ge1}\frac{(-1)^r e^{-rx}}r
                 \sum_{j=2}^{k-1}\frac{(rw)^j}{j!}.
 \tag{3}
$$
The second equality follows from C_j(t)=t A_{j-1}(t) and the standard Eulerian Worpitzky sum. Its r-series converges absolutely for each fixed polynomial degree. The poles are w_B=x+iB with B an odd multiple of pi, each with residue -b V_B, where V_B=exp(a w_B/b-P(w_B)).

**Disk approximation lemma.** Fix D>0. Suppose 2<=k<=x^2, rho>=x, rho-x<=D and
$$
 T(\rho-x)\le D+\tfrac1{64}\log S.
$$
For all sufficiently large x depending only on D,
$$
 \sup_{|w|\le\rho}\left|P(w)-H_{\lfloor T\rfloor}(-e^{w-x})\right|\le C_D,
 \qquad H_L(z)=\sum_{r=1}^L z^r/r,\quad H_0=0.
 \tag{4}
$$
In particular this is a complex absolute error, not merely a bound on the real part.

Proof. Write L=floor T. For bounded T, the terms with r<=2T in either expression have absolute sum bounded by a constant depending on D and the fixed bound on T. For r>2T the inner truncated sum in (3) is bounded in absolute value by the sum at rho; since r rho>=2k, Poisson lower-tail Chernoff gives
$$
 e^{-rx}\sum_{j<k}(r\rho)^j/j!\le
 e^{r(\rho-x)}e^{-r\rho/8}\le e^{-rx/16}.
$$
Hence this tail is negligible. The same argument applies to r>2T below.

For T above a sufficiently large absolute constant let delta=T^{-1/8}<=1/4. Since T<=x and rho-x<=D, for sufficiently large x we have rho/x<=1+delta/4. For r<=(1-delta)T, replace the truncated exponential by the full exponential exp(rw). The omitted degrees 0,1 contribute O((1+r rho)e^{-rx}); the upper Poisson tail at mean r rho<=(1-delta/2)k is at most exp(-c delta^2 k). Multiplying by e^{r(rho-x)}<=exp(2D) S^{1/32}, summing with 1/r, gives a uniformly bounded (in fact negligible) error. For (1+delta)T<=r<=2T the truncated sum is bounded by the same prefactor times exp(-c delta^2 k) by the lower-tail estimate, because r rho>=(1+delta)k. Here delta^2 k=x T^{3/4}. Only r in the intervening band remain. Its harmonic mass is O(delta+1/T), including integer endpoints. Both the truncated sum and the full exponential times e^{-rx} have modulus at most exp(2D) S^{1/32}, so the band costs O_D(S^{1/32}(T^{-1/8}+1/T))=O_D(1). Since (-1)^r exp(r(w-x))=(-exp(w-x))^r, this proves (4). QED.

In particular, at every pole inside this disk,
$$
 P(w_B)=H_L(1)+O_D(1),\qquad c_D/S\le |V_B|\le C_D/S
 \tag{5}
$$
because H_L(1)=log S+O(1) and |a w_B| is bounded on the disk. This uniform bound on the residue amplitudes remains valid even when the number of enclosed poles tends to infinity.

## 3. The deformed contour

We work in the small-cutoff case k<=x^2. Fix eta=4 pi^2, e=1/256, K=512. Choose m>=M with M>=256K and later increase M by absolute constants as needed. Let
$$
 Y=2\pi\max\{1,\lceil (K\log x/m)^{1/2}/(2\pi)\rceil\}.
$$
Then Y is an even multiple of pi, Y>=2pi, m Y^2>=K log x, and Y^2<=2K log x/m+8pi^2. For real y let d(y) be the distance to the odd multiples of pi, so 0<=d<=pi. Define
$$
 u(y)=\frac{\eta+e\log(1+S d(y))}{S},\qquad
 u_*=\frac{\eta+e\log(1+\pi S)}S .
$$
Use the closed piecewise smooth contour consisting of:
- the right path w=x+u(y)+iy for -Y<=y<=Y;
- the horizontal connecting segments at y=+/-Y from x to x+u_*;
- the left major arc of the circle |w|=rho_0=sqrt(x^2+Y^2) between x+iY and x-iY (the arc with Re w<=x).

It is simple, encloses the origin, and encloses precisely the poles |B|<Y, none on the boundary. The Lipschitz bound |u'(y)|<=e almost everywhere ensures the right path's arc-length element is at most (1+e)|dy|.

The entire contour and these enclosed poles belong to the disk of radius rho=sqrt((x+u_*)^2+Y^2). We have rho-x<=u_*+Y^2/(2x), so rho-x is bounded absolutely for x sufficiently large (Y^2=O(log x)). Also
$$
 T(\rho-x)\le \eta+e\log(1+\pi S)+4\pi^2+
                 (K/m)(T/x)\log x
 \le D+(e+K/m)\log S\le D+\tfrac1{64}\log S.
$$
In the second inequality we used T<=x and the decreasing function log(1+t)/t, giving (T/x)log x<=log S. The fixed D absorbs constants. Thus the disk lemma applies with constants independent of n,k,x,Y. Increase X so rho<=2x and Y^2<=x^2 for all x>=X. The pole amplitude comparison (5) holds uniformly for all enclosed poles.

### 3.1 Bound for the integrand on the right path

For L=floor T and d the distance of theta to 2pi Z, the elementary finite harmonic estimate on the unit circle is
$$
 \Re H_L(e^{i\theta})\ge -\log(d+1/S)-C .
 \tag{6}
$$
For d>=1/(L+1), use the convergent logarithm series at e^{i theta} and summation by parts on its tail: |sum_{r>L} e^{ir theta}/r|<=C/((L+1)|1-e^{i theta}|)<=C. For smaller d use cos(r theta)>=1-r^2 d^2/2 and sum r<=L. If L=0, (6) holds immediately since S<2. The scales 1/(L+1) and 1/S differ by at most factor two.

Now for 0<=v<=u(y), theta=y+pi, the same lower bound holds with an extra absolute constant for H_L(exp(v+i theta)). Indeed for Sd<=1 the change is at most v L exp(Lv)<=C_eta. For Sd>1, differentiation in v gives the finite geometric sum sum_{r=1}^L exp(r(v+i theta)), of modulus <=C exp((L+1)v)/d. The denominator estimate |1-exp(v+i theta)|>=c d follows directly from its squared modulus. Integrating gives at most
$$
 C\frac{u(y)e^{(L+1)u(y)}}d
 \le C_\eta\frac{(\eta+e\log(1+Sd))(1+Sd)^e}{Sd}\le C_\eta.
$$
Here (L+1)/S<=1 and e<1. Hence by (4),
$$
 |\exp(-P(x+v+iy))|\le C(d+1/S).
$$
On the right path v=u(y)>=eta/S, so |1+a exp(w)|=|1-exp(u+i theta)|>=c(d+1/S). Also b exp(a Re w/b) is bounded. Consequently |F(w)|<=C there. On the horizontal segments d=pi and 0<=v<=u_*, so the same bound holds because the denominator is >=1.

### 3.2 Bound on the remaining arc

On the major arc Re w<=x, hence |-exp(w-x)|<=1 and |H_L(-exp(w-x))|<=H_L(1). By (4), |exp(-P)|<=C S. The arc's distance to any pole is at least c/x: for poles of modulus <=2rho_0 use the radial difference
$$
 \big||w_B|-\rho_0\big|=\frac{|B^2-Y^2|}{|w_B|+\rho_0}\ge c/x
$$
since odd and even multiples of pi differ in squared magnitude by at least pi^2. More distant poles are automatically far away. Where |Re w-x|<=1, reduce Im w modulo 2pi around the nearest odd multiple and use
|1-exp(s+it)|^2=(1-exp(s))^2+2exp(s)(1-cos t)>=c(s^2+t^2)
for |s|<=1, |t|<=pi. Outside this strip the denominator is bounded below by a positive constant. Thus |F(w)|<=C x S on the major arc.

## 4. Coefficient estimate and its consecutive-row difference

By coefficient contour deformation,
$$
 [w^n]F=b\sum_{|B|<Y} V_B w_B^{-n-1}
            +\frac1{2\pi i}\int_{\Gamma}F(w)w^{-n-1}\,dw.
$$
Normalize by the positive 2b |V_pi| R^{-n-1}, R=sqrt(x^2+pi^2), and denote the normalized integral by I_n. The nearest pair gives exactly cos(n phi+beta_k(-x)): with the continuous phase convention of Agent 8,
$$
 \beta_k(-x)=\phi-\pi a/b-\Im P(x-i\pi).
$$
Indeed the normalized pair is cos((n+1)phi-arg V_pi); the branch agrees at x=0, where beta=0, and hence continuously. The normalizer is independent of the contour and uses the same V_pi in each row.

For every enclosed pole |B|>=3pi, (5) bounds its normalized contribution by C(R/|w_B|)^{n+1}<=C exp(-c m(B^2-pi^2)), using Y^2<=x^2 and the elementary log(1+u) lower bound. Summing the Gaussian tail gives O(exp(-cm)). On passing from n to n+1 each normalized term is multiplied by R/w_B; |R/w_B-1|<=C|B|/x. The weighted Gaussian sum yields the difference O(exp(-cm)/x).

For the integral we may use the SAME contour at n and n+1, chosen from n. In the normalized difference the integrand is simply multiplied by R/w-1. Thus it suffices to bound the absolute normalized integral and its weighted version.

On the right path x u>=eta x/S>=eta/2 for x>=1, since S<=1+x. Therefore
$$
 |w|^2-R^2=2xu+u^2+y^2-\pi^2\ge xu+y^2+1.
$$
As |w|<=2x, log(|w|/R)>=c (1+y^2+xu)/x^2. Since xu>= (e/2)log(1+Sd), there is an absolute c_1>0 with
$$
 (R/|w|)^{n+1}\le e^{-c_1m(1+y^2)}(1+Sd)^{-c_1 e m/2}.
 \tag{7}
$$
The normalized right-path integral is at most C S times the integral of (7), by (5) and |F|<=C. Increase M so A=c_1 e m/2>=2. Partition the line into intervals of length 2pi centered at odd multiples of pi. In each interval
$$
 S\int_{-\pi}^{\pi}(1+S|v|)^{-A}\,dv\le 2/(A-1)\le2.
$$
Multiplying each by the supremum of exp(-c_1 m y^2) and summing all intervals gives an absolute bound, even after inserting a factor 1+|y|. Thus the right-path contribution is O(exp(-cm)), with no factor x or S. Moreover |R/w-1|<=C(1+|y|)/x there (u bounded), so its normalized consecutive difference is O(exp(-cm)/x).

On the horizontal segments y=+/-Y and 0<=v<=u_*, log(|w|/R)>=c (Y^2+xv)/x^2 because Y>=2pi. Their normalized integral is at most
$$
 C S e^{-cmY^2}\int_0^{u_*}e^{-cmxv}\,dv
 \le C e^{-cmY^2}/m,
$$
using S<=2x. The extra difference factor is at most C(1+Y)/x; the Gaussian factor absorbs 1+Y, giving the same required difference bound.

On the major arc, length <=C x, (5) and Section 3.2 give the crude normalized estimate C x^2 S^2 (R/rho_0)^{n+1}. Since Y^2<=x^2, log(rho_0/R)>=(Y^2-pi^2)/(8x^2)>=3Y^2/(32x^2). Splitting the decay in half, and using mY^2>=K log x and Y>=2pi, gives
$$
 C x^4 e^{-3mY^2/32}\le C x^{4-3K/64}e^{-c m}
 \le C x^{-20}e^{-cm}.
$$
The extra factor |R/w-1|<=2 here is harmless even for the 1/x difference bound. These three bounds prove (1) for small cutoff.

### Large-cutoff regime

For k>x^2, use the exact pole convolution and its weighted estimates in Sections 5.1-5.2 of the [earlier manuscript](eventual-real-rootedness-agent8.md). Those estimates are not intrinsically log-window estimates. Set tau=exp(gamma/x^2) as there. In their notation the normalized errors in (5.11), (5.12), (5.13), (5.14) are bounded respectively by
$$
 C(x/n+(x/k)e^{-\gamma m/2}),\quad
 C(k/(nx)+k/n^2)e^{-\gamma m},\quad
 C(m^{-1}+e^{-\gamma m/2}),\quad
 C(x^{-1}(m^{-1}+e^{-\gamma m/2})+n^{-1}+k^{-1}e^{-\gamma m/2}).
$$
The absolute isolated d_n/p_n term is <=C(k/n)e^{-\gamma m}. The normalizer dividing by 2|A_k| is bounded above and below by absolute positive constants. As k>x^2, k<=n, these yield (1) with m^{-1}+e^{-cm} in place of e^{-cm}; for (5.11) use its absolute estimate twice to control the difference. Their phase bound (5.7) gives |beta|<=C/x. No assertion here requires m to grow logarithmically.

## 5. Sharper small-cutoff phase bound

We give a new uniform O(x^{-1/2}) phase bound, including the transition where k/x is near an integer. In (3) at the nearest pole w_B with B=+/-pi, write R=|w_B|, theta=arg w_B, and Y_r a Poisson variable of mean mu=rR. The r-th numerator of P is
$$
 e^{r(R-x)}\mathbb E[e^{i(\theta Y_r-rB)}{\bf1}_{2\le Y_r<k}].
$$
The full expectation times the real prefactor is exactly 1, so its imaginary part is zero. Set Z=theta Y_r-rB. For 1<=r<=2T<=2x,
$$
 \mathbb E Z^2=\theta^2 rR+r^2(R\theta-B)^2\le C r/x
$$
because theta=O(1/x), R theta-B=O(1/x^2). The prefactor e^{r(R-x)} is bounded in this range. The removed event Y_r<2 contributes a total O(exp(-cx)) after division by r and summation. For the event Y_r<k, using the zero imaginary part of the full expectation and Cauchy-Schwarz, we may take the smaller of the two tail probabilities Pr(Y_r<k), Pr(Y_r>=k), raised to power 1/2, times C sqrt(r/x). Standard Poisson Chernoff gives a bound C exp(-c (mu-k)^2/(mu+k)) on that square root (the near-mean case costs only a constant).

For T/2<=r<=2T, mu+k is comparable to xT and mu-k=x(r-T)+O(1) since r<=2x. Therefore the absolute imaginary part after dividing by r is at most
$$
 C(xr)^{-1/2}\exp(-c x(r-T)^2/T).
$$
As x/T>=1, the shifted integer Gaussian sum is bounded absolutely, uniformly even at integer T. For T>=1 this gives C/sqrt(xT); for T<1 it gives C/sqrt(x) since r>=1. For 1<=r<T/2, the upper-tail estimate gives instead exp(-c k), summing to at most C sqrt(T/x) exp(-c k), which is negligible compared with 1/sqrt(xS). For r>2T the absolute truncated numerator is O(exp(-c rx)), as before. If T<1/2 all terms belong to this last range. Combining, |Im P(w_B)|<=C/sqrt(xS). The phase formula, phi=O(1/x), and a=exp(-x) imply (2).

## 6. Consequences: fixed-window matching and quantitative root location

Choose M sufficiently large that the uniform errors in Section 1 are smaller than, say, 1/20 (also the row-difference error times x is smaller than 1/20). Choose X so the phase bound (2) is <pi/8 and sin phi is comparable to pi/x with a fixed positive lower constant. Increase M further if required by that constant. Fix C_0>sqrt(M)+1. The [fixed-window theta theorem](theta-transition-agent8.md), with C=C_0+2, gives the first J=floor(C_0 sqrt(n)) nonzero roots and the two neighboring indices, their exact complex-modulus indices, and strict consecutive interlacing there.

For m-index grid x_l=pi cot(pi l/n), J+1<=l<=h=floor(n/2), the first point x_{J+1}<=n/(J+1)<=sqrt(n/M). At the J-th edge root x_edge=n log(1+1/J)+O(n^-1/10) and n phi(x_edge)=pi(J+1/2)+o(1), so x_edge>x_{J+1}. For grid points x_l>=X, the phase estimate and our bounded approximation give sign (-1)^l. For the remainder use the phase-shifted grid on the compact interval [0,X+1], whose strict ordering and signs follow from Agent 8's compact law and bounded beta derivative. At the switch both points are in the compact overlap and their order follows from the uniform phase bound. There are h-1 distinct roots with |t|<1 counting the first J. Reciprocity plus the forced central root for odd n exhaust all n-2 nonzero roots. They are simple and negative. At a root in the noncompact grid interval indexed l, sin(n phi+beta) has sign (-1)^l and modulus bounded below by sqrt(1-(1/20)^2); the difference formula in Section 1 implies sign (-1)^(l+1) in row n+1 there. Compact roots, the central root, reciprocals and the first J indices follow as in the earlier global sign-count argument. This is a second analytic route to the uniform eventual theorem using only the FIXED theta window, not the growing-window coefficient estimates.

For every root in the noncompact grid interval with index j=l, let x_j=-log R_{n,k,j} and x_j^*=pi cot(pi(j+1/2)/n). The cosine bound and the phase interval force
$$
 |n\phi(x_j)-(j+1/2)\pi|
 \le C\big(x_j^{-1/2}+\mathcal E(n/x_j^2)\big)
$$
where E(m)=exp(-cm) for k<=x_j^2, and E(m)=m^{-1}+exp(-cm) otherwise. Both x_j and x_j^* are comparable (by the bracket and the displayed bounded phase error, for j>=J+1). The derivative |n phi'|=n pi/(x^2+pi^2) and the mean-value theorem yield
$$
 |x_j-x_j^*|\le C\frac{x_j^2}{n}
       \big(x_j^{-1/2}+\mathcal E(n/x_j^2)\big).
 \tag{8}
$$
In particular for any sequence of such indices with x_j->infinity and n/x_j^2->infinity, the displacement from the unshifted Cauchy quantile is o(x_j^2/n), uniformly over all cutoffs. The statement remains valid at the compact switch when x_j>=X after using the phase interval at its overlapping endpoints.

## 7. Complementary one-ball identity and limitations

Independent derivation of the exact identity used in the fixed-window theta proof: for a uniform permutation of r labels, the expected number of distinguished cycles of length s is 1/s. Adding the (n+1)-st independent uniform label can change failure into success only when a unique cycle has occupancy k-1 and all other cycles already meet k. For that distinguished s-cycle the existing occupancy is Bin(n,s/r); conditional on occupancy k-1, the n-k+1 remaining balls have independent uniform labels on the complement, and its permutation is independently uniform. The new ball hits the distinguished cycle with probability s/r. Summing cancels s and gives
$$
 S_r(n+1,k)-S_r(n,k)
 =r^{-1}\sum_{s=1}^{r-1}\Pr(\mathrm{Bin}(n,s/r)=k-1)
 S_{r-s}(n-k+1,k).
$$
The size-r term is impossible since k<=n; r=1 gives both sides zero. This confirms the complementary occupancy identity without assuming any root property.

This manuscript is a quantitative companion and independent new analytic contour, not a proof of the residual finite range. The constants above, though absolute, have not been optimized into a usable N. The full prior fixed-window and large-cutoff convolution lemmas are dependencies; the new small-cutoff noncompact proof is complete given elementary Chernoff, finite harmonic sums, coefficient contours and Eulerian Worpitzky. Novelty against the inaccessible external all-order proof is unadjudicated. No original-problem verified count changes.
