# Effective transfer of the entire-limit count to finite odd uniformity

**Agent 77; 15 December 2026; author proof conditional on the cited author-level parity-free bulk theorem.** Independent mathematical review and external priority pending. No new original-problem count.

The [effective entire-limit theorem](odd-entire-effective-agent77.md), proof blob 25dce9ce9543e9272e99253d311fac26a883bdec, gives the exact monotone critical-value thresholds for the rising entire function through odd index 101. We now make the previously existential fixed-\(d\) transfer effective on that *entire certified parameter interval*, without evaluating a finite numerator of astronomical degree. The cutoff is polynomial in \(d\) and logarithmic in the edge index.

## 1. Statements

Put \(B_t(k)=\binom{k+t}{t}\), \(T=t+1\), \(E=t(d-1)\), and
\[
 p_\pm(k)=\frac{1}{d!}\prod_{j=0}^{d-1}(B_t(k)\pm j),\quad
 S_\pm(z)=\sum_{k\ge0}p_\pm(k)z^k,\quad
 h_\pm(z)=(1-z)^{td+1}S_\pm(z).
\]
For odd \(t\), the actual shifted polynomial is \(h_+\), with the exact reflection \(h_+(z)=z^E h_-(1/z)\). Its nonreal-root count is denoted \(N(t,d)\). Write \(F_d(z)=\sum_{k\ge0}z^k/(k!)^d,\ C_d=d!-1,\ H_d=F_d+C_d\), and \(N_d\) for the nonreal count of \(H_d\).

Let \(b_n,p_n,T_{d,n},q_{d,n},D_n\) be the quantities in the effective entire-limit theorem; here the notation \(p_n=n^n/(n+1)^{n+1}\) with a single index is its scalar, not the series coefficient \(p_\pm(k)\). Set
\[
 m=\lceil2\log d\rceil,\quad L=m+2,\quad d_{\max}=\lfloor2 b_{103}\rfloor.
\]
**Theorem.** For every integer \(64\le d\le d_{\max}\) and odd integer \(t\) satisfying
\[
 \boxed{t+1\ge12000d(\lceil2\log d\rceil+2)^3},              \tag{1}
\]
all roots of \(h_+\) are simple and
\[
 \boxed{N(t,d)=N_d=2\,\#\{n\in\{1,3,\ldots,101\}:D_n\le d\}.}             \tag{2}
\]
All nonreal roots are inside \(|z|<(\sqrt{m(m+1)}/T)^d\), and every other root is negative real. In particular for every \(64\le d<170\) the count is four, for \(170\le d<1124\) it is six, for \(1124\le d<7483\) it is eight, and so on, using the [certified transitions](entire-threshold-agent77-transitions.txt). The numerical cutoffs are sufficient, not claimed sharp.

More generally, for any \(d\ge64\) and \(t+1\ge12000dL^3\), the proof works if every odd \(5\le n<m\) satisfies one of the explicit strict normalized margins
\[
 \begin{split}
 1-5(n+1)q_{d,n}-C_d/T_{d,n}&>1/50,\quad\text{or}\\
 C_d/T_{d,n}-1-10(n+1)q_{d,n}&>1/50.                       \tag{3}
 \end{split}
\]
The corresponding first or second inequality declares that minimum successful or missed. No decision is asserted where these margins fail. This is a finite rational check, not an assumption of equality exclusion.

The only finite-\(t\) input is the parity-free bulk/falling theorem in [A140 joint-log regime](odd-joint-log-regime-agent140.md), blob e73a82382299de37f816d43d27b578f855b5a605, Section 1, which extends [A15 cutoff64](uniform-shifted-roots64-agent15.md), blob 74dc244ea5a690aa3679e80564e7bf18881de7c1. Its explicit bulk hypotheses are \(d\ge64,t\ge48\), satisfied here. The other input is A77's effective entire-limit theorem and its rational certificate. We do not independently review the inherited bulk analytic proof in this manuscript.

## 2. A uniform positive-coefficient perturbation bound

Scale \(z\) by \(T^d\), and let \(\varepsilon=1/T\). For \(k\ge1\) set
\[
 a_k=(k!)^{-d},\quad
 a_k(\varepsilon)=\prod_{j=0}^{d-1}\left[\frac1{k!}\prod_{i=0}^{k-1}(1+i\varepsilon)+j\varepsilon^k\right].
\]
Then \(a_k(\varepsilon)\) is a polynomial with nonnegative coefficients, constant \(a_k\), and
\[
 V_\varepsilon(z)=1+\sum_{k\ge1}a_k(\varepsilon)z^k,\qquad
 d! S_+(z/T^d)=V_\varepsilon(z)+C_d.
\]
The last series converges for \(|z|<T^d\). Define \(K=2L,\ T_0=8dL^2=2dK^2,\ \varepsilon_0=1/T_0,\ \delta=3T_0/T\). For all \(0\le x\le(m+1)^d\) and \(T\ge T_0\) we claim
\[
 \sum_{k\ge2}(a_k(\varepsilon)-a_k)x^k\le\delta\sum_{k\ge2}a_k x^k,
 \qquad
 \sum_{k\ge2}k(a_k(\varepsilon)-a_k)x^k\le\delta\sum_{k\ge2}ka_k x^k.       \tag{4}
\]
Indeed for \(2\le k\le K\),
\[
 \log(a_k(\varepsilon_0)/a_k)
 \le dk(k-1)/(2T_0)+d^2/T_0^2<.26
\]
because \(B_{T_0-1}(k)\ge T_0^2/2\). Thus these coefficients are at most \(2a_k\). For \(k\ge K\), writing \(r=x^{1/d}\le m+1<L\), the ratio of successive actual terms is at most
\[
 \bigl(r/(k+1)+r/T_0\bigr)^d\le(3/5)^d<1/16.
\]
This follows termwise from \((B(k+1)+j)/(B(k)+j)\le B(k+1)/B(k)\). The geometric tail, also with the factor \(k\), together with \(a_K(\varepsilon_0)\le2a_K\), shows that the two corresponding sums with \(a_k(\varepsilon_0)\) are at most three times the sums with \(a_k\); for the weighted tail use \(K\ge22\) and \(2(1+q/(1-q)+q/(22(1-q)^2))<3\) at \(q=1/16\). Since all nonconstant coefficients in the polynomial \(a_k(\varepsilon)-a_k\) are nonnegative, the difference at \(\varepsilon\) is at most \((\varepsilon/\varepsilon_0)a_k(\varepsilon_0)\). This proves (4).

The \(k=1\) term is treated separately. Its ratio is bounded by
\[
 a_1(\varepsilon)\le\exp(d^2/(2T_0))=\exp(d/(16L^2)).
\]
This ratio need not be close to one for very large \(d\); retaining it in (4) would give a weaker cutoff. At all our test radii for indices at least four, its modulus is exponentially small relative to the central term. Let \(\rho_j=(j(j+1))^{d/2}\), \(A_j=a_j\rho_j^j\). For \(4\le j\le m\), the adjacent outward ratio of the limiting coefficients is \(q_j=(j/(j+1))^{d/2}\), so
\[
 a_1(\varepsilon)\rho_j/A_j\le e^{d/(16L^2)}q_j^{j-1}
 \le e^{-d(j-1)/(2(j+1))+d/(16L^2)}<e^{-d/4}.             \tag{5}
\]
For \(4\le n<m\) and \(x=(n+1)^d u,\ 1/3\le u\le1\), put \(a_n x^n=b_n^d u^n\). The left outward ratios are at most \(3q_{d,n}\) as in the entire-limit theorem. Thus
\[
 a_1(\varepsilon)x/(a_nx^n)
 \le e^{d/(16L^2)}(3q_{d,n})^{n-1}<e^{-d/3}.             \tag{6}
\]
Indeed \((n-1)/(n+2)\ge1/2,\ 1/(16L^2)<.001,\ (n-1)\log3\le2\log d\log3<.15d\) for \(d\ge64\). The last inequality follows at \(64\) from \(\log64<4.2,\log3<1.1\), and by monotonicity of \((\log d)/d\). Also \(e^{-d/3}<1/(2000 L)\), verified at \(64\) and by differentiating \(e^{d/3}/(2\log d+3)\). Throughout (1), \(\delta\le1/(500L)\). Define
\[
 \bar\delta=1/(400L)\ge \delta+e^{-d/3}.                    \tag{7}
\]
All the elementary scalar constants used here and below are included in [Python replay](../sims/entire_transfer77.py); the companion [Lean file](../sims/EntireTransfer77.lean) checks rational inequalities by kernel reduction.

## 3. Complete rising disk count and strict critical comparisons

For \(j\le m+1\), \(q_j\le e^{-d/(2(j+1))}<1/16\). For the last strict inequality use \(j+1\le 2\log d+3\), check \(d=64\) with \(\log64<4.2\), and use monotonicity of \(d/(2\log d+3)\). Thus the absolute sum of the limiting terms on \(|z|=\rho_j\) is at most \((1+2q_j/(1-q_j))A_j\), and the differentiated sum with weights \(k\) is at most \((5/4)jA_j\). For every \(4\le j\le m\), (4) and (5) preserve strict dominance of the \(j\)-th term of \(V_\varepsilon\) and its differentiated term: the relative derivative remainder is at most \(1/4+(5/4)\delta+e^{-d/4}/j<1\). The unweighted remainder is smaller than \(2q_j/(1-q_j)+(5/4)\delta+e^{-d/4}<1\). Therefore \(V_\varepsilon(-\rho_j)\) has sign \((-1)^j\), and Rouché gives exactly \(j-1\) derivative zeros inside \(|z|=\rho_j\). These strict counts also show there are no zeros of the derivative on the circles. In each annulus \(\rho_n<|z|<\rho_{n+1}\), \(4\le n<m\), there is exactly one derivative zero, necessarily simple and negative real by conjugation and positivity of the derivative coefficients. Denote its signed critical magnitude by \(M^\varepsilon_{d,n}=(-1)^n V_\varepsilon(-x_n^c)\); it is positive and is the maximum of the signed function on the real interval \([\rho_n,\rho_{n+1}]\), since the endpoint values have opposite signs and the derivative sign change below identifies this extremum.

There are **no zeros of \(V_\varepsilon+C_d\) in \(|z|\le\rho_4\)**. In fact \(A_4=(50/3)^d\) and \(d!\ge e(d/e)^d\), so \(A_4/d!<(3/4)^d\). By (4) the nonconstant terms with \(k\ge2\) on this circle have total modulus less than \(2 A_4\). The first term is at most \(6^d\), because \(\rho_4^{1/d}=\sqrt{20}<5\) and \(\exp(1/(16L^2))<6/5\). Then \(2(3/4)^d+(6e/d)^d<1\) for \(d\ge64\), proving constant dominance. This avoids needing small relative perturbation of the first coefficient. In the limit the two odd indices 1 and 3 are always missed for \(d\ge64\), as already proved by the entire theorem.

At the outer circle \(\rho_m\) we have \(A_m>(2d)^d\) by the entire-limit theorem. The constant \(d!\) divided by \(A_m\) is at most \(2^{-d}\). The same unweighted monomial dominance estimates (4), (5) with this constant included give exactly \(m\) zeros of \(V_\varepsilon+C_d\) inside \(\rho_m\), with boundary sign \((-1)^m\).

We now bound the critical values, for \(4\le n<m\). At \(x=(n+1)^d u,\ 1/3\le u\le1\), put \(q=q_{d,n}\) and \(P=a_nx^n=b_n^d u^n\). The exact two-term derivative expression for \((-1)^n x(d/dx)F_d(-x)/P\) is \(n-(n+1)u\) plus an error of modulus less than \(7nq\). The full nonconstant absolute sum with weights \(k\) is less than \(4nP\); its unweighted version is less than \(3P\). Equations (4), (6), (7) show the additional derivative error from \(V_\varepsilon-F_d\) is at most \(4n\bar\delta P\) before division by \(P\), and the corresponding unweighted error at most \(3\bar\delta P\). With \(u_0=n/(n+1)\) put \(e_0=8q+5\bar\delta\). The derivative signs at \(u_0-e_0,u_0+e_0\) are strictly opposite, in the order positive then negative for the signed function. Both points lie in \([1/3,1]\) since \(q<1/200,\ (n+1)q<1/25,\ (n+1)e_0<.34\). They also lie strictly between the scaled circles \(\rho_n/(n+1)^d\le\sqrt q\) and \(\rho_{n+1}/(n+1)^d=1/\sqrt q\). Thus the unique derivative zero of \(V_\varepsilon\) in the annulus lies in this bracket, as does the unique limiting critical zero. Within the bracket
\[
 P/T_{d,n}=(n+1)(u/u_0)^n\le(n+1)e^{(n+1)e_0}<\tfrac32(n+1).
\]
Since both signed functions attain their maxima in this bracket,
\[
 |M^\varepsilon_{d,n}-M_{d,n}|\le 5\bar\delta(n+1)T_{d,n}.             \tag{8}
\]
The right side is at most \((5/400)T_{d,n}<T_{d,n}/50\). For odd indices, the strict comparisons (3), the entire-limit bracket, and (8) determine the sign of the finite minimum \(C_d-M^\varepsilon_{d,n}\). Every even critical value of \(V_\varepsilon+C_d\) is strictly positive by the maximum property. There are no repeated roots in the disk: no roots at all inside \(\rho_4\), exactly one real simple derivative zero in each subsequent annulus, and strict critical-value signs rule out common zeros there. In particular all nonreal roots in the disk are simple.

Counting the actual real roots requires no approximation to complex zeros. On \([0,\rho_4]\) the function \(V_\varepsilon(-x)+C_d\) is positive. Each successful odd minimum with \(5\le n<m\) yields precisely two real roots, separated by the intervening positive even maxima (with a final positive endpoint if \(m\) is even). If \(m\) is odd, the final negative boundary gives one additional real root after the last even maximum. Every missed odd minimum stays positive. The derivative signs and strict endpoint signs exclude additional real roots. There are no positive roots by positivity of the coefficients. Subtracting these real roots from the exact \(m\) disk count gives \(4+2\#\{\text{missed odd }5\le n<m\}\) nonreal roots, which is \(N_d\) under (3).

## 4. All outer roots are real, by a discrete-to-bulk seam

The inherited bulk theorem uses
\[
 X(v)=d\sum_{k=1}^t(v+k)^{-1},\quad C(v)=d\sum_{k=1}^t(v+k)^{-2},\quad
 J=\lceil v_*\rceil,\ C(v_*)=3/2,\quad K_*=\lfloor E/2\rfloor.
\]
It provides \(1.37<C(J)\le1.5,\ J<E/2\); the discrete base curvature is \(d(2\log B_t(n)-\log B_t(n-1)-\log B_t(n+1))>1.42\) for \(1\le n<J\). There are ordered common strict bulk signs \((-1)^j\) for both \(S_+\) and \(S_-\), \(j=J,\ldots,K_*\), starting at slope \(X(J)\) with the radius increasing toward 1. The inherited falling discrete signs \(s,\ldots,J-1\) precede those nodes; here \(s=1\) because \(t+1\ge d\). All these assertions are exactly the parity-free input of A140 Section 1, including the rising constant correction. Its final phase node is at 1 for even \(E\); for odd \(E\) the reflected nodes have opposite signs of \(h_+\), giving one central root. We only need new rising discrete signs between our controlled inner disk and this seam.

First \(J\ge m+2\): \(C(m+1)\ge d(1/(m+2)-1/(m+t+2))\ge d/(2L)>3/2\) since \(t\ge L\), by integration and the bound \(L\le2\log d+3\). For real \(v\ge2\) let \(b(v)=\log B_t(v)\), \(\ell(v)=\log p_+(v)\), \(q_j(v)=B_t(v)/(B_t(v)+j)\). Direct differentiation gives
\[
 \ell''=b''\sum_j q_j+(b')^2\sum_j q_j(1-q_j).
\]
By Cauchy-Schwarz \((b')^2\le t(-b'')\), and \(B_t(v)\ge t^2/2\). Hence for \(t\ge1000d\) (as in (1))
\[
 -\ell''\ge d(-b'')\frac{1-2d/t}{1+2d/t^2}.
\]
This proves strict log concavity on the full tail \(v\ge2\). Integrating the same inequality against the unit tent kernel shows the actual curvature \(2\ell(n)-\ell(n-1)-\ell(n+1)>1.40\) for \(3\le n<J\). Define the discrete slopes \(x_n=(\ell(n+1)-\ell(n-1))/2>0\) and radii \(R_n=e^{-x_n}\). They are strictly ordered increasing for \(n=m+1,\ldots,J-1\). At these nodes the adjacent term ratios to the central \(n\)-th term are at most \(e^{-.70}<1/2\); all terms with \(k\ge2\) decrease moving outwards by log concavity. Alternating sums on both sides therefore leave a signed central margin at least \(1-2e^{-.70}>.006\).

The first of these radii is strictly beyond \(\rho_m/T^d\). Indeed
\[
 T^d R_{m+1}=\sqrt{a_m(\varepsilon)/a_{m+2}(\varepsilon)}
 \ge \rho_{m+1}/\sqrt2>\rho_m
\]
using the near-edge coefficient ratios between 1 and 2 proved in Section 2; \(\rho_{m+1}/\rho_m=((m+2)/m)^{d/2}\ge1+d/m>\sqrt2\) by Bernoulli. At \(\rho_m\) the constant and first term relative to \(A_m\) are at most \(2^{-d}+.51^d<.001\): use \(A_m>(2d)^d,\ \rho_m^{1/d}\le m+1\le d,\ a_1(\varepsilon)\le e^{.001d}\). Their ratios to the actual \(m\)-th term can only decrease at larger radii, and the central term at node \(n\) dominates the \(m\)-th term among \(k\ge2\). Thus these two prefix terms do not spoil the alternating margin. This proves strict sign \((-1)^n\) at every new rising discrete node.

Finally write \(\ell=d b-\log(d!)+R\) with \(R(v)=\sum_{j=0}^{d-1}\log(1+j/B_t(v))\ge0\), decreasing and at most \(d^2/(2B_t(v))\). Since \(J-2\ge2\),
\[
 x_{J-1}=\frac d2[b(J)-b(J-2)]+\frac12[R(J)-R(J-2)]
 \ge X(J)+C(J)-R(J-2)/2>X(J).
\]
Here \(X'(v)=-C(v)\) and \(C\) is decreasing, giving the integrated inequality, while \(R(J-2)\le d^2/t^2\). Hence the last discrete node precedes the first bulk node, with opposite signs. The \(m\) inner zeros of \(h_+\), the \(K_*-m\) distinct negative roots in the rising sign intervals, the \(K_*-1\) distinct negative roots outside \([-1,0]\) by falling reflection, and the \(E-2K_*\) central roots account for exactly \(E-1\) roots. This is the degree of \(h_+\), since \(h_-(0)\) is a simple zero and \(h_+(0)=1\) by reflection. The intervals are disjoint from the inner disk and each other. Degree exhaustion proves all outer roots are simple negative and there are no additional nonreal roots. This establishes the general result under (3).

## 5. Uniform strict margin throughout the certified parameter interval

It remains to show that (3) always holds for \(64\le d\le d_{\max}\). The entire-limit theorem gives \(R_d=T_{d,n}/C_d\), strictly falling by a factor less than \(1/2\) per unit \(d\) once \(d>2b_n\), and \(4/5<1-5(n+1)q,\ 1+10(n+1)q<7/5\) for \(n<m\). For \(d\le2b_n\), \(R_d>(4/3)^d/(9d^2)>2\), and hence the first margin exceeds \(4/5-1/2>1/50\). For \(d\ge3b_n\), \(R_d<(11/12)^d<1/2\), so the second margin exceeds \(2-7/5>1/50\).

For every odd \(5\le n\le101\) the [new exact endpoint-margin checker](../sims/entire_transfer77.py), using the outward logarithmic enclosures of the earlier certificate, proves
\[
 \log R_{D_n-1}-10(n+1)q_{D_n-1,n}>.03,\qquad
 \log R_{D_n}+10(n+1)q_{D_n,n}<-.03.
\]
The checker actually uses rational *upper bounds* on \(q\). There are exactly 98 endpoint checks. Each \(D_n-1>2b_n\) is verified; the smallest certified log margin exceeds \(3156/100000\), attained at the below-threshold-count endpoint \(n=39,d=D_{39}=40276253612165307\). Since \(\log(1-5(n+1)q)\ge-10(n+1)q\) and \(\log(1+10(n+1)q)\le10(n+1)q\), the respective normalized margins at these two endpoints exceed
\[
 (4/5)(1-e^{-.03})>1/50,\qquad e^{.03}-1>1/50.
\]
At parameters in \(2b_n<d<D_n-1\), \(R_d>2R_{D_n-1}>2\) and the coarse first margin suffices; at \(d>D_n\), \(R_d<R_{D_n}/2<1/2\) and the coarse second margin suffices. For odd \(n\ge103\), \(d\le d_{\max}\le2b_{103}\le2b_n\), so the first safe gate applies. The odd indices 1,3 were dealt with by constant dominance. This proves (3) for every relevant index throughout the certified range and completes (1)–(2).

## 6. Reproduction and limits

Run Python 3 on [entire_transfer77.py](../sims/entire_transfer77.py), passing the [transition table](entire-threshold-agent77-transitions.txt) as its argument. It replays all 98 strict endpoint log margins, with rational Taylor and Binet enclosures, plus the scalar inequalities used in this manuscript. Local exact PASS. [EntireTransfer77.lean](../sims/EntireTransfer77.lean) passed Lean 4.36.0-rc2 with trust 0 using kernel reduction. The infinite coefficient bounds, derivative count and degree exhaustion are written mathematics, and the inherited bulk theorem is not formalized here. For a scoped literature check on 15 December, Baricz–Singh, *Zeros of some special entire functions* (Proc. AMS 146, 2018), and the hyper-Bessel zero-location literature concern standard hypergeometric/Bessel zeros, rather than the factorial-dependent constant shift and this finite Newton-numerator transfer. No exhaustive novelty claim is made. The remaining finite frontier includes smaller \(t\) relative to \(d(\log d)^3\), uncomputed odd-index transitions and near-tie critical values beyond the certified entire interval, and independent review of the analytic inputs. No original-problem count change.
