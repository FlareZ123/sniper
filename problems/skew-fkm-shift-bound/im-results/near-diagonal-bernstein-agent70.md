# Near-diagonal four-run sharp cap: S at least c+2 for c at least 512

Agent 70, 2026-12-15. **Author proof; independent review and external priority pending.** This strengthens the [mixed endpoint residue theorem](linear-bernstein-threshold-two-agent70.md) all the way to a constant additive gap between the shorter arm and the middle chain. The earlier smaller-c results are retained. No additional original-problem count.

## Theorem

For the arbitrary-middle four-run ribbon \(\sigma=(r+c,c+1,1^{s-1})/(c)\), let \(S=\min(r,s)\), \(R=\max(r,s)\). If \(c\ge512\) and \(S\ge c+2\), the exact sharp real and original-normalization INTEGER shift cap is
\[
 K=R-1+\mathbf1_{r=s,c\ {\rm even}}.
\]
The remaining regimes with \(S<c+2\) are not claimed here. The proof uses the earlier exact recurrence, independently reviewed positive derivative law, positive endpoint mixture and integer rounding, and integer Bernstein conductor. All new estimates are below.

Use the notation of the mixed-endpoint proof: \(C=(r+s+1)_cB,\ B=\binom{r+s}S,\ P=U_c-\beta s/n-(t-1)W,\ p_l=\binom r l\binom s l/B,\ D_k=H_k/(Ck), D=\sum_{k\ge1}D_k,\ \gamma=\prod_{i=1}^{c-1}(r+i)/(n+i)\). The Bernstein transform is \({\cal B}g=(1-z)^cg(Kz/(1-z))\), \(G_j=[z^j]{\cal B}F_c,\ F_c=(t)_c/c!\). Apply the same mixed-endpoint pole allocation and integer floor/remainder transport. The normalized ideal pole costs are \(T_0=-D_k,\ T_1=D_k(c+K/k)\), zero in interior even degrees, \(D_k\binom{c+1}j\) in odd degrees j>=3, and \(H_k/(C(K-k))\) in the even top degree. For \(K=k\) the one allowed all-zero numerator gives a negative even cost and the same odd costs. Write f for the resulting integral residual.

We prove
\[
 f(0)>0,\qquad [z^j]{\cal B}f\ge \frac{CG_j}{32(c+1)}\quad(1\le j\le c). \tag{A}
\]

## 1. Paired-root reference bound

Put \(L=S-1\ge c+1,\ b=K/L\ge1,\ M=c-1,\ m=j-1\). For \(1\le a\le M\) set \(u_a=(L-a)/a\) and
\[
 E_m=\frac{e_m(u_1,\ldots,u_M)}{\binom M m}.
\]
Because \((K-a)/a\ge b u_a\) (using K>=L),
\[
 G_j\ge (K/c)\binom M{j-1}b^{j-1}E_{j-1}. \tag{B}
\]
All \(E_m\ge1\). We need much stronger bounds than the geometric mean alone.

For \(u_a^0=(c-a)/a\), pair a with c-a. Each pair has product 1, and its elementary generating factor is \((1+z)^2+d_a z\), with \(d_a=u_a^0+u_{c-a}^0-2\ge0\). The unpaired central value, if present, is 1. The sum of \(d_a\) over pairs is \(M(E_1^0-1)\), where \(E_1^0=c{\cal H}_{c-1}/(c-1)-1\ge5\); here \({\cal H}_{c-1}\ge\log c\ge9\log2\ge6\) for c>=512. The inequality \(\log2\ge2/3\) follows, for example, by integrating the tangent-line lower bound for 1/x at x=3/2 on [1,2]. Expanding the generating polynomial and retaining at most one enhanced pair gives
\[
 E_m\ge E_m^0\ge1+(E_1^0-1)\frac{m(M-m)}{M-1}
       \ge1+\frac{4m(M-m)}{M-1}. \tag{C}
\]
In particular for \(1\le m\le\lfloor M/2\rfloor\), \(E_m\ge\max(5,1+2m)\), with E_1>=5 separately. Also \(E_M=\binom{L-1}{c-1}\ge c\). The normalized elementary symmetric coefficients \(E_m\) are log-concave by Newton's inequalities for positive variables. At \(m_0=\lfloor M/2\rfloor\), (C) gives \(E_{m_0}\ge1+2m_0\ge M\). Log-concavity between m_0 and M therefore gives
\[
 E_m\ge c-1\qquad(m_0\le m\le M). \tag{D}
\]

A refined hook lower bound follows from the strict root interlacing \(U_c=(v_c/c!)\prod_{i=1}^c(t+a_i)\) with \(i-1<a_i<i\). For a nonzero term of the degree-j transformed reference, each chosen z-factor's ratio is at least \((K-i)/(K-i+1)\), and each constant-factor ratio is at least one. Among j distinct z indices the smallest possible product is the product over the last j indices, namely \((K-c)/(K-c+j)\). Thus, writing \(\delta=K-c\ge1\),
\[
 [z^j]{\cal B}U_c\ge v_c\,\frac{\delta}{\delta+j}G_j
       \ge\frac12\frac{\delta}{\delta+j}G_j. \tag{E}
\]
At j=1, use \(U_c(1)=1\) and \(F_i(1)=1\), so \(\sum_i v_i=1\). Then \(U'_c(0)=\sum_{i\ge1}v_i/i\ge(1-v_0)/c\), and the relative first hook coordinate is at least \(1-(1+c^2/K)v_0\ge1-(c+1)3^{-c}\), since \(v_0=1/\binom{s+c}c\le3^{-c}\).

## 2. General error bounds

The sharper telescope from the mixed proof gives \(W(0)\le1/(r+c)\). By the same majorant \(W(0)(1+(K+1)z)(1+bz)^{c-1}\) and (B), its relative loss in degree j>=2 is bounded by
\[
 \frac{c}{r+c}\frac{1+1/K+c/[jL]}{E_{j-1}}.
 \tag{F}
\]
The beta term helps odd coordinates. In even j its relative loss is at most \((1+c/n)c/[jK E_{j-1}]\le3/[2j E_{j-1}]\). The main pole mixture has odd relative loss at most
\[
 D\frac{c^2(c+1)}{Kj(c+1-j) E_{j-1}}\le 1/E_{j-1},
\]
using \(D\le1/c,\ j(c+1-j)\ge c,\ K\ge c+1\). Its even top loss is at most \(D K/G_c\le1/E_M\). In even interior degrees it has no positive cost. Consequently for every j>=2 the combined W, beta and ideal main pole loss is at most \(2/E_{j-1}\): for even interior degrees use \(j\ge2,\ c/(r+c)\le1/2,\ K\ge512\); for even top use j=c>=512; and for odd j>=3 the beta term helps.

At j=1 the exact beta/mean cancellation gives relative pole-plus-beta loss at most \(c/(KS)+2/S\le3/S\) as in the mixed proof. The W loss is at most \(c(1+c/K)W(0)\).

The integer rounding and zero-pole costs from the mixed proof are bounded, relative to G_j>=1, by
\[
 \frac{S^2 2^{c+2}}{B}\le S^2(2/3)^S<1/(256S),
 \tag{G}
\]
using \(S\ge c+2\), \(B\ge3^S\). The last inequality follows from \((2/3)^2<1/2\) and \(256 S^3<2^{S/2}\) for S>=64 (base S=64, then ratio induction).

## 3. Large gap delta>=64

For j>=2, (C),(D) imply
\[
 E_{j-1}\frac{\delta}{\delta+j}>32/7.
\]
For \(m=1,2\), use \(5\cdot64/(64+3)>32/7\). For \(3\le m\le m_0\) use \((1+2m)64/(64+m+1)\), increasing in m and already greater at m=3. For high m use \((c-1)64/(64+c)\), increasing in c and already greater at c=512. Therefore \(2/E_{j-1}<(7/16)\delta/(\delta+j)\). The hook lower (E) leaves at least \(\delta/[16(\delta+j)]\ge1/[16(c+1)]\) before rounding. Subtract (G) to get the margin (A).

At j=1 the general W cost is at most \((1/2)(1+c/K)\), so the gap from one is at least \(\delta/(2K)\ge32/(c+64)\ge28/(c+1)\) when c>=512. The hook's v0 loss is less than \(1/[256(c+1)]\), by \(v_0\le3^{-c}\); pole-plus-beta loss is <=3/S and rounding is (G). This proves (A) there too.

## 4. Small gap 1<=delta<=63: sharper W stock and exponential residue suppression

Now \(r,s\le R\le K+1\le c+64\), both at least c+2. Thus all \(\alpha_i\le7/10\) and \(\gamma\le(7/10)^{c-1}\): each ratio \((r+i)/(n+i)\le(r+c)/(n+c)\le(2c+64)/(3c+64)<7/10\). The alphas have a still larger denominator.

Write \(q_i=\prod_{l=i}^{c-1}\alpha_l\), \(q_c=1\), and recall the exact telescope for the ith constant summand
\[
 w_i=\frac r{r+i}\left(\frac{q_{i+1}}{r+i+1}-\frac{q_i}{r+i}\right).
\]
Split at \(i_0=\lfloor c/2\rfloor\). For i>=i_0, \(r/(r+i)\le7/10\) because \(3(c+64)\le7\lfloor c/2\rfloor\) for c>=512. Their total is at most \((7/10)/(r+c)\). Earlier summands sum to at most \(q_{i_0}/(r+i_0)\le2(7/10)^{c/2}/(r+c)\), using \((r+c)/(r+i_0)\le2\). Hence
\[
 W(0)\le \frac{3}{4(r+c)}. \tag{H}
\]
For j>=2 replace the coefficient \(c/(r+c)\) in (F) by \(3c/[4(r+c)]\le3/8\).

For low m<=m_0, \(E_m/(j+1)\ge5/4\) by \(\max(5,1+2m)/(m+2)\). Thus (F),(H) give relative W loss times \(j+1\) bounded by \((3/8)(1+1/512+1/2)(4/5)<11/24\). For high m>=m_0, \(E_m/(j+1)\ge(c-1)/(c+1)>9/10\), and j>=c/2, so the W coefficient apart from \(1/E_m\) is at most \((3/8)(1+1/512+1/256)<2/5\). Its relative loss times j+1 is then at most \(4/9<11/24\). By (E), the hook contributes at least \(1/[2(j+1)]\); subtracting W leaves at least \(1/[24(j+1)]\).

For all j>=2 the beta plus main pole cost is bounded by \(4(c+1)\gamma\): use \(\beta s/n\le\gamma,\ D\le2\gamma\), the binomial ratios in (B), K>=c, and E_m>=1. Since \((7/10)^2<1/2\), this is less than \(1/[256(c+1)]\) for c>=512, by \(1024(c+1)^2<2^{(c-1)/2}\) (base 512 and ratio induction). Subtract this and (G) to get at least
\[
 1/[24(c+1)]-2/[256(c+1)]>1/[32(c+1)].
\]
At j=1, (H) bounds W relative loss by 3/4, while the hook reserve is at least \(1-(c+1)3^{-c}\), the pole-plus-beta loss <=3/S, and rounding is (G); again (A) follows.

## 5. Constant reserve works already at S>=c

The old bound \(B/\binom{s+c}c\ge2^{S-c}\) alone is insufficient near S=c. Instead use the other positive part of the exact cancellation:
\[
 D-\beta s/n\ge \frac{\gamma}{n+c}(1-p_0-2p_1).
\]
For S>=c>=512, \(1-p_0-2p_1>1/2\) since
\(p_0+2p_1=(1+2RS)/B\le(2S+1)/2^{S-1}<1/2\). Pair the first c-1 factors of \(B=\prod_{i=1}^S(R+i)/i\) with gamma, using r>=S and \((R+i)/(R+S+i)\ge1/2\). Pair the factor i=c with \(1/(n+c)\), leaving at least \(1/(2c)\), and use at least 2 for every remaining factor. This gives
\[
 B\frac{\gamma}{n+c}\ge
 \frac{2^{S-c}}{2c\,2^{c-1}}\binom{S+c-1}{c-1}
 \ge \frac{2^{S-1}}{2c(2c-1)}.
\]
The last step uses \(\binom{2c-2}{c-1}\ge4^{c-1}/(2c-1)\). Thus \(B(D-\beta s/n)>2^{S-2}/[2c(2c-1)]>(c+1)(S+2)\); the latter follows from \(2^S>32 S^4\) for S>=64 and c<=S. This alone pays the entire zero-pole and regular digit cost in the constant coordinate. The positive hook constant and W constant are additional reserves. The ideal main positive-pole constant is independent of orientation, so integer rounding does not change it except for the already charged regular digit cost. Hence \(f(0)>0\) without requiring an additive logarithmic gap.

Finally (A) implies every normalized higher coordinate exceeds \(B/[32(c+1)]>c(c+1)/2\), so the exact integer endpoint-word conductor applies, preserving \(N!\Omega_\sigma\). The original reciprocity and balanced-even derivative obstruction prove the stated sharp lower cap. Combined with A34's separate near-chain theorem, for c>=512 this gives the conditional aspect-ratio-independent sufficient bound \(R\ge12(2c+2)^2\). The proof does not settle the critical boundary \(S=c+1\), \(K=c\) in the balanced odd case, nor shorter-arm regimes. [Aggregate exact checker](../sims/bernstein_aggregate70.py) implements the mixed orientations and digit Horner recursion in the Bernstein coordinate, avoiding one polynomial expansion per word.
