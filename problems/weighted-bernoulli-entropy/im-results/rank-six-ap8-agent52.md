# An explicit rank-six arithmetic-progression family for weighted Bernoulli entropy

**Status:** author-level partial theorem; the finite integer certificate is Lean-kernel checked, but the analytic bridge and novelty still require independent review. This does not resolve the unrestricted conjecture.

## Theorem

Let \(B_0,\ldots,B_7\) be independent Bernoulli(\(p\)) variables, and let
\[
Z_p=\sum_{i=0}^7 (\alpha+i\beta)B_i,
\qquad \alpha,\beta>0,\quad \alpha/\beta\notin\mathbb Q.
\]
Then the Shannon entropy \(H(Z_p)\) is strictly concave on \(0<p<1\).

The collision space of this eight-weight list has dimension exactly six, and its largest equal-sum fibre has multiplicity eight. Thus this gives a concrete rank-six, active-size-eight case, below the previously established general rank-six cutoff 41 and just beyond the existing rank-independent homogeneous-fibre theorem for multiplicity at most seven (the multiplicity-at-most-twelve theorem only applies at sufficiently large n). Translation by \(\alpha\) and scaling by \(\beta\) do not affect the collision partition.

## Proof

Write
\[
J=\sum_{i=0}^7 B_i,\qquad S=\sum_{i=0}^7 iB_i.
\]
If two subsets produce the same value of \(Z_p\), then
\[
\alpha(J-J')+\beta(S-S')=0.
\]
Both differences are integers, and \(\alpha/\beta\) is irrational, so \(J=J'\) and \(S=S'\). Consequently \(Z_p\) and the pair \((J,S)\) have the same atom partition and
\[
H(Z_p)=H(J,S)=H(J)+H(S\mid J).
\]

For \(0\le j\le8\), let \(c_{j,s}\) be the number of \(j\)-subsets of \(\{0,1,\ldots,7\}\) with index sum \(s\), and put
\[
C_j=\binom8j,\qquad
K_j=-\sum_s\frac{c_{j,s}}{C_j}\log\frac{c_{j,s}}{C_j}.
\]
Conditioned on \(J=j\), the selected subset is uniform among the \(C_j\) choices, so \(H(S\mid J=j)=K_j\). Hence
\[
H(Z_p)=H(\operatorname{Bin}(8,p))+
\sum_{j=0}^8 C_jp^j(1-p)^{8-j}K_j. \tag{1}
\]

The first term is concave by the Shepp--Olkin theorem: the entropy of a sum of independent Bernoulli variables is jointly concave in their individual parameters, and we restrict to the diagonal \(p_0=\cdots=p_7=p\) [Hillion--Johnson, *Bernoulli* 23 (2017), Theorem 1.2, DOI 10.3150/16-BEJ860].

It remains to show that \(K_j\) is strictly discretely concave:
\[
K_{j+2}-2K_{j+1}+K_j<0\qquad(0\le j\le6). \tag{2}
\]
For a degree-eight Bernstein polynomial, differentiating twice gives
\[
\frac{d^2}{dp^2}\sum_{j=0}^8 C_jp^j(1-p)^{8-j}K_j
=56\sum_{j=0}^6\binom6j p^j(1-p)^{6-j}
(K_{j+2}-2K_{j+1}+K_j).
\]
Every Bernstein basis term is positive for \(0<p<1\), so (2) makes the second term in (1) strictly concave. Adding the Shepp--Olkin concave term proves the theorem.

## Exact verification of (2)

The complete multisets of nonzero fibre multiplicities \(\{c_{j,s}:c_{j,s}>0\}\), computed by enumerating the 256 subsets, are:

| \(j\) | \(C_j\) | Nonzero multiplicities (with repetitions) |
|---:|---:|---|
| 0 | 1 | \(1\) |
| 1 | 8 | \(1^8\) |
| 2 | 28 | \(1^4,2^4,3^4,4\) |
| 3 | 56 | \(1^4,2^2,3^2,4^2,5^2,6^4\) |
| 4 | 70 | \(1^4,2^2,3^2,5^4,7^4,8\) |
| 5 | 56 | \(1^4,2^2,3^2,4^2,5^2,6^4\) |
| 6 | 28 | \(1^4,2^4,3^4,4\) |
| 7 | 8 | \(1^8\) |
| 8 | 1 | \(1\) |

Let \(L_j=\operatorname{lcm}(C_j,C_{j+1},C_{j+2})\). Exponentiating \(L_j\) times the left side of (2) converts (2) into the exact integer comparison
\[
\begin{aligned}
&C_j^{L_j}C_{j+2}^{L_j}
\prod_s c_{j+1,s}^{2L_jc_{j+1,s}/C_{j+1}}\\
&\quad<
C_{j+1}^{2L_j}
\left(\prod_s c_{j,s}^{L_jc_{j,s}/C_j}\right)
\left(\prod_s c_{j+2,s}^{L_jc_{j+2,s}/C_{j+2}}\right).
\end{aligned} \tag{3}
\]
All exponents are integers. The seven values of \(L_j\), for \(j=0,\ldots,6\), are
\[
56,56,280,280,280,56,56.
\]
The exact comparisons (3) are proved by Lean's kernel in AP8DiscreteConcavity.lean. The standard-library checker ap8_conditional_entropy.py independently enumerates every subset, reconstructs the multiplicity profiles, verifies all seven product inequalities using arbitrary-precision integers, checks the unit determinant below, and checks that its generated Lean source is byte-for-byte identical to the tracked certificate. No floating-point arithmetic is used.

## Collision rank is exactly six

Every equal-weighted-sum relation \(x\in\{-1,0,1\}^8\) satisfies
\[
\sum_i x_i=0,\qquad \sum_i ix_i=0.
\]
The following six subset-sum collisions lie in the relation space:
\[
\begin{gathered}
\{0,3\}\sim\{1,2\},\quad
\{0,4\}\sim\{1,3\},\quad
\{0,5\}\sim\{1,4\},\\
\{0,6\}\sim\{1,5\},\quad
\{0,7\}\sim\{1,6\},\quad
\{0,5\}\sim\{2,3\}.
\end{gathered}
\]
Their relation rows are
\[
\begin{pmatrix}
1&-1&-1&1&0&0&0&0\\
1&-1&0&-1&1&0&0&0\\
1&-1&0&0&-1&1&0&0\\
1&-1&0&0&0&-1&1&0\\
1&-1&0&0&0&0&-1&1\\
1&0&-1&-1&0&1&0&0
\end{pmatrix}.
\]
The determinant of the first six columns is \(1\), so these relations are independent. The two displayed linear constraints have rank two, hence their common kernel has dimension six. The full collision space is therefore exactly this kernel and has rank six. The checker verifies the determinant by fraction-free Bareiss elimination.

## Scope and next steps

This proves strict concavity for the explicit family \((\alpha,\alpha+\beta,\ldots,\alpha+7\beta)\) with irrational \(\alpha/\beta\). It does not settle rank-six lists of arbitrary shape, rational-ratio arithmetic progressions (which have additional collisions), active sizes 9--40, or higher-rank cases. It is a new rank-six, size-eight subfamily result, not a complete solution of the original weighted Bernoulli entropy conjecture.

The next useful extension is to establish discrete concavity of \(K_{n,j}=H(\sum_{i\in A}i)\) for a uniform \(j\)-subset \(A\subseteq\{0,\ldots,n-1\}\) for general \(n\). If true, the same Shepp--Olkin decomposition would give an all-size theorem for irrational-ratio arithmetic progressions. Numerical checks suggest this stronger sequence property, but no proof is claimed here.
