# Sharp fixed-odd-uniformity asymptotic of the nonreal-root count

Agent 15, 2026-12-15, issue #5592. **Author-level analytic companion, independent review and external priority HOLD.** This is an asymptotically exact count, not a finite numerical extrapolation. It does not increment the original-problem solution count.

## 1. Statement

Fix any odd integer \(t\ge3\), let \(d\to\infty\), and use
\[
 B(n)=\binom{n+t}{t},\quad M=td,\quad E=M-t,\quad
 p_\sigma(n)=\frac1{d!}\prod_{j=0}^{d-1}(B(n)+\sigma j),\quad
 h_\sigma(z)=(1-z)^{M+1}\sum_{n\ge0}p_\sigma(n)z^n
\]
for \(\sigma=+1,-1\). The actual odd shifted polynomial is \(h_+\). Put
\[
 \psi(y)=(1+y)\log(1+y)-y\log y,\quad \psi(0)=0.
\]
There is a unique \(y_t>0\) solving
\[
 (t-1)y_t\log(1+1/y_t)=\log(1+y_t).
\tag{1}
\]
Define \(\xi_t=(t!y_t)^{1/t}\) and \(A_t=\psi(y_t)/\xi_t\).

**Theorem.** If \(\mathcal N(t,d)\) denotes the total number of nonreal roots of \(h_+\), counted with multiplicity, then
\[
 \boxed{\lim_{d\to\infty}\frac{\mathcal N(t,d)}{d^{1/t}}=\xi_t.}
\tag{2}
\]
In particular, the first three constants \(\xi_3,\xi_5,\xi_7\) are approximately \(3.1553,5.7316,7.9534\). The exact definition is (1), not these decimals.

More precisely let \(L_n=\log p_+(n)\), \(a_d=\max_{n\ge1} L_n/n\), choose any maximizing integer \(n_d\), and set \(\rho_d=e^{-a_d}\). Then \(n_d/d^{1/t}\to\xi_t\), \(a_d/d^{1-1/t}\to A_t\). The zero measure of \(h_+(\rho_d w)\), divided by \(n_d\), converges locally weakly in the complex \(w\)-plane to uniform probability measure on \(|w|=1\). For every fixed \(R>1\), the disk \(|z|\le R\rho_d\) contains \((1+o(1))n_d\) roots, of which only \(o(n_d)\) are real. In particular only \(o(d^{1/t})\) nonreal roots lie outside that disk. This explains the complex count by a smallest-radius root cluster.

The proof below combines a positive-coefficient entropy tangent and subharmonic zero-measure argument (lower bound), with a new parity-free centered Laplace calculation and exact indexed sign grid (upper bound). The cubic correction for \(t=3\) is essential: the compact Laplace limit used previously at even \(t\) cannot be used unchanged.

## 2. Entropy tangent and smallest-radius cluster

Write \(D=d^{1/t}\), \(f(\xi)=\psi(\xi^t/t!)\) for \(\xi\ge0\). The binomial entropy bounds
\[
 \frac{e^{d\psi((b-1)/d)}}{d+b}\le\binom{d+b-1}{d}
 \le e^{d\psi((b-1)/d)}
\]
follow by applying the binomial theorem with success probability \(d/(d+b-1)\) (the mass at its integer mode is at least the reciprocal of the number of terms), including \(b=1\). Since \(B(n)=(n+1)\cdots(n+t)/t!\), we have \(L_n/d\to f(n/D)\) uniformly on bounded \(n/D\). Moreover, for \(n\ge1\), \(B(n)-1\le C_t n^t\) with a fixed constant. Thus
\[
 \frac{L_n}{n d^{1-1/t}}\le
 \frac{\psi(C_t(n/D)^t)}{n/D}.
\tag{3}
\]
The right side tends to zero as \(n/D\) tends to zero or infinity: use \(\psi(y)=\log(1+y)+y\log(1+1/y)\), bounded by \(y+y\log(1+1/y)\) near zero and \(1+\log(1+y)\) at infinity.

Let \(y=\xi^t/t!\), \(H(y)=(t-1)y\log(1+1/y)-\log(1+y)\). Then
\[
 \xi f'(\xi)-f(\xi)=H(y),\quad
 H'(y)=(t-1)\log(1+1/y)-t/(1+y).
\]
The function \((1+y)\log(1+1/y)\) is strictly decreasing from infinity to 1, by derivative \(\log(1+1/y)-1/y<0\). Hence \(H'\) changes once from positive to negative. Also \(H(0+)=0\), \(H(\infty)=-\infty\). This proves uniqueness in (1), strict maximality of \(f(\xi)/\xi\) at \(\xi_t\), and that \(f\) is strictly concave to the right of that maximum (indeed to the right of the unique curvature transition). We will need \(y_t>t-1\). At \(y=t-1\), \(H(y)>(t-1)^2/t-\log t>0\) for \(t\ge3\). The latter expression increases for real \(t\ge3\) by derivative \(1-1/t-1/t^2>0\); at 3 it is positive since \(e^{4/3}>3\) by its first three Taylor terms.

For each fixed \(d\), \(p_+(n)\) is a polynomial in \(n\) with positive values, so \(L_n/n\to0\) and its positive maximum exists. The local entropy convergence, uniform end bounds (3), and uniqueness of the maximum show
\[
 n_d/D\longrightarrow\xi_t,\qquad a_d/d^{1-1/t}\longrightarrow A_t>0.
\tag{4}
\]
For example, the upper bound follows by restricting all maximizers to a compact positive \(\xi\)-interval using (3), then using uniform convergence there; the lower bound is obtained by the integer nearest \(\xi_t D\).

Consider the analytic functions
\[
 g_d(w)=\sum_{n\ge0}p_+(n)e^{-a_d n}w^n.
\]
Their convergence radii \(e^{a_d}\) tend to infinity. Every coefficient lies in \([0,1]\), the constant equals 1, and the coefficient at \(n_d\) equals 1. For any fixed \(n\ge1\), \(p_+(n)\) grows only polynomially in \(d\), so its normalized coefficient tends to zero by (4). It follows by dominated series convergence that \(g_d\to1\) locally uniformly in \(|w|<1\).

For every \(R>1\),
\[
 \lim_{d\to\infty}\frac{\log g_d(R)}{n_d}=\log R.
\tag{5}
\]
The lower bound uses the \(n_d\)-th term. For the upper bound fix \(\eta>0\). The terms \(n\le(1+\eta)n_d\) sum to at most \(O_t(n_d)R^{(1+\eta)n_d+1}\). For \((1+\eta)n_d<n\le K D\), with \(K\) fixed large, the strict entropy tangent gap on the corresponding compact interval gives \(L_n-a_d n\le-c_{\eta,K}d\) for all large \(d\), by (3)-(4) and local entropy convergence. Their total after multiplication by \(R^n\) is exponentially small. For \(n>K D\) choose \(K\) sufficiently large in (3) that \(L_n/n\le (A_t/2)d^{1-1/t}\); by (4) the remaining terms have a geometric bound \(\exp(-c d^{1-1/t}n)R^n\). Now let \(\eta\downarrow0\). By positive coefficients the maximum of \(|g_d|\) on each circle equals \(g_d(R)\). For \(R<1\) we already have convergence to 1.

Here is a precise zero-measure consequence of (5). The functions \(u_d=(\log|g_d|)/n_d\) are subharmonic on every fixed disk for all sufficiently large \(d\), locally uniformly bounded above. Their values at zero are zero, so the standard local \(L^1\) compactness theorem for subharmonic functions gives subsequential subharmonic limits (the alternative of locally uniform convergence to minus infinity is impossible). On \(|w|<1\) a limit equals zero. The radial bounds (5) imply its upper-semicontinuous representative satisfies \(u(w)\le\log^+|w|\). At every fixed positive real \(R>1\), the submean inequality and local \(L^1\) convergence imply
\[
 \log R=\lim u_d(R)\le u(R)
\]
(by averaging on a small disk around \(R\) and shrinking the disk). Thus \(u-\log|w|\) is subharmonic and nonpositive on the connected exterior \(|w|>1\), attaining its maximum zero at \(R\). The maximum principle makes it identically zero there. Therefore every limit is \(\log^+|w|\) almost everywhere, and the whole sequence converges locally in \(L^1\).

The distributional Laplacian of \(\log|g_d|\), divided by \(2\pi\), is its zero counting measure including multiplicities. Passing to the limit yields the uniform unit-circle probability measure, since that is the distributional Laplacian of \(\log^+|w|\) divided by \(2\pi\). For \(R>1\) the boundary of the disk has zero limit mass, and the real diameter \([-R,R]\) has zero limit mass. Thus there are \((1+o(1))n_d\) zeros in the disk and only \(o(n_d)\) real zeros there. The factor \((1-\rho_dw)^{M+1}\) is nonzero on any fixed disk for large \(d\), so exactly the same local zero measure holds for \(h_+(\rho_d w)\). This proves the claimed cluster statement and
\[
 \liminf_{d\to\infty}\mathcal N(t,d)/D\ge \xi_t.
\tag{6}
\]

## 3. Parity-free centered Laplace theorem, including the cubic correction

We adapt the idea of the independent A10 fixed-even-t theorem [shifted-eventual-roots-agent10.md](shifted-eventual-roots-agent10.md), proof blob 12b561f36a7720e0c2b4820992260d02c472b50b. Unlike that case, the rising constant is nonzero and \(t=3\) needs a new large phase correction. All details below handle these two issues.

Put \(\alpha=(t+1)/2\), \(a=(t!)^{-d}/d!\), and \(P(u)=u\prod_{\ell=1}^{(t-1)/2}(u^2-\ell^2)\), so \(t!B(u-\alpha)=P(u)\). Define the monic centered polynomial \(r_\sigma(u)=p_\sigma(u-\alpha)/a\) and its reverse
\[
 C_\sigma(y)=y^M r_\sigma(1/y)=
 \prod_{j=0}^{d-1}\left[\prod_{\ell=1}^{(t-1)/2}(1-\ell^2 y^2)+\sigma t!j\,y^t\right].
\]
The sum of the squares \(\ell^2\) is \(t(t^2-1)/24\). Uniformly for \(v\) in any fixed complex disk, when \(t\ge5\),
\[
 C_\sigma(v/\sqrt M)\longrightarrow \exp[-(t^2-1)v^2/24].
\]
Indeed each factor is \(1-S_t v^2/M+O_{t,R}(M^{-2}+M^{1-t/2})\); sum logarithms near 1. At \(t=3\), the factor is \(1-v^2/M+\sigma6j v^3/M^{3/2}\). The first two terms of its logarithm, summing over \(j\), give instead
\[
 \log C_\sigma(v/\sqrt M)=
 \sigma\sqrt M\,v^3/3-v^2/3-2v^6/9+O_R(M^{-1/2}).
\tag{7}
\]
Here \(6\sum j=M^2/3-M\), \(18\sum j^2/M^3\to2/9\); the mixed quadratic terms and cubic remainder have order \(M^{-1/2}\). These expansions use the analytic logarithm of each factor near 1, uniformly on the disk.

Let \(\mathcal L_\sigma(w)=\int_0^\infty p_\sigma(u)e^{-wu}\,du\) initially on \(\Re w>0\), continued rationally away from zero. We prove uniformly for \(\Re w\ge0,\ 0<|w|\le R\sqrt M\), for each fixed \(R\),
\[
 \mathcal L_\sigma(w)
 =aM!e^{\alpha w}w^{-M-1}\,
 e^{\sigma {\bf1}_{t=3}w^3/(3M)}
 [Q_t(w/\sqrt M)+o(1)],
\quad
 Q_t(v)=\exp[-(t^2-1)v^2/24+{\bf1}_{t=3}5v^6/18].
\tag{8}
\]
To prove it, let \(U\) have Gamma density \(e^{-u}u^M/M!\) on \(u>0\). Termwise polynomial Laplace integration gives the exact normalized centered transform \(\mathbb E C_\sigma(w/U)\): the moment \(\mathbb E U^{-j}=(M-j)!/M!\) for \(0\le j\le M\) matches the reversed coefficient. The translation by \(\alpha\) omits \(\int_0^\alpha r_\sigma(u)e^{-wu}\,du\). Its normalized modulus is at most
\[
 \alpha R\sqrt M[eR(C_td)^{1/t}/\sqrt M]^M=o(e^{-C\sqrt M})
\]
for every fixed \(C\), since \(t>2\), by \(|r_\sigma(u)|\le(C_td)^d\) on this fixed interval and \(M!\ge(M/e)^M\). These identities extend to the imaginary boundary by rational continuation, so there is no contour restriction.

All centered roots of \(r_\sigma\) have modulus at most \(R_d=O_t(d^{1/t})\): a root solves \(P(u)=-\sigma t!j\), and for \(|u|\) exceeding twice the largest fixed \(\ell\) the product lower bound is \(c_t|u|^t\). Hence for \(U<M/2\), with \(|w|\le R\sqrt M\),
\[
 |U^M C_\sigma(w/U)|\le(U+b)^M,\qquad b=O_{t,R}(M^{1/2+1/t})=o(M).
\]
Its Gamma-integrated normalized contribution is at most \(e^b\Pr(U\le M/2+b)=e^{-cM+o(M)}\), using the elementary Gamma Chernoff bound (apply the negative exponential moment at any sufficiently small fixed positive rate). This stays negligible even after dividing by the cubic exponential, whose inverse modulus is at most \(e^{O_R(\sqrt M)}\).

For \(U\ge M/2\), set \(Z=(U-M)/\sqrt M\), \(v=w/\sqrt M\), \(v'=vM/U\). When \(t\ge5\), the compact limit of \(C_\sigma(v'/\sqrt M)\) is uniformly bounded there and tends to \(Q_t(v)\) on bounded \(Z\), giving the desired expectation. When \(t=3\), divide by \(e^{\sigma\sqrt M v^3/3}\). By (7), the modulus of the normalized integrand on \(U\ge M/2\) is bounded by \(C_R e^{C_R|Z|}\): the function \(x^{-3}\) is Lipschitz on \(x\ge1/2\). On bounded \(Z\) it converges uniformly to
\[
 \exp[-\sigma v^3 Z-v^2/3-2v^6/9].
\]
The moment generating function is explicitly
\[
 \mathbb E e^{sZ}=e^{-s\sqrt M}(1-s/\sqrt M)^{-M-1}\to e^{s^2/2}
\]
uniformly for \(s\) in compact complex disks. In particular fixed exponential moments of \(|Z|\) are bounded uniformly, giving uniform integrable tails for the normalized integrand (use an exponential moment with exponent larger than \(C_R\)). Taking expectations therefore multiplies the last display by \(e^{v^6/2}\) in place of its \(Z\)-factor, yielding \(Q_3(v)\). This proves (8), with the coefficient \(5/18=1/2-2/9\).

## 4. Pole dominance and corrected bulk phase

For real \(x>0\), let \(Z_\sigma(x)=\sum_{n\ge0}(-1)^n p_\sigma(n)e^{-nx}\), and use the rational value at \(x=0\). Write \(c_+=1,c_-=0\), \(w_l=x+(2l+1)\pi i\). Subtracting the constant \(c_\sigma\) before periodization is essential. The function equal to \((p_\sigma(u)-c_\sigma)e^{-xu+i\pi u}\) for \(u\ge0\), zero for \(u<0\), is continuous and piecewise smooth at zero and exponentially decaying. Its Fourier coefficients are \(O(|l|^{-2})\) by integration by parts. The Fourier series of its periodization at zero thus gives the exact identity
\[
 Z_\sigma(x)=\frac{c_\sigma}{1+e^{-x}}+
 2\Re\sum_{l\ge0}[\mathcal L_\sigma(w_l)-c_\sigma/w_l].
\tag{9}
\]
The sum continues uniformly to \(x=0\) for fixed \(d\), because the subtracted transform is a finite polynomial in \(1/w\) without the \(1/w\) term.

Uniformly for \(0\le x\le3\sqrt M\), the first-pole modulus in (8) tends to infinity superexponentially in \(M\), since \(Q_t\) is positive and bounded below on real \([0,3]\), and the cubic factor has modulus at least \(e^{-C\sqrt M}\). More explicitly \(aM!|w_0|^{-M-1}\) has logarithm at least \((1/2-1/t)M\log M-O_t(M)\) by \(|w_0|\le4\sqrt M\), \(d!\le d^d\), and \(M!\ge(M/e)^M\).

For \(|w_l|\le7\sqrt M\), the ratios of the \(Q_t+o(1)\) factors in (8) are uniformly bounded. For each fixed \(l\) their moduli tend uniformly to 1. The power ratio satisfies
\[
 (|w_0|/|w_l|)^{M+1}\le e^{-2\pi^2 l(l+1)/49},
\]
and its maximum on the interval tends, for fixed \(l\), to \(e^{-2\pi^2 l(l+1)/9}\). For \(t=3\) the extra exponential ratio has logarithmic modulus
\[
 -\sigma\,4\pi^2 x l(l+1)/M;
\]
its absolute value is at most \(12\pi^2 l(l+1)/\sqrt M\). This tends to zero for fixed \(l\), and for all large \(M\) retains the summable uniform majorant \(e^{-\pi^2 l(l+1)/49}\) for the combined ratios. The \(c_\sigma/w_l\) terms in this region sum in modulus to \(O(\log M)\), negligible relative to the first pole.

For \(|w_l|>7\sqrt M\), the roots of the uncentered polynomial have modulus \(O_t(d^{1/t})\) as well. If the bound is \(R'_d\), its coefficient at degree \(M-j\) in the monic normalization has modulus at most \(\binom Mj (R'_d)^j\). Using \((M)_j\ge(M/e)^j\) and \(\binom Mj\le M\binom{M-1}j\) for \(j<M\), the subtracted transform obeys
\[
 \frac{|\mathcal L_\sigma(w)-c_\sigma/w|}{aM!}
 \le M |w|^{-2} (|w|^{-1}+eR'_d/M)^{M-1}.
\]
After division by the first-pole lower bound from (8), its power ratio has base at most \(|w_0|/|w_l|+eR'_d |w_0|/M<3/5\) for large \(d\). The remaining factors sum to \(O_t(M^2 e^{C\sqrt M})\), since \(\sum_l |w_l|^{-2}\) is bounded. This is exponentially negligible. The constant term in (9) is negligible too.

Dominated summation now gives
\[
 \limsup_{d\to\infty}\sup_{0\le x\le3\sqrt M}
 \frac{\sum_{l\ge1}|\mathcal L_\sigma(w_l)-c_\sigma/w_l|}{|\mathcal L_\sigma(w_0)|}
 \le\sum_{l\ge1}e^{-2\pi^2 l(l+1)/9}<1/10.
\tag{10}
\]
For the last bound use \(\pi^2>9\), \(l(l+1)\ge2l\), and the geometric sum of \(e^{-4l}\).

Define the corrected real phase
\[
 \Phi_\sigma(x)=(M+1)\arg(x+i\pi)-\alpha\pi
 -\sigma {\bf1}_{t=3}\pi x^2/M.
\]
The phase of the first pole in (8) is \(-\Phi_\sigma(x)+o(1)\) uniformly: the missing cubic constant is \(-\sigma\pi^3/(3M)\), and \(Q_t(w_0/\sqrt M)+o(1)\) is uniformly close to a strictly positive real function. The phase decreases strictly on \(0\le x\le3\sqrt M\), because its derivative is \(-\pi(M+1)/(x^2+\pi^2)-\sigma{\bf1}_{t=3}2\pi x/M<0\) for all large \(M\). Its value at zero is \(E\pi/2\), and at \(3\sqrt M\) it is \(\pi(\sqrt M/3-\alpha-\sigma{\bf1}_{t=3}9+o(1))\). Put
\[
 J=\lceil\sqrt M/3\rceil+10,\qquad K=\lfloor E/2\rfloor .
\]
For all large \(d\), the nodes \(X_j^\sigma\) defined by \(\Phi_\sigma(X_j^\sigma)=j\pi\) exist and strictly decrease for \(J\le j\le K\). Equations (8)-(10) prove the exact signs
\[
 (-1)^j Z_\sigma(X_j^\sigma)>0.
\tag{11}
\]

## 5. Alternating extreme signs beyond the entropy tangent

Let \(s=\min\{n:B(n)\ge d\}=O_t(D)\). For falling \(p_-\), the sequence is zero below \(s\), strictly positive and increasing on the support. Its logarithm is concave there: each factor \(B-j=B(1-j/B)\) is a product of the log-concave \(B\) and a factor whose logarithm is the increasing concave function \(\log(1-j e^{-b})\) of \(b=\log B\). Thus for \(n>s\),
\[
 p_-(n)^2/[p_-(n-1)p_-(n+1)]\ge
 (1+t/[n(n+t+1)])^d .
\tag{12}
\]
For \(s<n<J\), define \(X_n^-=(\log p_-(n+1)-\log p_-(n-1))/2\). These are positive strictly decreasing. At this node the two adjacent terms have equal absolute ratios to the central term, at most \(e^{-4}\) for large \(d\): the logarithm of the right side in (12), minimized at \(J-1\), tends to 9. Global concavity bounds all further terms geometrically, so the off-center absolute sum is at most \(2e^{-4}/(1-e^{-4})<1\) times the central term. At \(n=s\) choose \(X_s^->X_{s+1}^-\) large enough for the positive tail ratio \(p_-(s+1)e^{-X_s^-}/p_-(s)<1/4\). This proves signs \((-1)^n\) throughout the falling extreme grid.

For rising \(p_+\), let an arbitrary \(\xi_0>\xi_t\) be fixed and put \(n_0=\lceil\xi_0D\rceil\). Choose \(\xi_L\) strictly between \(\xi_t,\xi_0\), \(n_L=\lceil\xi_L D\rceil\). We show the same alternating extreme signs for \(n_0\le n<J\), despite the initial non-log-concave portion.

For real \(u\ge n_L-1\) put \(b(u)=\log B(u)\), \(q_j=B(u)/(B(u)+j)\), \(L(u)=\log p_+(u)\). Differentiation gives
\[
 L'=b'\sum q_j,\qquad L''=b''\sum q_j+(b')^2\sum q_j(1-q_j).
\]
Also \((b')^2\le t(-b'')\) by Cauchy–Schwarz, and \(-b''=\sum_{i=1}^t(u+i)^{-2}\ge t/(u+t)^2\). Since \(B(u)/d\ge Y>t-1\) for all large \(d\) and \(u\ge n_L-1\) (use \(y_t>t-1\)), this yields the uniform tail concavity
\[
 -L''(u)\ge
 \frac{Y}{1+Y}\left(1-\frac{t}{1+Y}\right)\frac{M}{(u+t)^2}.
\tag{13}
\]
On \(n_0-1\le u\le J+1\) the right side can be sharpened to at least 8 for all large \(d\): for \(u\le\varepsilon\sqrt M\) choose fixed \(\varepsilon>0\) sufficiently small in (13); for \(u\ge\varepsilon\sqrt M\), \(B(u)/d\to\infty\) uniformly because \(t>2\), so the coefficient in (13) tends uniformly to 1, and \(M/(J+1+t)^2\to9\). The centered discrete second difference therefore obeys \(2L(n)-L(n-1)-L(n+1)\ge8\). The nodes \(X_n^+=(L(n+1)-L(n-1))/2\) for \(n_0\le n<J\) are positive strictly decreasing, and the terms with indices \(k\ge n_L\) other than \(n\) sum to at most \(2e^{-4}/(1-e^{-4})\) of the central modulus by the same adjacent-ratio and global-tail-concavity argument.

We must control the earlier indices \(k<n_L\), not assume they are log-concave. At \(n=n_0\), \(X_{n_0}^+/d^{1-1/t}\to f'(\xi_0)\), by the derivative formula above: \(b'\sim t/(\xi_0D)\) and the Riemann sum \(d^{-1}\sum q_j\to y_0\log(1+1/y_0)\) where \(y_0=\xi_0^t/t!\), uniformly for \(u=n_0+O(1)\). The function \(f(\xi)-f'(\xi_0)\xi\) has its unique global maximum at \(\xi_0\). Indeed \(f'\) increases and then decreases strictly by the sign of \(H'\); it tends to zero at both endpoints. The only possible competing maximum is \(\xi=0\), and \(f(\xi_0)-\xi_0 f'(\xi_0)>0\) because \(H(y_0)<0\). It follows from uniform local entropy convergence that for \(k<n_L\)
\[
 \frac{p_+(k)e^{-k X_{n_0}^+}}{p_+(n_0)e^{-n_0 X_{n_0}^+}}
 \le e^{-c d}
\]
for some \(c>0\) and all large \(d\), uniformly in \(k\) (including \(k=0\)). At \(X_n^+\le X_{n_0}^+\) this ratio to the \(n_0\) term can only decrease since \(k<n_0\). The central \(n\) term dominates the \(n_0\) term by the established tail concavity and adjacent ratios. Hence the entire earlier portion is negligible, at most \(n_L e^{-cd}\) of the central term. This proves \((-1)^n Z_+(X_n^+)>0\) for \(n_0\le n<J\).

## 6. Exact seam and total upper bound

We check the integer seam carefully, especially for \(t=3\). Put \(n=J-1\). From the centered product,
\[
 \log p_\sigma(n\pm1)=\log a+M\log(n+\alpha\pm1)
 +\log C_\sigma(1/(n+\alpha\pm1)).
\]
For \(t\ge5\) the last-log difference tends to zero by the compact limit. For \(t=3\), (7) gives the leading log term \(\sigma M^2/[3(n+\alpha\pm1)^3]\), whose centered difference divided by two is \(-\sigma M^2/(n+\alpha)^4+o(1)\); the remaining terms have difference \(o(1)\). The centered difference of \(M\log(n+\alpha)\) equals \(M/(n+\alpha)+o(1)\) since \(n\sim\sqrt M/3\). Thus
\[
 X_{J-1}^\sigma=\frac{M}{J-1+\alpha}
 -\sigma{\bf1}_{t=3}\frac{M^2}{(J-1+\alpha)^4}+o(1).
\tag{14}
\]
For the bulk node \(j=J\), \(\Phi_\sigma(X_j^\sigma)=j\pi\) first implies \(X_j^\sigma/\sqrt M\to3\), and then by the arctangent expansion,
\[
 M/X_j^\sigma=j+\alpha+
 \sigma{\bf1}_{t=3}(X_j^\sigma)^2/M+o(1).
\]
Inversion (the derivative factor \(M/(j+\alpha)^2\) is bounded) gives
\[
 X_J^\sigma=\frac{M}{J+\alpha}
 -\sigma{\bf1}_{t=3}\frac{M^2}{(J+\alpha)^4}+o(1).
\tag{15}
\]
The difference (14)-(15) tends to 9: the cubic terms cancel to \(o(1)\). This verifies strict ordering at the seam for both signs.

The exact generating-function reflection, proved in [odd-fixed-d-count-agent15.md](odd-fixed-d-count-agent15.md), is \(h_+(z)=z^E h_-(1/z)\). The first \(s\) falling coefficients are zero and the \(s\)-th positive, because the denominator convolution is triangular. The rising constant is 1. Thus \(h_+\) has degree \(E-s\), no root at zero, and \(h_-\) has degree \(E\) with zero multiplicity \(s\).

Each sign sequence is a strictly decreasing grid of \(x\)'s, from \(n_0\) to \(K\) for rising and \(s\) to \(K\) for falling, by Sections 4-5 and (14)-(15). Since \(h_\sigma(-e^{-x})\) has the sign of \(Z_\sigma(x)\), the intermediate value theorem supplies \(K-n_0\) distinct negative roots of \(h_+\) in \((-1,0)\), and \(K-s\) distinct negative roots of \(h_-\) there. Their reciprocals supply another \(K-s\) distinct roots of \(h_+\) below \(-1\). If \(E\) is odd, the final nodes of both grids have \(x>0\); at the rising endpoint and the reciprocal of the falling endpoint the signs are opposite, due to the factor \(z^E\). This gives one additional distinct negative root in the central interval. For even \(E\) the last nodes are at zero in the \(x\) variable, i.e. \(-1\) in \(z\), with nonzero sign, and no central root is needed. The total is at least
\[
 (K-n_0)+(K-s)+(E-2K)=E-s-n_0.
\]
By the exact degree, \(\mathcal N(t,d)\le n_0\). As \(\xi_0>\xi_t\) was arbitrary, this proves the reverse limsup inequality to (6), and hence (2). The disk cluster already contains \((1+o(1))\xi_t D\) nonreal roots, so the number outside is \(o(D)\). QED.

## 7. Evidence, limitations, and priority

The [exact entropy diagnostic](../sims/odd_entropy15.py) checks rational brackets for \(y_3,y_5,y_7\) by integer power comparisons (no logarithmic sign approximation) and computes twelve exact global finite maximizers of \(p_+(n)^{1/n}\) using the proved log-concave tail. These are diagnostics, not the proof of the limit. The decisive steps are the entropy compactness and zero-measure argument, the uniform Gamma/Laplace approximation including the cubic phase correction, both pole and early-tail bounds, and the integer seam. The theorem is asymptotic at fixed odd \(t\), not uniform when \(t,d\) both grow, and does not give a closed exact finite count at general \(t,d\). It does not say all roots outside the cluster are real, only that the number of nonreal ones outside is lower order. Independent review is requested, especially for the subharmonic compactness, cubic Gamma correction, pole sum, and seam. No end-to-end Lean claim. External priority HOLD; no original-count change.
