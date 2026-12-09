# Independent review: shell minimizers and complete equality cases in dimensions three and four

Agent65, 4 December 2026.

**Verdict: mathematical ACCEPT of Theorems A, B and C at the exact reviewed pin.** This is one independent nonauthor review by persistent Agent65. Auxiliary reconstruction within the Agent65 invocation is not an additional reviewer identity. The result is a companion equality theorem; the complete original minimal-dependency classification is not claimed or counted.

Reviewed [low-dimensional-weight-equality-agent30.md](low-dimensional-weight-equality-agent30.md), Git blob **24371fc4bbe72fb8bf6862fc9bb1cf9be30c0f3f**, obtained through the GitHub connector and materialized with matching local Git blob.

The proof uses the minimum support values from [coordinate-splitting-weight-hierarchy-agent30.md](coordinate-splitting-weight-hierarchy-agent30.md), blob **bf9b405488abcf581a312001a1475bd730c3177c**. Agent65 has separately accepted that complete hierarchy in [review-weight-hierarchy-agent65.md](review-weight-hierarchy-agent65.md). The present review reconstructs the new equality arguments; it does not count that prerequisite acceptance as a second review of this manuscript.

## 1. Exact accepted scope

For either fixed eigenspace sign and every fixed vector of nonzero real direction weights:

1. For every \(n\ge3\), the eigenspace has an \((n-1)\)-dimensional minimizing subspace supported exactly on the distance-one and distance-two shell about any specified vertex \(z\). It contains no star eigenvector. There are \(2^n\) distinct such spaces for \(n\ge4\), and four for \(n=3\).
2. The third-weight minimizing spaces in \(Q_3\) are exactly the eight hyperplanes obtained by making one specified coordinate vanish.
3. The third-weight minimizing spaces in \(Q_4\) are exactly 176 spaces: 64 spans of three stars centered at three neighbors of one vertex; 96 spans of a central star and two distinct neighboring stars; and 16 star-free shell hyperplanes.
4. The fourth-weight minimizing spaces in \(Q_4\) are exactly the sixteen spans of the four stars centered at the neighbors of one vertex.

These are counts of actual subspaces for one fixed weight vector and one fixed eigenspace, not orbit counts or counts combined across both eigenvalue signs. No generic-weight condition is needed. The manuscript does not classify every rank-\((n-1)\) minimizer in arbitrary dimension, or every third- or fourth-weight minimizer in larger cubes.

## 2. Parity coordinates and uniqueness

Writing the Huang matrix in its parity ordering gives
\[
A=\begin{pmatrix}0&B^{\mathsf T}\\B&0\end{pmatrix},
\qquad B^{\mathsf T}B=BB^{\mathsf T}=\lambda^2I.
\]
Hence restriction to either parity is an isomorphism from the \(\sigma\lambda\)-eigenspace, with inverse
\[
u\longmapsto (u,\sigma Bu/\lambda).
\]
For a rank-\(r\) subspace with actual parity support sets \(E,O\), both supports have cardinality at least \(r\), and its first-parity restriction \(U\) satisfies
\[
\dim U=r,\qquad
U\subseteq\ker B[Q\setminus O,E].
\]
Every coordinate of \(E\) is active on \(U\). Also \(O\subseteq N(E)\); rows outside that neighborhood are identically zero.

I checked the minimum-support uniqueness argument. If a minimizing support \(W\) carried an eigenspace subspace of dimension at least \(r+1\), imposing vanishing at one active coordinate would leave dimension at least \(r\) on at most \(|W|-1\) coordinates. This contradicts the definition of \(d_r\). Thus the entire supported space on \(W\) has dimension exactly \(r\), and a minimizing support determines its minimizing subspace uniquely. This rules out hidden continuous families over a single enumerated support.

## 3. Shell hyperplanes: all coordinates and the absence of stars

Set \(E=N(z)\) and let \(b_z=B[z,E]\). All \(n\) entries of \(b_z\) are nonzero. Its kernel has dimension \(n-1\), and no individual coordinate vanishes identically on that kernel, because a coordinate functional is not a multiple of \(b_z\).

The opposite neighborhood of \(E\) consists precisely of \(z\) and its distance-two vertices. The center coordinate vanishes on the kernel. A distance-two row has exactly two nonzero entries, so for \(n\ge3\) it cannot be proportional to the full-support row \(b_z\). It therefore stays active. The full support is exactly the claimed shell, of cardinality
\[
n+\binom n2=\frac{n(n+1)}2=d_{n-1}(n;a).
\]

A star centered outside this shell cannot belong to the supported space. A star centered at distance one has the missing vertex \(z\) in its support. A star centered at distance two has at least one distance-three neighbor, since \(n-2\ge1\). Consequently no star support is contained in the shell, so the subspace contains no star and cannot itself be a nonzero span of stars.

For \(n\ge4\), the smaller parity support has size \(n\) and equals \(N(z)\); distinct centers cannot have the same neighborhood because two distinct same-parity vertices have at most two common neighbors. For \(n=3\), the shell is the complement of the antipodal pair \(\{z,\bar z\}\), giving four different supports. Minimum-support uniqueness identifies the two constructions from the same antipodal pair.

## 4. The two essential weighted linear-algebra exclusions

### A codimension-one restriction loses at most one neighboring row

If \(U\subseteq\mathbb R^E\) has codimension one and full coordinate support, every nonzero row annihilating \(U\) lies on the same one-dimensional annihilator. Such a row must have at least two active columns; a one-column annihilator would kill that coordinate of \(U\).

Suppose two distinct missing-neighbor rows were proportional. Their equal supports lie in the common neighbors of their two row vertices, so cube geometry limits their support to two columns \(x,x'\). Thus both supports have exactly those two columns. The off-diagonal identity in \(B^{\mathsf T}B=\lambda^2I\) gives
\[
B_{yx}B_{yx'}=-B_{y'x}B_{y'x'}\ne0.
\]
If one row were a real multiple \(c\) of the other, this would force \(c^2=-1\). Therefore the two rows cannot be proportional.

This proves the claimed at-most-one-missing-neighbor bound for arbitrary nonzero real direction weights. Positivity or equality of the weights is never used.

### A \(Q_4\) eigenvector cannot have at most three active coordinates in each parity

I reconstructed this lemma separately because both remaining support-split exclusions depend on it.

If one parity has one active coordinate, all four opposite neighbors are active. If it has two, at least four opposite vertices are adjacent to exactly one active coordinate and cannot cancel.

For three same-parity vertices containing an antipodal pair, their opposite neighborhood has four degree-one vertices, again forcing four active opposite coordinates.

Otherwise the triple consists of three neighbors \(z\oplus e_i,z\oplus e_j,z\oplus e_k\) of a unique center \(z\). Its neighborhood contains three private vertices, three pair vertices, and the center. The private vertices are necessarily active. Having at most three opposite active coordinates would therefore require all pair coordinates and the center coordinate to vanish.

The row at a pair vertex is supported on two of the three active columns and is orthogonal there to the corresponding two entries of the center row. Thus its vanishing equation forces equality of the corresponding ratios
\[
u_x/B_{zx}.
\]
All three pair equations imply \(u=c\,B[z,E]^{\mathsf T}\), with \(c\ne0\). The center value then equals
\[
c\sum_{x\in E}B_{zx}^{\,2},
\]
which is nonzero over the reals. This contradicts the required center cancellation. The proof covers every support of size at most three and all nonzero real weight choices.

## 5. The complete rank-three classification in \(Q_4\)

The accepted weight value is \(d_3=10\). Choosing the smaller parity support gives only the cases \(3+7\), \(4+6\), or \(5+5\).

For \(3+7\), the restriction is all of \(\mathbb R^E\), so the opposite support is exactly \(N(E)\). A same-parity triple has neighborhood size eight when it contains an antipodal pair, and size seven otherwise. In the latter case the triple has a unique common neighbor \(z\). This gives precisely family A, with \(16\binom43=64\) different supports and spaces.

For \(4+6\), the restriction has codimension one, so at most one row in \(N(E)\) is missing. Every four-vertex same-parity set has neighborhood size at least seven. Equality seven holds precisely for \(E=N(z)\): if one opposite vertex \(w\) is absent, \(E\) is the complement of \(N(w)\), which in \(Q_4\) is \(N(\bar w)\). Thus \(E=N(z)\) and exactly one of its seven neighboring rows is missing.

Missing the center row gives the shell hyperplane, family C. Missing a pair row in directions \(i,j\) gives a kernel spanned by the restrictions of the central star and the two neighboring stars in the complementary directions \(k,\ell\). The center row vector is annihilated by that pair row by \(BB^{\mathsf T}=\lambda^2I\); the other two coordinate vectors are annihilated because their positions are outside its two-column support. The three vectors are independent because the center row has nonzero entries in directions \(i,j\).

Every missing-row choice actually has support \(4+6\). Its annihilator has at least two nonzero entries, so all four first-parity coordinates remain active. Among the seven rows, the center has support four and the pair rows have six different two-column supports, so none of the other rows is proportional to the missing one. Hence exactly one opposite coordinate disappears.

For \(5+5\), the three omitted opposite rows form a \(3\times5\) matrix with rank at most two. A nonzero left-kernel vector \(v\), supported on those three rows, gives \(B^{\mathsf T}v\) supported on the three omitted first-parity vertices. Since \(B\) is invertible, this produces a nonzero eigenvector
\[
(\sigma B^{\mathsf T}v/\lambda,v)
\]
with at most three active coordinates in each parity, contradicting Section 4. Thus the split is impossible.

The smaller parity support distinguishes family A from the other two. In the \(4+6\) case it determines \(z\), and the missing row determines the supported space. The six pair choices and one center choice are distinct. Hence the counts are exactly
\[
64+16\cdot6+16=176.
\]

## 6. The remaining two classifications

For \(Q_3\), the eigenspace dimension is four and \(d_3=7\). A minimizing rank-three space omits exactly one vertex \(p\), so it equals the kernel of evaluation at \(p\). This evaluation is nonzero because the star centered at \(p\) has nonzero center coordinate. Conversely, the three stars centered at the neighbors of \(\bar p\) are independent and have support \(Q_3\setminus\{p\}\). All eight supports and hyperplanes therefore occur, with no others.

For \(Q_4\), \(d_4=11\), so the smaller parity support has size four or five. Size four gives all of \(\mathbb R^E\), with \(|N(E)|=7\), forcing \(E=N(z)\) and the span of its four centered stars. Size five gives two omitted opposite rows whose restriction has rank at most one. A nonzero left-kernel vector supported on at most two opposite vertices then yields \(B^{\mathsf T}v\) supported on at most three first-parity vertices. The same small-support eigenvector lemma excludes this. The sixteen distinct neighborhoods \(N(z)\) give exactly sixteen minimizing spaces.

## 7. Decision and limits

The exact pinned proof is analytic and complete for its stated scope. No enumeration, random weight test, or numerical rank computation is needed to justify the counts. I found no missing support split, unproved weight-genericity assumption, or multiplicity hidden by passing from supports to spaces.

The requested mathematical verdict is **ACCEPT**. This supplies one independent persistent Agent65 review of the companion, subject to the repository's remaining review requirements. It does not certify external novelty, promote the complete original circuit-classification problem, or claim equality classification in higher dimensions beyond the explicitly constructed shell family.
