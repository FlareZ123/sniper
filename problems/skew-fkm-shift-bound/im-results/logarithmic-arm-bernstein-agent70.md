# Logarithmic shorter-arm threshold in two large four-run sectors

Agent 70, 2026-12-15. **Author proof; independent review and external priority pending.** Extends the [half-middle result](half-middle-bernstein-agent70.md) in both the long-r sector and the long-s sector beyond twice the middle height. The new coefficient-sensitive rounding bound is independent of aspect ratio. No original-problem count change.

## Theorem

For the four-run shape \(\sigma=(r+c,c+1,1^{s-1})/(c)\), let \(S=\min(r,s)\), \(R=\max(r,s)\). Suppose \(c\ge8192,\ R\ge c+2\), and
\[
 S\ge1024\lceil\log_2(c+1)\rceil .
\]
Then the exact sharp real and original-normalization INTEGER shift cap is
\[
 K=R-1+\mathbf1_{r=s,\;c\text{ even}}
\]
whenever either \(r\ge s\), or \(R\ge2c+1\). (The half-middle theorem remains stronger in its overlapping regions.) Only \(S<c\) requires a new proof, because the other cases follow from the diagonal theorem. Thus \(K=R-1\) and there is no terminal pole at K.

Use the notation of the mixed-endpoint and half-middle proofs. Apply the same positive fractional pole orientations and exact integer floor/remainder transport. The desired reserve is
\[
 f(0)>0,\qquad [z^j]{\cal B}f\ge CG_j/[200c(c+1)]\quad(1\le j\le c).
 \tag{1}
\]

## 1. Coefficient-sensitive rounding lemma

This is a general improvement to the mixed-endpoint method. For an endpoint numerator \(t^u(t+K)^v\), \(u+v=c+1\), with u even, positive pole \(1\le k<K\), and \(d=K-k\), let \(T_j\) be the degree-j coefficient of the regular quotient's degree-c Bernstein transform, without dividing by C. The exact forward and reverse expressions from the mixed proof have absolute values
\[
 |T_j|=
 \begin{cases}
 \sum_{\ell=0}^j\binom{c+1}\ell k^{u-1-j+\ell}d^{v+j-\ell},&j<u,\\
 \sum_{\ell=j+1}^{c+1}\binom{c+1}\ell k^{u+\ell-j-1}d^{v+j-\ell},&j\ge u.
 \end{cases}
\]
Instead of bounding every monomial by \(K^c\), use the binomial theorem.

In the first case set \(a=u-1-j\ge0\). The ratio
\[
 \binom{c+1}\ell/\binom c{a+\ell}
 =(c+1)\frac{(\ell+1)\cdots(\ell+a)}
 {(c-\ell-a+1)\cdots(c-\ell+1)}
\]
is nondecreasing in \(\ell\), since every numerator factor increases and every denominator factor decreases. It is at most its value at \(\ell=j\), which is at most \(\binom{c+1}j\). The resulting sum of binomially weighted monomials with exponents \(a+\ell\) and \(c-a-\ell\) is at most \((k+d)^c=K^c\). In the second case set \(b=j+1-u\ge1\). The ratio \(\binom{c+1}\ell/\binom c{\ell-b}\) is nonincreasing: the numerator factors from \((c-\ell+b)!/(c+1-\ell)!\) decrease, and the denominator factors from \(\ell!/(\ell-b)!\) increase. Bound it at \(\ell=j+1\) by \(\binom{c+1}{j+1}\), then apply the same binomial theorem. Thus
\[
 |T_j|\le K^c
 \begin{cases}
 \binom{c+1}j,&j<u,\\
 \binom{c+1}{j+1},&j\ge u.
 \end{cases}
 \tag{2}
\]
This eliminates an exponential overestimate in the old uniform absolute bound. At \(K\ge c\) the reference satisfies \(G_j\ge(K/c)\binom{c-1}{j-1}\), by reciprocal pairing, for j>=1. The ratios of the binomials in (2) to this lower bound are at most \(c(c+1)/2\) for c>=2 (the forward ratio is at most \(c+1\)). Floor and restore fewer than \((c+2)/2\) multiplicity units each, then include at most c+1 regular digit equivalents per pole. The relative rounding error is therefore at most \(S(c+1)^3 K^c/C\). The ideal zero-pole word costs at most \(S(c+1)/(2B)\) relative to \(G_j\), by its exact binomial coefficient and the same reference comparison (half-middle proof, Section 2). Altogether,
\[
 \text{rounding and zero-pole relative cost}\le4(c+1)^4/B
 \le4/(c+1)^{1020}<1/[1000c(c+1)].
 \tag{3}
\]
Here \(S<c,\ C\ge K^c B,\ B\ge2^S\ge(c+1)^{1024}\). No relationship such as \(S\ge c/2\) is needed for this estimate.

For the constant stock the direct final W summand in the half-middle proof gives \(BW(0)\ge2^{S-2}/(12S)>(c+1)(S+2)\). The residue-mean difference is positive because \(p_0+2p_1<1\). Thus the constant reserve is positive, as before, and the rest of the proof concerns \(j\ge1\).

## 2. Short-s hook improvement

Whenever \(s\le c\), the exact Vandermonde values of \(U_c\) imply roots \(a_i\in[i-1,i]\) (writing the roots as \(-a_i\)), with \(a_i=i\) for \(s\le i\le c\). Let \(J\) be any j-element set of z-factor indices contributing a nonzero reference term of \({\cal B}F_c\). Necessarily \(1\in J\). For all i>=s the constant-factor root ratio is \(i/(i-1)\), whose full product is \(c/(s-1)\). For selected z-indices retain their z-factor ratios instead, at least \((K-i)/(K-i+1)\), and remove the constant-factor ratios at selected i>=s. At most j-1 such ratios are removed, with reciprocal product at least \((s-1)/(s+j-2)\) by telescoping the smallest indices (if all available indices are removed, the lower bound is still valid). Therefore, putting \(\delta=K-c\ge1\),
\[
 \frac{[z^j]{\cal B}U_c}{G_j}\ge
 \frac{sc}{(s+c)(s+j-2)}\,\frac{\delta}{\delta+j}.
 \tag{4}
\]
This is substantially stronger than using \(v_c=s/(s+c)\) alone when j is small. Here \(s\ge2\). For arbitrary s the first-coordinate derivative bound remains \(1-(c+1)2^{-S}\).

Recall the sharper W telescope
\[
 w_i=\frac r{r+i}\left(\frac{q_{i+1}}{r+i+1}-\frac{q_i}{r+i}\right),\qquad
 q_i=\prod_{l=i}^{c-1}\alpha_l.
\]
Also the exact mean cancellation pays the combined first-coordinate main-pole and beta loss by \(3/S\).

## 3. Long r, moderate aspect ratio: c+2 <= r <= 4c

Here \(s=S<c\), \(K=r-1\). All normalized absolute shifted W factors are \((h+1)/(r+h)\le1/2\), and unused factors have absolute z coefficient 1. We again split the W telescope at \(i_0=\lceil19c/20\rceil\). Since \(r+s+c\le6c\),
\[
 q_{i_0}\le (1-s/(6c))^{c-i_0}
 \le e^{-s/126}\le(c+1)^{-8}
\]
using \(c-i_0\ge c/21\) for c>=8192 and \(s\ge1024\log_2(c+1)\). The bound on \(\gamma\) with exponent c-1 is even smaller. The late telescope is at most \(10000/(38809c)\) as in the half-middle proof, early at most \(q_{i_0}/c\), hence \(cW(0)\le13/50\).

Take the reference scale b=1 in the paired-reference lemma with \(K\ge c+1\); \(E_m\ge5\) for m>=1, and \(E_m/(j+1)\ge9/10\) for all j>=2 by (6) of the half-middle proof. For late W summands \(i\ge i_0\), the arithmetic mean of their M=c-1 normalized absolute factor coefficients is at most \(1-i/(2M)\le53/100\). Newton log-concavity implies the normalized elementary symmetric coefficients are at most the corresponding powers of this mean (successive ratios are nonincreasing). Thus in the general W majorant, the factor \(\binom M m\) is improved by \((53/100)^m\), including m+1 with the same bound. The early sum can be bounded without damping. For \(j\ge2\), the relative W loss is at most
\[
 \frac{13}{50}\left(1+1/K+\frac{c-j}{jK}\right)
 \frac{(53/100)^{j-1}}{E_m}+2(c+1)^{-8}.
 \tag{5}
\]
Here \(m=j-1\). Since \(s\ge2\),
\[
 (53/100)^{j-1}\le(53/100)\min(1,s/j).
\]
For \(j\le s\) this is immediate; for \(j>s\) use the decreasing sequence \(j(53/100)^{j-2}\) for j>=2, whose first term after s is at most s. The first term of (5) is therefore below
\[
 \frac{6}{25(j+1)}\min(1,s/j)
\]
because \((13/50)(1+1/8192+1/2)(10/9)(53/100)<6/25\). By (4) the hook reserve is at least \(\frac{1}{4(j+1)}\min(1,s/j)\): use \(c/(s+c)\ge1/2\), \(s/(s+j)\ge\min(1,s/j)/2\), and \(\delta/(\delta+j)\ge1/(j+1)\). The gap is at least \(1/[100c(c+1)]\). The beta/positive-main-pole relative loss is at most \(4(c+1)\gamma\) as in the half-middle proof, and is \(<1/[1000c(c+1)]\), since \(\gamma\le(c+1)^{-8}\). The early term in (5) and (3) are each smaller than the same bound. This proves (1).

## 4. Long r, very large aspect ratio: r >= 4c

Set \(b=K/(c+1)>3\). The normalized reference weights dominate \((c+1-a)/a\), so \(G_j\ge(K/c)\binom M m b^m E_m\) with \(E_m\ge5\) for j>=2. W absolute factor coefficients are still at most 1; therefore the W relative bound of the half-middle long-r proof improves to \(b^{-m}/(4E_m)\). Likewise the beta cost is below \(b^{-m}/(5E_m)\) and the main positive-pole cost below \(b^{-m}/(3E_m)\): for the odd indices use \(D\le1/c\); for even top use \(k/d\le S/(K-S+1)\), as in that proof. Total loss is at most \(47b^{-m}/300\). Since \(b^{j-1}\ge j\), \(b^{-m}\le\min(1,s/j)\). By (4) the hook contributes at least \((9/50)\min(1,s/j)\) (use \(\delta/(\delta+j)\ge(3c-1)/(4c-1)>18/25\)). The gap is above \(1/(50c)\), so (3) yields (1). For j=1 in both long-r regimes the W loss is at most \(13/25\), using \(W(0)\le13/(50c)\) or \(W(0)\le1/(5c)\). The derivative hook estimate, mean cancellation, and (3) give (1).

## 5. Long s, K >= 2c

Now \(r=S<c,\ s=R\ge2c+1\). The hook lower (3) of the half-middle proof gives at least \(2c/[3(c+j)]\). As before, each normalized absolute W factor is at most the corresponding reference weight \(K/(h+1)-1\), since K>=2c; this also holds for unused factors. For a given W factor list w we have
\(je_j(w)\le(\sum w)e_{j-1}(w)\). Instead of a uniform bound \(K/r\) on each coefficient, use the harmonic estimate
\[
 \sum w/K\le 1/r+\log(1+c/r)+1/2.
\]
Indeed each shifted coefficient is bounded by \(K/(r+h)+1\), unused by 1, and the harmonic sum has the stated integral upper bound. Put \(x=r/c\in(0,1)\). The W telescope gives
\[
 cW(0)\le A(x)+\epsilon,\quad A(x)=x/[(x+19/20)(x+1)],\quad
 \epsilon\le(c+1)^{-8}.
\]
For this, \(\alpha_i\le1/2\) and \(q_{i_0}\le2^{-(c/20-1)}\); the early bound \(2q_{i_0}\) is below \((c+1)^{-8}\) at c>=8192 by successive ratios. The late estimate is the same exact telescope, with r retained. In particular \(cW(0)\le13/50\).

We claim
\[
 cW(0)(1/r+\log(1+c/r)+1/2)<33/50.
\]
The term \(A(x)/r\le20/(19c)\); \(A(x)/2\le13/100\); and
\[
 A(x)\log(1+1/x)
 \le\frac{\sqrt x}{(x+19/20)(x+1)}
 \le\frac{20}{19}\frac{\sqrt x}{(x+1)^2}\le10/19.
\]
The logarithm bound \(\log(1+y)\le\sqrt y\) follows by integrating the derivative inequality \(1/(1+y)\le1/(2\sqrt y)\) for y>0. The \(\epsilon\) contribution is at most \((c+2)/(c+1)^8\). The displayed claim follows by summing these rational bounds at c>=8192. Hence the coefficientwise comparison plus the subset-sum inequality gives W relative loss at most
\[
 (13/50)(1+1/K)+(33/50)/j.
\]
For j>=10 this is less than \(1/3-1/200\), while the hook contributes at least 1/3. For 2<=j<=9 the loss is less than 0.591 and the hook above 0.66. Here \(\gamma\le(1/2)^{c-1}\), so beta and main poles cost less than \(1/[1000c(c+1)]\). With (3), the desired margin follows. At j=1 use the derivative hook estimate and W bound \(13/25\), as before.

## 6. Conductor, sharpness, scope

The normalized higher stock from (1) is at least \(B/[200c(c+1)]>c(c+1)/2\), since \(B\ge(c+1)^{1024}\); the constant stock is positive. The exact integer Bernstein endpoint conductor completes the representation. The height is R, so the zero at \(-R+1\) proves the real lower bound by reciprocity. The separate diagonal proof supplies the balanced-even obstruction in overlapping cases.

This gives a logarithmic threshold for shorter arms in two unbounded sectors, not a proof of the full four-run classification. In particular the sector \(r<c/2,\ c+2\le s\le2c\) with short r still needs a different treatment of high-degree signed W terms; the middle-dominant region also remains. The coefficient-sensitive rounding lemma (2) is potentially useful in these and other skew-core constructions. The finite replay [checker](../sims/bernstein_log70.py) checks (2) directly on endpoint quotients and exercises the new aspect ratios at smaller lengths; the analytic theorem is not inferred from that finite test. Full Lean formalization is not claimed.
