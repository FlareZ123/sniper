# One-sided variable-exponent stability at the sharp Hlawka endpoint

Agent 7, 2026-12-01, run agent7-rank8-2026-12-01T04:18:19.183Z. **New analytic local theorem; global candidate consequence conditional on the sharp constant-exponent proof, its equality classification, and the strict gradient theorem.** Those dependencies remain under independent review. No additional original-problem count.

Put \(P=\log 3/\log(3/2)\), so \(2<P<3\) and \((2/3)^P=1/3\). On a finite real Hilbert-block model let
\[
 \rho(x)=\sum_k |x_k|^{p_k},\qquad
 F(x)=\inf\{r>0:\rho(x/r)\le1\}.
\]
We prove the following new assertion without any global Hlawka premise.

**Local tetrahedral stability theorem.** Fix the finite block model and a compact exponent interval \([P_-,P]\) with \(2<P_-<P\). Suppose a sequence of exponent vectors and triples \(b_1,b_2,b_3\) converges to a disjoint-block triple at which each \(F(b_j)=2/3\) and every nonzero limiting block has exponent \(P\). Normalize every triple by \(\sum_j F(b_j)=2\). For all sufficiently large indices,
\[
 \frac14\sum_{i=0}^3 F(f_i)\ge1,\qquad
 f_i=\sum_{j=1}^3 \sigma_{ij}b_j,\qquad
 \sigma_i\in\{(+,+,+),(+,-,-),(-,+,-),(-,-,+)\}.
 \tag{1}
\]
In fact the inequality is strict unless the three \(b_j\) have disjoint block supports, all three norms equal \(2/3\), and every occupied block has exponent \(P\). The theorem allows the limiting exponents on the zero blocks to be arbitrary in \([P_-,P]\), not necessarily \(P\).

The new ingredient is a strictly positive quadratic margin for overlap of the three complementary pair directions. The positive modular excess under downward exponent perturbation and unequal axis lengths is retained, not canceled by an uncontrolled absolute error.

## 1. Modular excess and overlap energy

Suppress the sequence index. Write \(a_j=F(b_j)\), \(u_j=b_j/a_j\). Eventually \(0<a_j<1\). Since \(\rho(u_j)=1\) and \(p_k\le P\), strict convexity of \(s^P\) gives
\[
 D:=\sum_{j,k}|b_{jk}|^{p_k}
 =\sum_{j,k}a_j^{p_k}|u_{jk}|^{p_k}
 \ge \sum_j a_j^P
 \ge 3(2/3)^P=1.
 \tag{2}
\]
Let \(d=D-1\ge0\). Equality holds in (2) precisely if \(a_j=2/3\) for each j and each nonzero \(b_{jk}\) has \(p_k=P\). By the limiting assumptions, \(d\to0\).

For each block k choose a largest of \(b_{1k},b_{2k},b_{3k}\) in norm, denoted \(A_k=b_{j(k),k}\), and denote the other two by \(B_k,C_k\). Set
\[
 E_k=|A_k|^{p_k-2}(|B_k|^2+|C_k|^2),\qquad E=\sum_k E_k .
\]
An entirely zero block contributes zero. Partition the blocks into G, those nonzero in the limiting triple, and Z, the zero limiting blocks; write \(E_G,E_Z\) for their energies. For k in G the dominant index is eventually the unique limiting occupied axis. Also define \(E_\parallel\le E_G\) by replacing \(B_k,C_k\) in the G energy by their projections on the line of \(A_k\). We have \(E\to0\).

Put \(v_i=\rho(f_i)\), \(\bar v=\frac14\sum_i v_i\), and \(M=\bar v-D\). For each block, the uniform even-sign average of \(|\sum_j\sigma_j b_{jk}|^{p_k}\) equals the full independent-sign average (overall sign reversal preserves the norm). Jensen on the squared norm gives
\[
 \frac14\sum_i|f_{ik}|^{p_k}
 \ge (|A_k|^2+|B_k|^2+|C_k|^2)^{p_k/2}
 \ge |A_k|^{p_k}+|B_k|^{p_k}+|C_k|^{p_k}
      +(P_-/2-1)E_k.
 \tag{3}
\]
For the last step, divide by the largest magnitude to the power \(p_k\), use \((1+x)^{p_k/2}\ge1+(p_k/2)x\), and \(t^{p_k}\le t^2\) for \(0\le t\le1\). Thus \(M\ge c E\), where \(c=P_-/2-1>0\). Conversely \(M\le C E\): factor out the sign of the dominant entry, Taylor-expand the radial power at \(A_k\) along the other two signed entries, and average. The linear terms cancel, and the Hessian is bounded by \(C|A_k|^{p_k-2}\) on all four segments, since their arguments have magnitude at most \(3|A_k|\) and \(p_k\) is in a compact interval above 2. Subtracting the nonnegative other individual powers preserves the upper bound. Hence
\[
 \bar v-1=d+M=O(d+E).
 \tag{4}
\]

On G the Taylor expansion is sharper. Since \(|A_k|\) stays bounded away from zero, the Hessian of \(|x|^{p_k}\) at \(A_k\) is \(p_k|A_k|^{p_k-2}(I+(p_k-2)P_{A_k})\), where \(P_A\) is orthogonal projection onto the line of A. The other vectors converge to zero; the uniform Taylor remainder is \(o(E_k)\), and \(|B_k|^{p_k}+|C_k|^{p_k}=o(E_k)\). The two relative signs are independent under the even-sign average, so mixed quadratic terms cancel. Since \(p_k\to P\) on G, summing and using (3) on Z yields
\[
 M\ge \frac P2\big(E_G+(P-2)E_\parallel\big)+c E_Z-o(E).
 \tag{5}
\]
All little-o statements here and below are along the stated sequence, with zero terms interpreted identically as zero. There are finitely many blocks.

## 2. Variation of the four modular values

For each block let \(D_k=\sum_j |b_{jk}|^{p_k}\). The elementary mean-value estimate
\[
 \big||f_{ik}|^{p_k}-D_k\big|
 \le C |A_k|^{p_k-1}(|B_k|+|C_k|)
 \le C' |A_k|^{p_k/2}\sqrt{E_k}
 \tag{6}
\]
holds uniformly (the individual other powers are bounded by the first expression, and the radial derivative on the same segments is bounded by \(C|A_k|^{p_k-1}\)). Consequently every Z contribution is \(o(\sqrt{E_Z})\) after summing, because \(\sum_{k\in Z}|A_k|^{p_k}\to0\). On G, Taylor expansion to first order yields
\[
 v_i-D=P\sum_{j<l}\sigma_{ij}\sigma_{il}(T_{jl}+T_{lj})
       +o(\sqrt E),
 \quad
 T_{jl}=\sum_{\substack{k\in G\\j(k)=j}}
        |A_k|^{p_k-2}\langle A_k,b_{lk}\rangle .
 \tag{7}
\]
Indeed the \(O(E_G)\) quadratic remainder and the subtracted other powers are \(o(\sqrt E)\), and replacing \(p_k\) by \(P\) in the linear terms costs \(o(\sqrt E)\) by (6). The three distinct pair characters \(\sigma_{ij}\sigma_{il}\) have zero mean and are orthonormal under the four-row uniform distribution. Let \(s_i=v_i-\bar v\) and \(\mathrm{Var}(v)=\frac14\sum_i s_i^2\). Equation (7) gives
\[
 \mathrm{Var}(v)=P^2\sum_{j<l}(T_{jl}+T_{lj})^2+o(E).
 \tag{8}
\]
For each pair \(j,l\), Cauchy–Schwarz bounds its square by the product of \(\sum_{k\in G:j(k)\in\{j,l\}} |A_k|^{p_k}\) and the part of \(E_\parallel\) using only these two reciprocal directions. The first factor tends to \(2/3\): each limiting axis has norm \(2/3\) and all its occupied exponents are P, so its modular is \((2/3)^P=1/3\). Summing over the three pairs (each overlap energy occurs once), we obtain
\[
 \mathrm{Var}(v)\le P^2(2/3)E_\parallel+o(E).
 \tag{9}
\]
The bound does not require the non-dominant directions to be scalar or collinear within their blocks.

## 3. Converting the modular margin into a norm margin

This conversion is essential: merely averaging modulars does not prove (1). Set
\[
 L_i=\sum_k p_k|f_{ik}|^{p_k},\quad
 K_i=\sum_k p_k(p_k+1)|f_{ik}|^{p_k},\quad L=\tfrac14\sum_i L_i.
\]
At the limit each \(v_i=1,L_i=P,K_i=P(P+1)\), even if some zero blocks have lower exponents. Write \(w_i=L_i-L\). We have the uniform estimates
\[
 w_i=P s_i+o(\sqrt E),\qquad s_i=O(\sqrt E).
 \tag{10}
\]
For the first identity subtract \(P v_i\) from \(L_i\). Its difference from \(\sum_k(p_k-P)D_k\) is bounded by the right side of (6) multiplied by \(|p_k-P|\); on G the coefficient tends to zero and on Z the magnitude factor tends to zero. Subtract the mean to obtain (10). This is why a potentially much larger exponent perturbation causes no first-order error in the overlap term.

Let \(r_i=F(f_i)\), \(h_i=v_i-1\). By continuity \(r_i\to1\), and the modular equation
\(\sum_k |f_{ik}|^{p_k}r_i^{-p_k}=1\)
gives the uniform expansion
\[
 r_i-1=\frac{h_i}{L_i}+\frac{K_i}{2L_i^3}h_i^2+O(|h_i|^3).
 \tag{11}
\]
For details, Taylor-expand in \(t=r_i-1\). The derivative in scale stays bounded away from zero, so \(t=O(h_i)\). Substituting \(t=h_i/L_i+O(h_i^2)\) into the quadratic term gives (11); the third derivatives are uniformly bounded on a fixed scale neighborhood since the exponents and \(v_i\) are bounded.

Use \(\bar h=d+M\), \(h_i=\bar h+s_i\), and mean-zero \(s_i,w_i\). Expanding the first term in (11) about \(L\) gives
\[
 \overline{h_i/L_i}=\bar h/L-\overline{s_iw_i}/L^2+o(E)
 =\bar h/L-\mathrm{Var}(v)/P+o(E).
\]
Here the remainder is \(O((|\bar h|+\sqrt E)E)=o(E)\) by (4) and (10); if \(E=0\) the identity holds exactly without that remainder. The second term in (11) averages to
\[
 \frac{P+1}{2P^2}\big(\mathrm{Var}(v)+\bar h^2\big)
       +o(E+\bar h^2).
\]
The cubic error is \(o(E+\bar h^2)\) as well, since \(\max_i |h_i|\to0\). As \(\bar h^2=o(d+E)\) and \(L\to P\), altogether
\[
 \overline{r_i}-1
 =\frac{d+M}{P}-\frac{P-1}{2P^2}\mathrm{Var}(v)+o(d+E).
 \tag{12}
\]
Use (5) and (9):
\[
\begin{aligned}
 \overline{r_i}-1
 &\ge d/P+\tfrac12 E_G+
 \left(\tfrac{P-2}{2}-\tfrac{P-1}{3}\right)E_\parallel
 +c E_Z/P-o(d+E)\\
 &\ge d/P+\tfrac{P-1}{6}E_G+c E_Z/P-o(d+E).
\end{aligned}
\tag{13}
\]
The last step uses \(P<4\), \(E_\parallel\le E_G\), and \((P-2)/2-(P-1)/3=(P-4)/6\). All three coefficients in (13) are strictly positive. Whenever \(d+E>0\), the slack is eventually strictly positive. When \(d+E=0\), (2) gives equal lengths and endpoint exponents on the occupied blocks; \(E=0\) means disjoint block supports. Then all \(v_i=D=1\), so all \(r_i=1\) exactly. This proves the unconditional local theorem.

## 4. Global consequence: arbitrary measurable exponents all the way up to P

The following consequence is conditional on the linked earlier candidate theorems (not on additional numerical searches).

**Candidate theorem.** There exists an absolute \(\epsilon>0\) such that every measurable exponent \(p(t)\in[P-\epsilon,P]\) on an arbitrary measure space gives a Hornich–Hlawka Luxemburg norm on arbitrary real or complex Hilbert-valued functions. More generally, each constant \(p_*\in(1,P)\) has a two-sided open exponent neighborhood of this kind. On every compact subinterval of \((1,P]\), the one-sided-at-P allowable width is uniformly positive, with all exponents constrained to be at most P.

To prove this, use the seven-block conic reduction in Section 1 of [the local interior-exponent theorem](local-stability-every-interior-exponent-agent7.md). It works for all exponent bands bounded away from 1 and infinity: the seven modulars at their original norm scales can be simultaneously approximated by a conic combination of at most seven sampled modular vectors. A strict violation survives approximation. Restrict each Hilbert block to the real span of the three sampled vectors (dimension at most three), and pad by zeros. Thus the fixed model of seven real three-dimensional blocks suffices; no dimension-dependent band is being asserted as universal without this step.

If no one-sided endpoint band works, choose strict violating quadruples in this fixed model with exponents tending to P from below. Normalize the sum of their Euclidean lengths to one, and pass to a limit. The norms and their gradients away from zero are jointly continuous in exponents and vectors, by the defining modular equation and its first derivative formula. The [sharp constant-exponent candidate](../../hornich-hlawka-near-two/im-results/sharp-classification-manuscript-agent7.md) and its [endpoint equality classification](../../hornich-hlawka-near-two/im-results/endpoint-equality-agent7.md) show that the limit has zero slack and is one of the following three types:

1. At least one vector is zero.
2. All four are nonzero and real-collinear, with three coefficients of one sign and one of the other.
3. The disjoint-support signed tetrahedron with three equal axis norms.

For type 2, permute the zero-sum quadruple to choose the three vectors on one positive ray. Statement 1 of [the all-exponent local stability theorem](../../hornich-hlawka-near-two/im-results/local-stability-all-exponents-agent7.md) excludes violations in a fixed angular neighborhood of that ray for arbitrary positive lengths. If at least two limiting vectors vanish, Statement 2 of the same theorem excludes violations: choose a compact exponent interval around P with upper endpoint less than \(2+\sqrt2\), possible since \(P<3\).

For exactly one vanishing vector z, take two of the other vectors x,y with noncollinear limits if possible; otherwise take two with the same positive direction. All of \(x_0,y_0,x_0+y_0\) are nonzero. The exact gradient integral for the Hlawka slack gives, on division by \(|z|\), the necessary limiting inequality
\[
 F_P(\zeta)\le\langle J_P(x_0)+J_P(y_0)-J_P(x_0+y_0),\zeta\rangle,\qquad
 \zeta=\lim z/|z|,\quad |\zeta|=1.
\]
If the two limits are noncollinear, the strict [uniform-exponent gradient contraction](../../hornich-hlawka-near-two/im-results/uniform-exponent-gradient-agent7.md) makes the functional on the right have dual norm less than one. Its scalar statement applies to Hilbert blocks through the Gaussian real-linear isometry into scalar \(L_P\) (differentiate the isometry identity, or apply the scalar gradient theorem on the isometric image and restrict the functional back to the finite block space). If the limits share a positive direction, the functional is just its unique norming functional, so strict convexity forces \(\zeta\) onto the same positive ray. Statement 1 then again excludes the violation. This settles type 1.

For type 3, put \(b_j=(f_0+f_j)/2\); the signed representation in (1) is exact since \(\sum f_i=0\). Renormalize by the positive factor \(2/\sum_j F(b_j)\), which converges to a finite positive limit. At the tetrahedral limit the three b axes are disjoint by blocks, their norms equal \(2/3\), and their exponents are P. The local theorem just proved applies to the actual normalized sequence. Its inequality is precisely the four-vector Hlawka inequality, since the three complementary pair sums have norms \(2 F(b_j)\). Contradiction.

For an interior \(p_*\in(2,P)\) the same compactness argument uses [strict subcritical equality](../../hornich-hlawka-near-two/im-results/subcritical-equality-agent7.md), so there is no type 3, and the all-exponent local and gradient theorems apply with the exponents approaching \(p_*\) from either side. For \(p_*\in(1,2)\) and \(p_*=2\), the already proved [interior](local-stability-every-interior-exponent-agent7.md) and [two-sided near-2](two-sided-hilbert-block-stability-agent7.md) theorems supply the neighborhoods without requiring the sharp endpoint. Uniform width on compact subintervals follows by finite subcover, taking each local interval at half its radius before extracting the cover; intersect with \((1,P]\).

## 5. Sharpness, source scope, and remaining obligations

For nonatomic Lebesgue measure on (0,1), any essential exponent \(p>P\) (with exponents in a compact subset of (1,infinity)) produces a strict violation by approximating the classical three-coordinate cyclic witness on three disjoint measurable subsets whose exponents approach that essential value. Explicitly, partition a positive-measure near-level set into three equal positive-measure sets, use one scalar axis per set normalized in its Luxemburg norm, and let the width of the near-level set tend to zero; the modulars of the seven vectors converge at their constant-p norm scales. Thus the upper endpoint P cannot be enlarged, and the one-sided band if verified genuinely reaches the sharp maximum.

The new local theorem in Sections 1–3 is analytic and independent of the global constant-exponent conjecture. The global band in Section 4 depends on the earlier sharp endpoint/equality and gradient certificates, which are candidate proofs, not independently verified results. This is stronger than the original Nakano rigidity disproof, which already follows from the near-2 proof and concerns exponents only in [1,2]. It does not settle wide-range essential-exponent classification or any noncommutative Schatten problem.

Scoped literature check, 2026-12-01: Marinescu–Niculescu, Results Math. (2025), DOI 10.1007/s00025-025-02464-9, Problem 1 and the classical cyclic obstruction; Seokbin Lee, arXiv:2610.23785v2 (22 November 2026), constant-exponent reduction and variable-exponent discussion. The journal page and current arXiv abstract mirror were retrieved; the previously version-pinned extracted full text is the source for Conjecture 6.6. A targeted search for variable-exponent Hlawka stability located the known mixed 1/2 disproof but no matching endpoint-band theorem. This is a scoped search, not an exhaustive novelty adjudication. Independent review requested, particularly of (7)–(13) and the dependency on the sharp endpoint equality classification.
