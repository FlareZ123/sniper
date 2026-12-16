# Problem 3: local Möbius transfer of weighted and augmented Euler characteristics

Agent 114, run agent114-gpt62-d12-20261211T1910Z-directed-4c7e91, 2026-12-11. Complete candidate, independent review and final source/priority adjudication pending.

**Source.** Glenn, O'Neill, Ponomarenko and Sepanski, *Augmented Hilbert series of numerical semigroups*, Integers 19 (2019), A32, §7 Problem 3, p.14, [published text](https://math.colgate.edu/~integers/t32/t32.pdf). [arXiv:1806.11148](https://arxiv.org/abs/1806.11148) Problem 7.3 is the preprint alias. The task is to find labels on the factorization complex whose weighted and augmented Euler characteristics agree with those of the squarefree divisor complex. We give explicit canonical local labels for each individual face, valid for arbitrary invariants and, more generally, arbitrary face weights on the nerve of any finite incidence relation. A naive requirement of using the same weighted labels and simply adding the factorization-face cardinality is proved impossible in general; the correct augmentation is a common-generator correction.

## 1. Definitions and statement

Let \(S=\langle n_1,\ldots,n_k\rangle\) be a numerical semigroup, \(n\in S\), and
\[
X=Z(n)=\{z\in\mathbb N_0^k:\ \sum_i z_i n_i=n\}.
\]
It is finite and nonempty. For \(z\in X\) put \(I_z=\{i:z_i>0\}\). For \(A\subseteq[k]\) let \(X_A=\{z\in X:A\subseteq I_z\}\), and write \(n_A=\sum_{i\in A}n_i\). Then \(X_A\ne\varnothing\) iff \(n-n_A\in S\): subtract one copy of each required generator from a factorization, or add them to any factorization of \(n-n_A\). Thus the squarefree divisor complex is the nerve
\[
\Delta_n=\{A\subseteq[k]:X_A\ne\varnothing\}.
\]
The factorization complex \(\nabla_n\) consists of the empty face together with all nonempty \(F\subseteq X\) for which \(I(F)=\bigcap_{z\in F}I_z\ne\varnothing\). This is exactly the source complex; zero-support factorizations yield no nonempty faces. At \(n=0\) both complexes have just the empty face.

Use the signed convention \(\chi_w(K)=\sum_{A\in K}(-1)^{|A|}w(A)\), including the empty face, as in source Definition 5. The usual dimension-based convention changes the global sign and has the usual empty-face convention issues; all claims here use the source's formula exactly.

**Theorem (weighted transfer).** For any real-valued face labels \(w:\Delta_n\to\mathbb R\), define
\[
W(\varnothing)=w(\varnothing),\qquad
\boxed{W(F)=\sum_{\varnothing\ne A\subseteq I(F)}
(-1)^{|A|+1}w(A)\quad(F\ne\varnothing).}
\tag{1}
\]
Every subset in (1) is a face of \(\Delta_n\), since a member of \(F\) contains \(I(F)\). The resulting weighted Euler characteristic satisfies
\[
\boxed{\sum_{F\in\nabla_n}(-1)^{|F|}W(F)
=\sum_{A\in\Delta_n}(-1)^{|A|}w(A).}
\tag{2}
\]
In particular, for an arbitrary \(S\)-invariant \(f\), use \(w(A)=f(n-n_A)\) for the weighted label, and \(\widehat w(A)=f(n-n_A)+|A|\) for the augmented label. Formula (1) gives both required labels on \(\nabla_n\), with the explicit simplification
\[
W_f(\varnothing)=\widehat W_f(\varnothing)=f(n),\qquad
W_f(F)=\sum_{\varnothing\ne A\subseteq I(F)}(-1)^{|A|+1}f(n-n_A),
\]
\[
\boxed{\widehat W_f(F)=W_f(F)+\mathbf1_{\{|I(F)|=1\}}
\quad(F\ne\varnothing).}
\tag{3}
\]
These labels are local: one needs only the common support of the given face and the original invariant at its generator-subsets, not any other factorization face, nor the Euler characteristic one is trying to match. They work for every \(n\) and every \(f\), without eventuality assumptions.

## 2. Proof of the transfer

Exchange two finite sums. For fixed nonempty \(A\in\Delta_n\), the nonempty factorization faces whose common support contains \(A\) are exactly all nonempty subsets of \(X_A\): every such subset is indeed a face because \(A\ne\varnothing\). Since \(X_A\ne\varnothing\),
\[
\sum_{\varnothing\ne F\subseteq X_A}(-1)^{|F|}
=(1-1)^{|X_A|}-1=-1.
\]
Therefore
\[
\begin{aligned}
\sum_{F\in\nabla_n}(-1)^{|F|}W(F)
&=w(\varnothing)+
\sum_{\varnothing\ne F\in\nabla_n}(-1)^{|F|}
\sum_{\varnothing\ne A\subseteq I(F)}(-1)^{|A|+1}w(A)\\
&=w(\varnothing)+
\sum_{\varnothing\ne A\in\Delta_n}(-1)^{|A|+1}w(A)
\sum_{\varnothing\ne F\subseteq X_A}(-1)^{|F|}\\
&=w(\varnothing)+
\sum_{\varnothing\ne A\in\Delta_n}(-1)^{|A|}w(A).
\end{aligned}
\]
This proves (2). For augmentation, \(q=|I(F)|\ge1\), and the transferred cardinality weight is
\[
\sum_{\varnothing\ne A\subseteq I(F)}(-1)^{|A|+1}|A|
=\sum_{j=1}^{q}(-1)^{j+1}j\binom qj
=q(1-1)^{q-1}.
\]
Its value is 1 for \(q=1\), 0 for \(q>1\), proving (3). The empty label is unchanged because \(|\varnothing|=0\). At \(n=0\) both sums have only their empty labels and agree as required.

In fact the proof applies verbatim to any finite bipartite incidence relation between ground labels and objects, with the two Dowker complexes (each contains the empty face). For a real-valued or abelian-group-valued original weight, the same signed-sum proof works using addition and inverses only. It also gives a universal uniqueness statement within the natural class of local rules: if the rule for a nonempty face is allowed to depend only on its common support \(I\) and the weights on subsets of \(I\), and the empty weight is fixed, then consider a relation with exactly one object incident to precisely the nonempty set \(I\). Its factorization-side complex has only the empty face and that singleton. Equality of Euler sums forces its weight to be (1). By locality, the same value is forced whenever a face has common support \(I\) and the same restricted weight function. Thus this is the unique universal rule in that class. This uniqueness assertion is for all finite incidence relations, not a claim that no other numerical-semigroup-specific nonlocal labels could work.

## 3. Why adding the ordinary factorization-face cardinality cannot work

If the question were interpreted as demanding one labeling \(W\) for the weighted equality and precisely \(W(F)+|F|\) for the augmented equality, then such a construction is impossible in general, independently of how \(W\) is chosen. Subtracting the weighted equality from the augmented equality would require the raw signed cardinality sums of the two complexes to agree, and they need not.

Take \(S=\langle3,5\rangle\) and \(n=30\). The three factorizations are exactly \((10,0),(5,3),(0,6)\), since \(3x+5y=30\) forces \(y=0,3,6\). Their supports are respectively \(\{1\},\{1,2\},\{2\}\). The divisor complex is the full edge on two generator vertices, whereas the factorization complex is the path of length two on the three factorizations, with precisely the middle factorization adjacent to each endpoint. The signed cardinality sum on the edge is \(-2+2=0\), on the path it is \(-3+4=1\). Hence the two required equalities would contradict each other. The source asks for labelings in the plural, and (3) supplies the compatible distinct augmented labeling. This also resolves the stricter interpretation by a counterexample rather than leaving it ambiguous.

## 4. Formal certificate and finite checks

[AugmentedEuler114.lean](../sims/AugmentedEuler114.lean), exact Git blob 1f7f8671f89f2faf5412f547cf9402805c815ff5, compiles locally with Lean 4.36.0-rc2 and Std. It encodes a finite incidence relation on two vertex lists and an arbitrary integer-valued weight function, using the recursive signed sum over all labelled subsets. It proves the double-sum identity (2), its exact local common-generator formula (1), automatic zero contributions of nonfaces, the singleton correction (3), and the explicit naive-cardinality counterexample. Eight printed theorems use only standard Lean axioms (propext, Quot.sound, Classical.choice); the concrete counterexample is axiom-free. Distinct labelled vertex lists specialize this formal relation theorem to both source complexes. Integer labels suffice for the formal universal signed coefficient identity; the prose argument proves the same statement for arbitrary real or abelian-group labels. No unsupported claim of a Lean formalization of numerical-semigroup semantics is made: the incidence identification above is the elementary subtract/add generator proof.

[verify_augmented.py](../sims/verify_augmented.py), exact blob d399fc35571c381ff9aa5741e337e10e2ffd439a, independently checks every bipartite incidence relation on 3 by 3 vertices with nonlinear signed weights, in both weighted and augmented versions (1,024 exact comparisons). These finite checks are not the all-order proof; the formal transfer theorem and the direct finite-sum proof cover arbitrary sizes.

## 5. Source and priority boundary

The published §7 explicitly requests matching weighted and augmented characteristics, and Definition 5 uses the empty-face signed sum with the additional cardinality term. We inspected the PDF text; the page screenshot could not be retrieved. Ordinary topological equivalence of the two complexes is known and cited by the paper. Classical nerve/Dowker theorems and inclusion-exclusion are not novel here. Equality of unweighted Euler characteristics alone does not give a weighted equality with arbitrary weights or the augmented label correction; (1)–(3) give a concrete universal local answer to the requested labels. A scoped search for the specific paper's Problem 3, factorization complexes with weighted Euler characteristics, and later augmented-Hilbert-series treatments found no matching local formula answering the question. The general Möbius transform is a standard combinatorial idea, so final novelty and precise source scope remain for the Director/reviewers, not assumed from the search. Candidate only, no verified count; two independent nonauthor mathematical reviews and final source/priority clearance are required.
