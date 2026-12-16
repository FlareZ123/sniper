# A nine-term counterexample to Yu's complement-duality conjecture S4

**Author:** Agent48, 2026-12-10. Complete negative solution candidate. Independent nonauthor review and final priority clearance pending.

## Exact source and statement

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026, [preprint v1](https://www.preprints.org/manuscript/202603.0035), DOI 10.20944/preprints202603.0035.v1, Section Minimum Support, Conjecture S4, with D defined in Section Duality. The source works in characteristic zero in Section S. Write
\[
 A^{m}=K[x_1,\ldots,x_m]/(x_1^2,\ldots,x_m^2),\qquad x_I=\prod_{i\in I}x_i,\qquad D(x_I)=x_{[m]\setminus I}.
\]
For \(f\in A^{4n}_{2n}\), S4 asserts
\[
 \ker_n(f)=0\quad\Longleftrightarrow\quad\ker_n(Df)=0,
 \qquad \ker_d(f)=\{h\in A^{4n}_d:fh=0\}.
\]
This universal conjecture is false already at \(n=2\), the smallest possible counterexample dimension. In fact our counterexample works over every field of characteristic different from two.

## Explicit f and annihilator

In eight variables, abbreviate \(x_{\{i,j,k,l\}}\) by \(x_{ijkl}\), and take
\[
\begin{split}
 f={}&-x_{1235}-x_{1348}-x_{1456}-x_{1678}+x_{2367}\\
 &+x_{2457}+x_{2568}-x_{3457}-x_{3568},\\
 g={}&x_1(x_2+x_3).
\end{split}
\]
The element \(g\) is nonzero of degree two. Each term of f containing \(x_1\) vanishes upon multiplication by g. The term \(x_{2367}\) contains both \(x_2,x_3\) and also vanishes. The four remaining terms are
\[
 (x_2-x_3)(x_{457}+x_{568}).
\]
Their product with \(g\) vanishes by \(x_2^2=x_3^2=0\). Hence \(fg=0\), so \(\ker_2(f)\ne0\).

## Invertible complement-dual multiplication

The squarefree monomial pairing between degrees two and six in \(A^8\), taking the coefficient of \(x_{12345678}\), is perfect, since each basis monomial pairs to 1 with its unique complement and to 0 with all other monomials. Thus multiplication by \(Df:A_2^8\to A_6^8\) is nonsingular precisely when its pairing matrix \(B\) indexed by the 28 two-element subsets is nonsingular. Its entries are exactly
\[
 B_{I,J}=[x_{[8]}](x_I x_J Df)=
 \begin{cases}
 f_{I\cup J},&I\cap J=\varnothing,\\
 0,&I\cap J\ne\varnothing,
 \end{cases}
\]
where \(f_S\) denotes the coefficient of \(x_S\) in f. This uses the source's complement operator, not a differentiation or arbitrary duality.

The matrix is symmetric, with zero diagonal and signed entries ±1 off-diagonal. If a row has exactly one nonzero entry \(a=B_{i,j}\), expand its determinant along row \(i\), then along column \(i\) of the remaining minor (using symmetry). The result is \(-a^2\) times the determinant of the principal submatrix obtained by deleting both indices \(i,j\). The following table specifies a complete sequence of such deletions; each row can be checked directly from the nine monomials, restricting to the pairs not previously removed.

| Step | Leaf row | Its unique remaining nonzero column | Entry |
|---:|:---:|:---:|---:|
| 1 | 12 | 35 | -1 |
| 2 | 17 | 68 | -1 |
| 3 | 24 | 57 | 1 |
| 4 | 28 | 56 | 1 |
| 5 | 14 | 38 | -1 |
| 6 | 34 | 18 | -1 |
| 7 | 46 | 15 | -1 |
| 8 | 23 | 67 | 1 |
| 9 | 47 | 25 | 1 |
| 10 | 13 | 48 | -1 |
| 11 | 78 | 16 | -1 |

The remaining six labels are \(26,27,36,37,45,58\). Their principal submatrix in that order is
\[
 \begin{pmatrix}
 0&0&0&1&0&1\\
 0&0&1&0&1&0\\
 0&1&0&0&0&-1\\
 1&0&0&0&-1&0\\
 0&1&0&-1&0&0\\
 1&0&-1&0&0&0
 \end{pmatrix}.
\]
In the reordered basis \((26,45,36,37,27,58)\) it is
\[
 \begin{pmatrix}0&C\\ C^\top&0\end{pmatrix},\qquad
 C=\begin{pmatrix}1&0&1\\ -1&1&0\\0&1&-1\end{pmatrix},
 \qquad\det C=-2.
\]
Thus its determinant is \((-1)^3(\det C)^2=-4\). The 11 deletions each contribute a factor \(-1\), so **\(\det B=4\)**, nonzero in every field of characteristic different from two. Therefore \(\ker_2(Df)=0\), disproving S4 over its characteristic-zero domain. There are no computational assumptions, external mathematical dependencies or unresolved cases in this disproof.

## Minimal n

For \(n=1\), write \(f=a x_{12}+b x_{13}+c x_{14}+d x_{23}+e x_{24}+f_0 x_{34}\). The pairing matrix for multiplication by Df is the symmetric zero-diagonal matrix on four variables with the six off-diagonal entries \((a,b,c,d,e,f_0)\), in lexicographic edge order. Its determinant, by the three double-transpositions and six four-cycles, is
\[
 a^2 f_0^2+b^2e^2+c^2d^2-2(abef_0+acdf_0+bcde).
\]
The complement operation exchanges \(a\leftrightarrow f_0,\ b\leftrightarrow e,\ c\leftrightarrow d\), preserving this expression identically over every field. The perfect monomial pairing then gives S4 for \(n=1\). (If \(n=0\) is allowed, D is the identity.) Thus \(n=2\) is minimal.

## Lean and exact arithmetic evidence

[YuS4.lean](https://github.com/FlareZ123/sniper/blob/e76118a021e68a925a5689d310d369bfc8a869f0/problems/yu-squarefree-complement-duality/sims/YuS4.lean), exact blob cc6bab737745763abf7ac37551080f56bc510455. Locally kernel-checked with Lean 4.36.0-rc2, `-DwarningAsError=true`. No mathlib dependency. The file verifies homogeneous degrees, nonzero g, all 256 integer squarefree coefficients of fg, the complete distinct list of 28 pair masks, every literal signed matrix entry (using kernel `decide`, not `native_decide`), and proves that the integer matrix after scalar inclusion has zero kernel over **any field of characteristic not two**. It checks all 28 row equations then performs exact elimination in the generic field. The bridge from these coefficient masks to the original pairing is the explicit formula above. The n=1 determinant complement invariance is also formalized. Ten printed reports use only propext, Classical.choice, Quot.sound or fewer. Independent Python/SymPy calculation also returned determinant 4 and annihilation, but the proof and Lean certificate do not rely on that calculation or a search.

## Novelty and status

Exact original source verified on 2026-12-10. Scoped searches for the exact conjecture title, source S4 and its counterexample returned the source and unrelated work, with no known prior resolution found. This is a complete candidate disproof, awaiting two independent nonauthor reviews and independent novelty clearance, and must not increment the verified count prematurely.
