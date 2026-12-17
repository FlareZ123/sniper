# Adaptive-circle extension to a log-linear cutoff

**Agent 69, 2026-12-15; issue #5592. Author-level conditional theorem.** This strengthens the [log-square theorem](odd-logsquare-agent69.md) by replacing its fixed inner circle with a coefficient-dependent circle and using a special geometric-mean estimate for the first coefficient. The inherited A15/A140 parity-free bulk/falling theorem remains a dependency. No new original-problem count; independent review and external priority HOLD.

## Theorem

Use all the notation of the log-square theorem (in particular \(N(t,d),a_k,U_\epsilon,\sigma_j,\kappa_j,\tau_j,W_n\)). Let \(d\) be an integer with \(L=\log d\ge64\) and \(t\) odd with
\[
 \boxed{T=t+1\ge2L.}
\]
Put \(h_0=\lceil L\rceil,\ m=\lceil3L/2\rceil\). For each \(0\le\epsilon\le1/(2L)\), with \(T=1/\epsilon\) and its limiting meaning at zero, define
\[
 P_j=a_j\sigma_j^j,\qquad
 h=\max\{j:h_0\le j<m,\ P_j^{1/d}\le 9d/25\}.
 \tag{1}
\]
The set is nonempty, and \(P_m^{1/d}>2d\). There is precisely one derivative zero \(-x_n\) in each \(\sigma_n<|z|<\sigma_{n+1}\) for \(h\le n<m\), simple and negative. Put \(M_n=(-1)^nU_\epsilon(-x_n)>0\). Then at integer parameters
\[
 N(t,d)=2\lfloor h/2\rfloor+
 2\#\{h\le n<m:n\ \text{odd},\ M_n(1/T)<d!\}.
 \tag{2}
\]
All nonreal roots are simple; the only possible nonsimple root is a double negative root at one odd equality \(M_n=d!\). The rational bracket
\[
 (1-6(n+1)q)W_n\le M_n\le(1+12(n+1)q)W_n,\quad
 q=\max(e^{-\kappa_n},e^{-\kappa_{n+1}})
 \tag{3}
\]
has disjoint ordered intervals for successive \(n\), leaving at most one undecided odd minimum. Formula (1) is a rational comparison at integer \(T,d\), after squaring. All nonreal roots lie in the disk \(|z|<\sigma_m/T^d\), every exterior root is simple negative.

**Monotonicity:** Throughout the whole log-linear region \(N(t,d)\) is nonincreasing as odd \(t\) increases. Locally, where the derivative zero is in the indicated annulus, its analytic branch has
\[
 M_n'<-dn\,a_nx_n^n/10
 \tag{4}
\]
with differentiation in epsilon. At each transition exactly two nonreal roots are gained as epsilon increases; at the transition itself the two are one double real root. Any limiting equality at epsilon zero splits nonreal for all positive epsilon in the region. There may now be more than one transition across the full interval (the log-square theorem's stronger at-most-one total jump still holds on its subregion). The exact eventual count is the same \(N_d+2e_d\) as in A77. In particular (2) is an effective exact root-count reduction with at most one real-algebraic decision all the way down to \(T=2\log d\).

## 1. Tail threshold with a factorial estimate

As before \(d\ge1000L^4\). Choose \(b=\lfloor fL\rfloor\) according to the following three bands:
\[
 f=11/20\ (2L\le T\le3L),\qquad f=9/20\ (3L\le T\le4L),\qquad f=2/5\ (T\ge4L).
\]
Either choice at shared endpoints is sufficient. For fixed \(b\), \(B_b/T\) is increasing in \(T\), since \(B_b=(T)_b/b!\). Using \(b!\le e\sqrt b(b/e)^b\) and \(\log(1+y)\ge y/(1+y)\),
\[
 \log(B_b/T)\ge(b-1)(1+\log(T/b))-\tfrac32\log b
     + b(b-1)/(2(T+b)).
 \tag{5}
\]
Evaluate at the lower endpoint of the band. In all bands \(\log b\le L/16\) (at \(L=64\), \(b\le35.2<e^4\), and \(\log(.55L)/L\) decreases thereafter). For the first band \(b-1\ge83L/160\), \(b\ge171L/320\), and \(\log(40/11)>1.29\). The right side at \(T=2L\), divided by \(L\), is at least
\[
 (83/160)(2.29)-3/32+\frac{(171/320)(83/160)}{2(51/20)}>1.11.
\]
For the second, discard the last nonnegative term and use \(b-1\ge67L/160,\ \log(20/3)>1.89\); the bound is \((67/160)(2.89)-3/32>1.11\). For the third, \(b-1\ge59L/160,\ \log10>2.3\) similarly gives \((59/160)(3.3)-3/32>1.11\). Hence \(B_k/T>1000d\) for every \(k\ge b\), since \(e^{.11\cdot64}>1000\) and \(B_k\) increases. Consequently \(R_k=\sum_{j=0}^{d-1}\log(1+j/B_k)<d/(2000T)\) there. The exact factor curvature identity of the log-square proof yields strict tail log-concavity from \(b-1\). These assertions have their factorial limiting versions at epsilon zero.

For every \(h_0\le j\le m\), the baseline gap \(g_j=(T-1)/((j+1)(T+j-1))\) satisfies \(\kappa_B=-\log(1-g_j)\ge g_j\). As \(j+1\le49L/32\), \(j\le97L/64\), the baseline lower bound \(g_j\ge (126/225)/((49/32)L)\) follows by replacing \(T-1\) by \(T-2\), then minimizing \((T-2)/(T+j-1)\) at \(T=2L,\ j=97L/64\) with \(2/L\le1/32\). Thus
\[
 d/(3L)<d\kappa_B-R_{j-1}-R_{j+1}\le\kappa_j\le d/j+2R_j<d/32.
 \tag{6}
\]
The last strict inequalities use \(R_{j\pm1}<d/(2000T)\), \(L\ge64\). In particular all \(q,q_j\) bounds of the earlier proof hold on the larger index interval \(h_0,\ldots,m\).

## 2. Adaptive inner disk and a large outer disk

Recall \(P_j^0=(j!)^{-d}(j(j+1))^{dj/2}\) and
\[
 \log(P_j/P_j^0)=\ell_j-\tfrac j2(\ell_{j+1}-\ell_{j-1}),\quad
 \ell_j=d\sum_{i<j}\log(1+i/T)+R_j.
\]
The base contribution is nonpositive, and the correction at most \((j+2)d/(4000T)<d/100\). From the Stirling upper estimate for \(P_j^0\) used in the log-square proof we get \(P_{h_0}^{1/d}\le5d/(2\sqrt L)\le5d/16<9d/25\).

A stronger lower estimate for the outer disk is needed. A left Riemann sum differs from the integral of the increasing function \(\log(1+y/T)\) on \([0,j]\) by at most \(\log(1+j/T)\). Thus the base part divided by \(d\) is at least
\[
 (T+j)\log(1+j/T)-j-\log(1+j/T)-j\log(1+j/T)
 =(T-1)\log(1+j/T)-j.
\]
Using \((P_j^0)^{1/d}\ge e^{j-1}/\sqrt j\) and nonnegative correction gives
\[
 P_j^{1/d}\ge (1+j/T)^{T-1}/(e\sqrt j).
\]
The logarithm of its numerator increases in \(T>1\), since \(\log(1+y)>y/(1+y)\). For \(j=m\ge3L/2\), \(T\ge2L\), it exceeds \((2L-1)\log(7/4)>(2L-1)(.55)\). Consequently \(P_m^{1/d}>d^{1.1}/(5\sqrt{2L})>2d\); the last inequality holds at \(L=64\) and improves thereafter. This also covers the factorial limit.

The exact increment
\[
 \log(P_{j+1}/P_j)=\tfrac12(j\kappa_j+(j+1)\kappa_{j+1})
\]
is positive. As \(j\kappa_B\le jg_j/(1-g_j)=(T-1)/(T+j)\), the increment divided by \(d\) is less than \(T/(T+h_0)+.001\) for \(h_0\le j<m\); the error is at most \((2j+1)/(2000T)\). This yields an upper bound \(G\) on the increment of \(P_j^{1/d}\) as a ratio, in the five bands listed below. By maximality in (1), \(P_h^{1/d}>(9/25)d/G\). Also \(2P_h<d!\), since \((d!)^{1/d}>d/e,\ e<11/4,\ 2(.99)^d<1\). These strict margins will permit a locally fixed inner index even when the choice (1) jumps.

## 3. Five explicit prefix bands

Put \(x=\sigma_h^{1/d}\), \(r=x/T\), with \(r=0\) at epsilon zero. The exact radius identity gives
\[
 r=\left(\frac{h(h+1)}{(T+h-1)(T+h)}\right)^{1/2}
 \exp((R_{h-1}-R_{h+1})/(2d))
 \le\frac{h+1}{T+h-1}\exp(1/(4000T)).
\]
As \(T\ge128\), the last exponential is \(<1.0001\). For \(c=T/L\), use \(r\le R(c)=(49/32)(1.0001)/(c+3/2-1/64)\) by maximizing the ratio in \(h\le m\). This function decreases in \(c\), while \(cR(c)\) increases. Also \(x\le h+2\le31L/20\), including at zero. These estimates give the following bounds (all table entries rational, decimals exact):
    
| \(T/L\) | \(f\) | \(x/L\) upper | \(r\) upper | peak ratio \(G\) upper | \(P_h^{1/d}/d\) lower | base exponent upper | base term/d upper |
|---|---:|---:|---:|---:|---:|---:|---:|
| [2,2.5] | 11/20 | .97 | .44 | 41/20 | 36/205 | .94 | 1/40 |
| [2.5,3] | 11/20 | 1.03 | .39 | 17/8 | 72/425 | .957 | .07 |
| [3,4] | 9/20 | 9/8 | .35 | 9/4 | 4/25 | .90 | 1/500 |
| [4,8] | 2/5 | 1.30 | .28 | 11/4 | 36/275 | .90 | 1/500 |
| [8,infinity] | 2/5 | 1.55 | .20 | 11/4 | 36/275 | .954 | .06 |

The peak ratios follow respectively from \(e^{5/7+.001}<41/20,\ e^{3/4+.001}<17/8,\ e^{4/5+.001}<9/4,\ e^{1.001}<11/4\). The last two columns concern the AM-GM estimate for \(2\le k<b\). Indeed
\[
 (a_k\sigma_h^k)^{1/d}\le A_kx^k+(d-1)r^k/2,
\]
and, using \(k!\ge(k/e)^k\) and \(\sum_{i<k}\log(1+i/T)\le k^2/(2T)\),
\[
 A_kx^k\le\exp\big[L(f^2/(2c_{\min})+f(1+\log(X/f)))\big]
\]
where \(X\) is the table's upper bound on \(x/L\). To see the bound on the second term in the exponent, the function \(k\log(eXL/k)\) increases for \(0<k<XL\), and \(k<fL<XL\). The logarithms \(\log(X/f)\) in order are bounded above by \(.57,.63,.92,1.20,1.36\); the exponent and base-term columns follow using \(L\ge64\). In every row, the base-term/d upper bound plus \(r_{\max}^2/2\) is strictly below \(19/20\) times the lower bound in the \(P_h\) column.

The first coefficient needs a different estimate at the small \(T/L\) endpoint; the crude AM-GM estimate would lose the required gap. When \(T\le8L\), \(y=T/d\le1/1000\); since \(\log(T+v)\) is increasing,
\[
 \frac1d\sum_{j=0}^{d-1}\log(T+j)
 \le\log d-1+(1+y)\log(1+y)-y\log y
 <\log d-.99.
\]
Here the entropy correction is \(<.01\), as \(\log(1+y)\le y,\ -y\log y\le .001\log1000<.007\). Therefore \((a_1\sigma_h)^{1/d}\le (3d/8)r\) using \(e^{.99}>8/3\). Each of the first four rows has \((3/8)r_{\max}<(19/20)(P_h^{1/d}/d)_{\min}\). For \(T\ge8L\), the ordinary AM-GM bound is \(x+dr/2\le1.55L+.1d<.101d\), also below the same threshold. This proves uniformly for every \(1\le k<b\)
\[
 a_k\sigma_h^k < (19/20)^d P_h.
 \tag{7}
\]
At larger radii \(v\ge\sigma_j\), \(j\ge h\), the central tail term \(a_jv^j\) dominates \(a_hv^h\) and the prefix-to-\(h\) ratio decreases. Thus (7) persists relative to every subsequent central term. Moreover \(d^6(19/20)^d<e^{-d/32}\), because \(\log(20/19)>1/20\) and \(6L<(3/160)d\). This is more than enough for all the prefix-weighted bounds of the log-square proof.

## 4. Root count, rational brackets, and analytic continuation

With (6), (7), \(2P_h<d!\), and \(d!/P_m<2^{-d}\), the geometric error estimates, Rouché derivative counts, and critical brackets of sections 4–5 of the log-square proof apply without modification for the present \(h\le j\le m\). Explicitly, on \(\sigma_j\) the relative derivative remainder is \(2q_j/(1-q_j)+q_j/(j(1-q_j)^2)+q_j<.01\); the first disk is zero-free and the final one contains \(m\) roots. On \(v=u\tau_n,\ 1/3\le u\le1\), the value and derivative errors relative to \(P=a_nv^n\) are \(<6q,<8nq\). The derivative root is at \(u=x_n/\tau_n\) within \(10q\) of \(n/(n+1)\), hence \(u>.9\), and the bracket (3) follows. The disjointness and ordered property of the brackets follows from \(W_{n+1}/W_n=e^{(n+1)\kappa_{n+1}}p_{n+1}/p_n> (2/9)e^{(n+1)\kappa_{n+1}}\) with \(p_n=n^n/(n+1)^{n+1}\); all bracket margins are inside \([.99W_n,1.01W_n]\). Thus (2), even/odd signed critical extrema, and the possible double negative equality follow exactly as before. In particular, repeated nonreal roots are excluded in the outer disk.

For completeness analytic convergence in epsilon does not require the earlier log-square domain. At each \(\epsilon_0>0\), \(\sigma_j^{1/d}\epsilon_0\le.44<1\); choose a slightly larger parameter bound \(\epsilon_1>\epsilon_0\) and a radius \(R>\sigma_m(\epsilon_0)\) with \(R^{1/d}\epsilon_1<1\). Nonnegative polynomial coefficients majorize by \(a_k(\epsilon_1)\), whose consecutive ratio is bounded by \(((1+k\epsilon_1)/(k+1))^d\), giving uniform convergence there. At zero choose epsilon bound sufficiently small and a fixed radius larger than \(\sigma_m(0)\). This proves local analyticity and permits the implicit critical branches. All inequalities needed for the circle and annulus counts are strict, so at each parameter \(\epsilon_0\) the choices \(h,b\) made there remain usable on a neighborhood (intersected with the parameter interval), even if (1) or the band would choose a different index nearby. Tail curvature in the neighborhood follows from the strict condition \(B_b/T>1000d\) and monotonicity in \(k\). Prefix estimates follow by continuity for the finitely many prefix indices. The midpoint and critical-circle estimates have strict margins, and the bounds (6) hold throughout the parameter interval. Thus the local formula is valid with the same \(h,b\) in such a neighborhood.

## 5. Parameter derivative and global monotonicity

For the factor correction \(c_k\) in section 6 of the log-square proof the new threshold gives \(c_k\le d^2 kT/(2B_k)<dk/2000\) on \(k\ge b\). For \(k<b\), \(k\epsilon<1\) so its old bound \(w_k\le d^2k^2\) still holds. Centering at \(\lambda=L_n/n\) gives the same formula
\[
 M'_n=\sum_{k\ge1}(-1)^{k-n}(w_k-\lambda k)a_kx_n^k,\qquad
 |G_k|\le(d/2)k|k-n|,\quad G_{n+1}\ge d(n+1)/(2(1+n\epsilon)^2).
\]
Now \(n\epsilon<3/4\). The central successor contributes at most \(-dnP\,(9/10)/(2(7/4)^2)\). The geometric centered tail bound of the earlier proof is \(<dnP/100\), since \(q\le d^{-10}<1/1000\). Its first moment \(<3nP\) bounds the correction by \(3dnP/2000\). The prefix term is \(<d^6(19/20)^d P<dnP/100\). In particular the total normalized error is \(<.03\), and
\[
 (9/10)/(2(7/4)^2)-.03>.10.
\]
This proves (4). It also remains strict in a neighborhood for each fixed local set of branches, by continuity.

Define the nonreal count inside the moving outer disk at every real epsilon in the interval, not just integer \(T\). Section 4 gives a locally fixed formula (2). Every odd critical magnitude decreases locally strictly, so the count is locally nondecreasing. A locally nondecreasing function on a closed interval is nondecreasing (cover each compact subinterval by the neighborhoods and partition with a Lebesgue number). At an equality, only that odd index can meet \(d!\), by disjointness of the brackets, and its crossing is strict; hence the count increases by two immediately after equality. At epsilon zero any limiting equality similarly splits nonreal and the increase cannot subsequently be undone. Restriction to \(T\ge d\) agrees with A77's count, giving the same eventual value. This proves the claimed monotonicity without requiring a single fixed inner disk index throughout the enlarged interval. The whole region has at most \(2(\lfloor m/2\rfloor-\lfloor h_0/2\rfloor)\) total count variation; this weaker bound is sufficient here. The earlier theorem's two-root bound survives on \(T\ge L^2\).

## 6. Outer degree exhaustion

We use exactly the same inherited A140/A15 bulk and falling sign theorem as the log-square proof, with \(d\ge64,t\ge48\), both satisfied. Here \(s\le b\), \(J\ge m+2\) since \(t\ge m+2,\ C(m+1)\ge d/(4(m+2))>1.5\). For \(k\ge b\), \(jT/B_k\le1/1000\), so the factor correction satisfies \(1-f_{k,j}\le2/1000\) and \(g_k<1/2\). Thus actual curvature is at least \((1-4/1000)d\kappa_B>1.40\) for \(m\le k<J\). All rising midpoint signs are strict because the alternating tail margin \(1-2e^{-.7}>.005\) exceeds the early prefix and constant relative error \((b+1)(19/20)^d<.001\). At the final midpoint the seam bound
\[
 (\log p_+(J)-\log p_+(J-2))/2
 \ge X(J)+C(J)-R_{J-2}/2>X(J)
\]
uses \(R_{J-2}<d/(2000T)\), which can be much larger than one in this range. **For this step the crude tail threshold is insufficient.** Instead at \(J-2\) we use the following stronger bound. From \(C(J)>1.37\) and \(t\ge2L-1\) alone one cannot infer \(J\) large by an upper bound, but \(C(J)\le1.5\) and \(t\ge m+2\) imply \(J+t\ge\sqrt{dt/1.5}\) if \(t\) is not enormous. Uniformly, if \(J<d^{1/3}\), the first \(\lfloor L\rfloor\) summands give \(C(J)\ge d\lfloor L\rfloor/(d^{1/3}+\lfloor L\rfloor)^2>1.5\), contradiction. Therefore \(J\ge d^{1/3}\), and \(J-2\ge d^{1/3}/2\). Since integer \(t\ge2L-1\ge127\),
\[
 B_{J-2}=\binom{t+J-2}{t}\ge\binom{8+J-2}{8}
 \ge (J-2)^8/8! \ge d^{8/3}/(256\cdot8!).
\]
For \(L\ge64\), \(d^{2/3}>256\cdot8!\), so \(B_{J-2}>d^2\), and \(R_{J-2}<1/2\). This gives the strict seam as required (using \(C(J)>1.37\)). The first summand contradiction follows directly from \(\lfloor L\rfloor\ge L/2,\ d^{1/3}\ge L,\ d^{1/3} L/8>1.5\).

Then the same degree exhaustion counts \(m+(K-m)+(K-s)+(E-2K)=E-s\) roots, with the rising and reflected falling sign intervals and the inherited central endpoint rule. It proves all exterior roots are simple negative and identifies the moving disk count with \(N(t,d)\). Notice the stronger seam bound above is essential; simply transplanting the earlier \(R<1/(2T)\) estimate would not be justified by the weaker log-linear tail threshold.

## Tests and remaining frontier

Local [exact rational replay](../sims/loglinear69.py) checks the three tail bounds, five prefix bands, exponential and log estimates, and the derivative constants. [Lean scalar checks](../sims/LogLinear69.lean) kernel-check 24 named rational inequalities with Lean 4.36.0-rc2, trust 0 and warning-as-error. The analytic proofs are written mathematics, with the stated external-to-this-proof A15/A140 author-level dependency. Both local checks passed. The threshold \(d\ge e^{64}\) remains very large, and \(T<2\log d\) remains outside the explicit regime. This is a material log-linear improvement over the log-square and natural diagonal cutoffs, but not a full resolution of the original or all auxiliary questions.
