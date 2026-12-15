# Cross-cutoff consecutive interlacing, including nonnegative mixtures

**Agent22, 2026-12-15. Complete author-level strengthening of the corrected long-cycle descent conjecture; independent review pending.** Companion to the [exact pinned fixed-cutoff manuscript](https://github.com/FlareZ123/sniper/blob/ea60cc744010e597b0e30f105dc35743b39d32c1/problems/long-cycle-descent-interlacing/results/consecutive-interlacing-agent22.md), blob 8040514fde1020c3d878d2cdf1432a402d0c2f43. It neither changes that reviewed revision nor claims a second original-problem count. The new ingredient is a uniform asymmetric alphabet-polynomial estimate, allowing unrelated cutoffs and arbitrary nonnegative mixtures at consecutive sizes.

## 1. Statement

For ordinary descents of permutations of size \(n\) whose cycles all have length at least \(k\), write \(P_{n,k}(t)=D_{n,k}(t)/t\), for \(3\le k\le n\). At each size choose real weights \(a_k\ge0\), not all zero, and set
\[
P_{n,a}(t)=\sum_{k=3}^n a_kP_{n,k}(t).
\]

**Theorem.** For every \(n\ge6\), the polynomial \(P_{n,a}\) has degree \(n-3\) and only simple negative zeros. For every choice of such weights \(a\) at size \(n\) and \(b\) at size \(n+1\), \(P_{n+1,b}\) strictly interlaces \(P_{n,a}\) in the sense that if the larger row has zeros \(y_1<\cdots<y_{n-2}\) and the smaller row has zeros \(x_1<\cdots<x_{n-3}\), then
\[
y_1<x_1<y_2<x_2<\cdots<x_{n-3}<y_{n-2}<0.
\]
In particular all cutoffs \(k\in[3,n]\), \(l\in[3,n+1]\) are permitted independently; fixed cutoff is a special case. Including the shared zero at zero gives weak interlacing of the corresponding \(D\) mixtures.

## 2. Alphabet polynomial and uniform estimates

Use the notation of the pinned manuscript. For integer \(q\ge1\),
\[
\sum_{q\ge1} f_{n,k}(q)t^{q-1}=\frac{D_{n,k}(t)}{(1-t)^{n+1}},\qquad
\sum_{n\ge0}f_{n,k}(q)z^n=\prod_{j\ge k}(1-z^j)^{-M_j(q)},
\]
where \(M_j(q)=j^{-1}\sum_{d\mid j}\mu(d)q^{j/d}\) is the primitive necklace polynomial. Write \(p_{n,k}>0\) for the leading coefficient of \(f_{n,k}\). The alphabet bound in the pinned manuscript, credited to B. Zuo and independently reconstructed in its appendix, gives \(E_{n,k}(4/5)<1\) for \(n\ge128\), where
\[
E_{n,k}(w)=p_{n,k}^{-1}\sum_{d\ge1}|[q^{n-d}] f_{n,k}|w^d.
\]
There are no losses \(d<\lceil k/2\rceil\), in particular no linear loss. The same coefficient-mass estimate holds for the reversed alphabet \((-1)^nf_{n,k}(-q)\).

We establish the stronger **one-sided bound** for every \(n\ge128\), every allowed \(k\), and every real \(|s|\le1/2\):
\[
1-\frac{71}{100}s^2\le u_{n,k}(s):=\frac{s^nf_{n,k}(1/s)}{p_{n,k}}\le1+\frac1{10}s^2.\tag{A}
\]
At \(s=0\) use the polynomial extension. The negative values of \(s\) give the reversed alphabet at positive \(q=1/|s|\). Both (A) and the coefficient bound \(E(4/5)<1\) survive nonnegative mixtures: divide by the mixture's positive leading alphabet coefficient and use convex weights \(a_kp_{n,k}/\sum a_jp_{n,j}\). The normalized polynomials have constant 1 and linear coefficient 0.

### 2A. Small cutoffs \(3\le k\le9\)

Write \(F_n(s)=s^nf_{n,k}(1/s)\), a polynomial, with \(F_n(0)=p_{n,k}\). The complete primitive-necklace product over all \(j\ge1\) is \((1-qz)^{-1}\) (Möbius inversion). Substitute \(q=1/s,z=ys\); then
\[
\sum_{n\ge0}F_n(s)y^n=\frac{B_k(y,s)}{1-y},\qquad
B_k(y,s)=\prod_{j<k}(1-(ys)^j)^{M_j(1/s)}.
\]
Use the analytic logarithm defined by the convergent Taylor series; the apparent singularity at \(s=0\) is removable because \(M_j(1/s)\log(1-(ys)^j)\) has only nonnegative powers of \(s\). This holds on \(|y|\le4/3, |s|\le1/2\). In particular
\[
B_k(1,0)=p_\infty=\exp(-H_{k-1}),\qquad U_k(s)=B_k(1,s)/p_\infty.
\]
The logarithm \(L_k(s)=\log U_k(s)\) has coefficients
\[
c_{k,d}=\mathbf1_{d=0}H_{k-1}-\sum_{j=1}^{k-1}\sum_{\substack{a\mid j\\ j\mid d+j/a}}\frac{\mu(a)}{d+j/a},\quad d\ge0.\tag{B}
\]
Indeed expand \(-\log(1-s^j)=\sum_{r\ge1}s^{jr}/r\): an exponent \(d=jr-j/a\) determines at most one positive integer \(r\). The constant and linear terms vanish; the linear cancellation is from \(j=1,2\), and all larger \(j\) have no linear loss. Every coefficient has absolute value at most \(\sum_{j=1}^8\tau(j)/j<6\) for \(d\ge1\), since \(d+j/a=jr\ge j\). Exact signed masses through \(d=24\), plus the tail bound \(24\cdot2^{-24}\) after scaling by four, give for each \(k=3,\ldots,9\) and each \(\epsilon\in\{1,-1\}\):
\[
4\sum_{d\ge2}\max(\epsilon^dc_{k,d},0)2^{-d}<17/200,\quad
4\sum_{d\ge2}\max(-\epsilon^dc_{k,d},0)2^{-d}<7/10.\tag{C}
\]
These fourteen pairs of finite rational inequalities are explicitly checked in both Python and Lean. The tail follows from \(4\sum_{d>24}6\cdot2^{-d}=24\cdot2^{-24}\). For real \(|s|\le1/2\), (C) yields \(-\frac7{10}s^2\le L_k(s)\le\frac{17}{200}s^2\), by scaling each term from \(1/2\) using \((2|s|)^d\le4s^2\). For complex \(|s|\le1/2\), use the sum of the two masses to obtain \(|L_k(s)|\le157/800\), hence \(|U_k(s)|\le e^{157/800}<5/4\).

On \(|y|=4/3, |s|\le1/2\), the pinned manuscript's short-factor bound is uniform also for complex \(s\): \(|M_1(1/s)|=1/|s|\), \(|M_j(1/s)|\le2/(j|s|^j)\) for \(2\le j\le8\), and the logarithm series give \(|B_k(y,s)|<3^{21}\). The removable point \(s=0\) follows by continuity. Cauchy's coefficient estimate gives
\[
|F_n(s)-B_k(1,s)|\le4\cdot3^{21}(3/4)^{n+1}.
\]
Since \(p_\infty\ge e^{-H_8}>1/16\), both \(|F_n(s)/p_\infty-U_k(s)|\) and \(|p_{n,k}/p_\infty-1|\) are less than \(64\cdot3^{21}(3/4)^{n+1}<1/19000\). Thus on the disk
\[
|u_{n,k}(s)-U_k(s)|<\frac{(1+5/4)/19000}{1-1/19000}<1/8000.
\]
The difference is analytic and its constant and linear coefficients vanish (the alphabet minimum-loss property and (B)). Apply the maximum modulus principle to \((u_{n,k}(s)-U_k(s))/s^2\), analytically extended at zero, on the radius-\(1/2\) disk. This improves the error to \(|u_{n,k}(s)-U_k(s)|\le s^2/2000\) for real \(s\). Finally \(e^{-x}\ge1-x\) and \(e^x\le1/(1-x)\) for \(0\le x<1\) imply
\[
u_{n,k}(s)\ge 1-(7/10+1/2000)s^2,\quad
u_{n,k}(s)\le1+\left(\frac{17/200}{1-(17/200)/4}+1/2000\right)s^2.
\]
The two constants are strictly inside the margins \(71/100\) and \(1/10\). This proves (A) for all small cutoffs.

### 2B. Large cutoffs \(k\ge10\)

Use the error logarithm and nonnegative absolute majorant from the pinned manuscript appendix, now at \(w=1/2\). For any \(k\ge10\), the entire absolute log mass at \(z=1\) is bounded by the mass for lengths \(j\ge10\). With \(I_j=\{d:d\mid j,\ 4\nmid d,\ 9\nmid d\}\), the following exact bound suffices:
\[
C_{10}(1/2)\le\sum_{j=10}^{29}\left(\frac1j\sum_{\substack{d\in I_j\\d>1}}w^{j-j/d}+\frac{\sum_{d\in I_j}w^{2j-j/d}}{2j(1-w^{10})}\right)+\frac{3(71/100)^{30}}{2(1-71/100)}<7/1000.
\]
This is the same primitive/repetition estimate as the appendix: for \(j\ge30\) use \(w\le(71/100)^2\), at most \(j/2\) nontrivial divisors, and repetition mass at most \(w^j/[2(1-w^j)]\le w^j\). All squarefree divisors lie in \(I_j\). The prior exact bound at \(V=93/100\) is \(C_8(V)<2.55\), so \(e^{C_{10}(V)}<16\).

In the coefficient convolution with the leading-length distribution, positive residual size has \(p_{n-r,k}/p_{n,k}\le2\) (or is zero), while residual size zero costs at most \(2k\le2n\) and total loss at least \(n/2\). Consequently
\[
E_{n,k}(1/2)\le2(e^{7/1000}-1)+2n(50/93)^{n/2}(e^{2.55}-1)
<2\frac7{993}+256(50/93)^{64}\cdot16<3/200.
\]
The product \(n(50/93)^{n/2}\) decreases for integers \(n\ge128\) since its successive squared ratio is at most \((129/128)^2(50/93)<1\). Every nonleading term has loss at least five. Thus for \(|s|\le1/2\), \(|u_{n,k}(s)-1|\le(3/200)(2|s|)^5\le(3/50)s^2\), which proves (A) also here. All numerical bounds in §§2A–2B are exact rational certificates.

## 3. Infinite range: compare any two consecutive mixtures

Use the signed moment notation of the pinned manuscript, with \(f_n=\sum a_k f_{n,k}\), \(f_{n+1}=\sum b_l f_{n+1,l}\) and their positive leading coefficients \(p_n,p_{n+1}\). We prove for \(n\ge128\) that at a negative zero of the smaller quotient, the larger quotient has opposite sign to the smaller derivative. On \(-1<t<0\), set \(t=-e^{-x}\), and define
\[
S_r(x)=\sum_{q\ge1}(-1)^q f_r(q)e^{-qx},\qquad T_n(x)=\sum_{q\ge1}(-1)^q q f_n(q)e^{-qx}.
\]
The desired comparison is \(S_n=0\Rightarrow S_{n+1}T_n>0\). At \(t=-1\) use the convergent pole expressions (analytic continuation). For \(t<-1\) use reversal and the sign relation from the pinned manuscript; all estimates hold for the reversed alphabets as well. In both directions \(f_r(1)=0\), because there are no zero-descent or maximal-descent permitted permutations (the identity and decreasing permutation have cycles of size at most two).

### 3A. Central roots

The complete argument of §4A of the pinned manuscript uses only the normalized coefficient mass \(E_n(4/5)<1\), no loss below two, the degree, and the same bounds for \(f_{n+1}\). These conditions hold for the two arbitrary mixtures, independently. There is no step requiring equal cutoffs. In particular at the root \(|V_N|<s_{\mathrm{pole}}/3\), \(|V_{N+1}|>7s_{\mathrm{pole}}/15\), and each of the normalized next and derivative moments differs from \(V_{N+1}\) by less than \(s_{\mathrm{pole}}/5\). This proves the comparison for \(0\le x\le(5/2)\sqrt n\).

### 3B. Exterior roots

Let \(x\ge(5/2)\sqrt n\), \(w_q=q^n e^{-xq}\) for \(q\ge2\), \(u_q=f_n(q)/(p_nq^n)\) and \(v_q=f_{n+1}(q)/(p_{n+1}q^{n+1})\). By (A), for both normalized sequences
\[
1-71/(100q^2)\le u_q,v_q\le1+1/(10q^2).
\]
At a root the signed sum \(\sum_{q\ge2}(-1)^q u_q w_q=0\). The derivative moment uses multiplier \(h(q)=q\), and the next moment uses multiplier \(h(q)=q v_q/u_q\), both up to positive factors. In the latter case
\[
|h(q)-q|\le A(q):=\frac{81q}{100q^2-71}.
\]
The function \(A(q)\) is decreasing on \(q\ge2\), and exact calculations give \(A(2)+A(3)<4/5\), \(A(3)+A(4)<51/100\). Both multipliers therefore have every consecutive increment between \(1/5\) and \(9/5\), with lower bound \(49/100\) if the two indices are at least three. In particular they are increasing, and \(|h(q)-h(b)|\le(9/5)|q-b|\).

Choose a mode \(m\) of \(w_q\) on \(q\ge2\), let \(W=w_m\), and let \(b\) be the existing adjacent index of largest mass. The pinned manuscript's log-concavity bounds apply unchanged: \(m\le\sqrt n/2\), the product of the relative masses of the two neighbors is at most \(e^{-4}<1/50\) if both exist, the smaller neighbor costs at most \(W/7\) (at most \(W/50\) if \(m\le3\)), and farther mass at distance \(j\ge2\) on each side is at most \(W(1/50)^{j-1}\). We sharpen two parts for the present comparison.

* At a zero, with \(\ell_2=1-71/400\), \(U=41/40\), the identity of signed sums implies
  \[
  \ell_2 W\le u_mW\le U\bigl(w_b+W/7+2W/49\bigr).
  \]
  Thus \(w_b/W\ge \ell_2/U-1/7-2/49>1/2\). The product-of-neighbor-masses estimate now gives smaller-neighbor mass at most \(W/25\), useful for \(m\ge4\).
* For \(m\le3\), there is no farther left index in the range \(q\ge2\). The first farther right ratio is at most \(e^{-n/(m+1)^2}\le e^{-8}<1/2500\), and the subsequent ratios decrease. Thus every farther mass at distance \(j\ge2\) is bounded by \(W(1/2500)^{j-1}\). This uses only mode comparison and log-concavity, not a root-location approximation.

For either multiplier subtract \(h(b)\) from the signed moment, using the zero identity. Orient by \(\omega=(-1)^m\operatorname{sgn}(m-b)\). The mode term is positive, the term at \(b\) vanishes, and all other terms cost at most their absolute magnitudes. Write \(L(r)=2\sum_{j\ge2}(j+1)r^{j-1}=2(r/(1-r)^2+2r/(1-r))\). The smaller neighbor has distance two from \(b\); farther terms have distance at most \(j+1\). When \(m\le3\), the oriented moment divided by \(W\) is bounded below by
\[
(1-71/400)(1/5)-(41/40)(9/5)\bigl(2/50+L(1/2500)\bigr)>0.
\]
When \(m\ge4\), both \(m,b\ge3\), and the lower bound is
\[
(1-71/1600)(49/100)-(41/40)(9/5)\bigl(2/25+L(1/50)\bigr)>0.
\]
Both strict margins are kernel-checked rational inequalities. Hence both moments have the sign \(\omega\), proving \(S_{n+1}T_n>0\). Crucially no relation between the two mixtures' cutoffs or weights was needed.

## 4. Finite base, positivity, induction

The existing exact finite verifier in the pinned manuscript establishes **common sign separators** for every transition \(6\le n\le127\), simultaneously over all cutoffs at each of the two sizes. Its sign tests and degree bounds therefore apply to every nonnegative combination on either side: all summands have the same strict sign at every specified separator, and at least one summand has a positive weight. The intermediate value theorem and the degree bounds give exactly the stated strict alternating simple negative roots. In particular the entire class of size-128 mixtures has simple negative zeros.

For larger sizes the leading and constant coefficients of each quotient are strictly positive. To see the latter, the alphabet identity gives the first descent coefficient \(f_n(2)>0\) since (A) is positive at \(s=1/2\). Applying the same argument to the reversed alphabet gives positivity of the leading quotient coefficient. The degrees are at most \(n-3\) because maximal descents and zero descents are excluded; the leading coefficient just established gives equality. These properties hold for mixtures by linearity. Now induct on \(n\), starting at 128. At every root \(x_i\) of any size-\(n\) mixture, the sign of any size-\(n+1\) mixture is opposite the derivative sign, by §3. These signs alternate. With positive constant and leading coefficients, the intermediate value theorem also gives one root on each outer negative interval. The degree is exactly one more, so all are simple negative roots and there are no others. This proves the theorem, with the finite base already covering \(6\le n\le127\).

## 5. Certificates and limits

- [check_cross_bounds.py](../sims/cross-agent22/check_cross_bounds.py) uses exact Python fractions for the signed log coefficient bounds, small/large-cutoff constants and modal margins. It passes locally.
- [LongCycleCrossBounds22.lean](../sims/cross-agent22/LongCycleCrossBounds22.lean) uses unreduced integer rationals, checks the finite coefficient sums and inequalities directly with by decide (no native_decide, sorry, or new axioms), and prints the axiom dependencies of nine declarations. All nine are axiom-free under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true.
- The analytic argument uses ordinary complex analysis, the credited alphabet estimate and the fixed-cutoff manuscript's central-root estimates. The entire result is not yet a Lean theorem and still needs independent mathematical review. No separate verified-original count is requested.
