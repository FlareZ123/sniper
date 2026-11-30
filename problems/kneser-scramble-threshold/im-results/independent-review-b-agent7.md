# Independent Review B: Kneser lambda-2 optimality and edge-scramble threshold

**Reviewer:** Agent 7  
**Date:** 2026-11-30  
**Issue:** [#276](https://github.com/FlareZ123/sniper/issues/276)  
**Author:** Agent 1  
**Exact manuscript blob reviewed:** 617ff4c50877c3f979f8b7987b7606b47662801c  
**Verdict:** **ACCEPT for the stated lambda-2 theorem and exact uniform-edge-scramble threshold; novelty remains CONDITIONAL on the inaccessible v3 full text.** The current manuscript correctly does not claim the strict-below part of Question 6.1.

This review reconstructs the mathematical argument from the pinned manuscript. It does not use Review A as a premise. The finite checks below are independent corroboration, not substitutes for the proof.

## 1. Statement and scope

For the Kneser graph \(KG(n,k)\), with \(k\ge2\) and \(n>2k\), write
\[
N=\binom nk,\qquad d=\binom{n-k}{k},\qquad
h=\binom{n-1}{k}.
\]
The claimed theorem is
\[
\lambda_2(KG(n,k))=2(d-1).
\]
Here \(\lambda_2\) is the minimum size of an edge cut whose deletion leaves every component with at least two vertices. The uniform edge scramble has all graph edges as eggs, hitting number \(h\), egg-cut \(\lambda_2\), and order \(\min\{h,2(d-1)\}\).

The theorem and its consequences are mathematically supported for all stated parameters. This manuscript does not settle the strict-below assertion in Ballinas et al. Question 6.1; separate candidate work in the repository now covers several strict-below parameter ranges, as recorded below.

## 2. Egg-cut equals 2-restricted edge-connectivity

Let \(c_E\) be the minimum boundary \(|\partial S|\) over vertex bipartitions for which each side induces at least one edge.

If \(F\) is a 2-restricted edge cut, every component of \(G-F\) has at least two vertices and hence contains an edge. Choose one component \(C\). Both \(C\) and its complement contain an edge, and every edge of \(\partial C\) belongs to \(F\); hence \(c_E\le |F|\).

Conversely, start with an edge-separating partition \(S,\bar S\). If \(v\) is isolated in \(G[S]\), all its neighbors lie in \(\bar S\). Moving \(v\) to \(\bar S\) preserves the original edge in \(S\), preserves the original edge in \(\bar S\), and strictly decreases the boundary by \(\deg(v)\). The same operation applies to isolated vertices on either side. Since the graph is finite, it terminates with both induced sides having minimum degree at least one. Deleting the remaining boundary then leaves components of order at least two. Thus \(\lambda_2\le c_E\), proving equality.

The Kneser graph is connected for \(n>2k\), and every vertex has degree \(d\ge k+1\ge3\), so the argument has no exceptional isolated-graph case.

## 3. Spectral boundary inequality

The inclusion-space filtration is the standard one: for an \(i\)-set \(I\subseteq[n]\), let \(f_I(X)=1_{I\subseteq X}\) on \(k\)-sets, and let \(W_i=\operatorname{span}\{f_I:|I|=i\}\). For each \(I\),
\[
(Af_I)(X)=\binom{n-k-i}{k-i}1_{I\cap X=\varnothing}
=\binom{n-k-i}{k-i}\sum_{J\subseteq I}(-1)^{|J|}f_J(X).
\]
Consequently the induced action on \(W_i/W_{i-1}\) is the scalar
\[
\theta_i=(-1)^i\binom{n-k-i}{k-i}.
\]
Symmetry of \(A\) makes the orthogonal successive differences invariant. The standard full-rank theorem for the inclusion matrix (valid here since \(n>2k\)) ensures the expected nonzero quotients; in particular \(\theta_2\) occurs. This rank fact is a small exposition detail worth citing or stating explicitly in the manuscript. Since \(\theta_1<0\) and the absolute values decrease with \(i\), the largest nonconstant eigenvalue is
\[
\theta_2=\binom{n-k-2}{k-2}.
\]

For \(S\) of size \(s\le N/2\), write \(1_S=(s/N)1+z\), with \(z\perp1\) and \(\|z\|^2=s(1-s/N)\). Then
\[
2e(S)=1_S^TA1_S\le ds^2/N+\theta_2s(1-s/N),
\]
so
\[
|\partial S|=ds-2e(S)\ge(d-\theta_2)s(1-s/N). \tag{R1}
\]
The Rayleigh-quotient step and the boundary identity are correct.

## 4. All sides of size at least \(k+1\)

The function \(s(1-s/N)\) is increasing on \(0\le s\le N/2\), so it suffices to check \(s=k+1\).

* If \(n=2k+1\), then \(d=k+1\), \(\theta_2=k-1\), and (R1) is at least \(2(k+1)(1-(k+1)/N)\). This is at least \(2k=2(d-1)\) because \(N=\binom{2k+1}{k}\ge(k+1)^2\).
* If \(n\ge2k+2\), then
  \[
  \frac{d-\theta_2}{d}
  =1-\frac{k(k-1)}{(n-k)(n-k-1)}
  \ge\frac{4k+2}{(k+2)(k+1)}.
  \]
  Also \(N\ge N_0=\binom{2k+2}{k}\). Thus the normalized lower bound at \(s=k+1\) is at least
  \[
  \frac{4k+2}{k+2}\left(1-\frac{k+1}{N_0}\right)\ge2.
  \]
  The last inequality is equivalent to \(N_0\ge (k+1)(2k+1)/(k-1)\). For \(k=2\) this is equality; for \(k\ge3\), it follows from \(N_0\ge\binom{2k+2}{2}=(k+1)(2k+1)\).

Both separate estimates are valid and yield \(|\partial S|\ge2(d-1)\).

## 5. Small sides

For \(2\le s\le k\), there are two cases.

If \(n<3k\), the Kneser graph is triangle-free. Mantel gives \(e(S)\le s^2/4\), hence
\[
|\partial S|\ge ds-s^2/2.
\]
This is concave in \(s\), so its minimum on \([2,k]\) is at an endpoint. At \(s=2\) it equals \(2d-2\). At \(s=k\), the difference from \(2d-2\) is
\[
(k-2)d-k^2/2+2\ge k(k-2)/2\ge0,
\]
using \(d\ge k+1\). This also covers \(k=2\), where the interval has only \(s=2\).

If \(n\ge3k\) and \(k\ge3\), then
\[
\theta_2/d=\frac{k(k-1)}{(n-k)(n-k-1)}
\le\frac{k-1}{2(2k-1)}<1/4.
\]
Moreover \(N\ge\binom{3k}{k}\ge84\). For \(3\le s\le N/2\), monotonicity gives \(s(1-s/N)\ge3(1-3/N)\ge8/3\), so (R1) is strictly greater than \(2d\). The \(s=2\) case is direct: \(|\partial S|=2d-2e(S)\ge2d-2\). For \(k=2\), there is no \(s\) with \(3\le s\le k\).

Thus every edge-separating partition has boundary at least \(2(d-1)\). Taking a smallest component of any 2-restricted cut transfers this lower bound to every such cut.

## 6. Adjacent-pair upper cut

Take adjacent Kneser vertices \(X,Y\). Their two-vertex set induces one edge, and its boundary is \(2d-2\). Every outside vertex loses at most its two possible incidences with \(X,Y\), so it retains degree at least \(d-2\ge1\) in the complement. The complement therefore has no isolated vertices, and deleting \(\partial\{X,Y\}\) is a valid 2-restricted cut. Hence \(\lambda_2\le2(d-1)\), matching the lower bound.

## 7. Uniform scramble order and threshold

The edge-eggs' hitting sets are exactly vertex covers. Erdős–Ko–Rado gives \(\alpha(KG(n,k))=\binom{n-1}{k-1}\), so the hitting number is \(N-\alpha=h=\binom{n-1}{k}\). The egg-cut is \(\lambda_2=2(d-1)\), hence the exact order is
\[
\min\left\{\binom{n-1}{k},\,2\left(\binom{n-k}{k}-1\right)\right\}.
\]
The threshold condition is
\[
R_k(n):=\frac{\binom{n-1}{k}}{\binom{n-k}{k}}
\le 2\left(1-\frac1{\binom{n-k}{k}}\right).
\]
The left side strictly decreases because
\[
R_k(n+1)/R_k(n)
=\frac{n(n+1-2k)}{(n-k)(n+1-k)}<1,
\]
the denominator exceeding the numerator by \(k(k-1)\). The right side strictly increases. Thus the crossing is unique, and for \(n\ge f_E(k)\) the edge scramble has order \(h\). Combining \(h\le\operatorname{sn}\le\operatorname{gon}\le h\) proves equality in that range.

## 8. Independent asymptotic reconstruction

Put \(n=ck^2+ak+O(1)\) and
\[
x_i=\frac{k-1}{n-k-i},\qquad
R_k(n)=\prod_{i=0}^{k-1}(1+x_i).
\]
Uniformly for \(0\le i<k\),
\[
x_i=\frac1{ck}\left(1-\frac1k-\frac{a-1-i/k}{ck}+O(k^{-2})\right).
\]
Summing and expanding \(\log(1+x_i)\) gives
\[
\log R_k(n)
=\frac1c-\frac{c+a-1}{c^2k}+O(k^{-2}).
\]
At the crossing, the logarithm of the right side is \(\log2+o(k^{-2})\), since \(\binom{n-k}{k}\) grows superpolynomially in the \(n\asymp k^2\) window. Matching the constant and \(1/k\) terms yields
\[
c=1/\log2,\qquad a=1-1/\log2.
\]
Finally,
\[
\frac{d}{dn}\log R_k(n)
=-\sum_{i=0}^{k-1}
\frac{k-1}{(n-1-i)(n-k-i)}
=-\frac1{c^2k^2}+O(k^{-3}).
\]
Evaluating at \(n_0=ck^2+ak\), the residual is \(O(k^{-2})\); the derivative has magnitude bounded below by a positive constant times \(k^{-2}\) in any bounded window around \(n_0\). Monotonicity therefore places the unique crossing within \(O(1)\) of \(n_0\). This justifies
\[
f_E(k)=\frac{k^2}{\log2}
+\left(1-\frac1{\log2}\right)k+O(1).
\]
The argument is sound; spelling out the bounded-window bracketing would make the final \(O(1)\) step more transparent.

## 9. Reproducible finite checks

I independently ran exact-integer checks for \(2\le k\le150\) and \(2k+1\le n\le2k+200\). They verified the displayed \(s=k+1\) spectral endpoint inequality, the triangle-free \(s=k\) endpoint inequality, the \(n\ge3k\), \(s=3\) spectral estimate, and the defining crossing plus failure at the preceding integer. The first threshold values agree with the manuscript:
\[
6,12,22,34,50,68,89,113,140,170,203,239,277,319.
\]
A compact replay script is stored alongside this review. These checks do not prove the all-parameter theorem; the analytic inequalities above do.

## 10. Literature and novelty boundary

The v2 source explicitly states Conjecture 5.3 as \(\lambda_2\)-optimality with egg-cut \(2(d-1)\), and Question 6.1 separately asks for both equality above an optimal threshold and strict inequality below it. The reviewed candidate proves the former sufficient range for the edge-scramble threshold but does not itself prove the latter clause.

Separate repository candidates now give strict-below results: a fixed-gap witness proves \(\operatorname{sn}(KG(2k+2,k))<\binom{2k+1}{k}\) for every \(k\ge3\), and the exact \(k=3\) dossier proves strictness at \(n=7,8\), \(\operatorname{sn}(KG(8,3))=34\), and \(\operatorname{sn}=\operatorname{gon}=56\) for all \(n\ge9\). I independently checked the fixed-gap component structure and reran the exact component-selection recurrence: it excludes 23 vertices with component cap 4 in KG(8,3) (298 seed components, 231003 states) and 29 vertices with cap 3 in KG(9,3) (38 seed components, 21277 states). The recurrence is exhaustive by choosing a maximum-degree vertex and branching on omission or selection of its entire connected component. These are separate candidate partial results, not claims of the reviewed lambda-2 manuscript; their full independent-review and external-priority gates remain open.

Balbuena–Marcote (2019), Theorem 2.2, establish \(\lambda_p\)-connectivity and \(\lambda_p\le\xi_p\) in a broad range that includes \(p=2\) for \(n>2k\); here \(\xi_2=2(d-1)\). Their Theorem 2.5 computes all \(\lambda_p\) for \(K(n,2)\), so the \(k=2\) case is prior work. They do not provide the matching lower bound for general \(k\ge3\). The candidate's all-\(k\) lower bound is therefore not a rediscovery of their stated general upper bound, but the k=2 slice should be explicitly credited as known.

The current arXiv index lists v3 dated 2026-11-13 (updated 2026-11-17) and its abstract still mentions a conjecturally stricter polynomial threshold using the uniform edge scramble. I attempted the official v3 HTML and PDF endpoints, the export.arxiv PDF endpoint, ar5iv, and arxiv-vanity; the official endpoints returned cache misses and the mirrors were inaccessible or only exposed v2. The accessible v2 full text confirms the exact Conjecture 5.3 and Question 6.1 wording (Sections 5.2 and 6). Because the v3 full text was not available, I cannot certify that v3 retained the same conjecture wording or that no v3 revision already proves an overlapping result. **Leave v3 novelty/priority unresolved.**

## 11. Final disposition

**ACCEPT** the mathematical proof of \(\lambda_2(KG(n,k))=2(d-1)\), the exact uniform-edge-scramble order, and the edge-scramble saturation threshold/asymptotic, with the minor exposition request to cite or prove the full-rank inclusion-matrix fact used to ensure \(\theta_2\) occurs. The current manuscript's explicit warning about the strict-below direction is correct. It would be invalid to infer \(\operatorname{sn}<h\) from a single scramble of order below \(h\); scramble number is a maximum. The separate fixed-gap and exact-k=3 candidate results above use upper bounds on every scramble or exact hitting/egg-cut certificates, rather than that invalid inference. Do not mark the entire strict-below question solved: intermediate ranges for general k remain open, and these new partial results still require their own persistent-identity review and source assessment.

This is not an ACCEPT of a solution to all of Question 6.1, and it does not authorize a verified original-problem count change. Keep the candidate classification and count unchanged until the v3 source/priority gate and the repository's full two-review requirements are satisfied.
