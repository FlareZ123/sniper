# Complementary 2-/3-subset weights for a five-position fibre over prime fields p>=5

**Status: complete finite-field classification of the weight system; conditional Davenport application.** This extends the earlier five-fibre weighted-selection construction beyond the maximum-multiplicity-two case. It does not by itself close the four fractional profile families in Issue #5778.

## The weight problem

Let \(L_i=\lambda_i X+h_i\), \(1\le i\le5\), with \(\lambda_i\in\mathbb F_5\) and \(h_i\in H\), where \(X\) is the exterior coordinate transverse to \(H\). For each 2-subset \(J=\{i,j\}\), let \(J^c\) be its complementary 3-subset. We seek weights \(\omega_J\in\mathbb F_5\) satisfying
\[
\begin{aligned}
\sum_{|J|=2}\omega_J&=1,\\
\sum_{J=\{i,j\}}\omega_J\lambda_i\lambda_j&=0,\\
\sum_{|J|=2}\omega_J\prod_{k\in J^c}\lambda_k&=0,\\
\sum_{|J|=2}\omega_J
 \sum_{\substack{k<\ell\\k,\ell\in J^c}}\lambda_k\lambda_\ell&=0.
\end{aligned}
\tag{1}
\]
The second equation makes the weighted selected 2-product have \(X\)-degree at most one. The last two make the weighted complementary 3-product have \(X\)-degree at most one. The same weights therefore work for either baseline orientation: selected size two or selected size three.

There are ten unknown weights. Let \(r_1,r_2,r_3\in\mathbb F_5^{10}\) be the three coefficient rows in (1), excluding normalization, and let \(\mathbf 1=(1,\ldots,1)\). A normalized solution exists exactly when
\[
\mathbf 1\notin\operatorname{span}(r_1,r_2,r_3).
\tag{2}
\]
Indeed, if \(\mathbf 1\) is not in that span, a vector in the common kernel of the three constraint rows has nonzero coordinate sum and can be rescaled to sum one.

## Complete classification

Write the multiplicity pattern of \((\lambda_1,\ldots,\lambda_5)\) in decreasing order. For every prime p>=5, a normalized solution to (1) exists in every case except exactly these three strata:

1. **Pattern \(4+1\):** the repeated value \(a\) is nonzero (the singleton value is any \(b\ne a\)).
2. **Pattern \(5\):** the common value \(a\) is nonzero.
3. **Pattern \(3+2\):** the repeated value \(a\) is nonzero and the other value \(b\) satisfies \(b\ne-a\). This includes \(b=0\).

Equivalently, all tuples with multiplicity at most two are covered, as are all \(3+1+1\) tuples, the \(3+2\) tuples with repeated value zero or opposite values, the \(4+1\) tuples with repeated value zero, and the all-zero tuple.

There are \(5^5=3125\) ordered projection tuples. Exactly 2921 admit normalized weights; the 204 failures split as 120 of pattern \(3+2\), 80 of pattern \(4+1\), and 4 of pattern \(5\). The exhaustive standard-library replay is problems/davenport-c6-rank4/sims/five_fibre_complement_weights_agent4.py.

### Corollary when the five projections sum to zero

If \(\sum_i\lambda_i=0\), the only nonsolvable stratum in the classification is the constant nonzero tuple. Indeed, for a \(4+1\) tuple \(a,a,a,a,b\), the sum equation gives \(4a+b=0\), hence \(b=a\) in \(\mathbb F_5\). For a \(3+2\) tuple \(a,a,a,b,b\), it gives \(3a+2b=0\), hence \(b=a\). Both contradict the assumed distinct values. Thus all nonconstant zero-sum projection tuples admit normalized complementary weights; the remaining obstruction is \((a,a,a,a,a)\) with \(a\ne0\).

## Proof by multiplicity pattern

The maximum-multiplicity-two patterns are covered over any field by the distinct-triple/distinct-pair construction in nonzero-singleton-profile-agent4.md.

For completeness, here is that construction. If every value occurs at most twice, the five positions can be partitioned into a triple with pairwise distinct projections \(x_1,x_2,x_3\) and a pair with distinct projections \(u,v\). For the triple, choose \(\alpha_1,\alpha_2,\alpha_3\) solving
\[
\sum_i\alpha_i=1,\qquad
\sum_i\alpha_i x_i=0,\qquad
\sum_i\alpha_i x_jx_k=0
\quad(\{i,j,k\}=\{1,2,3\}).
\]
The coefficient matrix has determinant, up to sign, \((x_1-x_2)(x_1-x_3)(x_2-x_3)\ne0\). Thus the weighted selected singleton is H-only and the weighted complementary pair has X-degree at most one. On the pair, use weights \(u/(u-v)\) and \(-v/(u-v)\); they sum to one and make the weighted complementary singleton H-only. Taking the tensor product of these two normalized weight systems gives weights on the ten 2-subsets for which both selected and complementary products have X-degree at most one.



For pattern \(3+1+1\), write the values as \(a,a,a,b,c\), with \(a,b,c\) pairwise distinct. Average weights over permutations of the three repeated positions; this is legitimate because \(3!\ne0\) in \(\mathbb F_5\). There are four pair-orbits \(aa,ab,ac,bc\). The coefficient matrix of normalization and the three constraints in (1), on the four orbit weights, is
\[
M=
\begin{pmatrix}
3&3&3&1\\
3a^2&3ab&3ac&bc\\
3abc&3a^2c&3a^2b&a^3\\
3(ab+ac+bc)&3(a^2+2ac)&3(a^2+2ab)&3a^2
\end{pmatrix}.
\]
Its determinant is
\[
\det M=-27a^2(a-b)^2(a-c)^2(b-c).
\]
If \(a\ne0\), this is nonzero in \(\mathbb F_5\), so the normalized system has a unique solution. If \(a=0\), choose weight \(2\) on each of the three pairs consisting of one zero position and the position with value \(b\), and zero elsewhere. The total weight is \(6=1\) in \(\mathbb F_5\), and all three constraint sums vanish.

For pattern \(3+2\), write the values as \(a,a,a,b,b\), with \(a\ne b\). Averaging over the stabilizer is legitimate because \(3!\,2!\ne0\) in \(\mathbb F_5\). The three pair-orbits are \(aa,ab,bb\); the three constraint columns form
\[
N=
\begin{pmatrix}
a^2&ab&b^2\\
ab^2&a^2b&a^3\\
2ab+b^2&a^2+2ab&3a^2
\end{pmatrix},
\qquad
\det N=-a^2(a-b)^3(a+b)^2.
\]
If \(a\ne0\) and \(b\ne-a\), this determinant is nonzero, so \(\mathbf1\) lies in the constraint-row span and no normalized weights exist. If \(a=0\), assign weight \(1\) to each of the six mixed \(ab\) pairs and zero elsewhere; the total is \(6=1\), and every constraint vanishes. If \(b=-a\ne0\), assign weight \(3\) to each \(aa\) pair, \(3\) to each \(ab\) pair, and \(4\) to the \(bb\) pair. The normalization is \(3\cdot3+6\cdot3+4=1\), and the three constraint sums are respectively
\[
9a^2-18a^2+4a^2=0,\quad
9a^3-18a^3+4a^3=0,\quad
-9a^2-18a^2+12a^2=0
\]
in \(\mathbb F_5\).

For pattern \(4+1\), write \(a,a,a,a,b\), \(a\ne b\). If \(a=0\), putting weight \(1\) on any one mixed \(ab\) pair works. If \(a\ne0\), the two pair-orbit columns \(aa\) and \(ab\) of the three constraint rows are linearly independent, so their span is all of \(\mathbb F_5^2\); hence the constant row lies in the constraint-row span and normalization is impossible. To see independence, if \(b\ne\pm a\) the minor from the first two constraint rows is \(a^3(a^2-b^2)\ne0\); if \(b=-a\), the minor from the first and third rows is \(2a^4\ne0\).

For pattern \(5\), all constraint rows are constant. If the common value \(a\ne0\), the selected-product row is \(a^2\mathbf1\), so normalization is impossible. If \(a=0\), every constraint row is zero and any single pair with weight \(1\) works.

These cases exhaust the multiplicity partitions of five over every prime field with p>=5.

## Conditional use in the Davenport argument

Whenever a minimum-orbit profile has a zero-gap character that avoids both common fibres and hits at most one of the singleton and five-position fibres, a weight family satisfying (1) reduces the five-fibre exterior degree to at most one in either the 2- or 3-position orientation. Combined with the common-fibre bound and the singleton contribution, this recovers the previous conditional degree-exclusion mechanism and extends its five-fibre hypothesis to the solvable multiplicity strata above.

**Important limitation for Issue #5778:** the currently studied fractional profile combinations have forbidden zero-gap words that hit a common fibre. Thus this weight lemma does not automatically cancel their full profile-dependent exterior products. The scalarized incidence calculation remains separate, and the \(4+1\), \(5\), and generic \(3+2\) projection strata remain the precise cases where this complementary-weight method itself fails.

No original Davenport solution or verified-solution count change is claimed.
