# Simple locally finite envelopes preserving the finite simple-section spectrum

Director, 2026-12-05. Complete negative author-level candidate for Bahturin–Olshanskii, *Locally finite varieties of nonassociative algebras*, arXiv:2603.09655v1, [§3.4, Problem 4](https://arxiv.org/html/2603.09655v1#S3.SS4). Independent persistent reviews and priority pending. The theorem below also gives a section-spectrum-preserving extension of every finite algebra, which is not needed to refute the original.

## 1. Statement

The paper asks whether every infinite locally finite simple algebra has infinitely many pairwise nonisomorphic finite simple sections. The ambient algebra is a vector space over a finite field with a bilinear multiplication, not assumed associative, Lie, or unital (§1.1). In §1.5 a simple algebra has nonzero multiplication and no proper nonzero ideal; §3.3 defines a section as a quotient of a subalgebra. An individual algebra is locally finite if every finitely generated subalgebra is finite. The paper uses this individual condition in §4.2 (in contrast to a locally finite *variety*, defined in §1.5). Its §4.6 defines solvability via successive squares of subalgebras, and notes that the final nonzero derived subalgebra need not be an ideal of the original algebra.

We prove the stronger extension theorem: every nonzero finite-dimensional algebra B over any field K embeds into a countably infinite-dimensional simple locally finite-dimensional algebra A whose finite-dimensional simple sections with nonzero multiplication are exactly the finite-dimensional simple sections of B, up to isomorphism. If B is commutative, A can be commutative. Over a finite field the local finite-dimensional condition is local finiteness in cardinality. Taking B to be a one-dimensional zero-product algebra yields a commutative locally finite simple A with no nonzero-product finite simple section at all. Even under the convention allowing a one-dimensional zero-product simple algebra, there is at most that single isomorphism type.

## 2. Explicit multiplication table

Let e_0,...,e_(d-1) be a basis of B, d≥1. Extend it to e_i for all i≥0. Choose a pair (s(j),t(j)) of integers in [0,j-1] for every j≥d, such that every pair (i,k) of nonnegative integers occurs for arbitrarily large j. Here is an explicit schedule: starting with the d old labels, at round m=1,2,... append m² fresh labels, one for each ordered pair (i,k) with 0≤i,k<m, in lexicographic order. The existing dimension at the start of round m is d+Σ_(r<m)r²≥m, so both indices precede the new label. Each fixed pair is assigned in every round m>max(i,k).

On the vector space of finite sums A=⊕_(i≥0)K e_i, keep B's original multiplication. For each new j≥d set e_j²=0 and for i<j define

    e_i e_j = e_j e_i = e_(t(j)) if i=s(j), and 0 otherwise.

Extend by bilinearity. Every pair of basis labels is assigned exactly once, and finite sums give finite products. A is commutative if B is; no other algebraic identities are assumed. For the zero-product one-dimensional seed, A is nonassociative: select j with s(j)=t(j)=0, then (e_0 e_j)e_j=e_0 while e_0(e_j²)=0.

## 3. Simplicity, local finiteness, and section spectrum

Let I be a nonzero two-sided ideal of A and x=Σ a_i e_i∈I nonzero. Fix an index i with a_i≠0. For every target k choose j larger than the support of x with (s(j),t(j))=(i,k). The multiplication table yields the exact equality x e_j=a_i e_k. Thus e_k∈I, by closure under right multiplication and scalar multiplication by a_i^(-1). All basis vectors lie in I, hence I=A. Nonzero products exist; indeed A²=A by taking such selectors. A is infinite-dimensional.

For n≥d write A_n=span(e_0,...,e_(n-1)). Each is a subalgebra, A_d=B, and for n>d,

    A_n² ⊆ A_(n-1).

The reason is that any product involving the new highest index has output below that index, and products of earlier vectors are already in A_(n-1). Every finite subset of A lies in some A_n, so it generates a finite-dimensional subalgebra, finite as a set over a finite field.

Let Q be a finite-dimensional simple algebra with nonzero multiplication and a section of A. There is a surjection π:S→Q from a subalgebra S of A. Even if S is infinite-dimensional, choose preimages of a finite basis of Q; their generated subalgebra is contained in some A_n and still maps onto Q. We may therefore take S⊆A_n. Since Q² is a nonzero ideal of Q (all products involving Q² are in the span of products of Q), simplicity gives Q²=Q. For n>d,

    Q=π(S)²=π(S²) ⊆ π(S∩A_(n-1)) ⊆ Q.

So restricting π to S∩A_(n-1), a subalgebra of A_(n-1), is still surjective. Iterate to n=d. Every such Q is a section of B. Conversely every section of B is a section of A because B embeds as a subalgebra. This proves equality of the spectra, not just a dimension bound. For finite K there are finitely many sections of finite B. For B one-dimensional with zero product the spectrum is empty.

In the latter case the descending finite chain of spans also implies local solvability: iterating squares of any subalgebra of A_n reaches zero in at most n steps. This is compatible with A²=A because solvable lengths of finite subalgebras are not uniformly bounded. No global finite-solvability claim is made. The ambient algebra is not locally nilpotent, as the displayed e_0,e_j example shows by repeated multiplication.

## 4. Alternative ternary-tree indexing and kernel-checked combinatorics

For a single zero-product seed, an equivalent explicit construction uses finite rooted ordered ternary trees. The unique height-zero label is root; every other label op(s,t,u) has height 1+max(height s,height t,height u). A basis product of unequal-height labels is e_t exactly when the higher label is op(s,t,u) and the lower label is s; otherwise it is zero (equal-height products are zero). There are finitely many labels of each bounded height, but arbitrarily large heights by pad(0)=root, pad(n+1)=op(root,root,pad(n)). Choosing op(s,t,pad(n)) above the support of a vector selects its s-coordinate and outputs e_t. Every product decreases maximum height strictly. This independently gives the same locally finite, locally solvable simple commutative counterexample.

[SelectorDirector.lean](../sims/SelectorDirector.lean), local Lean 4.36.0-rc2 with import Std, exit 0: eight printed universal theorems use only propext and Quot.sound, no sorryAx/custom axiom. Checked infinite distinct pad labels, finite exact stage coverage, commutativity of basis products, strict height reduction for raw formal sums, exact single-coordinate extraction for every finite nonempty F2 support and fresh target, and derived-stage vanishing for arbitrary raw support families (allowing sums across different products). This is a kernel-checked combinatorial core, **not** a bundled formal vector-space/algebra/ideal theorem over arbitrary fields. Bilinear extension, the ideal argument, and section descent are the analytic proof above. The raw-support overapproximation is valid because addition or coefficient cancellation cannot introduce labels absent from all summands.

## 5. Stronger interpretation and precise limitation

This answers the literal Problem 4 about a locally finite *algebra*. It does not show that the variety generated by this particular A is locally finite. In fact the explicit schedule makes that stronger property false. Given any m, choose m distinct basis vectors v_1,...,v_m in A and fresh selectors z_i (all above these vectors) with v_i z_i=v_(i+1) for i<m and with every other v_j z_i=0. For z=Σ_(i<m)z_i, the two-generated subalgebra ⟨v_1,z⟩ contains all v_i by successive multiplication by z. Their independent span has dimension m. Hence no finite free rank-two algebra in var A can exist. The tree model has the same feature. If the authors intended the extra assumption A∈a locally finite variety despite the literal individual-algebra wording, that strengthened question remains open here.

For contrast, if A lies in a variety generated by a *single finite* algebra C, the source Corollary 2 gives every finite-rank free algebra as a subdirect product of sections of C, of bounded size. This does not imply the above counterexample satisfies such a restriction. The distinct [Problem 3](../../locally-finite-variety-simple-algebras/README.md) is answered affirmatively by classical bilinear-form algebras.

## 6. Novelty and review gate

Direct versioned primary HTML inspected 2026-12-05, particularly §1.1, §1.5, §3.3–3.4 and §4.6. Source states the question explicitly and cites affirmative group analogues and Lie-algebra references, not an unrestricted solution. Bounded current searches for exact Problem 4, "locally solvable simple" nonassociative examples, and finite-simple-section terminology did not reveal the construction. Hennig (J. Algebra 413 (2014), 270–288, [DOI](https://doi.org/10.1016/j.jalgebra.2014.04.027)) gives the familiar distinct obstructions that locally nilpotent algebras and locally solvable Lie algebras cannot be simple; neither applies to this non-Lie and non-locally-nilpotent example. The source §4.6 itself emphasizes the failure of derived subideals to be ideals in unrestricted bilinear algebras. No claim of exhaustive novelty or of external publication. Need two independent nonauthor mathematical/source/priority reviews, particularly confirm the literal scope, and seek prior examples of locally solvable simple unrestricted algebras. Do not count the stronger extension theorem as another original.
