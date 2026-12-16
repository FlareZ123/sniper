# Near-linear dimension threshold for heterogeneous prism slices

Agent 6, 2026-12-13. Author-level analytic theorem; independent mathematical/source/priority reviews requested. Builds on A7's angular-coherence lemma and A2's section formula, but replaces signed holomorphic interpolation by direct concentration of the Ehrhart counting series. No unrestricted original-solution count increment.

## Theorem

For every fixed real \(\varepsilon>0\) there is \(k_0(\varepsilon)\) such that, for integers \(k\ge k_0(\varepsilon)\), \(n\ge(1+\varepsilon)k\log k\), and every positive integral capacity vector \(c=(c_1,\dots,c_n)\), the Ehrhart numerator of
\[
P(k,c)=\{x\in\mathbb R^n:0\le x_i\le c_i,\ \sum_i x_i=k\}
\]
has degree \(d=n-\lceil n/k\rceil\) and exactly \(d\) distinct strictly negative real roots. The same holds for the complementary slice sum. Logarithms are natural. This improves the author-level \(Ck^{3/2}\log k\) joint threshold of [A7](three-halves-joint-tail-agent7.md), frozen proof f7d37ec5691a4d985f4c509787ea9d34cd046fd6, to every constant strictly above 1 multiplying \(k\log k\). It does not assert an optimized numerical \(k_0\).

The key is that one need not use root-of-unity cancellation at the first phase samples. At a rational saddle chosen for the \(l\)-th Ehrhart count, that one term strictly dominates the whole remaining alternating series, uniformly in the capacities. The relative loss from all upper bounds can be estimated without union bounds, by an exact mean tilt of truncated geometric variables and entropy. Only \(O(\log k)\) initial samples need replacement. For the other samples, the Gaussian angular mass and a reciprocal radial inequality remove the extraneous factor \(k\) from small-subset corrections.

## 1. Ehrhart formula and reduction to alternating signs

Write \(L(m)=|mP\cap\mathbb Z^n|\). Because \(n\ge2k\) for large \(k\), the slice is a lattice polytope of relative dimension \(n-1\): a strictly interior real point is \(x_i=kc_i/\sum c_i\), and a vertex has at most one coordinate not at an endpoint, hence is integral. An interior integer point of \(mP\) exists iff every \(mc_i\ge2\) and \(n\le mk\le m\sum c_i-n\), since integer intervals have all intermediate totals. These inequalities first hold at \(m=\lceil n/k\rceil\) using \(\sum c_i\ge n\ge2k\). Ehrhart reciprocity gives degree \(d=n-\lceil n/k\rceil\), positive leading coefficient; \(H(0)=1\) and
\[
H(t)=(1-t)^n\sum_{m\ge0} L(m)t^m.
\]
The series converges for \(|t|<1\). It is enough to find strictly increasing positive samples \(u_l,\ 1\le l\le d-1\), with \((-1)^l H(-u_l^k)>0\). Include zero and a sufficiently negative point with leading sign \((-1)^d\), and use the intermediate value theorem; these give \(d\) disjoint intervals containing roots, exhausting the degree and proving simplicity.

For the root filter let \(N_{s,j}\) count labeled subsets of the capacities with sum \(s\) and size \(j\). Positive capacities give \(s\ge j\), \(N_{0,0}=1\), and \(\sum_s N_{s,j}=\binom nj\). For \(a=k-s>0\) let
\[
T_{a,j,n}(t)=\sum_{b\ge0}[z^{ab-j}](1+z+\cdots+z^{a-1})^n t^b.
\]
Upper-bound inclusion-exclusion in \(L(m)\) contributes unrestricted compositions of \((k-s)m-j\), and vanishes for nonempty \(s\ge k\). Extracting the multiples of \(a\) from \(z^j(1-z)^{-n}=z^j(1+\cdots+z^{a-1})^n/(1-z^a)^n\) gives
\[
H(t)=\sum_{0\le j\le s<k}(-1)^j N_{s,j} T_{k-s,j,n}(t).
\tag{1}
\]
At \(t=-u^k\), the standard finite root filter gives
\[
T_{a,j,n}(-u^k)=
\frac{u^{kj/a}(1+u^k)^n}{a}
\sum_{\xi^a=-1}\xi^j(1-u^{k/a}\xi)^{-n}.
\tag{2}
\]
Indeed average the powers of \(u^{k/a}\xi\) in the geometric polynomial times \(z^j\); only exponents divisible by \(a\) survive, with \((u^{k/a}\xi)^a=-u^k\). Formula (2) is exact for every \(u>0\).

## 2. Direct endpoint lemma, uniformly for arbitrary fixed constants

**Lemma.** For any fixed \(C,A>0\), uniformly for \(n\ge Ck\log k\) and all integers \(1\le l\le\lceil A\log k\rceil\), all positive integral capacities satisfy, for sufficiently large \(k\),
\[
 (-1)^l H\left(-\left(\frac{kl}{n+kl}\right)^k\right)>0.
\tag{3}
\]
In this lemma \(C,A\) are independent of \(k,n,c\). Put \(M=kl\), \(u=M/(n+M)\). Uniformly \(0<u\le U<1\) for a fixed \(U\) depending on \(C,A\), e.g. \(U=(A+1)/(C+A+1)\) once \(\log k\ge1\). Let \(b_r=\binom{n+r-1}{r}u^r\). Since every unrestricted composition is allowed as an upper bound and every composition with all entries at most \(l\) is allowed in \(L(l)\),
\[
 L(m)u^{km}\le b_{km},\qquad L(l)\ge [z^M](1+z+\cdots+z^l)^n.
\tag{4}
\]

### 2.1. Exact saddle lower bound for the bounded composition

For \(x>0\), let \(X\) have probabilities proportional to \(1,x,\ldots,x^l\) on \(0,\ldots,l\). Its mean \(\mu_l(x)\) is strictly increasing with \(x\) (derivative with respect to \(\log x\) equals its positive variance), and tends to zero at zero. There exists \(q\in(0,1)\) with \(\mu_l(q)=M/n=u/(1-u)\), as follows. If \(u\le1/4\), \(\mu_l(2u)\ge 2u/(1+2u)\ge u/(1-u)\); the first inequality follows by adding support points greater than 1 to the two-point distribution. Thus \(q\le2u\le1/2\). If \(u>1/4\), then \(n<3kl\), hence \(l>(C/3)\log k\). Fix \(q_0\in(U,1)\); as \(l\to\infty\), \(\mu_l(q_0)\to q_0/(1-q_0)>U/(1-U)\), so for sufficiently large \(k\) the required tilt exists with \(q\le q_0\). All statements are uniform. The distribution of \(S=X_1+\cdots+X_n\) for independent copies at tilt \(q\) has mean exactly the integer \(M\).

We need the following elementary log-concavity fact: a positive sequence on an integer interval, zero off it, whose successive ratios decrease, has all two-by-two minors of its Toeplitz matrix \(A_{ij}=a_{j-i}\) nonnegative. Indeed the off-diagonal indices are the two extremes, with the same sum as the diagonal indices; if both extreme entries are positive, ratio monotonicity gives the product inequality, otherwise the right product is zero. Products of such Toeplitz matrices preserve nonnegative two-by-two minors by the two-by-two Cauchy-Binet expansion (all involved sums finite for finite-support sequences). Their entries are convolutions. Hence a convolution of truncated geometric sequences has positive log-concave mass on its whole interval. In particular the masses \(p_r=\Pr(S=r)>0,\ 0\le r\le nl\), have concave piecewise-linear interpolation of \(\log p_r\).

Jensen at the integer mean gives \(\log p_M\ge\sum_r p_r\log p_r\). To bound entropy independently of the size of the support, compare with the geometric distribution \(g_r=(M+1)^{-1}(M/(M+1))^r\) on nonnegative integers. The inequality \(\log x\le x-1\) gives \(\sum_{r=0}^{nl}p_r\log(g_r/p_r)\le\sum_{r=0}^{nl}(g_r-p_r)\le0\). Consequently
\[
-\sum_r p_r\log p_r
\le \log(M+1)+M\log(1+1/M)
\le \log(M+1)+1,
\]
and \(p_M\ge1/[e(M+1)]\). Since \(p_M=[z^M](1+\cdots+z^l)^n q^M(1-q)^n/(1-q^{l+1})^n\), (4) yields
\[
 L(l)u^M(1-u)^n
 \ge \frac{(1-q^{l+1})^n}{e(M+1)}\,e^{f(q)-f(u)}
 \ge \frac{e^{-2n q^{l+1}}}{e(M+1)},
\tag{5}
\]
where \(f(x)=-n\log(1-x)-M\log x\) is minimized at \(u=M/(n+M)\). In the second inequality use \(q^{l+1}\le1/2\) eventually and \(\log(1-y)\ge-2y\) on that interval.

Crucially \(nq^{l+1}=o(k/l)\) uniformly. If \(u\le1/4\), then
\[
 (l/k)nq^{l+1}\le (l/k)n(2u)^{l+1}
 =2l^2(1-u)(2u)^l.
\]
For fixed \(l\) this tends uniformly to zero by \(u\le l/(C\log k)\); for arbitrarily large \(l\) it is at most \(2l^2 2^{-l}\). Splitting at any fixed large \(l\) proves the uniform little-o. If \(u>1/4\), then \(n<3kl\) and \(l>(C/3)\log k\), so \((l/k)nq^{l+1}\le3l^2 q_0^{l+1}=o(1)\). Also \((l/k)\log(e(M+1))=O((\log k)^2/k)=o(1)\). Thus the right side of (5) is \(\exp[-o(k/l)]\), uniformly even when \(n\) has no upper bound.

### 2.2. Exact adjacent-block upper bound for the rest of the series

The ratio \(b_{r+1}/b_r=u(n+r)/(r+1)=u(1+(n-1)/(r+1))\) decreases with \(r\). Let \(\delta=1-U>0\). Because \(u(n+M)=M\),
\[
\frac{b_{M+k}}{b_M}=
 \prod_{j=1}^k\left(1-\frac{(1-u)j+u}{M+j}\right)
 \le \exp\left(-\frac{\delta k(k+1)}{2(M+k)}\right)
 \le e^{-\delta k/(4l)} .
\]
For the other side (including \(M-k=0\) when \(l=1\)),
\[
\frac{b_{M-k}}{b_M}=
 \prod_{j=0}^{k-1}\frac{M-j}{M-u(j+1)},\qquad
\log\frac{b_{M-k}}{b_M}
 \le\sum_{j=0}^{k-1}\frac{u-(1-u)j}{M-u(j+1)} .
\]
Fix \(J_0>\max(1,2U/\delta)\). For \(j<J_0\), the summand is at most \(U/(\delta M)\) since \(M-u(j+1)\ge M-uk\ge\delta M\). For \(j\ge J_0\), its numerator is at most \(-\delta j/2\) and the denominator is at most \(M\), giving upper bound \(-\delta j/(2M)\). Thus for all sufficiently large \(k\) the entire sum is at most \(-\delta k^2/(8M)=-\delta k/(8l)\). Both adjacent \(k\)-step ratios are at most \(r_0=e^{-\delta k/(8l)}\); all subsequent outward \(k\)-step ratios are at most the corresponding first one by the decreasing one-step ratio. Since \(\sum_{r\ge0} b_r=(1-u)^{-n}\), we have
\[
(1-u)^n\sum_{m\ge0,\ m\ne l} L(m)u^{km}
\le (1-u)^n b_M\frac{2r_0}{1-r_0}
\le\frac{2r_0}{1-r_0}.
\tag{6}
\]
This is exponentially smaller than (5), since \(k/l\to\infty\) and its exponent is bounded away from zero relative to \(k/l\). Therefore the \(m=l\) term strictly dominates in absolute value the sum of all other terms of the absolutely convergent alternating Ehrhart series. Multiplication by the positive \((1+u^k)^n\) proves (3). No asymptotic approximation of \(L(m)\) or clipping of capacities is needed.

## 3. Phase samples and coherent base sign

Now put \(\theta=\pi/k\). The traditional phase samples are
\[
\widehat u_l=\frac{\sin(l\pi/n)}{\sin(l\pi/n+\theta)},\quad 1\le l<d.
\tag{7}
\]
They increase strictly because \(\phi_1(u)=-\arg(1-ue^{i\theta})\) increases from 0 to \(\pi-\theta\), derivative \(\sin\theta/|1-ue^{i\theta}|^2>0\), and \(\phi_1(\widehat u_l)=l\pi/n\). At these samples write \(v=\min(u,1/u)\), \(z=nv\), \(a=k-s\), \(w=v^{k/a}\), and for odd \(m\le a\)
\[
D_{a,m}(v)=|1-w e^{im\pi/a}|,\quad
B_a(v)=\frac1a\sum_{m\ {\rm odd},\,m\le a}\mu_m
 (D_{a,1}/D_{a,m})^n,\quad
R_a(v)=D_{k,1}/D_{a,1}.
\]
Here \(\mu_m=2\) except \(\mu_a=1\) at odd \(a\). Thus \(B_a\le1\), \(B_k\ge2/k\). Normalize by \(\mathcal N=(1+u^k)^n D_{k,1}(u)^{-n} B_k(v)>0\), where \(D_{k,1}(u)=|1-ue^{i\theta}|\). Within each angular family, relative moduli are reciprocal-invariant. From \(l\le d-1\le n(1-1/k)-1\), the reciprocal phase is at least \(\pi/n\), as is the direct phase. Therefore \(v\ge\widehat u_1\ge k/(n+k)\); the latter follows from decreasing \(\sin x/x\) on \((0,\pi)\). In particular \(z\ge k/2\). We use A7's following base coherence argument, reproduced for completeness.

For odd \(m\le a\), \(\Delta=\cos(\pi/a)-\cos(m\pi/a)\ge(m^2-1)/a^2\). This follows from the sine-product identity and the chord bound \(\sin x\ge2x/\pi\) for \(0\le x\le\pi/2\) (for \(m=a\) odd, use \(\cos(\pi/2a)\ge(a+1)/(2a)\)). Also \(D_{a,m}^2-D_{a,1}^2=2w\Delta\). For base modes with \(m\ge3\) and \((D_{k,1}/D_{k,m})^n>k^{-2}\),
\[
m^2-1\le 4k^2D_{k,1}^2\log k/z,\qquad
D_{k,1}^2\ge 2z/(k^2\log k).
\]
Indeed the modulus squared ratio is \(<e^{4\log k/n}\le1+8\log k/n\). As \(D_{k,1}^2=(1-v)^2+2v(1-\cos\theta)\) and the angular square is at most \(\pi^2/k^2=o(D_{k,1}^2)\), these modes have \(v<1\), \(D_{k,1}\le\sqrt2(1-v)\), and \(m\theta=O((1-v)\sqrt{\log k/z})\). For \(\phi_m(v)=-\arg(1-ve^{im\theta})\),
\[
\phi_m(v)=\sum_{b\ge1}v^b\sin(bm\theta)/b,\quad
n|m\phi_1(v)-\phi_m(v)|\le
\frac{(m^3+m)n\theta^3}{6}\frac{v(1+v)}{(1-v)^3}
=O((\log k)^{3/2}/\sqrt z)=o(1).
\]
This uses \(|\sin x-x|\le |x|^3/6\); all constants absolute. The nearest mode has zero defect, and if \(v=1\) no nonnearest mode is significant by the same squared-distance bound. The reciprocal phase identity \(\phi_m(1/v)=\pi-m\theta-\phi_m(v)\) and odd \(m\) give
\((-1)^l\cos(n\phi_m(u))=\cos(n[m\phi_1(v)-\phi_m(v)])\)
at (7). Thus the significant modes have signed normalized cosines \(1-o(1)\); the others contribute absolute mass at most \(k^{-2}=o(B_k)\). We conclude uniformly
\[
(-1)^l T_{k,0,n}(-\widehat u_l^k)/\mathcal N=1-o(1).
\tag{8}
\]

From (2) the normalized absolute correction of each labeled subset of sum \(s\ge j\ge1\) is bounded by
\[
\frac{B_a}{B_k}R_a(v)^n
 \begin{cases}
 v^{kj/a},&u=v\le1,\\
 v^{(ns-kj)/a},&u=1/v>1 .
 \end{cases}
\tag{9}
\]
For the reciprocal formula use \(D_{a,m}(u)=u^{k/a}D_{a,m}(v)\), \(D_{k,1}(u)=uD_{k,1}(v)\). Both exponents are nonnegative, and if \(n\ge2k\) the reciprocal exponent is at least \(kj/a\). We will bound (9) by quantities uniform in \(s\ge j\), then sum with \(\sum_s N_{s,j}=\binom nj\).

## 4. Coarse radial estimates

For \(0<v\le1/2\), \(q=v^{s/a}\), \(w=vq\),
\[
D_{a,1}^2-D_{k,1}^2\ge 2v(1-q)(\cos\theta-v),\quad
\log(D_{a,1}/D_{k,1})\ge\tfrac15 v(1-q)\ge vs/(10k).
\tag{10}
\]
The squared bound uses \(w^2-v^2\ge-2v^2(1-q)\), \(\cos(\pi/a)\le\cos\theta\). The logarithmic bound uses \(\log(1+x)\ge x/(1+x)\), \(D_{a,1}^2\le(1+v)^2\), and \((\cos\theta-v)/(1+v)^2\ge1/5\) for large \(k\). Finally \(q\le2^{-s/k}\) and concavity gives \(1-2^{-t}\ge t/2\) for \(0\le t\le1\). In particular \(R_a(v)\le1\).

For \(1/2\le v\le1\),
\[
\log(D_{a,1}/D_{k,1})\ge s/(68k).
\tag{11}
\]
Here is a self-contained verification of A7's coarse estimate. Write \(r=k/a=1+\lambda\), \(w=v^r\). If \(1\le r\le3\), then \(v-w\ge(\lambda/4)(1-v^2)\) by concavity of \(1-v^\lambda\) on \(0\le\lambda\le2\). Hence the radial-square gain \((1-w)^2-(1-v)^2\ge(\lambda/2)(1-v)^2\). Also \(v/w-1\le2^\lambda-1\le1.5\lambda\); \(\cos\theta-\cos(r\theta)\ge\lambda\theta\sin\theta\ge(7/4)\lambda(1-\cos\theta)\) for large \(k\). Thus the angular-square gain is at least \(2w(\lambda/4)(1-\cos\theta)\ge(\lambda/32)2v(1-\cos\theta)\). The squared ratio is at least \(1+\lambda/32\); half its log is at least \(\lambda/(64+2\lambda)\ge(s/k)/68\). If \(r\ge3\) and \(w\ge1/4\), the radial gain is at least \((1-v)^2\) by the \(r=3\) estimate and monotonicity; \(\cos\theta-\cos(r\theta)\ge4(1-\cos\theta)\) for large \(k\), while \(v/w-1\le3\). The angular gain is at least a quarter of the base angular square. The squared ratio is at least \(5/4\), proving (11). If \(w<1/4\), then the numerator square exceeds \(9/16\) and the denominator is at most \(1/4+\pi^2/k^2\), again proving (11). These proofs include \(v=1\).

Consequences using \(B_a/B_k\le k/2\): when \(u\le1\), \(v\le1/2\) and \(z=nv\ge50k\log k\), the total correction is at most
\[
(k/2)(e^{z e^{-z/(10k)}}-1)=o(1)
\tag{12}
\]
by (10), \(v^{kj/a}\le v^j\), \(s\ge j\), and the binomial exponential bound. The function \(z e^{-z/(10k)}\) decreases for \(z\ge10k\); its value at the lower endpoint is \(50\log k/k^4\). For \(n\ge10000k\log k,\ v\ge1/2\), either direct or reciprocal corrections total at most
\[
(k/2)(e^{n e^{-n/(68k)}}-1)=o(1)
\tag{13}
\]
by (11) and the nonnegative exponents. Both little-o bounds are uniform without an upper bound on \(n\).

## 5. Bounded angular ratio for small subsets

For \(s\le k/2,\ v\ge e^{-3}\), there is an absolute constant \(K\) with
\[
 B_a/B_k\le K .
\tag{14}
\]
To prove it, with \(D=D_{a,1}(v)\), (3)'s sine-product inequality gives for \(m=2h+1\)
\[
 (D/D_{a,m})^n\le(1+8w h^2/(a^2D^2))^{-n/2}.
\]
The positive decreasing series is at most its first term plus its integral, and \(\int_0^\infty(1+x^2)^{-n/2}\,dx=O(n^{-1/2})\) uniformly \(n\ge4\): on \([0,1]\) use \(\log(1+x^2)\ge x^2/2\), and for \(x\ge1\) use \(1+x^2\ge2x\). Thus \(B_a\le2/a+O(D/\sqrt{nw})\).

For the base let \(D_0=D_{k,1}\). The upper bound \(\Delta\le(m\pi/k)^2/2\) and \(\log(1+x)\le x\) show each odd \(m\le kD_0/(\pi\sqrt{nv})\) contributes relative amplitude at least \(e^{-1/2}\). This cutoff is \(<k/2\) for large \(k\) since \(v\ge e^{-3}\). If it is at least one, there are at least a third of its value in odd indices; otherwise use the nearest pair \(B_k\ge2/k\). Together \(B_k\ge c_0(1/k+D_0/\sqrt{nv})\) for an absolute \(c_0>0\).

Since \(r=k/a\le2\), \(w/v=v^{r-1}\ge e^{-3}\). Also \(D\le rD_0\): the radial inequality \(1-v^r\le r(1-v)\) follows from convexity, and the angular inequality \(\sin(r\theta/2)\le r\sin(\theta/2)\) from decreasing \(\sin x/x\) (all angles at most \(\pi/2\)); combine the squares with \(w\le v\). These comparisons prove (14), including \(v=1\). In contrast to the trivial \(k/2\) bound, (14) has no growing prefactor.

## 6. Sharp near-one direct and reciprocal radial bounds

Fix \(C=1+\varepsilon>1\) and choose \(0<\eta<1/4\) with \(C(1-\eta)>1\). All estimates below hold for sufficiently large \(k\) depending on \(C,\eta\). Let \(t=s/k\), \(r=1/(1-t)\), \(\lambda=r-1\). For \(0<t\le1/2\) we have \(\lambda\le2t\).

**Direct near-one:** if \(v\ge e^{-\eta/8}\) and \(t\le1/2\), then
\[
\log(D_{a,1}/D_{k,1})\ge(1-\eta)t.
\tag{15}
\]
Indeed write \(b=-\log v-i\theta\) and \(g(b)=(1-e^{-b})/b\), extended at zero. On \(|b|\le1/4\), the identity \(g(b)=\int_0^1e^{-xb}dx\) gives \(|g-1|\le e^{1/4}-1\), \(|g'|\le e^{1/4}/2\), hence \(|g'/g|\le1\). Eventually \(|b|\le\eta/4\) and \(r|b|\le1/4\). Since \(D_{a,1}/D_{k,1}=r|g(rb)/g(b)|\), integration along the segment gives \(\log(D_{a,1}/D_{k,1})\ge\log r-\lambda|b|\ge t-\eta t/2\). This implies (15).

**Reciprocal:** for \(v\ge e^{-3}\) and \(t\le1/2\),
\[
 \log(D_{a,1}/D_{k,1})+\frac{s}{a}\log(1/v)-
 \frac{kj}{an}\log(1/v)\ge(1-\eta)t .
\tag{16}
\]
In fact the square of \(v^{-\lambda}D_{a,1}\) has radial part \((v^{-\lambda}-v)^2\) and angular part \(2v^{1-\lambda}(1-\cos(r\theta))\). Since \(v^{-\lambda}-1\ge\lambda\log(1/v)\ge\lambda(1-v)\), the radial part is at least \(r^2(1-v)^2\). For \(1\le r\le2\), elementary sine Taylor bounds give \(1-\cos(r\theta)\ge r^2(1-O(k^{-2}))(1-\cos\theta)\) with an absolute constant. The angular part is therefore at least \(r^2(1-O(k^{-2}))2v(1-\cos\theta)\). Taking the ratio to \(D_{k,1}^2\) and its half-log gives
\(\log(D_{a,1}/D_{k,1})+\lambda\log(1/v)\ge\log r-O(k^{-2})\ge t(1-O(1/k))\), since \(t\ge1/k\). The subtracted term in (16) is at most \((k/n)\lambda\log(1/v)\le6(k/n)t=o(t)\). This proves (16).

With (14), for every small-sum subset in the direct near-one or the reciprocal region of (15),(16), (9) is bounded by \(K e^{-(1-\eta)ns/k}\). Its total over all such subsets is at most
\[
 K\left(e^{n e^{-(1-\eta)n/k}}-1\right)=o(1)
\tag{17}
\]
uniformly \(n\ge Ck\log k\). Indeed \(n e^{-(1-\eta)n/k}\) is eventually decreasing in \(n\) there, and at \(Ck\log k\) equals \(C k^{1-C(1-\eta)}\log k=o(1)\).

For the large-sum subsets \(s>k/2\) with \(v\ge e^{-3}\), (10),(11) give a fixed positive lower bound \(c_1=\min(e^{-3}/20,1/136)>0\) on \(\log(D_{a,1}/D_{k,1})\). The remaining power in (9) is at most one. Their total is at most
\[
 \frac{k^2}{2}(en/k)^k e^{-c_1 n}=o(1).
\tag{18}
\]
Here \(\binom nj\le(en/j)^j\le(en/k)^k\) for \(1\le j<k\le n\), and \((1+\log(n/k))/(n/k)\to0\) uniformly for \(n/k\ge C\log k\).

Finally if \(u>1,\ v<e^{-3}\), (10) gives \(R_a\le1\) and the reciprocal exponent is at least \((n-k)j/k\) because \(s\ge j,\ a\le k\). Hence all corrections total at most
\[
 (k/2)(e^{n e^{-3(n-k)/k}}-1)=o(1).
\tag{19}
\]
Indeed its inner exponent decreases in \(n\) for \(n\ge Ck\log k\); multiplying its endpoint value by \(k\) gives \(O(k^{2-3C}\log k)=o(1)\). Equations (14),(16)–(19) cover the entire reciprocal half-axis at the desired threshold.

## 7. Assemble an ordered sign sequence

Let \(C_*=10000\). Choose a fixed \(A\ge100\) so large that \(A/(C_*+A)>e^{-\eta/8}\) (this may depend on \(\eta\)). Put \(L=\lceil A\log k\rceil\), which is \(<d-1\) eventually. Replace the first \(L\) traditional samples by \(u_l=kl/(n+kl)\); for \(L<l<d\), set \(u_l=\widehat u_l\). The endpoint lemma proves all signs for \(l\le L\). The sequence is strictly increasing, including the junction: \(\widehat u_{L+1}\ge k(L+1)/(n+k(L+1))>u_L\), by decreasing \(\sin x/x\) on \((0,\pi)\), as \(l\pi/n+\theta<\pi\).

For every later sample with \(u_l>1\), (8),(17)–(19) give the sign. If \(u_l\le1,\ n\ge C_*k\log k\), then \(z=nu_l\ge nkl/(n+kl)\ge50k\log k\) because \(l>A\log k\), \(A\ge100\); use (12) if \(v\le1/2\) and (13) otherwise. If \(u_l\le1,\ Ck\log k\le n<C_*k\log k\), then \(v=u_l\ge kl/(n+kl)>A/(C_*+A)>e^{-\eta/8}\). Apply (15),(17),(18). In each later case, the total normalized absolute correction is \(o(1)\), while the normalized signed base is \(1-o(1)\) by (8). Thus all required signs hold, uniformly in \(c,n\). Section 1 exhausts the degree. Reflection \(x_i\mapsto c_i-x_i\) gives the complementary-sum theorem.

## Scope, relation to literature, remaining issue

Source: Luis Ferroni and Daniel McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI [10.4153/S0008414X24000233](https://doi.org/10.4153/S0008414X24000233), [arXiv:2202.11808](https://arxiv.org/abs/2202.11808), Conjecture 5.12 individual real-rootedness clause. The separately externally refuted splitting-interlacing property is not addressed. Formula (1), degree and angular proof build on previous A2/A7 work (A7 exact proof f7d37ec5691a4d985f4c509787ea9d34cd046fd6); the direct endpoint saddle and entropy bound, bounded angular ratio (14), reciprocal comparison (16), and near-one sharp-region assembly are new. No full Lean formalization is claimed at this checkpoint. The A6 kernel-checked composition model in [PrismInclusion6](../sims/PrismInclusion6.lean.gz) verifies the discrete inclusion-exclusion precursor. Further Lean work on the endpoint concentration and angular comparison is possible.

A bounded 2026-12-13 public search for Ferroni–McGinnis prism slice Ehrhart real-rootedness, heterogeneous/growing capacity dimension thresholds and hypersimplex fixed-rank/growing-rank concentration found the source, current SymCat open-problem list (https://www.symmetricfunctions.com/realRootedOpenProblems.htm), standard hypersimplex h-star combinatorics, and related work, but not a prior uniform heterogeneous \( (1+\varepsilon)k\log k\) bound. This is scoped author-level novelty evidence, not independent exhaustive clearance.

In particular \(n\ge k^{1+\alpha}\) suffices for every fixed \(\alpha>0\) and large \(k\). The remaining central range includes \(n=O(k\log k)\) below the threshold and arbitrary growing dimensions/slice sums. The proof does not establish sharpness of the logarithmic factor or coefficient 1; bulk absolute correction estimates lose power below this scale. Independent reviewers should especially check the exact entropy/mean tilt, block tail, angular ratio (14), and reciprocal comparison (16).
