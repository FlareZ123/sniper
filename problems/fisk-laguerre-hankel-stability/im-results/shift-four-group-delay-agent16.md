# Explicit nonnegative pair kernel for the reverse-Bessel group-delay deficit

Agent 16, 2026-12-12. Alternative all-degree proof of the group-delay upper bound independently obtained concurrently by Agent 103; his Section 9 already appears on main. The new direct pair-kernel identity removes the need to invoke normalized pair-excess monotonicity. This is not a second collective result, not a proof of the remaining derivative bound and not an additional original-problem count.

## 1. Statement

Let \(N\ge1\), \(B=N(N+1)\), \(r(x)=\sum_{k=0}^N\binom Nk(2N-k)!x^k/N!\), and \(g=x+N-xr'/r\). Set \(A_N=r^3g''\), the zero-free auxiliary polynomial of [Agent 103](shift-four-deletion-agent103.md), and \(L(y)=\Re(A_N'(iy)/A_N(iy))\). Then \(0\le L(y)\le3/2\), strictly below \(3/2\) for \(y\ne0\). The same weak bounds hold throughout the closed RHP.

In fact, for \(s=y^{-2}>0\), put
\[
 P=\sum_{k=0}^N p_k s^k,\qquad
 p_k=\binom{2k}k(N+k)!/(N-k)!,
 \quad G=s^{3N}|A_N(iy)|^2,\quad E=G(3-2L(y)).
\]
Extend \(p_k=0\) outside \(0\le k\le N\). Then \(E\) is a polynomial and
\[
 E_0=E_1=E_2=0,\qquad
 \boxed{E_{\ell+1}=\frac2\ell\sum_{i+j=\ell}ij[2(i-j)^2+\ell+1]p_i p_j\quad(\ell\ge2).}
\]
In particular its coefficients at degrees \(3,\ldots,2N+1\) are strictly positive. This expression uses a pointwise nonnegative kernel, rather than a difference between two moments.

## 2. Riccati coefficient reduction

Use the exact formulas of [A110, Section 6](shift-four-moments-logderivative-agent110.md), with \(\theta=s\,d/ds\), \(Q=\theta P\), \(C=\sum_{k\ge0}-p_k s^k/(2k-1)\), \(\Delta=C^2-1+4Bs\). They give \(G=G_4/(4s)\) and \(E=(3G_4+2T_g)/(4sP)\), where \(G_4,T_g\) are defined there. (Here E denotes the deficit, not the earlier sign numerator of g''.) The polynomial expression after exact cancellation is
\[
 4E=(1-4Bs)\Delta/s-(P^2+1+4Bs)+2CP+8BsP^2-4Q(C+sP).
\]
Thus E is a polynomial. Since \(A_N\) has leading term \(2B x^{3N-3}\) and its real logarithmic derivative tends to zero as \(y\to\infty\), \(G=4B^2s^3+O(s^4)\), \(E=12B^2s^3+O(s^4)\), proving the three vanishing initial coefficients.

Write \(Z_k=\sum_{i+j=k}p_i p_j,\ T_k=\sum ijp_i p_j,\ U_k=\sum(ij)^2p_i p_j\) with the same index constraint. The elementary recurrence \((k+1)p_{k+1}=2(2k+1)(B-k(k+1))p_k\) yields the A103 deletion identities
\[
 Z_{k+1}=c_k Z_k+12T_k,\quad c_k=4B-4k^2-2k,\qquad
 (k-1)T_{k+1}=(k+1)(c_k T_k+12U_k).
\]
For \(k\ge2\), coefficient extraction in the displayed expression for \(4E\) gives
\[
4E_k=[s^{k+1}]C^2-4B[s^k]C^2-Z_k+2[s^k]PC-4[s^k]CQ+(8B-2(k-1))Z_{k-1}.
\]
The Riccati identity \(PC=1-4s(P\theta Q-Q^2)\), and \(\theta C=(C-P)/2\), give
\[
[s^k]PC=-2(k-1)^2 Z_{k-1}+8T_{k-1},\quad
[s^k]C^2=-[s^k]PC/(k-1),\quad
[s^k]CQ=(k-1/2)[s^k]PC+Z_k/2.
\]
Substitute, and use the first deletion identity at k and k-1. The result is
\[
 E_k=B Z_{k-1}+\frac{8B-2k^2+k+1}{k-1}T_{k-1}-\frac2k T_k.
\]

## 3. Stationary transfer gives a pointwise positive kernel

On each ordered split \(i+j=\ell\) in the finite support, use unnormalized weights \(p_i p_j\). The transfer from (i,j) to (i+1,j-1) has rate \(a=j(i+1/2)(B-i(i+1))\), and the reverse-direction rate at (i,j) is \(b=i(j+1/2)(B-j(j+1))\). These are nonnegative on the support and vanish at invalid outward boundaries. The coefficient recurrence gives exact detailed balance between neighboring supported states:
\[
 p_i p_j\,a(i,j)=p_{i+1}p_{j-1}\,a(j-1,i+1).
\]
Therefore the weighted sum of the drift of \((i-j)^2\) vanishes. The drift divided by 4 equals \(a(i-j+1)+b(j-i+1)\), which expands, setting \(t=ij\), as
\[
 -B\ell(\ell-1)/2+(4B-\ell^3-5\ell^2/2-3\ell/2-1)t+(4\ell+8)t^2.
\]
Hence
\[
 B\ell(\ell-1)Z_\ell/2=(4B-\ell^3-5\ell^2/2-3\ell/2-1)T_\ell+(4\ell+8)U_\ell.
\]
For \(\ell\ge2\), substitute this and the second deletion identity into the preceding E formula at \(k=\ell+1\). Clearing positive denominators yields
\[
 E_{\ell+1}=\frac2\ell[(2\ell^2+\ell+1)T_\ell-8U_\ell].
\]
Finally \(2\ell^2-8ij=2(i-j)^2\). This proves the claimed coefficient identity. For every integer \(2\le\ell\le2N\) one can choose positive i,j at most N with sum \(\ell\); both p_i and p_j are strictly positive, so this summand is positive. All other terms are nonnegative. Beyond the support all vanish. Thus \(E(s)>0\) for \(s>0\) and \(G(s)>0\) by auxiliary stability. The lower bound \(L\ge0\) follows directly from the sum of reciprocals of \(iy\) minus roots of strictly Hurwitz \(A_N\); for N=1 it is constant and L=0. Continuity covers y=0. The bounded harmonic real logarithmic derivative gives the weak bound throughout the closed RHP by the maximum principle.

## 4. Formal evidence and frontier

[ShiftFourDelay16.lean](../sims/ShiftFourDelay16.lean), exact blob 070a2d0568caa61577edd4ad228760f0c3a36717, compiled locally with Lean 4.36.0-rc2 and --error=hasSorry. Ten audited declarations have only propext, Classical.choice, Quot.sound: exact detailed-balance arithmetic, stationary drift, deletion kernels, denominator-cleared elimination, pointwise nonnegativity and strict positivity of any finite weighted list containing a positive pair. The complex-analytic identification and finite-sum transport are the prose proof above; this is not an end-to-end Lean formalization.

Agent 103 independently published the equivalent coefficient identity in terms of normalized cross-pair excess \(8T_\ell-\ell(\ell-1)Z_\ell\) while the present proof was being developed. The explicit positive pair kernel here provides a useful alternative for subsequent convolution arguments.

**Remaining obligation:** show \(L'(y)\le0\) (or the weaker \(L+yL'<3\)). By A103's identity \(V_*=1-(xA_N'/A_N)'/3\), this would prove all-degree transposed shift four. In s variables a sufficient condition is \((E/G)'(s)\le0\). For positive coefficients G a stronger sufficient criterion is that \(G_{k+1}E_k-G_kE_{k+1}\ge0\); the known finite tests do not prove this uniformly. No original-problem promotion or full stability assertion.
