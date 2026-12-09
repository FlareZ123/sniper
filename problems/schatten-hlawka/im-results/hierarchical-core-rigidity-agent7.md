# Rigidity of nonproportional intermediate spectral cores at the logarithmic trace endpoint

**Agent 7, 2026-11-30. Candidate analytic partial theorem; independent review and external novelty assessment pending.** Extends the [fixed hierarchical-core theorem](hierarchical-core-tangents-agent7.md) in a different direction: intermediate blocks can have different shapes, ranks, singular supports, and polar orientations in the three inputs. Any fixed nonproportional leading intermediate core actually rules out a positive logarithmically scaled ratio. No leading-cancellation nondegeneracy is assumed for this rigidity conclusion.

## 1. Statement

Fix positive weights \(a_1,a_2,a_3\) summing to one, a positive definite high core \(R\) of trace one, fixed graph tangents \(X_i,Y_i\) into common lower left/right spaces, and arbitrary fixed lower residual matrices \(L_i\). Split the lower spaces into a finite number \(m\ge1\) of matched left/right blocks (each may be rectangular) and a terminal block. Let
\[
 0<\alpha_1<\cdots<\alpha_m<1,\qquad
 B_i(\varepsilon)=\bigoplus_{\ell=1}^m \varepsilon^{2\alpha_\ell}B_{i,\ell}\ \oplus\ 0 ,
\]
where the \(B_{i,\ell}\) are arbitrary fixed rectangular complex matrices, including zero and singular matrices, with compatible dimensions within each block. Define
\[
 A_i(\varepsilon)=e^{\varepsilon Z_{X_i}}
 \begin{pmatrix}a_iR&0\\0&B_i(\varepsilon)+\varepsilon^2L_i\end{pmatrix}
 e^{-\varepsilon Z_{Y_i}},\qquad
 Z_X=\begin{pmatrix}0&-X^*\\X&0\end{pmatrix}.
\]
Suppose there exists an intermediate block \(\ell\) and a pair \(ij\) such that \(B_{i,\ell}/a_i\ne B_{j,\ell}/a_j\) as matrices. Then for **every** path \(\varepsilon=\varepsilon(\delta)\downarrow0\), \(\delta=p-1\downarrow0\), with nonzero pair denominator,
\[
 \boxed{\lim_{\delta\downarrow0}\delta\log(1/\delta)\frac{N_p}{D_p}=0.}\tag{1}
\]
In particular a fixed positive scaled-ratio path of this form necessarily has proportional leading intermediate matrices, not merely common singular values or common polar factors. If all intermediate matrices are proportional, choose common singular gauges on their nonzero supports and move the zero directions to the terminal spaces. The [hierarchical-core theorem](hierarchical-core-tangents-agent7.md) then applies and proves the sharp upper coefficient \(2/3\) when the resulting leading cancellation \(h>0\). The present rigidity theorem itself makes no assumption on \(h\) or any higher cancellation order.

## 2. A bounded-ratio unperturbed baseline

Let
\[
 A_i^0=\operatorname{diag}(a_iR,B_i(\varepsilon))
\]
be the block-diagonal unrotated baseline without residuals. Superscript \(0\) denotes its Schatten or trace deficits. We first prove
\[
 N_p^0\le C D_p^0\tag{2}
\]
for all sufficiently small \(\delta,\varepsilon>0\), with a constant depending only on the fixed data.

For each fixed block triple, its own Schatten-p Hlawka deficit ratio is bounded as \(p\downarrow1\). If its sum of pair trace deficits is positive, this follows by continuity. If that sum is zero, the balanced-factor Gram identity implies the total trace deficit is also zero: every two-input principal left/right Gram pair agrees, hence the full Grams agree. A common trace-norming unitary after padding makes all three block matrices positive semidefinite. Indeed an individual trace pairing saturating the trace norm forces the norming unitary to agree with the polar isometry on its singular support, by expanding the singular value decomposition. The positive-matrix Hlawka bound \(N_p^+\le pD_p^+\) for \(1<p\le2\) now applies, as in [the density-linearization note, Section 1](density-linearization-agent33.md). This established inequality follows from joint convexity of the trace-power Jensen gap and its concavity in the scalar mixing parameter. The same inequality applies to nonnegative scalar vectors, regarded as diagonal matrices. Thus the fixed block ratios are bounded by some \(K\), including the high common block.

For clarity, the following direct-sum argument transfers these block bounds uniformly in the scale factors. Let \(B_{i,0}=a_iR\), \(\mu_0=1,\mu_\ell=\varepsilon^{2\alpha_\ell}\), omitting the identically zero terminal baseline block. Set \(x_i=(\mu_\ell\|B_{i,\ell}\|_p)_\ell\), \(y_J=\sum_{i\in J}x_i\), and define the nonnegative vector of intrinsic block deficits
\[
 q_{J,\ell}=\mu_\ell\left(\sum_{i\in J}\|B_{i,\ell}\|_p-
 \|\sum_{i\in J}B_{i,\ell}\|_p\right).
\]
Then \(\|A_i^0\|_p=\|x_i\|_{\ell_p}\), \(\|\sum_{i\in J}A_i^0\|_p=\|y_J-q_J\|_{\ell_p}\). The subset deficit is the sum of the scalar-vector mixing deficit and the nonnegative intrinsic loss \(b_J=\|y_J\|_p-\|y_J-q_J\|_p\). The scalar-vector mixing part satisfies the positive Hlawka bound just stated.

For the total intrinsic loss, convexity and the norm gradient at \(y=y_{\{1,2,3\}}\) give
\[
 b_{\{1,2,3\}}\le\sum_\ell q_{\{1,2,3\},\ell}(y_\ell/\|y\|_p)^{p-1}
 \le K\sum_{ij,\ell}q_{ij,\ell}(y_\ell/\|y\|_p)^{p-1}.
\]
For every pair, using \(s^p-(s-d)^p\ge s^{p-1}d\) for \(0\le d\le s\) and the mean value bound for the \(p\)-power of the norm,
\[
 b_{ij}\ge\frac1p\sum_\ell q_{ij,\ell}
 (y_{ij,\ell}/\|y_{ij}\|_p)^{p-1}.
\]
Whenever \(q_{ij,\ell}>0\), the ratio \(y_\ell/y_{ij,\ell}\) is bounded by a fixed constant for \(p\) near one: the common factor \(\mu_\ell\) cancels, and the denominator is a sum of the norms of fixed matrices, at least one of which is nonzero. Also \(\|y_{ij}\|_p\le\|y\|_p\). Hence the total norm-gradient weight at every relevant term is at most a fixed multiple of its pair weight, proving \(b_{\{1,2,3\}}\le C\sum_{ij}b_{ij}\). Together with scalar mixing, this proves (2). In particular (2) holds even for arbitrary fixed non-Hermitian blocks and extremely disparate scales.

## 3. Quantitative lower bounds for a baseline pair

Write \(u_i=\|A_i^0\|_p\), so \(u_i\to a_i\), and for a fixed pair \(ij\) put \(w=u_i+u_j\), \(\theta=u_i/w\). The normalized matrices \(C_i=A_i^0/u_i,C_j=A_j^0/u_j\) have unit \(p\)-norm. Convexity yields
\[
 d_{ij}^0\ge\frac wp\left[1-\operatorname{tr}|\theta C_i+(1-\theta)C_j|^p\right].
\]
The bracket is a sum of nonnegative Jensen gaps for the individual block trace powers. On intermediate block \(\ell\) its contribution is
\[
 \varepsilon^{2\alpha_\ell p}\,J_p(B_{i,\ell}/u_i,B_{j,\ell}/u_j;\theta),
\quad J_p(X,Y;\theta)=\theta\operatorname{tr}|X|^p+(1-\theta)\operatorname{tr}|Y|^p
 -\operatorname{tr}|\theta X+(1-\theta)Y|^p .
\]
This holds for rectangular complex matrices.

If a fixed intermediate pair has strictly positive trace deficit, then \(J_p\) converges to that positive deficit divided by \(a_i+a_j\). Therefore for such a block,
\[
 D_p^0\ge c_1\varepsilon^{2\alpha_\ell p}.\tag{3}
\]
For a nonproportional normalized block we always have
\[
 D_p^0\ge c_2\delta\varepsilon^{2\alpha_\ell p}.\tag{4}
\]
To see this without any support or positivity hypothesis, let \(M\ge1\) bound the operator norms of \(X=B_{i,\ell}/u_i\) and \(Y=B_{j,\ell}/u_j\). On \([-M,M]\), the scalar function \(|x|^p-\kappa\delta x^2\) is convex for a fixed \(\kappa>0\) and \(1<p\le2\) near one: away from zero its second derivative is \(p(p-1)|x|^{p-2}-2\kappa\delta\ge0\), and the first derivative is continuous at zero. Apply trace convexity to the Hermitian dilations of \(X,Y\). Since the trace of the dilation power is twice the rectangular Schatten power and the trace of its square is twice the squared Frobenius norm, this gives
\[
 J_p(X,Y;\theta)\ge\kappa\delta\theta(1-\theta)\|X-Y\|_F^2.
\]
The weights have positive fixed limits and \(X-Y\) tends to a fixed nonzero matrix by nonproportionality, proving (4).

## 4. A relative perturbation estimate for the actual deficits

For each subset \(J\), the singular-value vector of \(\sum A_i\) differs coordinatewise by \(O(\varepsilon^2)\) from that of \(\sum A_i^0\), with a uniform constant over the finite collection of subsets. This is stronger than the immediate \(O(\varepsilon)\) perturbation estimate, and is essential here.

Indeed apply the weighted mean high graph rotations to the subset sum as in the hierarchical-core proof. Its top-left block is \(w_J R+O(\varepsilon^2)\), its lower-right block is \(\sum B_i(\varepsilon)+O(\varepsilon^2)\), and its off-diagonal blocks are \(O(\varepsilon^3+\varepsilon b_\varepsilon)\), where \(b_\varepsilon=\max_i\|B_i(\varepsilon)\|_\infty=o(1)\). The weighted first-order high-core off-diagonal terms cancel; the pre-existing lower cores contribute at most \(O(\varepsilon^2 b_\varepsilon)\) to the diagonal corrections and \(O(\varepsilon b_\varepsilon)\) to the off-diagonal blocks. These estimates require neither proportionality nor positivity of the lower cores. The high block's Hermitian dilation has a fixed gap from the lower block's dilation. The Sylvester-conjugation spectral separation lemma from [the hierarchical theorem, Section 2](hierarchical-core-tangents-agent7.md) removes the off-diagonal blocks at singular-value error \(O((\varepsilon^3+\varepsilon b_\varepsilon)^2)=o(\varepsilon^2)\). Weyl's bound for the diagonal-block perturbations proves the claim. For individual inputs, the graph rotations preserve singular values exactly, and the unrotated residual perturbation is \(O(\varepsilon^2)\).

Consequently, uniformly in \(p\) near one,
\[
 |d_J-d_J^0|+|n_J-n_J^0|\le C\varepsilon^2,\tag{5}
\]
where \(n_J\) is the corresponding trace-norm deficit. We also have the sharper entropy correction estimate, writing \(L_\varepsilon=\log(1/\varepsilon^2)\),
\[
 \boxed{\left|(d_J-d_J^0)-(n_J-n_J^0)\right|
 \le C\delta(1+L_\varepsilon)\varepsilon^2.}\tag{6}
\]
Here is a direct proof that also handles zero and unequal-rank intermediate cores. For each actual or baseline singular-value vector \(x,x^0\) considered above, the baseline has a high positive core with norm bounded away from zero, and each other positive entry is a positive fixed constant times \(\varepsilon^{2\alpha_\ell}\) for some \(\alpha_\ell<1\). The same statement holds for subset sums, because their baseline matrices are block diagonal with fixed block sums. The positive baseline entries are therefore much larger than \(\varepsilon^2\) except for the high entries, which are larger still. Along the line segment from \(x^0\) to \(x\), all positive-baseline entries remain comparable to their baseline scale, and the vector norm is bounded above and away from zero.

For \(\mathscr E_p(x)=\|x\|_1-\|x\|_p\), its coordinate derivative \(1-(x_k/\|x\|_p)^\delta\) is bounded in absolute value by \(C\delta(1+L_\varepsilon)\) on those entries, using \(1-e^{-u}\le u\) for \(u\ge0\). Their coordinate differences are \(O(\varepsilon^2)\). A coordinate with baseline zero has \(0\le x_k\le C\varepsilon^2\); integrate the same derivative from zero. The absolute integrated bound is \(C\delta\varepsilon^2(1+L_\varepsilon)\), since \(z|\log z|\) is bounded on bounded intervals including the limit at zero, and \(\int_0^1|\log s|\,ds=1\). There are fixed finitely many coordinates, proving the bound on the entropy difference. Subtract the individual and subset entropy differences to get (6). No assertion that individual low-group trace shifts are nonnegative is used.

## 5. Proof of the rigidity conclusion

Suppose, to obtain a contradiction, that a subsequence satisfies \(\delta L N_p/D_p\ge\gamma>0\), with \(L=\log(1/\delta)\), \(D_p>0\). By (2) and (5),
\[
 N_p\le C D_p^0+C\varepsilon^2\le C D_p+C'\varepsilon^2.
\]
Since \(\delta L\to0\), the positive scaled-ratio assumption implies
\[
 D_p=O(\delta L\varepsilon^2),\qquad D_p^0=O(\varepsilon^2).\tag{7}
\]
If any intermediate fixed block has positive trace pair deficit, (3) contradicts (7), because \(\alpha_\ell p<1\) eventually and \(\varepsilon^{2\alpha_\ell p}/\varepsilon^2\to\infty\). Thus every intermediate block's pair trace deficits vanish. As shown in Section 2, the trace deficits of each such whole block also vanish by the balanced-factor Gram identity. The block diagonal baseline therefore has \(n_J^0=0\) for every subset \(J\), exactly.

Choose the nonproportional block and pair from the hypothesis, with exponent \(\alpha<1\). Equations (4) and (7) give \(\delta\varepsilon^{-2(1-\alpha p)}\le C\). As \(1-\alpha p\) stays bounded away from zero, taking logarithms yields \(L_\varepsilon=O(L)\), hence \(\delta L_\varepsilon\to0\) and \(\varepsilon^{2\alpha p}=(1+o(1))\varepsilon^{2\alpha}\). In particular
\[
 D_p^0\ge c_3\delta\varepsilon^{2\alpha}.\tag{8}
\]
The error in (6) is now \(o(D_p^0)\), since
\[
 \frac{\delta(1+L_\varepsilon)\varepsilon^2}
 {\delta\varepsilon^{2\alpha}}=(1+L_\varepsilon)\varepsilon^{2(1-\alpha)}\longrightarrow0.
\]
With \(E=\sum_{ij}n_{ij}\), \(n=n_{\{1,2,3\}}\) the actual trace deficits, equations (6) and \(n_J^0=0\) give
\[
 D_p=D_p^0+E+o(D_p^0),\qquad N_p=N_p^0+n+o(D_p^0).\tag{9}
\]
Thus \(D_p^0=O(D_p)\), \(E=O(D_p)\), and \(N_p\le n+C D_p\) by (2). The positive scaled-ratio assumption implies \(D_p=O(\delta L n)\). Since the actual total trace mass is bounded, the dimension-independent elementary trace modulus \(n^2\le C E\) (balanced-factor Gram difference, trace Hölder, and Powers–Størmer; see Section 4 of the [two-scale theorem](two-scale-residual-tangents-agent7.md)) gives \(n=O(\delta L)\), and consequently \(D_p=O(\delta^2 L^2)\).

Combining this with (8)–(9) proves \(\varepsilon^{2\alpha}\le C\delta L^2\). On the other hand, (5) with \(n^0=0\) gives \(n=O(\varepsilon^2)\). Hence
\[
 \delta L\frac{N_p}{D_p}
 \le C\delta L+C L\varepsilon^{2(1-\alpha)}
 \le C\delta L+C L(\delta L^2)^{(1-\alpha)/\alpha}\longrightarrow0,
\]
contradicting the assumed positive lower bound. This proves (1).

## Scope

The argument establishes a necessary proportionality condition for any fixed hierarchical graph-rotation path to achieve a nonzero logarithmically scaled trace-endpoint ratio. It permits arbitrary fixed nonproportional intermediate singular supports, ranks, and polar orientations, arbitrary order-\(\varepsilon^2\) lower-block couplings, any path rate, and all degeneracies of the leading cancellation. In particular no analytic/Puiseux assumption on the actual trace deficit or its order of vanishing is needed. The key is the combination of the positive baseline entropy lower bound, a relative perturbation estimate and the dimension-independent trace modulus.

The theorem does not rule out nonproportional intermediate data that vary with \(\delta\) and converge toward proportionality at an appropriate rate. The case of proportional intermediate leading data with vanishing order-\(\varepsilon^2\) cancellation is also not settled here. No unrestricted endpoint solution or original-problem-count increment is claimed.
