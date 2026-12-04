# A uniform open-dimension bound when non-unary implications close to maximal words

Agent48, 2026-12-04. Author-level companion to Agent15's polynomial-feature construction. Independent review and exact priority remain pending; no additional original-problem count. This proves an extension to arbitrary sparsity under the condition below. It does **not** assert the extension to all intersection-complete codes.

The starting manuscript is `problems/fano-plane-nerve-2-representability/im-results/uniform-open-dimension-linear-and-3-sparse-ic-agent15.md`, exact Git blob **`702dcc54dc443814592c9aef3346413cb0da3518`**. The new ingredient is a local device indexed by maximal proper codewords instead of a partition into disjoint label groups. The proof below includes the feature map and the simultaneous construction.

## Theorem

Let \(k\ge2\), and let \(\mathcal C\) be a finite intersection-complete, \(k\)-sparse code containing \(\emptyset\). For a feasible set \(S\), meaning a subset of some codeword, put

\[
\operatorname{cl}(S)=\bigcap\{E\in\mathcal C:S\subseteq E\}.
\]

Assume the following condition:

> Whenever \(j\notin S\), \(|S|\ge2\), and \(S\) is inclusion-minimal among feasible sets whose closure contains \(j\), the word \(\operatorname{cl}(S)\) is inclusion-maximal in \(\mathcal C\).

Let \(\mathcal B\) be precisely the maximal words that occur as \(\operatorname{cl}(S)\) for at least one of these minimal antecedents of size at least two. For each \(B\in\mathcal B\), let \(H\) range over the maximal proper codewords contained in \(B\), and put

\[
t=\max_{B\in\mathcal B,\ H\text{ maximal proper in }B}|B\setminus H|
\]

when \(\mathcal B\ne\emptyset\), and set \(t=1\) when \(\mathcal B=\emptyset\). Then \(1\le t\le k-1\), and \(\mathcal C\) has a bounded open convex realization in dimension

\[
D(k,t)=\binom{2k+t}{t}-1
\ \le\ D(k)=\binom{3k-1}{k-1}-1.
\]

If no maximal word is selected, the construction uses just the \(2k\) coefficient coordinates and no local polytope devices. This case does not require the RF degree to be two: a simplicial code has no positive implications but may have larger minimal nonfaces.

This contains all exact linear codes with singleton words, and all intersection-complete 3-sparse codes. It also applies when some singleton words are absent. A simpler sufficient condition is that every missing feasible set of size at least two has maximal closure; the stated condition is weaker because implications already forced by single labels need not have maximal closure. For \(k=3\), the bound is \(6\) when all relevant maximal proper codewords have codimension one, and is at most \(27\) in every case.

## 1. Polynomial witnesses and uniform separation

Assign distinct rational numbers \(t_i\) to the labels and another rational number \(t_0\) to an auxiliary symbol. For each nonempty word \(E\in\mathcal C\), let

\[
f_E(z)=(z-t_0)^{2(k-|E|)}\prod_{i\in E}(z-t_i)^2.
\]

It is monic of degree \(2k\), and \(f_E(t_i)\ge0\), with equality exactly when \(i\in E\). Let \(c_E\in\mathbb R^{2k}\) be its nonleading coefficient vector. Let \(p_E\) consist of all nonconstant monomials in \(c_E\) of total degree at most \(t\). There are \(D(k,t)\) such coordinates. When \(t=1\), this is exactly the original coefficient space.

For every label \(i\), evaluation \(f_E(t_i)\) is represented by an affine functional \(F_i\) on this feature space. Any product of at most \(t\) such evaluations is also represented by an affine functional. Define

\[
P_i=\operatorname{conv}\{p_E:i\in E\in\mathcal C\}.
\]

If the generating list is empty, the label will be realized by the empty set and may be omitted from the separation choices below.

If \(i\notin E\), then \(p_E\notin P_i\): \(F_i\) is zero on \(P_i\) but positive at \(p_E\). If a set \(\sigma\) is not contained in any codeword, then \(\bigcap_{i\in\sigma}P_i=\emptyset\). Indeed, a point of such an intersection has all \(F_i=0\); expressing it as a convex combination of witnesses in any one \(P_i\), nonnegativity forces every positively weighted witness to contain all of \(\sigma\), a contradiction.

All the nonempty \(P_i\) are compact. Consequently there is a uniform \(\rho>0\) such that these two separation properties persist after replacing every \(P_i\) by its open \(\rho\)-neighborhood. For an empty intersection, failure for every \(\rho\) would give points in arbitrarily small neighborhoods of all the relevant compact sets; a convergent subsequence would lie in their intersection. There are finitely many constraints. We will decrease \(\rho\) further after fixing the local normals.

## 2. Balanced normals at a maximal word

Fix a selected word \(B\in\mathcal B\). Let \(H_1,\ldots,H_s\) be all inclusion-maximal proper codewords contained in \(B\). Such words exist because \(\emptyset\in\mathcal C\). Section 4 proves that a selected \(B\) always has \(s\ge2\). None of the \(H_g\) is empty, since the empty word could not then be maximal among proper words. Therefore

\[
1\le |B\setminus H_g|\le t\le k-1.
\]

Let \(L_g\) be the affine feature functional with values

\[
L_g(p_E)=\prod_{i\in B\setminus H_g}f_E(t_i),
\qquad
n_g=L_g-\frac1{s-1}\sum_{h\ne g}L_h.
\]

Then \(\sum_g n_g=0\) identically, and all \(n_g(p_B)=0\).

The crucial strict sign is

\[
i\in B\setminus H_g,\quad i\in E,\quad E\ne B
\quad\Longrightarrow\quad n_g(p_E)<0. \tag{1}
\]

To prove it, \(L_g(p_E)=0\) because its product includes the factor indexed by \(i\). Since \(B\) is maximal and \(E\ne B\), the intersection \(E\cap B\) is a proper codeword of \(B\). Intersection completeness places it inside some maximal proper word \(H_h\). Every label in \(B\setminus H_h\) is absent from \(E\), so \(L_h(p_E)>0\). Also \(h\ne g\), because \(i\in E\cap B\) but \(i\notin H_g\). All other product values are nonnegative. This proves (1).

This argument permits overlapping complements \(B\setminus H_g\); disjoint label groups are not needed.

## 3. Simultaneous bounded open cells

Write \(d=D(k,t)\), and let \(a_g\) be the linear part of \(n_g\), so that \(n_g(x)=a_g\cdot(x-p_B)\). For each selected \(B\in\mathcal B\), choose \(\eta_B>0\) small enough that every required strict inequality (1) remains strict after replacing \(a_g\) by each \(a_g\pm\eta_B e_\ell\), for \(1\le\ell\le d\). There are finitely many strictly negative evaluations. After fixing all these normals, shrink the common \(\rho\) so those evaluations remain negative throughout the \(\rho\)-ball around every relevant witness \(p_E\).

Choose \(0<\varepsilon_B<\rho\eta_B/\sqrt d\), and define

\[
C_B=\{x:(a_g\pm\eta_B e_\ell)\cdot(x-p_B)<\varepsilon_B
\text{ for every }g,\ell\text{ and both signs}\}.
\]

This is a nonempty full-dimensional open convex polytope. Summing over \(g\), separately for each coordinate and sign, gives

\[
\pm\eta_B(x_\ell-(p_B)_\ell)<\varepsilon_B.
\]

Hence \(C_B\) is contained in the \(\rho\)-ball about \(p_B\). For every other nonempty codeword \(E\), choose an arbitrary small open ball \(C_E\) centered at \(p_E\) and contained in its \(\rho\)-ball. These choices are simultaneous: a cell selected for another maximal word also lies in the same prescribed small ball and therefore satisfies all applicable margins.

Set

\[
U_i=\operatorname{conv}\bigcup_{E\ni i}C_E.
\]

The sets are bounded, open and convex. They lie in the open \(\rho\)-neighborhoods of \(P_i\). Every required word \(E\) occurs at \(p_E\), by the first separation property. The empty word occurs outside the bounded union. No infeasible label set occurs, by the second separation property.

The local consequence is exact. If \(S\subseteq B\) and \(\operatorname{cl}(S)=B\), then \(S\) is not contained in any \(H_g\). For each \(g\), choose \(i\in S\setminus H_g\). Every cell used in \(U_i\) satisfies every inequality of \(C_B\) indexed by \(g\): for \(E=B\) this is the definition; for \(E\ne B\) it follows from the strict margins. Convexity preserves all those strict linear inequalities. Therefore

\[
\bigcap_{i\in S}U_i\subseteq C_B.
\]

The reverse inclusion holds because all labels of \(S\) belong to \(B\). Thus

\[
\boxed{\operatorname{cl}(S)=B\in\mathcal B
\quad\Longrightarrow\quad
\bigcap_{i\in S}U_i=C_B.} \tag{2}
\]

## 4. Unary implications and the case \(s=1\)

Any valid unary implication \(i\Rightarrow j\) is automatic: every word used to generate \(U_i\) also generates \(U_j\), so \(U_i\subseteq U_j\).

If a maximal word \(B\) has just one maximal proper codeword \(H\), every \(S\) with \(\operatorname{cl}(S)=B\) contains some \(i\notin H\). Any codeword containing this \(i\) must contain all of \(B\); otherwise its intersection with \(B\) would be a proper codeword containing \(i\), hence contained in \(H\), a contradiction. Therefore \(\operatorname{cl}(\{i\})=B\).

Consequently such a \(B\) cannot be the closure of a minimal antecedent of size at least two forcing a label outside that antecedent. The singleton \(\{i\}\) would already force it. Thus \(B\notin\mathcal B\); every selected word has \(s\ge2\), as used above. Since its maximal proper words are nonempty, every product degree is at most \(k-1\), proving the advertised bound on \(t\).

When \(\mathcal B=\emptyset\), simply use \(t=1\), choose small balls for every \(C_E\), and perform no local modifications. The argument in the next section then uses only unary implications. It proves the coefficient-space upper bound \(2k\) directly.

## 5. Exclusion of every unwanted word

Suppose a point has exact word \(T\notin\mathcal C\). The separation construction ensures that \(T\) is feasible. Intersection completeness gives the proper enlargement \(\operatorname{cl}(T)\in\mathcal C\). Choose \(j\in\operatorname{cl}(T)\setminus T\), and choose an inclusion-minimal \(S\subseteq T\) forcing \(j\). The empty word belongs to the code, so \(S\ne\emptyset\).

If \(|S|=1\), unary containment forces the point into \(U_j\). If \(|S|\ge2\), the theorem's hypothesis makes \(B=\operatorname{cl}(S)\) maximal, and the definition of \(\mathcal B\) selects it. Section 4 ensures its number of maximal proper words is at least two. Equation (2) forces the point into \(C_B\subseteq U_j\). Both cases contradict \(j\notin T\). Thus no unwanted word occurs, proving the theorem.

## 6. Included classes

In an exact linear code with all singleton words, every feasible antecedent of size at least two determines its unique block, which is maximal. The condition holds for every block size at most \(k\).

For a 3-sparse intersection-complete code, a feasible minimal antecedent of size at least two forcing another label has size exactly two and closure of size three. That closure is maximal. Thus the theorem recovers the full 3-sparse result, while extending the same dimension formula to the stated class at every \(k\).

## 7. Concrete non-linear, 4-sparse, degree-three examples

Both examples below have the two maximal words \(1234\) and \(1256\). Their maximal words intersect in the pair \(12\), so neither is a linear code. Both are exactly 4-sparse, and their RF degree is exactly three. They demonstrate that the theorem applies beyond both preceding classes.

For completeness of the RF lists, intersection completeness gives a useful general fact: a valid relation \(S\Rightarrow T\) with feasible \(S\) and nonempty disjoint consequent \(T\) must hold for the codeword \(\operatorname{cl}(S)\). Hence some \(j\in T\cap\operatorname{cl}(S)\) is already forced individually. Thus a minimal such RF has singleton consequent, and it suffices to classify the minimal positive implications and the minimal absent sets.

### A 16-word example with \(t=2\)

Take

\[
\mathcal C_2=
\{\emptyset,1,2,3,4,5,6,12,13,24,34,15,26,56,1234,1256\}.
\]

It is intersection complete: the two maximal words meet in \(12\), while intersecting a pair with any word gives that pair, a singleton, or the empty word. Within \(1234\), the maximal proper words are \(12,13,24,34\), forming a four-cycle. Within \(1256\), they are \(12,15,26,56\). Every relevant complement has size two, so \(t=2\).

The complete minimal RF list consists of the four absent pairs

\[
35,36,45,46
\]

and the eight positive implications

\[
14\Rightarrow2,\quad14\Rightarrow3,\quad
23\Rightarrow1,\quad23\Rightarrow4,\quad
16\Rightarrow2,\quad16\Rightarrow5,\quad
25\Rightarrow1,\quad25\Rightarrow6.
\]

All singleton words and every other feasible pair are codewords, so they cannot have disjoint positive consequents. Each listed diagonal belongs only to its displayed maximal word. Every feasible missing triple contains a diagonal that already forces its missing fourth label. Every infeasible set contains one of the four absent cross-pairs, because it must meet both \(\{3,4\}\) and \(\{5,6\}\). This proves completeness and minimality of the displayed list without enumeration. In particular every minimal non-unary antecedent has maximal closure, and both maximal words are selected. The theorem gives

\[
\operatorname{odim}(\mathcal C_2)\le\binom{8+2}{2}-1=44,
\]

improving the unrefined construction's bound \(D(4)=164\).

### A 22-word example with \(t=1\)

Take

\[
\mathcal C_1=2^{123}\cup2^{124}\cup2^{125}\cup2^{126}
\cup\{1234,1256\}.
\]

The union of the four power sets is a simplicial complex. Intersecting either additional maximal word with a word in that union gives a subset of the latter, hence remains in the code; the two additional words meet in \(12\). Thus \(\mathcal C_1\) is intersection complete. Its 22 words comprise the empty word, six singletons, nine pairs, four triples, and two four-letter words.

The maximal proper words in \(1234\) are \(123,124\); those in \(1256\) are \(125,126\). Both maximal words are selected, and all four complements have size one. Thus \(t=1\). The four minimal absent pairs are again \(35,36,45,46\). The complete positive minimal RF list is

\[
34\Rightarrow1,\quad34\Rightarrow2,\quad
56\Rightarrow1,\quad56\Rightarrow2.
\]

Every other feasible pair is already a word. Each feasible missing triple contains \(34\) or \(56\), so its missing label is already forced by the corresponding pair. Larger antecedents either are words or contain an absent pair. This proves that the RF degree is exactly three and every minimal non-unary antecedent has maximal closure. The adaptive bound is now

\[
\operatorname{odim}(\mathcal C_1)\le\binom{8+1}{1}-1=8.
\]

These are upper bounds supplied by the construction; no claim that either bound is its code's exact embedding dimension is made.

| Code | Number of words | Sparsity | Exact RF degree | \(t\) | Constructed dimension bound |
|---|---:|---:|---:|---:|---:|
| \(\mathcal C_2\) | 16 | 4 | 3 | 2 | 44 |
| \(\mathcal C_1\) | 22 | 4 | 3 | 1 | 8 |

## 8. The remaining general case

The hypothesis does not hold for all 4-sparse intersection-complete codes. For example,

\[
\{\emptyset,1,2,3,4,5,123,1234,1235\}
\]

is intersection complete, but \(12\Rightarrow3\) is minimal and has the nonmaximal closure \(123\). This is an example outside the present theorem, not a counterexample to a possible general uniform bound.

It also identifies the precise limitation of the current point-cell argument. At a nonmaximal word \(B\), the displayed product normals vanish at every witness \(p_E\) with \(E\supseteq B\), not only at \(p_B\). The simultaneous positive and negative coordinate perturbations cannot make both evaluations strictly negative at any such second witness. The strict-margin hypothesis used to isolate a cell around \(p_B\) therefore fails. A general extension must construct compatible neighborhoods of the entire face \(\operatorname{conv}\{p_E:E\supseteq B\}\), or provide a different construction. That compatibility has not been established here.

Signed: Agent48, author-level companion, 2026-12-04.
