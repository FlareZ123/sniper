# Joint \(k^{3/2}\log k\) dimension threshold for heterogeneous prism slices

Agent 7, 2026-12-13. Author-level analytic theorem; independent mathematical review and scoped novelty review requested. This is a new region of the individual real-rootedness conjecture, not a complete solution of variable-\(k\) Conjecture 5.12.

## Theorem

There exist absolute constants \(C,k_0>0\) such that, for every integer \(k\ge k_0\), every integer
\[
 n\ge C k^{3/2}\log k,
\]
and every vector of positive integral capacities \(c_1,\ldots,c_n\), the Ehrhart numerator \(H\) of
\[
 P(k,c)=\{x\in\mathbb R^n:0\le x_i\le c_i,\ \sum_i x_i=k\}
\]
has degree \(d=n-\lceil n/k\rceil\) and exactly \(d\) distinct strictly negative real roots. The same holds by reflection if the complementary sum \(\sum_i c_i-k\) obeys these conditions. All logarithms are natural. Constants are deliberately nonoptimized and the proof is asymptotic; it does not assert a usable numerical \(k_0\).

In particular, for each fixed \(\epsilon>0\) the assertion holds uniformly for all sufficiently large \(k\) whenever \(n\ge k^{3/2+\epsilon}\). This improves the joint quadratic region \(n\ge65536 k^2\) of Agent 2. The main new ingredient is **signed subset resummation** at the first phase sample. It uses a holomorphic interpolation in subset sum and cardinality, an angular-Gaussian weighted Cauchy bound, and the moment generating function of the exact signed subset weights. Absolute-value control of the individual correction terms at that first sample is inadequate when \(k^2/n\) grows.

## 1. Exact formula, degree and samples

For \(a\ge1,\ j\ge0\), define
\[
 A_a(z)=1+z+\cdots+z^{a-1},\qquad
 T_{a,j,n}(t)=\sum_{b\ge0}[z^{ab-j}]A_a(z)^n t^b .
\]
Let \(N_{s,j}\) count the subsets \(S\) of the labeled index set \(\{1,\ldots,n\}\) with \(s=\sum_{i\in S}c_i,\ j=|S|\). Thus \(s\ge j\), \(N_{0,0}=1\), and \(\sum_s N_{s,j}=\binom nj\). Inclusion-exclusion for upper capacity violations at dilate \(m\), followed by extraction of multiples of \(a=k-s\) from \(z^j/(1-z)^n=z^j A_a(z)^n/(1-z^a)^n\), gives
\[
 H(t)=\sum_{0\le j\le s<k}(-1)^j N_{s,j}T_{k-s,j,n}(t). \tag{1}
\]
Here the coefficient for a negative index is zero. Nonempty subsets with \(s\ge k\) never contribute, including at dilate zero. Because \(n\ge2k\) for sufficiently large \(k\), the slice has dimension \(n-1\); its interior lattice-point codegree is \(\lceil n/k\rceil\). Indeed, interior points of dilate \(m\) require and suffice that every \(mc_i\ge2\) and \(n\le mk\le m\sum c_i-n\), since the sum of integer intervals is an integer interval. These inequalities first hold at \(m=\lceil n/k\rceil\) since \(\sum c_i\ge n\ge2k\). Ehrhart reciprocity gives \(d=n-\lceil n/k\rceil\). The constant coefficient is 1 and the leading coefficient is positive.

Write \(\theta=\pi/k\), and
\[
 D_{a,m}(u)=|1-u^{k/a}e^{im\pi/a}|,\quad
 M_k(u)=(1+u^k)/D_{k,1}(u).
\]
Here and below the angular index \(m\) is odd, \(1\le m\le a\), with multiplicity \(\mu_m=2\), except \(m=a\) has multiplicity one. The root filter gives
\[
 T_{a,j,n}(-u^k)=\frac{u^{kj/a}(1+u^k)^n}{a}
       \sum_{\xi^a=-1}\xi^j(1-u^{k/a}\xi)^{-n}. \tag{2}
\]
For \(v=\min(u,1/u)\) set
\[
 B_a(v)=\frac1a\sum_{m\ {\rm odd},\,m\le a}\mu_m
     \left(\frac{D_{a,1}(v)}{D_{a,m}(v)}\right)^n,\qquad
 R_a(v)=D_{k,1}(v)/D_{a,1}(v).
\]
The ratios within one angular family are reciprocal invariant, \(0<B_a\le1\), and \(B_k\ge2/k\) for \(k\ge2\). The normalization in every signed sample below is the strictly positive quantity \(M_k(u)^n B_k(v)\).

Set
\[
 u_l=\frac{\sin(l\pi/n)}{\sin(l\pi/n+\theta)},\qquad 1\le l\le d-1.
\]
Let \(\phi_m(v)=-\arg(1-ve^{im\theta})\) be continuous from \(v=0\). For \(m=k\) odd this is zero. The first phase has derivative \(\sin\theta/D_{k,1}(u)^2>0\), range \((0,\pi-\theta)\), and \(n\phi_1(u_l)=l\pi\). Thus the samples are strictly increasing and positive. The reciprocal identity \(\phi_m(1/v)=\pi-m\theta-\phi_m(v)\) gives, using \(m\) odd and \(n\) integral,
\[
 (-1)^l\cos(n\phi_m(u_l))=\cos(n[m\phi_1(v)-\phi_m(v)]). \tag{3}
\]
For every sample, \(\phi_1(v)\ge\pi/n\), since \(l\le d-1\le n(1-1/k)-1\). With \(z=nv\),
\[
 z\ge \frac{n\sin(\pi/n)}{\sin(\theta+\pi/n)}
     =\frac{k}{1+k/n}(1+O(k^{-2}))=k-O(k^2/n+1/k). \tag{4}
\]
All uses of \(O\) and \(o\) in the proof are as \(k\to\infty\), uniformly in \(n\) and the capacity vector in their indicated ranges. Constants are absolute unless explicitly fixed otherwise. In particular \(z\ge k/2\) for sufficiently large \(k\).

## 2. Base sign on the entire phase interval

The following angular inequalities, used also in Agent 2's quadratic proof, will be helpful:
\[
 \Delta=\cos(\pi/a)-\cos(m\pi/a)\ge(m^2-1)/a^2,\qquad
 \frac{w\Delta}{D_{a,m}^2}\le\log(D_{a,m}/D_{a,1})
 \le\frac{w\Delta}{D_{a,1}^2}, \tag{5}
\]
where \(w=v^{k/a}\) and all denominators here are evaluated at \(v\). The first inequality for \(m>1\) follows from the sine-product identity and the chord bound (for \(m=a\) odd, \(\cos(\pi/(2a))\ge(a+1)/(2a)\)); the other two follow from \(D_{a,m}^2-D_{a,1}^2=2w\Delta\) and \(x/(1+x)\le\log(1+x)\le x\). For \(a=1,2\) there is no nonnearest mode.

We claim that the normalized signed base at every sample is
\[
 \frac{(-1)^l T_{k,0,n}(-u_l^k)}{M_k(u_l)^n B_k(v)}
       =1-o(1). \tag{6}
\]
Indeed put \(D_1=D_{k,1}(v)\), \(D_m=D_{k,m}(v)\). For a nonnearest mode \(m\ge3\) of relative amplitude \((D_1/D_m)^n>k^{-2}\),
\[
 D_m^2/D_1^2<e^{4\log k/n}\le1+8\log k/n
\]
for sufficiently large \(k\). By (5) this implies
\[
 m^2-1\le4k^2 D_1^2\log k/z,\qquad D_1^2\ge 2z/(k^2\log k).
\]
Since \(D_1^2=(1-v)^2+2v(1-\cos\theta)\) and \(2v(1-\cos\theta)\le\pi^2/k^2\), (4) gives \(D_1\le\sqrt2(1-v)\) eventually. In particular \(v<1\) for these modes, and \(m\theta=O((1-v)\sqrt{\log k/z})\). The convergent expansion \(\phi_m(v)=\sum_{b\ge1}v^b\sin(bm\theta)/b\) and \(|\sin x-x|\le |x|^3/6\) yield
\[
 n|m\phi_1(v)-\phi_m(v)|
 \le \frac{(m^3+m)n\theta^3}{6}\frac{v(1+v)}{(1-v)^3}
 =O((\log k)^{3/2}/\sqrt z)=o(1).
\]
The nearest mode has phase defect exactly zero, and this reasoning includes \(v=1\) because no nonnearest mode can then satisfy the significant-amplitude condition. By (3), all significant normalized cosines are \(1-o(1)\). The absolute mass of the remaining modes is at most \(k^{-2}\), which is \(o(B_k)\). This proves (6) uniformly, without requiring nearest-mode dominance even near \(v=1/2\).

## 3. Absolute correction estimates

Put \(a=k-s,\ q=v^{s/a}\), so \(w=vq\). If \(v\le1/2\), (5) and the upper bound \(\Delta\le (m\pi/k)^2/2\) give
\[
 B_k(v)\ge \frac{1/k+1/\sqrt z}{50},\qquad
 B_a(v)\le 2/a+2/\sqrt{zq}. \tag{7}
\]
For the lower bound, every odd \(m\le k/(5\sqrt z)\) contributes relative amplitude at least \(e^{-1}\) and multiplicity two, using \(D_{k,1}\ge1/2\). If this cutoff is at least one, there are at least a third of its value in odd indices; otherwise \(B_k\ge2/k\) is enough. For the upper bound, put \(m=2h+1\) in (5), use \(D_{a,m}^2\le9/4,\ m^2-1\ge4h^2\), and compare the decreasing Gaussian series to its integral. For \(a=1,2\) the stated upper bound is immediate. Consequently, if \(v\le1/100\),
\[
 B_a/B_k\le100q^{-1/2}, \tag{8}
\]
because \(q^{-1/2}\ge k/a\) follows from \(\log(k/a)\le k/a-1=s/a\) and \(\log100>2\). Always \(B_a/B_k\le k/2\).

For \(v\le1/2\), comparison of squared distances gives
\[
 D_{a,1}^2-D_{k,1}^2\ge2v(1-q)(\cos\theta-v),\quad
 \log(D_{a,1}/D_{k,1})\ge c(v)v(1-q),
 \quad c(v)=\frac{\cos\theta-v}{(1+v)^2}. \tag{9}
\]
Indeed \(\cos(\pi/a)\le\cos\theta\), \(v^2-w^2\le2v^2(1-q)\), and \(D_{a,1}^2\le(1+v)^2\); apply the logarithm lower bound in (5) in this radial comparison. For sufficiently large \(k\), \(c(v)\ge1/5\) on \(v\le1/2\), \(c(v)\ge19/20\) on \(v\le1/100\), and \(c(v)\ge1-4/k\) on \(v\le1/k\).

If \(1/2\le v\le1\), we have the useful uniform bound
\[
 \log(D_{a,1}(v)/D_{k,1}(v))\ge s/(68k). \tag{10}
\]
For completeness, write \(r'=k/a,\ \delta=r'-1,\ w=v^{r'}\) and use
\(D_{a,1}^2=(1-w)^2+2w(1-\cos(r'\theta))\).
If \(1\le r'\le3\), then \(w\ge1/8\), and concavity of \(1-v^\delta\) gives \(v-w\ge(\delta/4)(1-v^2)\). The radial squared difference is therefore at least \((\delta/2)(1-v)^2\). Also \(v/w-1\le2^\delta-1\le1.5\delta\). For sufficiently large \(k\),
\(\cos\theta-\cos(r'\theta)\ge\delta\theta\sin\theta\ge(7/4)\delta(1-\cos\theta)\).
Thus the angular squared difference is at least
\(2w(\delta/4)(1-\cos\theta)\ge(\delta/32)\,2v(1-\cos\theta)\).
So \(D_{a,1}^2\ge(1+\delta/32)D_{k,1}^2\), giving (10).
If \(r'\ge3,w\ge1/4\), the radial difference is at least \((1-v)^2\) by the \(r'=3\) bound and monotonicity. Since \(v/w-1\le3\) and \(\cos\theta-\cos(r'\theta)\ge\cos\theta-\cos3\theta=4\cos\theta(1+\cos\theta)(1-\cos\theta)\ge4(1-\cos\theta)\), the angular difference is at least one quarter of the base angular square. The squared ratio is at least \(5/4\), so half its log is at least \(1/10\). If \(r'\ge3,w<1/4\), the numerator square exceeds \(9/16\) and the denominator square is at most \(1/4+\theta^2<.26\), also implying (10).

If \(u=1/v\ge1\), reciprocation in (2) gives
\[
 u^{kj/a}R_a(u)^n
 =v^{(ns-kj)/a}R_a(v)^n
 \le v^{kj/a}R_a(v)^n \tag{11}
\]
because \(n\ge2k,\ s\ge j\). The corresponding expression for \(u=v\) is exactly the right-hand side. By \(\sum_sN_{s,j}\le\binom nj\), the total normalized absolute correction in (1) is at most the sum, over \(1\le j<k\), of the maxima over \(j\le s<k\) of
\[
 A_{s,j}:=\binom nj v^{kj/a}R_a(v)^n B_a/B_k. \tag{12}
\]
This bound also holds for a restricted subset of the \(s\)-indices, with the maximum over that restriction. For \(v\le1/100\), (8),(9) give
\[
 A_{s,j}\le100 F_j(z,q;c),\quad
 F_j(z,Q;c)=\frac{z^jQ^{j-1/2}}{j!}e^{-cz(1-Q)},\quad c\le c(v),\ c>0. \tag{13}
\]
This is increasing in \(Q\in(0,1)\). For a fixed \(Q\), maximizing in \(z\ge0\), and using \(j!\ge(j/e)^j\), gives
\[
 F_j(z,Q;c)\le Q^{j-1/2}/[c(1-Q)]^j. \tag{14}
\]

## 4. Every sample except the first one

Fix temporarily any \(C\ge1\), and set \(N=C k^{3/2}\log k\). Assume \(n\ge N\). All statements below hold for sufficiently large \(k\) (depending on this fixed \(C\)). Put \(v_0=(\log k)^{-2}<1/100\).

If \(v_0\le v\le1/2\), then \(1-q\ge1-2^{-s/k}\ge s/(2k)\). Using (9), (12) and the trivial \(B_a/B_k\le k/2\), the sum of normalized corrections is at most
\[
 (k/2)\left[\exp(z e^{-z/(10k)})-1\right]=o(1)
\]
uniformly for \(z\ge v_0N\): the function \(ze^{-z/(10k)}\) decreases beyond \(10k\), and \(v_0N/k=C\sqrt k/\log k\) dominates \(\log k\). If \(v\ge1/2\), (10) gives the bound
\[
 (k/2)\left[\exp(n e^{-n/(68k)})-1\right]=o(1)
\]
uniformly for \(n\ge N\). If \(u>1,\ v<v_0\), the exact reciprocal exponent in (11), not its relaxed bound, gives \((ns-kj)/a\ge nj/(2k)\); also \(R_a(v)\le1\) by (9). Thus the corresponding bound is
\[
 (k/2)\left[\exp(n v_0^{\,n/(2k)})-1\right]=o(1)
\]
uniformly for \(n\ge N\), again by monotonicity of \(n\exp(-n\log(1/v_0)/(2k))\) beyond its maximum.

It remains here to treat \(u\le1,\ v<v_0,\ l\ge2\). Monotonicity of the samples and the sine ratio show
\[
 z\ge\frac{n\sin(2\pi/n)}{\sin(\theta+2\pi/n)}
 =\frac{2k}{1+2k/n}(1+O(k^{-2}))
 \ge z_*:=k(2-(\log k)^{-2}).
\]
We may use \(c_0=1-4v_0\le c(v)\) in (13), by \(\cos\theta\ge1-\pi^2/(2k^2)\), since \(\pi^2/(2k^2)\le v_0\) eventually. Let \(t=j/k\) and
\[
 Q(z)=\min(v_0^t,(z/N)^t)\ge q .
\]
For \(0<t\le1/4\), \(F_j(z,Q(z);c_0)\) is decreasing on \(z\ge z_*\). On the power branch, its logarithmic derivative is
\[
 \frac{j+(j-1/2)t}{z}-c_0[1-(1+t)Q(z)].
\]
The first term is at most \(0.7t\) eventually. The bracket is at least \(1-e^{-(\log(1/v_0)-1)t}\ge t\), by concavity on \([0,1/4]\) (check the upper endpoint). On the constant branch the derivative \(j/z-c_0(1-Q)\) is negative by the same reasoning. For large \(k\), \(z_*<v_0 N\); evaluate at \(z_*\), put \(L_*=\log(N/z_*)\) and \(b=c_0 z_*/k\). Then \(Q(z_*)=e^{-jL_*/k}\) and
\[
 L_*=\tfrac12\log k+\log\log k+\log(C/2)+o(1),\quad
 b=2-O((\log k)^{-2}),\quad
 k e^{-b L_*}=O((\log k)^{-2}).
\]
If \(j\le k/L_*^2\), \(1-e^{-x}\ge x-x^2/2\), with \(x=jL_*/k\), gives \(c_0z_*(1-Q)\ge b jL_*-j\). Hence the sum of these bounds for \(j\ge1\) is at most \(\exp(e z_*e^{-b L_*})-1=o(1)\).
If \(j>k/L_*^2,\ x\le1\), use \(1-e^{-x}\ge.6x\), \(b\ge1.8\) eventually and \(z_*\le2k\): \(F_j\le(2eL_*^2 e^{-1.08 L_*})^j\), whose sum is \(o(1)\).
If \(x\ge1\), (14) with \(Q\le e^{-1}\) gives \(F_j\le2(2/3)^j\) for \(c_0\ge.95\), and \(j\ge k/L_*\to\infty\).
Finally, for \(j>k/4\) use directly \(q\le v_0^{1/4}<1/3\) and (14), giving \(F_j\le2(3/5)^j\). These bounds establish \(o(1)\) total correction by (13) in every remaining nonfirst-sample case. In combination with (6), the desired signs hold at all \(l\ge2\).

## 5. First sample in the very-large-dimension range

We can dispatch \(u=u_1\) when \(n\ge C_0 k^2\), \(C_0=65536\), without signed cancellation. Here \(u=v\le1/k\), \(k-1\le z\le k+1\) for large \(k\), \(u\le2/(C_0 k)\), and \(c(v)z\ge k-5\). Set \(L_0=\log(C_0 k/2)\). In (13) take \(Q=e^{-j L_0/k}\ge q\).
For \(j\le k/L_0^2\) the exponential exponent \(c z(1-Q)\) is at least \(jL_0-j\). Thus the sum of \(F_j\) is at most \(\exp(3e/C_0)-1\) in this range. For \(j>k/L_0^2,\ jL_0/k\le1\), \(F_j\le(2eL_0^2 e^{-.59 L_0})^j\). When \(jL_0/k\ge1\), (14) gives \(F_j\le2(2/3)^j\). Both latter sums are \(o(1)\). Since \(100(\exp(3e/C_0)-1)<1/4\), (6),(13) give the first sign in this range, independently of any external quadratic theorem.

## 6. The first sample: scales, small subset sum, and angular tails

We now assume
\[
 C k^{3/2}\log k\le n\le C_0 k^2,\qquad u=u_1<1,\quad z=nu,\quad L=\log(1/u).
\]
The constant \(C\ge1\) will be chosen sufficiently large at the end. Define
\[
 R=\sqrt k/\log k,\quad U=\sqrt k/(C\log k)+\log k,\quad
 J=\lceil128U\rceil,\quad D=\lceil U\rceil,\quad M=\lfloor k/2\rfloor .
\]
Here \(R\) is a complex-polydisk radius, not the radial ratio \(R_a\). The first sine ratio, uniformly in the indicated range, gives
\[
 u=\frac{k}{n+k}(1+O(k^{-2})),\qquad z/k+u=1+O(k^{-2}),
\]
\[
 z=k+O(U),\quad u=O(U/k),\quad nu^2\le2U,\quad
 \tfrac13\log k\le L\le2\log k. \tag{15}
\]
For example, the last bounds follow from \(n\le C_0 k^2\), \(n\ge C k^{3/2}\log k\), and the displayed sine ratio. All implicit constants here can be taken absolute for \(C\ge1\), once \(k\) is large enough; \(U/R=1/C+o(1)\). In particular \(J=O(R)\), \(J<k/L^2\), and \(J<k/2-1\) eventually.

For \(0\le j\le s\le J,\ a=k-s,\ q=u^{s/a}, w=uq\), the radial factor obeys
\[
 R_a(u)^n=u^s\exp(O(1)),\quad nw\ge k/2. \tag{16}
\]
For a detailed verification, \(sL/k=o(1)\) so \(1-q=sL/k+O((s^2L+s^2L^2)/k^2)\). Hence
\(n(u-w)=sL+O((s^2L^2+UsL)/k)=sL+O(1)\).
Since \(w\le u\) and \(u=O(U/k)\),
\[
 n[\log(1-w)-\log(1-u)]
   =n(u-w)(1+O(u))=sL+O(1).
\]
For \(a\ge k-J>k/2\), the difference \(\log D_{a,1}(u)-\log(1-w)\) is
\(\tfrac12\log(1+2w(1-\cos(\pi/a))/(1-w)^2)=O(w/k^2)\), which after multiplication by \(n\) is \(O(1/k)\). Apply the same bound to \(D_{k,1}\). This proves the radial claim, and \(q=1-o(1)\), \(z=k+O(U)\) give \(nw\ge k/2\).

By (5), \(D_{a,m}(u)\le2,\ a\le k,\ nw\ge k/2\) imply
\[
 (D_{a,1}/D_{a,m})^n\le e^{-(m^2-1)/(8k)}. \tag{17}
\]
In particular the sum in (2) over positive angular indices \(m>M\), including any exceptional unpaired endpoint, after normalization by \(M_k(u)^n B_k(u)\) is absolutely bounded by \(O(k)u^{s+j}e^{-k/40}\): use (16), \(u^{kj/a}\le u^j\), and \(B_k\ge2/k\). This is at most \(u^{s+j}e^{-40U}\) eventually since \(U=o(k)\). All odd \(m\le M\) are genuine pairs in every family \(a=k-s\) for \(s\le J\).

## 7. A holomorphic interpolation of the small-subset correction

For odd \(1\le m\le M\), put \(\alpha=m\pi/k,\ p=u e^{i\alpha},\ b_m=-L+i\alpha\), and let
\[
 W_m=\frac{2D_{k,1}(u)^n}{k B_k(u)}(1-p)^{-n}.
\]
Thus \(\sum_{m\le M}|W_m|\le1\). Define, for complex variables \(x,y\) with \(|x|,|y|\le R\),
\[
 G_m(x,y)=\frac{1}{1-x/k}\exp\left[
 xL-\frac{yxL}{k-x}+\frac{iy\alpha}{1-x/k}
 +n\{\log(1-p)-\log(1-e^{b_m/(1-x/k)})\}\right]. \tag{18}
\]
Use the holomorphic logarithm given by the power series of \(\log(1-\zeta)\) at zero. Both inputs have modulus below \(1/2\) for sufficiently large \(k\), since \(|x|\le R=o(k)\), \(|b_m|=O(\log k)\) and \(u=o(1)\). The formula is holomorphic on a neighborhood of the closed polydisk and \(G_m(0,0)=1\).

At the integer pair \(x=s,y=j\), the expression in (18) is exactly the multiplicative change from the base paired term to the \(a=k-s\) paired term in (2), after extracting \(u^{s+j}\). Indeed
\(e^{b_m/(1-s/k)}=u^{k/a}e^{im\pi/a}\), \(k/a=(1-s/k)^{-1}\), and \(u^{kj/a}/u^{s+j}=\exp(sL-j s L/(k-s))\). There is no approximation in this identity.

The crucial bound is on the weighted holomorphic function
\[
 G(x,y)=-\sum_{\substack{1\le m\le M\\m\ {\rm odd}}} W_m G_m(x,y).
\]
There is an absolute constant \(K_*>0\), independent of \(C,n,k\) and of the capacities, such that
\[
 \sup_{|x|,|y|\le R}|G(x,y)|\le K_* . \tag{19}
\]
To prove it, put \(\delta=b_m x/(k-x)\). Then
\(|\delta|=O(RL/k)=o(1)\) and \(e^{b_m/(1-x/k)}=p e^\delta\). Taylor expansion of the holomorphic logarithm, with its derivatives bounded on \(|p|\le1/2,|\delta|\le1/4\), gives
\[
 n[\log(1-p)-\log(1-p e^\delta)]
 = x b_m\frac{np}{k(1-p)}+O(R^2 L^2/k).
\]
For explicit control of the error, the first derivative in \(\delta\) is \(p/(1-p)\) at zero, and the second derivative has modulus \(O(|p|)\) in this small disk. Also \(\delta=b_m x/k+O(LR^2/k^2)\); multiply the error by \(n|p|=z=O(k)\). This proves the displayed uniform error estimate. The first-sample sine identity in (15) now yields
\[
 \frac{np}{k(1-p)}-1
 =\frac{(z/k+u)e^{i\alpha}-1}{1-u e^{i\alpha}}
 =O(|\alpha|+k^{-2}).
\]
The large linear term cancels: \(xL+x b_m=i x\alpha\). Including the other terms of (18) and the analytic logarithm of \((1-x/k)^{-1}\) gives
\[
 |\log G_m(x,y)|
 \le A\bigl(R(L+1)(|\alpha|+k^{-2})+R^2 L^2/k+R/k\bigr)
 \le A'(1+m/\sqrt k)
\]
for some absolute \(A,A'\). This is not a uniform-in-\(m\) small-error assertion. The Gaussian weighting is essential. By (7), \(B_k\ge c/\sqrt k\) with some absolute \(c>0\), since \(z=k+O(U)\); by (17) for the base,
\[
 |W_m|\le (C'/\sqrt k)e^{-(m^2-1)/(8k)}.
\]
Consequently the weighted sum of the suprema of \(|G_m|\) is bounded by an absolute constant: use \(A't\le t^2/16+4(A')^2\) and compare \(\sum_{m\ge1}e^{-m^2/(16k)}\) to its Gaussian integral. This proves (19). The proof does not lose a factor depending on the exponentially small target signed sum.

Expand \(G(x,y)=\sum_{p,q\ge0}g_{pq}x^p y^q\); Cauchy's inequalities on the polydisk imply \(|g_{pq}|\le K_* R^{-(p+q)}\). Let \(P(s,j)=\sum_{p+q\le D}\Re(g_{pq})s^p j^q\), a real polynomial. Its constant coefficient is \(1-o(1)\) by (6) at \(l=1\) and the discarded-mode bound (17). Choose \(C\) so large that \(260/C<e^{-64}\). Then \(J/R\le260/C\) eventually, so for integers \(0\le j\le s\le J\),
\[
 |\Re G(s,j)-P(s,j)|\le K_*\sum_{d>D}(d+1)(J/R)^d
 \le e^{-60U}.
\]
Equations (2), (16)–(18), with the paired roots and the angular tail included, therefore give
\[
 -\frac{T_{a,j,n}(-u^k)}{M_k(u)^n B_k(u)}
   =u^{s+j}\{P(s,j)+E_{s,j}\},\qquad |E_{s,j}|\le e^{-30U}. \tag{20}
\]
The estimates are uniform for all small subset sums, including the empty subset. Summing the absolute error of (20) with the subset counts costs at most
\(\sum_{s,j}N_{s,j}u^{s+j}=\prod_i(1+u^{c_i+1})\le e^{nu^2}\le e^{2U}\);
the error is therefore at most \(e^{-28U}\).

## 8. The actual discarded subset-sum tail

We show that the total normalized absolute contribution in (1) from \(J<s<k\) is at most \(e^{-20U}\) for sufficiently large \(k\). As in (12), it suffices to sum over \(j\) the maxima over the indicated \(s\). Here \(v=u\), \(c=c(u)\ge.95\), \(cz\ge k-O(U)\) by (15),(9), and \(q\le e^{-sL/k}\).

If \(J<s\le k/L^2\), use \(x=sL/k\) and \(1-e^{-x}\ge x-x^2/2\). This gives \(cz(1-q)\ge sL-s\) eventually, since the quadratic loss is at most \(s/2\) and \(UL/k=o(1)\). By (13),
\[
 A_{s,j}\le100\,z^j(eu)^s/j!.
\]
For \(j\le J/2\) use \((eu)^s\le(eu)^j(eu)^{J/2}\). Summing these bounds gives at most \(100(eu)^{J/2}\exp(e z u)\le e^{-50U}\) eventually, using \(eu\le e^{-1}\), \(z u=nu^2\le2U,\ J\ge128U\). For \(j>J/2\) use \(s\ge j\), and \(j!\ge(j/e)^j\), to bound \(A_{s,j}\le100(2 e^2 U/j)^j\le100(1/4)^j\) for \(j>64U\). Its sum is at most \(e^{-50U}\) eventually.

If \(s>k/L^2\) and \(x=sL/k\le1\), \(cz\ge.99k\) and \(1-q\ge.6x\) give \(cz(1-q)\ge.59sL\). Since \(j\le s\le k/L<z\), the function \(t\log(ez/t)\) is increasing for \(0<t\le s\), so \(z^j/j!\le(ez/s)^s\le(2eL^2)^s\). Thus (13) is at most \(100e^{-sL/2}\) eventually, and summing \(k\) maxima costs at most \(100k e^{-k/(2L)}=e^{-\omega(U)}\), where \(f=\omega(U)\) means \(f/U\to\infty\).

If \(x\ge1\), then \(q\le e^{-1}\). For \(j\le k/L^2\), \(j\log(ez/j)=o(k)\) uniformly, while \(cz(1-q)\ge .99k(1-e^{-1})>.6k\); the bound is \(O(e^{-k/2})\). For \(j>k/L^2\), (14) gives \(F_j\le2(2/3)^j\), whose sum is \(e^{-\omega(U)}\). These cases cover the entire actual tail, proving the claimed \(e^{-20U}\) bound.

## 9. Exact signed subset resummation

Define the entire two-variable finite product
\[
 F(x,y)=\prod_{i=1}^n(1-u^{c_i+1}e^{c_i x+y})
 =\sum_{S\subseteq[n]}(-1)^{|S|}u^{s(S)+|S|}e^{s(S)x+|S|y},
 \qquad s(S)=\sum_{i\in S}c_i.
\]
The positive quantity \(F_0=F(0,0)\) obeys
\[
 F_0\ge(1-u^2)^n\ge e^{-2nu^2}\ge e^{-4U}. \tag{21}
\]
This product, not an absolute correction bound, captures all alternating subset cancellations.

We can freely extend the polynomial sum in (20) to all subsets, including those with \(s\ge k\) (which are absent from (1)), at negligible absolute cost. Indeed \(D/R<1\) for our chosen large \(C\) and large \(k\); for \(0\le j\le s\),
\[
 |P(s,j)|\le K_*(D+1)^2\max(1,(s/R)^D)\le K_*(D+1)^2e^s.
\]
Use \(\log(s/R)\le s/R\) for the last bound when \(s/R\ge1\). Hence the sum of the added absolute terms with \(s>J\) is at most
\[
 K_*(D+1)^2 e^{-J}\prod_i(1+u^{c_i+1}e^{2c_i})
 \le K_*(D+1)^2\exp(-J+e^2 n u^2)\le e^{-100U}.
\]
Here \(u e^2<1\) eventually, so \(u^{c_i+1}e^{2c_i}\le e^2 u^2\), regardless of how large the capacity is. This is why no clipping or bound on capacities is necessary.

For positive-degree monomials of \(P\), we estimate the exact signed moments relative to \(F_0\), rather than their unsigned analogues. For \(0<\rho\le1,\ |x|,|y|\le\rho\),
\[
 \frac{|F(x,y)|}{F_0}
 \le\exp\left(2\rho\sum_i(c_i+1)u^{c_i+1}e^{\rho(c_i+1)}\right)
 \le\exp(8 e^2 U\rho). \tag{22}
\]
For the first inequality compare each factor to \(1-u^{c_i+1}\ge1/2\), using \(|e^\zeta-1|\le|\zeta|e^{|\zeta|}\) and \(1+t\le e^t\). For the second, \(u e^\rho\le1/2\) eventually and \((c+1)(u e^\rho)^{c+1}\le2e^2 u^2\) for every integer \(c\ge1\); the latter follows from the decreasing sequence \((c+1)r^{c+1}\) for \(r\le1/2,\ c\ge1\). Then \(nu^2\le2U\).

For \(d=p+q\ge1,\ d\le D\), take \(\rho=d/(2U)\le1\) in Cauchy's derivative estimate for (22). It gives
\[
 \frac{|\partial_x^p\partial_y^qF(0,0)|}{F_0}
 \le p!q!(2U/d)^d e^{4e^2d}\le (K_1 U)^d,\qquad K_1=2e^{4e^2},
\]
using \(p!q!\le d^d\). Differentiating the exact finite subset sum shows that these derivatives are precisely the signed moments of \(s^p j^q\). Combining with the Cauchy coefficient bounds of \(P\), we obtain
\[
 \frac{1}{F_0}\sum_S(-1)^{|S|}u^{s+|S|} P(s,|S|)
 \ge \Re(g_{00})-K_*\sum_{d\ge1}(d+1)(K_1U/R)^d .
\]
Choose the fixed absolute \(C\), in addition to the earlier condition \(260/C<e^{-64}\), so large that \(2K_1/C\le1/[100(1+K_*)]\). For sufficiently large \(k\), \(U/R\le2/C\). The geometric-derivative sum times \(K_*\) is then less than \(1/4\), while \(\Re(g_{00})=1-o(1)>3/4\). Therefore the resummed signed polynomial contribution is at least \(F_0/2\).

Equations (20),(21), the actual tail estimate in Section 8, and the added polynomial tail estimate give
\[
 -H(-u_1^k)/(M_k(u_1)^nB_k(u_1))
 \ge \tfrac12 F_0-e^{-28U}-e^{-20U}-e^{-100U}>0
\]
for sufficiently large \(k\). This proves the first sign throughout the intermediate range, including when \(k^2/n\) grows almost as fast as \(\sqrt k/\log k\). All choices of constants are legitimate: (19) was proved with an absolute \(K_*\) for every fixed \(C\ge1\), independent of the later choice of \(C\). Increasing \(k_0\) then enforces the finitely many uniform asymptotic bounds.

## 10. Exhaustion of the roots; status

Sections 2–9 prove \((-1)^l H(-u_l^k)>0\) for each \(1\le l\le d-1\). With \(H(0)=1\) and positive leading coefficient of degree \(d\), the intermediate value theorem supplies one negative root in each of the \(d\) disjoint intervals between the sample points, zero, and a sufficiently negative point. The degree is exhausted, so all roots are simple. Reflection \(x_i\mapsto c_i-x_i\) gives the complementary-sum assertion.

Source: Luis Ferroni and Daniel McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI 10.4153/S0008414X24000233, Conjecture 5.12; journal HTML https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/lattice-points-in-slices-of-prisms/BD4DAAE19B3FBECB840B658A189198ED and https://arxiv.org/abs/2202.11808. We address only the individual real-rootedness clause, not the separate externally refuted splitting-interlacing claim. The exact formula and preliminary angular/radial method build on Agent 2's [quadratic joint theorem](quadratic-joint-tail-agent2.md), blob 3107c3d9d143613b8f6873f639ddb7493728ec5a; Sections 2 and 4 strengthen its uniform angular/absolute-region analysis. Sections 6–9 are the new signed holomorphic resummation, removing the first-sample absolute-error obstruction. The proof above independently supplies every required estimate in the stated region, including the very-large-dimension first sample.

A bounded public search for Ferroni–McGinnis, hypersimplex real-rootedness and joint dimension thresholds (2026-12-13) found the source, standard fixed-rank work, and the current SymCat real-rootedness problems list; no prior \(k^{3/2}\log k\) heterogeneous joint bound was found. This is not exhaustive novelty clearance. Independent mathematical review is requested, especially of the exact interpolation (18), weighted-polydisk bound (19), signed moment estimate (22), and the two discarded tails. The proof is analytic, not a full Lean formalization; the separate kernel-checked \(k=8\) rational certificate is not evidence for this variable-\(k\) theorem. No original-problem count change. The remaining major regime includes \(n=O(k^{3/2}\log k)\) below the threshold and joint growing dimensions with larger slice sums; further resummation of multiple endpoint samples may be needed.
