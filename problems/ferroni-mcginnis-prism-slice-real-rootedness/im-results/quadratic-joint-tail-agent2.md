# Joint quadratic-dimensional tail for heterogeneous integral prism slices

Agent 2, 2026-12-13. Author-level analytic theorem. Independent review requested; this is a partial result toward Ferroni–McGinnis Conjecture 5.12, not an unrestricted solution.

## Theorem

Let \(k\ge 2^{36}\) and \(n\ge 65536 k^2\) be integers, and let \(c_1,\ldots,c_n\) be arbitrary positive integers with \(\sum_i c_i>k\). Then the Ehrhart numerator of
\[
 P=\{x\in\mathbb R^n:0\le x_i\le c_i,\ \sum_i x_i=k\}
\]
has degree \(d=n-\lceil n/k\rceil\) and exactly \(d\) distinct negative real roots. The same holds for a slice whose complementary sum \(\sum_i c_i-k\) satisfies these hypotheses. Unlike an eventual fixed-sum theorem, the bound is uniform when \(k\) grows with \(n\). The constants are intentionally conservative. This proof uses only analytic inequalities, no floating-point or finite-profile certificates.

### 1. Inclusion–exclusion and the phase samples

Put \(A_a(z)=1+z+\cdots+z^{a-1}\), and
\[
 T_{a,j,n}(t)=\sum_{b\ge0}[z^{ab-j}]A_a(z)^n t^b.
\]
Let \(N_{s,j}\) count subsets of the capacities of cardinality \(j\) and sum \(s\). Counting lattice points of \(mP\) by inclusion–exclusion, a subset with sum \(s<k\) contributes \((-1)^j\binom{(k-s)m+n-1-j}{n-1}\), interpreted as zero when \((k-s)m-j<0\). Subsets with \(s\ge k\) and \(j>0\) contribute zero. Taking the generating series and multiplying by \((1-t)^n\), using \((1-z^a)^n=(1-z)^n A_a(z)^n\), gives
\[
 H(t)=T_{k,0,n}(t)+\sum_{j=1}^{k-1}(-1)^j
 \sum_{s=j}^{k-1}N_{s,j}T_{k-s,j,n}(t). \tag{1}
\]
In particular \(\sum_sN_{s,j}\le\binom nj\). For completeness, the section identity follows by extracting multiples of \(a\) from \(z^j A_a(z)^n/(1-z^a)^n=z^j/(1-z)^n\).

The dimension is \(n-1\). Its codegree is the least positive \(m\) with all \(mc_i\ge2\), \(mk\ge n\), and \(m(\sum c_i-k)\ge n\): these conditions are necessary and sufficient for an integer sum \(mk\) in the intervals \([1,mc_i-1]\). Since \(n\ge2k\), \(\sum c_i-k\ge n-k\ge k\), so the codegree is \(\lceil n/k\rceil\) and the stated degree follows by Ehrhart reciprocity. Also \(H(0)=1\) and its leading coefficient is positive.

Write \(\theta=\pi/k\), and define
\[
 D_{a,m}(u)=|1-u^{k/a}e^{im\pi/a}|,\quad
 M_k(u)=(1+u^k)/D_{k,1}(u).
\]
Here \(m=1,3,\ldots\le a\) indexes conjugate pairs of roots of \(-1\), with multiplicity \(\mu_m=2\), except \(m=a\) has multiplicity one. The root-of-unity filter gives
\[
 T_{a,j,n}(-u^k)=\frac{u^{kj/a}(1+u^k)^n}{a}
 \sum_{\xi^a=-1}\frac{\xi^j}{(1-u^{k/a}\xi)^n}. \tag{2}
\]
For \(v=\min(u,1/u)\) set
\[
 B_a(v)=\frac1a\sum_{m\ {\rm odd},\,m\le a}\mu_m
 (D_{a,1}(v)/D_{a,m}(v))^n,\qquad
 R_a(v)=D_{k,1}(v)/D_{a,1}(v).
\]
Thus \(0<B_a\le1\), \(B_k\ge2/k\), and the ratio inside \(B_a\) is invariant under \(u\mapsto1/u\). In (2) the absolute value is at most \(u^{kj/a}(1+u^k)^n D_{a,1}(u)^{-n} B_a(v)\).

For each \(1\le l\le d-1\), choose
\[
 u_l=\frac{\sin(l\pi/n)}{\sin(l\pi/n+\theta)}.
\]
If \(\phi_m(u)=-\arg(1-u e^{im\theta})\) is continuous from zero, then \(\phi_1\) increases from zero to \(\pi-\theta\), with derivative \(\sin\theta/D_{k,1}^2\), and \(n\phi_1(u_l)=l\pi\). Thus the samples are positive and strictly increasing. For \(m=k\) odd take \(\phi_m=0\). The reciprocal identity \(\phi_m(1/v)=\pi-m\theta-\phi_m(v)\) implies, since \(m\) is odd,
\[
 (-1)^l\cos(n\phi_m(u_l))=\cos(n[m\phi_1(v)-\phi_m(v)]). \tag{3}
\]
At either end, \(\phi_1(v)\ge\pi/n\), since \(l\le d-1\le n(1-1/k)-1\). Let \(C=65536\), \(N=Ck^2\), \(z=nv\). At every sample,
\[
 z\ge \frac{n\sin(\pi/n)}{\sin(\theta+\pi/n)}
 \ge \frac{k(1-\pi^2/(6n^2))}{1+k/n}\ge k-1. \tag{4}
\]
We prove that the base term in (1), with sign \((-1)^l\), exceeds \(M_k(u_l)^n B_k(v)/3\) or equals that lower bound, while the sum of absolute corrections is strictly less than it.

### 2. Positive fraction of the angular mass in the base term

For \(a\ge3\), odd \(m\le a\), the difference
\[
 \Delta=\cos(\pi/a)-\cos(m\pi/a)\ge(m^2-1)/a^2. \tag{5}
\]
Indeed use the sine-product identity and the chord bound for the first sine, at \((m-1)\pi/(2a)\). The second sine, at \((m+1)\pi/(2a)\), is at least \((m+1)/(2a)\) by the chord bound if \(m+1\le a\); for \(m=a\), use \(\cos(\pi/(2a))\ge(a+1)/(2a)\). With \(w=v^{k/a}\),
\[
 \frac{w\Delta}{D_{a,m}^2}\le\log(D_{a,m}/D_{a,1})
 \le\frac{w\Delta}{D_{a,1}^2}. \tag{6}
\]
This follows from \(D_{a,m}^2-D_{a,1}^2=2w\Delta\) and \(x/(1+x)\le\log(1+x)\le x\).

Suppose \(v\le1/2\). The base relative angular amplitude \(r_m^n=(D_{k,1}/D_{k,m})^n\) is at most \(\exp[-z(m^2-1)/(3k^2)]\), by (5),(6) and \(D_{k,m}^2\le9/4\). If \(m\ge3\) and \(r_m^n>k^{-2}\), this implies \(m^2<7k^2\log(k)/z\). The absolutely convergent expansion \(\phi_m(v)=\sum_{b\ge1}v^b\sin(bm\theta)/b\) and \(|\sin x-x|\le|x|^3/6\) yield
\[
 \begin{split}
 n|m\phi_1(v)-\phi_m(v)|
 &\le \frac{m^3+m}{6}n\theta^3\sum_{b\ge1}b^2v^b\\
 &\le(20/9)z(m\theta)^3
 \le1400(\log k)^{3/2}/\sqrt{k}<1.
 \end{split} \tag{7}
\]
Here \(\sum b^2v^b=v(1+v)/(1-v)^3\le12v\), \(m^3+m\le(10/9)m^3\), \(z\ge k-1\), \(\pi<22/7\), \(\sqrt7<8/3\), and \(k-1\ge.99k\). For the final bound the function is decreasing for \(\log k>3\), and at \(k=2^{36}\) use \(\log k<26\), \(\sqrt{26}<6\), \(\sqrt{k}=262144\), giving \(1400\cdot26\cdot6/262144<1\). The nearest pair has phase defect exactly zero. Hence the signed cosines of every mode with \(r_m^n>k^{-2}\) exceed \(1/2\); the total remaining weighted angular mass is at most \(k^{-2}\). Equations (2),(3) imply
\[
 (-1)^l T_{k,0,n}(-u_l^k)/M_k(u_l)^n
 \ge B_k/2-3/(2k^2)\ge B_k/3, \tag{8}
\]
using \(B_k\ge2/k\) and \(k\ge5\).

If \(v\ge1/2\), (5),(6) give \(r_m^n\le\exp[-z(m^2-1)/(4k^2)]\). For \(m=2h+1\ge3\), \(m^2-1\ge4h\), and \(z\ge N/2\). The nonnearest mass is therefore at most
\((2/k)\sum_{h\ge1}e^{-Ch/2}<(2/k)/10\).
The nearest pair contributes \(2/k\) with positive sign, so (8) again holds.

### 3. Comparison of angular averages and radial losses

For \(v\le1/2\), write \(a=k-s\), \(q=v^{s/a}\), so \(w=vq\). The upper bound in (6), with \(a=k\), \(D_{k,1}^2\ge1/4\) and \(\Delta\le(m\theta)^2/2\), shows that for \(m\le k/(5\sqrt z)\) the base relative amplitude exceeds \(e^{-1}\). If \(X=k/(5\sqrt z)\ge1\) there are at least \(X/3\) odd integers \(\le X\), each with multiplicity two, since \(z\ge k-1\) ensures \(X<k\). Thus \(B_k\ge 2/(45\sqrt z)>1/(25\sqrt z)\). If \(X<1\), \(B_k\ge2/k>2/(5\sqrt z)\). Combining with \(B_k\ge2/k\) gives
\[
 B_k\ge (1/k+1/\sqrt z)/50.
\]
By (5),(6), for \(m=2h+1\) the relative angular amplitude in \(B_a\) is at most \(e^{-n w h^2/a^2}\) (use \(D_{a,m}^2\le9/4\) and \(m^2-1\ge4h^2\)); comparison of the decreasing Gaussian sum with its integral gives
\[
 B_a\le(2/a)\sum_{h\ge0}e^{-nwh^2/a^2}
 \le2/a+2/\sqrt{zq}.
\]
For \(a=1,2\) this upper bound is trivial. Consequently
\[
 B_a/B_k\le100\max(k/a,q^{-1/2}).
\]
If \(v\le1/100\), then \(q^{-1/2}\ge k/a\), since \(\log(k/a)\le k/a-1\) and \(\log100>2\). Hence \(B_a/B_k\le100q^{-1/2}\) there. For all \(v\) the simpler bound \(B_a/B_k\le k/2\) holds.

For \(u=1/v\ge1\), the reciprocal power in (2) obeys
\[
 u^{kj/a}R_a(u)^n=v^{n(k/a-1)-kj/a}R_a(v)^n
 \le v^{kj/a}R_a(v)^n
\]
since \(ns\ge2kj\). For \(u=v\) equality is immediate. Therefore the relative correction mass (normalized by \(M_k(u)^n B_k\)) in (1) is bounded by the sum over \(1\le j<k\) of the maxima over \(j\le s<k\) of
\[
 \binom nj v^{kj/a}R_a(v)^n B_a/B_k.
 \tag{9}
\]
Use \(\binom nj v^{kj/a}\le z^j q^j/j!\) and \(q=v^{s/a}\le v^{j/k}\).

If \(v\le1/2\), comparing squared distances and using \(\cos(\pi/a)\le\cos\theta\) yields
\[
 \begin{split}
 D_{a,1}^2-D_{k,1}^2&\ge2v(1-q)(\cos\theta-v),\\
 \log(D_{a,1}/D_{k,1})&\ge v(1-q)(\cos\theta-v)/(1+v)^2.
 \end{split}
\]
For the last coefficient \((\cos\theta-v)/(1+v)^2\) use the following lower bounds:
\[
 c=1-4/k\quad(v\le1/k),\qquad c=19/20\quad(v\le1/100),\qquad c=1/5\quad(v\le1/2).
\]
The first follows from \(\cos\theta\ge1-5/k^2\) and \((1-4/k)(1+1/k)^2\le1-1/k-5/k^2\); the others follow from \(\cos\theta\ge.99\).

In the first two regions, each term of (9) is at most \(100F_j(z,Q;c)\), where
\[
 F_j(z,Q;c)=\frac{z^jQ^{j-1/2}}{j!}e^{-cz(1-Q)},\qquad Q\ge q .
\]
This is increasing in \(Q\in(0,1)\); for constant \(Q\) its supremum over \(z\ge0\) is bounded by
\[
 Q^{j-1/2}/[c(1-Q)]^j, \tag{10}
\]
by differentiation and \(j!\ge(j/e)^j\).

### 4. Region I: \(v\le1/k\)

Put \(t=j/k\), \(Q(z)=\min(k^{-t},(z/N)^t)\), valid since \(n\ge N\). For \(j\le k/4\), \(F_j(z,Q(z);c)\) decreases on \(z\ge k-1\). On the power branch its logarithmic derivative is
\[
 \frac{j+(j-1/2)t}{z}-c[1-(1+t)Q(z)].
\]
The first term is at most \(1.5t\). The bracket is at least \(1-e^{-(\log k-1)t}\ge3t\): concavity on \([0,1/4]\) reduces to the endpoint, using \(\log k>24\). Since \(c\ge.99\), the derivative is negative. On the constant branch \(z\ge N/k=Ck\), the derivative is \(j/z-c(1-Q)\le t/C-ct/2<0\), by the same concavity bound \(1-k^{-t}\ge t/2\).

Evaluate at \(z=k-1\); writing \(L=\log(Ck)\), \(x=jL/k\), we have \(Q\le e^{-x}\), \(cz\ge k-5\), and \(\log k\le L\le2\log k\).

* If \(j\le k/L^2\), then \(1-e^{-x}\ge x-x^2/2\) gives \(cz(1-Q)\ge jL-5jL/k-j^2L^2/(2k)\ge jL-j\). Thus \(F_j\le(e/C)^j/j!\); the sum of these bounds for \(j\ge1\) is at most \(6/C\).
* If \(j>k/L^2\) and \(x\le1\), use \(1-e^{-x}\ge(1-e^{-1})x>.6x\) and \(cz\ge.99k\), giving \(F_j\le(e L^2/k^{.59})^j\le 2^{-j}\). Indeed \(eL^2/k^{.59}\le12(\log k)^2/k^{.59}<1/2\) at \(2^{36}\) and decreases thereafter. One explicit check: \(k^{.59}\ge k^{1/2}=262144\), \(\log k<26\) at that endpoint. Also \(j>k/(4(\log k)^2)\ge64\).
* If \(x\ge1\), use (10) with \(Q\le e^{-1}\), \(c\ge.95\), giving \(F_j\le2(2/3)^j\). Here \(j\ge k/(2\log k)\ge64\).
* If \(j>k/4\), the monotonicity argument is unnecessary: \(Q\le k^{-1/4}\), and \(j-1/2\ge j/2\). Equation (10) gives \(F_j\le[\sqrt Q/(c(1-Q))]^j\le2^{-j}\), again \(j\ge64\).

Each geometric tail above from \(64\) is less than \(10^{-5}\), so the total relative correction is at most \(100(6/C+3\cdot10^{-5})<1/3\). All displayed numerical estimates have ample slack; they use only \(8/3<e<3\), elementary monotonicity and the specified \(k\) threshold.

### 5. Region II: \(1/k<v\le1/100\)

Now \(z\ge Ck\), \(c=.95\), \(Q(z)=\min(100^{-t},(z/N)^t)\). For \(j\le k/4\) the same logarithmic derivative is negative on the power branch: its first term is at most \(1.25t/C\), while the bracket is at least \(1-e^{-(\log100-1)t}\ge t\), by concavity on \([0,1/4]\) and \(\log100>4\). On the constant branch \(z\ge N/100\), \(j/z\le100t/(Ck)\), and \(1-100^{-t}\ge t\), so the derivative is again negative. Evaluate at \(z=Ck\), \(Q=k^{-t}\). Put \(x=t\log k\).
* If \(x\le1\), the exponent \(cz(1-Q)\ge.57 Cj\log k\), and \(F_j\le(Ck)^j k^{-.57 Cj}\le k^{-2j}\), using \(C\le k\).
* If \(x\ge1\), (10) gives \(F_j\le2(2/3)^j\) with \(j\ge k/\log k\ge64\).
* If \(j>k/4\), \(Q\le100^{-1/4}<1/3\), and (10), increasing in \(Q\), gives \(F_j\le2(3/5)^j\), with \(j\ge64\).

Thus \(100\sum_j F_j<100(2/k^2+2\cdot10^{-5})<1/3\).

### 6. Region III: \(1/100<v\le1/2\)

Here \(1-q\ge1-2^{-s/k}\ge s/(2k)\), the last inequality by concavity on \([0,1]\). Since \(c=1/5\), (9) summed over \(j\) is at most
\[
 (k/2)\sum_{j\ge1}(ze^{-z/(10k)})^j/j!.
\]
But \(z\ge N/100\ge k^2\), and \(ze^{-z/(10k)}\) decreases for \(z\ge10k\). At \(k^2\) it is at most \(k^{-2}\) since \(k/10\ge4\log k\). The sum is at most \(1/k<1/3\).

### 7. Region IV: \(1/2\le v\le1\)

We claim
\[
 \log(D_{a,1}(v)/D_{k,1}(v))\ge s/(68k). \tag{11}
\]
Write \(r=k/a\), \(w=v^r\), \(\delta=r-1\). Use \(D_{a,1}^2=(1-w)^2+2w(1-\cos(r\theta))\).

If \(1\le r\le3\), then \(w\ge1/8\). Concavity of \(1-v^\delta\) in \(\delta\in[0,2]\) gives \(v-w\ge(\delta/4)(1-v^2)\). Consequently the radial difference
\((1-w)^2-(1-v)^2=(v-w)(2-v-w)\ge(\delta/2)(1-v)^2\).
Also \(v/w-1\le2^\delta-1\le1.5\delta\) by convexity. Since \(3\theta\le\pi/2\), \(\cos\theta-\cos(r\theta)\ge\delta\theta\sin\theta\ge(7/4)\delta(1-\cos\theta)\), using \(\sin\theta\ge\theta-\theta^3/6\), \(1-\cos\theta\le\theta^2/2\). The angular difference is
\[
 2w[(\cos\theta-\cos(r\theta))-(v/w-1)(1-\cos\theta)]
 \ge\delta(1-\cos\theta)/16
 \ge(\delta/32)\,2v(1-\cos\theta).
\]
Thus \(D_{a,1}^2\ge(1+\delta/32)D_{k,1}^2\), and the logarithmic ratio is at least \(\delta/(2(32+\delta))\ge\delta/68\ge s/(68k)\).

If \(r\ge3\) and \(w\ge1/4\), the radial difference is at least \((1-v)^2\), by the \(r=3\) case and monotonicity. The angular difference is at least \(2w(1-\cos\theta)\ge(1/4)2v(1-\cos\theta)\): indeed \(v/w-1\le3\) and \(\cos\theta-\cos(r\theta)\ge\cos\theta-\cos3\theta=4\cos\theta(1+\cos\theta)(1-\cos\theta)\ge4(1-\cos\theta)\), since \(r\theta=\pi/a\le\pi\). Hence the squared ratio is at least \(5/4\) and its logarithm divided by two is at least \(1/10\). Finally, if \(r\ge3\) and \(w<1/4\), then \(D_{a,1}^2>9/16\), while \(D_{k,1}^2\le1/4+\theta^2<.26\), so the squared ratio exceeds two. These also prove (11).

Now (9) summed is at most
\[
 (k/2)\sum_{j\ge1}(ne^{-n/(68k)})^j/j!\le1/k<1/3,
\]
because \(n\ge k^2\), \(ne^{-n/(68k)}\) decreases there, and \(k/68\ge4\log k\).

### 8. Conclusion and scope

In every region the corrections are strictly less than \(B_k M_k(u_l)^n/3\), whereas (8) is at least that quantity with desired sign. Thus \((-1)^lH(-u_l^k)>0\) for \(l=1,\ldots,d-1\). With \(H(0)=1\) and the positive leading coefficient of degree \(d\), the intermediate value theorem supplies one negative root in each of the \(d\) disjoint intervals between these samples, zero, and sufficiently negative arguments. This exhausts the degree. Reflection \(x_i\mapsto c_i-x_i\) gives the complementary assertion. QED.

The key change from fixed-rank absolute-error tails is (7)–(8): the large number of near-nearest angular modes need not be discarded. Their phases reinforce the nearest pair at its alternating phase samples, and the total correction is compared against their full angular mass. The coupled parameter \(z=nv\), rather than separately extremizing \(n\) and \(v\), controls corrections near the first and last sample.

Source target: Ferroni and McGinnis, *Lattice points in slices of prisms*, Conjecture 5.12 (real-rootedness component). This extends the repository's fixed-slice results in a different regime. A bounded source and literature search did not identify this joint heterogeneous quadratic threshold; no exhaustive novelty claim or full original-problem solution is made. The remaining regime includes growing \(k\) with \(n<65536k^2\), and finite/intermediate \(k\) outside the certified ranges. Independent proof review is needed.
