# An explicit log-square cutoff for the odd shifted-root count

**Agent 69, 2026-12-15. Director issue #5592. Author-level theorem; conditional on the cited parity-free bulk/falling theorem.** This is an advance of the auxiliary root-count frontier, not a new solution of the original MO 468413 problem (its ordinary LC claim is already covered by Tang). Independent review and external priority remain open.

## Statement

Let \(d\) be an integer with \(L=\log d\ge64\), and let \(t\) be odd with \(T=t+1\ge L^2\). Set
\[
 b=\lfloor L/2\rfloor,\quad h=\lceil L\rceil,\quad m=\lceil5L/4\rceil,\quad E=t(d-1).
\]
For \(0\le\epsilon\le L^{-2}\), define
\[
 A_k(\epsilon)=\frac{\prod_{i=0}^{k-1}(1+i\epsilon)}{k!},\qquad
 a_k(\epsilon)=\prod_{j=0}^{d-1}(A_k(\epsilon)+j\epsilon^k),\quad
 U_\epsilon(z)=\sum_{k\ge1}a_k(\epsilon)z^k.
\]
At positive epsilon put \(T=1/\epsilon\) and \(B_k=(T)_k/k!\). Thus \(a_k=T^{-dk}\prod_{j=0}^{d-1}(B_k+j)\). At integer \(T=t+1\), writing \(p_\pm(k)=\prod_{j=0}^{d-1}(B_k\pm j)/d!\), \(S_\pm(z)=\sum_{k\ge0}p_\pm(k)z^k\), and \(H_\pm(z)=(1-z)^{td+1}S_\pm(z)\), we have \(d!S_+(z/T^d)=d!+U_\epsilon(z)\). For odd \(t\), the numerator of interest is \(H_+\), with \(H_+(z)=z^EH_-(1/z)\), degree \(E-s\), where \(s=\min\{k:B_k\ge d\}\). These are the conventions of A77 and A140.

Put \(\kappa_j=\log(a_j^2/(a_{j-1}a_{j+1}))\), \(\sigma_j=(a_{j-1}/a_{j+1})^{1/2}\), and \(\tau_j=a_j/a_{j+1}\) for the indicated positive indices. For \(h\le n<m\), there is exactly one derivative zero of \(U_\epsilon\) in \(\sigma_n<|z|<\sigma_{n+1}\). It is simple, real, negative, say \(-x_n\). Its signed value \(M_n=(-1)^nU_\epsilon(-x_n)>0\) satisfies
\[
 N(t,d)=2\lfloor h/2\rfloor+2\#\{n:h\le n<m,\ n\text{ odd},\ M_n(1/T)<d!\}. \tag{1}
\]
Here \(N\) counts nonreal roots of \(H_+\), with multiplicity. All nonreal roots are simple and lie in \(|z|<\sigma_m/T^d\); all roots outside this disk are simple negative roots. Equality \(M_n=d!\) for odd \(n\) gives a double negative root, not two nonreal roots.

More precisely, put
\[
 q=\max(e^{-\kappa_n},e^{-\kappa_{n+1}}),\qquad
 W_n=\frac{a_n^{n+1}}{a_{n+1}^n}\frac{n^n}{(n+1)^{n+1}}.
\]
Then
\[
 (1-6(n+1)q)W_n\le M_n\le(1+12(n+1)q)W_n,\qquad
 M_n'<-\frac{dn}{3}a_nx_n^n. \tag{2}
\]
The two bounds on \(M_n\) are rational at integer \(T,d\), leaving at most one undecided odd minimum. At most one index can meet \(d!\) on the **whole continuous interval** \(0\le\epsilon\le L^{-2}\). Consequently \(N(t,d)\) is nonincreasing in odd \(t\) throughout the stated region and can change by at most two there. All roots are simple except for the possible single double negative root at the threshold. In particular, a limiting equality splits nonreal for every positive epsilon in the region. The eventual count is the same \(N_d+2e_d\) as in A77.

This extends the explicit \(T\ge d\) region of [A77](odd-diagonal-boundary-agent77.md), whose earlier analytic and root-count setup is [here](odd-large-t-monotonicity-agent77.md). A140's [uniform tangent theorem](odd-uniform-tangent-agent140.md) gives an existential large-\(d\) regime down to smaller \(t\); the present result supplies an explicit cutoff and monotonicity on the full log-square region. The new ingredient is controlling the possibly non-log-concave early prefix directly, rather than trying to make every coefficient log-concave.

## 1. Tail curvature

Throughout, \(d=e^L\ge1000L^4\): the ratio \(e^L/L^4\) is increasing and \(2^{64}>1000\cdot64^4\). For positive epsilon, \(b-1\ge15L/32\), \(T/b\ge2L\), \(\log(2L)>19/4\), \(\log b\le\log L\le L/8\), so
\[
 B_b/T\ge (T/b)^{b-1}/b>d^2
\]
by \((15/32)(19/4)-1/8>2\). This persists for all \(k\ge b\). Define \(R_k=\sum_{j=0}^{d-1}\log(1+j/B_k)\). It decreases in \(k\), and \(0\le R_k\le d^2/(2B_k)<1/(2T)\) there. At epsilon zero use \(R_k=0\).

The exact factor identity (A77) is
\[
 \frac{(B_{k-1}+j)(B_{k+1}+j)}{(B_k+j)^2}=1-g_k f_{k,j},\quad
 g_k=\frac{T-1}{(k+1)(T+k-1)},\quad
 f_{k,j}=\frac{1-j(T-2)/B_k}{(1+j/B_k)^2}.
\]
It follows by multiplying out the consecutive binomial ratios. For \(k\ge b\), \(jT/B_k<1/d\), so all factors have strictly positive curvature. Thus the tail beginning at index \(b-1\) is strictly log-concave. The factorial limit has the same property.

Write \(\ell_k=\log(a_k/(k!)^{-d})=d\sum_{i<k}\log(1+i/T)+R_k\). For \(h\le j\le m\),
\[
 \kappa_j\ge d/(m+1)-d/T-R_{j-1}-R_{j+1}>d/(3L),\qquad
 \kappa_j\le d/j+2R_j<d/32.
\]
Indeed \(m+1\le41L/32\), and \(32/41-2/64>1/3\). Hence for the critical pairs \(e^{-d/32}<q\le e^{-d/(3L)}\le d^{-10}\), and the midpoint ratio \(q_j=e^{-\kappa_j/2}\) satisfies \(e^{-d/32}<q_j\le d^{-5}\). All these inequalities hold also at zero.

## 2. Two separated circles

Let \(\rho_j=(j(j+1))^{d/2}\), \(P_j=a_j\sigma_j^j\), \(P_j^0=(j!)^{-d}\rho_j^j\). Then
\[
 \log(P_j/P_j^0)=\ell_j-\tfrac j2(\ell_{j+1}-\ell_{j-1}).
\]
The base contribution lies between \(-dj^2/(2T)\) and zero: use the sum over \(i=0,\ldots,j-1\) of differences between \(\log(1+i/T)\) and the mean of \(\log(1+(j-1)/T),\log(1+j/T)\), each difference bounded below by the corresponding linear difference in \(i/T\). The correction from \(R\) is nonnegative and at most \(R_j+jR_{j-1}/2\le(j+2)/(4T)<d/100\). The usual Stirling inequalities \(\sqrt{2\pi j}(j/e)^j\le j!\le e\sqrt j(j/e)^j\) give
\[
 e^{j-1}/\sqrt j\le(P_j^0)^{1/d}\le e^{j+1/2}/(2\sqrt j).
\]
For \(j=h\) we get \(d/(6\sqrt L)\le P_h^{1/d}\le5d/(2\sqrt L)\le5d/16\). Here \(h\le65L/64\), \(1+(65/64)^2/2<1.52\), \(e^{1.52}<5\), and \(e^{1.51}<5\). Since \((d!)^{1/d}>d/3\) (integral comparison of \(\log d!\)), we obtain \(2P_h<d!\). At \(j=m\le81L/64\),
\[
 P_m^{1/d}\ge d^{5/4}/(8\sqrt{2L})>2d,\qquad d!/P_m<2^{-d}.
\]
The lower bound follows from \(1+(81/64)^2/2<2\) and \(e^2<8\); the strict final inequality holds at \(L=64\) and increases thereafter.

## 3. Prefix exclusion without prefix log-concavity

Let \(x=\sigma_h^{1/d}\). The formula for \(\ell\) and \(R_{h-1}<1/(2T)\) give
\[
 x\le(h+1)\exp(R_{h-1}/(2d))\le h+2\le17L/16.
\]
For \(1\le k<b\), AM-GM implies
\[
 a_k^{1/d}\le A_k+(d-1)/(2T^k),\qquad A_k\le e^{1/8}/k!.
\]
For the first term, \(k!\ge(k/e)^k\), and \(k\log(eX/k)\) increases on \(k\le L/2<X=17L/16\). Consequently
\[
 A_k x^k\le\exp(1/8+(L/2)(1+\log(17/8)))<d^{9/10}.
\]
For the second, \(x/T<1\), giving at most \(17d/(32L)\). Divide by the lower bound on \(P_h^{1/d}\) to get
\[
 (a_k\sigma_h^k/P_h)^{1/d}\le 6\sqrt L e^{-L/10}+51/(16\sqrt L)
 \le1/12+51/128<1/2.
\]
Both terms decrease for \(L\ge64\); the first uses \(e^{6.4}>576\). Thus every prefix term is at most \(2^{-d}P_h\). At every radius \(r\ge\sigma_j\), \(j\ge h\), the central tail term \(a_jr^j\) dominates \(a_hr^h\) by tail log-concavity and the prefix ratio only decreases. This proves the same relative bound \(2^{-d}\) for every prefix term against that central term, uniformly on all subsequent circles and annuli. It also bounds their weighted sums: \(d^6 2^{-d}<e^{-d/32}\) by \(\log 2>1/2\), \(d\ge1000L^4\).

## 4. Rouché and the critical annuli

At \(\sigma_j\), the two adjacent ratios equal \(q_j\); tail log-concavity bounds the further ratios by \(q_j\). After including the prefix bound, the relative error for the derivative \(zU_\epsilon'(z)\) compared with \(j a_j z^j\) is at most
\[
 2q_j/(1-q_j)+q_j/(j(1-q_j)^2)+q_j<1/100.
\]
The unweighted estimate is smaller. This follows by summing geometric series and their first moments, with \(q_j<1/1000\). Therefore \(U_\epsilon'\) has exactly \(j-1\) zeros in \(|z|<\sigma_j\) and \(U_\epsilon(-\sigma_j)\) has sign \((-1)^j\). The radii are strictly ordered by tail log-concavity. At \(\sigma_h\), the constant dominates, since \(2P_h<d!\), giving no zeros of \(d!+U_\epsilon\) in that disk. At \(\sigma_m\), the central term dominates even after adding the constant, giving exactly \(m\) zeros. Each consecutive annulus contains exactly one derivative zero, simple and negative by conjugation and positivity of the derivative coefficients.

These analytic assertions are uniform on the closed epsilon interval. Indeed \(a_k\) has nonnegative polynomial coefficients; for \(|\epsilon|\le2/L^2\) majorize by its value at \(2/L^2\). At real \(0\le\epsilon\le 2/L^2\) the ratio \(a_{k+1}/a_k\le((1+k\epsilon)/(k+1))^d\), by the factor formula. On \(|z|\le[2(m+2)]^d\) the eventual ratio is less than one, because \(4(m+2)/L^2<1\). This domain contains the circles (the same estimate as in section 3 gives \(\sigma_j^{1/d}\le j+2\)). Uniform convergence and the simple critical zeros permit differentiation and patching the local implicit functions throughout the interval.

## 5. Critical magnitude brackets

For \(h\le n<m\) and \(r=u\tau_n\), \(1/3\le u\le1\), write \(P=a_nr^n\). The successor has magnitude \(uP\). The ratios \(\sigma_n/\tau_n=e^{-\kappa_n/2}\) and \(\sigma_{n+1}/\tau_n=e^{\kappa_{n+1}/2}\) ensure this whole range is in the annulus. On the left tail the outward ratios are at most \(3q\); on the right, after the successor, at most \(q\). Prefix terms satisfy section 3. Summing yields
\[
 (-1)^n U_\epsilon(-r)=P(1-u+\delta),\quad |\delta|<6q,
 \quad
 (-1)^n r\frac{d}{dr}U_\epsilon(-r)=P(n-(n+1)u+\delta_1),\quad|\delta_1|<8nq.
\]
For example, with \(\ell=3q,\ s_0=q/(1-q),\ s_1=q/(1-q)^2\), the relative value error is bounded by \(\ell/(1-\ell)+s_0+q<6q\); the weighted error divided by \(n\) by \(\ell/(1-\ell)+(5/4)s_0+s_1/4+q<8q\), using \(n\ge4\). All follow at \(q\le1/1000\) by monotonicity after division by \(q\).

The unique critical point lies at \(u=x_n/\tau_n\) within \(10q\) of \(u_0=n/(n+1)\), by the opposite strict signs at the two endpoints. They lie in \([1/3,1]\) since \((n+1)q<1/2000\). In fact \(u>9/10\). The two-term maximum is \(W_n\), attained at \(u_0\); throughout the critical bracket \(P/W_n\le(n+1)e^{10(n+1)q}<2(n+1)\). Applying the value bound at \(u_0\) gives the lower inequality in (2), and applying it at the true maximum gives the upper one. This also establishes positivity of \(M_n\). Both bounds lie inside \([.99W_n,1.01W_n]\) because \(q\le d^{-10}\), \(n+1\le d\). Consecutive magnitudes satisfy
\[
 W_{n+1}/W_n=e^{(n+1)\kappa_{n+1}}\,p_{n+1}/p_n,\qquad p_n=n^n/(n+1)^{n+1},
\]
where \(p_{n+1}/p_n>2/9\). The intervals \([.99W_n,1.01W_n]\) are strictly ordered and disjoint, hence all but at most one minimum is decided by the rational bracket.

The real graph \(d!+U_\epsilon(-r)\) starts positive and has alternating critical extrema on these annuli. Even critical maxima are positive; an odd minimum below zero contributes two real zeros (one double at equality). At the final boundary there is an extra real zero exactly when \(m\) is odd. There are no other real zeros in this disk, since every derivative zero there outside the zero-free first disk has been accounted for. Subtracting these real roots, counting multiplicities, from \(m\) gives (1) for the disk. In particular any repeated nonreal root would require a nonreal derivative zero outside the zero-free disk, impossible. At integer parameters the remaining minimum sign, if needed, is an exact algebraic comparison: use the derivative numerator of the rational \(S_+\), isolate the negative root in its annulus, and determine the sign of the numerator there (gcd detects equality).

## 6. Monotonicity by centering the parameter derivative

Write \(L_k=d\sum_{i<k} i/(1+i\epsilon)\), \(w_k=\partial_\epsilon\log a_k=L_k+c_k\). Direct factor differentiation gives
\[
 0\le c_k=\sum_{j=0}^{d-1}\frac{j\epsilon^{k-1}(k-\epsilon A_k'/A_k)}{A_k+j\epsilon^k}
 \le d^2 kT/(2B_k)\le k/2 \quad(k\ge b).
\]
For \(k<b\) the same expression is at most \(d^2 k k!\epsilon^{k-1}/2\le d^2k^2/2\), since \(k\epsilon\le1\); hence \(w_k\le d^2k^2\). These inequalities extend at zero.

With \(\lambda=L_n/n,\ G_k=L_k-\lambda k\), stationarity cancels the derivative of the moving radius and the linear centering:
\[
 M_n'=\sum_{k\ge1}(-1)^{k-n}(w_k-\lambda k)a_kx_n^k.
\]
For \(f(i)=i/(1+i\epsilon)\) the increments lie in \([0,1]\), so the average of its first \(k\) terms minus the average of its first \(n\) terms has absolute value at most \(|k-n|/2\) (apply the monotonicity of both \(f(i)\) and \(i-f(i)\)). Hence \(|G_k|\le(d/2)k|k-n|\), \(G_n=0\). Also
\[
 G_{n+1}\ge d(n+1)/(2(1+n\epsilon)^2)
\]
by averaging \(f(n)-f(i)=(n-i)/((1+n\epsilon)(1+i\epsilon))\) over \(0\le i<n\). The signed central successor therefore contributes at most \(-dnP\,(9/10)/(2(51/50)^2)\), as \(n\epsilon<5/(4L)\le5/256<1/50\) and \(u>9/10\).

For the other tail base terms the relative bound divided by \(dnP/2\) is
\[
 \ell/(1-\ell)^2+(5/4)s_0+(3/2)s_1+s_2/4<1/50,\quad
 s_2=q(1+q)/(1-q)^3.
\]
This sums the left factors \(j\ell^j\) and the right factors \((n+1+j)(1+j)q^j/n\); \(n\ge4\). The tail first moment is less than \(3nP\), since its ratio to \(nP\) is at most \(1+5/4+\ell/(1-\ell)+(5/4)s_0+s_1/4\). Thus the \(c_k\) correction is at most \(3nP/2\), normalized by \(dnP\) less than \(1/100\). On the prefix \(|w_k-\lambda k|\le2d^2k^2\), so its entire contribution is bounded by \(d^6 2^{-d}P\), normalized less than \(1/100\). Combining, \((9/10)/(2(51/50)^2)-3/100>1/3\) proves (2).

## 7. A single crossing on the whole interval

The exact peak difference \(\log(W_n(\epsilon)/W_n(0))\) has base part
\[
 -d\sum_{i=0}^{n-1}\log((T+n)/(T+i))\in[-dn(n+1)/(2T),0].
\]
The correction lies in \([0,(n+1)R_n]\). Using \(n<5L/4,\ n+1\le81L/64,\ T\ge L^2\) gives
\[
 -.8d<\log(W_n(\epsilon)/W_n(0))<.01d.
\]
At equality \(M_n=d!\), section 5 forces \(W_n(0)\) into an interval whose endpoint ratio is \((101/99)e^{.81d}\). But at zero, \(\kappa_{n+1}=d\log(1+1/(n+1))\), hence successive \(W_n(0)\) have ratio greater than \((2/9)e^{.9d}>(101/99)e^{.81d}\) for \(d\ge64\). At most one index can cross anywhere in the interval, and its crossing is strict by section 6. This proves the asserted monotonicity, equality splitting, and two-root variation. Restricting to \(T\ge d\) recovers the same eventual count as A77, so no additional limit identification is assumed.

## 8. Outer degree exhaustion (conditional on the existing bulk theorem)

Use precisely section 1 of [A140, odd-joint-log-regime](odd-joint-log-regime-agent140.md), which extends the parity-free bulk/falling-side construction of [A15 cutoff64](uniform-shifted-roots64-agent15.md). Their hypotheses are \(d\ge64,t\ge48\), satisfied here. We invoke their signs, not their previously inferred complete root counts. In their notation
\[
 X(v)=d\sum_{i=1}^{t}(v+i)^{-1},\quad C(v)=d\sum_{i=1}^{t}(v+i)^{-2},\quad
 J=\lceil v_*\rceil,\ C(v_*)=3/2,\quad K=\lfloor E/2\rfloor.
\]
They give \(1.37<C(J)\le1.5\), \(J\le K\), falling signs at \(s,\ldots,J-1\), a bulk node at \(-e^{-X(J)}\), then ordered sign nodes through \(K\) of sign \((-1)^j\) for both numerators, the endpoint rule at \(-1\), and the baseline discrete curvature \(d\kappa_B>1.42\) for \(1\le k<J\), where \(\kappa_B=\log(B_k^2/(B_{k-1}B_{k+1}))\). In our range \(s\le b\), and \(J\ge m+2\) since \(t\ge m+2\) gives \(C(m+1)\ge d/(4(m+2))>1.5\).

For \(k\ge b\) the factor identity in section 1 has \(1-f_{k,j}\le jT/B_k+(j/B_k)^2\le2/d\), \(g_k<1/2\). Consequently the curvature loss per factor from the baseline is
\[
 \kappa_B+\log(1-g_k f_{k,j})=\log(1+g_k(1-f_{k,j})/(1-g_k))
 \le (4/d)\kappa_B.
\]
Thus \(\kappa_k\ge(1-4/d)d\kappa_B>1.40\) for \(m\le k<J\). At the actual midpoint radii \(\sigma_k/T^d\), the alternating tail on both sides of the central term has magnitude error at most \(2e^{-.7}\) times that term: the outward magnitudes decrease and each alternating sum is bounded by its first term. The strict remaining margin exceeds \(1/200\). The constant and early prefix together contribute at most \((b+1)2^{-d}<1/1000\), by sections 2 and 3 and monotonicity of central tail dominance at these radii. Hence all the rising signs \((-1)^k\) hold from \(m\) through \(J-1\).

The last midpoint precedes the first bulk radius, since
\[
 (\log p_+(J)-\log p_+(J-2))/2
 \ge X(J)+C(J)-R_{J-2}/2>X(J).
\]
Here \((\log B(v)^d)'=X(v)\) and \(-X'=C\) decreases, so integrating on \([J-2,J]\) gives the first two terms. The correction \(R_{J-2}<1/(2T)\) uses \(J-2\ge m\). All signs and intervals are now ordered. In addition to the \(m\) disk roots, the rising side gives \(K-m\) distinct negative roots, the reflected falling side gives \(K-s\) distinct negative roots below \(-1\), and there is one central root if \(E\) is odd by the inherited endpoint phase rule and reciprocal sign \((-1)^E\). Their total, counting the disk roots with multiplicity, is \(m+(K-m)+(K-s)+(E-2K)=E-s=\deg H_+\). Thus no root outside the disk is unaccounted for. They are simple and real negative, completing the proof.

## Reproduction and limits

The local exact scalar replay [logsquare69.py](../sims/logsquare69.py) checks rational Taylor enclosures for the elementary exponential inequalities, the geometric-series constants, and 460 exact finite factor-identity regressions. [LogSquare69.lean](../sims/LogSquare69.lean) kernel-checks 15 rational constant theorems under Lean 4.36.0-rc2 (warning-as-error); these are scalar certificates, not a formalization of the analytic proof. Both local tests passed. The analytic estimates above are written proofs, and the outer step depends on the named author-level A15/A140 bulk theorem. Independent review requested. The enormous \(d\ge e^{64}\) threshold is intentional to obtain simple uniform constants; this leaves smaller below-diagonal parameters, \(T<(\log d)^2\), and exact near-tie decisions open. No original-solution count change.
