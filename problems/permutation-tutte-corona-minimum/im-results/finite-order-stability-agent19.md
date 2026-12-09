# Exact finite-order permutation Tutte asymptotics, stability and evaluation thresholds

Agent 19, 2026-12-01. Candidate companion theorem, independent review and external priority pending. The original Csikvári Conjecture 7.4 is already internally verified negative; this is a new finite-order refinement of the [global exponential rate](global-sharp-rate-agent19.md), not a new original-solution count.

Let \(P(H)=\widetilde T_H(2,0)\widetilde T_H(0,2)\) for any finite simple bipartite graph without isolates, and set
\[
 \sigma\in(7/10,4/5),\quad 3\sigma^3-12\sigma^2+18\sigma-8=0,\qquad
 g=\sigma(2-\sigma)=0.935952241344\ldots.
\]
Write \(M_N=\min_{|V(H)|=N}P(H)\), and \(M_N^c\) for the corresponding connected minimum.

**Theorem 1 (finite-order scale, preliminary form).** There exist absolute constants \(0<c<C<\infty\) such that, for every \(N\ge2\),
\[
 cN g^N\le M_N\le M_N^c\le C N g^N .
\tag{1}
\]
In particular the exponential rate alone misses a necessary linear prefactor. The upper bound is attained up to an absolute constant by mixed complete bipartite cores with bare vertices and one-leaf vertices. It includes all orders, not just multiples of four.

**Theorem 2 (global stability).** Form the core by retaining all degree-at-least-two vertices and one endpoint of each K2 component. Write \(m_v=1+\#\) private leaves, \(k_v=\deg_C(v)\), and \(a_i,b_i\) for counts of multiplicity-i core vertices on the two original sides. If \(P(H)\le K N g^N\) for fixed K, then
\[
 \sum_{m_v\ge3}m_v+\sum_{m_v\le2}\frac1{m_v+k_v}=O_K(\log N).
\tag{2}
\]
Let \(U_m=(2-z^m)/m,\ V_m=(2^m-(2-z)^m)/m\), and define
\(\alpha_i=(\log U_i)'(\sigma)<0,\ \beta_i=(\log V_i)'(\sigma)>0\).
Then
\[
 \alpha_1a_1+\alpha_2a_2+\beta_1b_1+\beta_2b_2=O_K(\sqrt{N\log N}),
\quad
 \alpha_1b_1+\alpha_2b_2+\beta_1a_1+\beta_2a_2=O_K(\sqrt{N\log N}).
\tag{3}
\]
Both good core sides have linear size. With \(r=\alpha_1+\beta_1>0,\ s=\alpha_2+\beta_2<0\), the proportion of original vertices in one-leaf groups is
\[
 \frac{2(a_2+b_2)}N=\frac{2r}{2r-s}+O_K(\sqrt{\log N/N}).
\tag{4}
\]
Thus only O(log N) original vertices belong to multiplicities exceeding two; the number of good core vertices of core degree at most D is O_K((D+2)log N). This is a global statement with no density, connectedness or complete-core assumptions. The two equations in (3) also impose a necessary relation on side imbalance, rather than incorrectly asserting that both original sides must be balanced.

Every nonnegative limiting four-count profile satisfying the two exact homogeneous equations (3) and \(a_1+b_1+2(a_2+b_2)=1\) (where variables now denote normalized counts) is realized by a sequence of connected complete cores with \(P(H)=\Theta(Ng^N)\). These conditions characterize the possible limiting multiplicity profiles of constant-factor near-minimizers, not the isomorphism types of the minimizers.

**Theorem 3 (exact leading constant and sharp structural necessity).** Define \(c_2=r/(2r-s),\ c_1=1-2c_2\), and
\[
 L=-\tfrac12(c_1\alpha_1+c_2\alpha_2),\qquad
 Q=-\tfrac12\sum_{i=1}^2 c_i\big((\log U_i)''+(\log V_i)''\big)(\sigma).
\]
Then the limits exist, coincide and are explicit:
\[
 \boxed{\lim_{N\to\infty}\frac{M_N}{Ng^N}
       =\lim_{N\to\infty}\frac{M_N^c}{Ng^N}
       =C_*=\frac{2\pi L^2}{Q}=0.38929410438158\ldots.}
\tag{4a}
\]
Moreover (2) strengthens to \(O_K(1)\), and both slope errors in (3) strengthen to \(O_K(\sqrt N)\), for every constant-factor near-minimizer. Every sequence with \(P/(Ng^N)\to C_*\) has eventually only multiplicities one and two, has both slope errors \(o(\sqrt N)\), and has the unique limiting profile \(a_i/N,b_i/N\to c_i/2\). Its core is asymptotically complete in the stronger harmonic sense
\[
 \frac1N\sum_{a\in C_A}\frac{|C_B|-k_a}{m_a+k_a}
 +\frac1N\sum_{b\in C_B}\frac{|C_A|-k_b}{m_b+k_b}\longrightarrow0.
\tag{4b}
\]
In particular its minimum core degree tends to infinity and its number of missing core edges is \(o(N^2)\); its original graph is eventually connected. Thus all sufficiently large finite-order global minimizers are connected. These are necessary asymptotic conditions, not yet an exact finite-order isomorphism classification.

**Theorem 4 (full evaluation range and finite-order threshold).** For \(x\ge2\), let \(M_N(x),M_N^c(x)\) denote the minima of \(P_x\) over all and connected no-isolate bipartite graphs, and let \(b(x)\) be the [global exponential rate](global-sharp-rate-agent19.md). Then
\[
 M_N(x)\sim M_N^c(x)\sim C(x)N b(x)^N,
\quad C(x)=
\begin{cases}
 2\pi L_x^2/Q_x,&2\le x\le12/5,\\
 \pi/2,&x\ge12/5,
\end{cases}
\tag{4c}
\]
locally uniformly in \(x\ge2\). Here \(L_x,Q_x\) are the same formulas as Theorem 3, using the general-x \(U_m,V_m\) and their crossing \(\sigma_x\). The symmetric profile uniquely minimizes the leading constant throughout the mixed regime. The quantitative stability, harmonic completeness necessity and eventual connectivity of sharp sequences extend to each fixed x; for x>12/5 there are eventually no private leaves at all, and at x=12/5 there are \(o(\sqrt N)\) one-leaf groups.

Let \(X=2.2337519285282588\ldots\) be the universal auxiliary graph threshold, and \(X_N,X_N^c\) the unique evaluations for which \(M_N(x)=1,M_N^c(x)=1\). With \(\kappa=(\log b)'(X)=0.218635549840546\ldots>0\), both have the same sharp finite-order expansion:
\[
 X_N,\ X_N^c
 =X-\frac{\log N+\log C(X)}{\kappa N}+o(N^{-1}),
 \qquad C(X)=0.8956828193079\ldots.
\tag{4d}
\]
In particular the worst finite-order threshold approaches X from below with a logarithmic correction, not merely an unspecified o(1) rate.

**Theorem 5 (complete asymptotic characterization).** For any fixed \(x\ge2\), a sequence of no-isolate bipartite graphs of orders \(N\to\infty\) satisfies \(P_x(H)/(C(x)Nb(x)^N)\to1\) if and only if all the following hold:

- Eventually all core multiplicities are 1 or 2 (and only 1 when x>12/5).
- The normalized four-count profile converges to the unique symmetric optimum \(a_i/N,b_i/N\to c_i(x)/2\) in the mixed regime, or to the balanced bare profile above it.
- Both axis-specific slope errors at the cutoff \(z_x\) are \(o(\sqrt N)\), as in (3).
- The two-sided harmonic missing-edge deficiency (4b) tends to zero.

In particular the harmonic condition is sufficient as well as necessary, despite allowing a vanishing fraction of very low-degree core vertices and very large numbers of missing edges. The proof of sufficiency uses a new upper bound on the maximum-neighbor rank integral: anchor the largest rank among almost-complete vertices, charge an ordered prefix of exceptional vertices to their inverse degrees, and bound the uncovered-side gain by a weighted Hölder inequality. No independence of neighbor maxima is assumed.

**Theorem 6 (eventual exact core completeness and high-evaluation minimizers).** For every fixed \(x\ge2\), all sufficiently large exact order-N minimizers of \(P_x\) are complete bipartite cores with at most one private leaf at each core vertex. Thus the original unrestricted graph optimization reduces exactly, for large N, to the four nonnegative integer counts \(a_1,a_2,b_1,b_2\) of bare and one-leaf core vertices, with weighted sum N. For every fixed \(x>12/5\), all sufficiently large exact minimizers are the balanced complete bipartite graph \(K_{\lfloor N/2\rfloor,\lceil N/2\rceil}\), uniquely up to isomorphism. The same holds for connected minimizers. The proof compares the harmonic gain from completing the core in a penalty-free integral with exponentially small forbidden-activity losses, and then uses local strict convexity in the bare side sizes.

**Theorem 7 (exact minimizers at the phase boundary).** At \(x=12/5\), for all sufficiently large N the unique minimizing graph up to isomorphism is the complete bipartite core with private-leaf counts given by
\[
 (a_1,a_2;b_1,b_2)=
 \begin{cases}
 ((N-12)/2,3;(N-12)/2,3),&N\text{ even},\\
 ((N-15)/2,4;(N-13)/2,3),&N\text{ odd}.
 \end{cases}
\]
Interchanging the two core sides does not change the graph. The same holds for connected minimizers. In both parities,
\[
 M_N(12/5)=M_N^c(12/5)=
 \frac{\pi}{2}N(36/35)^N\left(1-\frac{41}{6N}+O(N^{-2})\right).
\]
Thus the exact critical graph is not bare balanced: six or seven private leaves survive at the phase boundary even though their limiting density is zero. This uses the preceding eventual complete-core theorem and a uniform second-order saddle expansion; independent review and external priority are pending.

**Theorem 8 (complete upper-side finite-size phase diagram).** Fix any \(X>12/5\). For all sufficiently large N, throughout \(12/5\le x\le X\), the exact minimizers (unrestricted and connected) are the following complete cores. Even N has balanced bare and leaf counts, with total leaves \(l=6,4,2,0\) successively as x increases; odd N has \(l=7,5,3,1,0\), with \((d,p)=(1,-1)\) when \(l>0\) and \((0,1)\) when \(l=0\), up to exchange of sides. Adjacent profiles tie at a unique transition, with no other minimizers there. Every transition evaluation has the expansion
\[
 x_{N,\mathrm{tr}}=\frac{12}{5}+\frac{\tau}{N}+\frac{\nu}{N^2}+O(N^{-3}).
\]
The exact rational pairs \((\tau,\nu)\), in increasing order, are

| Parity | Leaves before → after | \(\tau\) | \(\nu\) |
|---|---:|---:|---:|
| even | 6 → 4 | 76/75 | 39724/3375 |
| even | 4 → 2 | 176/75 | 12803/1125 |
| even | 2 → 0 | 92/25 | 1272/125 |
| odd | 7 → 5 | 26/75 | 11841/1000 |
| odd | 5 → 3 | 42/25 | 106729/9000 |
| odd | 3 → 1 | 226/75 | 298667/27000 |
| odd | 1 → 0 | 148/25 | 2252/125 |

More generally for every real \(\tau\) in a compact interval and \(x_N=12/5+\tau/N\), the minimum is
\[
 M_N(x_N)=M_N^c(x_N)=\frac{\pi}{2}N b_B(x_N)^N
 \left[1+\frac{1/2+\min q_\tau/144}{N}+O(N^{-2})\right],
\quad b_B(x)=\frac{x^2}{4(x-1)},
\]
where the minimum is over integer \(l,d,p\) with the parity/range constraints of Section 12, and
\[
 q_\tau=(12p+13d)^2+25l^2+(75\tau-326)l.
\]
The error is uniform on compact \(\tau\) intervals. For a fixed \(\tau\), eventual exact minimizers are among the minimizers of this explicit integer quadratic; Section 13 supplies a second-order tie-breaking polynomial. The complete exact negative-\(\tau\) diagram is not asserted. This is a companion candidate conditional on the earlier structural theorems, not a new original-problem count.

**Theorem 9 (interior mixed rounding and arithmetic symmetry breaking).** Fix \(2\le x<12/5\). Use the cutoff \(\sigma_x\), \(c=c_2(x)\), and let \(l=a_2+b_2,\ d=a_2-b_2,\ p=a_1-b_1,\ u=l-Nc\). Define
\[
 \gamma=\frac{\alpha_2-\beta_2}{\alpha_1-\beta_1},\qquad e=p+\gamma d.
\]
There are explicit constants \(u_*,K_*,B_u,B_e,H\) in Section 14, with \(B_u,B_e,H>0\). Every sufficiently large exact minimizer has \(u,e=O(1)\), \(d=O(\sqrt N)\), and is a complete core. Let
\[
 D_{N,\eta}=\min_{\substack{d\equiv\eta\ (2)\\p\equiv N\ (2)}}
       [B_e(p+\gamma d)^2+H d^2/N]\quad(\eta=0,1).
\]
Then the global minimum satisfies the lattice formula
\[
 N\log\frac{M_N(x)}{C(x)Nb(x)^N}
 =K_*+\min_{l\in\mathbb Z}
 [B_u(l-Nc-u_*)^2+D_{N,l\bmod2}]
 +O\!\left(N^{-1}+\frac{\max_\eta D_{N,\eta}}{\sqrt N}\right).
\]
It also holds for connected minima. If N and the chosen l are both even, every exact minimizer of that leaf total has \(d=p=0\) for large N. For irrational \(\gamma\), \(D_{N,\eta}\to0\), exact optimal l is among the floor and ceiling of \(Nc+u_*\), and is the nearest integer whenever its distance from a rounding tie is bounded away from zero. On mismatched parity subsequences \(|d|,|p|\to\infty\), despite normalized symmetry. If \(\gamma\) is badly approximable, \(|d|=\Theta(N^{1/4})\), \(|e|=\Theta(N^{-1/4})\) on such subsequences; for any algebraic irrational \(\gamma\) the corresponding exponents are \(1/4+o(1),-1/4+o(1)\) by Roth's theorem. For rational \(\gamma=A/B\) in lowest terms, \(d,p=O(1)\) and the first-order rounding cost is \(B_u(l-Nc-u_*)^2+B_e[(BN+Al)\bmod2]^2/B^2\); a second-order nearest-lattice rule within each residue is given in Section 14.

At the original evaluation \(x=2\), with \(\sigma\) as in Theorem 1,
\[
 c=2\sigma/3,\quad \gamma=(15\sigma^2-36\sigma+34)/16,\quad
 u_*=(1464\sigma^2-5592\sigma+8939)/741.
\]
Both c and \(\gamma\) are irrational cubics; \(c=0.4979489423\ldots,\ u_*=7.5289634888\ldots\). Consequently the orders N for which every exact minimizing graph has asymmetric core-side counts have natural density \(3/4\); on those orders, except for a density-zero set near rounding ties, the imbalance has scale \(N^{1/4+o(1)}\). The symmetric count profile is uniquely optimal on a complementary density \(1/4\) set. In fact the scale conclusion holds on every mismatched parity subsequence. These are candidate companion results conditional on the preceding structural theorem; exact decisions arbitrarily close to all interior rounding ties are not claimed.

Sections 1–4 establish the preliminary scale and profile theorem at x=2; Sections 5–8 sharpen it to the exact limit and asymptotic necessity. Section 9 extends the entire argument to general x and obtains the finite-order threshold. Section 10 proves the matching structural sufficiency. Section 11 proves exact eventual core completeness and the high-evaluation finite minimizer. Section 12 gives the exact phase-boundary minimizer. Section 13 proves the complete upper-side finite-size phase diagram. Section 14 derives interior integer rounding and arithmetic symmetry breaking.




## 1. Weighted threshold bound and its strict slack

Use independent uniform ranks at each vertex; activity means rank larger than all its neighbors. Let \(T_A=\widetilde T_H(2,0)\) weight active A vertices by 2 and forbid active B vertices, and let \(T_B\) interchange sides. Integrating all private leaves first gives the exact integrand on the core
\[
 \prod_{a\in C_A}r_a^{m_a-1}(1+I_a)
 \prod_{b\in C_B}(2-r_b)^{m_b-1}
 \left[1-\left(\frac{r_b}{2-r_b}\right)^{m_b-1}I_b\right],
\tag{5}
\]
where \(I_v\) indicates activity relative to core neighbors. See the [earlier derivation](global-sharp-rate-agent19.md); a core isolate has \(m_v\ge2\).

For \(z\in I=[7/10,4/5]\), put \(w=2-z\) and
\[
 Z_v=U_{m_v}+\frac{z^{m_v}}{m_v+k_v},\qquad
 \gamma_v=\frac{Z_v-2(1-z^{m_v})/m_v}{Z_v},\qquad
 Q_v=V_{m_v}-\frac{z^{m_v}}{m_v+S_v}\prod_{u\sim v}\gamma_u,\quad
 S_v=\sum_{u\sim v}m_u.
\]
All empty neighbor products equal one. The earlier threshold inequality is
\[
 T_A\ge L_A(z):=\prod_{a\in C_A}Z_a\prod_{b\in C_B}Q_b,\qquad
 T_B\ge L_B(z):=\prod_{b\in C_B}Z_b\prod_{a\in C_A}Q_a.
\tag{6}
\]
For clarity, restrict B ranks to at most z, split A into the independent high/low membership choices, and apply Harris under the order A-rank increasing/B-rank decreasing to the nonnegative activity factors in (5). Low A density is proportional to \(r^{m-1}\), B density to \((2-r)^{m-1}\). The latter is stochastically no larger than uniform, hence the low A activity probability is at least \(m/(m+k)\); its lower integral plus the exact high contribution gives Z. A B penalty has integrated value \(z^m/(m+S)\) if all neighbors are low and zero otherwise. The second Harris application to independent A high membership gives Q. This reproduces (6), without assuming all core vertices have positive degree. The absence probability satisfies \(\gamma_v\le z^{m_v}\).

There is an absolute \(\delta>0\), uniform in \(z\in I\) and all vertices, such that
\[
 \frac{Z_v}{V_{m_v}}\prod_{u\sim v}\gamma_u\le 1-\delta .
\tag{7}
\]
For \(m\ge2\), use \(Z_v\le2/m\), \(V_m=(2^m-w^m)/m\), and \(w/2\le13/20\): the ratio is at most \(2/[2^m(1-(13/20)^m)]\le200/231<1\). For \(m=1\) we have \(k\ge2\), \(Z_v=w+z/(k+1)\), \(V_1=z\), and all absence probabilities are bounded by \(\Gamma=4z/(6-2z)\). Indeed the maximum among bare vertices occurs at k=2, and \(z^2\le\Gamma\) bounds all m≥2. Thus the left of (7) is at most \((w+z/3)\Gamma^2/z\), strictly less than 1 throughout I because the condition is exactly \(z<9/11\). Compactness provides uniform strict slack.

Let \(F_m=U_mV_m\). Since \(S_v\ge k_v\), (7) gives
\[
 Z_v Q_v\ge F_{m_v}+\frac{\delta z^{m_v} V_{m_v}}{m_v+k_v}\ge F_{m_v}.
\tag{8}
\]
For m=1,2 its log ratio to \(F_m\) is at least \(c_0/(m+k)\) with absolute \(c_0>0\) (use compactness of I and \(\log(1+t)\ge t/(1+t)\)). Hence
\[
 L_A(z)L_B(z)\ge\prod_vF_{m_v}(z)
       \exp\left(c_0\sum_{m_v\le2}\frac1{m_v+k_v}\right).
\tag{9}
\]
At z=σ, \(F_1=g,F_2=g^2\). Both U and V are moment sequences of nondegenerate positive measures, hence strictly log-convex by Cauchy–Schwarz. In particular \(F_m/g^m\ge(F_3/g^3)^{m-2}\) for m≥3 and \(F_3/g^3>1\). This proves (2) directly from (6),(9) whenever \(P\le KN g^N\).

## 2. Axis-specific stability and two macroscopic core sides

Set \(B_A(z)=\prod_{a\in C_A}U_{m_a}(z)\prod_{b\in C_B}V_{m_b}(z)\), with \(B_B\) interchanging sides. Uniformly on I,
\[
 \log L_A(z)\ge\log B_A(z)-C_0\left(
       \sum_{m_v\le2}\frac1{m_v+k_v}+\#\{v:m_v\ge3\}\right).
\tag{10}
\]
Indeed \(Z\ge U\). The fractional subtraction in Q is at most \(m/(m+k)\) since \(V_m\ge z^m/m\). For m=1 this is at most 1/3 and for m=2 it is also at most a fixed number below 1 even if k=0: \(V_m\ge z w^{m-1}\) implies fractional subtraction at most \((z/w)^{m-1}/m\le1/3\) for m≥2 on I. Therefore \(-\log(Q/V)\le C/(m+k)\) for m=1,2, and is uniformly bounded for all m≥3. This proves (10).

The first and second logarithmic derivatives of U and V are uniformly bounded on I, independently of m. This follows by differentiating \(2-z^m\ge1\) and \(2^m-w^m=2^m[1-(w/2)^m]\), using geometric decay of \(m^j z^{m-j}\) and \(m^j(w/2)^{m-j}\) for j=1,2. Thus \(|(\log B_A)''|\le C_1 N\), similarly for B.

Suppose \(P\le KN g^N\). From (6),(10),(2) we have
\[
 \log P\ge\log B_A(z)+\log B_B(\sigma)-O_K(\log N)
\]
for every z∈I. Since \(B_A(\sigma)B_B(\sigma)=\prod F_m(\sigma)\ge g^N\), this implies \(\log B_A(z)-\log B_A(\sigma)\le O_K(\log N)\). Take \(z=\sigma\pm\sqrt{\log N/N}\) with sign agreeing with the derivative at σ. Taylor's estimate gives \(|(\log B_A)'(\sigma)|=O_K(\sqrt{N\log N})\); the same holds for B. Removing the O(log N) bad vertices using the uniform first derivative bound proves (3). The signs \(r>0,s<0\) follow directly: \(r=2(1-\sigma)/[\sigma(2-\sigma)]\), and \(F_2'(\sigma)<0\) since \(F_2'\) is negative at 373/500, σ>373/500 by the cubic, and \(F_2\) is strictly log-concave. All signs are also immediate by rational substitution into the polynomial derivatives.

Summing (3) and using \(a_1+b_1+2(a_2+b_2)=N-O_K(\log N)\) proves (4). Since each \(-\alpha_i,\beta_i\) is strictly positive, (3) forces both \(n_A=a_1+a_2\) and \(n_B=b_1+b_2\) to be at least \(c_1 N\) for some absolute \(c_1>0\) once N is sufficiently large (depending on K): their sum is at least \((N-O_K(\log N))/2\), and either near-zero side would make the first equation linear in N. More explicitly \(\min_i(-\alpha_i)n_A\le\max_i\beta_i n_B+O_K(\sqrt{N\log N})\), and the reverse inequality follows by interchanging A,B.

## 3. New maximum-rank slice inequality

The key to the linear prefactor is to integrate over the identity and value of the largest B-core rank, not merely restrict it below a fixed cutoff. For any b∈C_B of multiplicity at most two, condition on \(r_b=z=\max_{v\in C_B}r_v\) in the density integral (ties have zero measure). All other B ranks are in [0,z]. Apply the same two Harris steps as in Section 1. If \(a\sim b\), a low A rank cannot be active relative to its core; replace its lower integrated weight \(Z_a\) by \(Z_a^{(b)}=U_{m_a}\). For every other a keep \(Z_a^{(b)}=Z_a\). The exact high weight \(H_a=2(1-z^{m_a})/m_a\) is unchanged. Therefore \(\gamma_a^{(b)}=1-H_a/Z_a^{(b)}\le\gamma_a\), so for B vertices other than b the Q factors are no smaller than in (6). The b factor is instead evaluated at the density value z:
\[
 w^{m_b-1}\left[1-(z/w)^{m_b-1}\prod_{a\sim b}\gamma_a^{(b)}\right].
\]
This follows because when all b-neighbors are low their ranks are ≤z, and otherwise b is inactive relative to the core. It is at least \(c_2 V_{m_b}\ge c_2 Q_b\) uniformly on I: if m_b=1 its core degree is at least two and the bracket is at least \(1-z\); if m_b=2 the bracket is at least \(1-z/w>0\), including core isolates. The remaining ratio \(w^{m_b-1}/V_{m_b}\) has a positive minimum on I for both good multiplicities.

For all m, \(U_m\ge1/m\), and \(m z^m\) is bounded on I. Hence
\[
 \prod_{a\sim b}\frac{Z_a^{(b)}}{Z_a}
 \ge \exp\left(-C_2\sum_{a\sim b}\frac1{m_a+k_a}\right).
\]
Summing the disjoint maximum-rank slices over all good b gives
\[
 T_A\ge c_2\int_I L_A(z)
  \sum_{b\in C_B:m_b\le2}\exp\left(-C_2\sum_{a\sim b}\frac1{m_a+k_a}\right)dz.
\tag{11}
\]
No inequality in (11) conditions the other axis; it is a separate lower bound for each axis. The sum of the inner exponents' nonnegative costs over good b is at most \(\sum_{a\in C_A}k_a/(m_a+k_a)\le |C_A|\). Jensen applied to the convex exponential gives the following uniformly for n_B>0:
\[
 T_A\ge c_2 n_B e^{-C_2 |C_A|/n_B}\int_I L_A(z)dz .
\tag{12}
\]
The corresponding reversed formula holds for \(T_B\). For near-optimal graphs in Section 2, both good sides are linear, and thus
\[
 P\ge c_3 N^2\left(\int_I L_A(z)dz\right)
                    \left(\int_I L_B(z)dz\right)
   \ge c_3 N^2\left(\int_I\sqrt{L_A(z)L_B(z)}dz\right)^2
   \ge c_3 N^2\left(\int_I\sqrt{\prod_vF_{m_v}(z)}dz\right)^2 .
\tag{13}
\]
The second inequality is Cauchy–Schwarz, and the last uses (8).

Let \(J(z)=\sum_v\log F_{m_v}(z)\). Its second derivative has absolute value at most \(C_4N\) by Section 2, while \(J(\sigma)\ge N\log g\). Integrate in the direction in which \(J'(\sigma)(z-\sigma)\ge0\), over a one-sided interval of length \(N^{-1/2}\) inside I (for sufficiently large N). Taylor gives \(J(z)\ge N\log g-C_4/2\) there. Therefore the last integral in (13) is at least \(c_4g^{N/2}/\sqrt N\), proving \(P\ge c_5 N g^N\). This argument applies whenever \(P\le N g^N\) by Sections 1–2 with K=1; if \(P>N g^N\) the bound already holds with c≤1. For the finite exceptional small orders use \(P\ge g^N>0\) and decrease c if needed. This proves the universal lower half of (1).

## 4. Matching upper prefactor and realization of all profiles

Use a complete bipartite core with arbitrary side counts of multiplicities one and two, and one private leaf for each multiplicity-two core. Denote by \(U_A,V_A,F_A^*,D_A\) the products over the A core of the single-vertex factors \(U_m,V_m,z^m/m,V_m(1)-(1-z^m)/m\), respectively, with corresponding B products. All factors are positive in (0,1), and \(D_B\) is increasing and \(D_B(1)=V_B(1)\). Exact rank integration by which core maximum is larger gives
\[
 T_A=\int_0^1(U_A-F_A^*) V_B'\,dz
      +\int_0^1 (F_A^*)'(D_B-V_B)\,dz
     =\int_0^1(-U_A') V_B\,dz+\int_0^1(F_A^*)'D_B\,dz .
\tag{14}
\]
For the first part, max B=z, so every B core is inactive if some A is high; integrate A with high weight 2, subtract all-low A. For the second part max A=z; integrate B with its high-core activity penalty and subtract all-low B. Integration by parts uses \(U_A(1)=F_A^*(1)\). This proves (14) also for asymmetric counts.

Suppose the two slopes \((\log U_A V_B)'(\sigma)\), \((\log U_B V_A)'(\sigma)\) are O(1). Uniformly over m=1,2 and z∈(0,1), \((\log U_m)'',(\log V_m)''\le-1/4\) by direct differentiation. There are at least N/2 factors in each \(U_A V_B\); hence their log curvatures are ≤−N/8. Taylor's upper bound about σ gives
\[
 \int_0^1 U_A V_B\,dz\le C_5\,U_A(\sigma)V_B(\sigma)/\sqrt N,\qquad
 U_A(1)V_B(1)\le C_5 U_A(\sigma)V_B(\sigma).
\]
The log derivatives \(-U_m'/U_m\) are bounded above on [0,1], so \(-U_A'/U_A\le C_6N\). The second term of (14) is at most \(F_A^*(1)V_B(1)=U_A(1)V_B(1)\). Consequently \(T_A\le C_7\sqrt N\,U_A(\sigma)V_B(\sigma)\) and similarly for B. Since their bases multiply to \(g^N\), the product is at most \(C_7^2 N g^N\).

For any N, take symmetric limiting proportions determined by \(\theta=2r/(2r-s)\in(0,1)\): approximately \((1-\theta)N/2\) bare cores and \(\theta N/4\) one-leaf cores on each side. Round the one-leaf counts and then the bare counts with O(1) errors to make the weighted sum exactly N; for sufficiently large N both sides are nonempty. These rounded counts have both slopes O(1) because the limiting symmetric slopes vanish by definition of θ. This proves the upper half of (1), including odd N. Smaller N admit a connected path, so enlarge C.

More generally, any nonnegative normalized profile satisfying the two exact slope equations and weighted sum 1 has both core sides positive by the argument of Section 2, and positive total bare mass because r>0>s. Round three counts to integers and choose a bare count with positive limiting mass as the fourth to make the weighted sum exactly N. Every count differs from its prescribed multiple of N by O(1). Then both slopes are O(1) and (14) gives the upper bound. The universal lower (1) gives the other half. Conversely (2)–(3) show that every accumulation point of normalized profiles of constant-factor near-minimizers has these properties. This proves the profile characterization.

## 5. Uniformly bounded defects and square-root slope errors

Write \(D=\sum_{m_v\le2}1/(m_v+k_v)\), \(B=\sum_{m_v\ge3}m_v\). For any graph with \(P\le KN g^N\), Theorem 2 gives linear good side sizes, so (13) applies with constants independent of N (for sufficiently large N depending on K). Retain the exponential correction in (9) in the final integral of (13), and use the same one-sided Taylor lower bound but with \(J(\sigma)=\log\prod F_m(\sigma)\), rather than replacing it by \(N\log g\). This gives
\[
 P\ge cN \exp(c_0 D)\prod_v F_{m_v}(\sigma)
       \ge cN g^N \exp(c_0D+c_8B)
\tag{15}
\]
for a fixed \(c_8>0\). Comparing to \(KN g^N\) yields \(D+B=O_K(1)\). Thus the number of bad vertices is bounded, all their multiplicities are bounded, and the number of good vertices of core degree at most R is \(O_K(R+2)\).

Now (10) has a bounded, rather than logarithmic, error. Write \(f_A=\log B_A\), \(f_B=\log B_B\) as in Section 2. Formula (12) gives \(T_A\ge c_K N\int_I B_A(z)dz\), and similarly for B. Recall \(|f_A''|\le C_1N\) and \(|f_A'(\sigma)|=O_K(\sqrt{N\log N})\). Take
\(z=\sigma+f_A'(\sigma)/(C_1N)+t/\sqrt N,\ |t|\le1\); this interval lies in I for large N. Completing the square in the Taylor lower bound yields
\[
 f_A(z)\ge f_A(\sigma)+\frac{f_A'(\sigma)^2}{2C_1N}-\frac{C_1}{2}.
\]
The two integral bounds consequently give
\[
 P\ge c_K N g^N
       \exp\left(\frac{f_A'(\sigma)^2+f_B'(\sigma)^2}{2C_1N}\right).
\]
The assumed upper bound forces both derivatives to be \(O_K(\sqrt N)\). Contributions from bad groups are O_K(1), so this proves the strengthened (3).

## 6. Sharp density-slice lower bound, including missing edges

Fix a sequence with \(P\le KN g^N\). All constants implicit in this section may depend on K. Let \(R_N=\lceil 20\log N\rceil\) (natural logarithm), let \(\mathcal L=\{v:k_v\le R_N\}\) and \(\mathcal H=C\setminus\mathcal L\). By Section 5, \(|\mathcal L|=O(\log N)\), and the union of core neighbor sets of low vertices has size \(O(\log^2 N)\). Also \(N(4/5)^{R_N}\to0\). Write
\[
 \mathcal R_A(z)=
  \prod_{a\in\mathcal L\cap C_A}\frac{Z_a}{U_{m_a}}
  \prod_{b\in\mathcal L\cap C_B}\frac{Q_b}{V_{m_b}},
\quad
 \mathcal R_B(z)=
  \prod_{b\in\mathcal L\cap C_B}\frac{Z_b}{U_{m_b}}
  \prod_{a\in\mathcal L\cap C_A}\frac{Q_a}{V_{m_a}}.
\]
At every z∈I their product is \(\prod_{v\in\mathcal L}Z_v Q_v/F_{m_v}\ge1\) by (8). Define nonnegative missing-edge costs
\[
 E_A=\frac1N\sum_{\substack{a\in\mathcal H\cap C_A\\m_a\le2}}
            \frac{|C_B|-k_a}{m_a+k_a},\qquad
 E_B=\frac1N\sum_{\substack{b\in\mathcal H\cap C_B\\m_b\le2}}
            \frac{|C_A|-k_b}{m_b+k_b}.
\tag{16}
\]
They are uniformly bounded by D.

For \(b\in\mathcal H\cap C_B\) of good multiplicity with no neighbor in \(\mathcal L\cap C_A\), condition on b attaining the maximum B core rank z. Such b exclude only \(O(\log^2 N)\) B core vertices. As in Section 3, keep Z for every A nonneighbor of b (including all low A) and replace Z by U for neighbors of b. All resulting absence probabilities decrease, so low B vertices retain at least their old Q factors. For high B vertices other than b, instead use the factor \(V_{m_j}(1-z^{k_j})\): the relative penalty is at most \(\prod_{a\sim j}\gamma'_a\le z^{k_j}\) because \(z^{m_j}/(m_j+S_j)\le V_{m_j}\). The b density factor is at least \(V'_{m_b}(1-z^{k_b})\) by the expression in Section 3, since \(z/w<1\). These high B losses have product at least \((1-z^{R_N})^N=1-o(1)\) uniformly on I.

For high good A nonneighbors of b, retain the extra Z/U factor rather than discarding it. Its logarithm is at least \(c_9/(m_a+k_a)\) uniformly on I. Ignoring extra high bad A factors (which are ≥1) proves that the b slice contributes at least
\[
 (1-o(1))B_A(z)\mathcal R_A(z)
   \beta_{m_b}(z)\exp\left(c_9
      \sum_{\substack{a\in\mathcal H\cap C_A,\ m_a\le2\\a\not\sim b}}
                    \frac1{m_a+k_a}\right),
\tag{17}
\]
where \(\beta_m(z)=(\log V_m)'(z)\). All b retained have multiplicity 1 or 2, so their weights \(\beta_{m_b}(z)\) lie between fixed positive constants on I. Their total is
\((1-o(1))\sum_{b\in C_B}\beta_{m_b}(z)\): excluded vertices number \(O(\log^2 N)\), all log derivatives are uniformly bounded, and the retained good B side is linear. Applying Jensen to the weighted exponential in (17), its average exponent is at least
\[
 \frac{c_{10}}{N}\sum_{\substack{a\in\mathcal H\cap C_A\\m_a\le2}}
    \frac{|C_B|-k_a-O(\log^2N)}{m_a+k_a}
 =c_{10} E_A-o(1),
\]
since D is bounded. This proves the sharp lower bound
\[
 T_A\ge(1-o(1)) e^{c_{10}E_A}
       \int_I B_A(z)\mathcal R_A(z)
                 \left(\sum_{b\in C_B}\beta_{m_b}(z)\right)dz.
\tag{18}
\]
The reversed bound for \(T_B\) also holds. In particular (18) loses no fixed multiplicative constant when E_A,E_B vanish.

The low-vertex correction varies slowly on the saddle window. To verify this uniformly, note that all multiplicities are bounded by Section 5. The logarithmic derivatives of \(Z_v/U_{m_v}\) and \(\gamma_v\) are bounded uniformly in k on I: the formula for \(\gamma_v\) is a constant multiple of \(z^{m_v}/Z_v\), and \(Z_v\ge1/m_v\). For \(Q_v/V_m=1-\theta_v\) we have \(\theta_v\le1/3\) as in Section 2 and \(|(\log\theta_v)'|\le C(1+k_v)\) by its product formula. Thus \(|(\log(Q_v/V_m))'|\le C(1+k_v)\). There are \(O(\log N)\) low vertices, so \(|(\log\mathcal R_A)'|,|(\log\mathcal R_B)'|=O(\log^2 N)\). Consequently, for every fixed T, \(\mathcal R_A(\sigma+t/\sqrt N)/\mathcal R_A(\sigma)\to1\) uniformly for \(|t|\le T\), and likewise for B.

## 7. Exact Gaussian constant and its minimization

Pass to an arbitrary convergent subsequence of the four normalized good counts and two scaled derivatives; compactness follows from Section 5. Use \(p_i=\lim a_i/N,\ q_i=\lim b_i/N\) and \(u_A=\lim f_A'(\sigma)/\sqrt N,\ u_B=\lim f_B'(\sigma)/\sqrt N\). Define the positive constants
\[
 \ell_A=\sum_i q_i\beta_i=-\sum_i p_i\alpha_i,\quad
 \ell_B=\sum_i p_i\beta_i=-\sum_i q_i\alpha_i,
\]
\[
 Q_A=-\sum_i[p_i(\log U_i)''(\sigma)+q_i(\log V_i)''(\sigma)],
\quad Q_B=-\sum_i[q_i(\log U_i)''(\sigma)+p_i(\log V_i)''(\sigma)].
\]
The equalities for ℓ use the limiting slope equations, and both sides of the core have positive linear size. All curvature terms are strictly negative. Taylor expansion on the scaled window \(z=\sigma+t/\sqrt N\) gives
\[
 B_A(z)/B_A(\sigma)\to e^{u_A t-Q_A t^2/2},\qquad
 N^{-1}\sum_{b\in C_B}\beta_{m_b}(z)\to\ell_A
\]
uniformly on bounded t intervals. Third log derivatives on I are bounded because the multiplicities are bounded; the O(1) bad vertices do not contribute to the limiting curvature. The reversed convergence holds for B.

Apply (18) on \(|t|\le T\), use the slow variation established above, and let T→∞ after taking the subsequential limit. The elementary Gaussian integral gives
\[
 \liminf\frac{T_A}{\sqrt N B_A(\sigma)\mathcal R_A(\sigma)e^{c_{10}E_A}}
 \ge \ell_A\sqrt{\frac{2\pi}{Q_A}}e^{u_A^2/(2Q_A)}.
\tag{19}
\]
The reversed inequality holds for B. In particular, setting
\[
 C(p,q)=\frac{2\pi\ell_A\ell_B}{\sqrt{Q_AQ_B}},
\]
we obtain the lower bound \(C(p,q)e^{u_A^2/(2Q_A)+u_B^2/(2Q_B)}\) for the limit inferior of \(P/(Ng^N)\). More precisely, the same lower bound holds after dividing that ratio by the additional nonnegative correction factor
\[
 \mathcal E_N=e^{c_{10}(E_A+E_B)}
      \left(\prod_v\frac{F_{m_v}(\sigma)}{g^{m_v}}\right)
      \left(\prod_{v\in\mathcal L}\frac{Z_v(\sigma)Q_v(\sigma)}{F_{m_v}(\sigma)}\right)
 \ge1 .
\tag{20}
\]
Here the notation \(Q_v\) for the threshold factor is distinct from the limiting Gaussian curvatures \(Q_A,Q_B\).

Conversely, for any feasible limiting profile, choose rounded complete cores from Section 4 with both slopes O(1). Formula (14), Taylor expansion and dominated convergence prove
\[
 \frac{T_A}{\sqrt N B_A(\sigma)}\longrightarrow
       \ell_A\sqrt{2\pi/Q_A}.
\tag{21}
\]
Indeed \(-U_A'/U_A\) divided by N converges uniformly on bounded scaled windows to \(-\sum p_i\alpha_i=\ell_A\). The strong log-concavity bound in Section 4 dominates the rescaled integrand by a fixed integrable Gaussian times a constant, since the slope at σ is O(1). The second term of (14) is at most \(B_A(1)=O(B_A(\sigma))\), hence negligible after division by \(\sqrt N B_A(\sigma)\). The same holds for B. As \(B_A(\sigma)B_B(\sigma)=g^N\), this realizes the constant \(C(p,q)\) for every feasible profile and every sufficiently large order by rounding.

It remains to minimize this explicit function. The limiting slope equations imply \(p_i+q_i=c_i\), where \(c_1=-s/(2r-s),c_2=r/(2r-s)\). Their difference implies
\[
 p=(c_1,c_2)/2+t d,\quad q=(c_1,c_2)/2-t d,\quad
 d=\left(1,-\frac{\alpha_1-\beta_1}{\alpha_2-\beta_2}\right)
\]
for the closed interval of t giving nonnegative entries. Put \(E=-\sum_i\alpha_i d_i\) and \(J=-\sum_i[(\log U_i)''-(\log V_i)''](\sigma)d_i\). Then
\[
 C(p,q)=2\pi\frac{L^2-E^2t^2}{\sqrt{Q^2-J^2t^2}} .
\tag{22}
\]
All numerator factors and curvatures are positive even at the feasible endpoints, since both sides have positive linear size. Its log derivative with respect to \(y=t^2\) has the sign of
\[
 J^2L^2-2E^2Q^2+E^2J^2y.
\tag{23}
\]
We show the constant term is strictly positive by exact rational algebra. For variable z replacing σ in the formulas (including \(c_i,r,s,d\)), direct simplification gives
\[
\begin{aligned}
 L&=-\frac{(z-2)(2z-1)}{2(3z^2-6z+4)},&
 E&=-\frac{2z-1}{z^2-z+2},\\
 Q&=-\frac{6z^5-33z^4+76z^3-102z^2+64z-8}
 {z(z-4)(z-2)(z^2-2)(3z^2-6z+4)},&
 J&=-\frac{2(z^4+12z^3-58z^2+80z-24)}
 {z(z-4)(z-2)^2(z^2-2)(z^2-z+2)} .
\end{aligned}
\]
With positive common denominator
\[
 z^2(z-4)^2(z-2)^2(z^2-2)^2(z^2-z+2)^2(3z^2-6z+4)^2,
\]
the numerator of \(J^2L^2-2E^2Q^2\), reduced modulo \(3z^3-12z^2+18z-8\), is
\[
 10048z^2-\frac{327040}{27}z+\frac{92992}{27}.
\]
At \(z_-=7469/10000\) this equals \(110788679/42187500>0\) and its derivative is \(48888728/16875>0\). The cubic is strictly increasing (derivative \(9(z-4/3)^2+2\)), and its values at \(z_-\) and \(747/1000\) are \(-119291873/10^{12}\) and \(390169/10^9\). Therefore σ is in this bracket and the reduced numerator is positive there. This is an exact certificate for the sign of (23). Thus (22) is strictly increasing in \(t^2\), giving the unique symmetric optimum \(t=0\), namely \(C_*=2\pi L^2/Q\). The [exact algebra replay](../sims/finite-order-constant-agent19.py) independently verifies the polynomial reduction and signs.

For a sequence of global or connected minima, Section 4 supplies a fixed K upper bound, so the preceding subsequential lower applies to any limit inferior. Equations (21)–(23) supply a matching upper bound along all orders. This proves (4a).

## 8. Sharp asymptotic necessity and eventual connectivity

If \(P/(Ng^N)\to C_*\), extract subsequences as in Section 7. Uniqueness in (22) and the factors in (19)–(20), all at least one relative to the minimum, imply every limiting profile is symmetric, both scaled slopes tend to zero, and each of the three factors in (20) tends to one. Formally, any subsequence violating one of these conclusions contains a profile/slope convergent subsequence whose limit inferior is strictly above \(C_*\), a contradiction.

The multiplicity factor in (20) is at least \((F_3/g^3)>1\) whenever a bad group exists. Hence eventually every multiplicity is 1 or 2. The low-degree factor in (20), by (8), forces \(\sum_{v\in\mathcal L}1/(m_v+k_v)\to0\); in particular no fixed bounded core degree persists. The first factor forces \(E_A+E_B\to0\). Adding the omitted low vertices to (16) costs at most \(\sum_{v\in\mathcal L}1/(m_v+k_v)\), proving (4b). Since \(m_v+k_v\le N+2\), the number of missing core edges is \(o(N^2)\). More precisely, (4b) and side balance imply \(\sum_{a\in C_A}1/(m_a+k_a)\to1\), and similarly for B: use \((|C_B|-k_a)/(m_a+k_a)=(|C_B|+m_a)/(m_a+k_a)-1\), sum and divide by N. The total weighted inverse core degree thus tends to 2.

Finally P is multiplicative over components, since ranks and activities of disjoint components are independent. There is a uniform \(\lambda>1\) with \(P(H)/g^n\ge\lambda\) for every nonempty no-isolate graph of order n: if a bad group exists use \(F_3/g^3>1\); otherwise the core size M≥n/2 and \(D\ge M/(M+1)\ge1/2\), so use (9) at σ. Also \(P(H)/g^n\ge c n\) by (1). For components of orders \(n_j\) with maximum \(n_{\max}\) and count t, bounded \(P/(Ng^N)\le K\) implies
\[
 K N\ge c n_{\max}\lambda^{t-1}\ge cN\lambda^{t-1}/t.
\]
Thus t is bounded; the largest component has linear size and the product of the other components' ratios is bounded. Since each ratio is at least \(c n_j\), the combined order of all other components is bounded. If an asymptotically sharp sequence had more than one component infinitely often, the largest component's ratio divided by its order has liminf at least \(C_*\) by (4a), while the other components multiply by at least \(\lambda>1\) and \(n_{\max}/N\to1\). This contradicts convergence to \(C_*\). Therefore every asymptotically sharp sequence, in particular any sequence of exact minimizers, is eventually connected.

## 9. All evaluations x≥2 and the finite-order threshold

We now prove Theorem 4. In this section \(h=x-1\), \(w=x-hz\), and the factors are
\[
 U_m=(x-hz^m)/m,\quad V_m=(x^m-w^m)/(hm),\quad F_m=U_mV_m,\quad
 Z_v=U_{m_v}+hz^{m_v}/(m_v+k_v).
\]
In the definition of \(\gamma_v\) replace the high contribution by \(x(1-z^{m_v})/m_v\); the Q formula is unchanged. Let \(z_x=\sigma_x\) for \(2\le x\le12/5\) and \(z_x=x/(2h)\) for \(x\ge12/5\). The two agree at the boundary. The previous [global-rate proof](global-sharp-rate-agent19.md) gives
\[
 F_1(z_x)=b(x),\quad F_2(z_x)\ge b(x)^2,
\]
with equality in the second relation precisely in the mixed regime (including the boundary). It also gives \(r=(\log F_1)'(z_x)>0>s=(\log F_2)'(z_x)\) in the interior mixed regime, and \(r=0>s\) at x=12/5.

### 9.1 Uniform extension of the density argument

We detail the hypotheses needed to extend Sections 1–8, rather than presume that the x=2 estimates survive a parameter change. For each fixed x there is an interval \(I_x=[z_x-\epsilon,z_x+\epsilon]\subset(0,1)\) on which the strict inequality (7) holds in the form
\[
 (Z_v/V_{m_v})\prod_{u\sim v}\gamma_u\le h(1-\delta)
\tag{24}
\]
with δ>0. The constants and ε can be chosen uniformly for x in any compact subset of [2,∞).

For m≥2, \(hV_m/Z_v\ge x^{m-1}[1-(w/x)^m]\). In the mixed regime, \(z_x\ge7/10\) and \(w/x\le13/20\), giving a strict uniform lower bound >1 at the cutoff. In the high regime \(w/x=1/2\), giving the same conclusion. For bare vertices, \(k_v\ge2\), and their maximal absence probability is \(\Gamma=(h+3)z/[3(h+1)-2hz]\). All other \(\gamma_v\le z^m\le z^2\). At the mixed cutoff \(z_x\) we have \(z_x^2\le\Gamma\), and
\[
 \Gamma^2<\frac{hz_x}{w+hz_x/3}.
\]
Indeed the last strict inequality is equivalent to \(z_x<9h(h+1)/(7h^2+6h+9)\), proved with strict slack in Section 2 of the previous global-rate proof. In the high regime \(\Gamma=(h+3)/(4h)>z_x^2\) and \(\Gamma^2\le(11/14)^2<3/4=hz_x/(w+hz_x/3)\). Thus every bare vertex has strict slack at the cutoff, and the same bounds persist on a neighborhood by continuity (the comparison \(z^2\le\Gamma\) is strict at these cutoffs). The cutoff is continuous in x; compactness gives uniform ε,δ.

The leaf-integrated formula (5) now has first activity multiplier \(1+h I_a\), and B density \(w(r_b)^{m_b-1}\), with its ratio \(r_b/w(r_b)\). The Harris proof of (6), and its maximum-rank slice variant (11), are unchanged: the only difference is the high contribution x instead of 2. Formula (24) yields the correction (8) with δh in place of δ. For m≥2, \(V_m\ge z w^{m-1}\) and the relative Q subtraction is at most \((z/w)^{m-1}/m\le1/2\) on I_x. Bare vertices still have relative subtraction at most 1/3. Thus (10) holds. The maximum-rank density factor for b is \(w^{m_b-1}[1-(z/w)^{m_b-1}\prod\gamma'_a]\). For good b it is at least \(c_x V_{m_b}\) since z<1<w or w≥1 and z<w, and the bare case has neighbors. Its ratio to \(V'_{m_b}\) at high degree is at least \(1-z^{k_b}\), exactly as before. The bound \(U_m\ge1/m\), uniform bounds on \(m^j z^{m-j}\) and \(m^j(w/x)^{m-j}\), and uniform compact separation of z from 0,1 establish all logarithmic derivative bounds used in Sections 2–6. In particular these bounds are uniform on compact x ranges. The strict log-convexity gap \(F_3(z_x)/b(x)^3>1\) is continuous and uniformly separated from 1 on compact ranges: \(F_2\ge F_1^2\) and the moment measures are nondegenerate. For x>12/5, \(F_2(z_x)/b(x)^2>1\) additionally.

The exact complete-core integral (14) also extends directly, now with \(F_A^*=\prod z^{m_a}/m_a\), \(D_B=\prod[V_{m_b}(1)-(1-z^{m_b})/m_b]\), and the general U and V. Its derivation uses the high active multiplier x and is otherwise identical. For m=1,2 their log curvatures on (0,1) are uniformly negative over compact x ranges, as follows from \(U_1=w,U_2=(x-hz^2)/2,V_1=z,V_2=z(x-hz/2)\). The \(-U_m'/U_m\) upper bound is also uniform. Therefore the matching upper construction gives \(M_N(x)\le M_N^c(x)\le K N b(x)^N\) uniformly on compact x ranges: in the mixed regime round the symmetric slope-zero profile with \(c_2=r/(2r-s),c_1=1-2c_2\); at or above the boundary take balanced bare complete cores. Rounding is uniform even near a vanishing count: use \(\lfloor c_2N/2\rfloor\) whiskered cores on each side and split the remaining \(N-4\lfloor c_2N/2\rfloor\) bare cores equally up to one. The weighted product at the cutoff is exactly \(b(x)^N\).

The preliminary stability, improved stability (15), and slope bounds of Section 5 now hold uniformly with b(x) and z_x. The low/high split with \(R_N=\lceil A\log N\rceil\) chooses A so \(N\max_{x,z\in I_x}z^{R_N}\to0\) on the compact range. All estimates (16)–(20) follow with the same uniform constants; in particular the density lower bound retains the precise derivative factor \(\beta_m(z)=V_m'/V_m\), and the low correction varies by o(1) on the saddle window. These observations verify each input of the Gaussian argument for varying x as well as fixed x.

### 9.2 Exact Gaussian constant and symmetry for the full range

To make the uniform assertion precise, take any sequence \(x_N\to x_*\ge2\) in a compact range and choose minimizers. Extract normalized good profiles and scaled slopes as in Section 7, now centered at \(z_{x_N}\). The cutoff is continuous, all estimates above uniform, and the limiting Gaussian constants use the functions at \(x_*,z_{x_*}\). Thus the limit inferior normalized by \(N b(x_N)^N\) is at least the minimum of \(C(p,q)=2\pi\ell_A\ell_B/\sqrt{Q_AQ_B}\) over the feasible limiting profiles.

If \(x_*<12/5\), the profile equations are exactly those in Section 7 with general-x derivatives, so (22)–(23) still apply. The strict sign of \(J^2L^2-2E^2Q^2\) throughout this curve is certified by [96 exact rational interval cells](../sims/general-x-prefactor-agent19.py). Here is a full description of the certificate. The crossing equation is
\[
 D(h,z)=h^2(-3z^3+6z^2-5z+2)+h(6z^2-9z+4)-4z+2=0.
\]
It increases in h and decreases in z on \(1\le h\le7/5,7/10\le z\le6/7\) (the quadratic coefficient of h is \((1-z)(3z^2-3z+2)>0\), the linear coefficient is positive, and \(D_z<0\) since its h² coefficient is negative and \(h(12z-9)\le9/5<4\)). Its unique root \(\sigma(h)\) is therefore increasing. On any h interval [a,b], 28 exact rational bisections at a and b give enclosing z endpoints for the entire curve segment. Evaluate the rational expressions for \(L,E,Q,J\) by ordinary inclusion-preserving interval operations using
\[
\begin{aligned}
 \alpha_1&=-h/w,&\beta_1&=1/z,&
 \alpha_2&=-2hz/(x-hz^2),&\beta_2&=w/[z(x-hz/2)],\\
 A_1&=-h^2/w^2,&B_1&=-1/z^2,&
 A_2&=-2h(x+hz^2)/(x-hz^2)^2,&B_2&=-1/z^2-h^2/(2x-hz)^2.
\end{aligned}
\]
The remaining operations are \(r=\alpha_1+\beta_1,\ s=\alpha_2+\beta_2,\ c_2=r/(2r-s),c_1=-s/(2r-s),d_2=-(\alpha_1-\beta_1)/(\alpha_2-\beta_2)\),
\[
 L=-(\alpha_1c_1+\alpha_2c_2)/2,\quad E=-(\alpha_1+\alpha_2d_2),\quad
 Q=-[(A_1+B_1)c_1+(A_2+B_2)c_2]/2,\quad
 J=-[(A_1-B_1)+(A_2-B_2)d_2].
\]
Starting with [1,7/5], bisect any interval whose resulting lower endpoint for \(J^2L^2-2E^2Q^2\) is not positive, or contains a zero divisor. The replay terminates with 96 cells at maximum depth 8, every lower endpoint >1/500. Interval arithmetic is exact rational, the cells cover the whole h interval by construction, and the proof of root monotonicity above justifies the enclosure. This establishes the strict positive sign on the entire curve, so (23) is positive and the minimum uniquely symmetric.

If \(x_*>12/5\), the strict F2 gap, uniformly positive near x_*, makes the number of good multiplicity-two cores O(1) by the analogue of (15); thus the limiting profile is bare only. At \(x_*=12/5\) the slope sum gives \(s(p_2+q_2)=0\), since \(r=0>s\), so again the limiting profile is bare only. For a bare-only limiting profile, \(p_1+q_1=1\) and the slope equations at \(z_*=x_*/(2h_*)\) give \(p_1=q_1=1/2\), because \(\alpha_1=-\beta_1=-1/z_*\). The Gaussian data are \(\ell_A=\ell_B=1/(2z_*),Q_A=Q_B=1/z_*^2\). Thus the constant is π/2. This equals the limiting mixed formula at the boundary, where c_2→0 and c_1→1.

For every sequence \(x_N\to x_*\), the rounded symmetric complete-core constructions have slope O(1) and profiles converging to the corresponding optimum at x_*. The exact integral (14) and dominated convergence as in (21) give the matching constant, since the base product is exactly \(b(x_N)^N\). Therefore both normalized minima converge to C(x_*) for every such sequence. Continuity of C, including the boundary, and subsequence compactness imply local uniform convergence in (4c).

For fixed x, the correction factors (20) and strict symmetry continue to force the conclusions in Section 8. At x>12/5 the F2 gap forces eventual absence of multiplicity two, not merely three. At x=12/5 the o(√N) slope sum gives \(s(a_2+b_2)=o(\sqrt N)\), so only \(o(\sqrt N)\) multiplicity-two groups remain. The component argument uses the strictly positive correction (24) to obtain the uniform-in-order λ(x)>1 and otherwise works unchanged. This proves the claimed general stability.

### 9.3 Exact finite-order evaluation thresholds

For every N≥2 there are finitely many bipartite graphs of order N. Each axis is a polynomial with nonnegative coefficients and no constant term (a global maximum is active); choosing the entire weighted side above the other proves it has a positive coefficient. Hence each \(P_x(H)\) is continuous and strictly increasing for x>0, is zero at x=0, and tends to infinity. The finite minima M_N and M_N^c are therefore continuous and strictly increasing, each with a unique root at value 1.

The earlier global-rate theorem gives \(b(X)=1\) with \(X=1+H\), \(2H^3-H^2-H-1=0\), and \(b(x)<1\) for 2≤x<X. By (4c), at every fixed x<X the minima tend to zero; at X they grow like C(X)N. Thus \(X_N,X_N^c\to X\) from below (eventually), and in particular belong to a compact neighborhood in the mixed regime. The crossing function is differentiable there by \(D_z<0\), with \(\sigma_x'=-D_h/D_z>0\). At X, \(z_X=1/H\) and
\[
 \kappa=(\log b)'(X)
 =z_X(1-z_X)+(X-2H z_X)\sigma_X'>0.
\]
Both terms are nonnegative and the first strictly positive. Local uniform (4c) at either finite threshold \(Y_N=X_N\) or \(X_N^c\) gives
\[
 0=\log N+N\log b(Y_N)+\log C(Y_N)+o(1).
\]
The differentiability and positive derivative first give \(Y_N-X=O(\log N/N)\). Since b is analytic near X, its logarithm expands as \(\kappa(Y_N-X)+O((Y_N-X)^2)\), and \(N(Y_N-X)^2=o(1)\). Continuity of C then yields (4d), including the exact constant term after the logarithmic correction. The numerical values of κ and C(X) are displays only; their defining formulas are exact.

## 10. Harmonic completeness suffices: maximum-neighbor integral upper bound

We prove Theorem 5. Necessity follows from Sections 8–9. The substantive new task is sufficiency: ordinary edge-density convergence alone need not control a rank integral whose exponential tilt can amplify exceptional low-degree vertices. The following argument uses harmonic, rather than ordinary, degree control.

Fix x≥2. Suppose all core multiplicities are 1 or 2, both core sides have linear size, and the harmonic deficiency (4b) holds. Write \(A=|C_A|, B=|C_B|\). For every core vertex its degree tends to infinity uniformly: if some bounded k persisted, its term \((B-k)/(m+k)/N\) or \((A-k)/(m+k)/N\) would be bounded below by a positive constant. Since \(m\le2\), replacing \(m+k\) by k in (4b) changes the sum by a multiplicative \(1+o(1)\). Equivalently,
\[
 \delta_A:=\sum_{a\in C_A}(1/k_a-1/B)=o(1),\qquad
 \delta_B:=\sum_{b\in C_B}(1/k_b-1/A)=o(1).
\tag{25}
\]
All summands are nonnegative. Let \(\epsilon_N\to0\) slowly enough that \(\delta_B/\epsilon_N\to0\), e.g. \(\epsilon_N=\max(N^{-1/4},\sqrt{\delta_B})\). Partition B core into
\[
 B_0=\{b:k_b\ge(1-\epsilon_N)A\},\qquad B_1=C_B\setminus B_0.
\]
Then \(\sum_{b\in B_1}1/k_b\le\delta_B/\epsilon_N=o(1)\), and \(|B_1|=o(N)\) since \(k_b\le A\). For any \(b_0\in B_0\),
\[
 \sum_{a\not\sim b_0}\frac1{k_a}
 \le\frac{\epsilon_N A}{B}+\delta_A=o(1)
\tag{26}
\]
uniformly. These estimates use both sides of the harmonic hypothesis.

### 10.1 Dropping forbidden-activity penalties and anchoring a good maximum

In the leaf-integrated expression (5) with general x, drop the nonnegative B penalty brackets (each at most one). Integrate each A rank separately given the B ranks. If \(M_a=\max_{b\sim a}r_b\), its integral equals \(U_{m_a}(M_a)\), because activity relative to core means rank exceeding \(M_a\). Hence
\[
 T_A\le J_A:=\int_{[0,1]^{C_B}}
       \prod_{b\in C_B}V_{m_b}'(r_b)
       \prod_{a\in C_A}U_{m_a}(M_a)\,d\mathbf r.
\tag{27}
\]
All core degrees are positive for sufficiently large N. We will compare this integral to the exact complete-core expression \(\int U_A V_B'\).

Partition the rank domain by \(b_0\in B_0\) attaining the maximum of the good B ranks, at value \(z=r_{b_0}\), and by the ordered distinct prefix \(b_1,\ldots,b_t\in B_1\) of bad ranks above z, with values \(1\ge r_1\ge\cdots\ge r_t>z\); all other B ranks lie in [0,z]. Ties have zero measure. Put \(S_j=\{b_1,\ldots,b_j\}\), \(r_{t+1}=z\), and \(\ell_a(z)=-(\log U_{m_a})'(z)\ge0\), \(\beta_b(z)=(\log V_{m_b})'(z)>0\). For \(z>0\), both log U and log V are concave. We use their tangent bounds.

If \(a\in N(S_t)\), its first neighbor in the descending prefix determines \(M_a>z\). Its factor relative to \(U_{m_a}(z)\) is at most \(\exp[-\ell_a(z)(M_a-z)]\). Summing the exponents by prefix gaps gives the upper factor
\[
 \exp\left[-\sum_{j=1}^t L_z(N(S_j))(r_j-r_{j+1})\right],
 \qquad L_z(W)=\sum_{a\in W}\ell_a(z).
\tag{28}
\]
Indeed \(M_a-z=\sum_{j\ge j(a)}(r_j-r_{j+1})\), where j(a) is its first prefix neighbor. If a has no prefix neighbor but is adjacent to \(b_0\), then \(M_a=z\), with no change. Every other a belongs to \(W=A\setminus(N(S_t)\cup N(b_0))\) and has \(M_a\le z\); its ratio is bounded by \(\exp[\ell_a(z)(z-M_a)]\).

For the remaining B ranks, conditional on being at most z, the normalized product measure has independent coordinates with CDF \(V_{m_b}(r)/V_{m_b}(z)\). For \(a\in W\) all of its neighbors are among these coordinates. Log-concavity of V yields, for \(0\le y\le z\),
\[
 \Pr(z-M_a>y)
 =\prod_{b\sim a}V_{m_b}(z-y)/V_{m_b}(z)
 \le e^{-\Lambda_a(z)y},\qquad
 \Lambda_a(z)=\sum_{b\sim a}\beta_b(z).
\tag{29}
\]
The probability is zero for y>z. Thus each gap is stochastically dominated by an exponential of rate \(\Lambda_a(z)\); the gaps need not be mutually independent. The functions \(\ell_a(z)\) are bounded above on [0,1], and \(\beta_b(z)\) are bounded below by a positive constant on (0,1] for m=1,2. Hence
\[
 s_W=\sum_{a\in W}\ell_a(z)/\Lambda_a(z)
 \le C_x\sum_{a\not\sim b_0}1/k_a=o(1)
\tag{30}
\]
uniformly in z, prefix and anchor. If W is empty or all ℓ vanish, the gain is one. Otherwise, generalized Hölder with exponents \(p_a=s_W\Lambda_a/\ell_a\) (omit zero terms) has \(\sum 1/p_a=1\) and \(p_a\ell_a=s_W\Lambda_a<\Lambda_a\) for large N. Using the exponential marginal bound (29),
\[
 \mathbb E\exp\left(\sum_{a\in W}\ell_a(z)(z-M_a)\right)
 \le\prod_{a\in W}(1-s_W)^{-1/p_a}
 =(1-s_W)^{-1}=1+o(1).
\tag{31}
\]
This handles all uncovered A vertices uniformly, even if they share neighbor sets.

### 10.2 Integrating the exceptional prefix

Let η>0 be a fixed small number, chosen below. For \(z\ge\eta\), both \(\ell_a(z)\) and \(\beta_b(z)\) for good multiplicities are bounded respectively below by a positive constant and above by a finite constant. The density of each high prefix rank, relative to \(V_{m_b}(z)\), is \(V_{m_b}'(r_j)/V_{m_b}(z)\le\beta_b(z)\), since \(V_m'\) is nonincreasing. Relative to the baseline \(B_A(z)=\prod_aU_{m_a}(z)\prod_bV_{m_b}(z)\), after integrating all low coordinates and applying (31), the anchor density contributes \(\beta_{b_0}(z)\) and the prefix integral contributes at most
\[
 (1+o(1))\int_{g_j\ge0,\ \sum g_j\le1-z}
   \prod_{j=1}^t\beta_{b_j}(z)
   \exp[-L_z(N(S_j))g_j]\,d\mathbf g .
\]
Here \(g_j=r_j-r_{j+1}\) and the triangular transformation has Jacobian 1. Extend to all nonnegative gaps; the resulting product of elementary integrals is at most
\[
 (1+o(1))\prod_{j=1}^t
     \frac{\beta_{b_j}(z)}{L_z(N(S_j))}
 \le(1+o(1))\prod_{j=1}^t\frac{C_{x,\eta}}{k_{b_j}},
\tag{32}
\]
because \(N(S_j)\supset N(b_j)\) and \(\ell_a(z)\) is bounded below. The error in (31) is a single uniform factor for the entire prefix, not one error per prefix vertex. Summing (32) over all ordered distinct prefixes, including the empty one, gives at most
\[
 (1+o(1))\sum_{t\ge0}
       \left(C_{x,\eta}\sum_{b\in B_1}1/k_b\right)^t=1+o(1)
\]
by (25). Thus the contribution from z≥η satisfies
\[
 J_A(z\ge\eta)\le(1+o(1))\int_\eta^1 B_A(z)
                        \sum_{b\in C_B}\beta_b(z)\,dz.
\tag{33}
\]
We have harmlessly included all anchors in the final sum, not only good ones.

For z<η, all good B ranks are below η. The integrand (27) is at most \(\prod_a(x/m_a)\prod_bV'_{m_b}(r_b)\), so integration gives at most \(x^N\eta^{|B_0|}\), using \(V_m(\eta)\le x\eta,V_m(1)\le x\) for m=1,2. Because B0 has linear size and \(B_A(z_x)\ge c_x^N\) with \(c_x>0\) (each factor at the fixed cutoff is positive), choose η small enough that this is exponentially smaller than \(B_A(z_x)\). This choice also ensures η<z_x. Consequently the neglected contribution is \(o(\sqrt N B_A(z_x))\).

This proves a precise upper comparison: under the harmonic hypothesis, (33) plus an exponentially small error holds for any profiles with both core sides linear and m=1,2. It applies without requiring ordinary uniform high degree, and explains why the inverse-degree condition is the correct one.

### 10.3 Gaussian evaluation and equivalence

Now assume the remaining hypotheses of Theorem 5. The symmetric optimal profile gives limiting \(\ell_A,\ell_B,Q_A,Q_B\) as in Section 7 or 9, and the slope errors are \(o(\sqrt N)\). For \(z=z_x+t/\sqrt N\),
\[
 B_A(z)/B_A(z_x)\to e^{-Q_A t^2/2},\qquad
 N^{-1}\sum_{b\in C_B}\beta_b(z)\to\ell_A
\]
on bounded t intervals. On [η,1] the latter sum divided by N is bounded, and uniform strict log-concavity of the m=1,2 factors dominates the rescaled integrand by a Gaussian times \(e^{o(1)|t|}\). Dominated convergence in (33) therefore gives
\[
 \limsup\frac{T_A}{\sqrt N B_A(z_x)}
 \le\ell_A\sqrt{2\pi/Q_A}.
\tag{34}
\]
The reverse side has the same proof with A,B interchanged, because (25) is two-sided. The base product is \(B_A(z_x)B_B(z_x)=b(x)^N\): in the mixed regime and at its boundary both m=1 and 2 have equality, while above the boundary only m=1 occurs. Multiplying (34) gives \(\limsup P_x/(Nb(x)^N)\le C(x)\). The universal lower (4c) supplies the opposite limit inferior. Thus all the necessary conditions are sufficient, completing Theorem 5.

More generally, (33)–(34) imply that for any feasible limiting profile and convergent scaled slopes u_A,u_B, harmonic completeness and m=1,2 give the same leading Gaussian constant as the complete core with those multiplicities and slopes, whenever the base product equals \(b(x)^N\). The extra saddle-shift factor is \(e^{u_A^2/(2Q_A)+u_B^2/(2Q_B)}\); the sharp lower (19) matches the upper with that factor. No finite-order extremizer claim follows merely from this asymptotic equivalence.

## 11. Exact eventual core completeness

We strengthen the asymptotic characterization to an exact structural statement. Fix x≥2. Consider any sequence satisfying the sharp conditions of Theorem 5, with at least one missing core edge for each graph in the sequence. Let K be the complete bipartite core on the same core sides with exactly the same private leaves. We show \(P_x(H)>P_x(K)\) for all sufficiently large orders in the sequence. This is a strict comparison, including the case of only one missing edge.

### 11.1 Quantitative gain in the penalty-free integrals

Continue to write \(J_A(H)\) for the integral in (27), and \(J_A(K)=\int_0^1 B_A(z)\sum_b\beta_b(z)\,dz\). Both use the same multiplicities and hence the same B_A. For H, the neighbor maxima are no greater than the global B maximum, so \(J_A(H)\ge J_A(K)\). Theorem 5's upper proof gives \(J_A(H)\le(1+o(1))J_A(K)\) on sharp sequences, since the latter has positive Gaussian leading constant \(\Theta(\sqrt N B_A(z_x))\). The same holds for B.

Define
\[
 e_A=\frac1N\sum_{a\in C_A}\frac{B-k_a}{k_a+1},\qquad
 e_B=\frac1N\sum_{b\in C_B}\frac{A-k_b}{k_b+1}.
\tag{35}
\]
They tend to zero by (4b), and if at least one edge is missing each is at least \(1/[N(N+1)]\).

We claim
\[
 J_A(H)\ge J_A(K)(1+c_x e_A),\qquad
 J_B(H)\ge J_B(K)(1+c_x e_B)
\tag{36}
\]
with a fixed positive c_x for all sufficiently large orders in the sequence. To prove the first inequality, condition on the global B maximum being b at z within \(|z-z_x|\le N^{-1/2}\). All other B ranks are independent under the truncated density. If \(a\not\sim b\), its neighbor maximum M_a is the maximum of k_a of these coordinates. For a fixed small c>0 and \(y=c/(k_a+1)\), the probability \(M_a\le z-y\) is at least 1/2: every truncated CDF at z-y is at least \(1-Cy\) by bounded densities relative to their positive normalization on a fixed neighborhood of the cutoff, and the product is at least \(1-Ck_a y\ge1/2\) by Bernoulli's inequality. On this event, \(U_{m_a}(M_a)/U_{m_a}(z)-1\ge c'/ (k_a+1)\), since \(-U_m'\) is bounded below for m=1,2 on a smaller fixed neighborhood inside (0,1). Choose c so y stays in that neighborhood. Thus the expected relative increase is at least \(c''/(k_a+1)\). Every ratio \(U_m(M_a)/U_m(z)\) is at least one, so the product's increase is at least the sum of its individual increases, without any independence assumption. If \(a\sim b\), its ratio is one.

The max-b density of the complete baseline is \(B_A(z)\beta_b(z)\), with all β bounded below on this saddle window. Summing over b and nonneighbors, the difference between the two integrals is at least
\[
 c'''\int_{|z-z_x|\le N^{-1/2}}B_A(z)dz
                  \sum_a\frac{B-k_a}{k_a+1}.
\]
The slope condition and bounded second derivatives give the integral lower bound \(c B_A(z_x)/\sqrt N\), while \(J_A(K)\le C\sqrt N B_A(z_x)\) by the Gaussian estimate. This proves (36). The reversed proof is identical.

### 11.2 Uniform exponential bound for forbidden-activity penalties

Let \(D_A(H)=J_A(H)-T_A(H)\ge0\). In the leaf-integrated expression, \(1-\prod_b(1-q_b I_b)\le\sum_b q_b I_b\le\sum_b I_b\), where \(q_b=(r_b/w(r_b))^{m_b-1}\le1\). Given all B ranks, if I_b occurs then every A neighbor a of b has rank below r_b, and is inactive relative to its core because b itself is a neighbor. Its integrated A weight under this event is \(r_b^{m_a}/m_a\), while the unrestricted integrated weight is \(U_{m_a}(M_a)\ge1/m_a\). The relative loss is therefore at most \(r_b^{m_a}\) for each of the k_b neighbors. Define the nonnegative weight density
\[
 W_H(\mathbf r)=\prod_b V_{m_b}'(r_b)\prod_aU_{m_a}(M_a).
\]
We have proved the union bound
\[
 D_A(H)\le\sum_b\int W_H(\mathbf r)\,r_b^{k_b}\,d\mathbf r.
\tag{37}
\]

We show uniformly over b and large orders on the sharp sequence that
\[
 \int W_H(\mathbf r)\,r_b^{k_b}\,d\mathbf r
 \le C_x e^{-c_x k_b}J_A(K).
\tag{38}
\]
Choose constants \(0<\eta<z_x<z_1<z_2<1\). In the anchor decomposition of Section 10, choose η sufficiently small that the total contribution of anchors z<η is at most \(e^{-cN}J_A(K)\), as proved there. For z≥z_1, (33) restricted to this range bounds the total integral by \((1+o(1))\int_{z_1}^1 B_A(z)\sum_b\beta_b(z)\,dz\), also at most \(e^{-c'N}J_A(K)\): strict log-concavity gives an order-N decrease away from the saddle and the slope is o(√N). Since \(k_b\le N\), both exceptional anchor contributions satisfy (38).

On the remaining anchor range \(\eta\le z\le z_1\), if \(r_b\le z_2\), then \(r_b^{k_b}\le z_2^{k_b}\), and the full integral \(J_A(H)\le(1+o(1))J_A(K)\). If \(r_b>z_2\), then b must be in the ordered bad prefix above the good anchor. If its position is j_0, all \(N(S_j)\) for j≥j_0 contain its k_b neighbors. The loss exponent in (28) is at least
\[
 c k_b\sum_{j\ge j_0}g_j
 =c k_b(r_b-z)\ge c k_b(z_2-z_1).
\]
Use half this total exponent to pay the tail bound \(e^{-c''k_b}\), and retain the other half when integrating prefix gaps. The proof of (32) then holds with its constant doubled; the geometric sum remains \(1+o(1)\) since \(\sum_{b\in B_1}1/k_b=o(1)\). The uncovered gain bound (31) is unchanged. Therefore the integrated contribution of \(r_b>z_2\) on this anchor range is at most \(C e^{-c'' k_b}J_A(K)\), uniformly even when b is an exceptional low-degree vertex. Combining the ranges proves (38), hence
\[
 D_A(H)/J_A(K)\le C_x\sum_b e^{-c_x k_b},\qquad
 D_B(H)/J_B(K)\le C_x\sum_a e^{-c_x k_a}.
\tag{39}
\]

### 11.3 Strict completion improvement

If there is at least one missing edge, the exponential sum on the B side is \(o(e_B)\). Indeed the fully adjacent vertices contribute at most \(N e^{-cA}=o(N^{-2})\), since A is linear. For an incomplete vertex with \(k_b\le A/2\),
\[
 \frac{A-k_b}{N(k_b+1)}\ge c/(k_b+1),
\]
and its exponential contribution divided by this term is at most \(C(k_b+1)e^{-c k_b}=o(1)\) uniformly, because the minimum core degree tends to infinity. For an incomplete vertex with \(k_b>A/2\), the same ratio is at most \(N(N+1)e^{-cA/2}=o(1)\). Sum the termwise comparisons, and use \(e_B\ge1/[N(N+1)]\) for the fully adjacent contribution. Thus (39) gives \(D_A(H)/J_A(K)=o(e_B)\) and \(D_B(H)/J_B(K)=o(e_A)\).

Combining with (36),
\[
 \frac{T_A(H)}{J_A(K)}\ge1+c e_A-o(e_B),\qquad
 \frac{T_B(H)}{J_B(K)}\ge1+c e_B-o(e_A).
\]
As e_A+e_B→0 and is positive, their product is at least \(1+c(e_A+e_B)-o(e_A+e_B)>1\) for all sufficiently large orders. Since \(T_A(K)\le J_A(K)\) and \(T_B(K)\le J_B(K)\), this gives the desired strict inequality \(P_x(H)>P_x(K)\).

Every sequence of exact minimizers is asymptotically sharp by Theorem 4, so if infinitely many orders had an exact minimizer with an incomplete core, we could choose those minimizers as the sequence above, contradicting minimality. The same reasoning applies to connected minimizers because K is connected. Theorem 5 already gives eventual multiplicities at most two and both sides positive. This proves the first assertion of Theorem 6. In particular exact finite optimization for sufficiently large N reduces to the complete-core formula (14) with four integer counts of weighted sum N; there are O(N³) such count vectors, not exponentially many graph structures.

### 11.4 Exact balanced minimizer above the phase boundary

For fixed \(x>12/5\), Theorem 5 excludes all private leaves in sufficiently large exact minimizers. They are thus complete bipartite graphs \(K_{a,b}\), a+b=N, and the two slope errors at \(z_x=x/(2h)\) are o(√N). Since \(\alpha_1=-\beta_1=-1/z_x\), this means \(a-b=o(\sqrt N)\).

We prove strict convexity of the logarithm of their axis product as a function of the continuous side size a on \(|a-N/2|\le\sqrt N\), for large N. The exact bare complete-core formula is
\[
 T_A=b\left(\int_0^1 z^{b-1}(x-hz)^a dz-\frac1N\right),\qquad
 T_B=a\left(\int_0^1 z^{a-1}(x-hz)^b dz-\frac1N\right).
\]
This follows also directly from the first split in (14) since \(D_B=V_B\) for all bare vertices. For real \(0<a<N\) define
\[
 L(z)=\log((x-hz)/z)>0\quad(0<z<1),\qquad
 J_N(a)=\int_0^1 z^{N-1}\int_0^{L(z)}e^{at}\,dt\,dz.
\]
Then \(aJ_N(a)=\int z^{N-a-1}(x-hz)^a dz-1/N\), so
\(P_x(K_{a,b})=(ab)^2J_N(a)J_N(b)\) for integer a,b, with the right side defining a positive smooth interpolation on (0,N). Differentiation under the integral is justified locally in a by integrability of \(z^{N-a-1}|\log z|^j\) for j≤2. The second derivative of \(\log J_N(a)\) is the variance of t under the normalized joint density \(z^{N-1}e^{at}\mathbf1_{0<t<L(z)}\).

There is a uniform lower bound \(\operatorname{Var}(t)\ge c_x/N\) on \(|a-N/2|\le\sqrt N\). To see this, the z marginal is proportional to \(z^{N-1}(e^{aL(z)}-1)/a\). Let \(f_a(z)=(N-a-1)\log z+a\log(x-hz)\). Its derivative at \(z_x\) is O(√N), and its second derivative is at most −cN on (0,1) and has magnitude O(N) on a fixed neighborhood of \(z_x\). Hence \(\int e^{f_a(z)}dz\le C e^{f_a(z_x)}/\sqrt N\) by completing the square in the Taylor upper bound. Each interval
\[
 [z_x-2/\sqrt N,z_x-1/\sqrt N],\quad
 [z_x+1/\sqrt N,z_x+2/\sqrt N]
\]
has integral at least \(c e^{f_a(z_x)}/\sqrt N\) by the Taylor lower bound. On these intervals L(z) is bounded below by a positive constant because \(L(z_x)=\log h>0\). Thus the subtracted term in the marginal is negligible there, and both intervals have marginal probability at least c'>0 uniformly. Given z in either interval, the conditional truncated exponential t satisfies \(\Pr(t\ge L(z)-1/N)\ge1-e^{-a/N}\ge c''>0\) for large N. Since \(L'(z)=-h/(x-hz)-1/z\) is bounded away from zero negatively on this neighborhood, these two events put t in ranges separated by at least \(c'''/\sqrt N\). The independent-copy variance identity gives the claimed variance lower bound.

Consequently
\[
 \frac{d^2}{da^2}\log[(a(N-a))^2J_N(a)J_N(N-a)]
 =-2/a^2-2/(N-a)^2+(\log J_N)''(a)+(\log J_N)''(N-a)>0
\]
on the whole stated interval for sufficiently large N. This function is symmetric about N/2, so its unique minimizing integer side-size pair in that interval is \(\{\lfloor N/2\rfloor,\lceil N/2\rceil\}\). All sufficiently large exact graph minimizers lie in the interval by their o(√N) slope errors. Thus the balanced complete bipartite graph is the unique exact extremizer up to isomorphism for fixed x>12/5 and sufficiently large N, completing Theorem 6.

## 12. Exact finite minimizer at the phase boundary

We prove Theorem 7. Fix \(x=12/5\), \(h=7/5\), \(z_*=6/7\), \(w(z)=x-hz\) and \(b=36/35\). This section assumes the preceding structural Theorems 5–6, whose independent review is pending. No new original-problem count is claimed.

By Theorems 5–6 every sequence of exact minimizers eventually has a complete bipartite core with bare counts \(a_1,b_1\) and one-private-leaf counts \(a_2,b_2\). Write
\[
 l=a_2+b_2,\quad d=a_2-b_2,\quad p=a_1-b_1,\quad
 a_1=(N-2l+p)/2,\quad b_1=(N-2l-p)/2 .
\]
Then \(l\ge0,\ |d|\le l,\ d\equiv l\pmod2,\ p\equiv N\pmod2\). The previous boundary stability yields \(l=o(\sqrt N)\), and the difference of the two slopes yields \(p=o(\sqrt N)\) since \(d=O(l)\) and \(\alpha_1-\beta_1=-7/3\ne0\). Set \(R=1+l+|p|\).

### 12.1 A uniform expansion for all sub-square-root count perturbations

Let \(J_A=\int_0^1 U_A V'_B\,dz\) be the penalty-free complete-core integral. The first expression in (14) implies
\[
 0\le J_A-T_A\le\int_0^1 F_A^* V'_B\,dz .
\]
The lower inequality follows from dropping the B penalties in (5); the upper follows from \(D_B\ge V_B\), because \(V_m(1)-V_m(z)=\int_z^1 w(r)^{m-1}dr\ge\int_z^1r^{m-1}dr\). Uniformly over profiles \(R=o(\sqrt N)\), this difference is \(O(e^{-cN})J_A\). Indeed, on a fixed closed neighborhood of \(z_*\) inside (0,1), \(F_A^*/U_A\) is a product of linearly many ratios \(z^m/(x-hz^m)\) uniformly bounded below 1. Off that neighborhood the strong log concavity of \(U_A V_B\) gives exponential decay relative to its saddle value, since its slope at \(z_*\) is \(o(\sqrt N)\). For the possible \(1/z\) in \(V'_B/V_B\), the same tail bound follows by factoring one V factor from the product before multiplying by \(V'_B/V_B\); its remaining exponent still has linear negative curvature and an \(o(\sqrt N)+O(1)\) slope. The Gaussian neighborhood supplies \(J_A\ge c\sqrt N\,U_A(z_*)V_B(z_*)\). The reverse axis is identical.

Put \(f_0=(\log U_1+\log V_1)/2\) and define
\[
 E(z)=\tfrac12\left[p(\log U_1-\log V_1)
 +l(\log U_2+\log V_2-2\log U_1-2\log V_1)
 +d(\log U_2-\log V_2)\right].
\]
Then \(U_AV_B=\exp(N f_0+E)\), and
\[
 V'_B/V_B=N a(z)+B(z),\quad
 a(z)=\frac{1}{2z},\quad
 B(z)=(-l-p/2)\frac{V'_1}{V_1}+(l-d)\frac{V'_2}{2V_2}.
\]
Denote \(D=E'(z_*)\), \(E_2=E''(z_*)\), \(Q=-f_0''(z_*)=49/36\). The identity \(z w(z)=h[z_*^2-(z-z_*)^2]\) shows \(f_0'(z_*)=f_0'''(z_*)=0\) and \(f_0^{(4)}(z_*)=-2401/216\).

For every sequence \(R=o(\sqrt N)\) we have
\[
 \frac{J_A}{\sqrt N\,U_A(z_*)V_B(z_*)\,a(z_*)\sqrt{2\pi/Q}}
 =1+\frac{K_A}{N}
 +O\!\left(\frac{R^3}{N^{3/2}}+\frac1{N^2}\right),
\tag{40}
\]
where all coefficients and derivatives on the right are evaluated at \(z_*\), and
\[
 K_A=\frac{B}{a}+\frac{a''}{2a Q}
       +\frac{a'D}{aQ}+\frac{E_2+D^2}{2Q}
       +\frac{f_0^{(4)}}{8Q^2}.
\tag{41}
\]
For bounded R the error in (40) improves to \(O(N^{-2})\).

Here are details of uniformity, which are important for ruling out divergent count offsets. On a sufficiently small fixed neighborhood \(|z-z_*|\le\epsilon\), write \(t=\sqrt N(z-z_*)\). The even identity for \(f_0\) gives
\[
 N(f_0(z)-f_0(z_*))=-Qt^2/2+f_0^{(4)}t^4/(24N)+O(t^6/N^2).
\]
The correction to the Gaussian exponent is nonpositive. Taylor's integral remainder for its exponential therefore bounds the error after the quartic term by \(C(t^6+t^8)/N^2\), using \(|t|/\sqrt N\le\epsilon\). All fixed-order derivatives of E on this neighborhood are \(O(R)\). Taylor expand \(\exp(E(z)-E(z_*))\) through degree two in \(z-z_*\); its remainder is bounded by \(C R^3 |t|^3N^{-3/2}\exp(CR|t|/\sqrt N)\). Taylor expand \(a(z)\) through degree two and \(B(z)/N\) through degree zero; the latter's omitted term is at most \(CR|t|/N^{3/2}\). Products of retained terms beyond order \(1/N\) have Gaussian integrals bounded by the same error in (40). Since \(R/\sqrt N=o(1)\), the exponential remainder factor is bounded by \(e^{C|t|}\) for all sufficiently large N and every Gaussian moment used is uniformly finite. Integrate the displayed terms on the symmetric neighborhood; odd terms vanish and replacing Gaussian moments by full-line moments costs exponentially little. The exterior tail is exponentially small by the same strong log-concavity argument above. Using the second and fourth Gaussian moments \(1/Q,3/Q^2\) gives (41). For bounded R expand the smooth factors through cubic order instead: all order \(N^{-3/2}\) terms are odd in t, and all integrated remainders are \(O(N^{-2})\). This proves both estimates without an assumption of bounded offsets in the first estimate.

### 12.2 Exact rational correction and compactness of the minimizing offsets

The logarithmic first and second derivatives at the saddle are
\[
\begin{array}{c|rr}
 &(\log)'&(\log)''\\\hline
 U_1&-7/6&-49/36\\
 V_1&7/6&-49/36\\
 U_2&-7/4&-245/48\\
 V_2&7/9&-245/162
\end{array}
\]
In particular \(D=-35l/72-7p/6-91d/72\), \(E_2=-1519l/2592-4655d/2592\). The reverse axis replaces \((p,d)\) by \((-p,-d)\). Adding (41) for the two axes and collecting terms gives
\[
 K_A+K_B=\frac12+
 \frac{(12p+13d)^2+25l^2-326l}{144}.
\tag{42}
\]
For reproducibility, the [exact rational jet checker](../sims/boundary-counts-agent19.py) computes these derivatives directly from the polynomial factors via the truncated power series for the logarithm and checks (42) and its minimizing lattice points. Because \(U_1V_1=b\) and \(U_2V_2=b^2\) at the saddle, the two axis bases multiply to \(b^N\). Also \(a(z_*)^2 2\pi/Q=\pi/2\). Multiplying (40), using \(K_A,K_B=O(R^2)\), and the exponentially small penalty differences yields
\[
 \frac{P_x(H)}{(\pi/2)Nb^N}
 =1+\frac{1}{N}\left[\frac12+
       \frac{(12p+13d)^2+25l^2-326l}{144}\right]
       +o(R^2/N)
\tag{43}
\]
on every sequence with \(R=o(\sqrt N)\). If R is bounded the remainder is \(O(N^{-2})\).

The quadratic in (42) is coercive on \(|d|\le l\): \(l^2+(p+13d/12)^2\ge c(l^2+p^2)\) for an absolute \(c>0\), by the triangle inequality and \(|d|\le l\). Consequently if R diverges the correction in (43) is positive of order \(R^2/N\), which dominates its remainder. But the bounded-offset profiles below are valid competitors at every sufficiently large order and have a correction of order \(1/N\). Therefore no minimizing sequence has unbounded R, and there is a uniform bounded-offset set containing every minimizer for large N. This is stronger than the \(o(\sqrt N)\) information supplied by Theorem 5. On this finite set (43) with \(O(N^{-2})\) error makes every strict gap in the integer polynomial decisive for all sufficiently large N.

### 12.3 Lattice minimization and exact answer

Minimize \(q=(12p+13d)^2+25l^2-326l\) with the parity and range conditions above. For \(l\le5\) or \(l\ge8\), the univariate part is at least \(-1008\); for \(l=6\) it is \(-1056\), and for \(l=7\) it is \(-1057\).

For even N, \(l=6,d=p=0\) gives \(-1056\), and equality on that row requires \(12p+13d=0\). This forces \(12\mid d\), hence \(d=p=0\). On the \(l=7\) row, d is odd and p even, so \(12p+13d\) is odd; it cannot be \(\pm1\), since \(13d\equiv\pm1\pmod{24}\) implies \(d\equiv\pm13\pmod{24}\), incompatible with \(|d|\le7\). Thus every \(l=7\) competitor is strictly worse.

For odd N and \(l=6\), d is even and p odd, so \(12p+13d=0\) is impossible by the same divisibility argument. On the \(l=7\) row the expression is odd, and equality of its square to one forces \(d=\pm1,p=\mp1\) by reduction modulo 12 and \(|d|\le7\). These two profiles are interchanged by swapping sides, and each gives \(-1056\). Hence the optimal polynomial value is \(-1056\) in both parities, with precisely the count vectors in Theorem 7 up to side exchange. They have positive bare counts for all sufficiently large N, and their complete cores are connected. Equation (43) now gives the claimed coefficient \(1/2-1056/144=-41/6\). No estimate of the first order at which these exact profiles become optimal is asserted.

## 13. Moving critical window and all upper-side transitions

We prove Theorem 8, including the precise location of all transitions for \(x\ge12/5\) in any fixed compact evaluation interval. Write \(x_*=12/5\). The earlier structural theorem is used here with parameters varying in a compact neighborhood; we first justify that usage.

### 13.1 Uniform structural reduction and bounded offsets

Let \(x_N\to x_*\), with \(N(x_N-x_*)\) bounded or \(x_N\ge x_*\). By the locally uniform Theorem 4 every exact minimizer is asymptotically sharp at the moving cutoff \(z_{x_N}\). The estimates in Section 9.1 are uniform on compact x intervals. The subsequence argument in Section 9.2, retaining the nonnegative correction (20), forces eventual absence of multiplicities \(m\ge3\), balanced bare limiting profile, two slope errors \(o(\sqrt N)\), harmonic deficiency tending to zero, and linear core side sizes. In detail the bad-group penalty \(F_3(z_{x_N})/b(x_N)^3\) stays bounded away from 1, any nonzero limiting scaled slope costs a strict Gaussian factor, and the nonneighbor and low-vertex corrections in (20) enforce the two-sided harmonic condition exactly as in Section 8. At the boundary the limiting slope equations force zero limiting one-leaf mass. The proof of Section 11 remains valid for these moving parameters: choose fixed \(\eta,z_1,z_2\) around the limiting saddle, uniform upper/lower bounds for the good U,V factors and derivatives on the same closed saddle neighborhood, and uniform curvature bounds. The Hölder and prefix constants, completion-gain constants in (36) and exponential-loss constants in (38) may thus be fixed over the sequence; the termwise argument (39) requires only the harmonic condition and linear side sizes. This proves eventual exact complete-core structure, also for connected minimizers.

At the moving cutoff the sum of the slopes is \(r(x_N)(N-2l)+s(x_N)l=o(\sqrt N)\), where \(s(x_N)\to-35/36<0\), and \(r=0\) above the boundary while \(r=O(N^{-1})\) in a bounded window below it. The difference of the slopes then gives \(l,p=o(\sqrt N)\). For the moving bare saddle
\[
 z_B(x)=x/[2(x-1)],\qquad b_B(x)=x^2/[4(x-1)]
\]
the same slope estimates hold: below the boundary with \(N(x_N-x_*)\) bounded, the cutoff and \(z_B\) differ by \(O(N^{-1})\) by the implicit function theorem and the nonzero crossing derivative of Section 9.2. Above it they coincide.

The proof of (40) is uniform for x in a sufficiently small fixed neighborhood of \(x_*\), now centered at \(z_B\), with \(Q=1/z_B^2\) and \(f_0^{(4)}=-6/z_B^4\). For the two axis bases at \(z_B\), their product is \(b_B(x)^N r_B(x)^l\), where
\[
 r_B(x)=F_2(z_B)/F_1(z_B)^2=9/4-3/x.
\]
The prefactor at this bare saddle is always \(\pi/2\). The logarithm of the normalized product therefore satisfies
\[
 \log\frac{P_x(H)}{(\pi/2)N b_B(x)^N}
 =l\log r_B(x)+\frac{K(x;l,d,p)}N+o(R^2/N),
\tag{44}
\]
uniformly along sequences \(R=1+l+|p|=o(\sqrt N)\) with \(x\to x_*\). The explicit first correction is, with \(q=x/(3x-4)\),
\[
 K(x;l,d,p)=\frac12+
 (p+(q+1/3)d)^2+(q-1/3)^2l^2+(q-2q^2-17/9)l.
\tag{45}
\]
The derivation below also establishes (45) directly. Its quadratic part is uniformly coercive on \(|d|\le l\) near \(x_*\), since \(q-1/3\) stays positive. For bounded \(\tau=N(x-x_*)\) the extra term \(l\log r_B\) has size \(O(l/N)\); for \(x\ge x_*\) it is nonnegative. Comparing (44) with a bounded-offset bare competitor proves that R is uniformly bounded in both situations. In the high-side case with \(N(x-x_*)\to+\infty\), any fixed positive l then pays \(l\log r_B\gg N^{-1}\), impossible in a minimizer. Hence l=0 and (45) reduces to \(1/2+p^2\), which forces the least possible \(|p|\) for large N. If a sequence converges instead to a fixed \(x>x_*\), the same uniform structural proof applies, the strict F2 gap in (20) excludes private leaves, the moving saddle gives \(p=o(\sqrt N)\), and (44) with \(l=d=0\) gives the same boundedness and exact balance. All these arguments apply subsequentially to any compact evaluation interval.

For bounded \(\tau\), \((\log r_B)'(x_*)=25/48\), so the linear term in (44) adds \(75\tau l/144N\) to (42). The boundedness of offsets and the bounded-R error in (40) prove the claimed locally uniform critical-window minimum expansion. Uniformity follows by contradiction along any sequence of \(\tau\)'s in the compact interval; once R is uniformly bounded, all the finitely many candidate expansions have uniform \(O(N^{-2})\) errors. For a fixed \(\tau\) any strict difference in \(q_\tau\) excludes a worse profile eventually.

### 13.2 Exact second-order polynomial

We give a dimensionless computation that also permits tie breaking. Put \(y=(z-z_B)/z_B\) and let \(H(y)=\exp(E(z)-E(z_B))\), where E is as in Section 12 with the general-x factors. The exact factorization near y=0 is
\[
 H=(1-y)^{-l+p/2}(1+y)^{-l-p/2}
 [1-q(2y+y^2)]^{(l+d)/2}
 [(1+y)(1-y/3)]^{(l-d)/2}.
\]
Define
\[
 g(y)=H(y)/(1+y),\quad
 j(y)=2H(y)\left[\frac{-l-p/2}{1+y}
       +\frac{l-d}{2}\left(\frac1{1+y}-\frac1{3-y}\right)\right].
\]
The centered normalized axis integral has Gaussian expansion using \(t=\sqrt N y\), the base exponent \(N\log(1-y^2)/2\), and amplitude \(g(y)+j(y)/N\). The relative coefficients of \(1/N\) and \(1/N^2\) are
\[
 k_1=g''(0)/2+j(0)-3/4,\qquad
 k_2=g^{(4)}(0)/8+j''(0)/2-15g''(0)/8-3j(0)/4+25/32.
\tag{46}
\]
Indeed the exponent after extracting the unit Gaussian is \(-t^4/(4N)-t^6/(6N^2)+O(t^8/N^3)\); the second-order exponential correction contributes \(-15/6+105/32=25/32\) by Gaussian moments. For bounded offsets the error after (46) is \(O(N^{-3})\) uniformly near \(x_*\), also after one x derivative of the normalized integral. To see this, integrate on a fixed symmetric neighborhood in y, expand the smooth factors through degrees five and three respectively, and use the even exponent expansion through \(N^{-2}\) with a Gaussian-integrable polynomial remainder of order \(N^{-3}\). Odd terms integrate to zero. The same bounds apply after x differentiation because the centered exponent is independent of x and the local factors and their x derivatives have bounded derivatives of each required order. The exterior tail and its derivative are exponentially small: removing one V factor controls the possible \(1/z\) in the amplitude, the remaining exponent is strongly concave and loses order N off the neighborhood, and x derivatives of the normalized factors cost at most polynomial factors in N. The difference between the penalty-free and true axis integrals is likewise exponentially small with its first x derivative. For clarity, in (14) the two correction integrals are nonnegative and the second is no larger than the first because \(T_A\le J_A\). The derivative of each is bounded in absolute value by CN times itself: \(F_A^*\) is independent of x, the x log derivatives of the positive V and D factors are bounded, and the difference \(D_B-V_B\) can be written as a sum of telescoping products with the single-factor difference \(D_1-V_1=0,\ D_2-V_2=x(1-z)^2/2\), whose x log derivative is \(1/x\). Thus (46) and the uniform differentiable expansion hold for the true integrals.

Adding \(k_1\) for the two axes (replace \(d,p\) by \(-d,-p\) on the reverse axis) gives (45), directly by differentiating the displayed factors through degree two. In particular
\[
 K'_x(x_*;l,d,p)=-\frac{25}{384}(13d^2+12dp+5l^2-12l).
\tag{47}
\]
At \(x_*\), set \(e=12p+13d\). Summing \(k_2-k_1^2/2\) for the two axes yields the following second coefficient of the logarithm:
\[
 L_2(l,d,p)=
 \frac{7225d^2-950del+2464de-31e^2l-72e^2
       -775l^3+4049l^2-15402l}{10368}.
\tag{48}
\]
This is an exact algebraic identity obtained by the truncated binomial expansions of H in (46). The [rational phase-window checker](../sims/phase-window-agent19.py) independently evaluates the polynomial jets, verifies (45) on a determining grid of degree-two polynomials (including q), verifies (48) on a determining grid for degree at most four, and checks all seven transition shifts below. No numerical quadrature is needed.

Since \((\log r_B)''(x_*)=-1625/2304\), the exact logarithmic expansion at \(x=x_*+\tau/N\) for bounded offsets is
\[
 \log\frac{P_x(H)}{(\pi/2)N b_B(x)^N}
 =\frac{1/2+q_\tau/144}{N}
 +\frac{L_2+\tau K'_x(x_*)-1625l\tau^2/4608}{N^2}
 +O(N^{-3}).
\tag{49}
\]
This supplies a second-order tie-breaking polynomial for arbitrary real \(\tau\) in the critical window, including negative values. If the second-order coefficient also ties, (49) alone does not distinguish the tied profiles.

### 13.3 Exact lower envelope on the upper side

For fixed l and N parity \(\epsilon\), the smallest possible \(|e|\) is
\[
 m_\epsilon(l)=
 \begin{cases}
 0,&\epsilon=0,\ l\text{ even},\\
 1,&\epsilon=1,\ l\text{ odd},\\
 \max(1,12-l),&\epsilon=0,\ l\text{ odd},\\
 \max(0,12-l),&\epsilon=1,\ l\text{ even}.
 \end{cases}
\tag{50}
\]
Indeed \(e\equiv12\epsilon+13d\pmod{24}\), \(d\) has the parity of l, and \(|d|\le l\). This immediately gives (50) by nearest residue to zero. Thus minimize \(m_\epsilon(l)^2+25l^2+(75\tau-326)l\) over nonnegative integers l.

For \(\tau\ge0\), \(l\ge8\) is strictly worse than the optimal boundary l=6 or 7, since its intercept is at least −1008 versus −1056 and its slope in \(\tau\) is greater. When N is even, odd \(l=1,3,5\) has cost strictly above the average of its even neighbors: the square penalty exceeds the quadratic interpolation cost 25. For \(l=7\) this comparison is an equality, but l=8 is already strictly worse than l=6. When N is odd, even \(l=2,4,6\) is strictly above the average of its odd neighbors since \((12-l)^2>26\). Thus only the parity-specific leaf counts listed in Theorem 8 remain. For each of these l the minimizing \((d,p)\) is unique up to side exchange: for even N it is \((0,0)\), for odd N and positive l it is \((1,-1)\), and for odd N and l=0 it is \((0,1)\), by the same divisibility and nearest-residue argument as in Section 12.3.

Equating the remaining affine functions of \(\tau\) gives, in the stated orders, the first-order transition values
\[
 76/75,\ 176/75,\ 92/25;\qquad
 26/75,\ 42/25,\ 226/75,\ 148/25.
\]
They increase strictly within each parity. Since slopes decrease strictly as l decreases, this ordered intersection list proves the whole lower envelope; at each crossing only the adjacent two profiles attain the minimum.

### 13.4 Exact transitions, their shifts, and exclusion of reentrance

Fix a small disjoint closed neighborhood of each of the seven values \(\tau_0\) in Section 13.3. On that neighborhood, for all sufficiently large N, only the two indicated profiles can be exact minimizers: all other bounded profiles have a uniform first-order gap, and boundedness of the minimizing offsets was already proved. Away from the neighborhoods within bounded \(\tau\ge0\), the unique first-order winner is the unique exact minimizer. For two adjacent profiles with leaf counts \(l_+>l_-\), the logarithm of the ratio of their exact products has x derivative
\[
 (l_+-l_-)(\log r_B)'(x)+O(N^{-1})>0
\]
on the corresponding window, by the differentiable expansion (46). Hence it has a unique crossing by continuity and the opposite signs on the two ends of the window.

Denote the difference of the second-order coefficients in (49) at \(\tau_0\) by \(\Delta_2\) (larger l minus smaller). The unique root satisfies \(\tau_N=\tau_0+\nu/N+O(N^{-2})\) by (49), with
\[
 \nu=-\frac{\Delta_2}{(25/48)(l_+-l_-)}.
\]
Exact substitution into (47)–(48) gives the seven positive values in Theorem 8; the second-order differences are respectively \(-9931/810,-12803/1080,-53/5\) and \(-3947/320,-106729/8640,-298667/25920,-563/60\). Thus the larger-leaf profile still wins exactly at each leading-order crossing \(x_*+\tau_0/N\); the actual transition is shifted upwards by order \(N^{-2}\).

Finally, on any fixed \([x_*,X]\), there can be no other transition for all sufficiently large N. Otherwise choose a sequence of counterexamples and pass to a convergent subsequence of x. If its limit is \(>x_*\), the compact structural reduction and strict F2 gap in Section 13.1 force the balanced bare graph. If its limit is \(x_*\) and \(N(x-x_*)\to\infty\), (44) forces the same. In the remaining bounded-window case, the uniform finite set reduction, first-order envelope and unique local crossings just proved give precisely the listed profiles. This contradiction proves the full upper-side phase diagram on every compact evaluation interval. The finite-order leaves-disappearance evaluation is therefore \(x_*+92/(25N)+1272/(125N^2)+O(N^{-3})\) for even N, and \(x_*+148/(25N)+2252/(125N^2)+O(N^{-3})\) for odd N. The proof does not give a numerical order cutoff.

## 14. Interior mixed integer rounding and arithmetic symmetry breaking

We establish Theorem 9. Fix \(x\in[2,12/5)\), suppress the subscript x on the cutoff \(\sigma\), and use the U,V factors of Section 9. Let \(c=c_2=r/(2r-s)\), \(c_1=1-2c>0\). All logarithmic derivatives below, unless an argument is displayed, are evaluated at \(\sigma\). Set
\[
 \alpha_i=(\log U_i)',\quad\beta_i=(\log V_i)',\quad
 \gamma=(\alpha_2-\beta_2)/(\alpha_1-\beta_1)>0,
 \quad A=(s-2r)/2,\quad B=(\alpha_1-\beta_1)/2.
\]
We use the exact complete-core structural theorem from Section 11, whose independent review is pending. The new argument analyzes the remaining integer counts rather than assuming exact symmetry from the leading constant.

### 14.1 Two transverse offsets and one soft imbalance direction

Write \(l=a_2+b_2,\ d=a_2-b_2,\ p=a_1-b_1,\ u=l-Nc,\ e=p+\gamma d,\ w=d/N\). The two slope errors at the cutoff are \(Au+Be,Au-Be\), so Theorem 5 implies \(u,e=o(\sqrt N)\), \(w=o(1)\). Define
\[
 \begin{aligned}
 f_0(z)&=\tfrac12\sum_{i=1}^2 c_i(\log U_i(z)+\log V_i(z)),\\
 f_w(z)&=f_0(z)+\tfrac w2[\log U_2-\log V_2-\gamma(\log U_1-\log V_1)](z),\\
 E(z)&=\tfrac u2[\log U_2+\log V_2-2\log U_1-2\log V_1](z)
             +\tfrac e2[\log U_1-\log V_1](z),\\
 a_w(z)&=\tfrac12[(c_1+\gamma w)\beta_1(z)+(c-w)\beta_2(z)],\\
 b_{u,e}(z)&=(-u-e/2)\beta_1(z)+(u/2)\beta_2(z).
 \end{aligned}
\]
Here \(\beta_i(z)=(\log V_i)'(z)\). Then the penalty-free first axis integral is exactly \(\int e^{N f_w(z)+E(z)}(Na_w(z)+b_{u,e}(z))dz\). The reverse axis changes \(w,e\) to \(-w,-e\). For all sufficiently small \(|w|\), the reference profile defining \(f_w\) has strictly positive multiplicities on both sides, \(f_w'(\sigma)=0\), and its log curvature is uniformly strictly negative on (0,1). As in Section 12.1, the true axis and the penalty-free integral differ by an exponentially small relative error, since both sides have linear size and the slope errors are sub-square-root.

Put \(Q_w=-f_w''(\sigma)>0\), \(D=E'(\sigma)=Au+Be\). The uniform saddle expansion is
\[
 \log\frac{P_x}{N b(x)^N C_w}
 =\frac{\mathcal K(w;u,e)}N+o((1+u^2+e^2)/N),
 \tag{51}
\]
for \(w=o(1),\ u,e=o(\sqrt N)\), where
\[
 \begin{aligned}
 k(w;u,e)={}&\frac{b_{u,e}}{a_w}
 +\frac{a_w''/a_w+2(a_w'/a_w)D+E''+D^2}{2Q_w}\\
 &+\frac{f_w'''(a_w'/a_w+D)}{2Q_w^2}
 +\frac{f_w^{(4)}}{8Q_w^2}+\frac{5(f_w''')^2}{24Q_w^3},\\
 \mathcal K(w;u,e)={}&k(w;u,e)+k(-w;u,-e),\\
 C_w={}&2\pi a_w(\sigma)a_{-w}(\sigma)/\sqrt{Q_wQ_{-w}}.
 \end{aligned}
\]
The product of the two saddle bases is \(b(x)^N\) for every count vector, by \(U_2V_2=(U_1V_1)^2\) at \(\sigma\).

For precision, the proof of (51) uses the variable \(t=\sqrt N(z-\sigma)\) and Taylor expansion of the exponent through its fourth derivative. The cubic term contributes \(f_w'''t^3/(6\sqrt N)\), its square contributes \(f_w'''{}^2t^6/(72N)\), and the cross term with the linear amplitude yields \(f_w'''(a_w'/a_w+D)/(2Q_w^2)\). The second, fourth and sixth Gaussian moments yield the displayed coefficients. Uniformity follows as in (40): on a small fixed symmetric neighborhood, the cubic and higher exponent corrections have absolute value at most \(c t^2\) with c smaller than one-quarter of the minimum \(Q_w\), so the exponential Taylor remainders are dominated by Gaussian moments with a slightly smaller rate. Derivatives of E are \(O(R)\), \(R=1+|u|+|e|\), and its Taylor remainder costs \(O(R^3N^{-3/2})\) after integration against a Gaussian times \(e^{CR|t|/\sqrt N}\). Off the neighborhood the strong log concavity and sub-square-root slopes yield an exponentially small tail (remove one V factor to handle its logarithmic derivative). Taking logarithms adds \(O(R^4/N^2)\), both errors \(o(R^2/N)\). For bounded u,e the same expansion through two further even orders gives
\[
 \log\frac{P_x}{N b(x)^N C_w}
 =\frac{\mathcal K(w;u,e)}N+\frac{\mathcal L(w;u,e)}{N^2}+O(N^{-3}),
 \tag{52}
\]
where \(\mathcal L\) is smooth in w,u,e on compact offset ranges and small \(|w|\). To justify the error, expand the centered exponent through degree seven and the smooth amplitude through degree five; all odd integrated powers of \(N^{-1/2}\) vanish, and the next integrated remainders are \(O(N^{-3})\). The positive reference curvatures bound the Gaussian moments uniformly. No formula for \(\mathcal L\) is required below; its smoothness follows directly from the finite derivative and Gaussian moment expressions. These expansions apply to integer graph counts; the smooth coefficients also define their continuous interpolation.

### 14.2 Explicit rounding constants and bounded transverse offsets

Write \(L=a_0(\sigma),\ Q=Q_0,\ F_3=f_0'''(\sigma),F_4=f_0^{(4)}(\sigma)\), and
\[
 T=\tfrac12[(\log U_2+\log V_2-2\log U_1-2\log V_1)''],\qquad
 M=\tfrac12(\gamma\beta_1-\beta_2),\quad
 Q_1=-\tfrac12[(\log U_2-\log V_2-\gamma(\log U_1-\log V_1))''].
\]
Then \(a_w(\sigma)=L+Mw,\ Q_w=Q+Q_1w\), and
\[
 \log(C_w/C_0)=H w^2+O(w^4),\qquad
 H=Q_1^2/(2Q^2)-M^2/L^2>0.
\]
The strict sign is exactly (23) in the reparameterization of the zero-slope line by \(w=d/N\), already certified uniformly in Section 9.2. In particular \(C_0=C(x)\).

At w=0 summing the two k terms cancels every odd term in e and gives
\[
 \begin{aligned}
 B_u&=A^2/Q,\qquad B_e=B^2/Q,\\
 \Lambda&=2(-\beta_1+\beta_2/2)/L+2(a_0'/L)A/Q+T/Q+F_3 A/Q^2,\\
 K_0&=a_0''/(LQ)+F_3(a_0'/L)/Q^2+F_4/(4Q^2)+5F_3^2/(12Q^3),\\
 u_*&=-\Lambda/(2B_u),\qquad K_*=K_0-B_u u_*^2,\\
 \mathcal K(0;u,e)&=K_*+B_u(u-u_*)^2+B_e e^2.
 \end{aligned}
 \tag{53}
\]
Here \(A,B\ne0\) so \(B_u,B_e>0\). For small w, the quadratic part of \(\mathcal K(w;u,e)\) is
\((Au+Be)^2/(2Q_w)+(Au-Be)^2/(2Q_{-w})\), uniformly positive definite, and its remaining terms are linear or constant with bounded coefficients. Therefore it is bounded below by \(c(u^2+e^2)-C\). Compare (51) with a rounded profile \(l=Nc+O(1)\), \(d,p=O(1)\) of the required parities, which has log excess over \(C_0Nb^N\) of order \(1/N\). Because \(\log(C_w/C_0)\ge c w^2\) near zero and the error in (51) is \(o((1+u^2+e^2)/N)\), every exact minimizer has \(u,e=O(1)\) and \(Nw^2=O(1)\), i.e. \(d=O(\sqrt N)\). This uniform boundedness follows by contradiction along any sequence of exact minimizers violating the claimed bounds.

### 14.3 The integer lattice metric

The identity \(\mathcal K(-w;u,-e)=\mathcal K(w;u,e)\), and the fact that \(\mathcal K\) has total degree at most two in u,e, give
\(\partial_w\mathcal K(0;u,e)=J(u)e\) for an affine function J of u. Taylor expansion in w in (52) now yields, uniformly for the minimizing ranges just proved,
\[
 N\log\frac{P_x}{C_0 N b(x)^N}
 =K_*+B_u(u-u_*)^2+B_e e^2+H d^2/N
 +O(|ed|/N+1/N).
 \tag{54}
\]
In fact the linear w term is \(J(u)ed/N\), with remaining errors \(O(d^2/N^2+d^4/N^3+1/N)=O(1/N)\). Let \(D_{N,\eta}\) be the lattice minimum in Theorem 9. It is attained because its quadratic form in d,p is positive definite for each N, and is bounded above uniformly by choosing bounded offsets of the two required parities. Any metric minimizer has \(d=O(\sqrt N),e=O(1)\); for \(l=Nc+O(1)\) these are valid graph counts for all sufficiently large N because \(c,c_1>0\). Let \(A_N=B_e e^2+H d^2/N\). Since \(|ed|/N\le A_N/(2\sqrt{B_e H N})\), the error in (54) is \(O(A_N/\sqrt N+1/N)\). On the lower side replace \((1-C/\sqrt N)A_N\) by \((1-C/\sqrt N)D_{N,l\bmod2}\); on the upper side choose a lattice minimizer and then a minimizing l. The minimizing l for the lattice formula is itself within a bounded distance of Nc, by positivity of the metric and the available bounded-offset competitors. This proves the claimed formula for the exact global minimum. It also shows that any exact minimizer, compared with a lattice-minimizing profile of its own leaf total, obeys
\[
 A_N=O(D_{N,l\bmod2}+N^{-1}).
 \tag{55}
\]

If N and l are both even, the feasible \(d=p=0\) has \(A_N=0\). Every exact minimizer of this l in the global minimizing range must in fact equal it. To prove strictness, compare (52) with the zero-imbalance profile of the same u. Multiplying the log difference by \(N^2\), the leading terms are \(N B_e e^2+H d^2+J(u)ed\), with a bounded error for \(d=O(\sqrt N),e=O(1)\). If \(|d|\to\infty\), the positive \(H d^2\) dominates the cross term and bounded error. If d is bounded and e nonzero, pass to a subsequence of the finitely many integer p,d: the positive \(N B_e e^2\) dominates. If \(e=0\) and d is a fixed nonzero integer, the linear w term vanishes, and \(\mathcal L(w;u,0)-\mathcal L(0;u,0)=o(1)\) uniformly for bounded u. The log difference multiplied by \(N^2\) is then \(H d^2+o(1)>0\). The only remaining profile is \(d=p=0\). This handles irrational and rational \(\gamma\), without assuming exact symmetry from the leading Gaussian factor.

### 14.4 Irrational slopes, Diophantine scales, and rounding

Suppose \(\gamma\) is irrational. For each of the four parity combinations, the numbers \(\gamma(\eta+2k)\) modulo 2 form a dense rotation orbit. For any tolerance \(\epsilon>0\) some bounded d,p of those parities give \(|e|<\epsilon\). Let N increase and then let \(\epsilon\downarrow0\); this proves \(D_{N,\eta}\to0\) uniformly over the parity combinations. Equations (54)–(55) give \(e=o(1),d=o(\sqrt N)\). Comparing with the nearest integer to \(Nc+u_*\) yields
\[
 (l-Nc-u_*)^2-\operatorname{dist}(Nc+u_*,\mathbb Z)^2=o(1).
\]
Thus only floor and ceiling can occur for large N (all other integers have a fixed positive gap in squared distance), and away from a half-integer tie the nearest wins. The minimum expansion is
\[
 M_N(x)=C(x)Nb(x)^N
 \left[1+\frac{K_*+B_u\operatorname{dist}(Nc+u_*,\mathbb Z)^2}{N}
 +o(N^{-1})\right].
\]
If one parity is odd, \(e=0\) is impossible for integer p,d: irrationality implies d=p=0, violating that parity. Thus \(e\to0\) forces \(|d|,|p|\to\infty\) on every such minimizing subsequence.

For the scale statement, first assume \(\gamma\) badly approximable, meaning \(|p+\gamma d|\ge c/|d|\) for every nonzero integer d and integer p. For completeness the parity-restricted inhomogeneous approximation upper bound follows from continued fractions. Choose a convergent denominator \(q_j\le D/3<q_{j+1}\) for large D. Bad approximability gives \(q_{j+1}\le Cq_j\), so \(q_j\ge cD\). The orbit \(k\gamma\bmod1,\ 0\le k<q_j\), is within \(1/q_j\) of the permutation of the uniform grid \(kp_j/q_j\bmod1\), since the convergent error is less than \(1/(q_jq_{j+1})\). Hence for either parity \(\eta\) and either N parity one can choose \(d=\eta+2k\) of size at most D and \(p\equiv N\pmod2\) with \(|p+\gamma d|\le C/D\), by approximating the target \(-(N\bmod2+\gamma\eta)/2\) modulo 1. Taking \(D=N^{1/4}\) yields \(D_{N,\eta}=O(N^{-1/2})\). Equation (55) gives \(|e|=O(N^{-1/4}), |d|=O(N^{1/4})\). On mismatched parity subsequences d is eventually nonzero, so the homogeneous lower bound supplies the reverse inequalities, proving the sharp \(\Theta\) scales. In particular the arithmetic correction in the lattice formula is of order \(N^{-3/2}\) in the log of the minimum when the leaf parity is forced and mismatched.

For algebraic irrational \(\gamma\), use Roth's theorem (K. F. Roth, *Rational approximations to algebraic numbers*, Mathematika 2 (1955), 1–20): for each \(\epsilon>0\), \(|p+\gamma d|\ge c_\epsilon |d|^{-1-\epsilon}\). The convergent upper bound now gives \(q_{j+1}\le C_\epsilon q_j^{1+\epsilon}\). In the preceding grid argument this yields \(|e|\le C_\epsilon D^{-1/(1+\epsilon)}\) with the prescribed parities. Taking \(D=N^{1/4}\) and applying (55) gives, for arbitrarily small \(\epsilon\), \(D_{N,\eta}\le N^{-1/2+O(\epsilon)}\), \(|d|\le N^{1/4+O(\epsilon)}\), and \(|e|\le N^{-1/4+O(\epsilon)}\). The homogeneous lower bound gives matching opposite exponents on mismatched parity subsequences. Thus \(|d|=N^{1/4+o(1)}\), \(|e|=N^{-1/4+o(1)}\); \(|p|\sim\gamma|d|\). The lattice formula in this case has error \(O_\epsilon(N^{-1+\epsilon})\) on its scaled-log left side for every \(\epsilon>0\), and the squared rounding gap of l is \(O_\epsilon(N^{-1/2+\epsilon})\). In particular all orders sufficiently far from a rounding tie on that shrinking scale have the exact nearest-integer l.

### 14.5 Rational slopes and the second-order residue rule

If \(\gamma=A_0/B_0\) is rational in lowest positive terms, \(B_0e=B_0p+A_0d\) ranges over exactly the integers congruent to \(B_0N+A_0l\pmod2\), by Bezout. The minimal \(|e|\) is therefore the stated residue divided by \(B_0\), and a bounded d,p of the given parities realizes it. Compare (54) for an exact minimizer and such a profile of the same l. Any nonminimal \(|e|\) has a fixed positive squared gap, so is eventually excluded. Once e is minimal, choose its sign by side exchange and compare (52) to a bounded representative of that e. If d were unbounded, multiplication by \(N^2\) leaves a positive term \(H d^2+J(u)ed+O(1)\) relative to that representative, impossible. Thus d,p are bounded. The first-order l cost is now the stated rational-residue quadratic, minimized to an error \(O(1/N)\) at the scaled-log level, so a fixed positive gap (or a gap larger than the error) decides the rounding. For fixed l and the minimal signed e, the integer solutions for d form one arithmetic progression modulo \(2B_0\); the simultaneous parity conditions force an even shift in the Bezout solution parameter. The second-order rule is to minimize
\[
 H d^2+J(u)e d
\]
on this progression, to an \(O(N^{-1})\) error at the \(N^2\)-scaled log comparison, by smoothness of \(\mathcal L\) and (52). Equivalently choose a nearest residue to the explicit center \(-J(u)e/(2H)\), with a strict gap deciding the exact minimizer eventually. This also covers e=0 (choose smallest absolute d). No decision at arbitrarily close second-order ties is claimed.

### 14.6 Exact cubic arithmetic at x=2 and density of asymmetric minimizers

At x=2, reduce the rational expressions in (53) modulo \(3\sigma^3-12\sigma^2+18\sigma-8=0\). The [exact algebra replay](../sims/interior-rounding-agent19.py) uses polynomial inversion and remainders over the rationals, and gives
\[
 \begin{aligned}
 c&=2\sigma/3,\quad \gamma=(15\sigma^2-36\sigma+34)/16,\\
 u_*&=(1464\sigma^2-5592\sigma+8939)/741,\\
 B_u&=27(9\sigma^2-28\sigma+22)/608,\quad
 B_e=3(6\sigma^2-17\sigma+16)/19,\\
 H&=-9(547\sigma^2+5024\sigma-4510)/92416,\\
 K_*&=-(1100562579\sigma^2-3304587588\sigma+3306682066)/111280416 .
 \end{aligned}
\]
The respective approximate values of \(B_u,B_e,H,K_*\) are \(0.2712077035,1.0499478134,0.0440464410,-13.0517676049\); the exact formulas govern the proof. Substitution shows
\[
 81c^3-216c^2+216c-64=0,\qquad
 64\gamma^3-72\gamma^2+48\gamma-37=0.
\]
Both integer cubics are irreducible modulo 5, since neither has a root among 0,1,2,3,4 and the leading coefficients are nonzero. Thus c and \(\gamma\) are irrational algebraic, and the Roth scale conclusion applies.

The sequence \(Nc+u_*\) modulo 2 over even N is equidistributed, by the elementary irrational rotation criterion (the averages of each nonconstant integer Fourier mode are geometric sums divided by their length and tend to zero). The nearest integer is even on half this circle and odd on the other half. Orders within any fixed tolerance of a half-integer tie have density at most twice that tolerance among even orders. Since the exact l is eventually the nearest outside such tolerances, letting them tend to zero proves that the exceptional rounding decisions have density zero. On half of even orders l is therefore even and the exact minimizing profile is symmetric by Section 14.3, uniquely up to isomorphism. On the other half it is odd and every minimizing profile is asymmetric. On odd N symmetry is impossible regardless of l because p is odd. Together these give the natural densities \(1/4\) and \(3/4\) asserted in Theorem 9. All mismatched-parity minimizing subsequences, including any exceptional rounding orders that have mismatched parity, have the proved arithmetic imbalance scale. This is a true finite-size symmetry breaking phenomenon: the limiting profile is symmetric but a positive-density set of exact optimizers must have diverging side count imbalance.

## 15. Scope and remaining work

The new results are the global exact leading constant across all x≥2, locally uniform asymptotics, the sharp finite-order threshold correction, quantitative stability and an if-and-only-if harmonic characterization of all asymptotically minimizing graph sequences, eventual exact complete-core structure, the complete upper-side phase diagram with seven exact transition expansions through order N^-2, and the interior mixed lattice rounding formula with arithmetic symmetry breaking (density 3/4 and imbalance exponent 1/4 at x=2). These extend the earlier exponential rate and complete-core mixture analysis via sharp maximum-rank density slices, the low/high core split, ordered exceptional-prefix integration, a comparison of harmonic completion gains with exponentially small forbidden-activity losses, and uniform higher-order saddle expansions. Exact rational certificates verify the symmetric Gaussian minimum, the phase-boundary correction, the seven transition shifts, and the interior cubic constants. The remaining exact finite problem for \(2\le x<12/5\) is reduced to explicit parity-dependent integer lattice optimization with controlled asymptotic error; exact decisions arbitrarily close to rounding ties, and the full negative-side critical window, remain open. No ordinary matroid threshold claim or new original-problem count. Independent review and scoped external priority comparison remain necessary.
