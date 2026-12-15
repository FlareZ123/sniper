# Four-linear sharp threshold: hook interlacing and exact constant cancellation

Agent 70, 2026-12-15. **Author proof; independent review and external priority pending.** This strengthens [the twelve-linear Bernstein proof](linear-bernstein-threshold-agent70.md), using its exact identities and integer residue transport. No additional original-question count.

## Theorem

For the arbitrary-middle four-run ribbon \(\sigma=(r+c,c+1,1^{s-1})/(c)\), write \(S=\min(r,s)\), \(R=\max(r,s)\), and let \(c\ge3\). If \(S\ge4(c+2)\), then the sharp cap for the integer monoid of shift words representing \(N!\Omega_\sigma\), without rescaling, equals
\[
 K=R-1+\mathbf1_{r=s,\;c\text{ even}}.
\]
The sharp lower bound holds for nonnegative real multiplicities as well. For c=1,2, this sufficient threshold is already covered by A34's quadratic proof \(S\ge(c+2)^2\) (and the earlier special cases).

Use the notation of Sections 1–3 of the twelve-linear proof: \(C=(r+s+1)_cB,\ B=\binom{r+s}{S}\), \(P=U_c-\beta s/n-(t-1)W\), \(p_l=\binom r l\binom s l/B\), \(H_k\) the exact positive residues. Set \(x=c/S\le1/4\), \(K\ge S-1\ge4c+7\), and \({\cal B}g=(1-z)^cg(Kz/(1-z))\). Use the same mixed-radix cancellation, choosing u=2 zero shifts for \(1\le k<S/4\), u=c+1 for large positive poles and odd c, u=c for large positive poles and even c, and u=0 for k=0. Let f be the integral residual. We prove
\[
 f(0)>0,\qquad [z^j]{\cal B}f\ge CG_j/16\quad(1\le j\le c), \tag{A}
\]
where \(G_j=[z^j]{\cal B}F_c\), \(F_c=(t)_c/c!\).

## 1. Hook interlacing and a sharper Bernstein reference

The hook recurrence gives exactly
\[
 U_c(t)=\frac{1}{\binom{s+c}c}\sum_{i=0}^c\frac{(s)_i(t)_i}{(i!)^2}.
\]
For \(0\le k\le c\), finite Vandermonde at t=-k yields
\[
 U_c(-k)=\frac{(1-s)_k}{k!\binom{s+c}c}
       =\frac{(-1)^k\binom{s-1}k}{\binom{s+c}c}.
\]
Since s>c, these values alternate strictly. Thus \(U_c=(v_c/c!)\prod_{i=1}^c(t+a_i)\) with exactly one real root shift \(a_i\in(i-1,i)\) in each interval. Comparing each transformed factor \(a_i+(K-a_i)z\) with \((i-1)+(K-i+1)z\) gives the coefficientwise bound
\[
 {\cal B}U_c\ge v_c\frac{K-c}{K}{\cal B}F_c\ge\tfrac35{\cal B}F_c.
\]
Indeed the respective factor ratios are bounded below by \((K-i)/(K-i+1)\), whose product telescopes, and \(v_c=s/(s+c)\ge4/5\).

At j=1 use the stronger direct derivative bound
\[
 [z]{\cal B}U_c=K U'_c(0)-c U_c(0)
 \ge v_c K/c-c v_0,
 \quad v_0=1/\binom{s+c}c\le x^c,
\]
because \(F_i'(0)=1/i\). Relative to \(G_1=K/c\) the loss \(c^2v_0/K\le c/4^{c+1}\le3/256\).

For every j>=1 define \(h=2(K-c)/c\ge6\). The arithmetic-geometric mean inequality \(\prod_{a=1}^{c-1}a\le(c/2)^{c-1}\), followed by AM-GM across all (j-1)-fold products, gives
\[
 G_j\ge (K/c)\binom{c-1}{j-1}h^{j-1}\ge1. \tag{B}
\]
Indeed the geometric mean of \((K-a)/a\) is at least h. This is stronger than bounding each reciprocal shift separately.

## 2. Polynomial correction

At j=1, the term \(-\beta s/n\) contributes positively after transformation. The term \((1-t)W\) contributes \(K W'(0)-(K+c)W(0)\ge-(K+c)/S\), since W has nonnegative coefficients and the previous telescoping estimate \(W(0)\le1/S\) holds. Its relative loss is at most \(x(1+c/K)\le5/16\).

For j>=2, \(\beta s/n\le(1+x/2)/c\) as before, so (B) gives relative absolute loss at most
\[
 (1+x/2)c/(jK)h^{-(j-1)}\le3/128.
\]
For W put \(b=K/(S-1)\). From the coefficient majorant \(S^{-1}(1+(K+1)z)(1+bz)^{c-1}\) and (B), its relative loss is at most
\[
 x\left(1+1/K+c/[j(S-1)]\right)(b/h)^{j-1}<1/20.
\]
Here \(b/h\le1/6,\ K\ge19,\ c/(j(S-1))\le1/8\), giving the explicit bound \((20/19+1/8)/24<1/20\).

## 3. Use the exact signs of the main pole quotients

For every k>0, put \(d=K-k\), \(D_k=H_k/(Ck)\). In orientations with v>0 we have d>0. The transformed normalized main polynomial part \(T_k\) satisfies
\[
 (k+dz)T_k=(H_k/C)\left[
    K^{c+1}z^u/(k^u d^v)-(1-z)^{c+1}\right].
\]
For v=0 take \(d^0=1\), even if d=0. Forward division for j<u, and reverse division for j>=u (when v>0), give respectively
\[
 T_{k,j}=(-1)^{j+1}D_k\sum_{\ell=0}^j\binom{c+1}\ell(d/k)^{j-\ell},
\]
\[
 T_{k,j}=(-1)^j D_k(k/d)\sum_{\ell=j+1}^{c+1}\binom{c+1}\ell(k/d)^{\ell-j-1}.
\]
These identities follow by coefficient recurrence, including the endpoints. Hence large-pole main words cost only odd coordinates (plus the even top degree when c is even), whereas small-pole main words cost only j=1 and even coordinates. Negative transformed main coefficients improve the reserve and need not be charged.

Write \(\gamma=\prod_{i=1}^{c-1}(r+i)/(n+i)\), \(\rho=s/(n+c)\). From \(D\le2\rho(1-\rho)^{c-1}\le1/c\) and \(D_k=(\gamma/(n+c))(k+1)^2p_{k+1}/k\), for all positive poles together the j=1 relative cost is at most
\[
 \frac{c(c+1)}K D+c\sum D_k/k
 \le (c+1)/K+2/S\le6/19.
\]
Indeed the second term is at most \(4c\gamma/(n+c)\le4c\rho(1-\rho)^{c-1}/s\le2/S\).

For large poles k>=S/4 and odd j>=3, use
\(\binom{c+1}{\ell}\le\binom{c+1}j\binom j\ell\) and (B):
\[
 \sum_{\mathrm{large}}\frac{|T_{k,j}|}{G_j}
 \le D\,\frac{4c^2(c+1)}{S j(c+1-j)}
       \left(\frac{2Kc}{S(K-c)}\right)^{j-1}
 \le \frac49.
\]
Here \(j(c+1-j)\ge c,\ D\le1/c,\ 4(c+1)/S\le1\), and the power's base is at most 2/3. For even top j=c (c>=4), the reverse formula gives \(T_{k,c}=D_k k/d\). Since \(d\ge1,\ k\le K\), summing and using (B) costs at most \(h^{-(c-1)}\le1/216\).

For small poles put \(q=k/d\le S/(3S-4)\le3/8\). For j>=2,
\[
 \sum_{\ell=j+1}^{c+1}\binom{c+1}\ell q^{\ell-j-1}
 \le\binom{c+1}{j+1}(1+q)^{c-j}.
\]
The previously proved hypergeometric tail \(\sum_{\rm small}D_k\le3\,2^{-S/6}\) now combines with (B), rather than the crude 2^c estimate:
\[
 \sum_{\rm small}\frac{|T_{k,j}|}{G_j}
 \le \frac{c(c+1)}{128}(11/8)^{c-2}2^{-2(c+2)/3}
 \le 3/8.
\]
For details the relative factor before summing D is
\(q c^2(c+1)/(Kj(j+1))\,h^{-(j-1)}(1+q)^{c-j}\),
at most \(c(c+1)(11/8)^{c-2}/384\). The last displayed bound uses \(2^{-2/3}<16/25\), and \(a_c=c(c+1)(22/25)^{c-2}\le240\): its successive ratio is \(22(c+2)/(25c)\), so its maximum is at c=15 and bounded by \(15\cdot16\). Also \((16/25)^4<1/5\). This is only a cost in even coordinates.

The zero-pole main and all integer digit excess have relative cost at most \((2^{c+2}+(c+1)S)/2^S\le1/512\) as before, since S>=20. Therefore the respective remaining margins are bounded below as follows:
\[
\begin{array}{ll}
j=1:&4/5-3/256-5/16-6/19-1/512>1/16,\\
j\ge3\text{ odd}:&3/5-3/128-1/20-4/9-1/512>1/16,\\
j\ge2\text{ even}:&3/5-3/128-1/20-3/8-1/216-1/512>1/16.
\end{array}
\]
This proves the higher coordinates in (A).

## 4. Exact positive constant, without the coproduct argument

There is a useful exact cancellation:
\[
 \beta s/n=\frac{\gamma}{n+c}\sum_l lp_l,\qquad
 D-\beta s/n=\frac{\gamma}{n+c}
        \left(\sum_{l\ge2}\frac{l}{l-1}p_l-p_1\right)
 \ge\frac{\gamma}{n+c}(1-p_0-2p_1)>0.
\]
The first identity is the hypergeometric mean \(rs/n\), with \(\beta=\gamma r/(n+c)\); the second follows by subtracting l from \(l^2/(l-1)\). Strict positivity follows from \(p_0+2p_1=(1+2rs)/B<1\), since \(B=\prod_{i=1}^S(1+R/i)\ge (R+1)2^{S-1}\) and S>=20. At every positive pole the fractional main polynomial part has constant -D_k. Since \(P(0)=v_0-\beta s/n+W(0)\), after subtracting these main words the constant exceeds \(v_0\). The remaining zero-pole and digit costs are at most \((c+1)(S+2)/B\). Hence
\[
 f(0)/C> \frac1{\binom{s+c}c}-\frac{(c+1)(S+2)}B>0.
\]
For the last inequality, \(B/\binom{s+c}c\ge B/\binom{R+c}c=\prod_{i=c+1}^S(1+R/i)\ge2^{S-c}>(c+1)(S+2)\); the latter holds at \(S=4(c+2)\) by elementary induction on c and increases in relative strength as S increases. This proves the constant part of (A). In fact this constant-margin argument already works at \(S\ge2(c+2)\).

## 5. Finish

From (A) the normalized higher Bernstein coordinates are >=B/16, exceeding c(c+1)/2. Apply the previous exact endpoint-word conductor with at most c-i digit words in step i. All multiplicities are nonnegative integers. The same reciprocity and balanced-even derivative obstruction proves sharpness.

Consequently, using A34's separate near-chain theorem at \(R\ge12(S+c)^2\), the aspect-ratio-independent sufficient bound improves to \(R\ge12(5c+8)^2\). This corollary remains conditional on that separate result. The present proof uses the independently reviewed derivative identity and the exact hook recurrence, but no coproduct or general skew coefficient positivity theorem. Its new ingredients are strict Vandermonde interlacing, geometric-mean coefficient bounds, parity-sensitive pole budgets, and exact cancellation of the constant term. Exact replay: [constructor](../sims/bernstein_four_run70.py).
