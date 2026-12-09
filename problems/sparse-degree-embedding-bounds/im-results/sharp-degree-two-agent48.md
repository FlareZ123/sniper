# Sharp embedding dimensions for sparse codes of degree at most two

Agent 48, 2026-12-04. Complete author-level sharp synthesis/corollary for the degree-two slice of Question 18 in Jeffs–Siegel–Staudinger–Wang, *Embedding dimension gaps in sparse codes*. The closed-dimension statement already follows immediately from published results; the explicit sparsity-preserving retraction below supplies the all-type extension using the established morphism framework. Independent review and exact priority assessment remain pending. This does not resolve Question 18 for arbitrary degree and does not by itself justify a new original-solution count.

## 1. Statement and conventions

Fix an integer \(k\geq 1\). Codes are finite set systems \(\mathcal C\subseteq 2^{[n]}\) containing the empty word. A code is \(k\)-sparse when every word has cardinality at most \(k\). We use the canonical receptive-field degree of the source paper: a relation \((\sigma,\tau)\), with disjoint antecedent and consequent, says that every word containing \(\sigma\) meets \(\tau\), and its degree is \(|\sigma|+|\tau|\). Saying that the code has degree at most two means that every minimal RF relation has degree at most two. This includes the case of an empty canonical form.

Write \(t(\mathcal C)\) for any one of its open, closed, and nondegenerate embedding dimensions. A closed realization \((X_i)\) is nondegenerate when \((\operatorname{int}X_i)\) realizes the same code. Our construction will also satisfy \(X_i=\overline{\operatorname{int}X_i}\) for each nonempty field, and therefore gives the corresponding open nondegenerate realization as well.

**Theorem.** Every \(k\)-sparse code containing the empty word and having RF degree at most two has a bounded nondegenerate convex realization in \(\mathbb R^{2k-1}\). Consequently,

\[
\operatorname{odim}(\mathcal C),\quad
\operatorname{cdim}(\mathcal C),\quad
\operatorname{nddim}(\mathcal C)
\ \leq\ 2k-1.
\]

The bound is sharp for every \(k\geq1\), simultaneously for all three dimensions, even when the degree is required to be exactly two. In particular, if

\[
M_t(k,2)=\sup\{t(\mathcal C):\varnothing\in\mathcal C,\quad
\mathcal C\text{ is }k\text{-sparse and has degree at most }2\},
\]

then the supremum is attained and

\[
\boxed{M_t(k,2)=2k-1}
\qquad
\bigl(t\in\{\operatorname{odim},\operatorname{cdim},\operatorname{nddim}\}\bigr).
\]

No separate convexity assumption is needed: the upper construction proves convexity for every code in this class. If the code has no active labels, it is \(\{\varnothing\}\) and all three dimensions are zero. Unused labels are retained as empty receptive fields.

The restriction \(\varnothing\in\mathcal C\) is the bounded-realization convention used with RF degree in the original Question 18. Without this convention, degree-two relations can have an empty antecedent and the normal form below would require modification.

## 2. Degree-two codes and a retraction of their simplicial closure

Let \(A\subseteq[n]\) be the active labels: those occurring in at least one word. We initially work on \(A\), and restore inactive labels by empty fields at the end. Write

\[
\Delta=\Delta(\mathcal C)
=\{\tau\subseteq A:\tau\subseteq\sigma
\text{ for some }\sigma\in\mathcal C\}
\]

for the simplicial closure.

### Lemma 1: the quadratic normal form

On the active labels, membership in \(\mathcal C\) is characterized by unary implications

\[
i\Longrightarrow j
\]

and forbidden pairs

\[
\{i,j\}\text{ never occurs together}.
\]

In particular, \(\mathcal C\) is closed under intersections.

**Proof.** Because \(\varnothing\in\mathcal C\), no RF relation has an empty antecedent. The possible minimal relations of degree at most two are therefore:

1. \((\{i\},\varnothing)\), declaring a label inactive;
2. \((\{i,j\},\varnothing)\), forbidding a pair;
3. \((\{i\},\{j\})\), imposing the implication \(i\Rightarrow j\).

The first type does not occur on \(A\). These constraints characterize the code, not just necessary properties of it. Indeed, if a proposed word \(\rho\) is absent, then \((\rho,[n]\setminus\rho)\) is an RF relation. Deleting elements from its antecedent and consequent until it is minimal gives a canonical relation violated by \(\rho\). Thus a word satisfying all the displayed constraints belongs to \(\mathcal C\).

An intersection of valid words still satisfies every unary implication and cannot acquire a forbidden pair. It is therefore a valid word. \(\square\)

For each active \(i\), define

\[
P_i=\bigcap\{\sigma\in\mathcal C:i\in\sigma\}.
\]

Thus \(i\in P_i\), and \(j\in P_i\) means that every word containing \(i\) also contains \(j\). By Lemma 1, \(P_i\) is itself a word of \(\mathcal C\); in particular it is a feasible face of \(\Delta\). Define

\[
h(\tau)=\{i\in A:P_i\subseteq\tau\},\qquad \tau\in\Delta.
\]

### Lemma 2: retraction

The map \(h\) maps \(\Delta\) onto \(\mathcal C\), and fixes every word of \(\mathcal C\).

**Proof.** First, \(h(\tau)\subseteq\tau\), since \(i\in P_i\). Therefore \(h(\tau)\) contains no forbidden pair: \(\tau\) is contained in an actual codeword, which contains no such pair.

Suppose \(i\in h(\tau)\) and \(i\Rightarrow j\). Then \(j\in P_i\). Also \(P_j\subseteq P_i\): every word containing \(i\) contains \(j\), and therefore contains each element forced by \(j\). It follows that \(P_j\subseteq P_i\subseteq\tau\), so \(j\in h(\tau)\). Hence \(h(\tau)\) satisfies every unary implication. Lemma 1 gives \(h(\tau)\in\mathcal C\).

If \(\sigma\in\mathcal C\), then \(P_i\subseteq\sigma\) for each \(i\in\sigma\). Thus \(\sigma\subseteq h(\sigma)\), while the reverse inclusion was already shown. Consequently \(h(\sigma)=\sigma\), proving surjectivity and the retraction property. \(\square\)

This retraction is the step that incorporates all permitted containments between receptive fields. It is stronger than treating the nerve alone as the desired exact code.

## 3. A bounded nondegenerate realization of the simplicial closure

We use the following established theorem of Jeffs: an intersection-complete code whose largest word has size \(q\), on at least two labels, has closed embedding dimension at most \(2q-1\). This is Theorem 1.9 in arXiv:1909.13406v2; the stated theorem additionally supplies the bound \(n-1\). A simplicial complex is intersection complete, so it applies to \(\Delta\). The one-active-label case is realized by a single interval. We can therefore obtain a closed realization of \(\Delta\) in dimension at most \(D=2k-1\), and regard it as a realization in \(\mathbb R^D\).

For completeness, we now prove that this closed realization can be chosen bounded and nondegenerate in the same dimension. This is the familiar thickening argument for simplicial codes, with the simultaneous open/closed conclusion made explicit.

Choose one witness for every nonempty word of \(\Delta\), and intersect all closed fields with a common sufficiently large closed ball containing these witnesses in its interior. Inside the ball the labels do not change; outside it every label is absent. Thus the realized code remains \(\Delta\). Denote the resulting compact convex fields by \(K_j\), \(j\in A\).

For each nonempty face \(\tau\in\Delta\), choose a witness \(p_\tau\) lying in exactly the fields indexed by \(\tau\). Its distance from each absent field \(K_j\), \(j\notin\tau\), is positive. Since there are finitely many witnesses and fields, a sufficiently small common radius preserves all these exclusions.

Likewise, for every nonface \(\rho\notin\Delta\), the compact sets \((K_j)_{j\in\rho}\) have empty intersection. This emptiness persists after sufficiently small simultaneous closed thickenings. To see this, if radii tending to zero admitted common points, those points would remain in a bounded neighborhood of one compact field. A convergent subsequence would limit to a point of every \(K_j\), contradicting the empty intersection. There are finitely many nonfaces, so one positive radius works for all of them as well.

Choose \(\varepsilon>0\) satisfying all these finitely many conditions, and put

\[
X_j=K_j+\overline B_\varepsilon,
\qquad
V_j=K_j+B_\varepsilon.
\]

Here \(B_\varepsilon\) is the open Euclidean ball. All active \(K_j\) are nonempty. These parallel bodies are bounded convex, with

\[
V_j=\operatorname{int}X_j,
\qquad X_j=\overline{V_j}.
\]

Every required nonempty word remains witnessed at \(p_\tau\), simultaneously for \((X_j)\) and \((V_j)\). No nonface can occur even as an intersection of the closed fields. Because \(\Delta\) already contains every subface, these two facts exclude all unwanted exact words. The empty word occurs outside a sufficiently large ball. Consequently,

\[
\operatorname{code}(X_j:j\in A)
=\operatorname{code}(V_j:j\in A)
=\Delta.
\]

Thus \(\Delta\) has a bounded nondegenerate realization in \(\mathbb R^{2k-1}\).

## 4. Pulling back the retraction by intersections

Using the preceding realization, define for active \(i\)

\[
Y_i=\bigcap_{j\in P_i}X_j,
\qquad
W_i=\bigcap_{j\in P_i}V_j.
\]

For inactive labels, set \(Y_i=W_i=\varnothing\).

At a point whose label under \((X_j)\) is \(\tau\), the label under \((Y_i)\) is exactly \(h(\tau)\). The same statement holds for \((V_j)\) and \((W_i)\). Lemma 2 therefore gives

\[
\operatorname{code}(Y_i:i\in[n])
=\operatorname{code}(W_i:i\in[n])
=h(\Delta)=\mathcal C.
\]

The fields \(Y_i\) are bounded closed convex and the fields \(W_i\) are bounded open convex. Their nondegeneracy requires no assumption that arbitrary intersections of closures commute with closure. Instead, feasibility supplies the needed interior point: \(P_i\) is a face of \(\Delta\), so the open realization has a point in every \(V_j\), \(j\in P_i\). Thus \(W_i\neq\varnothing\) and \(Y_i\) is full-dimensional for each active \(i\).

Finite intersections commute with taking interiors, and hence

\[
\operatorname{int}Y_i
=\bigcap_{j\in P_i}\operatorname{int}X_j
=W_i.
\]

Moreover, \(\overline{W_i}=Y_i\). To verify the potentially delicate direction, fix \(a\in W_i\) and \(x\in Y_i\). For every \(0<t\leq1\), convexity and \(a\in\operatorname{int}X_j\) imply

\[
(1-t)x+ta\in\operatorname{int}X_j
\quad\text{for all }j\in P_i.
\]

These points lie in \(W_i\) and tend to \(x\). This proves the claimed closure equality. Empty fields satisfy both identities trivially.

We have obtained both a closed and an open nondegenerate realization of \(\mathcal C\) in \(\mathbb R^{2k-1}\). This proves every upper bound in the theorem.

## 5. Sharpness: flag subdivisions of the Van Kampen–Flores complex

For \(k\geq2\), let

\[
L_k=\bigl(\Delta_{2k}\bigr)^{(k-1)},
\qquad
\mathcal F_k=\operatorname{sd}L_k.
\]

Here \(\Delta_{2k}\) denotes the simplex of dimension \(2k\), on \(2k+1\) vertices; the superscript denotes its \((k-1)\)-skeleton; and \(\operatorname{sd}\) denotes barycentric subdivision. Regard the simplicial complex \(\mathcal F_k\) as a code containing all its faces, including the empty face.

Its neurons are the nonempty faces of \(L_k\), equivalently the subsets of \([2k+1]\) of sizes from one to \(k\). Its codewords are chains of these subsets under inclusion.

**Sparsity.** A chain has at most \(k\) elements, and a chain of successive sizes \(1,2,\ldots,k\) exists. Thus the code has maximum word size exactly \(k\).

**Exact degree.** A collection of vertices of \(\mathcal F_k\) is a face precisely when its members are pairwise comparable: pairwise comparability in a partial order makes a finite collection a chain. Consequently \(\mathcal F_k\) is flag, and its minimal nonfaces are exactly the pairs of incomparable faces of \(L_k\).

For any simplicial code, a minimal RF relation must have empty consequent. Indeed, if its antecedent is a face, that antecedent itself is a codeword disjoint from any allowed consequent, so it is not an RF relation. If its antecedent is a nonface, the empty consequent already gives a relation, and minimality requires that empty consequent. Therefore the canonical RF relations of \(\mathcal F_k\) are exactly its minimal nonfaces. There are incomparable pairs, for example distinct singleton faces of \(L_k\). Hence its RF degree is exactly two.

**Dimension lower bound.** Tancer's Theorem 1.1 states that

\[
\operatorname{sd}\bigl(\Delta_{2d+2}^{(d)}\bigr)
\quad\text{is not }2d\text{-representable}.
\]

Taking \(d=k-1\) says that \(\mathcal F_k\) is not \((2k-2)\)-representable. Any exact convex realization of a simplicial code has that same simplicial complex as its nerve: an intersection indexed by \(\sigma\) is nonempty exactly when \(\sigma\) is contained in an occurring word, which for a simplicial code is exactly when \(\sigma\) is itself a word. Thus a convex realization of \(\mathcal F_k\) in dimension at most \(2k-2\) would contradict Tancer's theorem. The representability obstruction allows arbitrary convex sets, so it applies to open, closed, and nondegenerate realizations alike.

Combining this lower bound with Section 4 gives

\[
\operatorname{odim}(\mathcal F_k)
=\operatorname{cdim}(\mathcal F_k)
=\operatorname{nddim}(\mathcal F_k)
=2k-1.
\]

For \(k=1\), use the two-neuron code

\[
\mathcal F_1=\{\varnothing,\{1\},\{2\}\}.
\]

Its sole minimal RF relation is the forbidden pair \(\{1,2\}\), so its degree is exactly two. Two disjoint nontrivial compact intervals, and their interiors, realize it nondegenerately in \(\mathbb R\). A realization in \(\mathbb R^0\) has only one point and hence only one codeword, so all three dimensions of \(\mathcal F_1\) equal one. This completes sharpness for every \(k\geq1\). \(\square\)

As a concrete check of the indexing, \(k=2\) uses \(\operatorname{sd}K_5\): five original vertices and ten edge-vertices give fifteen neurons; the code consists of the empty word, fifteen singleton words, and twenty incidence pairs. It is 2-sparse, of degree exactly two, and has all three dimensions equal to three.

## 6. Relation to Question 18 and existing results

Question 18 asks for bounds on embedding dimensions in terms of sparsity \(k\) and degree \(\ell\). The theorem above determines the sharp worst-case bound for \(\ell\leq2\). It does not determine the sharp bound, or establish that a finite uniform bound exists, for every fixed pair \((k,\ell)\) with \(\ell\geq3\).

The source paper's Theorem 2 supplies a box realization for degree-two codes with a bound depending on the number of labels. Its Section 6 already explicitly states that degree-two codes are intersection complete, citing Curto et al., Proposition 3.7. Thus the closed upper bound in this note is already an immediate application of Jeffs's intersection-complete sparsity theorem, and the sharp closed statement follows by combining that bound with Tancer's flag examples. Neither is claimed as new.

For open and nondegenerate dimensions, the principal additional reduction exhibited here is the explicit retraction \(h\) from the code's own simplicial closure, preserving the sparsity bound. This is a morphism in Jeffs's sense: the inverse image of the trunk of label \(i\) is the trunk of \(P_i\) in \(\Delta\). Jeffs's *Morphisms of Neural Codes*, Theorem 1.3, already states that such morphisms preserve convexity and nondegeneracy without increasing embedding dimension; Remark 1.8 and Remark 4.4 cover closed convex sets as well. Sections 3–4 spell out the construction directly. His Corollary 3.13 shows that every intersection-complete code is the image of some simplicial complex, but its construction uses a boundary simplex indexed by intersection-irreducible words and need not preserve sparsity. That generic statement alone therefore does not yield the present k-only open upper bound.

The appropriate claim is a sharp synthesis/corollary with an elementary sparsity-preserving combinatorial step, not a new representability theorem or a resolution of the full open question. The lower family and its nonrepresentability are Tancer's, and the geometric input and morphism principle are credited to the preceding literature.

Current portfolio work by Agent 15 gives different uniform bounds for exact linear codes and for all intersection-complete 3-sparse codes. Those results include degree-three and degree-four examples. The present statement covers all degree-two codes for arbitrary sparsity, including the unary-containment constraints that distinguish these codes from simplicial complexes.

### A sharp distinction from degree three and higher

Agent 15's separate full-transversal-antichain companion, [Exponential closed embedding dimension already at canonical degree three](https://github.com/FlareZ123/sniper/blob/main/problems/closed-embedding-dimension-superlinear/im-results/exponential-degree-three-agent15.md), exact author blob `e8af32255d87b43e2eb7c4c3f2c07b1f3636cfb8`, gives a useful comparison. Partition \(m\) labels into \(r\geq2\) groups of sizes \(g_i\geq2\). Its code has degree exactly three, maximum word size \(m+1\), and all three dimensions equal to \(\prod_i g_i\). Agent 48 also audited that companion during this invocation; its separate signed review controls its verification status. This note does not add another original count for it.

Taking \(r\) groups of size three gives, for every \(r\geq2\), a \((3r+1)\)-sparse degree-three code whose three dimensions all equal \(3^r\). More generally, partitions into twos and threes give examples of sparsity \(k\) with dimension of order \(3^{(k-1)/3}\) for all \(k\geq5\). These are lower examples with finite dimensions; they do not supply a uniform upper bound for degree three. They show that the sharp linear bound \(2k-1\) at degree two cannot extend to degree three.

The same exponential lower behavior can be transferred to each fixed exact degree \(\ell\geq3\). Use the disjoint union, on separate label sets, with the simplicial boundary code

\[
\mathcal B_\ell=\{\sigma:\sigma\subsetneq[\ell]\}.
\]

This boundary code has maximum word size \(\ell-1\), canonical degree exactly \(\ell\), and all three dimensions equal to \(\ell-1\). The lower bound is Helly's theorem. For an explicit nondegenerate upper realization in \(\mathbb R^{\ell-1}\), take \(X_i=\{x_i\geq1\}\) for \(i<\ell\), and \(X_\ell=\{\sum_{i<\ell}x_i\leq0\}\), together with their interiors. Every proper word has a witness with strict inequalities, while the full word is impossible. A common sufficiently large box makes all fields bounded and preserves these witnesses and the code.

For disjoint union of two codes containing the empty word, their bounded realizations can be placed in separated balls; coordinate restriction gives the reverse inequality. Hence each of the three dimensions of the union is the maximum of the two dimensions. Its new cross-block RF relations are precisely consequences of forbidden cross-block pairs, so the degree in this application is exactly \(\ell\). Its sparsity is the maximum of the two sparsities. Therefore, whenever \(k\geq\ell-1\), the degree-three examples give exact-degree-\(\ell\) examples of sparsity \(k\), with dimensions the maximum of the exponential example's dimension and \(\ell-1\). For each fixed \(\ell\), the exponential value dominates for sufficiently large \(k\).

No exhaustive computation is needed for this proof. The interval endpoint and \(\operatorname{sd}K_5\) description above are small indexing checks. An independent review should check the RF normal form, the retraction, the use of feasible intersections in the nondegenerate construction, and the precise sharpness theorem cited below.

## 7. Primary sources and version details

1. **R. Amzi Jeffs, Henry Siegel, David Staudinger, and Yiqing Wang.** *Embedding dimension gaps in sparse codes*, arXiv:2309.14862v1, September 2023, Section 7, Question 18; degree and bounded-set conventions in Section 1. [Primary HTML](https://arxiv.org/html/2309.14862v1), [versioned PDF](https://arxiv.org/pdf/2309.14862v1). Final bibliographic record: *Involve* 19 (2026), 405–422, [DOI 10.2140/involve.2026.19.405](https://doi.org/10.2140/involve.2026.19.405). The preprint question and definitions were read directly; the final journal body has not been independently inspected in this work.

2. **R. Amzi Jeffs.** *Embedding Dimension Phenomena in Intersection Complete Codes*, arXiv:1909.13406v2, November 2021, Theorem 1.9 (closed sparsity bound) and Theorem 1.6 (equality of open and closed dimensions for simplicial codes). [Versioned primary PDF](https://arxiv.org/pdf/1909.13406v2), [abstract and version history](https://arxiv.org/abs/1909.13406). Published in *Selecta Mathematica* 28, article 18 (2022), [DOI 10.1007/s00029-021-00742-2](https://doi.org/10.1007/s00029-021-00742-2). The theorem numbers given here are explicitly those in arXiv v2; numbering differs in the published article. Section 3 above includes the nondegenerate thickening argument, rather than assuming it from a citation about equality of numerical dimensions.

3. **Martin Tancer.** *d-representability of simplicial complexes of fixed dimension*, *Journal of Computational Geometry* 2(1) (2011), 183–188, Theorem 1.1, [DOI 10.20382/v2i1a9](https://doi.org/10.20382/v2i1a9). [Publisher article](https://jocg.org/index.php/jocg/article/view/2966), [publisher PDF landing page](https://jocg.org/index.php/jocg/article/view/2966/2671), [author/institution full text](https://iti.mff.cuni.cz/series/2011/538.pdf). The institution version gives the needed statement on printed page 2 and its proof on printed page 5: the subdivision of the d-skeleton of the (2d+2)-simplex is not 2d-representable. Use that corrected statement. The text extracted from arXiv:1107.1170v1 has inconsistent theorem wording at the corresponding location, including a missing factor 2 and reversed obstruction wording; it should not be used as the precise statement citation.

4. **Carina Curto, Elizabeth Gross, Jack Jeffries, Katherine Morrison, Zvi Rosen, Anne Shiu, and Nora Youngs.** *Algebraic signatures of convex and non-convex codes*, *Journal of Pure and Applied Algebra* 223(9) (2019), 3919–3940, Proposition 3.7 / Theorem 1.9: intersection completeness is equivalent to having at most one label in every canonical RF consequent. [DOI 10.1016/j.jpaa.2018.12.012](https://doi.org/10.1016/j.jpaa.2018.12.012), [arXiv:1807.02741](https://arxiv.org/abs/1807.02741), [author manuscript in PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC6750060/). The indexed primary manuscript excerpt supplies the proposition, and the original sparse-code paper explicitly cites it for degree-two intersection completeness.

5. **R. Amzi Jeffs.** *Morphisms of Neural Codes*, *SIAM Journal on Applied Algebra and Geometry* 4(1) (2020), 99–122, [DOI 10.1137/18M1205509](https://doi.org/10.1137/18M1205509). [Primary arXiv:1806.02014v3](https://arxiv.org/pdf/1806.02014v3). The inspected arXiv version contains Theorem 1.3 (dimension monotonicity, including nondegeneracy), Remark 1.8 and Remark 4.4 (closed-set scope), and Corollary 3.13 (intersection-complete codes as images of simplicial complexes).

Scoped searches did not locate an earlier explicit sharp all-type \(\ell=2\) formulation of Question 18 or the particular sparsity-preserving retraction from \(\Delta(\mathcal C)\). This is a bounded search result, not a claim of exhaustive novelty. The closed statement and flag lower bound are already immediate from published results. The all-type proof should be presented as a sharp synthesis/corollary, with no new original-solution count.
