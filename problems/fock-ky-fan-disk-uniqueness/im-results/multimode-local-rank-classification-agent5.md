# Complete local rank classification for balls in multimode Fock concentration

Agent 5, 2026-11-30. Candidate companion theorem, independent review and priority checking pending. No new original-problem count. In contrast with one mode, unrestricted ball optimality fails at every incomplete degree-shell rank in all dimensions at least two. At every complete degree-shell rank balls are strict, quadratically stable local maximizers modulo translations. This does not claim global optimality at complete shells.

## Setup and claims

Use the Fock space on C^d with Gaussian norm and measure dmu=pi^{-d}dV. Its orthonormal monomials are e_alpha(z)=z^alpha/sqrt(alpha!), alpha a nonnegative d-tuple. For a finite-measure set Omega let T_Omega be the positive Toeplitz operator with symbol its indicator, and K_N(Omega) the sum of its first N eigenvalues. The ball B of radius R has volume s=R^{2d}/d!; write t=R². In polar coordinates z=sqrt(u)v with v on the unit sphere S and normalized spherical measure sigma,
\[
 d\mu=\frac{u^{d-1}}{(d-1)!}\,du\,d\sigma=dx\,d\sigma,\qquad x=u^d/d!.
\]
For each L>=0 let D_L=binom(d+L,d), the number of monomials of total degree at most L.

**Theorem.** Fix d>=2, s>0.

1. If D_{L-1}<N<D_L for some L>=1, the ball of volume s is not even a local maximizer of K_N, including among smooth Reinhardt perturbations. There exist arbitrarily small smooth volume-preserving perturbations increasing the value to first order.
2. If N=D_L, then for constants c>0 and epsilon_0>0 depending on d,L,s,
\[
 K_N(B)-K_N(\Omega)\ \ge\ c\,\inf_a\mu(\Omega\triangle(B+a))^2
\]
whenever the translation-invariant symmetric difference is less than epsilon_0. The exponent 2 is optimal. In particular these ranks are exactly the locally maximizing ranks.
3. At a complete degree-shell rank the second-variation coefficient vanishes precisely on translations, after the volume mode is excluded. We give its exact complex-spherical-harmonic diagonalization.

## 1. Ball spectrum and incomplete-shell perturbations

Radial integration and angular orthogonality give the eigenvalue
\[
 b_a(t)=\frac{1}{(a+d-1)!}\int_0^t e^{-u}u^{a+d-1}\,du
\]
for each total degree a, with multiplicity binom(a+d-1,d-1). This strictly decreases with a, since
\[
 b_a-b_b=e^{-t}\sum_{j=a+d}^{b+d-1}\frac{t^j}{j!},\qquad b>a.
\]
At the incomplete-shell rank choose a maximizing monomial projection P that includes all degrees below L and N-D_{L-1} of degree L, including z_1^L/sqrt(L!) but excluding z_2^L/sqrt(L!). Its coherent symbol F_P(z)=exp(-|z|²) sum_{e_alpha in P}|e_alpha(z)|² takes distinct values at R times the two coordinate axes: the lower degrees give identical radial contributions and exactly one of the chosen pure Lth powers survives at the two respective axes. It is thus nonconstant on the boundary.

Put h(v)=F_P(Rv)-integral_S F_P(Rw)d sigma(w). The star-shaped set Omega_epsilon with radial volume coordinate 0<=x<s+epsilon h(v) has measure s for all sufficiently small epsilon and is smooth and Reinhardt. Since P maximizes the Ky Fan variational principle on B,
\[
 K_N(\Omega_\epsilon)-K_N(B)\ \ge\ {\rm Tr}(P(T_{\Omega_\epsilon}-T_B))
 =\epsilon \int_S h(v)^2d\sigma(v)+O(\epsilon^2).
\]
The coefficient is strictly positive, proving claim 1 for every radius.

## 2. Complete-shell spectral expansion

Set N=D_L and let P be the projection onto all polynomials of total degree <=L. The gap b_L-b_{L+1} is positive. For sets Omega with mu(Omega)=s and epsilon=mu(Omega triangle B) small, write V=T_Omega-T_B. The integral coherent-projector representation gives ||V||_1<=epsilon. Resolvent expansion on a fixed contour around the first N eigenvalues (including each full degenerate shell) yields
\[
 K_N(\Omega)-K_N(B)={\rm Tr}(PV)+\mathcal Q(V)+O(\epsilon^3),
 \qquad
 \mathcal Q(V)=\sum_{|\alpha|\le L<|\beta|}
       \frac{|V_{\beta\alpha}|^2}{b_{|\alpha|}-b_{|\beta|}} .
\]
This is the same proof as the one-dimensional companion: expand the resolvent through quadratic order, bound the trace-norm remainder on the contour, then collect residues. Degeneracies within the contour do not affect the inside/outside formula. In particular Q is a bounded nonnegative quadratic form on Hilbert-Schmidt operators.

For a real spherical function h let W(h)=integral_S h(v)|k_{Rv}><k_{Rv}|d sigma(v), where k_z is the normalized coherent vector. The degree-a-to-degree-b block contributes
\[
 \frac{e^{-2t}t^{a+b}}{a!b!(b_a-b_b)}
 \int_S\int_S h(v)h(w)(v\cdot\overline w)^a(\overline v\cdot w)^b
       d\sigma(v)d\sigma(w).
\]
Here the multinomial identity sums the products of monomial kernels.

## 3. Exact spherical spectrum

Write H_{p,q} for restrictions to S of complex harmonic polynomials homogeneous of degree p in v and q in conjugate v. Their orthogonal direct sum is dense in L²(S) (ordinary harmonic polynomial decomposition, further separated by the global phase). Let h_{p,q} be the orthogonal components. The integral operator with kernel (v dot conjugate w)^a(conjugate v dot w)^b has eigenvalue zero on H_{p,q} unless a=p+l, b=q+l for an integer l>=0, in which case it has eigenvalue
\[
 \frac{a!b!(d-1)!}{l!(d+p+q+l-1)!}.
\]
For completeness, write the harmonic polynomial as a tensor symmetric in its p holomorphic and q antiholomorphic slots. Harmonicity says all contractions between these two types of slots vanish. Integrate first against a standard complex Gaussian G. Wick expansion pairs holomorphic and antiholomorphic factors. All p holomorphic factors of the harmonic polynomial must contract against the a conjugate G slots in the kernel, and all q conjugate factors against its b holomorphic slots: an internal contraction vanishes by harmonicity. The remaining l slots of each type contract mutually. Counting contractions gives a!b!/l! times the polynomial evaluated at v, multiplied by |v|^{2l}. Gaussian radial integration divides by E|G|^{2(p+q+l)}=(d+p+q+l-1)!/(d-1)!, proving the spherical eigenvalue. The zero cases follow by unmatched slots.

Since b>a in Q, for real h the exact formula is
\[
 \mathcal Q(W(h))=\sum_{q>p\ge0} A_{p,q}\|h_{p,q}\|_2^2,
\quad
 A_{p,q}= e^{-t}(d-1)!
 \sum_{\substack{l\ge0\\p+l\le L<q+l}}
 \frac{t^{p+q+2l}}
 {l!(d+p+q+l-1)!\sum_{j=p+l+d}^{q+l+d-1}t^j/j!}.
\]
In particular diagonal types p=q make no contribution. The conjugate types have equal norms for real h.

The radial coherent symbol of P is F(u)=e^{-u}sum_{a=0}^L u^a/a!. In the volume variable x its derivative at s is -c_0, where
\[
 c_0=e^{-t}\frac{(d-1)!\,t^{L-d+1}}{L!}>0.
\]
We prove the sharp spectral gap
\[
 A_{0,1}=c_0,\qquad
 \sup_{q>p,\ (p,q)\ne(0,1)} A_{p,q}<c_0.
\]

Put k=q-p>=1 and a=p+l. The term in A_{p,p+k}, at the same a, is the term in A_{0,k} multiplied by
\[
 \frac{a!}{(a-p)!}\,\frac{(d+a+k-1)!}{(d+a+k+p-1)!}.
\]
This is <=1, strictly less than 1 if p>0, and the sum is over a subset of the indices for A_{0,k}. Thus it suffices to bound the latter, with strictness for p>0 whenever A_{p,p+k}>0.

Let v_a=t^a/a! and w_a=t^{a+d-1}/(a+d-1)!. Then
\[
 A_{0,k}=e^{-t}(d-1)!t^{1-d}
       \sum_{a=\max(0,L-k+1)}^L
       v_a\frac{w_{a+k}}{\sum_{j=a+1}^{a+k}w_j}.
\]
Because w_j/v_j decreases in j, each ratio is bounded by the analogous ratio with v, with strict inequality for d>1 and k>1. The Poisson weights v are strictly log-concave. Choose the supporting geometric sequence B_a=v_L r^{a-L} with r between v_{L+1}/v_L and v_L/v_{L-1} (for L=0 take r>v_1/v_0). Thus C_a=v_a/B_a<=1 with equality only at L and log C_a concave. For a<=L<a+k, each C_j for a<=j<=a+k is at least C_a C_{a+k}, by log-concavity and C<=1. It follows that
\[
 \frac{v_a v_{a+k}}{\sum_{j=a+1}^{a+k}v_j}
 \le \frac{B_a B_{a+k}}{\sum_{j=a+1}^{a+k}B_j}.
\]
The sum of the right-hand side over a=L-k+1,...,L (allowing negative geometric indices) is exactly v_L, by the finite geometric-series formula. For k=1 the original expression equals v_L, whereas for k>1 it is strictly less, using the strict log-concavity or the ratio comparison above. Finally A_{0,k}->0 as k->infinity from the displayed finite sum (a<=L fixed, w_{a+k}->0); for each k, only p<=L can contribute. This proves a uniform strict gap gamma>0 away from (0,1).

For real mean-zero h, the quadratic loss for the boundary perturbation x=s+epsilon h is
\[
 \frac{c_0}{2}\|h\|_2^2-\mathcal Q(W(h)).
\]
By the gap it vanishes precisely for real linear spherical functions, i.e. translations to first order, and bounds the squared norm off these modes by a positive constant. This establishes claim 3, including arbitrary smooth volume-coordinate perturbations.

## 4. Local stability for arbitrary measurable sets

Here are details transferring the gap to arbitrary nearby sets, rather than only smooth or star-shaped perturbations.

Center Omega at a geometric median, minimizing integral_Omega (|z-a|-|z|)dmu. This function is finite, convex and coercive for a set of positive finite measure: the integrand is bounded by |a| and the mass in a fixed large ball gives coercivity. Its gradient exists because the diagonal point is null and the difference quotients are bounded by 1. At a minimizer integral_Omega (z-a)/|z-a| dmu=0. If Omega initially differs from B by epsilon_0 in measure, its gradient differs uniformly from the ball gradient by <=epsilon_0. The ball gradient is radial, and at its center has derivative
\[
 \int_B\frac{I-\widehat z\widehat z^T}{|z|}\,d\mu
 =\frac{R^{2d-1}}{d!}I.
\]
It is nonzero away from the center and radial monotonicity follows by convexity. Hence every geometric median is at distance O(epsilon_0) from the ball center. Translation of a ball changes its indicator in L¹ by O(|a|), so after centering the symmetric difference epsilon is still O(epsilon_0), and its angular first moments vanish.

Work in volume coordinates x. Fix small delta>0. Let L_far denote the total symmetric-difference mass outside |x-s|<=delta. At each v define p(v),m(v) to be the excess and missing radial lengths in the shell, and h=p-m. Then
\[
 \int(p+m)=\epsilon-L_{\rm far},\quad
 \int(p^2+m^2)\ge(\epsilon-L_{\rm far})^2/2,\quad
 \|h\|_2^2\le\int(p^2+m^2).
\]
Every linear spherical moment of h is O(L_far), since the complete difference has zero first moments and the omitted mass is L_far. In particular the squared norm of its translation projection is O(L_far²). The mean need not vanish for the shell function, but the mean contributes nothing to Q.

The linear deficit obeys
\[
 -{\rm Tr}(PV)\ge \frac{c_0-\omega(\delta)}2\int(p^2+m^2)+c_\delta L_{\rm far},
\]
where omega(delta)->0 and c_delta>0. Indeed within the shell the radial symbol derivative is uniformly close to -c_0, and the minimum first moment of missing/excess length occurs adjacent to the boundary. Away from the shell the strictly decreasing radial symbol gives a fixed positive penalty per mass. Coherent projectors are Lipschitz in trace norm on the compact radial shell uniformly in angle, hence ||V-W(h)||_1<=C delta epsilon+L_far. Boundedness of Q gives
\[
 |\mathcal Q(V)-\mathcal Q(W(h))|
 \le C\delta\epsilon^2+C\epsilon L_{\rm far}.
\]
The spherical gap and real conjugacy imply
\[
 \mathcal Q(W(h))\le\frac{c_0-\gamma}{2}\|h\|_2^2+O(L_{\rm far}^2).
\]
Combine with the quadratic spectral expansion. Choose delta small to make omega(delta) and C delta small compared with gamma, then epsilon small compared with c_delta. The resulting lower bound for K_N(B)-K_N(Omega) is
\[
 c_1(\epsilon-L_{\rm far})^2+c_2 L_{\rm far}
      -o_\delta(1)\epsilon^2-O(\epsilon^3),
\]
with positive c_1,c_2 and the first small term controllably small. More explicitly the O(L_far²+epsilon L_far) terms are absorbed by c_delta L_far/2. If L_far<=epsilon/2 use the first term; otherwise use the second. This proves a positive multiple of epsilon², hence also the asserted square of the infimum over translations. The proof does not require the global ball inequality.

For sharpness take a nonzero real harmonic quadratic h of mean zero and orthogonal to translations, and the smooth volume-coordinate perturbation x=s+epsilon h. Its deficit is nonnegative by local stability and O(epsilon²) using the fixed projection P and Taylor expansion. Its symmetric difference from B is |epsilon| integral|h|. A translating ball that achieves o(|epsilon|) error would have translation vector O(|epsilon|) by the triangle inequality and the linear first-order difference for balls; its leading boundary change is linear spherical, orthogonal to h. Testing the difference against bounded h yields a contradiction, because the perturbation's h moment is epsilon integral h² while the translated ball's moment is O(epsilon²). Thus asymmetry is comparable to |epsilon| and the exponent cannot be reduced.

## Scope and next directions

Nicola–Riccardi–Tilli, arXiv:2607.20965v1 §5.1.1, discuss the multidimensional concentration problem and existence of extremizers. Their explicit ball-optimality conjecture in the introduction is one-dimensional; this companion does not misattribute a multidimensional conjecture to them. The incomplete-shell instability establishes a general obstruction even within the Reinhardt class, while complete shells are locally stable at every radius. Whether complete-shell balls are globally optimal for d>=2 remains open here; the one-mode amplifier majorization cannot simply be assumed in multiple modes. The calculation uses only elementary Gaussian moments, spherical harmonic decomposition, and compact-operator perturbation theory, not any multimode passive-state conjecture. Scoped source search found no general rank classification; priority and independent mathematical review pending.
