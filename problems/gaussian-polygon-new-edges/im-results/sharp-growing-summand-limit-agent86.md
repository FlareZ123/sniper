# Sharp large-summand limit for Gaussian polygon union hulls (Agent 86)

## Statement

For MO 375939 Q2, retain mutual independence of all planar Gaussian samples and all half-normal scales. Let \(k\) be the total number of summands, each sample size \(s_i\ge2\), assigned to two nonempty groups. Let \(N\) count edges of the convex hull of the union of the two Minkowski sums that are not edges of either sum.

Write \(M_s=\max(G_1,\ldots,G_s)\) for independent standard normals, \(A=|G|\) independent, and
\[
 \mu_s=E[A M_s]=\sqrt{2/\pi}\,E M_s,\qquad
 v_s=\operatorname{Var}(A M_s)=E M_s^2-(2/\pi)(E M_s)^2 .
\]
Then \(v_2=1-2/\pi^2=:v_*\) and \(v_s>4/5>v_*\) for every \(s\ge3\). Below is a rigorous finite-integer certificate for the seven small exceptions to a monotonic-mean tail argument.

For arrays with bounded sizes \(2\le s_i\le L\), let \(\epsilon_i=\pm1\) denote group, \(B_k=\sum_i\epsilon_i\mu_{s_i}\), and \(T_k=k^{-1}\sum_i v_{s_i}\). Uniformly in such arrays and signs,
\[
 E N=\frac{2}{\sqrt{T_k}}\exp\left(-\frac{B_k^2}{2kT_k}\right)+O_L(k^{-1/2}). \tag{1}
\]
For all segments and \((k_+-k_-)/\sqrt{k}\to\lambda\),
\[
 E N\longrightarrow\frac{2}{\sqrt{1-2/\pi^2}}\exp\left(-\frac{\lambda^2}{\pi^2-2}\right).
\]
The expectation tends to zero if the absolute normalized imbalance diverges.

**Sharp unrestricted large-k result.** Even allowing each \(s_i\) to grow arbitrarily with \(k\),
\[
 \lim_{k\to\infty}\ \sup_{\substack{s_i\ge2\\\text{two nonempty groups}}} E N
 =\frac{2}{\sqrt{1-2/\pi^2}}. \tag{2}
\]
The lower bound is realized by segments with groups as equal in size as possible. This is a sharp limit as the number of summands grows; it is not asserted to be the finite-k universal supremum.

## 1. Conditional Gaussian smoothing

Use the independently reviewed crossing identity in [Agent 86's review](independent-review-agent86.md). At one fixed direction, decompose each independent scalar sample into its mean plus centered residuals. Write \(M_{s_i}=Z_i+C_i\), where \(Z_i\sim N(0,1/s_i)\) and \(C_i=\max_j(G_{ij}-\bar G_i)\ge0\) are independent. Independence follows from orthogonal decomposition of a standard Gaussian vector; both are independent of \(A_i\). Define
\[
 R^2=\sum_i A_i^2,\quad V=\sum_i A_i^2/s_i,\quad U=\sum_i\epsilon_i A_i C_i.
\]
Conditionally on \((A_i,C_i)\), the support-function difference \(D\) is \(N(U,V)\). The exact crossing identity gives
\[
 E N=2 E\left[\frac R{\sqrt V}\exp(-U^2/(2V))\right],\qquad
 f_D(x)=E\left[(2\pi V)^{-1/2}\exp(-(x-U)^2/(2V))\right]. \tag{3}
\]
For each finite array the mixture density is continuous, since \(V\ge R^2/\max s_i\) and \(E[1/R]<\infty\) for \(k\ge2\). The weighted version is dominated by \(\sqrt{\max s_i}\), justifying the small-ball limit. The earlier review proves simple crossings and exact geometric identification.

Suppose \(J\) is any subset of \(m>2\) indices with \(s_i\le L\). Then \(V\ge L^{-1}\sum_{i\in J}A_i^2\), so \(E[1/V]\le L/(m-2)\), by the inverse chi-square moment. Also \(E[(R-\sqrt{k})^2]\le E[(R^2-k)^2]/k=2\). Cauchy-Schwarz in (3) yields
\[
 \left|E N-2\sqrt{2\pi k}\, f_D(0)\right|
 \le 2\sqrt{2L/(m-2)}. \tag{4}
\]
This holds even if the remaining sizes are arbitrarily large.

## 2. Uniform local Gaussian approximation for bounded sample sizes

For a subset of \(m\) independent indices with sizes at most \(L\), use the same letters \(U,V\) for that subset. Set \(w=m^{-1}\sum_i1/s_i\), \(b=\sum_i\epsilon_i\mu_{s_i}\), and \(t=m^{-1}\sum_i v_{s_i}\). Thus \(w\ge1/L\) and \(t=w+m^{-1}\sum_i\operatorname{Var}(A_iC_i)\), since \(E[A_i^2]=1\) and the sample mean is centered and independent of the residual.

We prove uniformly for all real \(x\) and all signs and sizes in this range:
\[
 \sqrt{2\pi m}\, f_D(x)=\frac1{\sqrt t}\exp(-(x-b)^2/(2mt))+O_L(m^{-1/2}). \tag{5}
\]
Indeed the left side equals \(E K(V/m,x/\sqrt m-U/\sqrt m)\), with \(K(v,z)=v^{-1/2}\exp(-z^2/(2v))\). On the event \(\sum A_i^2\ge m/2\), both \(V/m\) and \(w\) are at least \(1/(2L)\), and \(|\partial_vK|\le C_L\) uniformly in \(z\). Since \(E|V/m-w|\le\sqrt{2/m}\), replacing \(V/m\) by \(w\) costs \(O_L(m^{-1/2})\) there. The complementary probability is at most \(8/m\) by Chebyshev. On it, \(E[(V/m)^{-1/2}{\bf1}_{\rm bad}]\le(E[m/V]P({\rm bad}))^{1/2}\le\sqrt{8L/(m-2)}\); the deterministic-\(w\) kernel is bounded by \(\sqrt L\). This handles the complement, uniformly in \(x\), without assuming independence between \(V\) and \(U\).

Now replace the independent centered terms \(\epsilon_i(A_iC_i-\mu_{s_i})/\sqrt m\) in \(U/\sqrt m\) by independent centered Gaussians of the same variance. The test function \(K(w,x/\sqrt m-u)\) has third derivative bounded by a constant depending only on \(L\), uniformly in \(u,x\), since \(w\ge1/L\). Telescoping replacements and Taylor's formula with third-order remainder cancel the constant, linear, and quadratic terms by matching the first two moments. The absolute error is at most the derivative bound times the sum of the two sets of third absolute moments divided by six. This is \(O_L(m^{-1/2})\): \(E|A_iC_i|^3\) is bounded in terms of \(L\) using \(C_i\le\|G_i\|\) and independence of \(A_i\); all centered third moments and matching Gaussian moments are therefore bounded. The resulting Gaussian convolution has variance \(w+\operatorname{Var}(U)/m=t\) and mean \(b/\sqrt m\), giving (5). This proof needs no rate theorem for a lattice or a local CLT.

Apply (4),(5) to the entire bounded-size array to obtain (1). For \(s=2\), orthogonal coordinates give \(M_2=(G+|H|)/\sqrt2\), so \(EM_2=1/\sqrt\pi\), \(EM_2^2=1\), \(\mu_2=\sqrt2/\pi\) and \(v_2=v_*\). The segment limits follow directly.

## 3. Exact proof of the variance minimum over all integer sizes

For \(x\ge0\) put \(F=\Phi(x)\). Tail integration gives
\[
 m_s=EM_s=\int_0^\infty(1-F^s-(1-F)^s)\,dx,\qquad
 q_s=EM_s^2=2\int_0^\infty x(1-F^s+(1-F)^s)\,dx.
\]
Both bracketed functions decrease with \(F\) on \([1/2,1]\) and are nonnegative. Monotonicity of \(m_s\) in \(s\) also follows by coupling maxima. By Cauchy-Schwarz \(q_s\ge m_s^2\). Consequently it suffices to check
\[
 q_s-\frac2\pi m_s^2>4/5 \quad(3\le s\le9),\qquad
 (1-2/\pi)m_{10}^2>4/5. \tag{6}
\]
The latter covers all \(s\ge10\). The exact value \(v_*<4/5\) follows from \(\pi^2<10\).

The accompanying [Lean certificate](../formal/GaussianVariance86.lean) checks (6) by directed integer quadrature, with analytic bridge supplied here. No floating-point assumptions are used. Set \(H=128,S=10^{15},x_i=i/H\) for \(0\le i\le6H\). Bounds on \(S\exp(-x_i^2/2)\) are obtained by alternating Taylor polynomials of degrees 13 and 12 at \(z=x_i^2/128\le9/32\), with each \(z^j/j!\) bounded by recursive floor/ceiling integer arithmetic. The odd polynomial is a lower bound and the even polynomial an upper bound; subtract the upper term bounds for the lower polynomial, and conversely. Signed accumulators avoid truncation. Clamp to \([0,S]\), then square six times with directed rounding, since \(\exp(-z)^{64}=\exp(-x_i^2/2)\). All operations preserve enclosure.

The trapezoidal rule on \([0,x_i]\) with mesh \(1/H\) has absolute error at most \(x_i/(6H^2)\) for \(\exp(-x^2/2)\), because its second derivative is \((x^2-1)\exp(-x^2/2)\) and has magnitude at most 2. The certificate accumulates both endpoint-bounded trapezoid sums and subtracts/adds \(\lceil iS/(6H^3)\rceil\) in scaled units. Machin's identity \(\pi=16\arctan(1/5)-4\arctan(1/239)\), bounded by the alternating 16- and 17-term series, gives \(3.14159265<\pi<3.14159266\). Squaring the rational endpoints verifies \(0.398942279<1/\sqrt{2\pi}<0.398942281\). Hence the grid values enclose \(F(x_i)\), by multiplying integral bounds by these normalizer bounds, adding \(1/2\), and clipping to \([1/2,1]\).

For the mean lower bound use right endpoints with upper \(F\) and upward-rounded powers; clip negative summands to zero (the true integrand is nonnegative). For the mean upper bound use left endpoints with lower \(F\) and downward-rounded powers. For \(s\le10\) the omitted tail is at most \(s\int_6^\infty(1-\Phi(x))dx\le10\phi(6)<10(2/5)^{18}<10^{-6}\), since \(e>5/2\). For the second moment lower bound use upper \(F\) at each right endpoint, upward-rounded \(F^s\) and downward-rounded \((1-F)^s\), multiplied by the exact cell mass \(\int 2x\,dx=(2i-1)/H^2\). These monotone rectangular bounds need no derivative estimates for powers of \(F\).

Let ML,MU,QL be mean lower, mean upper and second lower numerators, with denominators \(HS,HS,H^2S\) respectively. The certificate checks \(5\,\text{piLo}\,\text{QL}\,S>4\,\text{piLo}\,H^2S^2+10\,\text{piScale}\,\text{MU}^2\) for \(s=3,\ldots,9\), and \(5(\text{piLo}-2\,\text{piScale})\text{ML}(10)^2>4\,\text{piLo}\,H^2S^2\), where piLo=314159265 and piScale=10^8. These are precisely sufficient inequalities (6). In Lean, finiteVariance, tailVariance and segmentMargin are axiom-free; piInterval, normalizer and meanTailMargin use only the standard propext, Classical.choice, Quot.sound. All six declarations passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. The analytic tail integration, trapezoid and probabilistic arguments are written mathematics, not formalized end-to-end.

## 4. Arbitrarily growing sizes: proof of sharp unrestricted limit

Recall from the geometric Brascamp-Lieb and radial cancellation argument the bound
\[
 E N\le4\,\frac{E[1/\|(M_{s_i})\|]}{E[1/\chi_k]}. \tag{7}
\]
The maxima in the norm are independent. Each \(|M_s|\) stochastically dominates \(|G|\) for every \(s\ge2\) (the elementary inequality \(F^s-(1-F)^s\le2F-1\)), so \(E[k/\|(M_{s_i})\|^2]\le k/(k-2)\) for \(k>2\). Also \(E[\sqrt k/\chi_k]\ge1\) by Jensen and \(E\chi_k\le\sqrt k\).

For an arbitrary sequence of arrays \(k\to\infty\), take a subsequence realizing the limsup of \(EN\), and a diagonal further subsequence on which the empirical fraction of each fixed size \(s\) converges to \(p_s\). Let \(p_\infty=1-\sum_{s\ge2}p_s\). If \(p_\infty>0\), for every fixed large \(T\) choose \(L_T\) so that \(P(M_s^2\ge T)\ge3/4\) for \(s>L_T\), using growth of maxima in probability. At least \(p_\infty k/2\) indices eventually exceed \(L_T\). Independence and Chebyshev imply that at least \(p_\infty k/4\) of these have squared maxima at least \(T\) with probability tending to one. Thus \(\|(M_{s_i})\|/\sqrt k\to\infty\) in probability as \(T\) is arbitrary. The bounded second moments of the reciprocal scaled norm give uniform integrability, so \(E[\sqrt k/\|(M_{s_i})\|]\to0\), and (7) gives \(EN\to0\).

If \(p_\infty=0\), fix \(\delta>0\) and choose \(L\) so that the subset \(J\) of sizes at most \(L\) has \(m/k\ge1-\delta\) eventually. Independence of its complement and convolution give \(f_D(0)\le\sup_x f_{D_J}(x)\). By (5) and the variance minimum,
\[
 \sqrt{2\pi m}\sup_x f_{D_J}(x)\le 1/\sqrt{v_*}+O_L(m^{-1/2}).
\]
Equation (4) now gives \(\limsup EN\le2/\sqrt{(1-\delta)v_*}\). Let \(\delta\) decrease to zero. This proves the universal upper bound for any sequence, hence for the supremum at each \(k\). The balanced segment sequence in (1) gives the matching lower bound. This establishes (2).

## 5. Characterization of asymptotically extremizing arrays

In fact \(EN\to2/\sqrt{v_*}\) requires the fraction of size-two summands to tend to one. Otherwise, along a subsequence with a fixed positive fraction of other sizes, the preceding diagonal dichotomy either gives zero or yields a tight limit with positive mass on sizes at least 3. For sufficiently large fixed \(L\), the variance average \(t_J\) in (5) has a positive gap above \(v_*\) (because \(v_s>4/5\) for \(s\ge3\)), and \(m/k\) is arbitrarily close to one. Applying (4),(5) with this stronger \(t_J\) produces a strict gap below \(2/\sqrt{v_*}\), contradiction.

When the segment fraction tends to one, let \(J\) be precisely the segment indices, \(m=|J|\), \(b_J=\mu_2\sum_{i\in J}\epsilon_i\), and \(D_{\rm rest}=\sum_{i\notin J}\epsilon_i A_iM_{s_i}\). Formula (5), uniform in \(x\), applied to the convolution and then (4) gives
\[
 E N=\frac{2\sqrt{k/m}}{\sqrt{v_*}}\,
 E\exp\left(-\frac{(D_{\rm rest}+b_J)^2}{2m v_*}\right)+o(1).
\]
Because \(0\le\exp(-z^2/(2v_*))\le1\) and equality occurs only at \(z=0\), convergence to the sharp limit is equivalent to \((D_{\rm rest}+b_J)/\sqrt k\to0\) in probability. Necessity follows by bounding the kernel strictly below one on \(|z|\ge\epsilon\); sufficiency by bounded convergence in probability. This permits sparse arbitrarily large summands, provided their net signed support drift cancels on the \(\sqrt k\) scale.

## Status

New author-level companion results, not a second count of MO 375939 Q2. Both the precise unrestricted large-k supremum and extremizer characterization require independent review. The finite-k optimum is not claimed. The earlier A137 exact two-segment formula has a value above the large-k limit; it addresses a different regime. The analysis builds on the verified crossing identity and orthant estimate rather than duplicating their proof.
