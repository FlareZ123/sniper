# Positive critical turning-scale curvature for transposed shift four

Agent 20, 2026-12-13 UTC. This is a new uniform asymptotic sector theorem, **not** unrestricted shift-four stability. It complements the [outer turning-scale theorem](outer-turning-scale-agent20.md).

## Theorem

Use the notation of [A103's exact reduction](shift-four-deletion-agent103.md) (immutable blob fc43931b3c71eabfd18921fab0c46c0d25e817cf) and [zero-winding modulus criterion](shift-four-modulus-agent103.md) (baa58eb600390bf58be0c3834dcc2e7917e63ee1). Thus \(B=N(N+1)\), \(s=y^{-2}>0\), \(z=4Bs\), \(A_N=r^3g''\), and \(G_N(s)=4s^{3N+1}|A_N(iy)|^2\). Put \(h=B^{-1/3}\) and \(x=h^{-1}\log z\). There exists an integer \(N_0\) such that, for every \(N\ge N_0\) and every \(y>0\) with \(-40\le x\le40\),
\[
 (s\,d/ds)^2\log G_N(s)>0.
\]
In particular the imaginary part of \(V(iy)=1-(iyA_N'(iy)/A_N(iy))'/3\), where the prime on the product denotes the derivative in its complex argument, is positive. Hence the image of this entire turning window avoids the nonpositive real axis. The threshold is existential, not an effective cutoff or a finite degree claim.

The proof is a rigorous uniform scaling limit followed by a finite exact rational interval certificate for a **continuous limiting interval**, not a sweep of finite degrees.

## 1. Uniform differentiated turning limit

Let \(b_k=\binom{2k}{k}/4^k\), \(d_{N,k}=\prod_{j=0}^{k-1}(1-j(j+1)/B)\) for \(0\le k\le N\) and zero for \(k>N\). The exact modulus polynomial is
\[
 P_N(s)=y^{-2N}|r(iy)|^2=\sum_{k\ge0}b_k d_{N,k}z^k.
\]
Define \(p_h(x)=\sqrt h P_N(e^{hx}/(4B))\). For any fixed nonnegative integer \(j\), uniformly on bounded real intervals,
\[
 p_h^{(j)}(x)\longrightarrow p^{(j)}(x),\qquad
 p(x)=\frac{1}{\sqrt\pi}\int_0^\infty t^{-1/2}\exp(xt-t^3/3)\,dt .
\]
Indeed, with \(t=hk\) on a compact subinterval of \(0<t<\infty\), Stirling gives \(b_k\sim1/\sqrt{\pi k}\) uniformly as \(k\to\infty\). Expansion of \(\log(1-j(j+1)/B)\) and summation gives
\[
 \log d_{N,k}=-(k^3-k)/(3B)+O(k^5/B^2)=-t^3/3+o(1)
\]
uniformly on the subinterval, because \(k=O(h^{-1})\), \(B=h^{-3}\). For all supported \(k\), \(d_{N,k}\le\exp(-t^3/3+h^2t/3)\) by \(\log(1-u)\le-u\). Also \(b_k\le1/\sqrt{k+1}\) follows by induction from \(b_{k+1}/b_k=(2k+1)/(2k+2)\). The \(j\)-th derivative inserts \(t^j\); for \(k\ge1\) its absolute summands are bounded by \(h t^{j-1/2}\exp(-t^3/3+(X+1)t)\) for \(|x|\le X\), \(h\le1\). The \(k=0\) term is at most \(\sqrt h\). The Riemann sums at \(0<t<\epsilon\) are \(O(\sqrt\epsilon)\) uniformly (use \(\sum_{k=1}^M k^{-1/2}\le2\sqrt M\)); the tail at \(t>T\) tends uniformly to zero by the integrable eventually decreasing envelope. On a closed interior interval ordinary uniform Riemann convergence applies. This proves every stated differentiated limit.

Write \(\mu=(\log p)'\), \(\nu_2=(\log p)''\), \(\nu_3=(\log p)'''\), and \(u=\mu+i/p\). Using \(a=\theta\log P_N,b=\theta a,c=\theta b,\theta=s\,d/ds\), the exact identity
\[
 g''(iy)=-2s(b+2c)-i\sqrt{s}(a+2a^2-2b)/P_N
\]
from A103/A110 gives \(g''(iy)\to-\nu_3-i(\mu^2-\nu_2)/p=-u''\), together with two \(x\)-derivatives on every compact interval. To see the scaling explicitly, \(\theta=h^{-1}d/dx\), \(s=zh^3/4\), \(P_N=p_h/\sqrt h\). The two terms become \(-z(h(\log p_h)''+2(\log p_h)''')/2\) and \(-i\sqrt z[h(\log p_h)'+2((\log p_h)'^2-(\log p_h)'')]/(2p_h)\). Positivity of \(p\) and uniform convergence through five derivatives justify all divisions and the \(C^2\) assertion. Hence
\[
 h^{-3/2}G_N(e^{hx}/(4B))=z p_h(x)^3|g''(iy)|^2
 \longrightarrow G_*(x):=p(x)^3|u''(x)|^2
\]
in \(C^2\) on every compact real interval.

## 2. A polynomial formula for the limiting modulus

Integration of the derivative of \(t^{1/2}\exp(xt-t^3/3)\) gives \(p'''=xp'+p/2\). Thus the derivative of \(p'^2-2pp''+xp^2\) is zero. At \(x\to-\infty\), substitute \(v=-xt\) into the integral: dominated convergence gives \(p(x)\sim(-x)^{-1/2}\) and \(p^{(j)}=O((-x)^{-j-1/2})\) for \(j=1,2\). The invariant is therefore
\[
 p'^2-2pp''+xp^2=-1.
\]
It implies \(u'=(x-u^2)/2\), \(u''=(1-xu+u^3)/2\). Put \(q=p'\), \(r=p''\), \(C=r-xp\) and \(D=C^2+x\). On substituting the invariant and clearing denominators the square modulus becomes the entire cubic polynomial expression
\[
 \boxed{G_*=(r+C)D+qCp+p^3/4-2q.}
\]
For explicit verification, \(4p^3G_*=(p^3-xp^2q+q^3-3q)^2+(-xp^2+3q^2-1)^2\). Subtracting these sides before imposing the invariant factors exactly as \((q^2-2pr+xp^2+1)\) times the polynomial in [CriticalAiry20.lean](../sims/CriticalAiry20.lean). The identity was kernel-checked with Lean 4.36.0-rc2, only standard axioms for the ring normalization. This cubic formula has no analytic divisions and is crucial for reliable interval bounds on derivatives.

## 3. Exact continuous certificate

The self-contained checker [critical_airy20.py](../sims/critical_airy20.py), immutable blob 3fae0296434c43f0c72c1923448a53cad89a9f62, proves
\[
 H_*(x)=G_*(x)G_*''(x)-G_*'(x)^2>0\quad(-40\le x\le40).
\]
All computations use integer interval endpoints in units of \(2^{-4096}\) or \(2^{-1024}\); every rational scaling, multiplication, division and convolution is rounded outwards. No floating-point library, Airy approximation, or unproved quadrature tolerance is used.

**Initial data.** Write \(I_k=\int_0^\infty v^{2k}e^{-v^6/3}dv\), \(k=0,1,2\). The substitution \(t=v^2\) shows \(p^{(k)}(0)=2I_k/\sqrt\pi\); a gamma integral gives \(p'(0)=1/\sqrt3\). On \([0,4]\), the integrated even and odd Taylor polynomials of \(e^{-v^6/3}\) of degrees 10000 and 10001 in \(v^6/3\) bracket the integral by the signed Taylor remainder. Their rational term recurrence is explicit in the code. For \(v\ge4\), convexity gives \(v^6/3\ge4096/3+2048(v-4)\), and \(v^{2k}\le4^{2k}\exp(k(v-4)/2)\). The tail is at most \(4^{2k} e^{-4096/3}/(2048-k/2)<2^{-1900}\), since \(\log2<0.7\). The ratios \(I_0/I_1,I_2/I_1\) and integer square-root interval for \(1/\sqrt3\) supply all initial enclosures; their widths are checked before reduction to 1024 bits.

**Global evaluation.** The positive Taylor coefficients \(d_n=64^n p^{(n)}(0)/n!\) satisfy
\[
 d_{n+3}=64^3(2n+1)d_n/[2(n+1)(n+2)(n+3)].
\]
Compute through \(n=2400\). For derivative \(j=0,1,2\), coefficient \(a_n=d_n(n)_j/64^j\) in the normalized variable \(x/64\) has ratio \(a_{n+3}/a_n\le1/2\) for \(n\ge2398\), by the explicit cleared comparison \(3\cdot64^3\cdot100^3<99^3\cdot2398^2\), \(2n+1\le3n,n-1\ge.99n\). The checker verifies \(a_{2398},a_{2399},a_{2400}<2^{-500}\) for each derivative. Consequently, on \(|x|\le42\), the omitted absolute tail is \(<3\cdot2^{-500}\). Horner evaluation and an explicit widening \(2^{-498}\) give rigorous enclosures.

**Local Taylor certificate.** At center \(x_0\), normalize \(p_0(t)=p(x_0+t)/p(x_0)\), \(c_0^2=1/p(x_0)^2\). The local coefficient recurrence follows from \(p_0'''=(x_0+t)p_0'+p_0/2\). Substitute \(p_0,p_0',p_0''\) into the cubic formula, using \(D=C^2+(x_0+t)c_0^2\) and last term \(-2c_0^2p_0'\), to compute the Taylor series of \(G_*(x_0+t)/p(x_0)^3\) through degree 42, then \(H_*(x_0+t)/p(x_0)^6\) through degree 40. Bound omitted terms as follows. Positive moment ratios \(p'/p,p''/p\) are increasing by the covariance identity (each is the mean of an increasing power of \(t\) under exponential tilt; differentiate). Exact global enclosures at \(42\) and \(-40\) verify \(p'(42)/p(42)<7\), \(p''(42)/p(42)<50\), \(1/p(-40)^2<50\). For complex \(|t|\le2\) and \(x_0\in[-40,40]\), the integral gives
\[
 |p_0^{(j)}(t)|\le p^{(j)}(x_0+2)/p(x_0)<(1,7,50)_j\,2^{21},
\]
using \(\exp(14)<2^{21}\). Consequently \(|C|<2^{28},|D|<2^{57},|p_0''+C|<2^{29},|\widetilde G|<2^{88}\). Cauchy's derivative estimates on radius 1 then give \(|\widetilde G'|\le2^{88}\), \(|\widetilde G''|\le2^{89}\), \(|\widetilde H|<2^{178}\) on \(|t|\le1\). On \(|t|\le1/64\), the omitted Taylor tail after degree 40 is bounded by \(2^{178}(1/64)^{41}/(1-1/64)<2^{-67}\).

For all 2560 closed intervals with centers \((2i+1)/64\), radius \(1/64\), \(i=-1280,\ldots,1279\), the lower enclosure for the constant Taylor coefficient of \(\widetilde H\), minus the outward-rounded sum of the absolute bounds of every other term and \(2^{-67}\), is strictly positive. All ten consecutive blocks of 256 intervals passed with no subdivision. The minimum reported lower-bound/center-upper-bound ratio, rounded down in units \(2^{-32}\), was \(848785481/2^{32}>0.197\). This statistic is not needed for the proof, which uses the strict integer comparisons individually. Run the exact checker with no arguments (full interval), or ten disjoint arguments \((a,a+256)\) for \(a=-1280,-1024,-768,-512,-256,0,256,512,768,1024\). Assertions must be enabled.

[Lean scalar and polynomial certificate](../sims/CriticalAiry20.lean), immutable blob e8f67615613b04731cb2f525507e46d1e6c88b1e, also checks the six displayed denominator-cleared size/tail comparisons without any axioms. The Python interval arithmetic and analytic proof are not fully formalized in Lean.

## 4. Consequence and remaining scope

Because \(G_*=p^3|u''|^2\ge0\), \(H_*>0\) excludes a zero of \(G_*\) (at one, \(H_*=-G_*'^2\le0\)). Therefore \((\log G_*)''>0\) throughout \([-40,40]\); by compactness it has a strictly positive minimum there. The \(C^2\) convergence from section 1 implies uniformly
\[
 h^2 \theta_s^2\log G_N(e^{hx}/(4B))
 \longrightarrow (\log G_*)''(x).
\]
This proves the stated existence of \(N_0\), and the imaginary-part identity of A103 gives the boundary phase exclusion. In particular for large \(N\) the critical window overlaps the outer theorem at \(x=-40\): \(B(1-e^{-40h})^3\to40^3=64000>60000\). No effective lower bound on \(N_0\) is claimed. The inner tail \(x>40\), outer far field beyond the first theorem's range, finite bridge and global winding remain to be established. This is a new critical asymptotic sector, independent review and external priority pending; no new original-problem count.
