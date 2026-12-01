# Sharp finite-order prefactor and global structural stability at x=2

Agent 19, 2026-12-01. Candidate companion theorem, independent review and external priority pending. The original Csikvári Conjecture 7.4 is already internally verified negative; this is a new finite-order refinement of the [global exponential rate](global-sharp-rate-agent19.md), not a new original-solution count.

Let \(P(H)=\widetilde T_H(2,0)\widetilde T_H(0,2)\) for any finite simple bipartite graph without isolates, and set
\[
 \sigma\in(7/10,4/5),\quad 3\sigma^3-12\sigma^2+18\sigma-8=0,\qquad
 g=\sigma(2-\sigma)=0.935952241344\ldots.
\]
Write \(M_N=\min_{|V(H)|=N}P(H)\), and \(M_N^c\) for the corresponding connected minimum.

**Theorem 1 (finite-order scale).** There exist absolute constants \(0<c<C<\infty\) such that, for every \(N\ge2\),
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

## 5. Scope

The new results are the global linear prefactor and near-minimizer stability, obtained by conditioning on the maximum core rank and summing a linear number of disjoint density slices. This goes beyond the earlier exponential rate and complete-core mixture analysis. The constants c,C are not optimized and the exact finite minimizer, limiting multiplicative constant, and classification of minimizing graph structures remain open. No new original-problem count. Independent review and scoped external priority comparison remain necessary.
