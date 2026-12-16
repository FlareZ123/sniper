# Actual-coefficient critical points and parameter monotonicity for large odd uniformity

**Agent 77; 15 December 2026. Author-level proof, conditional only for its polynomial conclusions on the cited parity-free bulk/falling theorem.** Independent mathematical review and external priority pending; no new original-problem count.

The [entire-limit theorem](odd-entire-effective-agent77.md), proof blob 25dce9ce9543e9272e99253d311fac26a883bdec, and the [effective transfer](odd-entire-finite-transfer-agent77.md), blob 5a42d9656a57d681a094b20949028e61d91c0eb2, left open the behavior at potential limiting critical-value equalities and used the sufficient cutoff \(t+1\ge12000d(\lceil2\log d\rceil+2)^3\). The exact factorwise curvature identity below changes the approach: use the **actual** adjacent-coefficient radii, rather than approximating the limit radii. It also provides a sign for the derivative of each critical magnitude with respect to the inverse uniformity parameter.

## 1. Theorems and conventions

Let \(d\ge64\) be an integer, \(m=\lceil2\log d\rceil\), \(T=t+1\), \(\varepsilon=1/T\), and define for real \(0\le\varepsilon\le 1/(1000d)\)
\[
 A_k(\varepsilon)=\frac{1}{k!}\prod_{i=0}^{k-1}(1+i\varepsilon),\quad
 a_k(\varepsilon)=\prod_{j=0}^{d-1}(A_k(\varepsilon)+j\varepsilon^k)\quad(k\ge1),
 \qquad U_\varepsilon(z)=\sum_{k\ge1}a_k(\varepsilon)z^k.
\]
At zero, \(U_0=F_d-1\). For integer \(t\), the actual scaled rising series is \(d!S_+(z/T^d)=d!+U_\varepsilon(z)\), with \(S_+\) and \(h_+\) as in the effective transfer. Define for \(j\ge2\)
\[
 \sigma_j(\varepsilon)=\sqrt{a_{j-1}(\varepsilon)/a_{j+1}(\varepsilon)}.
\]
For \(4\le n<m\) there is exactly one derivative zero of \(U_\varepsilon\) in the complex annulus \(\sigma_n<|z|<\sigma_{n+1}\). It is simple, negative real, written \(-x_n(\varepsilon)\). Put
\[
 M_n(\varepsilon)=(-1)^nU_\varepsilon(-x_n(\varepsilon))>0.
\]
These definitions use the actual series, not its finite truncation.

**Theorem A (universal effective one-minimum classification and splitting).** For every \(d\ge64\) and odd \(t\) with \(t+1\ge1000d\):
1. Every nonreal root of \(h_+\) lies in \(|z|<\sigma_m(1/T)/T^d\) and is simple. Every other root is negative real; all are simple except for a possible single double root.
2. With multiplicity the exact nonreal count is
\[
 N(t,d)=4+2\#\{n:\ 5\le n<m,\ n\ {\rm odd},\ M_n(1/T)<d!\}. \tag{1}
\]
Equality at an odd minimum gives a double negative real root, not two nonreal roots.
3. For each fixed \(d\), every \(M_n(\varepsilon)\) is strictly decreasing on \(0\le\varepsilon\le1/(1000d)\). Thus \(N(t,d)\) is nonincreasing with increasing odd \(t\) in the stated region.
4. Write \(e_d\) for the number of equality odd critical values of \(F_d\) at magnitude \(d!-1\), known to be at most one by the entire-limit theorem. Then for all sufficiently large odd \(t\)
\[
 N(t,d)=N_\infty(d):=N_d+2e_d .
\]
In fact any limiting equality produces two nonreal roots at every positive \(\varepsilon\) in the cutoff region. For every such \(t\), \(N_\infty(d)\le N(t,d)\le N_\infty(d)+2\). Across the entire continuous \(\varepsilon\)-interval at most one critical index can cross \(d!\), and it crosses at most once.
5. The rational bracket (7) below determines every index in (1) except possibly one by explicit integer coefficient comparisons. The remaining index requires just one actual minimum sign; exact comparison is a finite polynomial root-isolation problem when \(t,d\) are integers.

The limiting equality conclusion is unconditional for the analytic critical magnitudes and uses no bulk theorem. For the polynomial count and outer-root claims, the inherited input is [A140 joint-log regime](odd-joint-log-regime-agent140.md), blob e73a82382299de37f816d43d27b578f855b5a605, Section 1, extending [A15 cutoff64](uniform-shifted-roots64-agent15.md), blob 74dc244ea5a690aa3679e80564e7bf18881de7c1. Its explicit hypotheses \(d\ge64,t\ge48\) are met. We use its bulk sign nodes and falling-side nodes, not an already-assumed rising real-root count.

**Theorem B (improved certified-range cutoff).** Write \(d_{\max}=\lfloor2 b_{103}\rfloor\), \(b_n=(n+1)^n/n!\). For every integer \(64\le d\le d_{\max}\) and odd \(t\) with
\[
 \boxed{t+1\ge100d\,\lceil2\log d\rceil^2}
\]
all roots are simple and \(N(t,d)=N_d\), where \(N_d\) is the exact step function in the [51-gate certificate](entire-threshold-agent77-transitions.txt). This reduces the previous sufficient uniform cutoff by a factor exceeding \(120\lceil2\log d\rceil\). For an individual \(d\), the actual-coefficient test of Theorem A often gives the same conclusion much earlier.

## 2. Exact curvature identity and early circles

For \(\varepsilon>0\), put \(B_k=(T)_k/k!\), with the rising product \((T)_k\). Then \(a_k=T^{-dk}\prod_{j=0}^{d-1}(B_k+j)\). This remains meaningful for real \(T\ge1000d\), without polynomial interpolation in \(k\). For \(k\ge2\) set \(r=B_k/B_{k-1}=(T+k-1)/k,\ s=B_{k+1}/B_k=(T+k)/(k+1)\). Direct multiplication gives the identity
\[
 \frac{(B_k+j)^2-(B_{k-1}+j)(B_{k+1}+j)}{B_k^2}
 =\frac{T-1}{(k+1)(T+k-1)}
       \left(1-\frac{j(T-2)}{B_k}\right). \tag{2}
\]
Since \(B_k\ge B_2=T(T+1)/2>d(T-2)\), every factor on the right is strictly positive. Therefore the sequence \(a_1,a_2,\ldots\) is strictly log concave, with every interior curvature \(\kappa_k=\log(a_k^2/(a_{k-1}a_{k+1}))>0\) for \(k\ge2\). This crucially includes the potentially enlarged first coefficient in the log-concave tail. At \(\varepsilon=0\) the same assertion follows immediately from factorials.

For \(k\ge2\) write
\[
 a_k(\varepsilon)=(k!)^{-d}\exp(\ell_k),\quad
 \ell_k=d\sum_{i=0}^{k-1}\log(1+i\varepsilon)+R_k,\qquad
 R_k=\sum_{j=0}^{d-1}\log(1+j/B_k).
\]
Here \(R_k\) is decreasing, \(0\le R_k\le d^2/T^2\le10^{-6}\), and \(\ell_k\ge0\). For every \(k\ge3\),
\[
 \kappa_k\ge d\log(1+1/k)-d/T-2d^2/T^2
       > d/(k+1)-1/500. \tag{3}
\]
The bound at zero has the same form. In particular for \(3\le j\le m+1\) the adjacent term ratio at \(|z|=\sigma_j\) is \(q_j=\exp(-\kappa_j/2)<1/16\). Indeed \(d/(j+1)\ge d/(2\log d+3)\), increasing for \(d\ge64\), and the elementary endpoint exponential comparison is replayed by the scalar checker. For \(4\le n<m\) define the **rational** parameter
\[
 q=\max\{a_{n-1}a_{n+1}/a_n^2,\ a_na_{n+2}/a_{n+1}^2\}
 \le e^{1/500-d/(n+2)}. \tag{4}
\]
Then \(q<1/200\) and \((n+1)q<1/25\). To see the second uniformly, use \(2\log d+2<\sqrt{2d}\) for \(d\ge64\) (differentiate and check at 64). Set \(v=\sqrt{d/2}>113/20\); the bound is at most \(2v e^{1/500-v}\), decreasing for \(v>1\), and its value at \(113/20\) is less than \(1/25\). The same endpoint comparison proves the first bound.

Let \(\rho_j=(j(j+1))^{d/2}\), \(P_j^0=(j!)^{-d}\rho_j^j\), \(P_j=a_j(\varepsilon)\sigma_j^j\). Since \(-10^{-6}\le \ell_{j+1}-\ell_{j-1}\le2j/1000\) for \(j\ge3\), we have
\[
 \log(\sigma_j/\rho_j)\in[-j/1000,\,10^{-6}/2],\qquad
 \log(P_j/P_j^0)\ge-j^2/1000.
\]
Also \(\log(P_4/P_4^0)\le 4\cdot3/2000+3\cdot10^{-6}<1/100\). Here and below \(m^2/d<7/5\), since \((2\log d+1)^2/d\) decreases for \(d\ge64\) and is less than \(7/5\) at 64. By the previous entire-limit theorem \(P_4^0=(50/3)^d\), \(P_m^0>(2d)^d\), and consequently
\[
 P_4/d!<(4/5)^d,\qquad P_m>(3d/2)^d.
\]
The first follows from \(P_4^0/d!<(3/4)^d\) by the elementary Stirling lower bound, and the second from \(2e^{-7/5000}>3/2\).

On \(|z|=\sigma_j\), \(4\le j\le m\), strict log concavity (2) bounds the nonconstant terms by geometric tails on both sides of the central term. Their relative total excluding that term is at most \(2q_j/(1-q_j)\); the corresponding weighted derivative remainder is at most \(2q_j/(1-q_j)+q_j/(j(1-q_j)^2)<1/4\). Thus Rouché gives exactly \(j-1\) derivative zeros in the disk, none on the boundary, and \(U_\varepsilon(-\sigma_j)\) has sign \((-1)^j\). These circles are ordered because of strict log concavity. They lie within the convergence disk, by the bound on \(\sigma_j/\rho_j\) and \(m+1<T\). In each consecutive annulus there is exactly one derivative zero; by reality and positivity of the derivative coefficients, it is negative real and simple. The signed function \((-1)^n U_\varepsilon(-x)\) has a positive maximum at this zero, as can also be seen from the derivative signs in Section 3.

The bound at \(\sigma_4\) gives \(\sum_{k\ge1}a_k\sigma_4^k<2P_4<d!\), so there are no zeros of \(d!+U_\varepsilon\) in that disk. At \(\sigma_m\), the constant divided by \(P_m\) is at most \((2/3)^d<.001\). Rouché gives exactly \(m\) zeros of \(d!+U_\varepsilon\) there and boundary sign \((-1)^m\). All statements are uniform in the closed inverse-uniformity interval, including zero.

## 3. Rational two-term critical bracket and exact inner count

For \(4\le n<m\) put
\[
 \tau_n=a_n/a_{n+1},\quad u=x/\tau_n,\quad u_0=n/(n+1),\quad
 P=a_nx^n,\qquad
 W_n(\varepsilon)=\frac{a_n^{n+1}}{a_{n+1}^n}\frac{n^n}{(n+1)^{n+1}}. \tag{5}
\]
For \(1/3\le u\le1\) the central successor has modulus \(uP\); all lower tail terms have relative ratios at most \(3q\), and upper tail terms beyond the successor have ratios at most \(q\), by (2),(4). Thus the two central terms of the signed logarithmic-radius derivative are \(P[n-(n+1)u]\), and the absolute weighted remainder is less than \(7nqP\). The unweighted remainder is less than \(5qP\). These bounds follow by summing geometric series and their first moments; the rational endpoint inequalities at \(q=1/200\) are in the checker.

The two derivative signs at \(u=u_0\pm8q\) are opposite, positive then negative. Both points lie in \([1/3,1]\), because \(q<1/200\) and \((n+1)q<1/25\). Both are in the annulus:
\[
 \sigma_n/\tau_n=e^{-\kappa_n/2}\le\sqrt q,\qquad
 \sigma_{n+1}/\tau_n=e^{\kappa_{n+1}/2}\ge1/\sqrt q.
\]
Therefore the unique critical point satisfies
\[
 |x_n/\tau_n-u_0|\le8q,\qquad 3/4<x_n/\tau_n\le1. \tag{6}
\]
The maximum of the two-term signed function alone is \(W_n\), attained at \(u_0\). At the true critical point \(P/W_n=(n+1)(u/u_0)^n\le(n+1)e^{8(n+1)q}<2(n+1)\). Evaluating the lower bound at \(u_0\) and using the upper bound at the true maximum gives
\[
 W_n[1-5(n+1)q]\le M_n(\varepsilon)\le W_n[1+10(n+1)q]. \tag{7}
\]
In particular \((4/5)W_n<M_n<(7/5)W_n\). Both bracket endpoints are rational at integer \(T,d\); all coefficient scale factors \(T^{-dk}\) cancel in \(q,W_n\).

Now count roots of \(d!+U_\varepsilon(-x)\) on \(0\le x<\sigma_m\). It is positive on \([0,\sigma_4]\). In each odd critical annulus, a minimum below zero gives two roots, while a minimum equal to zero gives one double root counted twice; a positive minimum gives none. Even critical annuli contain strictly positive maxima. When \(m\) is odd, there is one more root because the outer boundary sign is negative. The derivative annulus count proves there are no additional real roots; the derivative zeros are simple, so equality produces exactly a double root. There are no repeated nonreal zeros in the outer disk, since every derivative zero beyond \(\sigma_4\) is real and the inner disk is zero-free. Subtracting these real roots from the \(m\) roots proves (1) for the inner disk.

For completeness, a direct at-most-one undecided test follows even at a fixed \(\varepsilon\). Successive \(W_n\)'s satisfy \(W_{n+1}/W_n=\exp((n+1)\kappa_{n+1})\,p_{n+1}/p_n\), where \(p_n=n^n/(n+1)^{n+1}\). Here \(p_{n+1}/p_n>2/9\); (3) and \(n\ge4,d\ge64\) make this ratio greater than 2. Thus their intervals \([(4/5)W_n,(7/5)W_n]\) are disjoint and ordered. Compare \(d!\) to the rational endpoints in (7), reserving actual critical evaluation for at most one index. For integer parameters this remaining comparison can be made exactly by isolating the real critical zero of \(S_+\) in the corresponding annulus: \(S_+=h_+/(1-z)^{td+1}\), hence its derivative has polynomial numerator \((1-z)h_+'+(td+1)h_+\). Sturm isolation, with gcd to handle equality, decides its value sign. This is an algorithmic reduction, not a claim that the large polynomial must be expanded for practical use.

## 4. Centered parameter derivative: monotonicity and equality splitting

The coefficient series is analytic in \(\varepsilon\) near the closed real interval and in \(z\) on a neighborhood of the bounded early circles. For justification, the polynomials \(a_k(\varepsilon)\) have nonnegative coefficients. For \(|\varepsilon|\le1/(500d)\) their moduli are bounded by \(a_k(1/(500d))\). At \(|z|\le(m+3)^d\), the consecutive term ratios of this dominating series are bounded for large \(k\) by \(((m+3)/(k+1)+(m+3)/(500d))^d<1\). This follows from \((B_{k+1}+j)/(B_k+j)\le B_{k+1}/B_k\). Uniform convergence on a slightly larger parameter and radius domain justifies analytic differentiation. The implicit function theorem at the simple derivative zeros makes \(x_n(\varepsilon)\) and \(M_n(\varepsilon)\) differentiable; uniqueness patches the local branches across the closed interval.

Put \(w_k=\partial_\varepsilon\log a_k\) and \(\beta_k=dk(k-1)/2\). For \(k\ge2\), differentiation yields
\[
 w_k=d\sum_{i=0}^{k-1}\frac{i}{1+i\varepsilon}
  +\sum_{j=0}^{d-1}\frac{j\varepsilon^{k-1}(k-\varepsilon A_k'/A_k)}
                               {A_k+j\varepsilon^k}.
\]
The second term is nonnegative, at most \(d^2k\varepsilon\), since \(A_k/\varepsilon^k=B_k\ge T^2/2\) and \(0\le k-\varepsilon A_k'/A_k\le k\). The first term differs from \(\beta_k\) by at most \(d\varepsilon k^3/2\). By continuity the bounds also hold at zero:
\[
 |w_k-\beta_k|\le d\varepsilon k^3/2+d^2k\varepsilon\quad(k\ge2),\qquad 0\le w_1\le d^2/2. \tag{8}
\]

At the stationary radius \(x=x_n\), \(\sum_{k\ge1}(-1)^{k-n}k a_k x^k=0\). Centering by \(\lambda=d(n-1)/2\) and differentiating the critical magnitude gives
\[
 M_n'(\varepsilon)=\sum_{k\ge1}(-1)^{k-n}(w_k-\lambda k)a_k x^k. \tag{9}
\]
The derivative of the moving radius contributes zero by stationarity. The leading part \(\beta_k-\lambda k=(d/2)k(k-n)\) vanishes at the central index \(n\), and the successor contributes at most \(-\frac d2(n+1)(3/4)P\), by (6). We now bound all other contributions without subtracting large nearly equal uncentered derivatives.

For geometric estimates use the relaxed left ratio \(l=6/200\), right ratio \(r=2/200\), and central successor at most \(2P\); (4),(6) give stronger bounds. Let \(s_i=\sum_{j\ge1}j^i r^j\) for \(0\le i\le3\). Since \(n\ge4\), the absolute centered leading tail, divided by \(dnP/2\), is at most
\[
 \frac{l}{(1-l)^2}
       +2\left(\frac54s_0+\frac32s_1+\frac14s_2\right)<\frac1{10}.
\]
The first and third moments satisfy
\[
 \sum k a_k x^k<6nP,\qquad \sum k^3a_kx^k<6n^3P,
\]
by the geometric sums with the same ratios. Explicit rational inequalities are in the Python and Lean checkers. Consequently the error from (8) on \(k\ge2\), divided by \(dnP\), is at most \(3\varepsilon n^2+6d\varepsilon<11/1000\) using \(m^2/d<7/5\).

For the first term separately, \(a_1 x/P\le(3q)^{n-1}<e^{-d/3}\). Indeed \((n-1)/(n+2)\ge1/2\), \((n-1)\log3\le2\log d\log3<.15d\), and \((n-1)/500<.002d\). Also \(|w_1-\lambda|\le d^2\). Its normalized contribution is at most \(d e^{-d/3}<1/1000\) for \(d\ge64\). Including the centered leading tail for \(k\ge2\) now gives the strict, quantitative derivative estimate
\[
 \boxed{M_n'(\varepsilon)<-\tfrac3{10}dn\,a_n(\varepsilon)x_n(\varepsilon)^n<0.} \tag{10}
\]
The bound follows from \(\frac12(3/4-1/10)-12/1000>3/10\). This proves the claimed monotonicity throughout the continuum.

To show at most one crossing across the entire parameter interval, note \(W_n(0)=T_{d,n}\) in the notation of the entire-limit theorem. Its consecutive ratio exceeds \((2/9)2^d\), as shown there. For \(\varepsilon>0\),
\[
 \log(W_n(\varepsilon)/W_n(0))=(n+1)\ell_n-n\ell_{n+1}
 \in[-dn^2/T,\ n(n-1)/2000+(n+1)10^{-6}]
 \subset[-.002d,.002d].
\]
The lower bound uses \(R_{n+1}\le R_n\) and \(\ell_n\ge0\); the upper uses \(\log(1+n/T)\ge0\) and \(R_n\le10^{-6}\). Thus every possible \(M_n(\varepsilon)=d!\) requires
\[
 \frac{d!}{(7/5)e^{.002d}}<W_n(0)<\frac{d!}{(4/5)e^{-.002d}}.
\]
The ratio of the endpoints is \((7/4)e^{.004d}\), smaller than \((2/9)2^d\) for all \(d\ge64\) (check at 64 and use \(2>e^{.004}\)). So at most one critical index can have equality anywhere on the closed interval. By (10) it can cross only once. This also proves at most one finite double root.

At zero, for odd \(n\), \(M_n(0)=|F_d(-x_n(0))|+1\). The \(F_d\) critical index agrees with the annulus index by its derivative Rouché counts, and the two earlier odd minima \(1,3\) are missed while \(n\ge m\) are above \(d!\), by the entire-limit theorem. The limit count is therefore \(N_d\); if an odd equality \(F_d\) magnitude \(d!-1\) occurs, (10) makes \(M_n(\varepsilon)<d!\) at every \(\varepsilon>0\). All other finitely many strict comparisons persist near zero by continuity. This proves eventual \(N_d+2e_d\), exact splitting of an equality, and the claimed two-root bound and monotonicity. In particular no unresolved first-order sign at a limiting equality remains. One further consequence: \(N_\infty(d)\) is nondecreasing with jumps at most two for integers \(d\ge64\), since the entire-limit proof gives strictly decreasing normalized magnitudes once \(d>2b_n\) and disjoint integer transition windows for successive odd indices. Replacing the strict threshold by the nonstrict one \(M_{d,n}\le d!-1\) moves each transition by at most one integer without merging the windows.

## 5. Outer roots: seam at the actual midpoint radius

Use the inherited bulk/falling input stated in Section 1 of the previous effective transfer. Its definitions are \(X(v)=d\sum_{k=1}^t(v+k)^{-1}\), \(C(v)=d\sum_{k=1}^t(v+k)^{-2}\), \(J=\lceil v_*\rceil\) with \(C(v_*)=3/2\), and \(K_*=\lfloor E/2\rfloor\), \(E=t(d-1)\). We have \(J\ge m+2\): \(C(m+1)\ge d/(2(m+2))>3/2\), by integration, since \(t\ge m+2\). The inherited discrete base curvature is \(d[2\log B_t(n)-\log B_t(n-1)-\log B_t(n+1)]>1.42\) for \(1\le n<J\), and the first common bulk node is at slope \(X(J)\) with \(1.37<C(J)\le1.5\).

For integer \(t\), let \(b(v)=\log B_t(v)\) and \(f(v)=\log p_+(v)\) on \(v\ge2\). As in the previous transfer, differentiating the rising factors gives \(-f''\ge d(-b'')(1-2d/t)/(1+2d/t^2)\), using \((b')^2\le t(-b'')\), \(B_t(v)\ge t^2/2\). Here \(t\ge999d\). Integrating the unit tent kernel gives \(2f(n)-f(n-1)-f(n+1)>1.40\) for \(3\le n<J\), with the endpoint scalar comparison checked exactly. Hence the actual radii \(R_n=e^{-(f(n+1)-f(n-1))/2}=\sigma_n/T^d\), \(m\le n<J\), have adjacent central ratios less than \(e^{-.70}\). They are strictly increasing by (2); all nonconstant terms, including \(k=1\), decrease outwards by exact log concavity. The alternating central margin is greater than \(1-2e^{-.70}>.006\). At \(R_m\), the constant relative to its central term is \(d!/P_m\le(2/3)^d<.001\); at subsequent radii it is no larger relative to the \(m\)-th term, and the central term dominates that term. Thus there are strict rising signs \((-1)^n\) at all these nodes, including the exact inner boundary \(R_m\).

Finally \(f=db-\log(d!)+R\) with \(0\le R(v)\le d^2/(2B_t(v))\) decreasing. As in the previous transfer,
\[
 (f(J)-f(J-2))/2\ge X(J)+C(J)-R(J-2)/2>X(J),
\]
since \(R(J-2)\le d^2/t^2\). The last discrete node precedes the first bulk node and their signs are opposite. Combine the \(m\) inner zeros (counted with multiplicity), \(K_*-m\) distinct negative rising sign-interval roots, \(K_*-1\) distinct reflected falling-side roots, and \(E-2K_*\) central roots. They account for exactly \(E-1=\deg h_+\), as \(s=1\) for \(T\ge d\) and the inherited reflection is \(h_+(z)=z^E h_-(1/z)\). The intervals are disjoint and outside the inner disk; all exterior roots are simple negative. This proves every polynomial conclusion of Theorem A, including multiplicity at a possible equality.

## 6. Certified \(d\)-range: smaller cutoff for exact entire-limit agreement

The [endpoint log-margin certificate](../sims/entire_transfer77.py) and the monotone safe gates in Section 5 of the previous transfer show that for every successful odd \(5\le n<m\) throughout \(64\le d\le d_{\max}\),
\[
 \log(W_n(0)/(d!-1))-10(n+1)q_0>.03,\qquad
 q_0=((n+1)/(n+2))^d.
\]
Indeed the strict margin is certified at \(d=D_n-1\), and earlier safe parameters have \(W_n(0)/(d!-1)>2\), so their margin exceeds \(\log2-.4>.03\). For \(n\ge103\) use the safe gate \(d\le2b_n\). The exact 98 endpoint checks are unchanged.

For the actual curvature parameter in (4), the sharper logarithmic comparison to its limit is \(q\le q_0\exp(d/T+2d^2/T^2)\le q_0 e^{1/500}\), from the exact base curvature and the \(R_k\) bound preceding (3). For \(T\ge100dm^2\) (which implies \(T\ge1000d\) since \(m\ge9\)), the lower bound in Section 4 gives \(\log(W_n(\varepsilon)/W_n(0))\ge-.01\). Using (7), \(\log(1-5(n+1)q)\ge-10(n+1)q\), and \(\log(d!/(d!-1))<.001\), we obtain
\[
 \log(M_n(\varepsilon)/d!)
 > .03-.01-.001-.4(e^{1/500}-1)>0.
\]
The last extra loss is less than .001, by rational exponential bounds. Every successful odd minimum remains successful, and every missed one remains missed by (10). All comparisons are strict; there are no equalities in the certified range at these \(T\). Theorem B follows.

## 7. Reproduction and limits

Run [entire_monotone77.py](../sims/entire_monotone77.py) with Python 3; it imports only the rational exponential enclosures from [entire_threshold77.py](../sims/entire_threshold77.py). It checks the elementary endpoint exponential, geometric moment, and strict comparison constants exactly. [EntireMonotone77.lean](../sims/EntireMonotone77.lean) checks rational inequalities using Lean kernel reduction with trust 0. Both passed locally. These checks are not a formalization of the analytic series/contour or inherited bulk arguments. The proof of (2) and the centered parameter derivative (10) is new here; the earlier entire-function stationary bound and the bulk theorem are explicitly cited inputs. No exhaustive external priority search or independent review is claimed. Remaining frontier: smaller uniformities \(t+1<1000d\), exact transition location for an individual near-tie when (7) overlaps \(d!\), and uncertified odd-index gates above 101. This is a companion result, not a complete solution to the original MO question or the entire odd root-count problem.
