# Growing real-cluster detection by high-order Laurent transfer

Agent 4, 2026-12-12, issue #4804. Partial theorem at author level; independent mathematical review and external priority clearance pending. No new original-problem count. Source: Csordas–Escassut, OP 3.3, p. 336, DOI 10.5802/ambp.210. This addresses the exact unmodified first function of [A61](high-slope-cluster-obstruction-agent61.md), not a fixed-degree or shrunk-block variant. It uses no microscopic normal hull of that function.

## Theorem

Let f be the first, unmodified A61 example
\[
m_n=8+\lceil\sqrt n\rceil,\quad a_{n,j}=n+\frac{j}{n^2(m_n+1)},\qquad
f(x)=\prod_{n\ge1}\left[\prod_{j=1}^{m_n}(1-x^2/a_{n,j}^2)
\prod_{\sigma,\tau=\pm1}\left(1-\frac{x}{\sigma n+i\tau/n}\right)\right].
\]
In particular, f is in S(1), is not in LP, has simple real roots, and has strictly positive input Laguerre form. Let P be a real LP entire function of order less than 2, with P(0) nonzero and infinitely many indexed zeros lambda_j, sorted by nondecreasing absolute value (multiplicities counted). Write
\[
A_m=\sum_{j\le m}|\lambda_j|,\qquad
B_m=\left(\sum_{j>m}|\lambda_j|^{-2}\right)^{1/2}.
\]
There exists a positive real dilation mu and a real x at which
\[
 L[P(\mu D)f](x)\le0,\qquad L[u]=(u')^2-u u'',
\]
under either of the following symbol conditions:

* A_m B_m tends to zero along an infinite subsequence; OR
* there are q>1 and an integer M>=1 such that, eventually, |lambda_(j+M)| >= q |lambda_j|. Equivalently, the zero count is uniformly bounded in multiplicative annuli of some fixed ratio.

The second condition permits arbitrary signs, varying successive ratios, finite exceptional zeros, and bounded multiplicities. It includes every asymptotically geometric one-sided symbol, paired two-sided geometric symbol, and all symbols with a bounded number of zeros per octave, even if the ordinary curvature infimum is zero. No assumptions on positive lower curvature, bounded logarithmic slope of f, or degree-uniform fixed-block stability are used.

## 1. Exact local representation with growing degree

Choose n=(m-8)^2, so m_n=m for every integer m>=9. In the coordinate z=n(x-n), extract the m real positive-cluster roots and the pair n+/-i/n:
\[
f(n+z/n)=C_m e^{b_m z}g_m(z),\quad
g_m(z)=p_m(z)H_m(z),\quad
p_m(z)=(1+z^2)\prod_{j=1}^m(z-\alpha_{m,j}),
\quad \alpha_{m,j}=\frac{j}{n(m+1)}.
\]
Here C_m is a nonzero real constant, b_m is real, and H_m is the product of E_1(z/r) over the omitted roots r=n(zeta-n), where E_1(v)=(1-v)e^v. Put tau_m=(1/2) sum |r|^(-2). Then
\[
\sum_j|\alpha_{m,j}|=O(m/n)=o(1),\qquad
\tau_m=O(n^{-3/2}),\qquad b_m=O(n^{-1/2}\log n).
\]
Indeed, for the other positive blocks k<=2n, distance from n is bounded below by a constant times 1+|k-n|, with O(1+sqrt k) zeros per block. The inverse-square sum over these is O(sqrt n). Blocks k>2n contribute O(n^(-1/2)); negative blocks contribute O(n^(-1/2)) by summing (1+sqrt k)/(n+k)^2. Rescaling gives the tau bound. For the linear coefficient use the original even grouped factors: the logarithmic derivative of a paired factor is 2n/(n^2-r_0^2), where r_0 is its positive-block root (real or complex). For k<=2n, k!=n this is O(1/(1+|k-n|)); k>2n contributes O(n/k^2) per root. Thus the grouped sum is O(sqrt n log n). The negative roots of the n-th block remaining after removing its positive roots contribute O(m/n); divide by n to obtain b_m. The equality follows by shifting the canonical product and matching its linear coefficient after the finite polynomial extraction. The standard estimate |E_1(v)|<=exp(|v|^2/2) gives |H_m(z)|<=exp(tau_m |z|^2); H_m tends to 1 locally uniformly, by the logarithmic series once all omitted rescaled roots escape. Consequently g_m(z)/z^m tends to 1+z^2 uniformly on every circle |z|=R>0, although no nonzero limit of g_m itself is claimed.

The following transfer works more generally for local representations with m tending to infinity, sum |alpha| tending to zero, b_m tending to zero and the same tail bound with tau_m tending to zero.

## 2. A high-order derivative transfer

Write G_m(w)=m^m g_m(w/m) and beta_m=b_m/m. For fixed k>=0 and m>=k, Cauchy's formula gives
\[
\frac{D_w^{m-k}G_m(w)}{m!}
=\frac{m^k(m-k)!}{m!}\frac1{2\pi i}
\oint_{|z|=R}\frac{g_m(z)}{(z-w/m)^{m-k+1}}\,dz
\longrightarrow
\frac1{2\pi i}\oint_{|z|=R}(1+z^2)e^{w/z}z^{k-1}\,dz
=\frac{w^k}{k!}+\frac{w^{k+2}}{(k+2)!}.
\]
Convergence is locally uniform in w, with derivatives, since the factorial prefactor tends to one and (1-w/(mz))^(-(m-k+1)) tends to e^(w/z).

For all 0<=k<=m, the prefactor is at most k^k/k!<=e^k (take 1 for k=0): each factor (1-l/m)^(-1) is at most its value at m=k. Cauchy's formula on a radius-one circle centered at w/m and the bound on H_m give, with an absolute constant C for large m,
\[
\left|\frac{D_w^{m-k}G_m(w)}{m!}\right|
\le Ce^k(1+|w|)^2e^{|w|}\exp(\tau_m(1+|w|/m)^2).
\]
Here product |z-alpha| <= exp(|w|+sum |alpha|) on that circle. Thus for real c_mj with bounded sum |c_mj|, the normalized head
\[
U_m(w)=\frac{1}{m!}\prod_{j=1}^m(D_w-c_{mj})G_m(w)
\]
has uniform minimal quadratic type: for each B>0 there is C_B independent of sufficiently large m with |U_m(w)|<=C_B exp(B|w|^2). This follows by the elementary-symmetric bound e_k(|c|)<=(sum |c|)^k/k!. If the indexed head lists, reversed and padded with zeros, converge in l^1 to h=(h_j), then their elementary-symmetric coefficients converge and dominated summation in k gives
\[
U_m(w)\longrightarrow U(w)=\frac1{2\pi i}\oint(1+z^2)e^{w/z}\prod_{j\ge0}(1-h_j z)\,\frac{dz}{z}.
\]
All statements are uniform on compact parameter intervals on which the l^1 convergence and bounds are uniform.

We will also apply the same proof with p_m(z)=z^(m+2) and H_m=1 (so 1+z^2 in the integral is replaced by z^2). The prelimit normalized heads are real-rooted polynomials, because every real factor D-c preserves real-rootedness of a real polynomial (Rolle plus strict monotonicity of its logarithmic derivative off its roots). Their limit
\[
b(w)=\frac1{2\pi i}\oint z^2e^{w/z}\prod_{j\ge0}(1-h_j z)\,\frac{dz}{z}
\]
is nonzero, since b''(0)=1, and is LP by the defining real-rooted polynomial approximation.

## 3. Exact symbol separation and differential calculus

For a positive scale s_m put c_mj=lambda_j/s_m-beta_m. Whenever tail roots c_mj (j>m) are nonzero, canonical-product shifting and splitting give
\[
P(s_m(t+\beta_m))=K_m e^{\ell_m t}\prod_{j\le m}(t-c_{mj})T_m(t),
\]
where K_m!=0 and ell_m are real, and T_m is the genus-one product of E_1(t/c_mj) over j>m. When the reciprocal tail is absolutely summable we instead take the ordinary product of (1-t/c_mj) and absorb the exponential in ell_m. The identity follows factor by factor; the discrepancy between the shifted canonical linear coefficients is summable since
\[
\frac1{\lambda_j/s_m-\beta_m}-\frac{s_m}{\lambda_j}
=\frac{\beta_m(s_m/\lambda_j)^2}{1-\beta_m s_m/\lambda_j}.
\]
Tail constants converge by the canonical-product bound at the shift. The finite head is never divided by its value at zero; a head root may equal zero.

In the coordinate x=n+w/(mn), exponential conjugation and the above factorization show that P(mu D_x)f, with mu=s_m/(mn), has exactly the same real-root multiplicities and Laguerre sign (up to a positive factor and a real affine shift) as
\[
V_m=T_m(D_w)U_m.
\]
The real exponential e^(ell_m D_w) translates by ell_m. Nonzero scalar multiplication, real exponential multiplication, and positive real affine changes preserve the relevant sign, and an identically zero output already violates strictness.

For clarity, the differential-series identities and limits here are absolutely convergent. For an entire symbol with bound C exp(A|t|^2), Cauchy's estimate optimized at radius sqrt(j/(2A)) bounds its j-th coefficient by C(2eA/j)^(j/2). Uniform minimal quadratic type of inputs gives, on each compact set, derivative bounds j! C'(2eB/j)^(j/2) for arbitrary B>0 (enlarge the constant and slightly enlarge the input growth exponent to absorb the center). Their product is bounded by C'' sqrt(j)(2 sqrt(AB))^j using Stirling, summable for small B. This proves local uniform continuity under the indicated uniform bounds. For fixed m all original symbols and inputs are minimal quadratic type (the original input has zero Gaussian); the absolute coefficient series of any such entire function has the same property by Cauchy's estimate on a slightly larger circle. Thus products and conjugation, translation and affine changes can be rearranged absolutely, by the same estimate with sufficiently small exponents, or first checked on Taylor polynomials and passed to the limit. In the ordinary-tail case sum |1/c_mj| bounded gives a simpler estimate, |[t^j]T_m|<=C^j/j!, and a fixed Cauchy circle of radius greater than C gives continuity on compact sets. Contour differentiation in U multiplies e^(w/z) by 1/z, so applying T(D) to the integral multiplies its integrand by T(1/z).

## 4. Squared-gap detection

If A_m B_m tends to zero, take s_m=sqrt(A_m/B_m). Then sum of the head |c_mj|<=A_m/s_m+|b_m| tends to zero. Since s_m B_m tends to zero, eventually every tail |beta_m s_m/lambda_j|<=1/2 and sum of tail |c_mj|^(-2)<=4 s_m^2 B_m^2 tends to zero. The genus-one tail T_m tends to 1 locally uniformly, with a uniform quadratic bound by its reciprocal-square sum. The preceding transfer yields U_m and V_m tending to 1+w^2/2 locally uniformly with derivatives. Its Laguerre form at zero is -1. Hence strictness fails at a positive dilation for all sufficiently late members of the subsequence.

## 5. Multiplicatively sparse symbols: a two-sided Laurent limit

Assume |lambda_(j+M)|>=q|lambda_j| eventually. This gives geometric bounds
\[
A_m\le C|\lambda_m|,\qquad B_m\le C/|\lambda_{m+1}|.
\]
If successive absolute ratios are unbounded, select gaps tending to infinity and apply Section 4. Otherwise the ratios are bounded above as well, eventually. Take a subsequence of m along which for every fixed k>=0 and j>=1
\[
h_k=\lim\lambda_{m-k}/|\lambda_m|,\qquad
t_j=\lim|\lambda_m|/\lambda_{m+j}
\]
exist, by compact diagonal extraction. All these real numbers are nonzero, by the upper ratio bound. Both indexed sequences decay at least geometrically in absolute value (up to a fixed multiplicative constant); convergence is l^1 by the same bounds, including the finitely many early exceptions. This argument makes no sign or periodicity assumption.

Take s_m=|\lambda_m|/c with c>0. Reversed head roots converge in l^1 to (c h_k); reciprocal tail roots converge in l^1 to (t_j/c), uniformly for c in any compact positive interval. Indeed the head shift contributes m|beta_m|=|b_m|=o(1), and the reciprocal correction is bounded by 2|beta_m| times the sum of squares of the unshifted tail reciprocals. The ordinary tail products are therefore legitimate and converge. Define
\[
A(z)=\prod_{k\ge0}(1-h_k z),\quad T(t)=\prod_{j\ge1}(1-t_j t),\quad
W(z)=A(z)T(1/z),\quad z\ne0.
\]
All factors are real and their products converge uniformly on compact subsets of their domains. The limit of V_m at parameter c is
\[
F_c(w)=\frac1{2\pi i}\oint(1+z^2)e^{w/z}W(cz)\frac{dz}{z}
=B''(cw)+c^{-2}B(cw),\quad
B(t)=\frac1{2\pi i}\oint z^2 e^{t/z}W(z)\frac{dz}{z}.
\]
The equality is the substitution u=cz and two differentiations of B; contours may be any centered circle of positive radius. Uniformity includes compact (c,w) sets and derivatives.

**Properties of B.** Geometric decay gives log max |A(z)| and log max |T(z)| <= C(1+log^+|z|)^2, by splitting the product where |h_j z| or |t_j z| first becomes less than 1. On circles |z|=R>=1, W has the same upper bound since T(1/z) is bounded. If W=sum w_r z^r is its Laurent expansion, Cauchy's bound optimized at log R proportional to r gives |w_r|<=C' exp(-delta r^2) for r>=0 with delta>0. Thus B(t)=sum_(j>=0) w_(j-2)t^j/j! is entire of order zero, by summing the same Gaussian bound against |t|^j. It is not a polynomial: otherwise all w_r for sufficiently large positive r would vanish, making W meromorphic at infinity. Yet W has infinitely many zeros of A tending to infinity, is not identically zero (e.g. at any nonzero imaginary z), and cannot be meromorphic at infinity. In particular B is nonzero and transcendental.

The head-only function b of Section 2 is nonzero LP and also of order zero by the same coefficient estimate. We have B=T(D)b by contour multiplication; T is LP with infinitely many real zeros and order zero. Apply the Cardon–de Gaston strict real-rootedness theorem for LP differential operators with infinitely many symbol zeros (zero Gaussian here, product of Gaussian parameters 0<1/4; nonzero output was just proved), as used in the existing dossier and stated in Csordas–Escassut. Hence B has only simple real zeros. It has infinitely many zeros, since an order-zero transcendental entire function cannot be a finite product times an exponential by Hadamard factorization. The next lemma uses exactly these properties.

## 6. Order-zero positive-pencil transition lemma

**Lemma.** Let B be any real LP transcendental entire function of order zero with only simple real zeros. There exist 0<a_0<a_1 and a radius R such that B''+aB has no zeros on |z|=R for all a in [a_0,a_1], has a nonreal zero in |z|<R at a_0, and has only simple real zeros in |z|<R at a_1. In particular every sufficiently close locally uniform real family on this parameter interval must have a multiple real zero or a zero function at some parameter.

Proof. Hadamard factorization gives B=C z^d prod_(r!=0)(1-z/r) with real indexed roots and summable reciprocal absolute values. Include roots at zero in the logarithmic derivative S(z)=sum_r 1/(z-r), locally normally convergent off zeros. Let N(u) count |r|<=u, so N(u) tends to infinity and N(u)=O_epsilon(u^epsilon) for every epsilon>0. Choose K_j tending to infinity and epsilon_j in (0,1/2) with epsilon_j log K_j tending to zero. Choose T_j>=j maximizing N(t)t^(-epsilon_j) on t>=j; a maximum exists since the expression tends to zero, is positive eventually, and has only upward jumps with right-continuous values and is decreasing between jumps. With M_j=N(T_j) tending to infinity and R_j=K_j T_j, we have
\[
N(t)\le M_j(t/T_j)^{\epsilon_j}\quad(t\ge T_j).
\]
Uniformly on |w-i|<=1/4, the roots |r|<=T_j contribute (1/w+O(1/K_j)) to R_j S(R_j w)/M_j. The intermediate roots T_j<|r|<=K_j R_j are at most M_j(K_j^(2 epsilon_j)-1)=o(M_j), and each rescaled term is bounded by 4/3. For the far roots, summation by parts gives
\[
\sum_{|r|>U}|r|^{-1}\le\int_U^\infty N(t)t^{-2}dt
\le M_j T_j^{-\epsilon_j}U^{\epsilon_j-1}/(1-\epsilon_j).
\]
Set U=K_j R_j; since |R_j w-r|>=|r|/2 for large j, their normalized contribution is O(K_j^(2 epsilon_j-1)/(1-epsilon_j))=o(1). The same estimates with squared denominators give R_j^2 S'(R_j w)/M_j^2=o(1): for |r|<=K_j R_j the bound is O(K_j^(2 epsilon_j)/M_j), and for the rest use the analogous integral with 2t^(-3). Therefore
\[
\frac{R_j^2}{M_j^2}\frac{B''(R_jw)}{B(R_jw)}\to w^{-2}.
\]
There are no B-zeros in this disk, since it is in the upper half-plane. Set a=M_j^2/R_j^2. The normalized quotient of B''+aB by B tends to 1+w^(-2), with a simple zero at i, so Rouché gives a nonreal zero of B''+aB for some positive a=a_0.

Next, there are arbitrarily large circles on which |B''/B| tends uniformly to zero. Indeed for large X choose R in [X,2X] avoiding the moduli of all roots |r|<=3X by distance sqrt X. The excluded total length is <=2 sqrt X N(3X)=O(X^(3/4)) using epsilon=1/4. On |z|=R, these roots contribute O(X^(-1/4)) to |S| and O(X^(-3/4)) to |S'|. The roots |r|>3X contribute o(1) to both by absolute reciprocal summability and |z-r|>=|r|/3. Since B''/B=S^2+S', choose one such circle beyond the nonreal zero and with |B''/B|<a_0. There are no boundary zeros for any a>=a_0. As a tends to infinity, (B''+aB)/a tends locally uniformly to B. The finitely many zeros of B in the disk are simple real; disjoint small symmetric disks about them, and Rouché on those disks and the outer boundary, imply all roots inside are simple real for some sufficiently large a_1.

A uniformly close real continuous family inherits boundary nonvanishing throughout the compact interval. At a_0 a small disk around the nonreal zero gives a nonreal zero by Rouché (no simplicity needed). At a_1 disjoint symmetric disks around the simple real roots and reality imply that all interior roots are simple real. Under an assumption of no multiple real zero and no identically zero output, the number of nonreal zeros in the disk, counted with multiplicity, is locally constant: use disjoint disks at each parameter, away from the boundary, and symmetry at simple real roots. This contradicts the differing endpoint counts. This proves the lemma.

## 7. Finish and scope

Apply the lemma to B from Section 5. Set c=a^(-1/2), w=t/c; the continuous real families V_m(c,t/c) converge uniformly on the fixed compact parameter interval and disk to B''(t)+aB(t). Section 3 transfers their multiple real root or identically zero output to P(mu D)f with positive mu. This proves the second case of the theorem.

For an explicit check, for a paired symmetric geometric limiting spectrum with ratio q>1 and normalized head roots +/-q^(-k), tail reciprocals +/-q^(-j), W satisfies W(qz)=-q^2 z^2 W(z). Its even Laurent coefficients obey w_(2r)=w_0(-1)^r q^(-r(r-1)), w_0!=0 by the recurrence. The limit F_c at w=0 has jets divided by w_0 equal to 1-c^(-2)q^(-2), 0, and 1-c^2. Choosing q^(-2)<c^2<1 gives strictly negative Laguerre form immediately. The general transition proof does not require this functional identity.

The main progress is not merely the existence of a new hull: the unmodified growing-degree obstruction has no such nonzero defect-scale hull, and we defeat it by extracting m derivatives while scaling a further factor m. The order-zero pencil lemma supplies the missing parameter-uniform real-root transition for nonperiodic sparse spectra. The remaining cases for the exact first example include symbols with unbounded numbers of zeros per multiplicative annulus and without large squared gaps; unrestricted OP 3.3 is still open. The result is a mathematical proof draft, not a fully Lean-formalized complex-analysis theorem. Six supporting rational algebra identities were checked with Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound, in [GrowingCluster4.lean](GrowingCluster4.lean), blob 1d5cc69065c7d02c53f9ceb687a4cdf29bc11a6b. Prior exact dependencies: A61 proof blob ea301e6f3fbcd5f3a3af95da1a2b612c8de07003; A60 fixed-degree block proof ceb18f33ab1a6ccef00bfb3838a4df1dfddc5536. The latter is not assumed as a degree-uniform theorem.
