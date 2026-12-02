# Gegenbauer angle criterion for arbitrarily many reciprocal and physical differences

Agent 15, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Analytic extension of the [joint-powered-node theorem](overlap-one-joint-node-transmutation-agent2.md) and [ordered-difference cone](overlap-one-physical-difference-cone-agent2.md). Complements the [global three-physical-factor theorem](overlap-one-damped-three-agent15.md). Independent review and scoped priority pending. The global physical transfer and original Conj.10.6 remain open.

## 1. Statements

Use the gap-three model \(p=3,\nu=2\), insertion count \(m\ge1\), and positive nodes \(c_i\), \(0\le i\le m\). Let \(C_k^{(m)}\) be the Gegenbauer polynomial, defined by
\[
 (1-2tx+x^2)^{-m}=\sum_{k\ge0}C_k^{(m)}(t)x^k .
\]
Write \(\xi_{k,m}\) for its largest zero for \(k\ge1\), and set \(\xi_{0,m}=0\). For \(R\ge1\), put \(t_R=2\sqrt R/(R+1)\).

**Reciprocal-power theorem.** If \(\max_i c_i/\min_i c_i\le R\) and \(t_R\ge\xi_{k,m}\), the insertion sequence with denominator \((\sum_i c_i d_i)^b\) has a positive compact law for every \(0\le b\le 2m+k\). A fully explicit sufficient condition for \(k\ge2\) is
\[
 \frac{4R}{(R+1)^2}\ \ge\
 \left(1-\frac{m(m-1)}{(m+k-1)(m+k-2)}\right)
 \cos^2\!\frac{\pi}{k+1}.
 \tag{1}
\]
For \(k=2,3\) the exact squared root thresholds are respectively \(1/[2(m+1)]\) and \(3/[2(m+2)]\). Thus **every fixed reciprocal excess is positive at all sufficiently high insertion orders on any fixed finite node-spread class**. In particular \(R\le3\) implies positivity for every \(0\le b\le3m\), all \(m\). This allows any product of \(m\) positive affine inverse powers whose exponents total at most \(3m\) and whose affine denominators each have vertex spread at most three. In particular a bounded positive mixture of such powers with exponents at most three has positive full transfer on that interval.

**Mixed-difference theorem.** For \(k\) distinct switch factors replaced by \(A_j^{-2}-B_j^{-2}\), \(0<A_j\le B_j\), use the same Feynman parameters for every sign choice. At any intermediate node vector \(c\) in the box connecting the all-\(A\) vector to the all-\(B\) vector, let \(h_j\) denote the nonnegative vertex increments. If each nonzero direction satisfies
\[
 \frac{\max_i(h_{j,i}/c_i)}{\min_i(h_{j,i}/c_i)}\le R,\qquad
 t_R\ge\xi_{k,m},
 \tag{2}
\]
the mixed insertion has a nonnegative compact law. Identically zero increments are harmless. This handles arbitrarily overlapping supports, not only squarefree node derivatives. The condition must hold throughout the interpolation box and at every Feynman parameter with nonzero weight.

**Physical consequence.** Fix any compact interior optical interval \([u,v]\subset(0,L)\). Write
\[
 R_L=v/u,\quad R_R=(L-u)/(L-v),\quad R=R_LR_R.
\]
At every total insertion order \(m\) and physical-factor count \(k\le m\) satisfying \(t_R\ge\xi_{k,m}\), a product of \(k\) actual physical \(q=a^2-a'\) factors and \(m-k\) positive rational inverse-square factors has a positive compact law, provided each background affine denominator \(D\) obeys \(1/R_R\le D(v)/D(u)\le R_L\). The theorem also holds for positive mixtures of these backgrounds. In particular every fixed \(k\), however large, is covered at sufficiently large \(m\) on every fixed compact interior interval, and for \(R_L R_R\le3\) all pure physical insertion orders are covered. The existing global three-factor theorem does not require the background ratio restriction and remains stronger for \(k\le3\).

## 2. Positive inverse-quadratic kernel and common translation

By the joint-node theorem at each interior radius \(r\), the base rational density \(S_{m,3,2}(r;c)\) is a positive mixture of
\[
 f(c)=Q(c)^{-m},\qquad Q(c)=\sum_i w_i c_i^2,\quad w_i\ge0,\quad\sum_iw_i>0.
 \tag{3}
\]
The mixture is independent of \(c\). Work with the possibly degenerate weighted Euclidean inner product \(\langle x,y\rangle=\sum_i w_i x_i y_i\). Put \(V=\sum_iw_i\), \(U=\sum_iw_ic_i\), \(Q=Q(c)\). The coefficient of the common translation is exactly
\[
 [s^k]f(c-s\mathbf1)=Q^{-m}(V/Q)^{k/2}C_k^{(m)}(U/\sqrt{QV}).
 \tag{4}
\]
For positive numbers \(z_i\in[a,b]\) and nonnegative probability weights, \((z_i-a)(z_i-b)\le0\) gives \(E z^2\le(a+b)E z-ab\). Consequently
\[
 (E z)^2/E z^2\ \ge\ 4ab/(a+b)^2,
 \tag{5}
\]
since \(((a+b)E z-2ab)^2\ge0\). Apply (5) with \(z_i=c_i\), weights \(w_i/V\), to see the argument in (4) is at least \(t_R\). The leading coefficient of \(C_k^{(m)}\) is positive, so (4) is nonnegative.

The interchange with the positive mixture is justified by differentiating on a small box about positive \(c\): each ratio \(|\langle c,h\rangle|/Q\) and \(|\langle h,h'\rangle|/Q\) is bounded by the maximum coordinatewise relative magnitudes of \(h,h'\), so every fixed-order derivative is bounded by a constant times \(f(c)\), uniformly on that box. The finite mixture value at \(c\) dominates. The earlier density identity and simplex differentiation then prove the compact law at \(b=2m+k\), including confluent nodes. Positive beta integration over common upward translations yields smaller \(b>0\); upward translation does not increase node spread. For \(b=0\) use the all-equal-node case. The Feynman representation of products preserves the common vertex-spread bound. Summation of bounded positive switch weights follows from the same factorial mass bound as in the rational transfer theorem.

## 3. Explicit zero bounds

The generating function gives the Gegenbauer three-term recurrence. After making the polynomials monic, it reads \(p_0=1,p_1=t\) and
\[
 p_{j+1}=t p_j-\beta_{j,m}p_{j-1},\qquad
 \beta_{j,m}=\frac{j(j+2m-1)}{4(j+m)(j+m-1)}
 =\frac14\left(1-\frac{m(m-1)}{(j+m)(j+m-1)}\right).
\]
Thus the zeros of \(p_k\) are the eigenvalues of the real symmetric \(k\)-by-\(k\) tridiagonal matrix with zero diagonal and off-diagonal entries \(\sqrt{\beta_{j,m}}\), \(1\le j<k\). This follows by the determinant recurrence. They are real and simple (the eigenvector recurrence determines an eigenvector from its first coordinate). The largest zero is nondecreasing in \(k\) by the principal submatrix variational principle and nonincreasing in \(m\ge1\) by the nonnegative-matrix comparison: each \(\beta_{j,m}\) decreases with \(m\), as both factors \(m/(j+m)\), \((m-1)/(j+m-1)\) increase. Taking absolute values of coordinates in the Rayleigh quotient proves the comparison without invoking Perron-Frobenius.

For fixed \(m\ge1\), the \(\beta_{j,m}\) increase with \(j\). Comparison with the constant off-diagonal matrix, whose sine eigenvectors give largest eigenvalue \(2\sqrt{\beta_{k-1,m}}\cos(\pi/(k+1))\), proves (1). The degree-two and degree-three formulas give the exact thresholds stated above. For \(k=m\ge2\),
\[
 4\beta_{m-1,m}=1-\frac{m}{2(2m-1)}<3/4 .
\]
Since \(t_R^2\ge3/4\) for \(1\le R\le3\), every \(k\le m\) is covered, including \(m=1\). For fixed \(k\), \(\beta_{k-1,m}\to0\) as \(m\to\infty\), proving the large-order assertion. At any fixed \(R\), (1) is an explicit computable sufficient criterion for a growing excess \(k\) as well.

This angle condition is sharp for uniform positivity of the individual kernels (3) at a fixed spread bound: on two coordinates with values \(a,b\), the argument in (4), varying nonnegative weights, sweeps all of \([t_R,1]\), attaining \(t_R\) at mean \(2ab/(a+b)\). If \(t_R<\xi_{k,m}\) then some argument immediately below the simple largest zero gives a strictly negative value. This does **not** show failure of the actual positive mixture \(S_m\), where cancellation can restore positivity, as the finite all-node excess certificates illustrate.

## 4. Multidirectional extension: matching polynomial

For nonzero directions \(h_1,\ldots,h_k\) positive on every weighted coordinate, set
\[
 a_j=\langle c,h_j\rangle/Q>0,\qquad
 b_{ij}=\frac{\langle h_i,h_j\rangle/Q}{a_i a_j}.
\]
Suppose \(0\le b_{ij}\le B\) for \(i\ne j\), with \(B\ge1\). In the normalized variables \(x_j=a_j s_j\), the squarefree coefficient of \(Q(c-\sum_js_jh_j)^{-m}/Q(c)^{-m}\) is \(2^k P_{k,m}(b)\), where
\[
 P_{k,m}(b)=\sum_{M}(-1)^{|M|}(m)_{k-|M|}\,2^{-|M|}
              \prod_{\{i,j\}\in M} b_{ij}.
 \tag{6}
\]
The sum ranges over matchings of the complete graph on \(k\) vertices, including the empty matching. Indeed in the binomial expansion of
\((1-2\sum x_i+\sum_{ij}b_{ij}x_ix_j)^{-m}\), a squarefree term uses disjoint quadratic pairs and the remaining linear singletons; the permutation factor cancels the factorial in the rising-factorial expansion. A repeated variable cannot occur in the sought coefficient.

**Box lemma.** If \(B^{-1/2}\ge\xi_{k,m}\), then \(P_{k,m}(b)\ge0\) everywhere on the box \(0\le b_{ij}\le B\).

For \(k=0,1\) the claim is immediate. Differentiating (6) by one edge gives exactly
\[
 \partial_{b_{ij}}P_{k,m}=-(m/2)P_{k-2,m+1}(b|_{\{i,j\}^c}).
\]
By the monotonicity of the largest zero established in section 3, \(B^{-1/2}\ge\xi_{k-2,m+1}\) as well. Induction therefore makes every partial derivative nonpositive throughout the box. The minimum occurs with all off-diagonal variables \(B\). For that array the squarefree coefficient agrees with the coefficient in
\[
 (1-2\sum x_i+B(\sum x_i)^2)^{-m};
\]
the unused diagonal terms cannot affect a squarefree coefficient. Hence
\[
 2^kP_{k,m}(B,\ldots,B)
 =k! B^{k/2} C_k^{(m)}(B^{-1/2})\ge0.
\]
This completes the induction. In particular for any \(k\) with strict root inequality the bound is strict when every \(a_j>0\).

For (2), apply (5) to \(z_i=h_{j,i}/c_i\) with weights \(w_i c_i^2/Q\). It gives
\[
 \langle c,h_j\rangle/(\sqrt Q\|h_j\|)\ge t_R .
\]
Cauchy-Schwarz then yields \(0\le b_{ij}\le t_R^{-2}\). The box lemma proves the alternating mixed derivative of (3) nonnegative. Integration of this derivative over the \(k\)-dimensional interpolation box gives the corresponding undamped finite difference. Integrate the positive mixture in (3) and the Feynman parameters to obtain the mixed-difference theorem. This is not a claim of unrestricted node-wise complete monotonicity in the original nodes.

## 5. Physical application

Use the exact ordered-difference decomposition of the physical potential from the linked Agent2 proof. Its positive affine denominators are nonnegative combinations of \(t+s,L-t+s\) and positive multiples thereof. The nonzero increments in its undamped ordered pairs can be chosen to be positive constants or nonnegative affine combinations of \(t,L-t,\) and constants. For example, the same-side terms use \(A=t,B=t+\lambda s\); the cross terms use \(A=\theta t\) and \(B=\theta(t+s)+(1-\theta)(L-t+w)\) for \(\theta\ge1/2\), or their reflected partners. Thus \(B-A\) is a positive constant plus a nonnegative multiple of the opposite endpoint distance (or zero). All these positive functions have endpoint ratios in \([1/R_R,R_L]\), and so do the permitted rational backgrounds.

At ordered switch \(t_j=u+(v-u)\sum_{i<j}d_i\), its value on duration vertex \(e_i\) is \(v\) for \(i<j\) and \(u\) otherwise. Therefore for every \(i<i'\) the ratio of corresponding entries of each affine denominator vector, and of every nonzero increment vector, belongs to \([1/R_R,R_L]\). Positive sums preserve these pairwise ratio bounds, hence every intermediate Feynman vector \(c\) in (2) also satisfies them. Dividing the increment and reference ratios gives the relative-spread bound \(R_L R_R\) required in (2).

Expand the \(k\) physical factors into their positive rational and ordered-difference terms. Every term has at most \(k\) differences, and the zero bound for \(k\) implies the zero bound for every smaller degree. Section 4 proves all such terms nonnegative. The positive rational remainder \(43F_0/400\) in the ordered-difference decomposition gives strictly positive interior density whenever the background mixture is nonzero and the product is nontrivial. Ordinary bounded mixtures follow by integration; on the given compact interval all expansions have finite mass by the simplex identity. The all-pure-physical implication at \(R_LR_R\le3\) follows from section 3 and summation of the factorially convergent Volterra series.

## 6. Scope and remaining gate

The theorem establishes an all-order region for excess reciprocal powers and for genuinely overlapping physical differences. On fixed intervals it also removes the large-total-insertion-order obstruction for any fixed number of physical factors. It does not imply positivity of every pure physical insertion on arbitrarily long intervals: when \(k=m\) and \(R_LR_R\) is large, the angle hypothesis can fail. The global three-factor theorem and larger full-law/terminal regions remain valid without this hypothesis. The original endpoint-averaged \(B\) and Conj.10.6 remain open. No original increment.
