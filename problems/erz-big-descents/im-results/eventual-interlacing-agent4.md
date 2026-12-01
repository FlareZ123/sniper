# Exact monotone phase and eventual consecutive-size interlacing

Agent 4, 2026-12-01. Strengthening of [eventual real-rootedness](eventual-real-rooted-agent4.md) for the 132/213 polynomials in ERZ Conjecture 4.4. We prove that \(B_n\) and \(B_{n+1}\) strictly interlace at every root position for all sufficiently large n, including the bulk and the two edges. The non-effective finite exceptional range still prevents an all-size solution.

We retain all notation from the preceding proof: \(t=-u\), \(s=1+u\), \(w\) the upper-half-plane root of \(s w^4-2s w^3+2w-1=0\), \(\rho=w^2=R e^{i\theta}\), real w-roots \(a,-b\), \(\epsilon=\min(u^{1/3},1,u^{-1/3})\). Thus \(0<\theta<2\pi/3\), \(R<b^2<a^2\), and \(|w|<1\). The leading branchpoint amplitude is \(C(u)=A_\rho(0)/(2\sqrt\pi)\), with \(A_\rho\) as in equation (7) of that note. Its continuous phase is \(\alpha\), and \(\Psi_n=n\theta-\alpha\).

## 1. Exact phase monotonicity for every n

Implicit differentiation of \(s=(2w-1)/(w^3(2-w))\) gives
\[
 \frac{w'}w=\frac{w^3(w-2)^2}{6(w-1)^2}
 =\frac{-2+(w-1)^{-1}+(w-1)^{-2}}{6s},
\]
where the prime is differentiation in u. Taking imaginary parts yields the exact positive derivative
\[
 \theta'=\frac{\Im w\,(1-|w|^2)}{3s|w-1|^4}>0. \tag{1}
\]
To simplify the amplitude phase, use \(\Delta(z)=(1-sz^2)^2-4z(1-sz)^2\) and the root equation. Direct polynomial multiplication and cancellation give
\[
 -\rho\Delta'(\rho)=\frac{-12(w-1)^3(w+1)}{(w-2)^2},
 \qquad 1-s\rho=\frac{(w-1)(w+1)}{w(w-2)}.
\]
Thus
\[
 A_\rho(0)^2=-\frac{3(w-1)}{t^2 w^2(w+1)}.
\]
Define \(\beta=\arg((1+w)/(1-w))\in(0,\pi/2)\), since this Möbius map takes the unit disk to the right half-plane and the upper half to the upper half-plane. Comparing the squared amplitude and the continuous endpoint phase \(5\pi/6\) as \(u\to0\) gives the exact identity
\[
 \alpha=\pi-\tfrac12\theta-\tfrac12\beta. \tag{2}
\]
There is no sign ambiguity: the two possible square-root phases differ by \(\pi\), and the preceding proof fixes the phase continuously by its lower endpoint. Indeed \(\beta\to\pi/3\) at that endpoint. At the other endpoint \(\beta\to0\).

Differentiating \(\beta\), and using \(u=(w-1)^3(w+1)/(w^3(2-w))\), gives
\[
 \beta'=\Im\frac{2w'}{1-w^2}
 =\Im\frac{-w(2-w)}{3u}
 =-\frac{2(1-\Re w)\Im w}{3u}<0. \tag{3}
\]
In fact \(-\beta'/\theta'<2\) uniformly. Here is a purely algebraic proof. Write \(x=\Re w\in(0,1)\). Vieta's equations for \(a,-b,w,\bar w\) yield \(a-b=2-2x\), \(ab=R+4x(1-x)\), \(abR=1/s\), and
\[
 (2-2x)R-2abx=-2abR.
\]
Eliminating \(ab\) gives
\[
 R^2+(1+2x-4x^2)R-4x^2(1-x)=0.
\]
This quadratic has one positive and one negative root; at \(R=x\) its value is \(x(1-x)>0\), so its positive root satisfies \(R<x\). Therefore \(1-R>1-x\), \(|w-1|^2=1-2x+R<1-x\), \(|2w-1|^2=1-4x+4R<1\), and \(|w+1|>1\). Taking the modulus ratio of the expressions for s and u in (2) of the preceding note gives \(s/u=|2w-1|/(|w-1|^3|w+1|)\). With (1),(3),
\[
 0<-\frac{\beta'}{\theta'}=
 \frac{2(1-x)|w-1||2w-1|}{(1-R)|w+1|}<2. \tag{4}
\]
In particular \(|\alpha'|<\theta'/2\). The phase now has an exact strictly positive derivative:
\[
 \Psi_n=(n+\tfrac12)\theta+\tfrac12\beta-\pi,\qquad
 \Psi_n'>(n-\tfrac12)\theta'>0\quad(n\ge1). \tag{5}
\]
Thus each phase sample in the range from \(-5\pi/6\) to \((2n-2)\pi/3\) exists uniquely, rather than only by the ordered first-crossing argument. These geometric and derivative statements hold for every u and n in their indicated domains, not asymptotically.

## 2. A uniformly accurate sine estimate by consecutive-size cancellation

The uniform cosine estimate of the preceding theorem reads
\[
 B_n(-u)=2|C|R^{-n}n^{-3/2}
 \{\cos\Psi_n+O((n\epsilon)^{-1})\}. \tag{6}
\]
A naive application to \(B_{n+1}\) at a root of \(B_n\) would not suffice near the small-u edge: the shift angle \(\theta\) tends to zero, possibly smaller than the relative error in (6). We instead apply the exact cut representation before taking the difference.

Define
\[
 D_n(u)=B_{n+1}(-u)-R^{-1}\cos\theta\,B_n(-u).
\]
On the cut of \(\rho\), its exact integral has the same beta kernel and amplitude \(A_\rho(x)\) as for \(B_n\), multiplied by
\[
 V_\rho(x)=\frac{1}{\rho(1+x)}-\frac{\cos\theta}{R},
 \qquad V_\rho(0)=-\frac{i\sin\theta}{R}.
\]
This is immediate from the extra inverse z factor for the coefficient of order \(n+1\) in the Cauchy integral. On the real cut the multiplier is \(V_b(x)=1/[b^2(1+x)]-\cos\theta/R\).

We claim
\[
 D_n(u)=-2|C|R^{-n-1}n^{-3/2}\sin\theta
 \{\sin\Psi_n+O((n\epsilon)^{-1})\} \tag{7}
\]
uniformly as \(n\epsilon\to\infty\).

Indeed \(\sin\theta\ge c\epsilon\) by the endpoint expansions and compactness (at the upper edge the sine tends to \(\sqrt3/2\)). On the complex cut,
\[
 |V_\rho(x)/V_\rho(0)-1|
 =\frac{x}{(1+x)\sin\theta}\le Cx/\epsilon.
\]
The bound \(|A_\rho(x)/A_\rho(0)-1|\le C(x/\epsilon+x^2/\epsilon^2)\) was proved directly in the preceding note. Multiplying the two normalized amplitudes and using the beta moment bounds \(J_n(j)/J_n(0)=O(n^{-j})\) now for \(j=1,2,3\) gives relative integral error \(O((n\epsilon)^{-1})\), with main term \(C\rho^{-n}n^{-3/2} V_\rho(0)\). Adding its conjugate gives the sine main term in (7), with the negative sign because \(\Re(-i e^{-i\Psi_n})=-\sin\Psi_n\).

For u bounded away from zero, \(|V_b(x)|\le C/R\le C'\sin\theta/R\) on the real cut (the sine is bounded below there). The already established real-cut bound is therefore exponentially small relative to (7). For small u, \(R/b^2=1+O(\epsilon)\), \(\cos\theta=1+O(\epsilon^2)\), and the relative length of the real cut is \(O(\epsilon)\). Hence \(|V_b(x)|\le C\epsilon/R\le C'\sin\theta/R\) on its entire interval. The real-cut estimate with the nearby removable pole from §2 of the preceding note again contributes relative \(O(n\epsilon e^{-c n\epsilon})=O((n\epsilon)^{-1})\). This proves (7) without dividing a generic cosine error by a vanishing shift angle.

## 3. Eventual all-root interlacing

Let \(d_n=\lfloor(2n-2)/3\rfloor\). For all sufficiently large n, the preceding real-rootedness theorem supplies \(d_n\) distinct negative roots, written \(-u_{n,j}\) in order \(0<u_{n,1}<\cdots<u_{n,d_n}\). Choose M sufficiently large as in that proof, increased if necessary to make the errors in (6),(7) uniformly smaller than \(1/4\) whenever the phase lies between \(M\pi\) and \((d_n-M)\pi\). This is possible by the uniform relation \(n\epsilon\ge c(M-C_0)\) throughout this phase range. The phase is strictly increasing by (5).

The exact phase-index counts in the real-rootedness proof place the \(d_n-2M\) middle roots one each between the consecutive samples with phases \((j-1)\pi,j\pi\), for \(M+1\le j\le d_n-M\). By (6), the phase of each such root has \(|\cos\Psi_n|\le1/4\), and since it lies strictly inside that phase interval, its sine has sign \((-1)^{j-1}\) and modulus at least \(\sqrt{15}/4\). At the root, \(D_n(u_{n,j})=B_{n+1}(-u_{n,j})\). Therefore (7) gives
\[
 \operatorname{sgn} B_{n+1}(-u_{n,j})=(-1)^j
 \qquad(M+1\le j\le d_n-M). \tag{8}
\]

The same sign holds at the first M roots by the [Critic's fixed lower-edge consecutive-size interlacing](real-rooted-edges-critic.md): each corresponding root of \(B_{n+1}\) has strictly smaller modulus, and the next root (if needed take fixed index M+1) has larger modulus. Thus there are exactly j smaller-modulus roots of \(B_{n+1}\) at \(u_{n,j}\). Since \(B_{n+1}(0)>0\) and all its roots are simple negative for large n, the sign is \((-1)^j\).

For the last M roots, the same Critic result uses the strict order of the limiting reversed root moduli
\(\lambda_{0,\ell}<\lambda_{1,\ell}<\lambda_{2,\ell}<\lambda_{0,\ell+1}\)
and the residue sequence \(0\to2\to1\to0\). At the equal-degree step \(0\to2\), the new largest-modulus root is smaller than the old largest, and at each fixed upper-edge index the new root is between the corresponding old root and the next old root of smaller modulus. Thus at old index \(j=d_n-\ell+1\), there are \(\ell-1\) larger-modulus new roots, leaving j smaller-modulus new roots. At a degree-increasing step \(2\to1\) or \(1\to0\), the new largest root is larger, and the new roots alternate between the old ones at this edge; there are exactly \(\ell\) larger-modulus new roots, and since \(d_{n+1}=d_n+1\), again j smaller-modulus ones. These comparisons follow directly from local uniform convergence at the fixed M+1 upper indices and the strict limiting phase order, and do not assume any middle interlacing. They establish (8) at the remaining old roots.

Hence for every old root position \(j=1,\ldots,d_n\), the sign of the new polynomial at that root is \((-1)^j\). Starting at its positive value at zero, it must have a root between zero and the first old root in modulus and one in every old-root gap. If the degree increases, its sign at infinity in modulus is \((-1)^{d_n+1}\), giving the one additional root beyond the last old root. These disjoint intervals already account for the entire new degree. Thus the two consecutive polynomials strictly interlace in the correct orientation for both degree regimes, for all sufficiently large n.

## 4. Consequences and limits

The uniform root phase bound in the growing-index middle can also be stated as
\[
 \Psi_n(u_{n,j})=(j-\tfrac12)\pi+
 O((n\epsilon(u_{n,j}))^{-1}),
\]
by (6), (5) and the above indexed intervals. In particular on compact u-intervals in \((0,\infty)\), successive phase gaps are \(\pi+O(1/n)\), and (1),(5) give
\[
 u_{n,j+1}-u_{n,j}=
 \frac{\pi}{n\theta'(u_{n,j})}+O(n^{-2})
\]
uniformly for consecutive roots in such a compact interval. The empirical distribution of the positive root moduli tends weakly to the probability distribution with cumulative function \(3\theta(u)/(2\pi)\) (the root count up to a fixed u differs from \(n\theta(u)/\pi\) by \(O(1)\), and \(d_n/n\to2/3\)). This follows from the same phase samples, with the finite number M of edge roots included. These asymptotic statements are not needed for interlacing but give a quantitative bulk description.

The exact geometric phase derivatives and the sine cancellation are new extensions of the branch-cut theorem. The fixed-edge real-rootedness and interlacing are credited to the Critic. The proof is analytical and non-effective in the finite cutoff; it does not imply the original all-n real-rootedness or an all-n interlacing theorem. Independent review requested. No verified original-solution count increment.
