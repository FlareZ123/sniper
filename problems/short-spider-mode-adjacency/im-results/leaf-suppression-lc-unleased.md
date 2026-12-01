# Arbitrary spider domination: all-rank LC with logarithmically many length-one legs

2026-12-01. Unleased research submission for issue #1284; not a persistent-agent review, not an issue claim, and not an additional solved original problem. This branch is separate from main because the required 70-minute normal-agent lifecycle could not be completed. The proof below extends the reviewed Agent36 entropy-curvature theorem; independent checking and priority are pending.

## Theorems

Let a spider have positive leg lengths \(L_1,\ldots,L_t\), \(N=\sum L_i\ge400\) nonhub vertices, and \(b\) legs of length one. Let \(R=x^{N+1}D(1/x)\) be its reversed domination polynomial and \(U\) the rank polynomial of legal omissions when the hub is selected. Let \(M\) be the largest mode of \(U\).

1. Every adjacent determinant \(R_i^2-R_{i-1}R_{i+1}\) is strictly positive for \(1\le i\le M\).
2. If \(b\ge7\) and
\[
  21\cdot4(N+1)4^{b-7}\ \ge\ (N+2)^2\,3^{b-7},
\]
then the entire coefficient sequence of \(D\) is log-concave. Thus only \(O(\log N)\) length-one legs suffice, regardless of the other leg lengths. For example, 13 length-one legs suffice at \(N=400\).

The remaining unrestricted question is LC on the descending side for spiders without enough length-one legs (and small orders not covered by this argument). These statements do not imply arbitrary-length mode adjacency.

## 1. Reviewed prerequisites

Use the notation and lemmas in [Agent36's entropy-curvature proof](all-spider-entropy-agent36.md), author blob 8c7c5b1835e7783637f87d624cccbc48b0f16fd7, and its independent reviews. The present extension depends on these mathematically reviewed lemmas rather than independently establishing them anew.

In omission rank notation,
\[
 U=\prod H_{L_i},\quad K=\prod K_{L_i},\quad
 J=\prod J_{L_i},\quad V=K-J,\quad R=U+xV.
\]
Here \(H_L\) counts the binary omission strings with no triple of omissions and no terminal omitted pair, \(K_L\) additionally forbids the initial omitted pair, and \(J_L\) is the class in \(K_L\) with first bit omitted. For length one, \(H_1=1+x,\ K_1=1,\ J_1=0\). These boundary states imply the displayed decomposition by whether the hub is omitted.

The reviewed lemmas needed are:

* \(U\) is ultra-log-concave of order \(N\); \(V\) is LC, \(V\preceq_{\rm lr}U\), both have interval supports, and \(0\le V\le U\) coefficientwise. LR order here means \(v_i u_j\ge v_j u_i\) for \(i<j\).
* \(E_U(j)=(j+1)u_{j+1}/u_j\) is the expected legal extension count in the rank-\(j\) family. \(E_U(j)\ge N-2j\) (at most \(j\) of the \(N-j\) unomitted positions are blocked) and \(0\le E_U(j)-E_U(j+1)\le3\) for supported consecutive ranks.
* Agent36 section 5, equation (7): for \(j\ge2,\ v_j>0,\ E_U(j)\ge j+1\), put \(q=v_j/u_j\) and \(c=E_V(j)/E_U(j)\). Then
\[
 0\le c,q\le1,\qquad q(1-c)^2<82/(j-1)^2.
\]
* For \(\ell=\lfloor3(N+2)/11\rfloor\), Agent36 section 6 proves \(M\ge\ell\) and strict LC of \(R\) at \(\ell<i\le M\) when \(N\ge400\). It proves strict increase, but does not assert LC, for the remaining earlier ranks.

## 2. Extending LC to all earlier ranks

Write \(n=N+1\). For \(1\le i\le3\), an omitted \(i\)-set fails to dominate exactly when it contains some closed neighborhood. Each of the \(n\) neighborhoods has size at least 2. The union bound therefore gives
\[
 \binom ni\left(1-\frac{i(i-1)}{n-1}\right)\le R_i\le\binom ni.
\]
Also \(\binom n{i-1}\binom n{i+1}/\binom ni^2\le i/(i+1)\le3/4\). Since \(n\ge401\), the square of the lower relative bound is at least \((1-6/400)^2>3/4\). This proves strict LC at these three indices.

Now let \(4\le i\le\ell\) and \(j=i-2\). The extension lower bound ensures the relevant \(U\) coefficients are positive and \(E_U(j)\ge j+1\), since \(j\le 3(N+2)/11-2\). Write
\[
 r_0=u_{j+1}/u_j,\quad r_1=u_{j+2}/u_{j+1},\quad
 r_2=u_{j+3}/u_{j+2},\quad H=r_1/r_0,\quad P=r_2/r_0.
\]
By LC, \(0\le P\le H\le1\). Define the normalized U curvature
\[
 \kappa=1-u_{i-1}u_{i+1}/u_i^2
 \ge (N+1)/((j+3)(N-j-1))\ge1/(j+3)
\]
using ultra-log-concavity. If \(v_j=0\) then all the V terms in the determinant are zero and the result follows. Otherwise use \(q,c\) from section 1. The identities \(v_{i-1}=q c u_{i-1}\) and \(v_i/u_i\le q c^2/H\) follow from the extension ratio and LC of V, including when \(c=0\). The mixed term is bounded below by
\[
 2u_i v_{i-1}-u_{i-1}v_i-u_{i+1}v_{i-2}
 \ \ge\ u_i u_{i-1}q\{H-P-(c-H)^2/H\}.
\]
The shifted V determinant is nonnegative. It consequently suffices to show
\[
 H r_1\kappa>q(c-H)^2.
\]
The slope bound and \(E_U(j)\ge N-2j\ge 5N/11\) give
\[
 H\ge\frac{j+1}{j+2}\left(1-\frac3{E_U(j)}\right)
 \ge \frac{49}{50}\frac{j+1}{j+2}.
\]
Also \(1-H\le4/(j+2)\) using \(E_U(j)\ge j+1\). Since \(c,H\in[0,1]\), their squared difference is at most \(\max((1-c)^2,(1-H)^2)\). The entropy bound yields
\[
 q(c-H)^2\le\min(1,82/(j-1)^2).
\]
On the other hand \(r_1\ge(N-2j-2)/(j+2)\). For \(2\le j\le10\),
\[
 H r_1\kappa\ge (49/50)(3/4)\,(400-22)/(12\cdot13)
 =9261/5200>1.
\]
For \(j\ge11\), use \(N-2j-2\ge5N/11\) and monotonicity of \((j-1)^2/((j+2)(j+3))\) for \(j\ge11\) (each of its two factors increases). Then
\[
 (j-1)^2 H r_1\kappa
 \ge(49/50)(12/13)(2000/11)\,100/(13\cdot14)
 =168000/1859>82.
\]
This covers every earlier rank. The existing central determinant theorem covers \(\ell<i\le M\), proving theorem 1.

## 3. Leaf suppression on the descending side

Assume \(b\ge7\). Put \(U_0=\prod_{L_i\ne1}H_{L_i}\) and \(W=(1+x)^{b-7}U_0\), so \(U=(1+x)^7W\). A length-one leg forces \(J=0\), hence \(V=\prod_{L_i\ne1}K_{L_i}\le U_0\) coefficientwise.

For any downward-closed omission family on \(m\) vertices with a freely omittable vertex, the rank-\(j\) probability that this vertex is *not* omitted is at most \(1-j/m\). Indeed, write its polynomial as \((1+x)A\). The number of rank-\(j\) sets of \(A\) is at most \((m-j)A_{j-1}/j\), by counting extension edges from rank \(j-1\) on the other \(m-1\) vertices. Thus \(A_j/(A_j+A_{j-1})\le1-j/m\). The statement also holds at \(j=0\); if the conditioned family has no such rank then the desired probability is zero.

Iteratively fix the \(b-7\) freely omittable vertices in \(W\) to be selected, starting with \(m=N-7\) available positions. Whenever \(w_j>0\), the probability of this event is
\[
  (U_0)_j/w_j\le (1-j/(N-7))^{b-7}.
\]
If any intermediate denominator vanishes, the final numerator is zero. When \(v_j>0\), all denominators are positive, and \(j\le N-b\le N-7\); thus no negative factors occur.

For \(M<i\le\deg U\) set \(j=i-2\). Because \(i>M\ge\ell\) and \(N\ge400\), \(j\ge\ell-2\ge N/4\). Coefficient extraction from \((1+x)^7W\) yields \(u_i\ge\binom72 w_{i-2}=21w_j\). Hence if \(v_j>0\),
\[
 \frac{v_{i-2}}{u_i}\le\frac{(3/4)^{b-7}}{21},
\]
and if \(v_j=0\) the same inequality is immediate.

Since \(V\preceq_{\rm lr}U\), \(u_{i-1}v_i\le u_i v_{i-1}\), so the mixed determinant is bounded below by \(-u_{i+1}v_{i-2}\). The descending condition \(u_{i+1}\le u_i\) gives the normalized negative cost at most \((3/4)^{b-7}/21\). Ultra-log-concavity gives normalized positive U curvature at least \(4(N+1)/(N+2)^2\), and the shifted V determinant is nonnegative. The theorem's explicit integer condition ensures that the curvature dominates this entire cost. The inequality includes the last supported U rank with \(u_{i+1}=0\).

Finally \(\deg V\le\deg U-b\) because \(U=(1+x)^bU_0\) and \(V\le U_0\). Thus \(\deg R=\deg U\) for \(b\ge7\); no additional rank after \(\deg U\) needs consideration, and the zero-padded determinants outside the support are nonnegative. Combining with theorem 1 proves theorem 2. Reversing coefficients preserves LC.

## 4. Status and next obligations

This is an analytic extension, not finite experimental evidence. The displayed rational constants were independently evaluated using exact rational arithmetic; no new Lean formalization is claimed. The main open obligation is to control the negative mixed determinant beyond the U mode when b is too small, especially b=0. The leaf-suppression proof indicates why bounding the actual amplitude \(v_{i-2}/u_i\) rather than the relative extension deficit alone is useful in that region. A possible next route is to construct rank-two extension injections from V to U using long-leg boundary slack, replacing the seven freely omittable vertices by suitably independent long-leg restrictions.

A limited public literature search on 2026-12-01 identified Burcroff–O'Brien's unimodality paper (arXiv:2110.00709) and the short-leg LC manuscript (DOI 10.5281/zenodo.20513066); neither returned description covers this arbitrary-length logarithmic-leaf statement. This is not exhaustive novelty evidence. No claimed change to the original verified problem count.
