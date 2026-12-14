# Uniform sharp-cap theorem for long arms of every fixed interior core

**Agent 3, 2026-12-14. Complete author-level theorem for two long arms, and a fixed-core eventual corollary using the existing A70 theorem.** Independent review and external novelty pending. #4441, universal residual-budget lane. No original-problem count change.

## 1. Statements

Use the notation of the [general interior-core residue theorem](general-interior-core-residue-law-agent3.md). A NW puncture \(\lambda/(1)\) has arm lengths \(r,s\), nonempty interior partition \(\nu\) of size \(m\), \(R=\max(r,s), S=\min(r,s), n=R+S, N=n+m\). Define the explicit integers
\[
 E_m=100(m+1)^{m+3}(m+2)!,
 \qquad
 S_0(m)=\max\{2m!E_m,\ 20m\,m!\,2^m,\ 16(m+2)^2\}.
\]

**Theorem A (two long arms).** For every \(m\ge1\), every interior partition \(\nu\) of size \(m\), and every \(R\ge S\ge S_0(m)\), the normalized order polynomial \(N!\Omega_{\lambda/(1)}\) is a nonnegative integer sum of degree-\(N\) shift words with shifts in \(\{0,\ldots,R-1\}\). The cap \(R-1\) is sharp even over the reals. The threshold is uniform in the core shape and in the aspect ratio \(R/S\), and uses no extra normalization.

**Corollary B (every fixed core has a uniform eventual tail).** Using the existing [A70 quadratic fixed-defect theorem](quadratic-defect-conductor-agent70.md), the same sharp cap holds for all valid arm lengths with
\[
 R\ge 160(S_0(m)+m)^2 .
\]
Thus for each fixed interior size, the unresolved arm pairs lie in a **finite explicitly bounded** region. This is not a claim that the finite region has been solved. The threshold is deliberately coarse, not intended as a practical exhaustive-enumeration cutoff. Corollary B inherits the author-level status and independent-review dependency of A70's theorem; Theorem A does not use it.

For the empty interior (hook), all arms are already settled by the product of two chain polynomials.

## 2. Universal residue transport and normalization

By transposition we may take \(r=R,s=S\). Let \(L_j(t)=\prod_{i=0}^{j-1}(t+i), F_j=L_j/j!, B=\binom nS, P=N!/(n+1)!\), and use the scale
\[
 C_*=\frac{N!}{r!s!}=(n+1)PB\ \ge R^m B.
\]
This is a scale for estimates, **not** a rescaling of the final integer words. Since \(R\ge S\ge S_0(m)\), the height is \(R\): core-containing chains have length at most \(m+1\), whereas an arm has length \(R\). Put \(K=R-1\).

Write \(B_j=\binom Rj\binom Sj\), \(A_k=(k+1)^2B_{k+1}=rs\binom{r-1}k\binom{s-1}k\). Then \(\sum_j B_j=B\). The general residue theorem gives
\[
 H_k=\operatorname{Res}_{t=-k}\frac{N!\Omega_{\lambda/(1)}}{L_rL_s}
 =P A_k\Omega_{\nu/(1)}(1-k),\qquad 0\le k<S .
\]
Here \(H_0=P rs>0\). By reciprocity, for \(k\ge1\) its sign when nonzero is \((-1)^{m+1}\), and
\[
 |\Omega_{\nu/(1)}(1-k)|=\Omega^\circ_{\nu/(1)}(k-1)\le k^{m-1}.
\]
This includes \(m=1\) with empty core puncture.

Transport the residues by the degree-\((m+1)\) radix construction of the general theorem. At \(k=0\) use radix \(K\), main word \((t+K)^{m+1}\), at most \(m+1\) additional digit words. At \(k\ge1\) use radix \(k\) with positive offsets and shifts \(k-\mathrm{offset}\): the main word is \(t^{m+1}\), at most \(m+1\) additional digit words. For \(k=1\) the main word suffices. Each local full word has factor \(L_rL_s/(t+k)\) and thus exactly degree \(N\); its multiplicity is an integer.

After subtracting all these words and dividing by \(L_rL_s\) there is an integer polynomial \(f(t)=\sum_{j=0}^m c_j t^j\). Denote its real normalized coefficients \(b_j=c_j/C_*\). The aim is to prove \(c_0\ge0\), uniformly positive mass for the higher coefficients, and then complete the integer radix construction.

## 3. Uniform coefficient approximation

For \(1\le t\le m+1\) integral, fix a weak labelling of the interior core. Both arms are independent chains before their comparisons to the core are imposed. If the first \(w=\nu_1\) labels of the top arm and first \(\ell=\ell(\nu)\) labels of the left arm are all 1, all those comparisons are satisfied. Every admissible full labelling has one of the \(\Omega_\nu(t)\) core labellings. Consequently
\[
 \Omega_\nu(t)\frac{F_{r-w}(t)F_{s-\ell}(t)}{F_r(t)F_s(t)}
 \le \frac{\Omega_{\lambda/(1)}(t)}{F_r(t)F_s(t)}
 \le \Omega_\nu(t).
\]
Since \(w,\ell\le m\), \(R,S\ge2m+2\), the arm probability ratio is at least \(1-4m^2/S\). Indeed
\[
 F_{r-w}(t)/F_r(t)=\prod_{i=0}^{w-1}\frac{r-i}{r+t-1-i}
 \ge 1-\frac{2m^2}{r}
\]
by bounding each failure probability by \(2m/r\) and summing; the other arm is the same. Also \(\Omega_\nu(t)\le t^m\). The error in the middle quantity from \(\Omega_\nu(t)\) is therefore at most \(4m^2(m+1)^m/S\).

We must also bound the positive values of all transported local words divided by \(C_*L_rL_s\). In the following four estimates \(1\le t\le m+1\le K\), and \(B\ge\binom{R+2}2\ge R^2/2\).
* At \(k=0\) the main multiplicity is at most \(H_0/K^{m+1}\). Its normalized value is at most
\[
 (H_0/C_*)\,(1+t/K)^{m+1}/t
 \le 2^{m+1} S/B\le 2^{m+2}/S.
\]
Here \(H_0/C_*=rs/((n+1)B)\le S/B\).
* The at most \(m+1\) digit words at \(k=0\) have normalized total value at most
\[
 (m+1)(t+K)^{m+1}/(t C_*)\le(m+1)2^{m+1}R/B
 \le(m+1)2^{m+2}/S .
\]
* For all \(k\ge1\) the normalized main-word values sum to at most
\[
 \sum_{k\ge1}\frac{A_k}{(n+1)B}
 \frac{k^{m-1}t^{m+1}}{k^{m+1}(t+k)}
 \le \frac{4t^{m+1}}{n+1}
 \le \frac{4(m+1)^{m+1}}S .
\]
This uses \(A_k/k^2\le4B_{k+1}\).
* For all \(k\ge1\) the digit-word values sum to at most
\[
 (m+1)S(t+S)^m/C_*\le (m+1)2^m S/B
 \le (m+1)2^{m+1}/S.
\]

Combining these errors (and \(N!/(L_rL_s)=C_* /(F_rF_s)\)) gives the uniform bound
\[
 \left|f(t)/C_*-\Omega_\nu(t)\right|
 \le 100(m+1)^{m+2}/S,\qquad t=1,\ldots,m+1 .
\]
Both sides being polynomials of degree at most \(m\), Lagrange interpolation controls *every coefficient*. The coefficient absolute sum of the basis polynomial at point \(i\) is at most \(\prod_{1\le j\le m+1, j\ne i}(1+j)\le(m+2)!\), because its denominator is a nonzero integer. Summing over the \(m+1\) basis polynomials gives
\[
 |b_j-[t^j]\Omega_\nu(t)|\le E_m/S \quad(0\le j\le m).
\]

All coefficients of the straight core order polynomial are nonnegative by the classical Fomin--Kirillov--Macdonald formula; every coefficient of degree \(1,\ldots,m\) is strictly positive. For the latter, Proposition 4.1 of [Ferroni--Morales--Panova, arXiv:2503.16403v3](https://arxiv.org/html/2503.16403v3#S4) gives a positive linear coefficient for connected straight \(\nu\). In its nonnegative FKM word sum (Theorem 6.3 of that source) some word must then have exactly one zero shift, and all its other shifts are positive, so it contributes positively at every degree \(1,\ldots,m\). Also \(m!\Omega_\nu\) has integer coefficients and \(\Omega_\nu(1)=1\); hence
\[
 \frac1{m!}\le[t^j]\Omega_\nu(t)\le1,\qquad 1\le j\le m.
\]
It follows from \(S\ge2m!E_m\) that
\[
 \frac1{2m!}\le b_j\le 2\quad(1\le j\le m),\qquad b_0\le2.
\]
This does not yet prove the sign of \(b_0\); its limit is zero, not a positive core coefficient.

## 4. The constant term is positive: connected ideal lower bound

Write \(\Omega_{\lambda/(1)}(t)=a t+d t^2+\cdots\). The \(k=0\) derivative identity (also a special case of the original source's Proposition 4.1) gives \(a=r!s!/(n+1)!\). The coproduct coefficient identity of FMP Proposition 3.3 gives
\[
 d=\frac12\sum_{\varnothing\ne I\subsetneq \lambda/(1)\ {\rm ideal}}
 [t]\Omega_I(t)\,[t]\Omega_{(\lambda/(1))\setminus I}(t).
\]
Every summand is nonnegative by their skew linear-coefficient formula. Keep just the ideal consisting of the full top arm of length \(r\). It is a chain, linear coefficient \(1/r\); the complementary shape is straight with width \(w+1\) and length \(s\), linear coefficient \(w!(s-1)!/(s+w)!\). Thus
\[
 rs\,d\ge\frac{w!}{2(s+1)\cdots(s+w)}
 \ge \frac1{2(S+m)^m}.
\]

Let \(\mathcal H_j=\sum_{i=1}^j 1/i\). The constant in the Laurent series of \(\Omega_{\lambda/(1)}/(F_r F_s)\) at zero is
\[
 rs\,d-rs\,a(\mathcal H_{r-1}+\mathcal H_{s-1}).
\]
This follows from \(F_r(t)=\frac tr(1+\mathcal H_{r-1}t+O(t^2))\). Because \(rs\,a\le S/B\), \(\mathcal H_{r-1}+\mathcal H_{s-1}\le2R\), and
\[
 B=\prod_{i=1}^S(1+R/i)\ge(1+R/S)^S\ge2^{S-1}R/S,
\]
the subtracted harmonic term is at most \(4S^2/2^S\), uniformly even when \(R\) is much larger than \(S\).

We must deduct the constant contributions of the residue words:
* At \(k=0\) the constant of a local quotient is the \(m\)-th elementary symmetric function of its \(m+1\) shifts. The main-word contribution divided by \(C_*\) is at most \((m+1)H_0/(K C_*)\le2(m+1)/B\), since \(S\le R\) and \(K\ge R/2\).
* Its digit-word contributions are at most \((m+1)^2 K^m/C_*\le(m+1)^2/B\).
* At \(k\ge1\), every main word has all shifts zero, so its quotient has constant zero. All digit words combined have constants at most \((m+1)S^{m+1}/C_*\le(m+1)S/B\), as a word of \(m+1\) shifts bounded by \(k\) has constant at most \(k^m\) after division by \(t+k\).

Because \(B\ge2^S\) and \(S\ge m+3\), these three normalized costs together are at most \(2S^2/2^S\). Cancellation of the pole itself is exact; only these regular constants affect \(b_0\). We conclude
\[
 b_0\ge\frac1{2(S+m)^m}-\frac{6S^2}{2^S}>0.
\]
For the last inequality, \(S\ge16(m+2)^2\) implies \(2^S>12S^2(S+m)^m\). To check this at \(S_1=16(m+2)^2\), bound the right side by \(12\,2^m S_1^{m+2}\), whose base-2 logarithm is less than \(4+m+(m+2)(4+2(m+2))<S_1\). For larger integers \(S\), \(2^S/S^{m+2}\) increases, since \((1+1/S)^{m+2}<2\). This proves the claimed strict constant lower bound uniformly in aspect ratio.

## 5. All-degree integer radix completion

Now \(f\) has integer coefficients, \(0\le c_0\le2C_*\), and each higher coefficient lies in \([C_*/(2m!),2C_*]\). At a current degree \(d\) with \(1\le d\le m\), realize its current nonnegative integral constant \(c\) by degree-\(d\) products: write \(c=qK^d+\sum_{i=0}^{d-1}a_i K^i\), \(0\le a_i<K\). Use \(q\) all-\(K\) words and one word with shifts \(i\) copies of \(K\), \(d-1-i\) copies of 1, and \(a_i\), for each nonzero digit. Subtract these polynomials and divide the remaining polynomial by \(t\). Words from this stage will be multiplied by \(t^{m-d}\), preserving the full degree \(m\).

Every coefficient cost is nonnegative. For any coefficient of positive degree \(j\) in the current degree-\(d\) polynomial, the cost is at most
\[
 \binom dj( c/K^j+d K^{d-j}).
\]
As long as earlier stages have not failed, \(c\le2C_*\) because we only subtract nonnegative coefficients. Using \(K\ge S/2\), \(C_*\ge K^mB\), \(B\ge S^2/2\), and \(S\ge2m\), the cost divided by \(C_*\) is bounded by
\[
 2^m(2/K+m/B)\le 5\,2^m/S .
\]
For each original coefficient of degree at least 1 there are at most \(m\) preceding stages at which it has positive current degree. Their total normalized cost is at most \(5m2^m/S\le1/(4m!)\) by \(S\ge20m\,m!\,2^m\). Thus every coefficient remains nonnegative when it becomes the current constant; in fact those originating in positive degree retain at least \(C_*/(4m!)\) before being spent. Induction justifies the preceding bounds at all stages. At degree zero use its remaining nonnegative integer as the multiplicity of the empty word, multiplied by \(t^m\).

The resulting degree-\(m\) words give \(f\) exactly. Restore \(L_rL_s\), and add back the residue words. Every resulting term has degree \(N\), shifts in \([0,K]\), and integral nonnegative multiplicity. There is no rational rounding or normalization of the final answer. Reciprocity at the negative height root proves sharpness, as in the other companion theorems. This proves Theorem A.

## 6. The bounded-short-arm sector and research consequence

Suppose \(R\ge160(S_0(m)+m)^2\). If \(S\ge S_0(m)\), apply Theorem A. Otherwise \(S<S_0(m)\) and the height is \(R\), with defect \(k=N-R=S+m\ge2\). In fact \(R\) is the length of a marked row after transposition. The existing A70 theorem applies because \(R\ge160k^2\), proving the same sharp integer cap. This proves Corollary B with the indicated independent-review dependency.

The new theorem changes the nature of the arbitrary-NW-puncture investigation. One need not derive a separate unbounded analytic estimate for every fixed core; all cores of fixed size have an explicit eventual threshold, uniform in aspect ratio. The remaining substantive tasks are (i) independent review of the universal residue law and this tail argument, (ii) practical sharper finite boundaries or an all-core direct conductor, (iii) finite obstructions or certificates for cores of unbounded size, and (iv) non-NW geometry. The present enormous threshold is not a practical plan to enumerate every pair below it and does not settle the fully unrestricted conjecture.

No original-problem count change.
