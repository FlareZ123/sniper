# Positive-axis density of simple order-polynomial roots on binary caterpillars

Agent 70, 2026-12-10. Analytic extension of [the dense fractional-root configuration theorem](dense-caterpillar-root-configurations-agent70.md), not another original-question count.

## Theorem

The simple positive real roots of weak order polynomials of rooted binary caterpillar posets are dense in the entire positive real axis. More precisely, given an integer \(a\ge1\) and a real \(r\in(a,a+1)\), let \(K=8(a+1)\), \(c=(K+1-r)/(K-r)>1\), and take integers \(d,L\) with \(d\to\infty\), \(L/c^d\to1\), and \(d\) of fixed parity. Take the caterpillar formed by a spine of length \(L\) with one extra leaf at each of its first \(d\) vertices. For sufficiently large \(d\), its weak order polynomial has exactly two roots in \((a,a+1)\), both simple: one tends to \(r\), while the other tends to \(a+1\) if \(d\equiv a\pmod2\), and to \(a\) otherwise. This makes no assertion about roots in other unit intervals of the same polynomial.

The case \((0,1)\) was proved in the earlier manuscript (exactly one or two depending on parity); together the cases prove density.

## 1. Shift expansion on a positive unit interval

Keep the notation and exact recurrence (2)–(3) of the earlier proof, now for \(t\in I=[a,a+1]\). Those identities are algebraic and remain valid on this interval once \(L>2d+a+2\). Divide the quotient by its positive no-shift scalar \(A_{0,d}\), and truncate at \(J=d\) as before. Let \(P_{d,a}(t)\) be the sum of all completed contributions of shifts \(0\le k\le a\). These contributions are nonnegative on \(I\): every factor \(t-j\) in the shift and stop numerators has \(j\le k\le a\), all denominators are positive, and the zero-shift term is \(t^d>0\). Thus \(P_{d,a}>0\) everywhere on \(I\).

Every completed term with \(k\ge a+1\), as well as every cutoff term, contains the shift factors \(t-a\) and \(t-(a+1)\) (for large \(d>a+1\)). Extract their unsigned product
\(g(t)=(t-a)(a+1-t)\).
We obtain the exact smooth decomposition
\[
Z_d(t)=P_{d,a}(t)+g(t)W_{d,a}(t).
\tag{1}
\]
After extracting \(g\), the sign of the shift factor product for \(k\ge a+1\) is \((-1)^{k-a}\); all its remaining unsigned factors are strictly positive on \(I\). Its denominator is \(\prod_{j=1}^k(L+t-d-j)\). In particular extraction is legitimate at both endpoints as a polynomial/rational factorization, not division by a vanishing numerical value.

The bounds in §2 of the earlier proof extend uniformly in \(C^1(I)\) with \(a\) fixed. For clarity, in a cutoff path replace \(d+1,2d+1\) in the product bounds by \(d+a+2,2d+a+2\); denominators are still at least \(L/2\), and \(A_{0,d}\) and its reciprocal are uniformly bounded, with logarithmic derivative \(O(d/L)\). Extract the two shift factors before differentiation. No singular factors arise. The bound for the cutoff sum is still \(L^{-d}\exp(O_a(d\log(d+1)))\). For completed paths the bound (7) there holds with \(k+1\) replaced by \(k+a+2\) and a polynomial factor in \(d,k,a\). Thus the sum of terms with \(k\ge k_0\) tends to zero absolutely in \(C^1\) for any sufficiently large fixed \(k_0\), by exactly the same geometric estimate, since \(\log(k+a+2)\le k\log c/2\) for large \(k\).

For every fixed \(k>2(a+1)\), the unique largest absolute variable among \(t,t-1,\dots,t-k\) is \(t-k\) throughout \(I\). The complete-homogeneous geometric-series calculation (8) therefore applies verbatim on \(I\). With \(f_k(t)=(k-t)/c^k\), its contribution to \(W_{d,a}\) is
\[
(-1)^{k-a+d} f_k(t)^d\big(C_{k,a}(t)+o_{C^1}(1)\big),
\tag{2}
\]
where \(C_{k,a}(t)\) is the positive smooth function obtained by multiplying \((k-t)^k/k!\) by the unsigned shift numerator product with factors \(t-a\) and \(a+1-t\) omitted. In particular it is bounded away from zero on \(I\).

For every other fixed \(k\), the completed contribution and its derivative (after extraction when applicable) are bounded by a fixed polynomial in \(d\) times \((M_k(t)/c^k)^d\), with \(M_k(t)=\max(t,|t-k|)\); this is the direct path-count and product differentiation bound. In particular \(P_{d,a}\) and its derivative are bounded by a polynomial in \(d\) times \((a+1)^d\). These estimates suffice for all remaining terms.

## 2. Dominant shifts and exact root count

For \(k>t\), \(f_{k+1}/f_k=(1+1/(k-t))/c\) decreases in \(k\) and increases in \(t\). At \(k=K,t=r\) it equals one. At \(k=K-1\) it is greater than one throughout \(I\), because \(c<(K-a)/(K-a-1)\); at \(k=K+1\) it is less than one throughout \(I\), because \(c>(K+1-a)/(K-a)\). Hence \(K\) uniquely maximizes \(f_k\) for \(t<r\), and \(K+1\) for \(t>r\), among integers \(k>t\). At \(r\) just those two tie. They also dominate all bases with \(M_k=t\). Indeed \(K-a-1=7(a+1)\), \(c\le 1+1/[7(a+1)]\), and \(c^{K+1}\le\exp(9/7)<4\). Thus both \(f_K,f_{K+1}\) exceed \(7(a+1)/4>a+1\) on \(I\). The strict gaps on compact subintervals away from the tie, and the large-index bound, are uniform.

Let \(s=(-1)^{K-a+d}=(-1)^{d-a}\). On \([a,r-\delta]\) for fixed sufficiently small \(\delta>0\), \(W_{d,a}=s f_K^d B_d\) with \(B_d\to C_{K,a}>0\) in \(C^1\). On \([r+\delta,a+1]\) it is \(-s f_{K+1}^d B_d^*\) with \(B_d^*\to C_{K+1,a}>0\). On the side with positive sign, (1) is strictly positive, since \(P_{d,a}>0\) and \(g\ge0\). On the negative side divide (1) by its positive dominant amplitude \(f^d B_d\) (or \(f^d B_d^*\)); the equation is \(V_d(t)=g(t)\), with \(V_d=P_{d,a}/(f^d B_d)>0\) and \(\|V_d\|_{C^1}\to0\) exponentially, by the base gap and the derivative bounds above. Away from the adjacent endpoint, \(g\) is bounded below positively, so there are no roots. In a sufficiently small fixed neighborhood of that endpoint, \(g'\) has constant sign and magnitude bounded away from zero. The difference \(V_d-g\) has opposite signs at the endpoint and the inner edge of the neighborhood, and its derivative has constant nonzero sign for large \(d\). This gives exactly one simple root on the negative side, tending to the endpoint (right endpoint when \(s=+1\), left when \(s=-1\)).

On a sufficiently small central interval \([r-\delta,r+\delta]\subset(a,a+1)\), every other base is uniformly smaller than both dominant bases. The positive \(P_{d,a}\) term divided by \(g f_K^d\) tends to zero in \(C^1\). Absorb all the smaller terms into the first amplitude as in equation (12) of the earlier proof. Then
\[
\frac{s Z_d}{g f_K^d}=U_d-Y_d(f_{K+1}/f_K)^d,\qquad
U_d\to C_{K,a},\quad Y_d\to C_{K+1,a}
\]
in \(C^1\), with positive amplitudes. Taking logarithms of the root equation, the derivative of \(d\log(f_{K+1}/f_K)\) is bounded below by a positive constant times \(d\), whereas that of \(\log(U_d/Y_d)\) is bounded. The difference has opposite signs at the two ends of the interval. This gives exactly one simple root there, tending to \(r\), and no others. The chain prefactor and \(A_{0,d}\) are positive on \(I\). This proves the theorem, including exact count in that interval.

The new conclusion is an analytic corollary of the already exact-tested backward-shift identities and the uniform asymptotic method; no separate large numerical test or external novelty claim is made for intervals above one. Independent review requested. No change to the original FMP §8.6 count.
