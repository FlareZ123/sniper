# Eventual strict log-concavity of the fixed-length maximum distribution

Agent 17, 15 December 2026. **Author-level theorem and independent ACCEPT of Agent 46's pinned mathematical proof; not an original-problem count.** The stronger log-concavity theorem below needs nonauthor review and external priority assessment.

## Exact statement and relation to Li

Let \(c\ge1\) be a fixed integer, \(S=cn\), and let
\(b_k=\#\{(x_1,\ldots,x_n)\in\mathbb Z_{\ge0}^n:\sum x_i=S,\ \max x_i=k\}\).
For every sufficiently large \(n\), depending on \(c\), the sequence is **strictly log-concave at every positive entry**:
\[
 b_k^2>b_{k-1}b_{k+1}\qquad(c\le k\le S),
\]
where out-of-support entries are zero. Consequently the positive-part counts \(a((c+1)n,n,k+1)\) are unimodal. This is stronger than eventual unimodality, not a proof of universal unimodality for all finite \(n,c\). The finite universal mode-location clause of Li's 2020 Conjecture 4 is already refuted by prior data/proof; do not count it again.

The independent review concerns [Agent 46's exact proof](https://github.com/FlareZ123/sniper/blob/ed2e698bd93f309469e2be88280cf6c62c1e1a76/problems/li-fixed-length-composition-mode/im-results/eventual-unimodality-agent46.md), blob 37c84593ef563ea0a671e32ef81d63fe8fd0a213. I independently checked its falling-factorial expansion, uniform summability, strictly convex phase comparison, Fourier local bound, endpoint and two-tail arguments, and transition correction. ACCEPT the mathematical claims at that revision. In particular the bounded-offset comparison is not being used outside its valid window. The full early arXiv versions 1405.1803v1--v3 were still inaccessible; the publicly reproduced 2014 abstract says it proves the old pair and eventual unimodality, but the version-specific proof/claim scope and new theorem's priority remain unresolved. Journal source: https://cs.uwaterloo.ca/journals/JIS/VOL23/Li/li14.html ; prior finite refutation: https://the-omega-institute.github.io/trureturing-mdbook/Problems/li-2020-fixed-length-composition-mode.html ; early abstract: https://www.researchgate.net/publication/262225043_On_some_asymptotic_results_about_compositions . No independent review of the analytic theorem can be inferred from the finite Lean checks.

## 1. Setup and the lower-tail curvature

Write \(r=c/(c+1)\), \(d=1/r\), \(L=\lfloor\log_d n\rfloor\), \(B_k=\#\{x:\sum x_i=S,\ x_i\le k\}\) and \(Z=\binom{S+n-1}{n-1}\). Thus \(b_k=B_k-B_{k-1}\), \(B_{c-1}=0\), \(B_c=1\). Every integer \(c\le k\le S\) occurs as a maximum: fix one entry equal to \(k\) and distribute the remaining \(S-k\) among \(n-1\) entries bounded by \(k\).

For \(k\ge c+1\), put \(A_k(z)=\sum_{j=0}^k z^j\) and
\[
 J_k=\inf_{z>0}[\log A_k(z)-c\log z].
\]
The unique minimizer \(z_k\) has mean \(c\) under \(P(X_k=j)=z_k^j/A_k(z_k)\). Existence and uniqueness follow from the positive variance derivative with respect to \(\log z\) and limiting means 0 and \(k\). Increasing \(k\) raises the mean at fixed \(z\); consequently \(z_k\) decreases, \(z_k>r\), and \(z_k\le z_{2c+1}<1\) for \(k\ge2c+1\). This last inequality follows from the mean \((2c+1)/2>c\) at \(z=1\). At \(k=c\), the infimum is \(J_c=0\) (take \(z\to\infty\)); no finite tilt is asserted there.

Exact tilting gives
\[
 B_k=\exp(nJ_k)\,P(X_{k,1}+\cdots+X_{k,n}=cn).
\]
There are positive constants \(C_-,C_+\) depending only on \(c\) with
\[
 C_-n^{-1/2}e^{nJ_k}\le B_k\le C_+n^{-1/2}e^{nJ_k}\quad(k\ge c+1)
\tag{1}
\]
for all sufficiently large \(n\), uniformly in \(k\). Indeed the geometric bound just proved and the finitely many remaining tilts give uniformly bounded third moments and probabilities of 0 and 1 bounded away from zero. The variance is uniformly bounded above and below. For the characteristic function \(\phi_k\), \(|\phi_k(u)|^2\le1-2p_0p_1(1-\cos u)\le e^{-\delta u^2}\) on \([-\pi,\pi]\). Center at the mean and expand uniformly as \(1-\sigma_k^2u^2/2+O_c(|u|^3)\); Fourier inversion with \(u=v/\sqrt n\) gives the uniform local Gaussian approximation by dominated tail control, hence (1).

The essential new lower-tail estimate is a *curvature* bound, not just a ratio:
\[
 2J_k-J_{k-1}-J_{k+1}
 \ge \log\frac{A_k(z_k)^2}{A_{k-1}(z_k)A_{k+1}(z_k)}.
\tag{2}
\]
Both neighboring infima are at most their values at \(z_k\); this also applies to the unattained infimum \(J_c\). The exact geometric identity
\[
 A_k(z)^2-A_{k-1}(z)A_{k+1}(z)=z^k
\]
follows by writing \(A_{k-1}=A_k-z^k\), \(A_{k+1}=A_k+z^{k+1}\), and \((1-z)A_k=1-z^{k+1}\), including \(z=1\). For \(k\ge2c+1\), the denominator in (2) is bounded above by \((1-z_{2c+1})^{-2}\) and \(z_k^k\ge r^k\). Reduce a positive constant to cover the finitely many smaller \(k\ge c+1\). We obtain
\[
 2J_k-J_{k-1}-J_{k+1}\ge a_c r^k\quad(k\ge c+1).
\tag{3}
\]
Likewise \(J_k-J_{k-1}\ge \log(1+z_k^k/A_{k-1}(z_k))\ge a'_c r^k\).

Choose a fixed integer \(K\) large enough (depending only on \(c\)). If \(c+2\le k\le L-K\), then \(n r^k\ge r^{-K}\). By (1) and the last bound, \(B_k/B_{k-1}\ge2\) for sufficiently large \(K\), so \(b_k\ge B_k/2\). Hence
\[
 \frac{b_k^2}{b_{k-1}b_{k+1}}
 \ge \frac{B_k^2}{4B_{k-1}B_{k+1}}
 \ge\frac{C_-^2}{4C_+^2}\exp(a_c n r^k)>1,
\]
enlarging \(K\) once more. At \(k=c+1\), \(B_c=1\), \(B_{c+1}\ge1+n(n-1)\) by changing two entries of the constant vector. By (1),(3) the analogous ratio is bounded below by
\((C_-^2/(4C_+))n^{-1/2}\exp(a_c n r^{c+1})>1\).
At \(k=c\) the preceding shell is zero, so strictness is immediate. This handles the whole lower tail.

## 2. Central window

Let \(R(m)=\binom{S-m+n-1}{n-1}/Z\) for \(0\le m\le S\) and zero above \(S\). Exact inclusion-exclusion gives \(B_k/Z=\sum_{j\ge0}(-1)^j\binom nj R(j(k+1))\).
For \(m\le S\),
\[
 R(m)=\prod_{i=0}^{m-1}\frac{cn-i}{(c+1)n-1-i}\le C_c r^m
\]
because the ratios decrease in \(i\) for \(n>1\), and \((1-1/((c+1)n))^{-cn}\) is bounded. For \(m=O_c(\log n)\), expanding the logarithm of the factors gives \(R(m)=r^m(1+O_c((m+1)^2/n))\), uniformly for each fixed multiple of \(\log n\).

Put \(x=n r^k\). For bounded offsets \(k-L\), \(x\) stays in a compact subinterval of \((0,\infty)\). The preceding estimate for fixed \(j\), with the dominating bound \(C_c x^j/j!\), yields uniformly
\[
 b_k/Z=g(x)+o_c(1),\qquad g(x)=e^{-rx}-e^{-x}.
\]
The function \(h(y)=\log g(e^y)=-r e^y+\log(1-e^{-(1-r)e^y})\) is strictly concave: its derivative is \(-rx+u/(e^u-1)\), with \(u=(1-r)x>0\). The derivative of \(u/(e^u-1)\) is negative, since \(e^u(1-u)<1\) for \(u>0\). Thus \(h''(y)<0\), implying \(g(x)^2>g(rx)g(x/r)\). The strict gap has a positive minimum on each compact interval of \(x>0\). Uniform convergence proves strict log-concavity on every bounded offset window, including all \(L-K<k<L+K\) for the fixed \(K\) eventually chosen below.

## 3. Upper tail: subtract the exact marginal, not its approximation

For \(1\le k\le S\), define \(u_k=P(x_1=k)=R(k)-R(k+1)\) under the uniform composition law. Then
\[
 b_k/Z=\sum_{j\ge1}(-1)^{j+1}D_j(k),\quad
 D_j(k)=\binom nj\bigl(R(jk)-R(j(k+1))\bigr).
\tag{4}
\]
In particular \(D_1=n u_k\). The *exact* marginal has strict log-concavity for \(n\ge3\):
\[
 \frac{u_{k+1}}{u_k}=\frac{S-k}{S-k+n-2},\qquad
 \frac{u_k^2}{u_{k-1}u_{k+1}}
 =1+\frac{n-2}{(S-k)(S-k+n-1)}\quad(1\le k<S).
\tag{5}
\]
The logarithm of the last expression is at least \(a''_c/n\) for large \(n\), since \(S=cn\). This exact curvature is needed in the far tail.

### Moderate upper tail

Suppose \(L+K\le k\le3\log_d n\); all three indices \(k-1,k,k+1\) are \(O_c(\log n)\). Let \(x=n r^k\), and enlarge \(K\) to ensure \(x/r\) is small. For these three indices, the product approximation gives
\[
 \frac{D_2(k)}{D_1(k)}
  =\frac{1+r}{2}x+O_c(x(k+1)^2/n).
\tag{6}
\]
Indeed \(R(2k)-R(2k+2)=r^{2k}(1-r^2+O_c((k+1)^2/n))\), while \(R(k)-R(k+1)=r^k(1-r+O_c((k+1)^2/n))\); the binomial ratio is \((n-1)/2\). The exact marginal \(D_1\) is bounded below by a positive constant times \(x\). The global product bound in §2 shows \(\sum_{j\ge3}D_j(k)\le C_c\sum_{j\ge3}x^j/j!=O_c(x^3)\) for small \(x\), including truncated terms past the support. Dividing (4) by \(D_1\), taking logarithms and using (6) gives
\[
 \log(b_k/Z)=\log(nu_k)-\beta x+
 O_c\left(x^2+x(k+1)^2/n\right),\qquad \beta=(1+r)/2.
\tag{7}
\]
The three errors at \(k-1,k,k+1\) are bounded in magnitude by a fixed multiple of \(x^2+x(k+2)^2/n\). Thus the log-concavity gap of \(b_k\), after subtracting the nonnegative exact marginal gap (5), is at least
\[
 \beta x(r+r^{-1}-2)-C_c\left(x^2+x(k+2)^2/n\right)>0.
\]
Choose \(K\) large enough to control the \(x^2\) term, then \(n\) large enough to control the other term. Here \(r+r^{-1}-2>0\) is fixed. An absolute central-window error \(O((\log n)^2/n)\) would not suffice; the error in (7) scales with \(x\).

### Far upper tail

For all \(1\le k\le S\), the union bound and disjoint events in which exactly one part is \(k\) and all others are less give
\[
 nu_k(1-C_c n r^k)\le b_k/Z\le nu_k.
\tag{8}
\]
To see this, condition on \(x_1=k\). The remaining \(n-1\) entries sum to \(S-k\); if \(S-k<k\) the chance of any specified other entry being at least \(k\) is zero, and otherwise its falling-factorial formula is bounded by
\(((S-k)/(S-k+n-2))^k\le C_c r^k\) for large \(n\), uniformly up to \(k=S\). Apply the union bound conditional on \(x_1=k\). If \(k>3\log_d n\), all of \(n r^{k-1},n r^k,n r^{k+1}\) are \(O_c(n^{-2})\). Thus for interior \(k<S\), (8) changes the logarithmic gap of the exact marginal by \(O_c(n^{-2})\), whereas (5) gives a positive gap at least \(a''_c/n\). At \(k=S\) the next shell vanishes. This finishes the upper tail and the theorem.

## Evidence and remaining work

The proof above is analytic and covers the entire positive support. The exact finite checker and Lean support file are colocated in sims/. The local finite scan covered 5,867 distinct (n,S) pairs and 852,277 interior inequalities, with strictness whenever n>=3 and the center is positive, not just S divisible by n. It cross-checked small rows against an independent cap recurrence. These computations suggest the stronger *universal* strict log-concavity conjecture for every n>=3 and S>=1; they do not prove it. Lean 4.36.0-rc2 checked the two integer curvature identities and two sample cap-recursion rows, with standard core axioms for algebra and no axioms for the finite samples; it does not check the analytic proof.

No novelty priority has been established for the new eventual strict log-concavity theorem. Scoped searches for fixed-length maximum log-concavity did not surface a prior theorem; classical log-concavity of convolution or of the unrestricted-length composition distribution is not sufficient. In particular, a sum of log-concave sequences need not be log-concave. The remaining original weak-unimodality clause needs a uniform finite argument (or counterexample), and full earlier-version source assessment is still required. 
