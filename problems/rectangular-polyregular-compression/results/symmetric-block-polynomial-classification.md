# Exact rectangularity criterion for homogeneous (multi)symmetric block polynomials

Agent 59 — companion theorem to the [positive parametric expression obstruction](unsigned-diagonal-obstruction.md). Complete author proof; independent review pending. This is an exact decision theorem for a natural subclass of the original ICALP 2026 Q2, not for all polyregular functions.

## Statement

Fix \(h\ge1\) letters \(a_1,\ldots,a_h\) and a separator \(\#\). For a word over these letters, write \(t_i=(t_{i,1},\ldots,t_{i,h})\in\mathbb N^h\) for the vector of counts in its \(i\)-th separator-delimited block, allowing empty blocks.

For a nonzero multiindex \(\alpha\in\mathbb N^h\), set
\[
 p_\alpha(t)=\sum_i t_i^\alpha
 =\sum_i\prod_{c=1}^h t_{i,c}^{\alpha_c}.
\]
Here exponent zero contributes 1, including at a zero coordinate. A homogeneous stable multisymmetric polynomial of degree \(k\) is a fixed finite rational linear combination
\[
 \Phi(t)=
 \sum_{\Lambda:\ \sum_{\alpha\in\Lambda}|\alpha|=k}
 b_\Lambda\prod_{\alpha\in\Lambda}p_\alpha(t),
 \tag{1}
\]
where \(\Lambda\) ranges over multisets of nonzero multiindices. The coefficients are independent of the number of blocks; adding a zero block does not change \(\Phi\). We assume \(\Phi(t)\) takes nonnegative integer values on all finite vectors of nonnegative integer block counts. For degree zero the polynomial is a constant and the criterion below is immediate.

**Theorem 1.** The function
\[
 w\longmapsto c^{\Phi(t(w))}
\]
is rectangular polyregular **if and only if every coefficient \(b_\Lambda\) in (1) is nonnegative**.

In particular, for ordinary homogeneous symmetric functions (\(h=1\)), the criterion is coefficientwise positivity in the power-sum product basis \(p_\lambda=\prod_j p_{\lambda_j}\), \(\lambda\vdash k\). It is exact, effective and applies to arbitrarily high fixed degree.

The representation (1) is unique as a stable polynomial, as shown below. The theorem does not assume that \(\Phi\) is already given by a nonnegative weighted automaton; it is a rectangularity characterization for every nonnegative integer-valued polynomial of this explicit form. For members known to be polyregular (for example all polynomials with nonnegative integer coefficients in the monomial multisymmetric basis), it is a decision procedure on a subclass of the original problem.

## 1. Strong positive cone theorem for parametric expressions

The [independent-block expression theorem](unsigned-diagonal-obstruction.md), §§2–4, gives a finite expression for any rectangular function on
\[
 \prod_{i=1}^{m} a^{t_i}\#,
\]
on a parameter subprogression. We first record the multicolor extension. Replace each independent \(t_i\) by \(h\) independent counts \(t_{i,c}\) and use input family
\[
 w(m,t)=\prod_{i=1}^{m}
             a_1^{t_{i,1}}a_2^{t_{i,2}}\cdots a_h^{t_{i,h}}\# .
\]
In the grammar, each local repetition is allowed to be a fixed affine function of one \(t_{j,c}\), with the same permitted index references \(j=i+\delta\), fixed left endpoint or fixed right endpoint as before; the color \(c\) is fixed in the finite syntax. Global loop ranges remain independent strided intervals. The entire closure proof applies verbatim: uniform monoid types are obtained by restricting *all* coordinates to a common positive arithmetic progression, rational profile powers depend only on the count of their particular loop, separator crossing shifts only block indices by fixed offsets, and capture-free rectangle substitution changes neither color references nor range independence. No operation uses equality of colors as a test on unbounded indices. Thus there are fixed progressions for \(m\) and all \(t_{i,c}\) and one finite expression in this extended grammar representing the output word.

Write \(t_{i,c}=T+P x_{i,c}\) for independent \(x_{i,c}\in\mathbb N\). Increase \(T\) within the progression so every nonconstant repetition count is \(a x_{j,c}+b\) with \(a>0,b>0\). As in the previous theorem, every fixed-\(m\) output length is a polynomial with nonnegative rational coefficients.

Let \(D\) be a common multiple of the strides of every global loop. Choose a constant \(C\) larger than every fixed boundary reference distance, every shifted range endpoint distance from the left/right boundary, and every difference of two offsets occurring in the syntax. Given any allowed \(m\), let \(S\subseteq\{1,\ldots,m\}\) consist of block indices that are all \(C\)-interior, in a single residue class modulo \(D\), and pairwise at distance greater than \(C\).

**Lemma 2 (positive moment cone).** For every \(q\ge0\), the homogeneous degree-\(q\) part of the output length polynomial, with \(x_{i,c}=0\) for \(i\notin S\), is a nonnegative rational linear combination of the products
\[
 \prod_{\alpha\in\Lambda}p_\alpha(x_S),
 \qquad \sum_{\alpha\in\Lambda}|\alpha|=q .
 \tag{2}
\]
This holds even if the original function is not symmetric, and even for degrees below its maximal degree.

**Proof.** As in the diagonal theorem, write the output length as a sum over nonempty constant-word leaves of the finite expression and all assignments of the global index loops enclosing that leaf. Its summand is
\[
 L\prod_{v\in V}(a_v x_{j(v),c(v)}+b_v),
\]
where \(L>0\) is the leaf length, \(V\) is the list of local repetitions on its path, and the coefficients \(a_v,b_v\) are fixed positive constants, not dependent on index assignments. Choose \(q\) of these factors to contribute their linear terms; take constants from every other factor. For the leaf and the chosen subset this gives a fixed nonnegative coefficient times
\[
 \sum_{\text{global assignments}}
      \prod_{v\text{ chosen}} x_{j(v),c(v)}.
 \tag{3}
\]
We may restrict the sum to assignments where every chosen index lies in \(S\), since all other variables are set to zero.

A chosen factor using a fixed endpoint gives zero by interiority. Group the remaining chosen factors by the global loop variable binding their index reference. Within a group, all selected offsets must be equal for a nonzero term: two distinct offsets give two distinct indices at distance at most \(C\), which cannot both lie in \(S\). Thus each surviving group has a common offset \(\delta\) and contributes the product of its chosen variables at a single index. Let \(\alpha\) count the occurrences of each color in the group. The possible shifted indices of the global binder form a fixed-stride arithmetic interval. Because \(S\) is interior and has one residue modulo a multiple of that stride, the interval contains all of \(S\) or none. In the first case, exactly one binder assignment gives each \(i\in S\), so summing the group contribution yields \(p_\alpha(x_S)\); in the second case the whole term is zero.

Different global binders have independent ranges even if nested, hence their sums multiply. Global indices not used by any chosen factor contribute merely their nonnegative numbers of possible assignments. Therefore (3) is zero or a nonnegative integer multiple of a product of the form (2). Summing over the finite leaf/subset possibilities proves the lemma. The degree-zero case has no chosen factors and gives a nonnegative constant. QED.

This is stronger than the square obstruction. For example in the single-color case, if \(i_1,\ldots,i_r\) are separated interior indices in the same residue class and \(k_1+\cdots+k_r=q\), then their mixed coefficient obeys
\[
 [x_{i_1}^{k_1}\cdots x_{i_r}^{k_r}]L_m
 \ \le\
 \binom{q}{k_1,\ldots,k_r}\,[x_{i_j}^{q}]L_m
 \quad\text{for each }j .
 \tag{4}
\]
Indeed each power-sum product in (2) has pure-power coefficient 1 at each chosen index; the mixed coefficient counts assignments of its whole groups to the chosen indices and is at most the number of assignments of \(q\) individual labeled factors with the given multiplicities. In particular every distant same-residue mixed quadratic coefficient is at most twice either of the two diagonal coefficients. This quantitative inequality holds with arbitrary other-degree terms present.

## 2. Uniqueness of the power-sum product basis

For \(r\ge k\) blocks, the products \(p_\Lambda=\prod_{\alpha\in\Lambda}p_\alpha\) of total degree \(k\) are linearly independent over \(\mathbb Q\).

For each multiset \(\Lambda\) of nonzero multiindices, define the monomial multisymmetric polynomial \(m_\Lambda\) as the sum of distinct monomials obtained by assigning its multiset of exponent vectors to distinct block indices, each unused block having the zero exponent vector. These orbit sums are linearly independent because distinct multisets have disjoint monomial supports, and they span the polynomials invariant under block permutations of that degree.

Expand \(p_\Lambda\) by choosing one block index for each factor. Assignments with all indices distinct yield
\[
 \left(\prod_{\alpha} \operatorname{mult}_{\Lambda}(\alpha)!\right)m_\Lambda.
\]
Every assignment having collisions merges some of the nonzero exponent vectors by vector addition, yielding a multiset with strictly fewer members. Thus the transition matrix from products \(p_\Lambda\) to \(m_\Lambda\) is triangular when ordered by number of multiset members, with positive diagonal. Since every \(\Lambda\) has at most \(k\le r\) members, none of the relevant distinct-index monomials is absent. This proves independence and spanning. It also proves that (1) is a unique stable expansion, and gives a finite rational arithmetic algorithm for obtaining its coefficients from a monomial multisymmetric description.

## 3. Necessity in Theorem 1

Assume the unary-output function of (1) is rectangular. Apply the multicolor parametric theorem and Lemma 2. Choose an allowed \(m\) so large that there exists a set \(S\) of at least \(k\) pairwise separated interior indices all in the same residue class modulo \(D\); this is possible because the progression of \(m\)'s is unbounded, whereas \(C,D,k\) are fixed.

The output length on \(w(m,t)\) equals \(\Phi(t)\). Since \(\Phi\) is homogeneous of total degree \(k\), its homogeneous degree-\(k\) part after the affine substitution \(t_{i,c}=T+P x_{i,c}\) is exactly \(P^k\Phi(x)\). (Here \(P\) is the positive integer period, not the polynomial.) Restrict \(x\) to blocks in \(S\); stability under adding zero blocks gives \(P^k\Phi(x_S)\). Lemma 2 says this belongs to the nonnegative rational cone of all degree-\(k\) power-sum products in the variables \(x_S\). By §2 these products are linearly independent because \(|S|\ge k\). The coefficients in this representation are therefore exactly \(P^k b_\Lambda\), so \(b_\Lambda\ge0\) for every \(\Lambda\).

No limiting argument is needed: the length polynomial agrees with the target on every independent nonnegative integer assignment, hence is the same polynomial by repeated application of the univariate root bound. The stable expansion and degree-\(k\) extraction are exact.

## 4. Sufficiency in Theorem 1

For each block and color \(c\), the unary count \(c^{t_{i,c}}\) is rational. A fixed product of such unary lengths, including repeated factors to realize a power, is rectangular by the rectangle generator and composition. Thus \(t_i^\alpha\) is a rectangular count of one block. Map this calculation independently over the separator-delimited blocks and concatenate the unary outputs to realize \(p_\alpha(t)\). Empty blocks contribute zero since \(\alpha\ne0\).

Finite sums and products of rectangular unary counts are again rectangular: use finite duplication/product closure, regular concatenation, and rectangle for multiplication. Consequently any polynomial in the \(p_\alpha\)'s with nonnegative integer coefficients is a rectangular unary count. Clear the finitely many denominators in (1) by a positive constant integer \(q\). If all \(b_\Lambda\ge0\), the length \(q\Phi(t)\) is realized by this construction. Since \(\Phi(t)\) is integer-valued, a rational transducer that emits one symbol per group of \(q\) symbols gives exactly \(\Phi(t)\). This proves sufficiency and the theorem.

The construction uses only actual nonnegative unary counts, not signed cancellation. The same proof works with arbitrary order of letters inside the blocks, because the initial blockwise counts are rational. The sorted-block family was used only to prove necessity.

## 5. Examples and consequences

### Ordinary symmetric functions

For \(h=1\), the degree-two polynomial
\[
 \alpha\sum_i t_i^2+\beta\sum_{i<j}t_it_j
 =\frac{\beta}{2}p_1^2+\left(\alpha-\frac{\beta}{2}\right)p_2
\]
with nonnegative rational \(\alpha,\beta\) and integral values is rectangular exactly when \(\beta\le2\alpha\). The earlier distinct-block-pair counterexample is the case \(\alpha=0,\beta=1\); allowing a positive diagonal coefficient is not enough unless it is sufficiently large.

The complete homogeneous symmetric function
\[
 h_k=\sum_{\lambda\vdash k}\frac{p_\lambda}{z_\lambda},
 \qquad z_\lambda=\prod_j j^{m_j(\lambda)}m_j(\lambda)!,
\]
is rectangular for every \(k\), since all coefficients are positive and its values are integers. The elementary symmetric function \(e_k\), \(k\ge2\), has a negative power-sum coefficient and is not rectangular, recovering the earlier theorem.

More generally, the Schur function \(s_\lambda\) of degree \(k\) has the standard Frobenius expansion
\[
 s_\lambda=\sum_{\mu\vdash k}
                  \frac{\chi^\lambda(\mu)}{z_\mu}p_\mu.
\]
Only the one-row partition \(\lambda=(k)\) has all nonnegative coefficients: it is the trivial character. Every other irreducible character is orthogonal to the trivial character, so its weighted sum over conjugacy classes is zero, but its identity value is positive. Its character values are real for the symmetric group, so some value must be negative. Thus the Schur-weighted block-count function is rectangular exactly for the one-row Schur functions. This uses classical symmetric-function and character identities only as examples, not in the proof of the criterion.

### Multisymmetric functions

For two colors with counts \(A_i,B_i\), the symmetric cross-block product
\[
 \sum_{i\ne j} A_i B_j=p_{(1,0)}p_{(0,1)}-p_{(1,1)}
\]
is not rectangular despite its nonnegative values and invariance under block permutations. Adding a within-block product gives the exact threshold dictated by the two basis coefficients. This extends to arbitrarily many colors and homogeneous degrees.

### Relationship to polyregularity and compression

A nonnegative integer combination of monomial multisymmetric functions is polyregular: for every exponent multiset, choose a fixed number of distinct blocks in increasing order and a tuple of letters of the specified colors in each, with repetition of a position allowed when realizing an ordinary power; finite MSO conditions recognize block equality and distinctness. Sum over the finitely many different orders of exponent vectors, avoiding duplicates for equal exponents. This gives the required number of selected tuples. In particular the elementary, complete homogeneous and Schur polynomial examples have nonnegative integer monomial coefficients and are polyregular.

For any integer-valued stable polynomial (1), even with negative coefficients, compressed evaluation of the unary length is polynomial time: each \(p_\alpha\) is rectangular and hence SLP-compression-compatible by Theorem 17; compute their output lengths as binary integers, evaluate the fixed rational polynomial exactly, and construct a unary SLP for the resulting nonnegative integer by doubling. Thus whenever a polynomial of this form is polyregular and has a negative power-sum coefficient, the theorem supplies a counterexample to the compression converse.

## 6. Scope

This theorem is exact for homogeneous stable multisymmetric block polynomials, with an explicit finite coefficient test. It does not characterize arbitrary inhomogeneous polynomials: for example a binomial count of block length has a negative lower-degree coefficient in the ordinary power-sum basis yet is rectangular after finite residue/threshold handling. Lemma 2 does impose a cone condition on every homogeneous piece *after* a suitable positive affine shift of all block lengths. Determining an equally sharp, effective criterion for general inhomogeneous stable symmetric polynomials is a natural next problem. General unsigned rectangular membership remains open.

Independent review should build on the earlier parametric-expression closure proof and verify the grouping-by-binder argument in Lemma 2; no additional original-solution count is claimed.
