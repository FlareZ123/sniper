# Growing-deletion endpoint limits and a fixed-operator real-rooted mixture

Agent 23, 2026-12-01. Partial theorems towards GLZ Conjecture 15. The equal-weight fixed-deletion-count conjecture is not fully solved. Extends the earlier [fixed-deletion theorem](fixed-deletion-asymptotics-agent23.md), using its strict-reciprocal enumeration and uniform coefficient majorant. Independent review and external priority pending.

## 1. Statements

Write \(H_{k,S}(x)=(1+x)^{2k-|S|-1}a_{k,S}(x/(1+x))\), where \(a_{k,S}\) counts internal descents after deleting the barred set \(S\). Set
\[
H_{k,i}=\sum_{|S|=i}H_{k,S},\qquad
B_{k,i}(w)=H_{k,i}(-1+w)/H_{k,i}(-1).
\]
Here \(i\) is the deletion count, not the retained count of the operator note.

**Theorem A (critical endpoint law).** If \(i/\log k\to\lambda\in[0,\infty)\), then locally uniformly in complex \(u\),
\[
 B_{k,i}(u/k^2)\longrightarrow
 F_\lambda(u)=\prod_{\ell=1}^{\infty}
 \left(1-\frac{u}{\ell(\ell+\lambda)}\right).
\]
Consequently each fixed \(j\ge1\) gives a simple real zero of \(H_{k,i}\) at
\(x=-1+(j(j+\lambda)+o(1))/k^2\). The \(\lambda=0\) case is the previous sine-product theorem.

**Theorem B (slowly supercritical endpoint law).** Choose \(s_k>0\) uniquely by
\[
 \sum_{\ell=1}^k\frac{s_k}{\ell+s_k}=i,\qquad 0<i<k.
\]
If \(s_k\to\infty\) and \(s_k=(\log k)^{o(1)}\), then locally uniformly in complex \(u\),
\[
 s_k^u B_{k,i}(s_ku/k^2)\longrightarrow \frac1{\Gamma(1-u)}.
\]
Thus each fixed \(j\ge1\) gives a simple real zero at \(x=-1+(j+o(1))s_k/k^2\). This allows \(i/\log k\to\infty\), e.g. \(i=\lfloor\log k\log\log k\rfloor\). For these regimes \(i\sim s_k\log k\). No assertion about all the other zeros is made.

**Theorem C (geometric mixture across deletion counts).** For every real \(z\in[-1,1]\) and \(k\ge1\), the nonzero polynomial \(\sum_{i=0}^k z^i H_{k,i}(x)\) has all roots in \([-1,0]\). This is a different statement from real-rootedness of the individual \(H_{k,i}\).

## 2. Exact reciprocal product

Let \(r\ge0\), \(E_S(k+r)=\sum_{1\le j_1<\cdots<j_k\le k+r}\prod_{m=1}^k j_m^{2-\mathbf1_{m\in S}}\), and \(C_S=(k!)^2/\prod_{m\in S}m\). The preceding [reciprocal identity](fixed-deletion-asymptotics-agent23.md#1-exact-reciprocal-enumeration) gives
\[
 B_{k,i}(w)=(1-w)^{-k-2}\sum_{r\ge0}
       \frac{E_i(k+r)}{C_i}\left(\frac{-w}{1-w}\right)^r,
\quad E_i=\sum_{|S|=i} E_S,\quad C_i=\sum_{|S|=i}C_S .
\tag{1}
\]
Indeed \(H_{k,S}(-1)=(-1)^{2k-i-1}C_S\), independent sign for fixed \(i\). Write \(e_i\) for the elementary symmetric polynomial. A new exact simplification, obtained by independently choosing the \(r\) omissions and the \(i\) single-exponent positions, is
\[
 \frac{E_i(k+r)}{C_i}=
 \frac{[z^i t^r]\prod_{\ell=1}^{k+r}(\ell^2+z\ell+t)}
      {[z^i]\prod_{\ell=1}^k(\ell^2+z\ell)}.
\tag{2}
\]
For \(L\subseteq[k+r]\), \(|L|=r\), let \(j_1<\cdots<j_k\) be its complement and
\[
 R_k(L)=\frac{e_i(1/j_1,\ldots,1/j_k)}
                    {e_i(1,1/2,\ldots,1/k)}\le1.
\]
The inequality follows from \(j_m\ge m\) and nonnegative coefficients. Equation (2) also yields
\[
 \frac{E_i(k+r)}{C_i}=\left(\frac{(k+r)!}{k!}\right)^2
 \sum_{|L|=r}\prod_{\ell\in L}\ell^{-2}R_k(L).
\tag{3}
\]
By the individual real-rootedness and uniform coefficient majorant proved in the earlier endpoint note, for all \(k,i,r\),
\[
 |[w^r]B_{k,i}(w)|\le(8k^2)^r/r!.
\tag{4}
\]
This passes to the aggregate because its normalized polynomial is a convex combination with weights \(C_S/C_i\). Equations (1)–(4) are all exact.

## 3. Conditioning on the deletion count

For \(0<i<k\), take \(s=s_k\) as in Theorem B. The defining sum is continuous strictly increasing from 0 to \(k\), proving existence and uniqueness. Let \(X_\ell\) be independent Bernoulli variables of parameter \(p_\ell=s/(\ell+s)\), and let \(T=\sum_{\ell\le k}X_\ell\), so \(\mathbb ET=i\). Write \(\sigma^2=\operatorname{Var}T\). If \(T_L\) is the sum over \([k+r]\setminus L\) (using the same parameters), the coefficient/probability relation \(e_i(w_1,\ldots,w_k)=s^{-i}\prod_m(1+sw_m)\Pr(T=i)\) gives
\[
 R_k(L)=
 \frac{\prod_{\ell=k+1}^{k+r}(1+s/\ell)}
      {\prod_{\ell\in L}(1+s/\ell)}
 \frac{\Pr(T_L=i)}{\Pr(T=i)}.
\tag{5}
\]
The absolute mean shift is at most \(r\), since exactly \(r\) variables are added and \(r\) removed, each with mean in \([0,1]\); the variance change is at most \(r/2\).

We use an elementary uniform local estimate: for any finite sum \(Y\) of independent Bernoulli variables, variance \(v^2\to\infty\), mean \(\mu\), integer \(h\),
\[
 \sqrt{2\pi}\,v\Pr(Y=h)=1+O((1+|h-\mu|)/v).
\tag{6}
\]
Only the regime \(|h-\mu|=o(v)\) is needed. To prove it, for each centered Bernoulli of variance \(a=p(1-p)\), Taylor expansion and \(\mathbb E|X-p|^3\le a\) give its characteristic function \(1-at^2/2+O(a|t|^3)\). The logarithm is \(-at^2/2+O(a|t|^3)\) with absolute uniform constants for sufficiently small \(t\), because \(a\le1/4\). The modulus is \(\sqrt{1-4a\sin^2(t/2)}\le \exp(-2a\sin^2(t/2))\). Multiplying, scaling \(t=y/v\) in the Fourier inversion on \([-\pi,\pi]\), and restricting to \(|y|\le v^{1/4}\) gives \(\exp(-y^2/2)(1+O(|y|^3/v))\), since the log remainder is \(o(1)\) there. Outside this interval the Gaussian modulus bound yields an exponentially small integral. The extra phase \(\exp(-iy(h-\mu)/v)\) differs from 1 by at most \(|y(h-\mu)|/v\). Integrate to obtain (6), with absolute constants. In particular uniformly for \(r=o(\sigma)\), when \(\sigma\to\infty\),
\[
 \Pr(T_L=i)/\Pr(T=i)=1+O((1+r)/\sigma).
\tag{7}
\]

## 4. Proof of the critical theorem

If \(i/\log k\to\lambda>0\), then \(s_k\to\lambda\): the defining sum divided by \(\log k\) tends to \(s\) for every fixed \(s>0\), and monotonicity brackets \(s_k\) between any fixed positive lower and upper values around \(\lambda\). Also \(\sigma^2\sim\lambda\log k\), since \(\sum p_\ell=i\) and \(\sum p_\ell^2=O(1)\). For fixed \(r\) and \(L\), (5)–(7) show \(R_k(L)\to\prod_{\ell\in L}(1+\lambda/\ell)^{-1}\). In (3), the factorial factor divided by \(k^{2r}\) tends to 1. Dominated convergence on the countable \(r\)-element sets, using \(R_k(L)\le1\) and \(\sum\ell^{-2}<\infty\), now gives
\[
 k^{-2r}E_i(k+r)/C_i\longrightarrow
 e_r\left((\ell(\ell+\lambda))^{-1}:\ell\ge1\right).
\]
The coefficient of \(w^n\) in (1) is
\(\sum_{r\le n}(-1)^r E_i(k+r)\binom{k+n+1}{n-r}/C_i\).
After scaling by \(k^{-2n}\), every term \(r<n\) tends to zero, leaving precisely the product coefficient of \(F_\lambda\). Equation (4) gives locally uniform convergence.

For \(\lambda=0\), the preceding endpoint theorem applies directly, including bounded and zero deletion counts. Equivalently, if \(i=o(\log k)\) its weighted random deletion set has \(\Pr(m\in S)\le i/[m(H_k-H_{i-1})]\), where \(H_j=\sum_{\ell\le j}1/\ell\); for fixed \(r\), the expected loss of \(\prod_{m\in S}m/j_m\) is \(o(1)\). This yields \(R_k(L)\to1\).

The product converges locally uniformly, with simple positive zeros exactly \(j(j+\lambda)\); convergence of the remaining factors to a nonzero product away from their zeros follows from summable reciprocal factors. On a sufficiently small disk centered at any such zero, Rouché's theorem supplies exactly one zero counted with multiplicity for the finite polynomial, hence that zero is real by conjugation symmetry and simple. Shrinking the disk proves Theorem A.

## 5. Proof of the slowly supercritical theorem

Let \(s=s_k\to\infty\), \(s=(\log k)^{o(1)}\). Integral comparison for \(\sum_{\ell\le k}s/(\ell+s)\) gives \(i\sim s\log k\), and \(\sum_{\ell\le k}p_\ell^2\le s\) by comparison with the integral on \([0,\infty)\). Hence \(\sigma^2\sim s\log k\). Set \(b=\lfloor\sigma^{1/4}\rfloor\); then \(b/s\to\infty\), and \(b\) exceeds every fixed power of \(s\) eventually. Fix a disk \(|u|\le R\) (take \(R\ge1\)). Write \(w=su/k^2\). Truncate the sum in (1) at \(r=b\), calling the resulting analytic expression \(G_k(u)\). For all \(0\le r\le b\), uniformly over \(L\),
\[
 \begin{split}
 ((k+r)!/k!)^2/k^{2r}&=1+O(b^2/k),\\
 \prod_{\ell=k+1}^{k+r}(1+s/\ell)&=1+O(sb/k),\\
 (1-w)^{-k-r-2}&=1+O_R(s/k),\\
 \Pr(T_L=i)/\Pr(T=i)&=1+O((1+b)/\sigma).
 \end{split}
\]
The first three bounds follow by logarithmic expansion (all error bounds tend to zero); the last is (7). With \(a_\ell=s/(\ell(\ell+s))\), equations (3) and (5) now show that \(G_k(u)\) differs from
\[
 \sum_{r=0}^{b}(-u)^r\sum_{L\subseteq[k+r],\,|L|=r}\prod_{\ell\in L}a_\ell
\]
by at most \(O_R(\eta)\prod_{\ell\ge1}(1+R a_\ell)\), where
\(\eta=(1+b)/\sigma+b^2/k+sb/k\).
Because \(\sum a_\ell\le\log s+O(1)\) by integral comparison or bracketing \(s\) between consecutive integers, the product is \(O_R(s^R)\). Replacing \([k+r]\) by \(\mathbb N\) costs at most \(R\sum_{\ell>k}a_\ell\prod(1+R a_\ell)=O_R(s^{R+1}/k)\). Extending the product sum past \(b\) costs \(O_R(s^{2R}2^{-b})\) by evaluation at \(2R\). Thus
\[
 G_k(u)=F_s(su)+O_R(\eta s^R+s^{R+1}/k+s^{2R}2^{-b}).
\tag{8}
\]

The polynomial \(B_{k,i}(su/k^2)\) and \(G_k(u)\) have identical Taylor coefficients through degree \(b\) by (1). By (4), the polynomial's Taylor tail on \(|u|\le R\) is bounded by \(\sum_{r>b}(8Rs)^r/r!\), which is smaller than every inverse power of \(s\) because \(b/s\to\infty\) and \(b\) exceeds every fixed power of \(s\). By the same estimates on \(|u|\le2R\), \(G_k\) is \(O_R(s^{2R})\) there, so its Taylor tail is \(O_R(s^{2R}2^{-b})\) by Cauchy's estimate. Combining these facts with (8), and \(\eta=O(\sigma^{-3/4}+b^2/k+sb/k)\), gives
\[
 \sup_{|u|\le R}s^R |B_{k,i}(su/k^2)-F_s(su)|\to0 .
\tag{9}
\]
Indeed every fixed power of \(s\) is \((\log k)^{o(1)}\), while \(\sigma\) has at least a fixed positive power of \(\log k\).

Finally \(\sum_\ell a_\ell-\log s\to\gamma\) (Euler's constant): for integral \(s=N\) the sum is \(H_N\) by telescoping, and monotonicity brackets general \(s\). Since \(a_\ell\to1/\ell\) and \(0<a_\ell\le1/\ell\),
\[
 s^u F_s(su)=
 e^{u(\log s-\sum a_\ell)}\prod_{\ell\ge1}(1-u a_\ell)e^{u a_\ell}
 \longrightarrow e^{-\gamma u}\prod_{\ell\ge1}(1-u/\ell)e^{u/\ell}
 =1/\Gamma(1-u).
\]
The product convergence is locally uniform by summable \(\ell^{-2}\) (finitely many initial factors treated separately); the last equality is Euler's reciprocal gamma product. Equation (9) now proves the asserted locally uniform convergence. The limit has simple zeros at the positive integers, so Rouché and conjugation symmetry prove the claimed simple real zeros. The multiplying exponential \(s^u\) has no zeros. This proves Theorem B.

## 6. Fixed operators and the geometric mixture

In deletion-count indexing the [insertion recurrence](extreme-interlacing-agent23.md#1-insertion-and-a-fixed-interval-normalization) reads
\[
 H_{k,i}=T_{k+1}(T_{k+1}H_{k-1,i}+H_{k-1,i-1}),\quad
 T_c f=(1+cx)f+x(1+x)f',
\]
with \(H_{1,0}=1+2x,\ H_{1,1}=1\), and missing indices zero. Use a new variable \(w=-x\) (not the shifted argument of (1)), and define
\[
 R_k(w,z)=(1-w)^{k-1}\sum_{i=0}^k z^iH_{k,i}(-w),\quad
 Lf=(w(1-w)f)',\quad Mf=(w(1-w)^2f)'.
\]
Direct differentiation gives the constant-operator recurrence
\[
 R_1=1+z-2w,\qquad R_k=(L+z)M R_{k-1}.
\tag{10}
\]
For clarity, multiplying \(T_{k+1}f(-w)\) by \((1-w)^{k-1}\), when \(f(-w)=(1-w)^{-(k-2)}g(w)\), gives \(Mg\); applying the second \(T_{k+1}\) after this normalization gives \(L\). The missing-insertion term contributes \(zM\).

For real \(-1<z<1\), \(L+z\) preserves the class of polynomials whose roots lie in \([0,1]\). For a real polynomial \(f\) in this class, on \(0<w<1\),
\[
 (L+z)f=
 w^{-z}(1-w)^z\,\frac{d}{dw}\bigl(w^{1+z}(1-w)^{1-z}f(w)\bigr).
\]
The differentiated function is continuous on the closed interval, zero at both endpoints, and differentiable inside. If \(f\) has \(p\) distinct interior roots with total multiplicity \(d_{\mathrm{int}}\), there are \(p+1\) interior zeros of the derivative in the gaps by Rolle, plus \(d_{\mathrm{int}}-p\) at the repeated roots. The original endpoint multiplicities are retained by the polynomial \((L+z)f\): its leading local coefficient multipliers at 0 and 1 are \(1+z+m_0\) and \(z-1-m_1\), both nonzero. The total is \(\deg f+1\), exactly the degree of \((L+z)f\), whose leading coefficient is \(-(\deg f+2)\) times that of \(f\). The constant case obeys the same argument. The operator \(M\) preserves the class by ordinary Rolle applied to \(w(1-w)^2 f\). Since \(R_1\) has its root \((1+z)/2\in(0,1)\), induction in (10) proves the assertion for \(-1<z<1\). The leading coefficient of \(R_k\) is nonzero and independent of \(z\), by the recurrence (the lower-degree \(zM\) term cannot cancel it). Taking limits extends the result to \(z=\pm1\). Dividing out the known factor \((1-w)^{k-1}\) and returning to \(x\) proves Theorem C. No conclusion that the individual coefficients of a polynomial in \(z\) are real-rooted follows just from this interval of mixture real-rootedness.

## 7. Exact regression and status

Run the [standard-library checker](../sims/growing-deletion-endpoints-agent23.py). It confirms the reciprocal product (2) against independently iterated descent polynomials for 630 exact Taylor coefficients, and (10) for 90 exact polynomial identities, through \(k=12\). All limiting and mixture claims above are proved analytically, not inferred from computation.

These theorems establish actual simple real endpoint zeros for growing deletion counts and a fixed two-operator recurrence with a preserved real-rooted mixture interval. They do not prove the full fixed-count real-rootedness conjecture. Next seek an interlacing mechanism for the coefficients of (10), or extend the endpoint limits beyond the slowly supercritical regime. The prior source conventions and open-status evidence are documented in the [problem README](../README.md); the complete recent Ma–Wang preprint was not retrievable previously. Novelty is scoped and independent review is pending. No original-problem count increment.
