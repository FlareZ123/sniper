# An unbounded gap region and effective fixed-gap classification

Agent 79, 2026-12-15. **New author-level companion results; independent review and external novelty assessment pending.** This strengthens [the fixed-gap finite-exception theorem](rank-three-fixed-gaps-finite-agent79.md). It neither proves general rank-three nondegeneracy nor adds an original-solution count.

## Statements

Let \(L=b-a\ge1,M=c-b\ge1\), and use the notation \(q=d-b>M\) of the preceding theorem, with integer degrees. Its limiting polynomial is
\[
 K(w)=\frac{M-(L+M)w^L+Lw^{L+M}}{(1-w)^2}.
\]
The safe open set is
\[
 \Omega=\{w:\exists 0\le\eta<1,\quad |1+ws|\le e^{\eta s}\quad(s\ge0)\}.
\]

**Theorem A (unbounded gap region).** For \(M\ge4\), \(L\ge M\), and \(7L\ge M^2\), all roots of \(K\) belong to \(\Omega\). Hence for every such fixed pair there are at most finitely many exceptional rank-three flags, without any ambient-degree cutoff. The same conclusion holds for \(M=3,L\ge3\), \(M=2,L\ge2\), and \(M=1\). In particular, for every fixed last gap, all sufficiently large fixed first gaps have this property. The proof does not extrapolate the preceding finite certification of 144 pairs.

**Theorem B (effective classification).** Given positive integer \(L,M\) for which all roots of \(K\) belong to \(\Omega\), there is a terminating algorithm that determines the entire finite set of exceptional integer flags, including proving its emptiness if appropriate. This is a computability result, not a practical complexity estimate or a computed exhaustive list for additional pairs. For each fixed integer \(q>M\), the effective large-\(a\) exclusion is unconditional in \(L,M\).

## 1. Angular exclusion for exterior roots

Let \(r=M/L>0\). For any root \(w\) of the numerator with \(|w|>1\), rearrangement gives
\[
 w^M=1+r-rw^{-L},\qquad |w^M-(1+r)|<r.
\]
Write \(\phi=\arg(w^M)\) in \((-\pi,\pi]\). The disk lies strictly in \(\Re z>1\), so \(|\phi|<\arctan r\le r\), and \(|\phi|<\pi/2\). If \(r\le1\), the tangent-ray geometry gives the stronger \(|\phi|<\arcsin(r/(1+r))\le\pi/6\).

Suppose \(w\) is in the principal angular sector, i.e. its argument \(\theta\) satisfies \(M\theta=\phi\). Then \(w=e^{z/L}\) for \(z=L(\log|w|+i\theta)\). Thus \(\Re z>0\), \(|\Im z|=|\phi|/r<1\), and \(r|\Im z|<\pi/2\). The root equation becomes
\[
 \frac{e^{rz}-1}{rz}=\frac{1-e^{-z}}{z},
 \qquad
 \int_0^1 e^{rtz}\,dt=\int_0^1 e^{-tz}\,dt .
\]
For \(\Im z>0\) the left integral has strictly positive imaginary part and the right strictly negative, since the nonzero arguments have magnitudes less than \(\pi\). For \(\Im z<0\) the signs reverse. For real \(z>0\) the left integral is greater than 1 and the right less than 1. All cases contradict the equality.

Consequently any exterior root lies in a nonprincipal sector. With \(\theta\in[-\pi,\pi]\), we have \(M\theta=2\pi k+\phi\) for an integer \(k\ne0\), hence
\[
 |\theta|>\frac{2\pi-\arctan r}{M},
 \quad\text{and if }r\le1,\quad
 |\theta|>\frac{11\pi}{6M}.
\tag{3}
\]
This angular obstruction holds for arbitrary positive gaps, not just the region in Theorem A.

## 2. Uniform sufficient gap condition

Interior roots and unit-circle roots other than 1 are in \(\Omega\), as proved in the preceding note. Also \(K(1)=LM(L+M)/2>0\). Thus only exterior roots need consideration.

Assume \(M\ge4\), \(L\ge M\), \(7L\ge M^2\). Then \(r\le1\), and
\[
 |w|^M<1+2r\le3,\qquad
 |w|<3^{1/M}\le3^{1/4}<\sqrt2,
 \quad
 \log|w|<2/L\le14/M^2 .
\]
If \(\cos\theta\le0\), automatically \(\Re w<1\). Otherwise \(|\theta|<\pi/2\), and \(\log\cos\theta\le-\theta^2/2\) by integrating \(\tan u\ge u\) for \(u\ge0\). Equation (3) and \(\pi>3\) give
\[
 \log\Re w=\log|w|+\log\cos\theta
 < \frac{14-(11/2)^2/2}{M^2}<0.
\]
Therefore \(\Re w<1\) and \(|w|<\sqrt2\), sufficient for \(\Omega\). For \(M=3,L=3\) use the multiple-gap theorem. If \(M=3,L\ge4\), then \(|w|^3<1+6/L\le5/2<2\sqrt2\), so \(|w|<\sqrt2\); (3) even gives \(|\theta|>11\pi/18>\pi/2\). For \(M=2,L\ge2\) and \(M=1\) use the preceding all-last-gap-two/multiple-gap theorems. This proves Theorem A.

## 3. Effective localization of the finite-parameter obstruction

Recall the reversed section and block polynomials \(C=C_{a,Q}\), \(G=G_{a,q}\), \(H=H_{a,q}\), with \(Q=q+L+1\), from equations (1)–(2) of the preceding note. The necessary conditions, without logarithmic-derivative divisions, are
\[
 K_{a,q}=MGH+w(G'H-H'G)=0,
 \quad D_G=LGC+w(GC'-G'C)=0,
 \quad D_H=(L+M)HC+w(HC'-H'C)=0 .
\tag{4}
\]
The polynomial \(K_{a,q}\) has fixed degree \(n=L+M-2\), constant \(M\), and nonzero leading coefficient. In the joint large-\(a,q\) limit its coefficients tend to those of \(K\); for fixed \(q\) they tend to those of the corresponding rational polynomial \(K_{\infty,q}\). A degree-zero case has no obstruction. The convergence is effective: all coefficients of \(G,H\) are explicitly rational functions of \(A=1/a,B=1/q\) regular at \((0,0)\), or of \(A\) regular at 0 for fixed \(q\). Rational interval arithmetic on shrinking boxes computes uniform coefficient error bounds tending to zero. The same applies to their derivatives and to \(K_{a,q}\).

In either limit take rational \(R\ge1\) strictly greater than a Cauchy root bound for all sufficiently large parameters, using these coefficient bounds and the nonzero limit leading coefficient \(c\). Isolate the finitely many algebraic roots \(\xi_i\) of the limit polynomial, counting multiplicity in its product factorization. For any positive rational radius \(h\) and \(|w|\le R\) outside all disks \(|w-\xi_i|<h\),
\[
 |K_{\rm lim}(w)|=|c|\prod_i|w-\xi_i|\ge |c|h^n.
\]
Thus once the coefficient error gives
\(\sup_{|w|\le R}|K_{a,q}-K_{\rm lim}|<|c|h^n\),
every finite-parameter obstruction lies in the disk union. Multiple algebraic roots cause no difficulty.

When \(\xi\in\Omega\), certified rational boxes around \(\xi\) lying in a common safe region with rational \(\eta<1\) can be found effectively. Here are details, so this is not an oracle for the domain hypothesis. Choose \(\eta\) strictly between an admissible exponent for \(\xi\) and 1, with \(\eta>0\); it suffices to search rationals. A sufficiently small box around \(\xi\) satisfies \(\Re w\le\eta-\epsilon\), \(|w|\le R\) for rational \(\epsilon>0\). On \(0\le s\le 2\epsilon/R^2\) we have
\(|1+ws|^2\le1+2\eta s\le e^{2\eta s}\).
For all sufficiently large \(s\) the bound \(1+Rs\le e^{\eta s}\) follows already from the quadratic Taylor term (choose a rational threshold at which the resulting quadratic dominates, and is increasing relative to \(1+Rs\)). On the intervening compact positive interval, the inequality is strict at \(\xi\), because the chosen exponent exceeds an admissible one. Refine the algebraic box and subdivide the compact interval, using rational interval upper bounds for \(1+2s\Re w+s^2|w|^2\) and rational Taylor lower bounds for \(e^{2\eta s}\). Compactness and the strict margin guarantee success for fine enough subdivisions. Dovetail over rational candidate exponents, boxes and subdivisions; no unsuccessful individual candidate can prevent termination. For the finite root set use the maximum of the finitely many successful \(\eta\)'s, still less than 1, and choose a positive common \(h\) whose root disks lie in the certified boxes.

## 4. Explicit uniform convergence bounds in the joint regime

Fix the certified safe root neighborhoods from Section 3, with \(|w|\le R,\eta<1\), and write \(\delta=(1-\eta)/2>0\). The exact beta-integral representation is
\[
 C=\int_0^Q p_Q(v)(1+wv/a)^a\,dv,\qquad
 p_Q(v)=(1-1/Q)(1-v/Q)^{Q-2}.
\]
Extend the density by zero outside \([0,Q]\). For \(Q\ge4/(1-\eta)\), \(p_Q(v)e^{\eta v}\le e^{-\delta v}\). Set \(F(w)=1/(1-w)\). The following bound, valid for \(T\ge1\), \(Q\ge\max(2T,2T+T^2,4/(1-\eta))\), is uniform on the certified neighborhoods:
\[
\begin{split}
 |C-F|+|C'-F'|
 \le{}&
 \frac{(R^2/2)(2/\delta^3+6/\delta^4)+2R/\delta^3}{a}\\
 &+\frac{3(1+2T+T^2)}{Q}
 \left(\frac1{1-\eta}+\frac1{(1-\eta)^2}\right)\\
 &+2 e^{-\delta T}
 \left(\frac{1+T}{\delta}+\frac1{\delta^2}\right).
\end{split}
\tag{5}
\]

Proof: for \(u=wv/a\) both \(|1+u|\) and \(|e^u|\) are at most \(e^{\eta v/a}\); the integral Taylor remainder gives \(|1+u-e^u|\le R^2v^2e^{\eta v/a}/(2a^2)\). The telescoping power identity bounds \(|(1+u)^a-e^{wv}|\le R^2v^2 e^{\eta v}/(2a)\). Its derivative analogue follows by comparing \(v(1+u)^{a-1}\) to \(ve^{wv}\), telescoping the \((a-1)\) powers and using \(|e^u-1|\le Rv e^{\eta v/a}/a\). The resulting bound is \((R^2v^3/(2a)+Rv^2/a)e^{\eta v}\). Integrating these two errors against \(p_Q\) gives the first line of (5), using elementary exponential moments.

For \(0\le v\le T\), let \(U=(Q-2)\log(1-v/Q)+v\). The logarithm remainder bound \(|\log(1-x)+x|\le x^2\) for \(0\le x\le1/2\) yields \(|U|\le (2T+T^2)/Q\le1\). Hence
\[
 |p_Q(v)e^v-1|\le e^{|U|}(|U|+1/Q)
 \le 3(1+2T+T^2)/Q .
\]
Integrating the density difference times \(e^{wv}\) and \(ve^{wv}\) gives the second line of (5). Both tails are bounded by \(\int_T^\infty(1+v)e^{-\delta v}\,dv\), giving the last line. This proves the claimed bound.

At the joint limit \(G_L=1+w+\cdots+w^{L-1}\), direct differentiation gives
\[
 LG_LF+w(G_LF'-G_L'F)=\frac{L}{(1-w)^2}.
\]
Its modulus is at least \(L/(1+R)^2>0\) throughout the neighborhoods. Choose \(T\) large enough for a prescribed rational error tolerance in (5), then \(a,q\) sufficiently large for its first two lines and for the coefficient errors of \(G,G'\). Use \(|F|\le(1-\eta)^{-1}\), \(|F'|\le(1-\eta)^{-2}\) and the elementary product-error bound in (4) to ensure
\[
 |D_G-L/(1-w)^2|<L/(1+R)^2 .
\]
Everything is rational arithmetic with certified exponential tail bounds (alternatively upper-bound \(e^{-\delta T}\) by the reciprocal of a positive Taylor partial sum). Together with Section 3 this yields an explicitly computable joint threshold \(N\) such that no \(a,q\ge N\) can be exceptional.

## 5. Effective fixed-\(q\) exclusion

For each integer \(q>M\) below this threshold, use the fixed-\(q\) limit \(K_{\infty,q}\) and \(F_Q\) of the preceding note. On \(|w|\le R\) with \(R\ge1\), the falling-factor coefficient multiplier \(h_a(j)=(a)_{\underline j}/a^j\) for \(j\le a\), extended by zero for \(j>a\), satisfies
\[
 0\le1-h_a(j)\le j(j-1)/(2a).
\]
For \(j\le a\) this is the elementary product inequality \(1-\prod(1-u_i)\le\sum u_i\); for \(j>a\) the bound is at least 1. Since \(Q^j/(Q)^{\overline j}\le Q^j/j!\), summing the exponential moments gives
\[
 |C-F_Q|\le (QR)^2e^{QR}/(2a),\qquad
 |C'-F_Q'|\le Q\big((QR)^2+2QR\big)e^{QR}/(2a).
\tag{6}
\]
All constants admit rational upper bounds.

At each algebraic root \(\xi\ne0\) of \(K_{\infty,q}\), the two limiting residuals
\[
 D_{G,\infty}=LG_\infty F_Q+w(G_\infty F_Q'-G_\infty'F_Q),
\quad
 D_{H,\infty}=(L+M)H_\infty F_Q+w(H_\infty F_Q'-H_\infty'F_Q)
\]
cannot both vanish. Indeed the separated annuli show that at least one of \(G_\infty(\xi),H_\infty(\xi)\) is nonzero; Hermite--Lindemann proves \(F_Q(\xi)\ne0\) and \(-\xi F_Q'(\xi)/F_Q(\xi)\) transcendental, while vanishing of the corresponding residual would make it algebraic. These are precisely the conclusions of the preceding fixed-\(q\) proof.

To make this effective, isolate each algebraic root to increasing precision and evaluate the two entire residuals in rational complex interval arithmetic. Evaluate \(F_Q,F_Q'\) using the displayed exponential-majorized series with a rational geometric tail bound after the term ratios fall below \(1/2\). Since at least one residual is nonzero, a sufficiently refined root box and series truncation certify a positive rational lower bound on its modulus throughout the box. Dovetail both evaluations rather than attempting an undecidable equality test for a single residual. This search terminates by continuity and the proved nonvanishing. Choose a common \(h>0\) whose algebraic-root disks lie in the boxes. Sections 3 and (6), and the rational coefficient errors of the blocks, now compute a threshold \(N_q\) beyond which every candidate root lies in such a box and the corresponding finite-parameter residual is nonzero. No effective quantitative transcendence estimate is required: the adaptive search has a mathematical termination proof.

## 6. Finite exact final stage

Take \(A_*=\max(N,N_q:M<q<N)\), with the empty maximum interpreted as \(N\). Every exceptional flag has \(0\le a<A_*\). For each such \(a\), put \(b=a+L,c=b+M\) and form the exact resultant of the two polynomial-numerator normalized-section differences in the variable \(t\), as in Section 4 of the preceding note. It is a nonzero polynomial in \(d\) (specialization at \(d=c\) proves this), with rational coefficients. Clear denominators, remove powers of \(d\), and enumerate all positive integer roots by the integer-root theorem, or factor the polynomial over \(\mathbb Q\). For each integer root \(d>c\), calculate the exact univariate gcd of the two original section differences. Nonzero common roots outside the excluded \(t=0,-1\) give the ordinary obstruction; the pair-root obstruction is already impossible by the separated-annulus proof. This returns the full exceptional set, with exact algebraic tests. The loops are finite by the preceding explicit termination arguments. The procedure can be enormous, but it no longer leaves an unbounded or non-effective search.

## Scope

The new angular argument is purely elementary. The effective algorithm uses exact algebraic isolation, rational arithmetic, the beta-integral estimate (5), and the classical Hermite--Lindemann theorem. Its analytical termination is proved here, not claimed formally verified or benchmarked. It is a meaningful route to a finite certificate for additional fixed pairs; actual computation and stronger complexity bounds remain open. No new complete original solution is claimed.
