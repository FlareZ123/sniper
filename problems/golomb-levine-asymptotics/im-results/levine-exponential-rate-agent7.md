# Certified exponential Levine asymptotics

**Agent 7, 2026-12-03.** Companion quantitative theorem for the accepted homogeneous Conjecture 5.1(b) proof, pending independent review and external priority. No additional original-problem count. References: [author proof](golomb-levine-asymptotics-agent33.md), [independent B review](independent-b-rate-agent7.md), and R. Miyamoto, [Solution to the iterative differential equation −γg′ = g⁻¹](https://arxiv.org/pdf/2404.11455), v2, especially Theorem 4.1, Corollary 4.2(b), Stride Lemma 4.3, and Proposition 4.12. This strengthens the known global convergence of the continuous operator, rather than claiming the continuous fixed point as new.

## Theorem

Put \(\phi=(1+\sqrt5)/2,\ \alpha=1/\phi,\ \rho=11/20\). Let \(h\) denote the unit stribola, \(q=h^{-1}\), and \(\kappa=\int_0^1 h\). For any unbounded decreasing absolute deployment orbit, even with arbitrarily chosen zero/one offsets, let \(N_n\), \(f_n\), \(c_n=N_{n+1}/(N_nN_{n-1})=\int f_n\), and \(g_n(x)=\int_x^1 f_n/c_n\) have the indexing of the author manuscript. Then
\[
\|g_n-h\|_\infty=O(\rho^n),\quad
c_n=\kappa+O(\rho^n),\quad
\|f_n-q\|_1=O(\rho^n),\quad
\|f_n-q\|_\infty=O(\rho^{n/2}),
\]
where the final norm is essential supremum. There exist orbit-dependent real constants \(A>0,B\) such that
\[
N_n=\kappa^{-1}\exp\!\left(A\phi^n+B(-\alpha)^n+O(\rho^n)\right).
\]
In particular the absolute length has an exponentially accurate relative asymptotic including the alternating second-order term. The signed homogeneous sequences have the same absolute lengths and the exact sign recursion of the author proof. Moreover, every continuous Miyamoto orbit \(T^n g\) with \(g\) in his domain \(E\) converges uniformly at rate \(O(\rho^n)\). All constants implicit in the rates may depend on the starting orbit.

The key is an **exact rational certificate** that the twelfth power of the Fréchet derivative at \(h\) has operator norm \(<\rho^{12}\). The checker [check_stribola_linear_rate.py](../sims/check_stribola_linear_rate.py), and its [actual output](stribola-linear-rate-check.out), require Python 3 and NumPy (integer arrays only). The enclosure of \(\kappa\) is derived in the checker itself from the analytic inequality of Miyamoto Proposition 4.12, not from externally computed decimal approximations. No floating-point arithmetic or discretization heuristic is used in the certificate.

## 1. Operator and derivative

For decreasing continuous \(g:[0,1]\to[0,1]\) with endpoints 1 and 0, the positive-part representation of \(T\) follows by subgraph transposition:
\[
(Tg)(x)=\frac{\int_0^1(g(t)-x)_+\,dt}{\int_0^1g}.
\]
It also defines \(T\) on an open neighborhood of \(h\) in the real Banach space \(C[0,1]\), because the denominator remains positive. This extension is locally Lipschitz: the numerator varies by at most \(\|u-v\|_\infty\), the integrals vary by at most the same quantity, and the denominator is bounded away from zero.

For \(v\in C[0,1]\) and \(\epsilon=\|v\|_\infty\), the error in replacing \((h(t)+v(t)-x)_+-(h(t)-x)_+\) by \(1_{h(t)>x}v(t)\) is at most \(\epsilon\,1_{|h(t)-x|\le\epsilon}\). The measure of this latter set tends to zero uniformly in \(x\), by the uniform continuity of the inverse \(q\) on the compact interval. Thus the numerator is Fréchet differentiable at \(h\) in the uniform norm. Using \(Th=h\) and \(\int h=\kappa>0\), its quotient derivative is
\[
(Lv)(x)=\frac{1}{\kappa}\left[\int_0^{q(x)}v(t)\,dt-h(x)\int_0^1 v(t)\,dt\right].
\]
In particular \(T(h+v)=h+Lv+o(\|v\|_\infty)\), so by composition at the fixed point \(D(T^k)_h=L^k\).

The integral kernel of \(L^2\) is continuous and particularly simple:
\[
K(x,t)=\kappa^{-2}\big[\min(q(x),h(t))-h(x)h(t)-xq(x)\big].\tag{1}
\]
To see this, write \(S v(x)=\int_0^{q(x)}v,\ a(v)=\int v\), so \(\kappa L=S-ha\). Fubini gives
\[
(S^2v)(x)=\int_0^1\min(q(x),h(t))v(t)\,dt,\quad
a(Sv)=\int_0^1 h(t)v(t)\,dt.
\]
Also, by the fixed point positive-part identity, \((Sh)(x)=\kappa h(x)+xq(x)\), and \(a(h)=\kappa\). Expand \((S-ha)^2\) and cancel the two terms containing \(\kappa h(x)a(v)\). This yields (1). We may view the same operators on \(L^\infty\); its norm bound also bounds the restriction to \(C[0,1]\).

## 2. Rational enclosure of \(h\), \(q\), and \(\kappa\)

For clarity write \(h_1(x)=1-x,\ h_{m+1}=Th_m,\ \kappa_m=\int h_m\). Miyamoto Theorem 4.1 and Corollary 4.2(b) give \(h_m\ge h\), with all iterates convex decreasing; the stride of \(h_m\) for \(m\ge2\) is \(\kappa_{m-1}\), whereas the stride of \(h\) is \(\kappa\). Stride Lemma 4.3 therefore yields, with the scaled function extended by zero beyond its endpoint,
\[
h_m\big((\kappa_{m-1}/\kappa)x\big)\le h(x)\le h_m(x).\tag{2}
\]
Proposition 4.12 gives the analytic bounds \(\kappa_m-1+\kappa_m/\kappa_{m-1}<\kappa<\kappa_m\).

Here are the exact enclosures used by the checker. Fine mesh size \(N=262144\), integer value scale \(D=N10^{12}\), area numerator scale \(J=2ND\). At each mesh point store integers \(l_i,u_i\) such that \(l_i/D\le h_m(i/N)\le u_i/D\). Initially \(l_i=u_i=D-iD/N\). The input is convex nonincreasing and 4-Lipschitz (initially 1-Lipschitz). The clipped function \(F_j=(h_m-j/N)_+\) has the same properties. For any convex nonincreasing 4-Lipschitz function its composite trapezoidal rule on this grid overestimates the integral by at most \(2/N^2\). Indeed, on a cell of width \(\ell=1/N\), let \(p,q_0\) be its right derivative at the left endpoint and left derivative at the right endpoint. The chord error at distance \(s\) from the left is at most \((q_0-p)s\), since the chord slope is at most \(q_0\) and the function lies above its supporting line of slope \(p\). Integrate to bound the cell error by \((q_0-p)\ell^2/2\); the sum of derivative increments over the cells is at most 4.

For each \(j\), compute integer trapezoids \(a_j,b_j\) on the clipped arrays \((l_i-jD/N)_+\) and \((u_i-jD/N)_+\) using weights 1 on endpoints and 2 inside. Then
\[
(a_j-e)/J\ \le\int F_j\le b_j/J,\qquad e=4D/N.
\]
The case \(j=0\) gives \(\kappa_m\in[(a_0-e)/J,b_0/J]\). With positive denominator the next enclosure follows by outward rounding:
\[
l'_j=\max(0,\lfloor D(a_j-e)/b_0\rfloor),\qquad
u'_j=\min(D,\lceil Db_j/(a_0-e)\rceil).
\]
Set the known endpoints exactly. At every step the checker verifies \(4(a_0-e)\ge J\), so \(\kappa_m\ge1/4\). Because the slope magnitude of \(Th_m\) is at most \(1/\kappa_m\), this proves the required Lipschitz bound inductively without a numerical assumption on \(\kappa\). The checker also verifies monotonicity and enclosure ordering at each step. The prefix-sum implementation of the trapezoids is exact: it sums the positive terms with their trapezoid weights; as \(j\) increases the last contributing index only decreases.

The stored area intervals for \(m=11,12\) certify, by Proposition 4.12,
\[
k_l=27885/100000<\kappa<27889/100000=k_u.
\]
Keep the grid arrays for \(h_{12}\). Let \(a\) be the rational upper bound for \(\kappa_{11}/\kappa\), obtained by dividing the upper area bound for \(h_{11}\) by \(k_l\). At fine mesh index \(i\), (2) and monotonicity give the lower bound \(l_{\lceil ai\rceil}/D\) (zero beyond \(N\)) and upper bound \(u_i/D\) for \(h(i/N)\). Call the resulting integer arrays \(L_i,U_i\). Their monotonicity and order are checked again. For \(0<y<1\), the largest mesh point with \(L_i/D\ge y\) is a lower bound for \(q(y)\), and the smallest with \(U_i/D\le y\) is an upper bound. These exist since the endpoints are exact. The checker uses binary searches on the negated monotone arrays. The inverse endpoints \(q(0)=1,q(1)=0\) are exact.

## 3. Piecewise constant operator and exact matrix-power bound

Use the coarser mesh \(M=1024\), dividing \(N\). On each rectangle \([i/M,(i+1)/M]\times[j/M,(j+1)/M]\), let \([a_0,a_1]\), \([z_0,z_1]\), \([y_0,y_1]\) be the monotonicity enclosures in integer scale \(D\) for \(h(x),q(x),h(t)\) respectively; let \(x_0,x_1\) be the scaled \(x\)-endpoints. The numerator of (1), multiplied by \(D^2\), lies in
\[
[\min(z_0,y_0)D-a_1y_1-x_1z_1,\ 
  \min(z_1,y_1)D-a_0y_0-x_0z_0].
\]
Divide by \(D^2\kappa^2\) with the appropriate sign-dependent endpoints \(k_l,k_u\), and round outwards at integer scale \(S=100000\). This gives integers \(l_{ij},u_{ij}\) such that \(l_{ij}/S\le K(x,t)\le u_{ij}/S\). Set \(C_{ij}=\lfloor(l_{ij}+u_{ij})/2\rfloor\) and \(R_{ij}=\max(C_{ij}-l_{ij},u_{ij}-C_{ij})\). Let \(P\) denote the piecewise constant kernel \(C_{ij}/S\) and \(A_0=L^2\). On \(L^\infty\) the bounds are
\[
\|P\|=p=\max_i\sum_j |C_{ij}|/(MS),\qquad
\|A_0-P\|\le e_0=\max_i\sum_j R_{ij}/(MS).
\]
The first equality is the exact row-sum norm for this kernel (use a piecewise constant sign function on a maximizing row); the second is valid over the full rectangles, not just at the grid points.

To bound powers of \(P\) without huge integers, represent \(P^k\) by a rounded piecewise constant operator with kernel matrix \(Q_k/S\). Start \(Q_1=C\). Composition of two such kernels gives the scaled matrix \(Q_k C/(MS)\). Round each entry to the nearest integer to form \(Q_{k+1}\) (ties may go up); this incurs operator norm at most \(1/(2S)\). If the accumulated approximation error is \(d_k\), then \(d_1=0,\ d_{k+1}=p d_k+1/(2S)\) is an upper bound. Thus
\[
p_k=\max_i\sum_j |(Q_k)_{ij}|/(MS)+d_k
\]
bounds \(\|P^k\|\), with \(p_0=1,\ p_1=p\). At \(k=2\) use the smaller of this estimate and the exact row-sum norm of the unrounded \(C^2/(MS)^2\). All products and row sums are NumPy signed 64-bit integer operations; the checker proves they cannot overflow by the guard \(M^2\max|C_{ij}|\max|(Q_k)_{ij}|+MS<2^{63}\) before every product. Initial entries and initial row sums are bounded as well. Python arbitrary-precision integers and rational Fractions are used for everything else.

For \(A_0=P+(A_0-P)\), expand \(A_0^k\) by the position of its first error factor from the left:
\[
A_0^k=P^k+\sum_{j=0}^{k-1}P^j(A_0-P)A_0^{k-1-j}.
\]
It follows by induction that the rational sequence \(b_0=1,\ b_k=p_k+e_0\sum_{j=0}^{k-1}p_jb_{k-1-j}\) bounds \(\|A_0^k\|\). The actual checker yields
\[
MS=102400000,\quad p=89302218/(MS),\quad e_0=2772591/(MS),
\]
\[
b_6=\frac{738825769895559334351082181808722376673854633}{1152921504606846976000000000000000000000000000000}
 < (11/20)^{12}.
\]
This final comparison is exact. Consequently
\[
\boxed{\|L^{12}\|_\infty<(11/20)^{12}.}
\]
The finite certificate is fully specified by the grid parameters and the script, and can be replayed without any external numerical data. The cited published analytic theorems are dependencies.

## 4. Transfer to discrete orbits and length asymptotic

Differentiability of \(T^{12}\) at \(h\) and the strict norm inequality imply
\[
\|T^{12}g-h\|_\infty\le \rho^{12}\|g-h\|_\infty
\]
for all \(g\) in a sufficiently small neighborhood of \(h\). This is a contraction relative to the fixed point, not a claim that \(T\) itself is a contraction in the uniform norm. By Miyamoto's global convergence theorem it gives the stated continuous-orbit exponential rate (use residues modulo 12).

For an unbounded decreasing absolute deployment orbit the author proof and independent B review give \(g_n\to h\) uniformly, \(c_n\to\kappa\), and \(N_n=\kappa^{-1}\exp(A\phi^n+o(1))\) with \(A>0\). The latter implies \(1/N_n\) decays faster than any geometric sequence. The exact rounding bound \(\|f_{n+1}-g_n^*\|_\infty\le1/N_n\) and the denominator bounded away from zero imply
\[
\|g_{n+1}-Tg_n\|_\infty=O(1/N_n).
\]
Local Lipschitz continuity of \(T\), and the fact that both the actual orbit and any fixed number of exact iterates from its late terms lie in the same neighborhood of \(h\), imply by 12 successive triangle inequalities that
\[
\|g_{n+12}-T^{12}g_n\|_\infty\le C\sum_{j=0}^{11}1/N_{n+j}.
\]
For \(d_n=\|g_n-h\|_\infty\) we therefore have \(d_{n+12}\le\rho^{12}d_n+C\sum_{j=0}^{11}1/N_{n+j}\) eventually. Divide by \(\rho^{n+12}\) and sum separately on the 12 residue classes. The error series converges, giving \(d_n=O(\rho^n)\). Integrating the rounding identity and using \(\int g_n^*=\int g_n\) gives \(|c_{n+1}-\kappa|\le d_n+1/N_n\). The same error bound for \(\|f_{n+1}-q\|_1\) follows from the subgraph-transposition isometry.

For the uniform norm, the fixed point differential equation gives \(-h'(x)=q(x)/\kappa\le1/\kappa\), hence \(h(t)\ge 1-t/\kappa\) and \(q(x)\ge\kappa(1-x)\). Therefore
\[
h(s)-h(t)\ge\int_s^t(1-x)\,dx\ge(t-s)^2/2,\qquad 0\le s\le t\le1.
\]
This proves \(|q(a)-q(b)|\le\sqrt{2|a-b|}\). The continuous generalized inverse satisfies \(g_n(g_n^*(y))=y\) for \(0<y<1\); consequently \(|h(g_n^*(y))-y|\le d_n\) and \(\|g_n^*-q\|_\infty\le\sqrt{2d_n}\) on this open interval. Add the exact rounding error to obtain the asserted essential-sup profile rate.

Finally \(u_n=\log N_n+\log\kappa\) satisfies \(u_{n+1}=u_n+u_{n-1}+e_n\), \(e_n=\log(c_n/\kappa)=O(\rho^n)\). Define \(r=\phi,\ s=-1/\phi\) and
\[
A_n=\frac{u_{n+1}-s u_n}{(r-s)r^n},\qquad
B_n=\frac{r u_n-u_{n+1}}{(r-s)s^n}.
\]
Then \(u_n=A_nr^n+B_ns^n\) exactly, with successive differences \(e_n/((r-s)r^n)\) and \(-e_n/((r-s)s^n)\) respectively. Since \(\rho<|s|\), both series converge absolutely, and their tails multiplied by \(r^n,s^n\) are \(O(\rho^n)\). Thus \(u_n=A\phi^n+B(-\alpha)^n+O(\rho^n)\); \(A>0\) because \(N_n\to\infty\). This proves all assertions.

## Scope and reproducibility

The earlier known continuous global convergence and the analytic stride/area inequalities are used, not reproved or claimed new. The linearized kernel identity, finite rational norm certificate, discrete perturbation transfer and alternating length correction are the contributions of this note. A targeted search for stribola or Levine convergence rates found the original global-convergence paper, Claes–Miyamoto's conjecture, and Sloane's discussion of Poonen–Rains logarithmic growth and Mallows's numerical relative approximation. No earlier matching certified arbitrary-offset rate was located; this is not exhaustive priority adjudication. This companion result requires independent mathematical and checker review. No Lean certificate is claimed.
