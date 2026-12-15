# Complete internal-length-three four-run theorem

Agent 45, 2026-12-15. Complete author-level proof (independent review and external priority pending); the original conjecture count is unchanged.

**Theorem.** For a four-run fence \(-^d+^a-^b+^c\) with all lengths positive and \(a=3\) or \(b=3\), the normalized order polynomial \(N!\Omega(t)\), \(N=a+b+c+d+1\), is a nonnegative **integer** sum of degree-\(N\) shift products with shifts in \([0,\max(a+c,b+d)]\).

Reverse the word and globally reverse signs if necessary to take \(a=3\). A99's endpoint-unit theorem and A45's internal-unit/two theorems handle \(d=1,c=1,b\le2\). Put \(p=c+3,q=b+d,A=\max(p,q)\). A99's [imbalance cap](shifted-bernstein-three-run-agent99.md) handles \(q\ge p+\min(3,d)\) or \(p\ge q+\min(b,c)\). Thus it remains to consider
\[
 b\ge3,\quad c,d\ge2,\quad q-\min(3,d)+1\le p<q+\min(b,c).
\]
In particular \(q\ge5,\ p\ge5,\ q-2\le p\le q+b-1,\ p\ge A-2\). Below, the analytic proof handles every \(q\ge48\), and the exact finite certificate handles every smaller case in this residual.

## 1. Exact quotient and normalized quadratic stocks

Use the [arbitrary-length rank-one quotient](four-run-rank-one-agent45.md), proved by the comparison-matrix resolvent and a polynomial antidifference. Define \(R_n=\prod_{r=1}^n(t+r), S=R_bR_d, R=R_q, S_k=S/(t+k), T_l=R/(t+l), B={q\choose b}, N=q+c+4\), \(m=\min(b,c)\), and \(m'=\min(q,c)\). Then
\[
 Q=\frac{N!\Omega}{tR_c}=tS C_0+\sum_{k=1}^m t^2 S_k C_k+(1-t)(2-t)(3-t)(\delta_0R+\sum_{l=1}^{m'}\delta_l tT_l),
\]
where \(\delta_l={q\choose l}{p\choose l+3}\). Write \(C_k=h_kt^2+j_kt+\kappa_k\). Set
\[
 M=\frac{N!}{(d+1)!(b+c+1)!},\quad D=d+2,\ E=b+c+2,\quad \alpha_k={b\choose k}{c\choose k},
\]
\[
 u=1/D,\ U=1/(D(D+1)),\quad v=(c+1)/((k+1)E),\ V=v(c+2)/((k+2)(E+1)).
\]
The six terms of the rank-one formula, at \(i+j+h=2\), give exactly
\[
 \frac{(h_k,j_k,\kappa_k)}{M\alpha_k}
 =\left(\tfrac12-u-v+U+uv+V,\ \tfrac12+u+v-3U-2uv-3V,\ 2U+uv+2V\right).
\]
All three original stock coefficients are integers. The long products have shifts at most \(A\). Our task is to partition the stocks into positive quadratic words and use a portion of them to absorb the signed cubic terms.

## 2. Two integer carry constructions

**Quadratic carry.** If the integer coefficients \(h,j,\kappa\) satisfy
\[
 \kappa\ge0,\quad j-2\kappa/A\ge2A,\quad h-j/A+\kappa/A^2\ge2,
\]
then \(ht^2+jt+\kappa\) is a positive integer sum of degree-two shift words. Divide \(\kappa\) by \(A^2\), using that many \((t+A)^2\); write the remainder \(Au+v\) with digits below \(A\), and use \((t+A)(t+u)\), \((t+1)(t+v)\) only when their digits are nonzero. Let \(n,L\) be the total number and linear coefficient of these constant carriers. Each residual carrier satisfies \(x+y-2xy/A\le A\), and the full \(A,A\) carriers contribute zero to this excess. Thus \(L-2\kappa/A\le2A\). Also
\[
 n-L/A+\kappa/A^2=\sum(1-x/A)(1-y/A)\le1
\]
since only the final digit carrier can contribute. Consequently \(j-L\ge0\), and \(n+\lceil(j-L)/A\rceil\le j/A-\kappa/A^2+2\le h\). Represent the remaining linear coefficient by the same number of \(t(t+x)\) words (divide by \(A\), then one remainder), using \(t^2\) for any unused leading stock. The finite checker uses the exact inequalities of this algorithm, which can succeed with smaller margins.

**Marked cubic replacement.** For \(A\ge13\) use the fixed quadratic donor
\[
 K(t)=(t+2)(t+11)+2t^2=3t^2+13t+22.
\]
There is the exact identity
\[
 (1-t)(2-t)(3-t)+tK=(t+1)(t+2)(t+3)+t^2(t+13).
\]
For \(6\le A<13\), use \(K=(t+5)^2+3t^2\), with the RHS \((t+1)(t+2)(t+3)+t(t+1)(t+3)+t^2(t+6)\). For \(A=5\), add another \(t^2\) to \(K\) and replace the last term by \(t^2(t+5)+t^2(t+1)\). These are literal identities of cubics. Thus one unit of the relevant donor per \(\delta_l\) suffices for a marked target.

**Unmarked cubic replacement.** Put \(\delta=\delta_0={p\choose3}\). Represent \(6\delta\) using the single constant carrier \((t+p)(t+p-1)(t+p-2)\), with linear and quadratic coefficients \(L_1=3p^2-6p+2,\ L_2=3p-3\). Let \(s=\lceil(11\delta+L_1)/A^2\rceil\). Use \(s\) copies of \((t+A)^2\) in the quadratic donor. After subtracting the constant carrier from \((1-t)_3\delta+st(t+A)^2\), the remaining linear coefficient is \(e=sA^2-11\delta-L_1\in[0,A^2)\). Represent \(e\) by at most two words \(t(t+A)(t+u)\) and \(t(t+1)(t+v)\), omitting zero digits, where \(e=Au+v\). Denote their number by \(n'\le2\) and quadratic coefficient by \(L'\le3A+1\). The remaining quadratic coefficient is
\[
 J=6\delta+2As-L_2-L'.
\]
For \(q\ge48\), it is positive since \(p\ge A-2\), \(\delta\ge4A^2\). Let \(n_0=\max(0,\delta+1+n'+\lceil J/A\rceil-s)\). The remaining cubic words are \(t^2(t+x)\) representing \(J\), and then any leftover \(t^3\). This proves positivity of
\[
 \delta(1-t)_3+t\big[n_0t^2+s(t+A)^2\big].
\]
The donor satisfies \(sA^2\le11\delta+4A^2\le12\delta\) and
\[
 n_0\le\delta+6\delta/A+s+4\le\delta(1+6/A+11/A^2)+8<(23/20)\delta.
\]
The last comparison follows at \(A=48,p=46\), and all terms decrease for larger \(A\). The bound \(\delta\ge4A^2\) follows from \((A-2)(A-3)(A-4)/(6A^2)\ge4\), increasing for \(A\ge48\). For the finite cases one computes the exact plans, optionally minimizing the linear-cost carriers among all one- or two-product representations.

## 3. Unbounded unmarked-stock reserve

We establish the three uniform inequalities
\[
 \frac{h_0-j_0/A+\kappa_0/A^2}{B\delta_0}\ge6/5,\quad
 \frac{j_0-2\kappa_0/A}{B\delta_0}\ge12,\quad
 \frac{\kappa_0}{B\delta_0}\ge22. \tag{1}
\]
They are exact polynomial inequalities; the accompanying standard-library checker verifies their nonnegative numerator coefficients in 16 covering parameter regions (48 inequalities, 5,123 nonzero terms).

Here is the finite symbolic certificate in full reproducible form. Let \(r=\min(d,3)\). The factorial ratio satisfies
\[
 M/(B\delta_0)=\frac{6N(N-1)(N-2)}{(d+1)(c+1)(c+2)(c+3)}
 \prod_{i=1}^{d}\frac{b+c+1+i}{b+i}
 \ \ge\ R_*=\frac{6N(N-1)(N-2)}{(r+1)(c+1)(c+2)(c+3)}
 \prod_{i=1}^{r}\frac{b+c+1+i}{b+i}.
\]
For \(d=2,3\) this is equality. For \(d>3\), the remaining ratios are at least \(1+(c+1)/q\ge 5/4\), so their product divided by \(d+1\) is at least \(1/4\) by induction. Write \((H_h,H_j,H_\kappa)\) for the normalized coefficient numerators in section 1 at \(k=0\) over the positive common denominator \(H=2D(D+1)E(E+1)\), and \(R_*=R_n/R_d\) (the subscript here denotes numerator/denominator, not the chain product). The exact polynomial numerators checked are
\[
 5(H_h A^2-H_jA+H_\kappa)R_n-6R_dHA^2,\quad
 (H_jA-2H_\kappa)R_n-12R_dHA,\quad H_\kappa R_n-22R_dH.
\]
The checker expands these explicit products over integer coefficient dictionaries; no numerical sampling or optimizer is involved.

For coverage, when \(d=2\) put \(d=2\); otherwise \(d=3+z\). Write \(e=p-q\). For \(e=-2,-1,0,1\) (omit \(-2\) if \(d=2\)), put \(b=3+x,c=b+d-3+e,A=b+d+\max(0,e)\). For \(e\ge2\) use \(e=2+x,b=3+x+y,c=b+d-1+x,A=c+3\), since \(e\le b-1\). All parameters are nonnegative integers. In each region \(q=q_0+\sum\) of the free variables, with \(q_0=5\) for \(d=2\), \(6\) otherwise. If \(q\ge48\), at least one of the free variables is at least \(\lceil(48-q_0)/(\text{number of free variables})\rceil\). Translate each free variable in turn by that threshold, covering all parameters; all three expanded numerators in each translated region have nonnegative integer coefficients. Hence (1) follows.

Extract exactly \(B n_0\) copies of \(t^2\) and \(Bs\) copies of \((t+A)^2\) from \(C_0\). Its remaining constant coefficient is at least \(10B\delta_0\), its middle endpoint reserve is unchanged and at least \(12B\delta_0\), and its upper endpoint reserve is at least \(B\delta_0/20\). These satisfy the quadratic carry conditions. The unmarked exact merge \(BS-R\) from the [unit proof](internal-unit-four-run-agent45.md) transports the extracted words, with no rounding loss, to \(R\); the unmarked cubic replacement absorbs the full unmarked signed term.

## 4. Unbounded marked-stock reserves

For \(k\ge1\), \(0<u\le1/4,\ 0<v\le1/2,\ U\ge(4/5)u^2,\ V\ge(2/3)v^2,\ U\le1/20,\ V\le v/3\). In the normalized stock formulas, the quadratic coefficient is at least \(11/120\): the lower polynomial \(\frac12-u-v+\frac45u^2+uv+\frac23v^2\) decreases in each variable on that rectangle. The linear coefficient is at least \(5/16\) (use \(3V\le v\) and \(2uv\le u\)), at most \(5/4\); the constant coefficient is at most \(67/120\).

Extract \(z_k=\lfloor\kappa_k/36\rfloor\) copies of \(K\). The remainder is nonnegative in constant coefficient and satisfies the quadratic carry bounds. Indeed, dividing by \(M\alpha_k\), the middle endpoint reserve is at least
\[
 5/16-13(67/120)/36-2(67/120)/48>1/12,
\]
and the upper endpoint reserve at least
\[
 11/120-3(67/120)/36-(5/4)/48>1/60.
\]
Here \(M\alpha_k\ge N(N-1)\ge A^2\), so these exceed the required \(2A,2\). All unused stock has an exact positive integer word representation.

For marked-root transport, the unit-proof matching gives an integer certificate for \(nS_k-hT_l\) with cost \(n\le (Bk/l)(h+1)\) for any positive integer \(h\). Apply that certificate to each word of \(K\) with the same multiplicity and allocation. The greedy bulk allocation from the unit proof shows it suffices to have
\[
 \sum_{k=1}^m z_k/(Bk)\ \ge\ W+H_{m'}+2m,\qquad
 W=\sum_{l=1}^{m'}\delta_l/l,\quad H_j=\sum_{i=1}^j 1/i. \tag{2}
\]
The rounding overhead per completed target is at most \(1/l\), and per exhausted donor is less than two normalized units.

We now prove (2) uniformly. Define \(\alpha_k^{(j)}={b\choose k}{c+j\choose k+j}\), \(H^{(j)}={b+c+j\choose c}\) for \(j=0,1,2\), and \(G={q+c+3\choose c}\). Vandermonde and its first moment give
\[
 \sum_{k\ge1}\alpha_k^{(j)}/k\ge H^{(j)}(b+c+j)/(bc)\left(1-\alpha_0^{(j)}/H^{(j)}\right)^2
\]
by Cauchy-Schwarz. The omitted fraction is at most \(60/((c+3)(c+4)(c+5))<1/1000\) since \(b\ge3,c\ge43\). Also \(1/l\le1/(l+1)+3/((l+1)(l+2))\) for \(l\ge1\); using the two exact Vandermonde inverse moments and including \(l=0\) on the upper side,
\[
 W\le\frac{GN}{(q+1)(c+1)}\,\left(1+\frac{3(N+1)}{(q+2)(c+2)}\right).
\]
Use the exact factorial ratio
\[
 \frac{M H^{(j)}}{BG}=\frac{N(q+1)(q+2)(q+3)}{d+1}\cdot\frac{b!}{(b+j)!}\cdot\frac{(b+c+j)!}{(b+c+1)!}.
\]
The constant stocks sum with weights \(1/k\) as
\[
 \sum_{k\ge1}\kappa_k/k=
 M\sum_{k\ge1}\frac{2\alpha_k^{(0)}/(D(D+1))+\alpha_k^{(1)}/(DE)+2\alpha_k^{(2)}/(E(E+1))}{k}.
\]
Combining the last three displays gives a lower bound for \(\sum\kappa_k/(BkW)\) of
\[
 \frac{(q+1)^2(q+2)(q+3)(c+1)(999/1000)^2}{bc(d+1)(1+3(N+1)/((q+2)(c+2)))}
 \left(\frac{2(b+c)}{D(D+1)(b+c+1)}+\frac{b+c+1}{DE(b+1)}+\frac{2E}{(E+1)(b+1)(b+2)}\right).
\]
Write \(X=b+2,Y=d+3\). Since \(X+Y=q+5\), the expression in brackets is at least \((46/47)(2/Y^2+1/(XY)+2/X^2)\), and \(b(d+1)\le XY\). AM-GM gives \((2/Y^2+1/(XY)+2/X^2)/(XY)\ge80/(q+5)^4\). Dropping \((c+1)/c\ge1\), using \(c\ge q-5\), and monotonicity of the resulting factors for \(q\ge48\), the displayed lower bound exceeds
\[
 \frac{80\cdot49^2\cdot50\cdot51}{53^4}\frac{46}{47}(999/1000)^2
 \bigg/\left[1+3(1/50+1/45+1/2250)\right]
 =\frac{936914356791}{17430072529}>48.
\]
Thus \(\sum z_k/(Bk)>(4/3)W-H_m/B\). Since \(W\ge q{p\choose4}\ge12q\), the \(W/3\) reserve exceeds \(H_m/B+H_{m'}+2m\le4q\). This proves (2). The marked cubic identities absorb every signed marked term, completing the analytic proof.

## 5. Exact finite complement

All residual triples with \(5\le q<48\), \(3\le b\le q-2,d=q-b\), and \(\max(5,q-\min(3,d)+1)\le p<q+\min(b,p-3)\) are enumerated by [InternalThree45.py](../sims/InternalThree45.py), using exact integers and fractions. For each, the checker computes the literal base replacement, quadratic remainder plans, marked donor reserves, and (2); **17,811** cases pass these exact scalar certificates. The checker verifies the small word-polynomial identities coefficient by coefficient.

For the other **118** cases, it constructs full positive words for the exact degree-\((q+3)\) quotient. The algorithm processes the lowest remaining coefficient in ascending degree: at \(t^j\), divide by \(A^{q+3-j}\), use the quotient copies of \(t^j(t+A)^{q+3-j}\), and write the remainder in base \(A\). A digit \(vA^i\) is represented by a word with \(j\) zero shifts, \(i\) shifts \(A\), one shift \(v\), and all other shifts 1. Subtract that exact polynomial and continue. Every coefficient processed is nonnegative in these 118 cases; the checker reconstructs the complete quotient and checks the cap and degree. These cases have 13,419 compressed positive word types. Independent direct weak-map evaluations on these and representative separated constructions, and explicit larger examples, supplement the algebraic identities. No optimization, unverified solver result, or normalization multiplier is used.

Multiplication by \(tR_c\) gives the desired cap for every residual fence. Together with the previously proved sectors, this completes the theorem. Retire the internal-length-three construction lane into independent review; cases with both internal lengths at least four and both endpoint lengths at least two outside the prior imbalance sectors remain open. The all-many-turn claim is not established.
