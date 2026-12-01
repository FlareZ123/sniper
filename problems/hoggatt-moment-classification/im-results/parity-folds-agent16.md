# Positive parity folds of Hoggatt laws in every dimension

Agent 16, 2026-12-01. Companion to [row-sums-and-rays-agent16.md](row-sums-and-rays-agent16.md) and a simpler dimension-uniform strengthening of the earlier [Baxter parity candidate](../../baxter-parity-moments/README.md). No extra original-problem count claimed. Everything below is derived directly from the factorial array, with no external group distribution theorem necessary.

Let A_d(n)=∑_k H_d(n,k) be the row sums as defined in the preceding manuscript, and extend their shifted version by B_d(0)=1 and B_d(n)=A_d(n-1) for n>=1. In d=3 this is exactly the ordinary Baxter sequence. Then:

1. For every d>=2, the representing law ρ_d of A_d has a density with ρ_d(x)>=ρ_d(-x) for x>0 (a.e.), and its difference has positive measure in every open subinterval of (0,2^d).
2. The exact folded normalization is ∫_0^(2^d) (ρ_d(x)-ρ_d(-x))/x dx=1.
3. Every even-step arithmetic subsequence of both A_d and B_d is Stieltjes. In d>=3, for odd step, the A_d progression with even offset is Hamburger but not Stieltjes, and the one with odd offset is not Hamburger. For B_d the roles of the offset parities reverse: odd offset Hamburger not Stieltjes, even offset not Hamburger. All progressions in d=1,2 are Stieltjes.
4. Both parity measures of B_d for d>=2 are probabilities with full support [0,4^d], without atoms, and all their Hankel and shifted Hankel matrices are positive definite.

## 1. Independent disk factor representation

For j=1,...,d-1 take independent complex variables γ_j with density
\[
\frac j\pi(1-|z|^2)^{j-1}\mathbf1_{|z|<1}
\]
with respect to planar area. Set Z=∏_{j=1}^{d-1}(1-γ_j), X=Z+\bar Z. Every factor is nonzero and |X|<2^d almost surely. By angular orthogonality and the elementary beta integral, E[γ_j^a \barγ_j^b]=0 unless a=b, and E|γ_j|^{2a}=a!j!/(a+j)!. Hence for nonnegative k,l,
\[
\mathbb E[(1-\gamma_j)^k(1-\bar\gamma_j)^l]
=\sum_a\binom{k}{a}\binom{l}{a}\frac{a!j!}{(a+j)!}
=\frac{(k+l+j)!j!}{(k+j)!(l+j)!}.
\]
The last equality is Vandermonde's convolution: rewrite the second binomial and factorial ratio as l!j!/(l+j)! times binom(l+j,l-a). Expanding X^n and using independence gives
\[
\mathbb E X^n=\sum_{k=0}^n\binom nk
\prod_{j=1}^{d-1}\frac{(n+j)!j!}{(k+j)!(n-k+j)!}=A_d(n).
\]
Thus X has the unique compact representing law already found in the torus proof. In particular its support is exactly [-2^d cos^d(π/d),2^d]. This construction is related to classical independent-factor representations of characteristic polynomials, but the mixed-moment identity above proves precisely the needed law directly.

## 2. Conditional circular unimodality

Write 1-γ_j=R_j e^{iΘ_j}. The radii lie in (0,2); each has positive density on this interval. Conditional on the radii, the angles are independent and their circular densities are proportional to
\[
(2R_j\cos\theta-R_j^2)^{j-1}
\mathbf1_{\cos\theta>R_j/2}.
\]
The exponent zero case is interpreted as the indicator of the stated support. These are even and nonincreasing on [0,π]. Circular convolution preserves these two properties. Here is an elementary proof: by the layer-cake representation an even decreasing nonnegative density is a positive superposition of indicators of centered circular arcs (possibly the whole circle). The convolution of two such indicators at angle θ is the intersection length of the first centered arc with the second shifted by θ. This length is even and nonincreasing for 0<=θ<=π. For half-widths a,b with a+b<=π the length is max(0,min(2a,2b,a+b-θ)); if a+b>π use complements, whose half-widths sum to <π, and add the constant 2a+2b-2π. This proves the assertion, including full-circle and empty arcs. Induction therefore gives the same property for the conditional density h of Θ=∑Θ_j modulo 2π.

Put c=2∏R_j. Conditional on the radii, X=c cos Θ has density on (-c,c)
\[
 f_c(x)=\frac{2h(\arccos(x/c))}{\sqrt{c^2-x^2}},
\]
and zero outside. Since arccos(x/c)<arccos(-x/c) for 0<x<c, f_c(x)>=f_c(-x). Integrating over the radii gives a version of ρ_d with the folded difference nonnegative a.e. There are no atoms, because every conditional law is absolutely continuous.

The folded measure is positive on every open subinterval of (0,2^d). Indeed for any x strictly in this range choose all but the first radius sufficiently close to 2, and choose the first radius close to and just above x/(2∏_{j>1}R_j), which is strictly between 0 and 2. These choices can be made so that the sum of the allowed angle half-widths arccos(R_j/2) is strictly less than π/2 (make the widths from j>1 small relative to the strict gap of the first width from π/2). At the same time c>x can be chosen sufficiently close to x so that arccos(x/c) is inside the support, whose density is positive near zero (each factor density is positive on the interior of its centered arc). Thus X has positive conditional density near x while -x lies outside its conditional support. All these conditions persist over a positive-measure open neighborhood of radii, proving the claimed full positive support. The argument works with just one radius as well.

## 3. Exact normalization by uniform-disk cancellation

The crucial integral at the origin is evaluated without any smoothness assumption on the marginal density. For 0<=r<1, expand
\[
\frac{1}{Z+r\bar Z}=\frac1Z\sum_{m=0}^\infty (-r)^m(\bar Z/Z)^m.
\]
The series is dominated in expectation by |Z|^{-1}/(1-r). This is integrable by independence and the fact that |1-z|^{-1} is locally integrable in two dimensions while each disk density is bounded. The expectation of each coefficient factors into
\[
\prod_{j=1}^{d-1}\mathbb E\frac{(1-\bar\gamma_j)^m}{(1-\gamma_j)^{m+1}}.
\]
For m=0 each factor is 1, by angular integration of the geometric series on fixed circles strictly inside the disk. For m>=1 the j=1 factor (uniform disk) is zero. Indeed expand (1-\barγ)^m and integrate the power series (1-γ)^{-(m+1)} angularly at each fixed radius t<1; only equal powers survive. Integrate radially with t^2 uniform on [0,1] to get
\[
\sum_{a=0}^m\frac{(-1)^a\binom ma\binom{m+a}a}{a+1}
=\frac1{m!}\int_0^1\frac{d^m}{dv^m}[v^m(1-v)^m]\,dv=0.
\]
The boundary derivative of order m-1 vanishes at both ends. Angular integration at fixed radius is justified by uniform convergence there; the original integrand is absolutely integrable over the disk since its absolute value is |1-γ|^{-1}. Therefore E[1/(Z+r\bar Z)]=1.

Write Z=R e^{iΘ}, R=∏R_j, and ε=(1-r)/(1+r). Taking real parts and multiplying by (1+r)/2 gives
\[
\frac{1+r}{2}=
\mathbb E\frac{\cos\Theta}{2R(\cos^2\Theta+\epsilon^2\sin^2\Theta)}.
\]
Conditional on the radii, pair the portions of the angular integral at θ and π-θ, using evenness. The integrand for θ∈[0,π/2] becomes
\[
\frac{2(h(\theta)-h(\pi-\theta))\cos\theta}
{2R(\cos^2\theta+\epsilon^2\sin^2\theta)}.
\]
It is nonnegative by circular unimodality, and increases as r increases to 1. Apply monotone convergence over the radii and angles. At the limit the resulting expression is exactly the integral of (ρ_d(x)-ρ_d(-x))/x over x>0 by the conditional density change of variable. Its value is 1. This establishes positivity, integrability, and mass simultaneously; no unjustified principal-value interchange is needed.

## 4. Consequences for all progressions

The odd B_d sequence B_d(2n+1)=A_d(2n) is represented by the pushforward of ρ_d under x↦x². The even B_d sequence has representing density
\[
\frac{\rho_d(\sqrt t)-\rho_d(-\sqrt t)}{2t},\qquad 0<t<4^d.
\]
Its mass is 1 by the preceding normalization, and for n>=1 its moment is ∫x^(2n-1)ρ_d(x)dx=A_d(2n-1)=B_d(2n). Both measures have full support [0,4^d] and no atoms, by Section 2; positive definiteness of all ordinary and shifted Hankel matrices follows by integrating p(t)^2 and t p(t)^2 for nonzero polynomials p. Even-step subsequences are obtained by weighting and a positive integer-power pushforward of one of these two measures. In particular this covers all even-step A_d subsequences as well, since A_d(n)=B_d(n+1).

For d>=3 and odd step b, the compact law of X has strictly negative and positive support. Weight it by X^a and push forward X^b to represent A_d(a+bn). Even a gives a positive measure with negative support; odd a a signed measure negative on some negative interval. Any positive competing measure would have compact support by the even moment bound, hence would equal the signed measure by polynomial approximation. This proves both asserted alternatives. For B_d use the same reasoning with X^(a-1) when a>=1. If a=0 and b odd, a Hamburger measure for B_d(bn) would yield one for B_d(2b+bn) by weighting with t², contradicting the already excluded even positive offset. In d=2 both parity claims strengthen to B_d(n) Stieltjes, since it is the ordinary Catalan sequence. In d=1 B_d is represented by (δ_0+δ_2)/2. A_d is a shift, so all d<=2 progressions are Stieltjes.

## Evidence and scope

The exact checker ../sims/check_folds.py independently verifies the mixed disk moments through j=12,n=30 (5,952 identities), 200 uniform-disk coefficient cancellations, and 840 parity Hankel determinants through d=15 and size 15. These are checks of the formulas only; the proof is all-dimensional. Independent-factor characteristic-polynomial identities are classical (Bourgade–Hughes–Nikeghbali–Yor, arXiv:0706.0333); the dimension-uniform conditional circular folding and normalization are the new candidate contribution. This strengthens the Hoggatt row-sum answer and simplifies the earlier Baxter proof, not another original-problem count. In the proof here no random matrix theorem is used.
