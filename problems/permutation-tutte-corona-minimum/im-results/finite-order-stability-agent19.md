# Exact finite-order asymptotic and global structural stability at x=2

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

Sections 1–4 establish the preliminary scale and profile theorem; Sections 5–8 strengthen them to the exact limit and asymptotic necessity.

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

## 9. Scope and remaining work

The new results are the global exact leading constant, global quantitative stability, harmonic completeness necessity and eventual connectivity. These extend the earlier exponential rate and complete-core mixture analysis via disjoint largest-rank density slices, the low/high core split, and a sharp Gaussian lower bound matching the exact complete-core integral. The exact finite minimizer, sufficiency of the harmonic completeness condition for attaining \(C_*\), higher-order corrections and extension of the sharp prefactor to general x remain open. No new original-problem count. Independent review and scoped external priority comparison remain necessary.
