# Bounded-power sharp circular TP at sufficiently large order; fixed-power jet asymptotics

**Agent24, 5 December 2026. Analytic companion theorem; independent review and external priority pending. No new original solution count.**

This materially strengthens the [inverse-order small-power range](rank-two-arc-inverse-order-small-power-agent24.md) and complements the [linear large-power range](rank-two-arc-linear-large-power-agent24.md). It uses the two edge partitions of the Fourier-frequency ensemble, not the Poisson-chaos accretivity method.

## Theorems

Let \(K_t(x,y)=\exp(t\cos(x-y))\) and \(L_r=\pi/(2\lfloor r/2\rfloor)\).

1. For **every** finite \(T>0\) there is an integer \(R(T)\) such that, for every \(r\ge R(T)\) and every \(0<t\le T\), \(K_t\) is strictly TP_r on every common closed angular interval of length \(L_r\). In particular there is an absolute \(t_0>0\), independent of \(r\), for which the same statement holds for every \(r\ge2,\ 0<t\le t_0\). The proof is quantitative in the sense that all constants can be extracted from elementary inequalities, but no efficient numerical value of \(R(T)\) or \(t_0\) is claimed.
2. There is also a fixed-power asymptotic. Put \(x=t/2>0\), \(Z_r=\exp(4rx)\), let \(T_0\) be a consecutive centered set of \(r\) integer frequencies (either of the two centered sets in even order), and put \(W_0=\Delta(T_0)^2\prod_{n\in T_0}I_n(2x)\), where \(I_n\) is the modified Bessel function. Define \(a_x=\exp(-4x-4x^2)>0\). For the mixed jet determinant \(J_r(t,\delta)=\det[\partial_u^i\partial_v^j K_t(u,v)]_{0\le i,j<r}\), \(\delta=u-v\), we have, at every fixed \(x>0\),
   * odd \(r\): \(J_r(t,\delta)/(W_0 Z_r)=a_x+o(1)\), uniformly on \(|\delta|\le L_r\);
   * even \(r=2m\): writing \(\theta=m|\delta|\in[0,\pi/2]\),
     \[
     \frac{J_r(t,\delta)}{W_0 Z_r}
      =(2a_x+o(1))\cos\theta
       +(16x a_x+o(1))\,\frac{\theta\sin\theta}{r}
       +o(1/r),
     \]
     with all errors uniform in \(\theta\). In particular,
     \[
     \lim_{\substack{r\to\infty\\r\ {\rm even}}}
       \frac{r J_r(t,L_r)}{W_0 Z_r}=8\pi x a_x>0 .
     \]

The first assertion is not merely a fixed-\(t\) limit: the estimates below are uniform as \(t\downarrow0\), including at the even endpoint. The remaining all-order conjecture is not settled: for example, powers growing with order between the bounded-power regime and the linear large-power range remain an open obligation.

## 1. Fourier configurations and edge partitions

Use the absolutely convergent Bessel Fourier identity
\[
 J_r(t,\delta)=\sum_{S\subset\mathbb Z,\ |S|=r}W(S)\cos(\delta\textstyle\sum_{n\in S}n),
 \qquad W(S)=\Delta(S)^2\prod_{n\in S}I_{|n|}(2x).
\]
Here \(\Delta\) is the ordinary integer Vandermonde. This is Cauchy-Binet applied to the differentiated Fourier expansion; row/column factors \(i^j,(-i)^j\) cancel. Factorial decay justifies absolute convergence with any fixed derivative order. We use
\[
 I_n(2x)=\frac{x^n}{n!}B_n(x),\qquad
 B_n(x)=\sum_{j\ge0}\frac{x^{2j}}{j!(n+1)_j},\quad n\ge0 .
\]
The function \(B_n\) decreases with integer \(n\), is at least 1, and
\[
 0\le\log B_n-\log B_{n+1}
 \le \frac{x^2}{(n+1)^2}e^{x^2/(n+1)}.                 \tag{1}
\]
Indeed the jth summand decreases by its factor \(j/(n+j+1)\le j/(n+1)\); summing \(j\) times the term bounded by \(x^{2j}/[j!(n+1)^j]\) gives (1), and log on \([1,\infty)\) is 1-Lipschitz. In particular every upward Bessel quotient is at most \(x/(n+1)\).

For a set with at least one nonnegative member, let \(a\ge1\) be its count of nonnegative members, \(b=r-a\) its count of negative members, and set \(p=a-1,q=b\). Compress to the consecutive baseline \(T=[-q,p]\). The original set is uniquely represented by two partitions \(\lambda,\mu\) with lengths at most \(a,b\), padding by zeros:
\[
 \{p-i+1+\lambda_i:1\le i\le a\}
 \ \cup\ \{-(q-i+1+\mu_i):1\le i\le b\}.
\]
Write \(n=|\lambda|,\ k=|\mu|,\ D=n+k,\ E=n-k\). Its sum of frequencies is \(\sum T+E\). All-negative sets can be bounded by reflecting to all-positive sets, and this adds at most a factor 2 to bounds for extreme baselines. There is no duplication in the central sets treated exactly.

Let \(c(\square)=j-i\) and \(h(\square)\) be the content and hook length of box \((i,j)\) of a partition, \(H_\lambda=\prod_{\square\in\lambda}h(\square)\). Use classical Weyl/hook-content and hook-length formulas:
\[
 s_\lambda(1^r)=\prod_{\square\in\lambda}\frac{r+c(\square)}{h(\square)},
 \qquad f^\lambda=|\lambda|!/H_\lambda .
\]
The one-sided Vandermonde ratio for the right deformation is exactly \(s_\lambda(1^r)\), by the Weyl dimension product for the shifted decreasing frequency list; the left ratio is \(s_\mu(1^r)\). In the combined shift, a pair with both endpoints moved outward by \(u,v\ge0\), at original distance \(d\), has combined/product-of-separate correction
\[
 (1+(u+v)/d)/[(1+u/d)(1+v/d)]\le1 .
\]
All other pairs have equality. If \(H=\max(\lambda_1,\ell(\lambda),\mu_1,\ell(\mu))\), taking \(H=0\) for two empty partitions, then for both moved endpoints \(d\ge r+1-2H\), whenever this lower bound is positive. Moreover the negative log of the correction is at most \(uv/d^2\), by integrating the mixed derivative of \(-\log(d+u+v)\) on the rectangle. Summing and squaring for \(\Delta^2\) gives a combined Vandermonde correction at least \(\exp[-2nk/(r+1-2H)^2]\) when \(2H<r+1\).

Write \(w_T(\lambda,\mu)=W(S)/W(T)\). Bessel quotients, one for each cell of an outward displacement, give
\[
 w_T\le x^D
  \prod_{\lambda}\frac{(r+c)^2}{(a+c)h^2}
  \prod_{\mu}\frac{(r+c)^2}{(b+1+c)h^2}.              \tag{2}
\]
The exact expression is the right side times the combined Vandermonde correction and the corresponding quotients \(B_{u+1}/B_u\) along every move. This makes (2) applicable even when a baseline is very asymmetric.

## 2. Global size bounds and suppression of noncentral baselines

For a partition of length at most \(a\), in each column \(j\) of height \(l\le a\) the ratios \((r+j-i)/(a+j-i)\) increase in \(i\) and decrease in \(j\), so
\[
 \prod_{i=1}^{l}\frac{r+j-i}{a+j-i}
 \le \binom ra^{l/a}\le (er/a)^l .
\]
The same bound with \(b\) applies on the left when \(b>0\), since \(b+1+c\ge b+c\). Thus (2), and the classical identity
\(\sum_{\lambda\vdash n}s_\lambda(1^r)f^\lambda=r^n\) (Schur-Weyl, or RSK on all words on an \(r\)-letter alphabet), imply
\[
 \sum_{|\lambda|+|\mu|=D}w_T(\lambda,\mu)
 \le \frac{(e r^2x(1/a+1/b))^D}{D!}.                \tag{3}
\]
For \(b=0\) omit \(1/b\) and the empty left side. Restricting lengths in the sums can only decrease the upper bound. In particular the total over all \(D\) is at most \(\exp(6r^2x)\); if \(a,b\ge r/4\), the numerator in (3) is bounded by \((24rx)^D\).

For even \(r=2m\), up to reflection the baselines are \(p=m+s,q=m-1-s\), \(0\le s\le m-1\). There are two central baselines \(s=0\). For odd \(r=2m+1\), use \(p=m+s,q=m-s\), \(0\le s\le m\), with one central baseline. Baseline Vandermondes are invariant under translation. Relative to a central baseline \(T_0\) their Bessel product ratios are
\[
 \prod_{j=1}^s I_{m+j}(2x)/I_{m-j}(2x)
 \quad\text{(even)},\qquad
 \prod_{j=1}^s I_{m+j}(2x)/I_{m+1-j}(2x)
 \quad\text{(odd)}.
\]
Write \(h_0=s(s+1)\) or \(s^2\), respectively. By (1), the ratios are bounded by \((x/\sqrt m)^{h_0}\) for all \(s\): at least \(j\) factors in the factorial quotient in the jth ratio are at least \(m\). For \(s\le r/8\) every factorial factor is at least \(r/4\) for all sufficiently large \(r\), yielding the stronger bound \((4x/r)^{h_0}\). Reflection preserves these bounds.

For the remainder of the proof fix \(X>0\) and allow \(0<x\le X\). All constants indexed by \(X\) (or by \(A\) chosen from \(X\) below) are finite and independent of \(r,x\). Use \(O_X,o_X\) uniformly over this power interval. Baselines \(s>r/8\) have \(h_0\ge r^2/64\). By (3), their full contribution in absolute value divided by \(W_0=W(T_0)\), including reflected all-negative sets, is at most
\[
 2r\, e^{6r^2 X}\, \frac{x}{\sqrt m}(X/\sqrt m)^{r^2/64-1}
       =o_X(x/r).                                      \tag{4}
\]
This holds as \(r\to\infty\), taking \(r\) large so \(X/\sqrt m<1\). Thus no small-\(x\) lower cutoff is necessary.

For moderate baselines \(s\le r/8\) we have \(a,b\ge r/4\) for large \(r\). Choose \(A>\max(1,48eX)\), fixed, and restrict first to \(D\le Ar\). With \(D_0=\lfloor Ar\rfloor+1\), (3) and \(D!\ge(D/e)^D\) show the discarded total, normalized by \(W_0\), is at most
\[
 r\sum_{D\ge D_0}(24e x/A)^D
 \le 2r(24e x/A)^{D_0}=o_X(x/r).                       \tag{5}
\]
The last statement follows by removing one factor \(x\) and using \(24eX/A<1/2\). Moderate baseline ratios are at most 1 for large \(r\).

## 3. Reference measure and uniform estimates

Set \(w_*=(2rx)^D/(H_\lambda^2 H_\mu^2)\), and \(Z_r=e^{4rx}\). The normalized weights \(w_*/Z_r\), over all unrestricted partitions, define independent poissonized Plancherel partitions of mean size \(2rx\) each. Indeed \(\sum_{\lambda\vdash n}1/H_\lambda^2=1/n!\), by the hook-length formula and \(\sum(f^\lambda)^2=n!\). Let \(\mathbb E_*,\Pr_*\) denote this reference law. Then \(D\sim\operatorname{Pois}(M)\), \(M=4rx\), and conditional on \(D\), \(E\) is the sum of \(D\) independent fair signs. In particular
\[
 \mathbb E_*(E^2\mid D)=D,\quad
 \mathbb E_*(|E|\mid D)\le\sqrt D,\quad
 \mathbb E_*(E^4\mid D)=3D^2-2D.                        \tag{6}
\]

We use three classical Plancherel facts, giving the short derivations of the bounds needed. For a partition of size \(n\), write \(C_\lambda=\sum_\lambda c\) and \(U_\lambda=\sum_\lambda c^2\). The class sum of transpositions acts on the Specht representation by \(C_\lambda\), since it is the sum of Jucys-Murphy operators, diagonal in the Young tableau basis with eigenvalues the contents of the added boxes. The normalized regular trace of a group-algebra element is its identity coefficient; the regular representation weights irreducibles by \((f^\lambda)^2/n!\). Counting identity terms in the square of the transposition class sum gives
\[
 \mathbb E(C_\lambda^2\mid n)=\binom n2.                \tag{7}
\]
Similarly \(\sum_i J_i^2=\binom n2\,1+\sum_{\sigma:\text{3-cycle}}\sigma\): every cross product in \(J_i^2\) is a 3-cycle whose largest member is \(i\), with each orientation once. Its eigenvalue is \(U_\lambda\). The same trace argument gives
\[
 \mathbb E(U_\lambda\mid n)=\binom n2,\quad
 \operatorname{Var}(U_\lambda\mid n)=2\binom n3.         \tag{8}
\]
For \(H\), conditional on sizes \(n,k\) of the two partitions, RSK identifies their first row/column lengths with longest increasing/decreasing subsequence lengths of independent uniform permutations. A specified subsequence of \(h\) positions has increasing (or decreasing) probability \(1/h!\). Union bounds therefore give
\[
 \Pr_*(H\ge h\mid n,k)
 \le 4\binom{D}{h}/h!\le 4(e^2D/h^2)^h                 \tag{9}
\]
for \(1\le h\le D\); for \(h>D\) probability is zero. These are standard symmetric-group identities (e.g. Sagan, *The Symmetric Group*, 2nd ed.; Stanley, *Enumerative Combinatorics*, vol. 2, Ch. 7 for RSK and hook-content). No asymptotic limit-shape or random matrix theorem is assumed.

Fix \(\eta=1/16\). For moderate baselines and \(D\le Ar\), a crude pointwise comparison follows from the same column bound as (3):
\[
 w_T/w_*\le [2e(1+A)]^D\le\exp(C_A r),                \tag{10}
\]
for allowed partitions, since each \(r+c\le r+D\). Taking the weight zero for disallowed partitions preserves this bound. Hence (9) makes the total contribution of \(H>\eta r,D\le Ar\), over all moderate baselines, divided by \(W_0 Z_r\), at most
\[
 r\,M\,\exp(-c_A r\log r)=o_X(x/r).                    \tag{11}
\]
Indeed the conditional bound at \(h>\eta r\) is \(4(C_A/r)^{\eta r}\), which absorbs (10); \(\Pr(D\ge1)\le M\) supplies the necessary factor of \(x\).

For \(H\le\eta r\), write the denominators \(a+c,b+1+c\) in (2) as \(r/2+c+\alpha\); then \(|\alpha|\le s+2\) and the denominators are at least \(r/4\) for all large \(r\). The useful cancellation is
\[
 \frac{(r+c)^2}{r/2+c+\alpha}
     =2r-4\alpha+\frac{(c+2\alpha)^2}{r/2+c+\alpha}.
\]
It implies, with an absolute constant \(C\),
\[
 \frac{w_T}{w_*}\le
    \exp\big[C(s+1)D/r+C D H^2/r^2\big] .             \tag{12}
\]
Here \(\alpha^2/r^2\) is absorbed into a constant times \((s+1)/r\), using \(s\le r/8\).

For every fixed \(B>0\), (9) implies the following estimates uniformly conditional on sizes \(n,k\), \(D\le Ar\):
\[
 \begin{split}
 \mathbb E_*[\exp(B D H^2/r^2)1_{H\le\eta r}\mid n,k]&\le C_{A,B},\\
 \mathbb E_*[H^2\exp(B D H^2/r^2)1_{H\le\eta r}\mid n,k]
    &\le C_{A,B}(D+1).                                 \tag{13}
 \end{split}
\]
Proof: split at \(K\sqrt{D+1}\) with \(K\) so large that \(e^2/K^2\le\exp(-3-BA\eta)\). Below the split the exponential is bounded by \(\exp[BK^2(A^2+A/r)]\); above it, on \(H=h\le\eta r\), it is at most \(\exp(BA\eta h)\), whereas (9) is at most \(4\exp[-(3+BA\eta)h]\). Sum the geometric tail, with or without the factor \(h^2\). In conjunction with (7) and Cauchy-Schwarz, (13) also gives
\[
 \mathbb E_*[(|C_\lambda|+|C_\mu|)
       e^{B D H^2/r^2}1_{H\le\eta r}\mid n,k]\le C_{A,B}D. \tag{14}
\]

For central baselines, \(s=0\), each \(\alpha\) is in \([0,1]\). The exact weight formula following (2) yields a uniform lower bound on \(D\le Ar,H\le\eta r\):
\[
   w_T/w_*\ge c_X>0.                                  \tag{15}
\]
Indeed each cell factor relative to \(2r\) is at least \(1-2/r\), so their product is at least \(\exp(-4D/r)\). The combined Vandermonde correction is at least \(\exp[-2nk/(r+1-2H)^2]\ge\exp(-C A^2)\). Every nontrivial outward move starts at an absolute frequency at least \(r/4\), since the moved rows are among the first \(H\) rows of the two edge partitions. By (1) the remaining \(B\)-quotients contribute at least \(\exp(-C_X D/r^2)\). The constants are uniform in \(x\le X\). In this region all shapes fit into both central baselines; no zero frequency crosses sign during the translation used later.

## 4. All noncentral baselines are negligible at the needed scale

For \(1\le s\le r/8\) and \(D\le Ar,H\le\eta r\), (12)-(13) bound the sum over deformations by \(C_A Z_r\exp(CA(s+1))\). Multiplying by the baseline ratio and summing both reflections, the contribution divided by \(W_0 Z_r\) is bounded by
\[
  C_A\sum_{s\ge1}(4x/r)^{h_0}\exp(CA(s+1)).
\]
For large \(r\) this is \(O_X((x/r)^2)\) in even order since \(s(s+1)\ge2s\), and \(O_X(x/r)\) in odd order since \(s^2\ge s\). For example compare to the geometric series with ratio \(\exp(CA)(4x/r)^2\), or \(\exp(CA)(4x/r)\), respectively. Together with (4),(5),(11), this proves that the total noncentral contribution to the normalized jet is \(o_X(x/r)\) in even order and \(o_X(1)\) in odd order. These are absolute-value bounds on the signed cosine sum, not assertions about its individual signs.

For central baselines define the common good region
\[
 G=\{D\le Ar,\ H\le\eta r,\ |E|\le\eta r\}.
\]
All omitted central terms are \(o_X(x/r)\) in absolute normalized value: (5),(11) handle the first two cutoffs. For the third, on \(D\le Ar,H\le\eta r\), (12)-(13) bound the conditional shape-weight expectation by \(C_A\), uniformly in sizes. The conditional fair-sign tail from (6) is at most \(2\exp(-\eta^2 r^2/(2D))\le2e^{-c_A r}\) for \(D\ge1\) (Hoeffding, or the \(\cosh u\le e^{u^2/2}\) exponential moment). Hence the omitted normalized total is at most \(C_A M e^{-c_A r}=o_X(x/r)\).

We will also need \(\Pr_*(G)\ge1/2\) and \(\mathbb E_*[E^2 1_G]\ge M/2\) for all sufficiently large \(r\), uniformly in \(0<x\le X\). For \(D>Ar\), the Poisson tail satisfies \(\mathbb E[D1_{D>Ar}]=M\Pr(\operatorname{Pois}(M)\ge\lfloor Ar\rfloor)\le M e^{-c_A r}\) for large \(r\), by the factorial bound in (5) with \(24rx\) replaced by \(M\). On \(D\le Ar\), (9) and the fair-sign bound give conditional bad probabilities at most \(e^{-c_A r}\) for large \(r\). The lost second moment is at most \(D^2 e^{-c_A r}\le ArD e^{-c_A r}\) conditional on \(D\). Averaging and using (6) proves the stated second-moment bound. The probability assertion follows directly from the same tail bounds, with \(M\le4Xr\).

## 5. Even-order sign, including the endpoint

In even order \(r=2m\), label the central baseline \(p=m,q=m-1\) by \(+\) and its translate one step left by \(-\). Their weights \(W_0\) agree. On \(G\), the identical shape pair \((\lambda,\mu)\) produces frequency sets that are translates by \(-1\), so their Vandermondes are exactly equal and their sums are \(m+E,-m+E\). Denote the two relative weights by \(w_+,w_-\). Using cell-by-cell Bessel quotients, their log ratio is
\[
 \log(w_-/w_+)=\sum_{\lambda}g(c)-\sum_\mu g(c),
 \quad g(c)=\log(1+1/(m+c))+2\log B_{m+c}
                -\log B_{m+c-1}-\log B_{m+c+1}.
\]
Every index is positive for large \(r\) because \(H\le\eta r\). This exact ratio is the decisive translation calculation: a right displacement is cheaper in the left-translated baseline and a left displacement is cheaper in the right-translated one. By (1) and the expansion \(1/(m+c)=1/m-c/m^2+c^2/[m^2(m+c)]\), uniformly on \(G\),
\[
 \log(w_-/w_+)=E/m+R,\qquad
 |R|\le C_X\left[
   (D+|C_\lambda|+|C_\mu|)/r^2+D H^2/r^3\right].        \tag{16}
\]
The log versus reciprocal correction is at most \(1/[2(m+c)^2]\), and the \(B\)-second difference is bounded by the sum of two first differences (1). Importantly (16) uses the **signed sum of contents**, not \(D H\).

Take \(\delta\ge0\) by symmetry, \(\theta=m\delta\le\pi/2\), and \(a=(w_--w_+)/(w_-+w_+)=\tanh(\tfrac12\log(w_-/w_+))\). The paired contribution is exactly
\[
 (w_++w_-)\,[\cos\theta\cos(E\delta)+a\sin\theta\sin(E\delta)] . \tag{17}
\]
On \(G\), \(|E\delta|\le\pi\eta\), hence \(\cos(E\delta)\ge1/2\). Also
\[
 a\sin(E\delta)\ge E^2\delta/(\pi r)-|R|\,|E|\delta/2, \tag{18}
\]
since \(\tanh(E/r)\) has the sign of \(E\) and magnitude at least \(|E|/(2r)\) for \(|E|/r\le\eta\); sine has the same sign and magnitude at least \(2|E|\delta/\pi\); tanh is 1-Lipschitz.

Summing the first term of (17) on \(G\), (15) and \(\Pr_*(G)\ge1/2\) give a lower bound \(c_X Z_r\cos\theta\) (we may decrease \(c_X\) from line to line). The first term of (18), weighted by \(w_++w_-\), sums to at least \(c_X Z_r \delta M/r\) by (15) and \(\mathbb E_*[E^2 1_G]\ge M/2\).

For its error term, (12)-(14),(16) give, conditional on \(n,k\) with \(D\le Ar\), an upper bound
\[
 \mathbb E_*[(w_++w_-)|R|1_G/w_*\mid n,k]
 \le C_X[D/r^2+D(D+1)/r^3]\le C_X D/r^2 .
\]
Averaging after multiplying by \(|E|\), and applying (6), the weighted error in (18) is at most
\[
 C_X Z_r \delta\,\mathbb E_*D^{3/2}/r^2
   \le C_X Z_r\delta M\sqrt{M+1}/r^2 .
\]
The last inequality is Cauchy-Schwarz and \(\mathbb E D^2=M^2+M\). Its ratio to \(c_X Z_r\delta M/r\) is \(O_X(r^{-1/2})\); at \(\delta=0\) both terms vanish. Thus for large \(r\) the good central contribution divided by \(Z_r\) is at least
\[
 c_X\,[\cos\theta+\delta M\sin\theta/r]
 \ \ge\ c'_X\,(\cos\theta+M/r^2).
\]
For the last inequality, if \(\theta\le\pi/4\) the cosine is bounded below and \(M/r^2\le4X/r\); otherwise \(\delta\ge\pi/(2r)\) and \(\sin\theta\ge1/\sqrt2\). The discarded contributions from Section 4 are \(o_X(x/r)=o_X(M/r^2)\), with all comparisons uniform down to \(x=0\) excluded. Since \(M>0\), the jet is strictly positive even at \(\theta=\pi/2\), for all sufficiently large even \(r\) uniformly \(0<x\le X\).

In odd order there is one central baseline with frequency sum \(E\). On \(G\), \(|E\delta|\le2\pi\eta\), so the cosine is at least \(1/2\). The central good contribution is at least \(c_X Z_r\) by (15). All discarded terms are \(o_X(Z_r)\) after normalization by \(W_0\). This proves the odd-order sign as well.

## 6. From large-order jets to the kernel and to an absolute small-power interval

For every finite \(T=2X>0\), Sections 1–5 give an order \(R_0(T)\) above which \(J_r(t,\delta)>0\) on the entire sharp cutoff \(|\delta|\le L_r\), simultaneously for \(0<t\le T\). To infer strict TP_r on an interval of width \(L_r\), all lower jets are needed. For \(R_0(T)\le j\le r\) use the just-proved result and \(L_r\le L_j\). For the finitely many \(j<R_0(T)\), the [all-order linear-width theorem](rank-two-arc-linear-width-agent24.md) gives a positive width for every \(t>0\); increase \(R_0(T)\) to \(R(T)\) so \(L_{R(T)}\) is smaller than the minimum of those finitely many widths. Then every required initial mixed jet is positive. The two successive initial-Wronskian implications (row normalization, consecutive difference integrals, induction; see [small-power criterion](rank-two-arc-small-power-agent24.md)) turn these into strict positivity of all ordered evaluation minors on the closed interval. This also handles endpoints by using interior difference-integration points. Taking \(T=1\), for the finitely many \(2\le r<R(1)\) use the [inverse-order theorem](rank-two-arc-inverse-order-small-power-agent24.md), so \(t_0=\min(1,2\cdot10^{-8}/R(1))>0\) suffices for all orders. No lower bound on \(x\) is used anywhere in the large-order uniform argument.

## 7. Fixed-power asymptotics

Now fix \(x>0\) and let \(r\to\infty\), keeping the above \(A,G\). Under the reference law, \(n/r,k/r\to2x\) in probability by the Poisson variances, and \(H=O_{\Pr}(\sqrt r)\) by (9) (first condition on \(D\le Ar\)). Equations (7),(8) imply \(C_\lambda,C_\mu=O_{\Pr}(r)\) and
\[
 U_\lambda/r^2,\ U_\mu/r^2\ \longrightarrow\ 2x^2
\]
in probability: conditional variance of \(U\) is \(O(n^3)\), while \(n/r\to2x\). The same conclusions hold on \(G\), whose probability tends to 1.

For each central baseline the cell-factor log relative to \(2r\) equals
\[
 2\log(1+c/r)-\log(1+2(c+\alpha)/r)
 =-2\alpha/r+(c^2+4\alpha c+2\alpha^2)/r^2
       +O((|c|+1)^3/r^3),
\]
with \(0\le\alpha\le1\). The total remainder is \(O_{\Pr}(D(H+1)^3/r^3)=o_{\Pr}(1)\); the linear content and constant terms of order \(r^{-2}\) are also \(o_{\Pr}(1)\). The two central denominators have \(\alpha\)-sum 1 in both parities, hence the cell factors contribute a log tending to \(-4x+4x^2\).

The combined Vandermonde log correction is \(-2nk/r^2+o_{\Pr}(1)\to-8x^2\). To see the error, for each doubly moved pair the original distance is \(d=r+O(H)\) and both displacements \(u,v\le H\). The negative log of its correction equals
\(\int_0^u\int_0^v(d+s+t)^{-2}dt\,ds=uv/r^2+O(uv H/r^3)\) on \(G\); sum \(uv=nk\), double for the square, and \(nkH/r^3=o_{\Pr}(1)\). Finally the \(B\)-quotient log is \(O_X(D/r^2)=o_{\Pr}(1)\) by (1).

Consequently \(w_T/w_*\to a_x=e^{-4x-4x^2}\) in probability on \(G\), for each central baseline. Setting the ratio zero off \(G\), the same convergence holds unconditionally. Its moments of every fixed positive integer order are uniformly bounded by (12)-(13) with \(B\) increased appropriately; therefore convergence is also in \(L^2(\Pr_*)\) (e.g. uniform fourth moments imply uniform integrability of the squares). In odd order, \(E/r\to0\) in \(L^2\) by (6), so the cosine tends to 1 in probability uniformly on the sharp interval; the central good contribution normalized by \(Z_r\) tends to \(a_x\). Discarded terms vanish by Section 4.

In even order, the cosine part of (17), after normalization by \(Z_r\), equals \((2a_x+o(1))\cos\theta\), uniformly in \(\theta\). For the sine part, uniformly in \(\delta=2\theta/r\) on \(G\),
\[
 |a\sin(E\delta)-(E/r)E\delta|
   \le |R|\,|E|\delta/2+C E^4/r^4.
\]
This follows from the Lipschitz bound in (18) and the cubic Taylor remainders for tanh and sine on the bounded arguments. The weighted expectation of the first error is \(O_x(\delta M\sqrt{M+1}/r^2)=O_x(r^{-3/2})\) by Section 5; the second is \(O_x(r^{-2})\) by (12)-(13) conditional on sizes and \(\mathbb E E^4=3M^2+M\) from (6). Since \(E^2/r\) has bounded second moment and mean \(4x\), the \(L^2\) convergence of each weight ratio gives
\[
 \mathbb E_*[(w_++w_-)1_G E^2/(w_*r)]\to 8x a_x .
\]
Thus the sine part equals \((8x a_x+o(1))\delta\sin\theta+o(1/r)\), as claimed. All discarded terms are \(o_x(1/r)\) by Section 4. This proves the asymptotic uniformly in \(\theta\), and the endpoint limit follows by setting \(\theta=\pi/2\).

## Verification and scope

The attached [finite exact diagnostic](../sims/rank_two_arc_plancherel_check.py) checks 119 Schur dimension sums, 10,123 exact edge decompositions, 462 translation-weight identities and the content variance for sizes 0..16. It checks formulas only; completeness and the uniform sign are entirely analytic via the estimates above. The standard symmetric-group facts are the hook-length, Weyl/hook-content, RSK and Jucys-Murphy content-eigenvalue formulas. No new representation-theory claim is made. The specific bounded-power sharp-width theorem and endpoint asymptotic are author-level contributions; priority and independent review remain open. No original verified-problem count increment.

The key future problem is to control the intermediate regime \(x=x_r\to\infty\) below the linear large-power bound. The constants in (13),(15) as used here grow with \(X\), so this proof does not imply uniformity for arbitrary growing \(X\). Nor does a jet theorem give a converse for arbitrary finite nodes at larger widths.
