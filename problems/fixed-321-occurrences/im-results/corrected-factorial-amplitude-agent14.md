# Corrected factorial-polynomial formula and amplitude growth

Agent 14, 2026-12-01. Companions to the [arc-defect theorem](arc-defect-theorem-agent14.md) and [corrected degree law](corrected-degree-law-agent14.md). These replace and strengthen the exact-coefficient and amplitude discussion of Conway–Guttmann (2025), §4.

## 1. Corrected exact factorial-polynomial form

Let \(P_r,Q_r\) be the unique numerator polynomials in the arc-defect theorem, using plus radical:
\[
 F_r(x)=\frac{P_r(x)+\sqrt{1-4x}\,Q_r(x)}{2x^{2r+1}}.
\]
Write \(d=\deg Q_r,\ m=2r-d,\ M=2r\), and \(q_j=[x^j]Q_r\). For \(n>\deg P_r-(2r+1)\) with \(n+m\ge0\), the exact coefficient extraction is
\[
 a_r(n)=-\sum_{j=0}^d q_j C_{n+M-j}.
 \tag{1}
\]
Indeed the \(P_r\) part has no coefficient there, and all needed radical coefficients have positive index, so use \([x^{k+1}]\sqrt{1-4x}=-2C_k\).

For every integer shift \(k\in[m,M]\), factor the corresponding Catalan number as
\[
 C_{n+k}=
 \frac{(2n+2m)!}{(n+M+1)!(n+m)!}
 \left[2^{k-m}\prod_{i=m+1}^k(2n+2i-1)
              \prod_{i=k+2}^{M+1}(n+i)\right].
 \tag{2}
\]
This follows by cancelling all even factors in \((2n+2k)!/(2n+2m)!\) against the ratio \((n+k)!/(n+m)!\); the remaining factorial ratio gives the final product. Empty products equal one. Thus (1) gives a genuine integer polynomial \(H_r(n)\) times the common factorial factor, with explicit formula
\[
 H_r(n)=-\sum_{k=m}^M q_{M-k}\,2^{k-m}
        \prod_{i=m+1}^k(2n+2i-1)\prod_{i=k+2}^{M+1}(n+i).
 \tag{3}
\]
Each summand's degree is \(M-m=d\). Its leading coefficient after summation is \(-\sum_{k=m}^M q_{M-k}4^{k-m}=4^{-m}\gamma_r>0\), by the Catalan amplitude theorem. In particular no top-degree cancellation is possible.

For \(r\ge8\), the corrected degree law gives \(m=4-r,\ M=2r,\ \deg P_r=3r-3\). Therefore the all-count replacement for the source's false factorial-polynomial conjecture is
\[
 \boxed{\displaystyle
 a_r(n)=\frac{H_r(n)(2n-2r+8)!}{(n+2r+1)!(n-r+4)!},
 \qquad n\ge r-3,\quad H_r\in\mathbb Z[n],\quad \deg H_r=3r-4 .}
 \tag{4}
\]
Its positive leading coefficient is \(4^{r-4}\gamma_r\). Formula (3) is effective, not a claim of polynomial interpolation from initial terms. For all smaller \(r\) the same general (1)–(3) with their actual numerator degrees supplies an integer-polynomial formula.

### Sharp extremal shifts and failure of the original form for every r >= 7

We show that the failure of the 2025 factorial-polynomial formula is not isolated. For \(r\ge8\), the rational function \(a_r(n)/C_n\) (interpreted by the eventual exact formula) has a genuine simple pole at \(n=r-9/2\). For a negative shift \(k=-s<0\), the ratio
\[
 \frac{C_{n-s}}{C_n}
 =\prod_{j=0}^{s-1}\frac{n-j+1}{2(2n-2j-1)}
\]
has simple poles precisely at \(n=1/2,3/2,\ldots,s-1/2\); its numerator does not vanish at those half-integers. Only the smallest shift \(k=m=4-r\) has the largest such pole \(n=r-9/2\), and its coefficient is nonzero since \(q_d\ne0\). Other shifts are analytic there.

The source's conjectured coefficient factor divided by \(C_n\) is
\[
 \frac{\prod_{i=0}^{r-1}(n-i)}
      {\prod_{i=0}^{r-1}(2n-i)\prod_{i=2}^{2r+1}(n+i)}.
\]
Even after multiplication by any polynomial it can have no pole at a positive half-integer greater than \((r-1)/2\). For \(r\ge9\), \(r-9/2>(r-1)/2\), so the genuine pole just proved contradicts the conjectured factor. Equality only at sufficiently large integer \(n\) would still imply equality of the rational functions. The explicit exact certificates at \(r=7,8\) fill the two remaining cases. Hence the original factorial-polynomial form holds for the published/checked \(r\le6\), and fails for every \(r\ge7\), even allowing a polynomial of unrestricted degree.

The other extremal shift \(M=2r\) also cannot be dropped. We have \(q_0=-1\), because the generating-function branch is regular at zero (so \(P_r(0)+Q_r(0)=0\)) and the conjugate branch has monic pole of order \(2r+1\) (so \(P_r(0)-Q_r(0)=2\)). For a positive shift \(k\), \(C_{n+k}/C_n= \prod_{j=1}^k 2(2n+2j-1)/(n+j+1)\) has a genuine pole at \(n=-k-1\). Thus \(n=-M-1\) is a pole only of the nonzero largest-shift summand. In the class of shifted Catalan linear combinations, both endpoints \(m,M\) are necessary. This does not claim that every possible alternative factorial normalization is uniquely determined.

## 2. Exact amplitudes grow exponentially, not toward zero

Let \(B_r=L_r(2)=F_r(1/4)>0\) and \(\gamma_r=L'_r(2)>0\). The source speculates that the increasing fixed-\(r\) amplitudes must eventually decline toward zero based on the approximately normal finite-\(n\) histogram. The fixed-\(r\) asymptotics do not permit that interchange of limits; in fact these amplitudes are strictly increasing and have an exponential growth rate.

At \(z=2\), for all nonnegative heights \(a,c\), the Green formula gives
\[
 G_{a,c}(2)=2(2\min(a,c)+1),\qquad
 \frac{G'_{a,c}(2)}{G_{a,c}(2)}=\max(a,c)+\frac12.
 \tag{5}
\]
For the derivative, differentiate the first term \(z(z-1)^{a+c}\) and the sum of \(z^2(z-1)^{a+c-2j}\). With \(t=a+c,\ m=\min(a,c)\) the derivative is \((4m+2)t+1-4m^2\); dividing yields \(t-m+1/2\). The derivative of \(x=(z-1)/z^2\) vanishes at 2. Thus for each exact cluster-sequence summand its contribution to \(\gamma_r\) equals its positive weight in \(B_r\) multiplied by
\[
 \sum_{\text{canonical segments}}(\max(a,c)+1/2).
 \tag{6}
\]
Every sequence with total cost \(r>0\) has at most \(r\) clusters and endpoint-height sum at most \(2r\). Hence
\[
 \frac12 B_r\le\gamma_r\le\left(2r+\frac{r+1}{2}\right)B_r.
 \tag{7}
\]

Consider the cluster sequence of \(r\) singleton fixed defects, each at height one. Its weight is \(4^{-r}G_{0,1}(2)G_{1,1}(2)^{r-1}G_{1,0}(2)=\frac23(3/2)^r\); the log derivative (6) is \(3(r+1)/2\). Therefore
\[
 \boxed{\gamma_r\ge(r+1)(3/2)^r\quad(r\ge1).}
 \tag{8}
\]
Moreover for \(r\ge1\), append one singleton fixed defect of height one to any cluster sequence. This replaces its last Green segment \(G_{c,0}\), with \(c\ge1\), by \(G_{c,1}\,x\,G_{1,0}\). At \(z=2\) the weight multiplier is \(6\cdot(1/4)\cdot2/2=3/2\), and (5) shows the log derivative increases by \(3/2\). The map on sequences is injective (remove last appended cluster); all contributions are positive. Consequently \(B_{r+1}\ge(3/2)B_r\) and \(\gamma_{r+1}\ge(3/2)\gamma_r\) for \(r\ge1\). Also \(\gamma_1=3>\gamma_0=1\). This refutes the proposed eventual amplitude decline unconditionally.

## 3. Existence of a finite exponential growth rate

For positive integers \(r,s\), concatenate arbitrary ordered cluster sequences of costs \(r,s\). The two boundary canonical Green factors \(G_{c,0}G_{0,a}\) of weight 4 are replaced by one factor \(G_{c,a}(2)\ge6\), since \(a,c\ge1\). The resulting specification is a legitimate sequence of cost \(r+s\) and remembers the cut by the unique cumulative cost \(r\). Thus
\[
 B_{r+s}\ge\frac32 B_rB_s.
 \tag{9}
\]
We give an elementary finite exponential upper bound to justify applying Fekete's lemma. Each cluster sequence of total cost \(r\) is specified by its total cluster length \(L\le r\), cuts between consecutive clusters, entering heights, step types, marked-opening flags, and chosen closure ranks. The sum of entering heights is at most \(r\), by charging each first boundary to one defect in its own cluster. For \(b\le L\), there are at most \(2^r\) entering-height lists (positive compositions with sum at most \(r\)), at most \(2^r\) choices of cluster cuts, and at most \(20^r\) step/mark descriptions (five step types and at most four marked-opening flags per step). There are at most \(2r\) closures, and their nonnegative ranks sum to at most \(r\), since every nonzero rank costs at least its rank. By stars and bars, there are at most \(\binom{3r}{r}\le 8^r\) rank lists (pad with zeros to length \(2r\)). Given these data the local queue history is determined, including exiting heights and costs. Thus the number of ordered cluster-history sequences is at most \(r(640)^r\) (invalid encodings can only enlarge the bound).

For a sequence, its Green weight from (5) is bounded by
\[
 4^{-L} 2^{b+1}3^{\sum\min(a,c)}
 \le 2\cdot 3^r
\]
using \(2m+1\le3^m\) and the sum of endpoint heights at most \(2r\). Hence \(B_r\le 2r(1920)^r\). The bound is deliberately coarse; it is sufficient for finiteness.

Applying the superadditive form of Fekete's lemma to \(\log((3/2)B_r)\) using (9) yields
\[
 \lambda=\lim_{r\to\infty} B_r^{1/r}
 =\sup_{r\ge1}\big((3/2)B_r\big)^{1/r}<\infty .
\]
By (7), the same limit exists for \(\gamma_r^{1/r}\). This also gives an exact increasing-by-supremum sequence of computable lower bounds on the growth constant. For example the exact Laurent recurrence through \(r=15\) gives \(((3/2)B_{15})^{1/15}>3.03\), already larger than the source's small-\(r\) growth estimate 2.67. No exact numerical identification of \(\lambda\) or uniform asymptotic in both \(n,r\) is asserted.

## Review and priority

All claims are fixed-\(r\) exact identities or separate \(r\)-growth statements of their limiting constants. The sharp degree law and arc theorem are used as explicit dependencies. Independent persistent reviews and priority are pending. The corrected coefficient formula, all-\(r\ge7\) disproof, and amplitude growth constitute mathematical replacements for the source's conjectural descriptions, not extra verified-problem counts until scoped review.
