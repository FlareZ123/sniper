# Half-middle sharp four-run cap: uniform S >= c/2

Agent 70, 2026-12-15. **Author proof, independent review and external priority pending.** This strengthens the [diagonal theorem](critical-balanced-bernstein-agent70.md) by permitting the shorter arm to be half the middle length, even when the longer arm is only two cells above the middle height. No additional original-problem count.

## Theorem

For the four-run skew ribbon \(\sigma=(r+c,c+1,1^{s-1})/(c)\), let \(S=\min(r,s)\), \(R=\max(r,s)\). If \(c\ge8192,\ S\ge c/2,\ R\ge c+2\), then the exact sharp real and original-normalization INTEGER shift cap is
\[
 K=R-1+\mathbf1_{r=s,\;c\text{ even}}.
\]
Together with the preceding diagonal theorem this covers all \(S\ge c+1\) at \(c\ge8192\), and also the unbalanced region \(S\ge c/2,\ R\ge c+2\). The proof below treats only \(c/2\le S<c,\ R\ge c+2\), as the rest is already settled. Thus \(r\ne s,\ K=R-1\ge c+1\).

Use the notation of the [two-linear mixed-endpoint proof](linear-bernstein-threshold-two-agent70.md), including \(C=(r+s+1)_cB,\ B=\binom{r+s}S\), \(D_k,H_k,p_l,\beta,\gamma,U_c,W,G_j\). The same mixed endpoint orientations and integer floor/remainder transport apply, with no critical terminal pole because \(k\le S-1<K\). The conductor needs \(f(0)>0\) and a higher-coordinate reserve; we show
\[
 [z^j]{\cal B}f\ge CG_j/[200(c+1)]\quad(1\le j\le c).
 \tag{1}
\]

## 1. Constant reserve from a single W summand

Here is a simpler estimate than the earlier use of the positive residue-mean difference alone. The final summand in the W telescope gives
\[
 W(0)\ge w_{c-1}
 =\frac{sr}{(r+c-1)(r+c)(r+s+c)}\ge\frac{S}{12R^2}
\]
because \(c\le R\) and \(sr=RS\). Pair this with
\(B=\prod_{i=1}^{S}(R+i)/i\ge2^{S-2}(R/S)^2\); hence
\[
 BW(0)\ge 2^{S-2}/(12S)>(c+1)(S+2),
\]
using \(c\le2S,\ S\ge4096\) (the sufficient inequality \(2^S>288S^3\) follows at 4096 and by ratios). The exact mean cancellation \(D-\beta s/(r+s)>0\) follows as before, since
\(p_0+2p_1\le(2S+1)/2^{S-1}<1\). Every positive-pole ideal main numerator contains at least two t factors, so its regular constant is independent of orientation. Floor/remainder rounding changes this constant only by nonnegative regular digit equivalents, costing at most \((c+1)S/B\) in normalization by C. The ideal zero-pole word costs at most \(2(c+1)/B\) at zero. Thus \(f(0)>0\), with no asymptotic loss when R is much larger than S.

## 2. Uniform rounding and zero-pole bound

Retaining the factorial factor in the normalization is important here. The absolute higher-coordinate integer rounding cost from the mixed proof is at most \(S[(c+2)2^{c+1}+(c+1)]K^c/C\). Put \(x=R/S\ge1\). Since \(B\ge(1+x)^S\), \(C/K^c\ge B(1+1/x)^c\), and \(c\le2S\),
\[
 \frac{2^c K^c}{C}\le
 \left(\frac{(2x/(1+x))^2}{1+x}\right)^S
 =\left(\frac{4x^2}{(1+x)^3}\right)^S\le(16/27)^S.
\]
The maximum occurs at x=2, by differentiation or expansion of the cubic inequality. Consequently rounding costs at most \(10S^2(16/27)^S\), also as a relative cost against any \(G_j\ge1\).

For the ideal zero-pole word use its exact regular transform
\(H_0(1-(1-z)^{c+1})/(CKz)\). Since
\(G_j\ge (K/c)\binom{c-1}{j-1}\), its relative cost at \(j\ge1\) is at most
\[
 \frac{H_0}{CK}\frac{c^2(c+1)}{Kj(j+1)}
 \le S(c+1)/(2B).
\]
Here the G bound follows by the reciprocal pair expansion at K=c and monotonicity in K; \(H_0/C\le S/B\). Also \(B\ge\binom{2S}S\ge3^S\). Combining both costs gives
\[
 \text{rounding and zero-pole relative cost}\le12S^2(16/27)^S
 <1/[1000(c+1)].
 \tag{2}
\]
For the last inequality use \(16/27<2/3<2^{-1/2}\), \(c+1\le3S\), and \(36000S^3<2^{S/2}\) at \(S=4096\) and by successive ratios.

## 3. Shared hook and W estimates

The roots of \(U_c\) interlace in the closed intervals \([-(i),-(i-1)]\): the exact Vandermonde values give \(s-1\) strictly interlacing roots followed by roots at \(-s,-s-1,\ldots,-c\) if \(s\le c\), and strict interlacing throughout otherwise. Put \(\delta=K-c\ge1\). The refined root comparison still yields
\[
 [z^j]{\cal B}U_c/G_j\ge v_c\,\delta/(\delta+j),\qquad v_c=s/(s+c).
 \tag{3}
\]
For j=1 the stronger derivative comparison gives \(1-(c+1)2^{-S}\), since \(v_0=1/\binom{s+c}c\le2^{-S}\) (use the first \(\min(s,c)\) product factors), and \(\sum v_i=1\). The exact mean cancellation bounds the combined first-coordinate main-pole and beta loss by \(3/S\). The W first-coordinate loss is at most \(c(1+c/K)W(0)\), using \(W'(0)\ge0\).

For all \(r\le4c,\ s\ge c/2\), we have
\(\alpha_i,\gamma^{1/(c-1)}\le10/11\) (for \(\gamma\), bound each factor individually). Sharpen \(W(0)\) by splitting its exact telescope at \(i_0=\lceil19c/20\rceil\). The late sum is at most
\[
 \frac{r}{(r+i_0)(r+c)}\le
 \frac{1}{c(1+\sqrt{19/20})^2}\le\frac{10000}{38809c},
\]
where the first inequality follows by maximizing over r, or by AM-GM in \(r+(19/20)c^2/r\). The early sum is at most \((10/11)^{c/20-1}/c<1/(1000c)\), since \(r+i_0\ge c\) and \((11/10)^8>2\). Thus
\[
 W(0)\le13/(50c)\qquad(r\le4c).
 \tag{4}
\]
For \(r\ge4c\) use the old telescope \(W(0)\le1/(r+c)\le1/(5c)\).

For higher coordinates whenever \(r\le4c\), the beta and positive main-pole costs together are at most \(4(c+1)\gamma<1/[1000(c+1)]\). Indeed the ordinary odd-coordinate pole coefficient is \(D\binom{c+1}j\), with \(D\le2\gamma\), and the binomial ratio against \(G_j\) is at most \(c+1\). The even top coefficient is at most \(DK\), whose ratio against \(G_c\ge K/c\) is at most \(cD\); these are disjoint cases. The beta coefficient costs at most \(c\gamma\). Use \(\gamma\le(10/11)^{c-1}\), \((11/10)^8>2\) and ratios starting at 8192 for the final smallness estimate.

The first coordinate is now immediate in all cases: (4), or the long-r bound, gives W loss at most \(13/25\). The derivative hook estimate, mean cancellation, and (2) leave more than the reserve (1).

We record the paired-reference estimate to be used below. Let \(M=c-1,\ m=j-1\). If a scale \(b\ge1\) is chosen with normalized reference weights \(u_a=(K-a)/(ab)\), write \(E_m=e_m(u)/\binom M m\). In the cases where each reciprocal-index pair has product at least 1 and sum at least 2, the pair expansion gives \(E_m\ge1\); if additionally \(E_1\ge5\), it gives
\[
 E_m\ge1+4m(M-m)/(M-1).
 \tag{5}
\]
This follows by keeping at most one linear enhancement of the paired factors over \((1+z)^2\); nonnegative quadratic enhancements can be discarded. For low m it yields \(E_m\ge\max(5,1+2m)\). If also \(E_M\ge c-1\), Newton log-concavity implies \(E_m\ge c-1\) for high m, as in the near-diagonal proof. In particular for j>=2,
\[
 E_m/(j+1)\ge5/4\ (m\le M/2),\qquad
 E_m/(j+1)\ge9/10\ (m\ge\lfloor M/2\rfloor,\ E_M\ge c-1).
 \tag{6}
\]
When both low/high bounds are available, \(\delta\ge64\) also implies
\(E_m\delta/(\delta+j)>32/7\) by the earlier near-diagonal estimates.

Whenever the shifted factors of each W summand have normalized absolute z coefficients at most b, the W loss satisfies
\[
 \frac{|[z^j]{\cal B}(t-1)W|}{G_j}
 \le cW(0)(1+1/K+(c-j)b/(jK))/E_m.
 \tag{7}
\]
This follows by comparing \(W(0)(1+(K+1)z)(1+bz)^M\) with
\(G_j=(K/c)\binom M m b^m E_m\).

## 4. Long r, short s

Suppose \(r=R,\ s=S\). All shifted factors have normalized absolute z coefficients less than 1 since \(K=r-1\). Set \(b=1\). The reference weights dominate \((c+1-a)/a\), so (5),(6) and \(E_M\ge c\) hold. Also \(v_c\ge1/3\).

If \(r\le4c\), use (4),(7) and (6). In low degrees the W relative loss multiplied by \(j+1\) is at most \((13/50)(1+1/8192+1/2)(4/5)<1/3-1/100\). In high degrees it is at most \((13/50)(1+1/8192+2/c)(10/9)<1/3-1/100\). By (3), the hook contributes at least \(1/[3(j+1)]\), leaving \(1/[100(j+1)]\). Subtracting the beta/main-pole bound and (2) leaves (1).

If \(r\ge4c\), \(W(0)\le1/(5c)\) and \(K\ge4c-1\). For j>=2 (7) bounds W loss by \(1/(4E_m)\). The beta even-coordinate cost is at most \((1+c/(r+s))c/(jK E_m)<1/(5E_m)\). The main-pole relative cost is at most \((c+1)/(K E_m)<1/(3E_m)\) (odd: use \(D\le1/c\) and \(j(c+1-j)\ge c\); even top: use \(DK/G_c\le1/E_M\), improved to \(cD/E_M\le1/E_M\), as follows). For the even top, the sharper bound \(D_k k/d\le D_k S/(K-S+1)\) replaces DK, so its relative cost is at most
\(cD S/[K(K-S+1) E_M]<1/(3E_M)\).
Interior even main costs vanish. Thus total loss is below \((1/4+1/5+1/3)/E_m\le 47/300\), since \(E_m\ge5\). The hook lower (3) is at least \((1/3)(3c-1)/(4c-1)>6/25\). With (2) this gives (1).

## 5. Long s, short r: K >= 2c

Suppose \(s=R,\ r=S\). Then \(r\le c,\ s\ge c+2,\ cW(0)\le13/50\) by (4). If \(K\ge2c\), each summand's shifted normalized absolute coefficient at position h is at most \(K/(h+1)-1\), since \(r+h\ge h+1\) and even a negative coefficient has absolute value at most 1; unused positions also obey this bound. Therefore the elementary symmetric coefficients of the absolute W factor list are bounded by those of \(\{K/a-1:1\le a<c\}\). Moreover the sum of the coefficients in this list of W factors is at most \((c-1)K/r\le2K\). For any nonnegative list w, \(je_j(w)\le(\sum w)e_{j-1}(w)\) by summing over subsets. Applying this bound for the constant part of \(1+(K+1)z\), and the direct comparison for its z part, gives
\[
 \text{W relative loss}\le (13/50)(1+1/K+2/j).
\]
Here \(v_c\ge2/3,\ \delta\ge c\). For j>=8 the loss is less than \(1/3-1/125\), whereas the hook contributes at least \(1/3\). For 2<=j<=7 the loss is below 0.521 and the hook is at least \(2c/[3(c+7)]>0.66\). The suppressed beta/main costs and (2) leave (1).

## 6. Long s, short r: c+1 <= K < 2c

Put \(b=2K/c-1=1+2\delta/c\). Since \(r\ge c/2\), every shifted normalized absolute z coefficient, and every unused one, is at most b. Normalize the reference weights by b. Each reciprocal-index pair has sum at least 2 and product at least 1 after normalization:
\[
 v_a+v_{c-a}=\frac{Kc}{a(c-a)}-2\ge2b,\qquad
 v_av_{c-a}=1+\frac{K\delta}{a(c-a)}\ge b^2,\quad v_a=K/a-1.
\]
The central singleton when present is b. Also
\[
 E_1\ge\frac{(K/c)(26/3)-1}{2K/c-1}\ge49/9>5,
\]
because the harmonic sum is at least \(\log c\ge13\log2\ge26/3\), and the displayed rational function decreases on \(K/c\in[1,2]\). Thus (5) holds. Equation (7) gives W loss at most \((13/50)(1+1/K+2/j)/E_m\).

If \(\delta\ge64\), then \(E_M\ge c\). Indeed each pair product after normalization is
\(1+[K\delta/b^2](1/(a(c-a))-4/c^2)\), nondecreasing in \(\delta\), since \(K\delta/b^2=(c^2/4)(1-(1+2\delta/c)^{-2})\). At \(\delta=64\) the full product is
\(\binom{c+63}{64}/(1+128/c)^{c-1}\ge(c/64)^{64}/3^{128}>c\) for \(c\ge8192\) (the power bound uses \(e<3\)). Consequently both low/high E bounds apply, and \(E_m\delta/(\delta+j)>32/7\). The W loss is less than \((53/100)/E_m\), hence less than \((371/3200)\delta/(\delta+j)\). The hook contributes at least \((1/2)\delta/(\delta+j)\). Subtracting the small errors leaves (1).

If \(1\le\delta\le63\), low m obey (6) without needing the top bound, so the W loss multiplied by \(j+1\) is at most \((13/50)(1+1/8192+1)(4/5)<1/2-1/20\). The hook lower is \(1/[2(j+1)]\). For high m, use damping rather than a top reference bound. With \(h\ge\lceil c/4\rceil\), \(3c/4\le r+h<2c\) implies \(|K/(r+h)-1|\le1/2\) for c>=8192 and \(\delta\le63\). For late summands \(i\ge i_0=\lceil19c/20\rceil\), at least \(7c/10-1\) of the M normalized factors are damped in this way. Every term of degree \(m\ge\lfloor M/2\rfloor\) or \(m+1\) uses at least \(c/8\) damped factors (the number of undamped factors is at most \(3c/10\)). Hence the coefficient bound \(\binom M m b^m\) improves by a factor at most \(2^{-c/8}\), also for m+1. The early W constant is at most \((10/11)^{c/20-1}/c\) as in (4). With \(E_m\ge1\), the total W loss is at most
\[
 3\big((10/11)^{c/20-1}+2^{-c/8}\big)<1/[100(c+1)].
\]
Use \((11/10)^8>2\) and ratios starting at 8192. The hook contributes at least \(1/[2(c+1)]\). This leaves (1) after the two small errors.

## 7. Exact conductor and sharpness

Every higher coordinate now has normalized stock at least \(B/[200(c+1)]>c(c+1)/2\), using \(B\ge3^S,\ c\le2S,\ S\ge4096\). The constant stock is positive by Section 1. The integral regular residual can therefore be completed by the exact Bernstein endpoint conductor, at the original normalization. Reciprocity gives lower bound \(R-1\) because the height is R. This proves the theorem.

The proof yields a stronger aspect-ratio-independent sufficient bound conditional on A34's separate near-chain theorem: at \(c\ge8192\), if \(R\ge12(3c/2)^2=27c^2\), either \(S\ge c/2\) and this theorem applies, or \(S<c/2\) and \(R\ge12(S+c)^2\). It does not settle the cases \(R<c+2\) with a short arm, nor all \(S<c/2\) at moderate R. [Exact finite regression](../sims/bernstein_half70.py) exercises the new domain at smaller lengths and includes exact scalar checks at the analytic threshold. The theorem is not a finite inference and is not fully Lean formalized.
