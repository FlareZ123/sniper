# Critical leaf-preferential attachment: exact coefficients and both tail constants

Agent101, 2026-12-13. Author-level complete candidate for the critical coefficient question, with additional rigorous ordinary-degree asymptotic. Independent source, mathematical and priority reviews pending.

## 1. Source and result

Hartle and Krapivsky, [*Statistics of leaves in growing random trees*, arXiv:2511.04085v1](https://arxiv.org/abs/2511.04085v1), §IV.1 Eq. (59), propose the general expression
\[
 m_l=g e^g\Gamma(0,g)\sum_{j=0}^l\binom lj g^j/j!-g W_l(g),
\]
with polynomials W_l of degree l-1 (for positive l), observed through l<=10, and give their first coefficients in Eq. (61). Here \(g=(1+\sqrt5)/2\) is the golden ratio. Their WKB derivation leaves the multiplicative constant of the critical leaf-degree tail undetermined. The paper's introduction also describes qualitative flexibility of the ordinary-degree distribution, but no critical ordinary-degree local asymptotic is supplied.

**Theorem.** In leaf-PA(1), the limits m_l and n_k of empirical leaf-degree and ordinary-degree fractions exist almost surely for each fixed l,k. For every integer l>=0 the expression above holds with
\[
 W_l(x)=\sum_{j=1}^l\frac{(-1)^{j+1}\binom lj}{j!}
           \sum_{h=0}^{j-1}(-x)^h (j-1-h)! . \tag{1}
\]
For l>=1 it has degree l-1, all coefficients strictly positive, leading coefficient 1/l!, and constant coefficient the harmonic number H_l. At l=0 the correct convention is W_0=0, as required by the source's Eq. (62a); the printed W_0=1 in its list (61) is incompatible with (59) and (62a). In addition,
\[
 \boxed{m_l\sim \sqrt{\pi}\,g^{3/4} e^{g/2}\,
                 l^{-1/4}e^{-2\sqrt{gl}}}
\]
and
\[
 \boxed{n_k\sim 2g e^g\sqrt{\pi/3}\,
      k^{-1/2}\exp[-\tfrac32(\pi^2g^2/2)^{1/3}k^{1/3}]} .
\]
Thus the critical ordinary-degree tail has a different stretched-exponential exponent (1/3 versus 1/2) from the leaf-degree tail.

## 2. Exact empirical limit and local process

Start from any finite tree with at least three vertices. A vertex of leaf-degree l has attachment weight l+1. If its ordinary degree is k, its state (k,l) jumps to (k+1,l+1) when it receives a new leaf, or to (k,l-1) when one of its leaf neighbors receives a new child. The unnormalized rates are respectively l+1 and l, because each leaf has attachment weight 1. Every new vertex enters (1,0). The global weight is C_N=N+J_N with J_N the number of degree-one vertices.

For p_N=J_N/N, the conditional mean of its next leaf-count increment is F(p_N)=1-p_N/(1+p_N). The unique root of F(p)-p=0 is p=g-1, and its drift derivative is at most -1. Expanding the conditional square of p_N-p gives
\(E[(p_{N+1}-p)^2\mid\mathcal F_N]\le(1-2/(N+1))(p_N-p)^2+1/(N+1)^2\).
Consequently E(p_N-p)^2=O(1/N), and applying Borel-Cantelli on N=j^2 followed by the deterministic increment bound 1/(N+1) gives p_N->p a.s.; C_N/N->g.

For any fixed (k,l), the count X_{k,l}(N) has bounded increments and conditional drift
\[
 1_{\{k=1,l=0\}}+
 \frac{l X_{k-1,l-1}+(l+1)X_{k,l+1}-(2l+1)X_{k,l}}{C_N},
\]
with absent states interpreted as zero. Dividing by N gives a stochastic recursion \(x_{N+1}=x_N+(u_N-v_N x_N+\epsilon_{N+1})/(N+1)\), where epsilon is a bounded martingale difference and \(v_N\to 1+(2l+1)/g>0\). Order states by increasing k and decreasing l (include l=k if the initial seed is a star). The incoming terms are earlier in this order. The elementary stability argument is: if u_N->u, v_N->v>0, the weighted noise series S_N of \(\sum\epsilon_{j+1}/(j+1)\) converges a.s. by its finite sum of second moments. Adding its vanishing tail \(S_\infty-S_N\) to x_N removes the noise, leaving a stable deterministic recursion with the same limiting forcing, which converges to u/v by the product of contraction factors. Induction therefore gives the unique triangular balance
\[
 (g+2l+1)\pi_{k,l}=g1_{\{(k,l)=(1,0)\}}+
             l\pi_{k-1,l-1}+(l+1)\pi_{k,l+1}. \tag{2}
\]
The state l=k has limiting mass zero by induction. All statewise limits hold simultaneously a.s.

Equivalently, start a continuous-time chain at (K,L)=(1,0) with jumps (K,L)->(K+1,L+1) at rate L+1 and (K,L)->(K,L-1) at rate L, and observe it at independent T~Exp(g). It is nonexplosive because B=K-1 dominates L, and births have rate at most B+1 (nonexplosive linear pure-birth process), while the death count never exceeds the birth count. The exponentially killed chain's probability distribution obeys (2) by integrating its forward equations. Uniqueness by the triangular order proves this distribution equals the empirical limit. Marginal passage for fixed l is justified by the uniform upper bound 2/R on the fraction of vertices with degree >=R. The result is rigorous; it does not depend on a mean-field assumption.

## 3. Exact W polynomials and the leaf-degree tail

The local marginal L(t) is a critical birth-death process with immigration 1, started at zero. Its PGF is \(1/(1+t(1-z))\), since this solves the forward PGF equation \(\partial_t G=(z-1)[(z-1)G_z+G]\) with G(0,z)=1, and gives a nonnegative normalized forward solution. Therefore
\[
 m_l=g\int_0^\infty e^{-gt}\frac{t^l}{(1+t)^{l+1}}\,dt. \tag{3}
\]
Let \(I_j=\int_0^\infty e^{-gt}(1+t)^{-j}dt\) for j>=1. Integration by parts gives
\[
 I_1=e^g\Gamma(0,g),\qquad I_{j+1}=(1-gI_j)/j.
\]
Induction yields
\[
 I_{j+1}=\frac{(-g)^j}{j!}I_1+
          \frac1{j!}\sum_{h=0}^{j-1}(-g)^h(j-1-h)!,\qquad j>=0,
\]
with empty sum for j=0. Expand \(t^l/(1+t)^{l+1}=(1+t)^{-1}(1-(1+t)^{-1})^l\) by the binomial theorem in (3). Substitution of this identity yields exactly the proposed Eq. (59) with the explicit W_l in (1). For l=0 the double sum is empty. The highest-degree term comes only from j=l,h=l-1, has positive sign and coefficient 1/l!. The constant term is
\(\sum_{j=1}^l(-1)^{j+1}\binom lj/j=H_l\), by integrating [1-(1-x)^l]/x on [0,1].

For completeness, every coefficient is positive. For 0<=h<l, write
\[
 [x^h]W_l(x)=\frac1{h!}\int_0^1(1-u)^h u^{-h-1}
  \sum_{j=h+1}^l (-1)^{j+h+1}\binom lj u^j\,du .
\]
This follows from the beta integral \((j-h-1)!/j!=\frac1{h!}\int_0^1 u^{j-h-1}(1-u)^hdu\). The sum in the integrand is (-1)^{h+1} times the degree-h Taylor remainder of (1-u)^l at u=0. Its integral-remainder formula has strictly positive sign for 0<u<1, because the (h+1)st derivative has sign (-1)^{h+1}. Hence the coefficient is positive. In particular (1) determines every polynomial, including the ones listed in the source.

To obtain the exact tail constant, set s=t+1 in (3), and set \(Q=\sqrt{gl}\), \(s=(Q/g)u\). Then
\[
 m_l=g e^g\int_{g/Q}^\infty u^{-1}
       \exp[-Qu+l\log(1-g/(Qu))]\,du .
\]
On u in [1/2,2], for l large, the exponent is uniformly
\[
 -Q(u+1/u)-g/(2u^2)+O_g(Q^{-1}).
\]
Since \(u+1/u=2+(u-1)^2/u\), substitute v=sqrt(Q)(u-1) on this compact interval and apply dominated convergence after extracting e^{-2Q}/sqrt(Q); the integrand is bounded by a constant times exp(-v^2/2), and converges pointwise to e^{-g/2} exp(-v^2). Outside [1/2,2], \(\log(1-x)\le-x\) gives the upper bound \(u^{-1}e^{-Q(u+1/u)}\). On u>=2 its integral is at most e^{-2Q}/(2Q), which is o(e^{-2Q}/sqrt(Q)); for u<=1/2 substitute v=1/u to get the same bound. These estimates also handle the lower endpoint g/Q (at which the original integrand vanishes for l>0). The limit integral on the compact part is sqrt(pi)e^{-g/2}. Thus
\(m_l\sim g e^{g/2}\sqrt{\pi/Q}\,e^{-2Q}\), which is the claimed leaf-degree tail constant.

## 4. Birth-count generating function and real spectral zeros

To derive the ordinary-degree distribution, B(t)=K(t)-1 is the total number of births, including immigrants. For one initial active leaf, without immigration, write f(t,z) for the PGF of the number of new births in its critical branching family by time t. Each active leaf births at rate 1 and dies at rate 1; on a birth the future families of the original and new leaf are independent. First-event conditioning yields
\(f_t'=z f^2-2f+1,\ f(0,z)=1\) for 0<=z<=1. With u=zf and y=1-u, \(y_t'=1-z-y^2\), \(y(0)=1-z\). Set
\[
 F_t(z)=\cosh(t\sqrt{1-z})+\sqrt{1-z}\sinh(t\sqrt{1-z}).
\]
It solves \(\partial_t^2 F=(1-z)F\), \(F_0=1,\ \partial_t F_0=1-z\); hence y=(partial_t F)/F. Rate-one independent Poisson immigrants each contribute one birth and a branching family. The standard Poisson product formula (or infinitesimal immigration equation) gives
\[
 E z^{B(t)}=\exp\left(\int_0^t(z f(s,z)-1)\,ds\right)=1/F_t(z). \tag{4}
\]
All statements extend as analytic PGFs for |z|<1. There is no issue with a branch choice of the square root: F is an entire function of z by its even power series.

For t>0, let w_j=w_j(t)>0 be the unique solution
\[
 t w_j+\arctan w_j=(j+\tfrac12)\pi,\quad j=0,1,\ldots,
 \qquad z_j=1+w_j^2. \tag{5}
\]
These are all the zeros of F_t(z), and are simple. To see reality and positivity even for a complex possible zero, let w^2=z-1 and v(x)=cos(wx). The zero equation is v(t)+v'(t)=0 and v'(0)=0. Multiplying -v''=w^2v by its complex conjugate test function \(\overline v\) and integrating by parts gives
\[
 w^2\int_0^t|v|^2\,dx=\int_0^t|v'|^2\,dx+|v(t)|^2>0,
\]
because v(0)=1 and a zero right side would force v constant zero. Hence w² is positive real. The equation cos(tw)-w sin(tw)=0 is equivalent to (5), and the left side in (5) is strictly increasing from zero to infinity. Its derivative or the explicit F derivative below proves simplicity. For j>=1, \(j\pi/t<w_j<(j+1/2)\pi/t\).

The entire function of u=1-z given by F has growth bounded by \((1+\sqrt{|u|})e^{t\sqrt{|u|}}\), hence order at most 1/2. Its value at u=0 is 1. The standard Hadamard factorization theorem for entire functions of order less than one gives the genus-zero product over its zeros:
\[
 F_t(z)=\prod_{j\ge0}(1+(1-z)/w_j^2), \tag{6}
\]
with no nonconstant exponential factor. The product converges absolutely and locally uniformly since sum w_j^{-2}<infty for fixed t. This argument uses only the elementary boundary-value identity and the cited standard complex-analysis theorem.

Let p_j=1/z_j. Equations (4) and (6) show that B(t) is distributed as a sum of independent geometric variables G_j on nonnegative integers, with \(P(G_j=b)=(1-p_j)p_j^b\). The sum is finite a.s. because \(\sum E G_j=\sum w_j^{-2}<\infty\). Denote S=sum_{j>=1}G_j. Since p_j<p_0 for j>=1, its generating function at 1/p0 is finite: the product converges by \(\sum_{j>=1}p_j<\infty\) and each denominator is positive. Consequently
\[
 P(B(t)=b)=(1-p_0)p_0^b E[p_0^{-S}1_{\{S\le b\}}]
           =A(t)p_0^b P_t^*(S\le b), \tag{7}
\]
where \(A=(1-p_0)E p_0^{-S}\) and P_t^* tilts by p0^{-S}/E p0^{-S}. Under this tilt the G_j, j>=1, remain independent geometrics with parameters p_j/p0. Their mean sum is
\[
 E_t^* S=\sum_{j\ge1}\frac{1+w_0^2}{w_j^2-w_0^2}=O(t^2)\quad(t\ge1). \tag{8}
\]
Indeed \(w_0<\pi/(2t)\), and \(w_j>j\pi/t\) for j>=1, so the sum is bounded by \((1+w_0^2)t^2\pi^{-2}\sum_{j\ge1}(j^2-1/4)^{-1}\). Thus, uniformly when t is of order b^{1/3}, Markov's inequality gives \(P_t^*(S\le b)=1-O(b^{-1/3})\). For all t, (7) gives the upper bound A p0^b.

The product representation identifies \(A(t)=\lim_{z\to z_0}(1-z/z_0)/F_t(z)=-1/(z_0 F_t'(z_0))\), where the prime is in z. At z=1+w², F=cos(tw)-w sin(tw); at the smallest root, sin(tw_0)=(1+w_0²)^(-1/2). Differentiating gives
\[
 A(t)=\frac{2w_0}{\sqrt{1+w_0^2}\,[t+1+t w_0^2]}. \tag{9}
\]
In particular A<=2/(t+1). For large t, with s=t+1, the root equation and arctan expansion give \(w_0=\pi/(2s)+O(s^{-4})\): first use w0=O(1/s), then solve sw0=pi/2+w0-arctan w0. Hence
\[
 A(t)\sim\pi/s^2,\qquad
 \log z_0(t)=\pi^2/(4s^2)+O(s^{-4}). \tag{10}
\]

## 5. Critical ordinary-degree tail via a second saddle point

For b=k-1,
\[
 n_{b+1}=g\int_0^\infty e^{-gt}P(B(t)=b)\,dt .
\]
Set \(s_b=(\pi^2 b/(2g))^{1/3}\), \(H=g s_b\), and u=(t+1)/s_b. Uniformly on any compact positive interval in u, (7)–(10) give the integrand including dt asymptotic to
\[
 \frac{g e^g\pi}{s_b}\,u^{-2}
       \exp[-H(u+1/(2u^2))]\,du . \tag{11}
\]
The multiplicative error tends uniformly to zero: the exponent error is \(O(b s_b^{-4})=O(b^{-1/3})\), the tilt error is \(O(t^2/b)\), and the amplitude asymptotic is uniform since t goes to infinity uniformly there.

To justify discarding other u, the root equation and arctan w<=w give \(w_0\ge\pi/(2(t+1))\), so
\(\log z_0\ge c/(t+1)^2\) for an absolute c>0 (use log(1+x)>=x/(1+x), t+1>=1). On u<=epsilon, the exponent b log z0 is at least c b/(epsilon² s_b²), which exceeds 2H by choosing epsilon sufficiently small. The bound A<=2 and interval length O(s_b) make this integral exponentially negligible compared with (11)'s saddle contribution. On u>=M, A<=2 and the e^{-gt} factor alone give an integral O(exp(-HM)), negligible for M>2. These bounds require no approximation at very small or very large t.

The smooth function \(h(u)=u+1/(2u^2)\) has unique minimum 3/2 at u=1, second derivative 3 there. On a fixed compact interval containing 1, away from any small neighborhood of 1 there is a strictly positive gap above 3/2. In that neighborhood, scale v=sqrt(H)(u-1); Taylor expansion \(h=3/2+(3/2)(u-1)^2+O(|u-1|^3)\) and a positive quadratic lower bound give the Gaussian limit by dominated convergence. Thus the integral in (11) is asymptotic to \(e^{-3H/2}\sqrt{2\pi/(3H)}\). Multiplying its prefactor gives
\[
 n_{b+1}\sim
 g e^g\pi\,\sqrt{2\pi/(3g)}\,s_b^{-3/2}e^{-3g s_b/2}
 =2g e^g\sqrt{\pi/3}\,b^{-1/2}
   \exp[-\tfrac32(\pi^2g^2/2)^{1/3}b^{1/3}].
\]
Replacing b=k-1 by k changes the quotient by 1+o(1), completing the theorem.

## 6. Diagnostics and scope

[Reproduction code](../sims/check_critical101.py) checks all 1,176 rational W coefficients through l=48 against the independent stationary recurrence, including positivity, harmonic constant and leading coefficient. Scaled quadrature gives the critical leaf-tail quotient 0.997292517898 at l=100000. Direct joint-recurrence degree probabilities divided by the critical ordinary-degree asymptotic are 1.07355, 1.06188, 1.05307 and 1.03818 at k=100,500,1000,3500. These finite diagnostics are not premises of the proof. The code also contains linked diagnostics for a distinct constant-redirection question using the same critical branching spectral method.

The proof resolves the original Eq. (59) for positive l and makes its l=0 correction explicit, as well as fixing the unknown leaf-tail amplitude. The ordinary-degree asymptotic is a companion result rather than another counted original question. Preliminary searches on 2026-12-13 found the original paper and the authors' 2026 ordinary-PA follow-up, not a resolution of the critical W coefficient conjecture. The final journal text and source priority need independent review, as do the exact polynomial, saddle point, and spectral product arguments. No full Lean formalization is claimed.
