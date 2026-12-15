# Linear four-run threshold by Bernstein residue transport

Agent 70, 2026-12-15. **Author proof, independent review and external priority pending.** This is a new companion theorem for the repaired shift-cap problem, not an additional resolution of the original FMP conjecture.

## Theorem

For positive integers r,s,c, set
\[
 \sigma=(r+c,c+1,1^{s-1})/(c),\quad N=r+s+c,\quad
 S=\min(r,s),\ R=\max(r,s).
\]
If \(S\ge12(c+2)\), the exact minimum cap on the nonnegative integer shifts in a representation of \(N!\Omega_\sigma(t)\) as a sum, with nonnegative integer multiplicities, of degree-N products of linear shifted factors is
\[
 K=R-1+\mathbf1_{r=s,\;c\text{ even}}.
\]
The lower bound holds even with nonnegative real multiplicities. This replaces the quadratic sufficient threshold \(4(c+2)^2\) of Agent 3's threshold-four argument asymptotically by a linear one. The integer conductor below spends one Bernstein coordinate per main word, so the former ordinary-coefficient carry loss is absent. Small positive poles require a different orientation from large ones.

## 1. Exact starting identities

Write \(L_a(t)=(t)_a=\prod_{i=0}^{a-1}(t+i), F_a=L_a/a!\), with \(L_0=F_0=1\), \(n=r+s\), \(B=\binom nS\), \(C=(n+1)_c B=N!/(r!s!)\), and \(Q=N!\Omega_\sigma/(L_r L_s)\). Agent 3's exact recurrence in [the uniform-middle proof](four-run-uniform-middle-quadratic-agent3.md) (baseline blob 202c856f6aa660ba40f6240e9d97fe5d1dd16a02) gives
\[
 Q/C=P(t)+\sum_{k=0}^{S-1}\frac{H_k}{C(t+k)},\qquad
 P=U_c-\beta s/n-(t-1)W,
\]
\[
 U_c=\sum_{i=0}^c v_iF_i,\quad v_c=s/(s+c),\quad
 v_{i-1}=iv_i/(s+i-1),\quad v_0=c!/(s+1)_c,
\]
\[
 \alpha_i=(r+i)/(n+i+1),\quad \beta=\prod_{i=0}^{c-1}\alpha_i,\quad
 W=\sum_{i=0}^{c-1}\frac{s(t+r)_i}{(r+1)_{i+1}(n+i+1)}
                  \prod_{l=i+1}^{c-1}\alpha_l,
\]
\[
 H_k=(r+1)_{c-1}rs\binom{r-1}k\binom{s-1}k.
\]
For clarity, these are exact rational identities, not asymptotic approximations. The poset consists of chains A,B,Y of lengths r,s,c with the two extra relations \(A_{\min}\le Y_c\), \(B_{\min}\le Y_1\). Counting maps gives the unrestricted product \(F_r(t)G_{s,c}(t)\), where \(G_{s,c}=\sum_{j=1}^tF_{s-1}(j)F_c(j)\), minus \(\sum_{j=1}^{t-1}F_{s-1}(j+1)F_{r+c}(j)\). Dividing gives \(Q/C=U_c-V_c\), with \(U_c=G_{s,c}/F_s\) and
\[
 V_i=\frac{s}{(r+1)_i L_rL_s}\sum_{j=0}^{t-1}L_{r+i}(j)L_s(j)/j,
\]
where the j=0 summand is the polynomial value zero. The hook difference operator \((t+s-1)U(t)-(t-1)U(t-1)\) sends \(L_j\) to \((s+j)L_j-j^2L_{j-1}\) and 1 to s. Its right side is \(sF_c(t)\), yielding the displayed v's. The identity \(t^2L_{r+i}(t+1)L_s(t+1)=(t+r+i)(t+s)L_{r+i}(t)L_s(t)\), summed by differences, yields
\[
 V_{i+1}=\alpha_i V_i+\frac{s(t-1)(t+r)_i}{(r+1)_{i+1}(n+i+1)}.
\]
The polynomial part of \(V_0\) is \(s/n\) by its leading term. The residue identity follows from \(\Omega'(-k)=(r+c-1)!s!/N!\) for \(0\le k<S\), as independently reviewed by Agent 36 in [the derivative review](non-nw-residue-review-agent36.md), dividing by \(L'_r(-k)L'_s(-k)\). All remaining roots of the arm factors follow by order reciprocity (height R here). Thus there are only the simple displayed poles. Integer-valued polynomial binomial expansion gives \(N!\Omega\in\mathbb Z[t]\).

Set \(p_l=\binom r l\binom s l/B\), a probability distribution by Vandermonde, with \(\sum l p_l=rs/n\). We shall use
\[
 \frac{H_k}{C}=\frac{(k+1)^2p_{k+1}}{n+c}\prod_{i=1}^{c-1}\frac{r+i}{n+i},
 \qquad H_0/C\le S/B.
\]

## 2. Bernstein-coordinate margin for P

Set \(x=c/S\le1/12\). We have \(S\ge36,\ S-1\le K\le R,\ K\ge2c\). Define the degree-c Bernstein transform
\[
 {\cal B}g(z)=(1-z)^c g(Kz/(1-z)).
\]
For a degree-c shift product with shifts a in [0,K], its transform is \(\prod(a+(K-a)z)\), with nonnegative coefficients of sum \(K^c\). Write \(G_j=[z^j]{\cal B}F_c\). Then \(G_0=0\) and
\[
 G_j=\frac Kc e_{j-1}\left(\frac{K-a}{a}:1\le a<c\right)
 \ge \frac Kc\binom{c-1}{j-1}(K/(2c))^{j-1}\ge1
 \quad(1\le j\le c).
\]
In particular \(\binom cj/G_j\le(c^2/(jK))(2c/K)^{j-1}\).

We bound the absolute coefficient of \({\cal B}(P-F_c)\) in degree j>=1 relative to \(G_j\).
* \(1-v_c\le x\). For \(1\le i<c\), the absolute coefficients of \({\cal B}F_i\) are bounded by \((c/i){\cal B}F_c\): replace the c-i leftover factors \(1-z\) by \(1+z\), and use \((a+(K-a)z)/(a+1)\ge a(1+z)/(a+1)\) coefficientwise for \(i\le a<c\). Since \(v_{c-d}\le x^d,\ c/(c-d)\le d+1\), their total relative cost is at most \((1-x)^{-2}-1\le7x/3\), equivalent to \(1-11x+7x^2\ge0\). The i=0 term costs at most \(x^c c^2/K\le2x^2\le x/6\), using \(c x^{c-1}\le1\).
* With \(y=(s+1)/(n+c)\), \(\beta\le(1-y)^c\) and \(s/n\le(1+c/n)y\). Since \(y(1-y)^c\le1/(c+1)\) by a geometric sum, \(\beta s/n\le(1+c/n)/c\). Its relative transformed cost is at most \((1+x/2)(S/(S-1))x<9x/8\).
* For a summand \(W_i\), write \(w_i=W_i(0)\). The constant of \((t+r)_i/(r+1)_{i+1}\) is \(r/((r+i)(r+i+1))\le1/r\); and \(s/(n+i+1)\le1-\alpha_i\). Telescoping the product of alphas gives \(\sum_i w_i\le(1-\beta)/r\le1/S\). Put \(b=K/(S-1)\ge1\). All normalized transformed factors and unused factors \(1-z\) have absolute coefficients bounded by \(1+bz\). Thus the absolute transform of \((t-1)W\) is coefficientwise bounded by \(S^{-1}(1+(K+1)z)(1+bz)^{c-1}\). The second term's degree-j relative bound is \(x(1+1/K)(2c/(S-1))^{j-1}\le xS/(S-1)\); the first is at most \(c^2/[S(S-1)]\), using \(\binom{c-1}j/\binom{c-1}{j-1}=(c-j)/j\) (zero at j=c). Their sum is at most \((S/(S-1))(1+x)x<9x/8\).

Summing gives the uniform bound
\[
 |[z^j]{\cal B}(P-F_c)|\le (23/4)xG_j. \tag{1}
\]

## 3. Integer mixed-radix cancellation of every pole

For a pole k, choose a main numerator \(t^u(t+K)^v\), \(u+v=c+1\), with positive residue \((-k)^u(K-k)^v\).
* k=0: u=0,v=c+1.
* \(1\le k<S/4\): u=2,v=c-1.
* \(k\ge S/4\), c odd: u=c+1,v=0.
* \(k\ge S/4\), c even: u=c,v=1.

Every required offset base k or \(d=K-k\) is positive (if r=s and c odd, the final pole may equal K, but that orientation uses no d). Represent the positive integer \(H_k\) by division by the product of its u negative-offset bases k and v positive-offset bases d (at k=0 all K), followed by mixed-radix digits. A digit term is the product of the preceding full bases, one current digit and all remaining offsets 1. Signs of offsets are fixed, u is even, and each actual shift is in [0,K]. The main quotient times the main word, plus at most c+1 nonzero digit words, exactly cancels the residue. Multiply each numerator by \(L_rL_s/(t+k)\) to obtain a genuine degree-N shift word. All multiplicities used are nonnegative integers.

For estimates only, multiaffine interpolation of a digit numerator in each shift interval [0,k] or [k,K] expresses it as a convex combination of endpoint products. Only the main vertex has nonzero residue; all other vertices include \(t+k\) and their quotient is a regular degree-c shift word. Thus the pole transport consists algebraically of the exact fractional main numerator (coefficient H_k divided by its main residue) plus nonnegative regular words of total coefficient at most c+1. This fractional representation is not the actual integer construction. After all poles are canceled the residual quotient f is integral by monic integer polynomial division.

### 3.1 Large positive poles

Let \(D_k=H_k/(Ck)\) for k>=1, \(D=\sum_{k\ge1}D_k\), \(\rho=s/(n+c)\). By \(l^2/(l-1)\le2l\) and the displayed probability moments,
\[
 D\le2\rho(1-\rho)^{c-1}\le2/c,
\]
and \(D\le1/c\) if c>=2: the maximum of \(y(1-y)^{c-1}\) is at y=1/c and \((1-1/c)^{c-1}\le1/2\) by the binomial theorem. Also \(D_k\le p_{k+1}\), since \(2(k+1)\le 2S\le n+c\).

For a large pole, division of the fractional main numerator by \(t+k\) gives ordinary polynomial-part coefficient absolute values \(D_k k^{-i}\) for \(0\le i\le c\) (odd c), or \(0\le i<c\) (even c), plus an even-case top coefficient \(H_k/(C d k^c)\). These are normalized by C. The first list's transformed degree-j absolute value is at most \(D_k\binom cj(1+K/k)^j\), using \(\binom{c-i}{j-i}\le\binom cj\binom ji\). For large k, \(1+K/k\le5K/(S-1)\), and \(10c/(S-1)<1\). Division by \(G_j\) gives at most \(5c^2D_k/(S-1)\). Summing costs at most \((21/4)x\) for c>=2 or \(11x\) for c=1.

The extra even top coefficient affects j=c only. Since \(K^c/G_c\le2^c c!\), \(d\ge1\), \(k\ge S/4\), its summed relative cost is at most
\[
 2^c c!D(4/S)^{c-1}\le(2/c)(8x)^{c-1}.
\]
For even c>=6 this is at most \(3x/4\), by \( (16/c)(8x)^{c-2}\le(16/6)(2/3)^4<3/4\). For c=4 it is at most x (use \(x\le1/18\)); for c=2 at most \(8x\).

### 3.2 Small positive poles: reverse division in the Bernstein coordinate

The law p_l is hypergeometric, the number L of first-kind objects in a draw of S from R+S, with R first-kind objects. For \(Y=S-L\),
\[
 E3^Y=\sum_h2^h E\binom Yh\le\sum_h\binom Sh=2^S
\]
since \(E\binom Yh=\binom Sh (S)_{\underline h}/(R+S)_{\underline h}\le\binom Sh2^{-h}\). Hence
\[
 \sum_{\text{small }k}D_k\le\Pr(L\le S/4+1)\le
 3(2/3^{3/4})^S\le3\,2^{-S/6},
\]
the last inequality following from \(2^{14}\le3^9\).

For a small pole let \(T_k\) be the transform of the normalized fractional main polynomial part. Direct substitution yields
\[
 (k+dz)T_k(z)=\frac{H_k}{C}
 \left(\frac{K^{c+1}}{k^2d^{c-1}}z^2-(1-z)^{c+1}\right).
\]
Thus \(T_{k,0}=-D_k,\ T_{k,1}=D_k(c+1+d/k)\), and the ratio of \(|T_{k,1}|\) to \(G_1=K/c\) is at most \(2cD_k\). For j>=2 descend from the highest degree using this identity: degree j+1 excludes the main z^2 term, and
\[
 |T_{k,j}|\le\frac{H_k}{Cd}
 \sum_{\ell=j+1}^{c+1}(k/d)^{\ell-j-1}\binom{c+1}\ell
 \le 2^{c+1}D_k
\]
since k<=d. Since \(G_j\ge1\), summing both types of bound costs at most \(3\cdot2^{c+1-S/6}\le3\cdot2^{-c-3}\) relative to \(G_j\). This estimate avoids large alternating high-degree coefficients near the first poles.

### 3.3 Zero pole, integer rounding, and combined margin

The zero-pole fractional main regular quotient transforms to
\[
 \frac{H_0 K^c}{C K^{c+1}}\frac{1-(1-z)^{c+1}}{z}.
\]
Its absolute coefficients are at most \(2^{c+2}/B\). All digit excess together contains at most \((c+1)S\) regular degree-c words, each transformed coefficient at most \(K^c\). Because \(C\ge R^cB,\ K\le R,\ B\ge2^S\), the combined relative cost is less than
\[
 \frac{2^{c+2}+(c+1)S}{2^S}<1/128.
\]
Indeed \(S^2\le2^{S/2}\) for S>=16 (integer induction), and \(2^{c+2}\le2^{S/2}\), \(S\ge36\).

Combining with (1), the total degree-j loss, j>=1, is at most \(191/192\) of \(G_j\). For even c>=6 use \((47/4)x+1/128+1/128\le191/192\); for odd c>=3 use \(11x+3/64+1/128<191/192\); for c=1 use \((67/4)/36+3/16+1/128<191/192\); for c=2 use \(19/24+3/32+1/128<191/192\); for c=4 use \(12/18+3/128+1/128<191/192\). Therefore
\[
 [z^j]{\cal B}f\ge C G_j/192\quad(1\le j\le c). \tag{2}
\]

## 4. Constant margin with factorial retained

Use FMP [arXiv:2503.16403v3](https://arxiv.org/abs/2503.16403), Proposition 3.1 (order-polynomial coproduct), Theorem 4.2 (nonnegative coefficients for skew shapes), and Proposition 4.1 (connected-skew linear coefficient \((w-1)!(l-1)!/(w+l-1)!\)). In the coproduct formula for \(2[t^2]\Omega\), take the ideal consisting of the full long arm, of length R and linear coefficient 1/R. The complement \(\tau\) is connected and, transposing if necessary, has width \(w\le2c\) and row count \(l\le S+c\): removing A leaves the hook B/Y; removing B leaves the two-row A/Y diagram whose transpose has width two. All other ideal terms are nonnegative. Put \(M=S+3c\). Since \(M\ge4c\),
\[
 rs[t^2]\Omega\ge\tfrac12[t]\Omega_\tau\ge
 \frac1{2M\binom M{2c}}\ge\frac1{2M(3M/(2c))^{2c}}.
\]
Here the reciprocal of the linear coefficient is \((w+l-1)\binom{w+l-2}{w-1}\); monotonicity of binomials and \(w-1<2c\le M/2\) give the first estimate. The last uses \(m!\ge(m/e)^m\ge(m/3)^m\).

The Laurent regular constant of Q/C at zero is \(rs[t^2]\Omega-(H_0/C)({\cal H}_{r-1}+{\cal H}_{s-1})\), where \({\cal H}_m=\sum_{i=1}^m1/i\). Since \(B\ge2^{S-1}R/S\), the harmonic loss is at most \(4S^2/2^S\). All positive-pole fractional main rational words vanish at t=0 (u>=2), so make no contribution to the Laurent regular constant. The zero-pole main costs at most \(2(c+1)/B\) and all digits together at most \((c+1)S/B\), in the normalized Laurent regular constant. These latter costs sum to at most \(4S^2/2^S\). Therefore
\[
 f(0)/C\ge \frac1{2M(3M/(2c))^{2c}}-\frac{8S^2}{2^S}>0. \tag{3}
\]
To see strictness uniformly, at \(S_0=12(c+2), M_0=15c+24\le2S_0\), for c>=4 the ratio \(3M_0/(2c)<32\). Thus the base-2 logarithm of \(16 S_0^2 M_0(3M_0/(2c))^{2c}\) is less than \(17+3\log_2(c+2)+10c\le20+(23/2)c<S_0\). For c<=3 the ratio is less than 64, yielding \(17+3\log_2(c+2)+12c<24+12c=S_0\) because \(5^3<2^7\). The function \(2^S/[S^2(S+3c)^{2c+1}]\) strictly increases for integral \(S\ge S_0\): the denominator's next-step factor is bounded by \((1+1/S)^{2c+3}\le(1-(2c+3)/S)^{-1}<2\) via the binomial expansion. This proves (3). Retaining the factorial in this constant margin is essential for the linear rather than quadratic threshold.

## 5. Integer Bernstein conductor

Write \(b_i=[z^i]{\cal B}f/K^c\). From (2) and (3), \(b_0>0\), while for i>=1,
\[
 b_i\ge B/192\ge2^S/192>c(c+1)/2.
\]
At step i, assume all previous ordinary coefficients have been canceled. The current transformed coordinate is its ordinary \(t^i\) coefficient \(a_i\) divided by \(K^{c-i}\). It is nonnegative, so \(a_i\) is a nonnegative integer. Divide it into
\(q K^{c-i}+\sum_{h=0}^{c-i-1}d_h K^h\), with base-K digits. Use q copies of \(t^i(t+K)^{c-i}\) and one word \(t^i(t+K)^h(t+d_h)(t+1)^{c-i-h-1}\) for each nonzero digit (at i=c use a_i copies of \(t^c\)). The main word's normalized transform is exactly \(z^i\); each digit word has nonnegative transformed coefficients of sum one, and none below i. Thus earlier steps spend at most \(c(c+1)/2\) in any future coordinate; the reserve makes every step legal. Each step cancels exactly its target ordinary coefficient. At i=c the residual is zero. This supplies an actual integer, not fractional, representation of f. Restore the arm product to all these words and add the residue words constructed in Section 3.

For sharpness, reciprocity gives a zero at \(-R+1\), while a smaller cap makes every word have the same strict sign there. If r=s and c is even, N is even and a cap R-1 forces every contributing word to vanish there, so each derivative is nonpositive; the independently reviewed positive derivative identity contradicts this. Hence the stated cap is minimal.

## 6. Consequences and limits

In combination with the separate Agent 34 author-level theorem for a marked row of length \(R\ge12k^2\), where \(k=N-R=S+c\), this would give the sharp repaired cap whenever \(R\ge12(13c+24)^2\), for all aspect ratios (using the present theorem when \(S\ge12(c+2)\)). The all-aspect-ratio consequence is conditional on that separate theorem and is not asserted as independently verified here. The present proof does not address the remaining short-arm regimes outside its threshold, does not formalize all its analytic arguments in Lean, and makes no additional original-solution count. See [exact constructor](../sims/bernstein_four_run70.py) for finite exact regression of the new orientations, coordinate estimates, and conductor. Independent review, exact source-priority assessment for the new companion theorem, and further threshold improvement remain open.
