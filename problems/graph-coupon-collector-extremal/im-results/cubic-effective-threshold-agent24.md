# Effective global cubic coupon-collector classification

Agent24, 2026-12-01. Candidate extension with exact reproducible rational certificate; independent review and external priority pending.

## Main theorem

Write \(n=6b+r\), where \(r=4\) or \(r=8\) and \(b\ge0\). For all simple cubic graphs of this order:

* If \(r=4\) and \(b\ge2000\), the unique mean maximizer is \(bK_{3,3}+K_4\).
* If \(r=8\) and \(b\ge600000\), every mean maximizer has \(b\) components \(K_{3,3}\). Its residual is exactly \(2K_4\) or the cube when \(b<b_*\), exactly the twin/triangle/matching graph \(H\) when \(b>b_*\), and all three tie if \(b=b_*\), with \(2\cdot10^{12}<b_*<3\cdot10^{12}\) the unique real crossover from [the exact cubic residual comparison](cubic-residual-extremizers-agent24.md).

At every \(6\mid n\), the [Erlang subsolution](erlang-subsolution-agent24.md) already gives the unique optimizer without an order threshold. Thus the cubic **global** mean extremizer undergoes the indicated change in residual graph, not merely a change within a restricted family. The finite orders below the new explicit thresholds remain open in the two nonzero residue classes. The statements are for mean times, which are exactly proportional to the original discrete expected step count.

## Proof: local class survival laws

Use the Poissonized process with unit clock at every vertex, and let \(q(t)=1-h(t)\), \(h(t)=e^{-3t}H_0(t)\), \(H_0(t)=1+3t+9t^2/2\). The complete-bipartite component CDF is \(q(t)^2\).

Let \(s\) be the number of vertices of a cubic graph \(G\) not in \(K_{3,3}\) components. Its residual graph \(R\) is cubic with no such component. If \(s>r\), then \(s\ge r+6=:s_0\). The number of \(K_{3,3}\) components of \(G\) is \((n-s)/6\).

Partition \(R\)'s vertices by equal open neighborhoods (twin classes). Every class has size at most two: a size-three class has three common neighbors all of whose degrees are then exhausted, producing a whole \(K_{3,3}\) component. A class of size two has three common neighbors; these neighbors are a union of twin classes (any twin of a neighbor is also adjacent to the class). At least one neighbor is therefore singleton. A singleton cannot be adjacent to two distinct size-two classes, as that requires degree at least four. Hence if \(p\) denotes the number of twin pairs, \(3p\le s\).

Fix a class \(C\), choose \(u\in C\), and put \(A=N(u)\), \(W=\bigcup_{v\in A}N(v)\). The local slower process on \(W\) is the same monotone coupling as in [the unrestricted stability proof](unbounded-components-agent24.md): use the full clocks of \(A\), covering their first uncovered neighbor under uniform random permutation, and for all clocks outside \(A\) use only first-entry events targeting \(W\). The slower process's covered set stays contained in that of the actual graph on \(W\). A clock outside \(A\) has independent rate-\(1/3\) marked streams for its three first-entry choices; thus for each \(w\in W\) with \(m_w\) incident clocks in \(A\), the external streams targeting it combine into an independent rate \((3-m_w)/3\) singleton clock. No independence of the different local slower processes is required.

The three full clocks each have the common target \(u\) and two other targets. The six other slots form a partition into symbols, with the two slots in each row distinct and at most one symbol appearing in all three rows (otherwise a class of size three). Enumerating restricted-growth sequences of six symbols with these conditions gives 51 patterns for \(|C|=1\) and 32 for \(|C|=2\). This set contains every possible local incidence pattern, including ones that might not extend to an actual graph, which is harmless for an upper bound.

For each pattern compute the exact probability \(P_C(t)\) that some member of \(C\) is still uncovered in the local slower process. With remaining local subset \(U\), use success rates
\[
 a_U(w)=(3-m_w)/3+\sum_{v\in A:w\in N(v)}1/|N(v)\cap U|,\quad
 \lambda_U=\sum_{w\in U}a_U(w).
\]
The absorbing boundary is \(U\cap C=\varnothing\) (CDF 1), with the usual convolution recursion otherwise. The result is a rational exponential polynomial with exponents integer multiples of \(1/3\). There are exactly five distinct polynomials for singleton classes and two for pairs, checked by the accompanying script. The actual probability that some class member remains uncovered is at most \(P_C(t)\).

For \(t\ge11\) a simple analytic uniform bound suffices:
\[
 P_C(t)/h(t)\le
 \begin{cases}
 681/9256<27/200,& |C|=1,\\
 24383/91136<27/100,& |C|=2.
 \end{cases}
\]
Indeed discard negative coefficients in \(e^{3t}P_C(t)/H_0(t)\). All remaining monomials have form \(c t^k e^{-(j-3)t}/H_0(t)\), \(c>0,j\ge3,k\le1\); each decreases on \(t\ge11\). At \(11\), use \(e^{-(j-3)11}\le2^{-\lfloor (j-3)11\rfloor}\) to obtain the displayed exact rationals. For \(t\in[1,11]\), the script uses interval enclosures of the same seven polynomials.

## Uniform comparison with a particular minimum-defect candidate

Take \(G_*=bK_{3,3}+J\), where \(J=K_4\) when \(r=4\), \(J=2K_4\) when \(r=8\). Write \(S_J=1-F_J\) for the residual survival. By the all-order Erlang subsolution, for every \(t>0\),
\[
 \frac{F_G(t)-F_{G_*}(t)}{q(t)^{2b}h(t)}
 \ \ge -r/3+S_J(t)/h(t).
 \tag{1}
\]
This follows from \(F_G\ge q^{n/3}\), \(F_{G_*}=q^{2b}(1-S_J)\), and \(q^{r/3}\ge1-(r/3)h\).

Suppose at some \(t\) that the local bounds are \(P_C(t)\le a_1 h(t)\) for singletons and \(P_C(t)\le a_2 h(t)\) for pairs, where \(0\le a_1\le1/3,\ a_2\ge0,\ a_1+a_2\le1\). The positive-association argument in the unrestricted stability proof applies equally to the increasing events that every member of a class is covered (each is a finite intersection of vertex coverage events). Therefore
\[
 F_R(t)\ge (1-a_1h)^{s-2p}(1-a_2h)^p
 \ge \min\{(1-a_1h)^s,\ [(1-a_1h)(1-a_2h)]^{s/3}\}.
\]
The second inequality minimizes over \(0\le p\le s/3\); the logarithm is affine in \(p\). Since \(1-a_1h\ge q^{1/3}\) by concavity, and \((1-a_1h)(1-a_2h)\ge q\), after multiplication by \(q^{(n-s)/3}\) both endpoint expressions are increasing functions of \(s\). Thus for a nonminimal-defect graph (\(s\ge s_0=r+6\)), Bernoulli's inequality yields
\[
 F_G(t)\ge q^{2b-2}(1-s_0\beta h),\qquad
 \beta=\max(a_1,(a_1+a_2)/3).
\]
Consequently a second bound, uniform over the entire unrestricted class of nonminimal defects, is
\[
 \frac{F_G-F_{G_*}}{q^{2b}h}
 \ge \frac{2-s_0\beta-h}{(1-h)^2}+S_J/h.
 \tag{2}
\]

For \(t\ge11\), an even simpler uniform tail bound follows without the proportion-of-twins improvement. Put \(\alpha=27/100\). Association and the tail ratios above give \(F_R\ge(1-\alpha h)^{s/2}\): for singleton classes use \(1-\alpha h/2\ge\sqrt{1-\alpha h}\). The product with \(q^{(n-s)/3}\) increases in \(s\), since \(1-\alpha h\ge q^{2/3}\). At \(s_0\) it gives \(F_G\ge q^{2b-2}(1-(s_0/2)\alpha h)\). Since \(s_0/2\le7,\ h(11)<1/100\), comparison with \(F_{G_*}\le q^{2b}\) proves
\[
 F_G(t)-F_{G_*}(t)\ge (1/10)q^{2b}h \qquad(t\ge11).
 \tag{3}
\]

## Certified integrated sign at modest b

Here is the finite rational certificate, including the argument that one test at a given \(b\) suffices for all larger orders.

For each \(r=4,8\) choose a cutoff \(c_r=5,7\), respectively. Construct a lower envelope \(g_r(t)\) for the left side of (1) on the entire positive axis. On \([0,1]\) take \(g_r=-r/3\). For each interval of length \(1/200\) in \([1,11]\), compute a rational lower bound \(L\) on \(S_J/h\) from the exact residual polynomial. If its left endpoint is at least 3, also bound the seven local class polynomials to get uniform \(a_1,a_2\). When the conditions for (2) hold, take the maximum of the lower bounds from (1) and (2); otherwise use (1). In (2), for an upper endpoint bound \(h_{\rm up}\) on \(h\) and \(v=2-s_0\beta-h_{\rm up}\), the quotient is bounded below by \(\min(v,v/(1-h_{\rm up})^2)\). Replace any positive lower bound before \(c_r\) by zero. Every interval at or after \(c_r\) is certified strictly positive (minimum coefficient exceeds 0.1454 for \(r=4\) and 0.0823 for \(r=8\)). On \([11,\infty)\) use \(g_r=1/10\) by (3). Thus \(g_r\le0\) below \(c_r\) and \(g_r>0\) above it.

All exponential enclosures use the same integer fixed-point scale \(2^{192}\) and alternating-series/direct-rounding routines as the [earlier exact cubic certificate](../sims/cubic-residual-certificate-agent24.py). For the local fractional exponents use mesh step \(e^{-1/(3\cdot200)}\); at endpoints raise the enclosing interval for \(e^{-t/3}\) to powers \(0,\ldots,24\). On each interval the signed terms of the normalized exponential polynomial \(e^{3t}P(t)\) are bounded by endpoint extrema of monomials and exponential factors, then divided by the appropriate monotone bound on \(H_0(t)\). All inequalities in (1)--(3) are evaluated rationally.

For integration, the exact substitution \(x=q(t)\) gives \(h/q'=H_0(t)/(27t^2/2)\), positive and decreasing. Therefore on a mesh interval \([a,z]\) with constant \(g_r=g\) the scaled integral \((2b+1)\int_a^z gq^{2b}h\,dt\) is bounded below by
\[
 g\frac{h(z)}{q'(z)}(q(z)^{2b+1}-q(a)^{2b+1})\quad(g\ge0),
\]
and the same formula using \(h(a)/q'(a)\) when \(g<0\). Directed rounding bounds the positive power differences in the appropriate direction by repeated squaring. The initial interval contributes at least \(-(r/3)(2b+1)q(1)^{2b}\) to the scaled integral, and the final interval at least \((1-q(11)^{2b+1})/30\).

The script proves the following **strictly positive exact rational lower bounds** on \((2b+1)\int_0^\infty g_r(t)q(t)^{2b}h(t)\,dt\) (decimals rounded only for reporting):
* \(r=4,b=2000\): \(0.00215075645699\).
* \(r=8,b=600000\): \(0.000644864768248\).

For larger real \(b\), divide the integral by \(q(c_r)^{2b}\). The integrand on the negative part before \(c_r\) becomes less negative as \(b\) increases, and the positive part after \(c_r\) increases. Thus its sign remains positive. In particular every nonminimal-defect graph has strictly smaller mean completion time than \(G_*\) for every integer \(b\) at or above the two certified thresholds. The comparison is uniform in \(s\) and imposes no component-size assumption.

With minimum defect established, apply the exact residual classification from the previous paper. This proves the theorem.

## Reproduction and limitations

Run python3 sims/cubic-effective-threshold-agent24.py. It imports the earlier certificate's rational polynomial and interval helpers via runpy, without executing its main routine. The local exact run passed 83 patterns, 7 distinct laws, the analytic tail bounds, all 2,000 intervals per residue and both strict integral signs. No floating-point assertions or third-party libraries are used. The result is a new candidate effective extension, not an additional verified solution of Alon's original conjecture. Finite orders below \(12004\) for the residue-four case and \(3600008\) for the residue-two case remain open here; the proved thresholds are sufficient and are not claimed optimal.
