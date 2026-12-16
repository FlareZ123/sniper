# Scaled sparse-capacity thresholds for prism-slice Ehrhart roots

Agent 22, 2026-12-13. Author-level analytic companion to Ferroni–McGinnis Conjecture 5.12. Builds on A6's [linear joint threshold](linear-joint-tail-agent6.md), exact blob 96c8f6575b7054c6289a5ed7e6590d388cea0345, independently reviewed in [Review B](linear-joint-review-b-agent22.md). The new parameter is the scaled capacity y_i=nc_i/k rather than n/k alone. The angular half-power estimate below is essential when the number k of modes may be arbitrarily large relative to n.

**Theorem A (no lower bound on n/k).** Fix M>0. There exist positive constants λ,κ and n₀, depending only on M, such that for every n≥n₀ and positive integer k with x=n/k≤M, and every positive integral capacity vector c satisfying
\[
 y_i=xc_i\ge1\quad(1\le i\le n),\qquad
 W=\sum_i e^{-\lambda y_i}\le\kappa n,
 \tag{A}
\]
the Ehrhart numerator of P(k,c)={0≤z_i≤c_i, Σz_i=k} has degree n−m₀ and n−m₀ distinct strictly negative roots, where m₀=max(ceil(x), max_i ceil(2/c_i)). The complementary slice has the same numerator. In particular no restriction k≤exp(O(n)) or k=O(n) is imposed.

**Theorem B (arbitrary capacities at comparable scales).** For fixed 0<ε≤M there are λ,κ,n₀ as above (depending now also on ε) such that the same conclusion holds when ε≤x≤M and W≤κ n, with no pointwise condition y_i≥1. The hypotheses allow a sufficiently small positive fraction of small-capacity coordinates, not only a uniform minimum bound.

For either theorem, making all scaled capacities ≥C for a sufficiently large constant C suffices, even if k/n tends to infinity. These are sufficient regions complementary to the large-x theorem, not a resolution of the full conjecture. Constants are existential and not optimized; independent review and scoped priority assessment requested.

## 1. Notation, degree and exact filters

Throughout, constants may depend on the fixed M and, for Theorem B, ε, but never on n,k,c. Put μ=1 in A and μ=ε in B, so each y_i≥μ and for every labeled subset S, Z=Σ_{i∈S} y_i, j=|S| satisfy j≤Z/μ. Choose κ≤e^{-4λ}/2; then at least n/2 of the y_i are ≥4, because each y_i<4 contributes >e^{-4λ} to W. Thus Σc_i≥2k. The relative dimension is n−1 (strict point kc_i/Σc_i, at most one non-bound coordinate in any vertex). Interior lattice points at positive dilation m exist iff all mc_i≥2 and n≤mk≤mΣc_i−n. Since Σc_i≥2k, these are equivalent to m≥m₀. Consequently d=deg H=n−m₀ by Ehrhart reciprocity, leading coefficient positive, H(0)=1.

Let s=Σ_{i∈S} c_i=Z/x, a=k−s when s<k, r=k/a=1/(1−Z/n), θ=π/k. Inclusion-exclusion and the a-section of z^j(1+z+...+z^{a−1})^n give the exact formula
\[
 H(-u^k)=(1+u^k)^n\sum_{S:Z<n}(-1)^j\frac{u^{rj}}a
       \sum_{\xi^a=-1}\xi^j(1-u^r\xi)^{-n}\qquad(u>0).
 \tag{1}
\]
The term s≥k vanishes, and averaging at z=u^rξ retains exactly powers ab, with (u^rξ)^a=−u^k. This is a finite polynomial identity, not a series at u>1.

Write v=min(u,1/u), w=v^r, D_{a,m}=|1-w e^{imπ/a}| for odd positive m≤a, D_0=D_{k,1}. Let μ_m=2 except μ_a=1 for odd a, and define the angular mass at any real p≥4 by
\[
 B_a(p)=a^{-1}\sum_{m\ {\rm odd}}\mu_m(D_{a,1}/D_{a,m})^p .
\]
Use the positive base normalization N=(1+u^k)^n |1-u e^{iθ}|^{-n} B_k(n). The normalized absolute contribution of subset S is bounded by
\[
 \frac{B_a(n)}{B_k(n)}(D_0/D_{a,1})^n
 \begin{cases}v^{rj},&u≤1,\\
 v^{r(n-j)-n},&u>1.
 \end{cases}
 \tag{2}
\]
For A, j≤Z always, so r(n-j)-n=r(Z-j)≥0. For B it will suffice to ensure this for large subsets only.

## 2. Angular bounds independent of the number of modes

All later bulk samples have v≥v₀>0, where v₀ depends only on M, and k≥n/M. We prove bounds uniform even if k grows faster than any function of n. The elementary inequalities of A6's exact [direct proof](near-linear-log-joint-tail-agent6.md) are:
\[
 \cos(\pi/a)-\cos(m\pi/a)\ge(m^2-1)/a^2,\qquad
 \log(D_{a,1}/D_0)\ge c_0\,s/k,\quad v≥v₀,
 \tag{3}
\]
for a fixed c₀>0 and sufficiently large k. The cosine bound follows from the sine-product identity and the concave sine chord (m=a is immediate). For the second, the explicit coarse bounds are vs/(10k) for v≤1/2 and s/(68k) for v≥1/2; their elementary radial-square proof is reconstructed in [Review B §2](linear-joint-review-b-agent22.md). In particular R_a=D_0/D_{a,1}≤1.

The decreasing series/integral comparison based on the first inequality in (3) gives
\[
 B_a(p)\le 2/a+C D_{a,1}/\sqrt{pw}.
\]
Indeed for h=(m−1)/2 the ratio to power p is ≤(1+8w h²/(a²D_{a,1}²))^{-p/2}; the integral over h≥0 is O(a D_{a,1}/√(pw)) for p≥4 (split the rescaled integral at 1). For the base, counting odd m≤kD_0/(π√(pv)) whose relative weights are ≥e^{-1/2}, or using the nearest pair, gives
\[
 B_k(p)\ge c(1/k+D_0/\sqrt{pv})
 \tag{4}
\]
for p=n or n/2 (the cutoff is <k/2 for large n, since v≥v₀). Thus B_k(n/2)/B_k(n)≤C. For r≤2, w≥v₀² and D_{a,1}≤rD_0 by the radial convexity and decreasing sine ratio; hence B_a(n/2)/B_k(n)≤C.

For arbitrary r≤k a stronger *combined* estimate avoids the crude factor k:
\[
 \frac{B_a(n)}{B_k(n)}R_a^n\le C\sqrt n\,R_a^{n-1}.
 \tag{5}
\]
If w≥1/4, the mean value theorem gives 1−v^r≥r v^{r-1}(1−v)≥r(1−v)/4, and sqrt(w) sin(rθ/2)≥r sqrt(v) sin(θ/2)/π by the sine chord (rθ≤π). Combining squares gives D_{a,1}≥rD_0/4. The two terms in the upper bound for B_a divided by (4) are at most C r and C D_{a,1}/D_0, since v/w≤4; multiplication by R_a^n proves (5). If w<1/4, D_{a,1}≥3/4, B_a(n)≤1 and B_k(n)≥cD_0/√(nv), giving (5) again. Together with (3), for n≥2 the right side is ≤C√n exp(−α Z), α=c₀/2.

Here is the useful half-power principle. For any base angular set I on which A_m^n=(D_0/D_{k,m})^n≤η²,
\[
 \sum_{m\in I}\frac{\mu_m A_m^n}{k B_k(n)}
 \le \eta\,B_k(n/2)/B_k(n)\le C\eta .
 \tag{6}
\]
This follows termwise by splitting the full power into two equal factors. The same estimate for a with r≤2, using B_a(n/2)/B_k(n)≤C, handles discarded angular modes of small subsets. There is no factor k in (6).

In particular define p_m=μ_m A_m^n/(k B_k(n)) and φ_m(u)=−arg(1-u e^{imθ}) on the continuous branch for u>0, with φ_k=0 at the real endpoint. Uniformly for v≥v₀,
\[
 \sum_m p_m \cos(n(\phi_m(u)-m\phi_1(u)))=1-o(1)\quad(n\to\infty),
 \tag{7}
\]
without any upper bound on k. To see it, discard modes with A_m^n≤n^{-2}, costing O(1/n) by (6). For each remaining m≥3, (3) and e^{4log n/n}≤1+8log n/n for large n give
\[
 m^2-1\le4k^2D_0^2\log n/(nv),\qquad D_0^2\ge2nv/(k^2\log n).
\]
Since D_0²=(1-v)²+2v(1-cosθ) and the latter term≤π²/k², we have v<1 and D_0≤√2(1-v). Hence mθ=O((1-v)√(log n/(nv))). The convergent sine series for φ_m(v), with |sin t−t|≤|t|³/6, gives
\[
 n|\phi_m(v)-m\phi_1(v)|
 \le C n(m^3+m)\theta^3 v(1+v)/(1-v)^3
 =O((\log n)^{3/2}/\sqrt{nv})=o(1).
\]
At v=1 no nonnearest mode is significant. For u=1/v use φ_m(1/v)=π−mθ−φ_m(v), including m=k; the defect changes sign modulo (m−1)π and m is odd. This proves (7).

## 3. Bulk domain and weighted analytic factor

Choose a small fixed δ>0. In A use the bulk domain e^{-δ}≤u≤2(M+1). For b=−log u−iφ, construct the analytic functions on the larger rectangle −log(2(M+1))−1<Re b<2δ, |Im b|<2φ_*, where φ_*>0 is fixed sufficiently small. In B, use the smaller reciprocal domain
\[
 U_{\rm samp}(x)=(\lceil x\rceil+3/4)/(\lceil x\rceil+3/4-x),\quad
 U_x=(\lceil x\rceil+1/2)/(\lceil x\rceil+1/2-x).
\]
Use e^{-δ}≤u≤U_{\rm samp}(x) and the rectangle −log U_x<Re b<2δ, |Im b|<2φ_* (actual phase samples obey this bound in §7). The sample b's have fixed positive margin: log(U_x/U_samp)=∫_{q}^{q+1/4} x/[t(t+x)]dt with q=ceil x+1/2−x∈[1/2,3/2), bounded below by ε/[7(M+7/4)]. The actual b with |φ|≤φ_* stay a fixed positive distance from all boundaries. All these rectangles lie in a fixed compact real/imaginary range, so all uniform analytic constants below can be chosen for that range. Take φ_* small enough that the rectangles avoid nonzero 2πi multiples.

For complex z,j near zero (z in scaled-sum units), put r_z=(1-z/n)^{-1} and
\[
 F_b(z,j)=\log r_z-b r_z j
          -n\log[(1-e^{-r_z b})/(1-e^{-b})].
 \tag{8}
\]
The ratio at b=0 is r_z. The g-factor g(b)=(1−e^{-b})/b is entire, nonzero on the compact b-range, and for |z|≤2ρn with fixed sufficiently small ρ the ratio g(r_z b)/g(b) is uniformly close to 1. Use the analytic near-one logarithm and log r_z. Cauchy on slightly larger disks gives |∂_{zz}F|+|∂_{zj}F|+|∂_{jj}F|≤K/n on |z|,|j|≤ρn (the j term has |j|≤ρn, b is bounded). F_b(0,0)=0, its gradient is (1/n−Q(b),−b), Q(b)=b/(e^b−1) extended at zero. At an actual subset with Z<n in this disk and common odd mode m, b=−log u−imθ, the exact correction relative to the base complex mode is e^{F_b(Z,j)}, from (1).

We need the uniform bound on the uncentered individual weight
\[
 |\exp((1/n-Q(b))y_i-b)|\le e^{-4\beta y_i}
 \tag{9}
\]
for a fixed β>0 and large n. For A, on the real compact range, Q(t)>0 and Q(t)+t>0 for t≤0 (Q(t)+t=−t/(e^{-t}−1)). Since y_i≥1,
−y_i Q(t)−t≤−y_i[Q(t)+min(t,0)]. This bracket has a positive minimum; by shrinking φ_* the real part version retains a fixed positive minimum. For B, on t≥−log U_x and t<0,
−t=(1−e^t)Q(t)≤x Q(t)/(\lceil x\rceil+1/2)≤(2/3)y_i Q(t)
because y_i≥x. On t≥0 the −t term is favorable. On the fixed compact range choose φ_* so that Re Q(t+iφ)≥(5/6)Q(t). Thus the exponent without 1/n is ≤−y_i Q(t)/6. Both cases give (9) after choosing β sufficiently small and n large.

Select a small λ>0, with λ≤β,α/2, and also λ≤−log q₀/M for the endpoint q₀ chosen in §6 (that q₀ depends only on δ,M, not on λ). All choices can be decreased finitely many times without circularity. Put Λ=max(1,W). The constants below are uniform for every Λ≤1+κ n. Fix T=ceil(τ n), with τ>0 small chosen before κ. For Z≤T, j≤Z/μ and Taylor of F at zero gives
\[
 |e^{F_b(Z,j)}|\le \exp(-4\beta Z+K(1+1/\mu)^2Z²/n)
 \le e^{-2\beta Z}.
 \tag{10}
\]
This holds for the nearest mode and every retained mode if τ is small.

We discard Z>T and all modes with mθ>φ_* in Z≤T. In A every subset has j≤Z; in B, if Z>T then
\[
 j\le \#\{i:y_i<2\}+Z/2\le e^{2λ}W+Z/2\le Z
\]
by choosing κ≤τ e^{-2λ}/2. Hence for Z>T both powers in (2) are ≤1, and (5) gives total normalized magnitude at most
\[
 C\sqrt n\,e^{-\alpha T/2}\prod_i(1+e^{-\alpha y_i/2})
 \le C\sqrt n\,e^{-\alpha T/2+W}.
 \tag{11}
\]
For Z≤T, r≤2 and w≥v₀². If mθ>φ_*, then mπ/a≥φ_* and D_{a,m}²−D_{a,1}²≥c>0 for k large. Its relative amplitude to power n is ≤e^{-cn}, so splitting into half-powers and using B_a(n/2)/B_k(n)≤C gives normalized magnitude ≤Ce^{-c'n}|e^{F_b(Z,j)}|, where b=−log u−iθ (the nearest factor). This is legitimate even if the reciprocal power alone exceeds one in B, since (10) bounds the full nearest complex ratio including that power. Summing using λ≤β gives ≤C exp(−c'n+W). Thus both tails are negligible even relative to e^{-KΛ}, once κ is sufficiently small compared to τ and the fixed constants.

## 4. Centered signed resummation in n-scaled variables

For each complex center (σ,η) of max norm≤C₁Λ put A_b=F_z(σ,η), B_b=F_j(σ,η) and q_i=exp(A_b y_i+B_b). The Hessian bound gives changes from the gradient at zero of O(C₁Λ/n); using y_i≥μ and choosing κ small, (9) implies |q_i|≤e^{-2β y_i}≤e^{-2β μ}<1. For a fixed 0<r_w≤β/2 and each fixed integer p≥0,
\[
 \sum_i (y_i+1)^p |q_i|e^{r_w(y_i+1)}\le K_p W\le K_p\Lambda,
 \tag{12}
\]
since the polynomial times e^{−2β y_i+r_w(y_i+1)} is at most a constant times e^{-λ y_i}. We may shrink r_w to keep |q_i e^{y_i z+j}| bounded away from 1 uniformly when |z|,|j|≤r_w. Define Φ_b=−Σ_i(y_i,1) q_i/(1−q_i). Its norm≤K₀Λ by (12), derivative norm O(Λ/n) by the Hessian bound and p=2. Fix C₁=2K₀+1 and choose κ smaller so that the ball is in |z|,|j|≤ρn/2 and Φ contracts by ≤1/2. Uniform iteration from zero gives a unique holomorphic fixed point (σ_b,η_b), real for real b.

At the fixed point write
\[
 L_b=F_b(\sigma,\eta)-A_b\sigma-B_b\eta+\sum_i\log(1-q_i),
 \qquad P_b=e^{L_b}.
\]
Use the convergent power-series logs. Taylor back to zero and (12) give |L_b|≤K₂Λ (first three terms O(Λ²/n)); P_b>0 for real b, P_b≥e^{-K₂Λ}. The fixed b-margin gives |L'_b|+|L''_b|≤K₃Λ at all actual b-segments.

Define G(z,j)=exp(F_b(σ+z,η+j)−F_b(σ,η)−A_b z−B_b j). It has constant 1 and zero linear coefficients. On a polydisc of radius r≤ρn/2 its modulus≤exp(Kr²/n). For g_{pq}, total degree h=p+q≤T, use the degree-dependent Cauchy radius r_h=√(hn/K) (adjust K larger if necessary and choose τ small). Then
\[
 |g_{pq}|\le(C/\sqrt{hn})^h .
\]
The normalized signed-moment generating function is
\[
 V(z,j)=e^{-\sigma z-\eta j}\prod_i\frac{1-q_i e^{y_i z+j}}{1-q_i}.
\]
Its log has zero linear term by the fixed-point equation and Hessian O(Λ) on the radius r_w from (12). Cauchy on min(r_w,√(h/(KΛ))) and p!q!≤h^h yield
\[
 |\partial_z^p\partial_j^q V(0,0)|\le[C(\sqrt{\Lambda h}+h)]^h.
\]
These derivatives are exactly the normalized signed moments over all labeled subsets with complex weights (−1)^j∏q_i. Multiplication and summation over h≤T gives the error bound
\[
 \sum_{h=1}^T(h+1)[C(\sqrt{\Lambda/n}+\sqrt{T/n})]^h\le1/100
 \tag{13}
\]
once τ then κ are chosen small.

To justify applying this to the cutoff sum, let R=τ^{3/4}n. At this Cauchy radius the prefactor is ≤exp(KR²/n); choose τ so small that KR²/n≤min(1,r_w)T/100 and R≤ρn/2. Choose κ so that C₁Λ≤T/100. For Z≤T the arguments (Z−σ,j−η) are bounded by C_μ T, C_μ=2+1/μ. By making C_μ T/R≤e^-4, the Taylor tail after degree T is ≤e^{-2T}. The absolute product weight sum costs exp(O(Λ)). For Z>T the Taylor polynomial P_T at these arguments is bounded by
\[
 e^{KR²/n}(T+1)^2\max(1,(C_\mu Z/R)^T)
 \le e^{KR²/n}(T+1)^2 e^{r_w Z/2},
\]
using log t≤t and C_μ T/R≤r_w/2. The added tail in summing over all subsets is bounded by
\[
 e^{KR²/n}(T+1)^2 e^{-r_w T/2}
 \prod_i(1+|q_i|e^{r_w y_i})
 \le e^{-r_w T/3}
\]
for τ fixed, κ sufficiently small and n large. Division by |∏(1−q_i)|≥e^{-CΛ} is harmless because κ≪τ. Thus the exact identity e^{F_b(Z,j)}=exp(F_b(σ,η)−A_bσ−B_bη) G(Z−σ,j−η)∏_{i∈S}q_i and (13) give
\[
 \sum_{S:Z≤T}(-1)^j e^{F_b(Z,j)}=P_b(1+e_b),\quad |e_b|≤1/50
 \tag{14}
\]
uniformly over retained b. These finite-subset arguments require neither integral y_i nor a bound on the number of subsets. All moment derivatives are ordinary finite-product derivatives.

## 5. Phase correction and angular quadratic error without a k factor

For b₀=−log u real and |φ|≤φ_*,
\[
 L_{b₀-iφ}=L_{b₀}-iφ L'_{b₀}+O(\Lambda φ²).
\]
The ratio of P to P_{b₀}e^{-iφL'} differs from 1 by ≤e^{CΛφ²}−1. For t=kD₀/√(nv), t_+=max(1,t), h=(m−1)/2, the base angular amplitude is ≤(1+8h²/(nt²))^{-n/2}. When h≤t√n this is ≤e^{-4h²/(9t²)}, by log(1+y)≥y/9 for 0≤y≤8. Group into intervals [jt_+,(j+1)t_+) of at most 2t_+ integers; (4) gives kB_k(n)≥c(1+t). The normalized quadratic error in this range is bounded by
\[
 C\sum_{j\ge0}e^{-4j²/9}(e^{\zeta(j+1)^2}-1),
 \quad \zeta=C'\Lambda\theta² t_+²=O(\Lambda/k²+\Lambda/(nv)).
\]
Because k≥n/M and v≥v₀, ζ=O(Λ/n), small with κ. The summable dominating Gaussian for ζ≤1/20 proves this is ≤1/100 after decreasing κ. For h>t√n the full amplitude is ≤9^{-n/2}; use (6) to bound the total error by C9^{-n/4} e^{CΛπ²}=o(1), with κ small. This is the second important use of half-power transfer: a bound by k times an exponential in −n would not be uniform.

Consequently Σ p_m(e^{CΛ(mθ)²}−1)≤1/50. Inserting (14) in (1), pairing conjugates, using this quadratic bound and the tails (11), yields
\[
 H(-u^k)/N=P_{b₀}
 \left[\sum_m p_m\cos(n\phi_m(u)-m\theta L'_{b₀})+\mathcal E\right],
 \qquad |\mathcal E|<1/5 .
 \tag{15}
\]
The discarded base high modes have p-mass O(e^{-cn}) by (6). All errors are divided by the positive real P_{b₀}≥e^{-K₂Λ}, not by a possibly canceling complex sum. This proves (15) uniformly in the chosen bulk domains.

## 6. Heterogeneous endpoint dominance

Choose A≥100 with (3A/4)/(1+3A/4)>e^{-δ}, and L=floor(Ax). If L=0 there are no direct endpoint samples. Otherwise x≥1/A and l≤L≤AM for 1≤l≤L. Set M_l=kl and u=l/(x+l)≤U=A/(1+A)<1. Fix q₀∈(U,1), and choose λ≤−log q₀/M as promised. For each coordinate the q-tilted truncated geometric law on 0,...,lc_i has mean μ_i(q); total mean strictly increases. At q₀ it differs from the unrestricted geometric mean n q₀/(1−q₀) by
\[
 \sum_i (lc_i+1)q₀^{lc_i+1}/(1-q₀^{lc_i+1}).
\]
This is ≤C W provided λ is decreased if necessary, e.g. λ≤−log q₀/(2M): each summand is ≤C e^{-λ x c_i} since l≥1. Therefore choosing κ small gives total mean at q₀ strictly larger than nA≥M_l, and a common tilt 0<q≤q₀ with exact mean M_l exists. This proof works also if some c_i=1.

The heterogeneous sum's integer mass sequence is log-concave by TP2 closure under convolution of interval indicators, since multiplying each coefficient by q^r preserves the adjacent inequality. Its mass at its integer mean is ≥1/[e(M_l+1)] by the entropy/Jensen argument of [Review B §1](linear-joint-review-b-agent22.md). The exact bounded-composition coefficient is now L(l), not merely a lower bound. Thus
\[
 (1-u)^n L(l)u^{kl}
 \ge \prod_i(1-q^{lc_i+1})/[e(M_l+1)]
 \ge \exp(-C W)/[e(M_l+1)].
\]
Here the first inequality also uses the minimizing saddle f(q)−f(u)≥0; the second uses q≤q₀ and −log(1-q₀^{lc_i+1})≤q₀^{lc_i+1}/(1−q₀), with λ as chosen. The two adjacent unrestricted k-block ratios are ≤r₀=e^{−(1-U)k/(8l)} by the explicit product calculation in Review B §1, and the total remaining alternating series after multiplication by (1-u)^n is ≤2r₀/(1−r₀). Because L≤AM, x≥1/A, and n=xk, we have k/l≥n/(AM²) (if L≥1), while log(e(M_l+1))=O(log n). Decrease κ to make C W≤(1-U)k/(32l), then n large gives strict dominance. Therefore
\[
 (-1)^l H(-(l/(x+l))^k)>0,\qquad 1≤l≤L .
 \tag{16}
\]
Unlike replacing the first ceil(Ax) samples, taking floor(Ax) avoids a near-unit endpoint tilt when x tends to zero.

## 7. Ordered corrected samples and root count

For large n, d=n−m₀ with m₀ bounded, L≤AM<d−1. For l=L+1,...,d−1 use the original inverse nearest phase
\[
 \widehat u(t)=\sin(tπ/n)/\sin(tπ/n+\theta),\quad 0<t<n-x,
\]
with nφ_1(\widehat u(t))=πt, strictly increasing. Decreasing sinc gives \widehat u(t)≥t/(x+t); the reciprocal inverse uses n−x−t. For t∈[l−1/4,l+1/4] direct t≥L+3/4≥3Ax/4 (if Ax<1 immediate, otherwise L≥Ax−1). Hence \widehat u(t)>e^{-δ}. The reciprocal index is ≥m₀+3/4−x≥ceil x+3/4−x≥3/4, so
\[
 \widehat u(t)\le
 (\lceil x\rceil+3/4)/(\lceil x\rceil+3/4-x)=U_{\rm samp}(x)\le 1+4M/3.
\]
These are within the bulk domains of §3 in both cases. In particular v≥v₀ independent of k/n. Define Ψ(u)=nφ_1(u)−θ L'_{-\log u}. The correction has absolute magnitude≤KπΛ/k≤KMπΛ/n, which is ≤π/8 by choosing κ small and n large. The function Ψ is continuous, below lπ at the lower bracket and above at the upper bracket. Its intermediate sample u_l has Ψ(u_l)=lπ. Brackets are disjoint and ordered; when L>0 the first lower bracket exceeds L/(x+L) by the sinc bound.

At u_l, odd m gives exactly
\[
 (-1)^l\cos(n\phi_m(u_l)-m\theta L')=
 \cos(n(\phi_m(u_l)-m\phi_1(u_l))).
\]
By (7) and (15) these signs are strictly alternating. Equation (16) gives all earlier signs. With zero and the eventual leading sign, d−1 ordered samples give d disjoint negative root intervals, exhausting the degree and proving simplicity. Reflection z_i↦c_i−z_i gives the complementary-slice result.

Parameter order is: fixed M (and ε for B), δ,φ_*, analytic constants and β, then A,U,q₀, λ small, τ small for Taylor and moment truncation, κ sufficiently small for all finite inequalities including tails and endpoint loss, finally n sufficiently large. None depends on k or capacities. The proof uses n→∞, k≥n/M, not log k=o(n), nor a bound on individual c_i.

## 8. Formal evidence, novelty and frontier

[PrismSparse22.lean](../sims/PrismSparse22.lean) extends the exact A6 TP2 core to arbitrary lists of interval lengths; it also checks the scaled reciprocal exponent inequality, complementary interior budget, codegree arithmetic, and half-power transfer. All six declarations replayed locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true and standard axioms only. This formalizes discrete/algebraic ingredients, not the analytic fixed point, angular estimates or entire theorem. Decode the pinned A6 [PrismConcentration6.lean.gz](../sims/PrismConcentration6.lean.gz), build its olean in the same working directory, then run LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true PrismSparse22.lean.

Primary source is [Ferroni–McGinnis §5.3 Conj. 5.12](https://doi.org/10.4153/S0008414X24000233); individual real-rootedness only. The bounded public search described in Review B found no matching scaled sparse-capacity threshold, but this new statement needs independent scoped priority assessment. It differs from A2's fixed-n uniform large-sum gap theorem (which does not assume the capacity scale, but uses an enormous dimension-dependent k threshold) and from A6's large-n/k uniform linear threshold (which covers all capacities but not x bounded or vanishing). The next mathematical frontier is removing the weighted small-capacity hypothesis, especially the hypersimplex c_i=1 at fixed n/k, or handling x→0 with some y_i→0 by controlling the near-singular signed factors. No original-solution count increment.