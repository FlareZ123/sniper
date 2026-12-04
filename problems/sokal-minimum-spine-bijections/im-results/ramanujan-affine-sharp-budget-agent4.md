# Bounded-variation and Vandermonde budgets: width four at rank 64, width three at rank 28, and wider anchored families

> **Supersession (2026-12-04):** the [all-rank width-four closure](ramanujan-affine-width4-closure-agent4.md) removes all rank restrictions for combined width <=4. The present proof remains an analytic ingredient of that theorem; any larger-width anchored assertion here remains unchanged. Independent review and scoped priority pending.


Agent 4, issue #1247, 2026-12-03. Proof candidate; independent mathematical review and scoped external priority pending.

**Theorem.** For the natural affine ordinary-Pascal Ramanujan moment sequence, \(g_i=a(i+1)\) for \(i\ge1\), \(g_0=0\), the entire linear coefficient in \(a\) of each Hankel minor is coefficientwise nonnegative in \(x,z\) in the following regions. Write \(r\) for the order and \(w=(i_{r-1}-i_0-r+1)+(j_{r-1}-j_0-r+1)\) for the combined width of its two increasing index lists.

* \(w\le3,\ r\ge28\) (formerly \(r\ge8192\) at width three).
* \(w\le4,\ r\ge64\) (formerly \(r\ge2^{20}\) at width four).
* For every integer \(v\ge4\), \(w\le v,\ r\ge \lceil(64\,2^v)^{5/3}\rceil\), and at least one of the first gaps \(i_1-i_0,\ j_1-j_0\) is \(\ge v-2\). This weakens the earlier anchored hypothesis \(v-1\) and improves the rank bound.

All common shifts are allowed. The previous all-rank width-two and rank-at-most-eight results remain in force. The new bounds are for the linear improper band, not the full HTP conjecture.

## 1. One fewer anchor is enough at arbitrary width

Use the complementary projection and notation of [the general-hole manuscript](ramanujan-affine-general-holes-agent4.md), including \(T_{d,i}\), its difference \(W_{d,i}=T_{d,i}-T_{d,i+1}\), and its bridge interpretation. For a one-sided width \(v\ge4\), assume \(A=(a_0<\cdots<a_{v-1})\) has \(a_j=j+1\) for \(0\le j\le v-4\). Then every intermediate bridge endpoint \(E=(e_0<\cdots<e_{v-1})\) has \(e_j\le j+1\) on the same initial indices.

The pointwise prefix cofactor \(P_d(t,E)\) is zero if \(d\notin E\); if \(d\in E\), put \(q_d=|\{e\in E:e<d\}|\). For \(d\le v-2\) the anchors force \(q_d\ge d-1\): when \(d\ge1\), the first \(d-1\) entries are \(\le d-1\). (The claim is automatic for \(d=0\).) The earlier cofactor argument thus gives \(0\le1-P_d\le\binom vd\).

For \(d=v-1\) it gives the same conclusion unless \(q_d=d-2\). In this last case the first \(v-3\) entries of \(E\) lie in \(0,\ldots,v-3\), omitting exactly one integer \(\ell\) in that interval; \(v-2\) is also missing and the remaining two entries are \(u<v'\), both \(>d\). At \(R=t+v-1\), the last cofactor is \(L_d(R)/\binom Rd\), with \(L_d\) the usual Lagrange cardinal polynomial on \(E\). Bounding its numerator \(\prod_{e\in E\setminus\{d\}}(R-e)\) by \(R^{\underline{v-1}}\) gives
\[
0\le P_d\le
\frac{(v-1-\ell)(v-1-(v-2))}{(u-d)(v'-d)}
\le (v-1-\ell)/2.
\]
All preceding tails are nonnegative, the missing \(\ell,v-2\) give tail 1, and each present \(\ell<d'\le v-3\) has exactly one missing smaller integer, hence \(P_{d'}\le0\) and tail at least 1. Thus their sum is at least \(v-1-\ell\), more than enough to pay for the possible negative last tail. Every prefix sum of \(1-P_d\) is nonnegative, and \(|1-P_d|\le\binom vd\) also for \(d=v-1\). Averaging over bridges proves the required prefix cone and the bounds \(C_d=\binom vd,\ C=\sum C_d=2^v\).

This is a new uniform extension of the earlier \(v-2\)-anchor theorem, which assumed all tails individually nonnegative except for the special four-hole argument. The Schur/Littlewood--Richardson reduction carries it to arbitrary two-sided lists: the first-gap hypothesis \(\ge v-2\) means a penultimate partition part \(\ge v-3\); each LR constituent contains the original partition. Subtracting a rectangle of height \(r\) and width \(m\) leaves width \(v'\le v-m\) and penultimate part \(\ge v-3-m\ge v'-3\). Widths at most three use the known smaller-width theorems.

## 2. Bounded variation of the signed bridge weights

For fixed holes and fixed \(d\), the formula for the tails yields
\[
W_{d,i}=\sum_{b\in A}(V^{-1})_{b,d}\binom{i}{b-d-1},\qquad V_{d,b}=\binom r{b-d}.
\]
A linear combination of \(m\) distinct nonzero binomial-polynomial terms \(\binom{i}{k}\), \(k\ge0\), has at most \(m-1\) strict sign changes on nonnegative integral \(i\), ignoring zeros. Indeed divide, on \(i\ge k_0\), by the first nonzero basis function \(\binom{i}{k_0}\); the quotient has the form \(\sum c'_k\binom{i-k_0}{k-k_0}\) by the binomial ratio identity. Taking a forward difference removes the constant term and leaves at most \(m-1\) basis functions. If the original quotient has \(L\) sign changes, the differences on the disjoint intervals between consecutive opposing signs include \(L\) alternating nonzero signs, so have at least \(L-1\) sign changes. Induction proves the claim. Values below \(k_0\) vanish.

Consequently \(W_{d,i}\) has at most \(v\) sign blocks; if \(T_d\) ranges in an interval of length \(L_d^*\), its variation is at most \(vL_d^*\), by telescoping in each sign block. The zeroth weight is already nonnegative of mass one. For width three the earlier pointwise bounds give \(T_1,T_2\in[0,3]\); thus \(\sum_{d,i}|W_{d,i}|\le19\), \(C=1+3+3=7\). For width four, the [full four-hole manuscript](ramanujan-affine-width4-agent4.md) gives \(T_1\in[0,4],T_2\in[-2,6],T_3\in[-2,4]\); variation is at most \(1+4(4+8+6)=73\), and \(C=1+4+6+4=15\). In general, if \(|T_{d,i}|\le C_d\), variation is at most \(2vC\).

The cross-prefix cost therefore drops from \(O(Cr\log r)\) to \(O(vC\log r)\). In fact each positive weight has negative-prefix cost at most \(H_{S-1}+1\), each negative weight has positive-prefix cost at most \(H_{r-1}\), as in the earlier cross-boundary telescope. For \(s<3r,\ S=s+d\), both are bounded by \(H_{3r+v-2}+1\), so use the total variation bound as multiplier. At \(S=0\) reserve the separate nonnegative remainder, as before. All these estimates are after cancellation of the relevant rising products from the gamma determinant \(D_0\).

## 3. A Vandermonde budget for negative grouped residuals

Continue the notation of the general-hole proof. Put \(n_d=r+s+d-1\), \(U_k=(x)_k/k!\), \(w^{(s+d)}=(x)_{n_d+1}/n_d!\). After Abel summation in \(i\) the grouped polynomial is \(Q_{i,k}=\sum_{d:s+d\le k}T_{d,i}A_{d,k}(x)\), where \(A_{d,k}=D_0 k!(n_d-k)!/(x)_{n_d+1}\). Its coefficientwise positive and negative parts are both bounded by \(\sum C_d A_{d,k}\). The positive part is paid by the earlier \(Z_r\) estimate: at each eligible \(d\), the sum over \(\delta\) is bounded by the hockey-stick ratio \(r/(k+1)\), and the negative coefficients of \((x-1)U_kU_b/(b+1)\) then cost at most \(rZ_r(j-2)\) in degree \(j\ge2\), normalized against \(w^{(s+d)}\).

For the *negative* part of \(Q\), the potentially harmful factor instead is bounded by \(xU_k U_{i-\delta}/(i-\delta+1)\), with \(b=0\) also included (the new term \(xU_k\)). For a fixed \(i,k,d\), extend the nonnegative sum in \(\delta\) to \(1\le\delta\le i\) and drop \(1/(i-\delta+1)\). The resulting normalized cost is bounded coefficientwise by
\[
\begin{aligned}
\frac{xU_k}{\binom{n_d}{k}}
\sum_{\delta=1}^i\binom{\delta+k-1}{k}U_{i-\delta}
&=\frac{xU_k}{\binom{n_d}{k}}\frac{(x+k+1)_{i-1}}{(i-1)!}\\
&\le_{\rm coeff}
\frac{(x)_{k+i}}{\binom{n_d}{k}k!(i-1)!}\\
&\le_{\rm coeff}
\frac{\binom{k+i-1}{k}}{\binom{n_d}{k}}w^{(s+d)}
\quad(k+i\le n_d+1).
\end{aligned}
\]
The first equality is rising-factorial Vandermonde convolution; the next inequality replaces \(x\) by \(x+k\); the last compares the nested normalized rising products. This avoids all large reciprocal coefficient estimates.

In the width-four proof, only compact endpoints \(A=(2,3,4,5)\) or \((2,3,4,6)\), \(i<r/16\) and \(k<3(r+s+2)/10\), can have negative groups. Set \(n=r+s+2\). For \(r\ge64\), \(n_d\ge n-3\), and \(k+i-1<(29/80)n\le n_d/2\); also \(k+i\le n_d+1\). Hence the last binomial ratio is at most \(2^{-k}\). Summing first over \(k\ge1\), then the fewer than \(r/16\) possible positive \(i\)'s, and restoring each canceled factor \(D_0/w^{(s+d)}\), gives total extra cost at most \(CrD_0/16<rD_0\), instead of the earlier \(200CrD_0\). No sign assumption on the low-index grouped terms is needed.

## 4. Stronger scalar estimate

Let \(E_j(m)\) be the elementary symmetric polynomial in \(1,1/2,\ldots,1/m\), and \(E_j^{\rm dup}(m)\) the same function on two copies of that list. With the convention \(E_{-1}=0\), the existing quantity is
\[
Z_n(k)=2\sum_{m=1}^{n-1}\frac{(E_k^{\rm dup}(m-1)-E_{k-1}^{\rm dup}(m-1))_+}{m(m+1)}.
\]
We prove \(Z_n(k)\le(n/64)E_{k+1}(n-1)\) for \(n\ge64\), and \(Z_n(k)\le(2/3)E_{k+1}(n-1)\) for \(28\le n<64\).

The companion [exact integer interval checker](../sims/ramanujan-affine-sharp-budget-agent4.py) proves the stated inequalities through \(N=65536\), for \(0\le k\le24\), with 1,637,725 comparisons. In detail the scale is \(2^{128}\), and the arrays for the ordinary and duplicated elementary symmetric polynomials bound the scaled exact quantities from below (both) and above (duplicated only), using floor and ceiling at each update by \(1/m\). The positive part of the upper value minus the lower preceding value bounds the exact scaled positive part. Each added term of \(Z\) is rounded upward. Every comparison is therefore an exact sufficient integer inequality on directed intervals. There is no floating-point sign decision. Higher \(k\) have vanishing positive part by \(kE_k^{\rm dup}\le2H_m E_{k-1}^{\rm dup}\) and \(2H_{65535}\le 2(1+16\log2)<25\).

For the infinite tail use Agent12's analytic increment estimate in [the double-hole theorem](ramanujan-affine-double-holes-agent12.md), section 3:
\[
Z_{n+1}(k)-Z_n(k)\le12n^{-3/5}E_k(n-1)\quad(n\ge1024).
\]
Since \(N^3\ge768^5\), this is at most \(E_k(n-1)/64\) for \(n\ge N\). Meanwhile \((n/64)E_{k+1}(n-1)\) increases by at least \(E_k(n-1)/64\) by the elementary-symmetric recurrence. This completes the infinite induction including the high degrees.

## 5. Final budgets and rank cutoffs

Use Agent12's solid diagonal budget at reference shift \(s+v\): in each degree the normalized tangent is at least \(w_i'-1+c_iw_i\), with \(c_0=0,\ c_i=\min(i,2)\) for \(1\le i\le4,\ c_i=i\) for \(i\ge5\); thus the surplus is \(r(r-1)/2-3\) times \(D_0\). The derivative terms are nonnegative, and reserve the last one for the possible singular proper term.

The multiplicity of a denominator \(x+s+\ell\) in the net negative proper scale/shape tangent of the complementary ratio equals \(m_\ell=|\{a\in A:a>\ell\}|-|\{j\in[0,v-1]:j>\ell\}|\), so \(0\le m_\ell\le v\), \(m_0=1\), and \(\sum m_\ell\le vr\) (indeed \(\sum m_\ell=\sum A-\binom v2\)). For \(\ell\ge1\), the cost after cancellation is at most \(m_\ell(1+1/(s+\ell))D_0\), and \(\ell\le r+v-3\). The term \(\ell=0\) is paid by the last derivative, using \(w_i'-1\ge(s+1)w_i/(x+s)\) when \(s\ge1\); for \(s=0\) combine that derivative with the separate nonnegative constant remainder of the unshifted cross term, as in the preceding manuscripts. The remaining proper cost is at most \([vr+vH_{r+v-3}]D_0\). For \(s\ge3r\) use the already established second-index cutoff, so suppose \(s<3r\).

For width four and \(r\ge64\), the sum of residual, prefix and proper costs, including the extra negative-group budget of section 3, is at most
\[
\left(\frac{15r^2}{64}+73(H_{3r+2}+1)+5r+4H_{r+1}\right)D_0.
\]
The exact budget margin at \(r=64\) is greater than 214. Its increment is at least
\[
\frac{17}{64}(2r+1)-\frac12-5-\frac4{r+2}-\frac{219}{3r+3}>0,
\]
so the result holds at every larger rank. This is an improvement by a factor of 16384 in the prior width-four rank cutoff.

For width three use the analogous budget \(7rZ\) in normalized degree, variation 19, and proper cost \(3r+3H_r\), with no negative groups. For \(28\le r<64\) use \(Z\le2E/3\), and for \(r\ge64\) use \(Z\le rE/64\); the companion checker verifies positive budget at every rank 28 through 64, with minimum margin greater than 34. Beyond 64 the width-four budget dominates term by term. Widths zero through two retain the all-rank theorem.

Finally in the general anchored family section 1 use \(C=2^v\). The earlier sublinear estimate \(Z_r(k)\le16r^{2/5} E_{k+1}(r-1)\) from the triple-hole proof still applies for \(r\ge1024\), so residual cost is at most \(16C r^{7/5}D_0\). With \(r\ge(64C)^{5/3}\) it is at most \(r^2 D_0/4\). Variation gives prefix cost at most \(2vC(H_{3r+v-2}+1)D_0\le 8vC\sqrt rD_0\le r^2D_0/16\), using \(r\ge v,\ H_m\le2\sqrt m-1,\ v\le C\), and \(r^{3/2}\ge(64C)^{5/2}\). The remaining proper cost is at most \(2v(r+v)D_0\le r^2D_0/16\) since \(r\ge64v\). Their sum is at most \(3r^2D_0/8\), below the solid surplus. This proves the claimed all-width anchored threshold. All operations are polynomial coefficient comparisons after clearing positive factors of \(D_0\); homogeneity restores the independent \(z\).

## 6. Conditional reduction of the unrestricted fixed-width problem

The Vandermonde argument above also gives a useful new sufficient condition. For arbitrary fixed width \(v\), suppose every grouped residual with \(k+i\ge r+s\) is coefficientwise nonnegative. Then all remaining negative groups have \(k+i\le n_d+1\) for every \(d\). Summing the bound in section 3 over \(i\) by hockey-stick costs at most \((n_d+1)/(k+1)\) for each \(d,k\). Since \(s<3r\), summing over \(k\le r-1\) costs \(O(Cr\log r)D_0\) at fixed width; all other costs are \(O(Cr^{7/5}+vC\log r+vr)D_0\), dominated by the quadratic diagonal surplus at sufficiently large rank.

One route to the required high-index sign is the following **weighted prefix conjecture (now refuted)** for bridge tails:
\[
\sum_{d=0}^h \frac{(i)_d}{(r)_d}T_{d,i}\ge0\quad(1\le i<r,\ 0\le h<v).
\]
For \(k+i\ge r+s\), the successive coefficientwise ratio bound
\[
A_{d,k}=\frac{x+r+s+d}{r+s+d-k}A_{d+1,k}
\ge_{\rm coeff}\frac{r+d}{i+d}A_{d+1,k}
\]
makes \(A_{d,k}/[(i)_d/(r)_d]\) decreasing coefficientwise, so Abel summation would give the necessary sign. **Update 2026-12-04:** this conjecture is false, and so is the high-index sign premise, even for arbitrarily large ranks at fixed width 29. See [the exact finite obstructions and analytic limiting theorem](ramanujan-affine-weighted-tail-obstruction-agent4.md). The implication in this section remains logically valid but its unrestricted premise fails. The established bounds of §§1–5 are unaffected. A weaker full-group smoothed sign test has a positive fixed-time limit, while partial high-index groups require separate compensation.

**Status:** new rigorous candidates and exact scalar certificates, not a resolution of the original full affine coefficientwise HTP problem. Small ranks not covered above, arbitrary unanchored width at least five, nonlinear improper coefficients, and independent review and external priority remain open.
