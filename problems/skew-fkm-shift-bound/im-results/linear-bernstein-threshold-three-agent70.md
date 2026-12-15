# Three-linear sharp threshold by hypergeometric prefactor cancellation

Agent 70, 2026-12-15. **Author proof; independent review and external priority pending.** Further strengthening of the [four-linear Bernstein theorem](linear-bernstein-threshold-four-agent70.md), using its root interlacing, signs, exact constant cancellation and integer conductor. No additional original-problem count.

## Theorem

For the four-run shape \(\sigma=(r+c,c+1,1^{s-1})/(c)\), \(S=\min(r,s),R=\max(r,s)\), the exact real and original-normalization integer cap is \(K=R-1+\mathbf1_{r=s,c\ {\rm even}}\) whenever \(c\ge5\) and \(S\ge3(c+2)\). The previously established all-order results for c=1,2,3,4 cover the small middle lengths at this threshold. Thus \(S\ge3(c+2)\) suffices for arbitrary middle length. The new proof below concerns c>=5.

Use the notation and exact identities of the previous two manuscripts. Set \(x=c/S\le1/3,\ K\ge S-1\ge3c+5\), \(h=2(K-c)/c\ge4\), \(b=K/(S-1)\). Retain the residue mixed-radix construction but move the dividing line: choose u=2 zero shifts at \(1\le k<S/3\), and the maximal even u at \(k\ge S/3\), i.e. u=c+1 for odd c and u=c for even c. Use all K shifts at k=0. Let f be the integral residual. We prove \(f(0)>0\) and \([z^j]{\cal B}f\ge CG_j/128\) for j>=1. The endpoint conductor then applies unchanged.

## 1. Hook and polynomial correction

Strict Vandermonde interlacing and the geometric mean estimate from the four-linear proof give
\[
 [z^j]{\cal B}U_c\ge v_c(1-c/K)G_j\ge G_j/2,\qquad
 G_j\ge (K/c)\binom{c-1}{j-1}h^{j-1}\ge1.
\]
At j=1, the stronger bound is \(v_cG_1-cv_0\ge(3/4-c/3^{c+1})G_1\ge(3/4-5/729)G_1\).

At odd j the \(-\beta s/n\) term helps. At even j>=2 its loss relative to \(G_j\) is at most \((1+x/2)c/(jK)h^{-(j-1)}\le7/144\). At j=1 the W term has relative loss at most \(x(1+c/K)\le4/9\). At j>=2 the previous majorant gives
\[
 x(1+1/K+c/[j(S-1)])(b/h)^{j-1},
\]
where \(b/h\le1/4,\ K\ge20\). Thus the W cost is at most \(1/9\) for j>=2, or \(1/36\) for j>=3, using \((1/3)(21/20+1/6)(1/4)<1/9\).

## 2. First-coordinate pole cost is O(1/S), not O(c/S)

Put \(\gamma=\prod_{i=1}^{c-1}(r+i)/(n+i)\), \(\theta=S/(n+c)\), and \(D_k=H_k/(Ck)\), \(D=\sum_{k\ge1}D_k\). Then
\[
 \gamma\le(1-\theta)^{c-1},\quad
 D\le2\theta(1-\theta)^{c-1},\quad D\le1/c.
\]
These follow from \(rs/n\le S\), \(l^2/(l-1)\le2l\), and the previous geometric maximum bound. All chosen u>=2 at positive poles. The exact j=1 forward coefficient is \(D_k(c+1+d/k)=D_k(c+K/k)\), \(d=K-k\). Thus their total relative cost is
\[
 \frac{c^2D}{K}+c\sum_{k\ge1}D_k/k.
\]
The second term is at most \(4c\gamma/(n+c)\le2/S\). For the first, \((n+c)/K\le(2+x)R/(R-1)\), hence
\[
 c^2D/K\le (2/S)(2+x)R/(R-1)\,c^2\theta^2(1-\theta)^{c-1}\le4/S.
\]
Indeed the prefactor excluding \(1/S\) and the maximum expression is at most 5 for R>=21 and x<=1/3. The maximum over theta is at \(2/(c+1)\), and \(c^2\theta^2(1-\theta)^{c-1}\le4/5\): for \(m=c-1\ge4\), \((1+2/m)^m\ge1+2+2(m-1)/m+(4/3)(m-1)(m-2)/m^2\ge5\). The j=1 total cost is therefore at most \(6/S\le2/7\).

## 3. Large positive poles

The signed formulas from the four-linear proof show that for j>=2 the only costly coordinates of the large poles are odd j and the even top degree. For odd j>=3 their forward relative cost is at most
\[
 D\frac{3c^2(c+1)}{S j(c+1-j)}
       \left(\frac{3Kc}{2S(K-c)}\right)^{j-1}.
\]
The base is <=3/4, using \(K\ge3c\) and \(x\le1/3\). For \(3\le j\le c-2\), \(j(c+1-j)\ge3(c-2)\) and \(D\le1/c\), so the bound is at most \((1/3)(5/3)(3/4)^2=5/16\). Otherwise j>=c-1, and odd j>=5, so the bound is at most \((3/4)^4=81/256\), using \(j(c+1-j)\ge c\) and \(3(c+1)/S\le1\). This handles the whole odd range. The even top degree c>=6 has reverse relative cost at most \(h^{-(c-1)}\le1/1024\), as before.

## 4. Small-pole exponential cancellation

For \(1\le k<S/3\), \(d=K-k>0\). The factor which appeared exponentially growing in the earlier reverse division is canceled by the residue prefactor:
\[
 (1-\theta)(1+k/d)\le1.
\]
In fact this is equivalent to \(k(n+c)\le KS\), which holds because \(k<S/3\) and \(n+c\le R+S+c\le(7/3)R\le3K\) for R>=21. Consequently \(\gamma(1+k/d)^{c-j}\le1\) for every j>=2. Using the reverse formula and the binomial tail inequality of the preceding proof,
\[
 \sum_{\rm small}\frac{|T_{k,j}|}{G_j}
 \le\frac{c^2(c+1)}{Kj(j+1)h^{j-1}}\sum_{\rm small}
          \frac{(k+1)^2}{(n+c)d}p_{k+1}.
\]
Here \(k+1\le S/3+1,\ d\ge2S/3-1,\ n+c\ge2S\), so the probability factor apart from p is at most
\[
 \frac{(S/3+1)^2}{2S(2S/3-1)}\le1/8
\]
for S>=21 (equivalent to \(2S^2-33S-36\ge0\)). The prefactor is at most \(c(c+1)/72\) for j>=2.

The hypergeometric law of L and factorial moment bound for Y=S-L also give \(E2^Y\le(3/2)^S\): expand \(2^Y=\sum_h\binom Yh\) and use \(E\binom Yh\le\binom Sh 2^{-h}\). Hence
\[
 \Pr(L\le S/3+1)\le2((3/4)2^{1/3})^S
                 \le2(27/32)^{c+2}.
\]
The small-pole relative cost is at most \(c(c+1)(27/32)^{c+2}/288\le11/144\). To see the scalar bound, the successive ratio of \(c(c+1)(27/32)^{c+2}\) is \(27(c+2)/(32c)\), so its maximum is at c=11, where \(132(27/32)^{13}<22\) follows from \((27/32)^5<1/2\) and \((27/32)^3<2/3\). For odd j>=3 these main coefficients are negative and help; this loss applies only to even coordinates.

## 5. Finish

Zero-pole and digit costs are bounded by \((2^{c+2}+(c+1)S)/2^S\le2^{1-S/2}<1/512\). The resulting lower margins relative to \(G_j\) are
\[
\begin{array}{ll}
 j=1:&3/4-5/729-4/9-2/7-1/512>1/128,\\
 j\ge3\text{ odd}:&1/2-1/36-81/256-1/512>1/128,\\
 j\ge2\text{ even}:&1/2-7/144-1/9-11/144-1/1024-1/512>1/128.
\end{array}
\]
The exact constant cancellation of Section 4 in the four-linear proof is independent of the positive-pole dividing line and gives \(f(0)/C>1/\binom{s+c}c-(c+1)(S+2)/B>0\) already for \(S\ge2(c+2)\). Thus \(f(0)>0\), and the normalized higher transformed coordinates are at least \(B/128>c(c+1)/2\). The integer endpoint conductor and sharp lower bound from the earlier proof apply.

Combined with A34's separate near-chain theorem at \(R\ge12(S+c)^2\), the aspect-ratio-independent sufficient bound becomes \(R\ge12(4c+6)^2\), conditional on that separate result. The important new estimates are the first-coordinate O(1/S) pole loss and cancellation of the reverse-division exponential factor by the residue prefactor. They may also be useful for other skew-core families. Exact replay: [constructor](../sims/bernstein_four_run70.py).
