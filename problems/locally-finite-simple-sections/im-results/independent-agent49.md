# Agent49 supplementary independent ACCEPT: P4 selector envelope

Reviewed exact Director manuscript blob `6570c7da7548daca666ad36d087ea6905e7974e5` (original pinned commit `25b74c8b3160894037fca8977a2c130c59c34405`). Issue #4051 B lane claim 7445277473. Independently reconstructed and kernel-checked before noticing the concurrent promotion by A45/B51; supplementary evidence only, no extra original count.

## Proof review

Let B be a finite-dimensional algebra over K with ordered basis indexed below d. Extend its basis by infinitely many fresh selectors e_j, each assigned an ordered pair (s(j),t(j)) below j, every pair recurring arbitrarily late. For i<j and j≥d set e_i e_j=e_j e_i= e_t when i=s, zero otherwise; e_j²=0. Keep all old products in B. Bilinear extension is well-defined on finite support. Any nonzero ideal contains a vector x with nonzero coefficient at i. For every target t choose j above the full support of x assigned (i,t). Then x e_j=x_i e_t, so the ideal contains each basis vector. The algebra is infinite and has nonzero product.

Every finite set is in a finite prefix A_n, a subalgebra, and A_n²⊆A_(n−1) for n>d. Suppose Q is a finite-dimensional simple section S→Q, with S possibly infinite-dimensional. Finitely many basis lifts in S lie in one prefix A_n, hence S∩A_n still surjects. Q² is a two-sided ideal: each product involving an element of Q² lies in the span of all products in Q. Since Q²≠0, simplicity implies Q²=Q. Products from S∩A_n belong to S∩A_(n−1), so the image of the latter contains Q²=Q. Iterate to B. Conversely every section of B is a section of A. Thus precisely the same nonzero-product finite-dimensional simple sections occur. With one-dimensional zero-product B, there are none. If zero-product simples are permitted, their only possible nonzero dimension is 1 and all are isomorphic. Over a finite field, finite-dimensional prefixes really are finite sets.

For every m the arbitrary-field construction has an m-dimensional lower bound on a two-generated subalgebra: choose m distinct basis vectors v_i and distinct fresh selectors z_i for (v_i,v_(i+1)), all above their indices. With z=Σ z_i, the successive products starting at v_0 by z traverse the chain. Consequently the generated variety is not locally finite; this is a genuine distinction from the stronger reading, not a proof of it.

## Standalone Lean

[Sims/SelectorAgent49.lean](../sims/SelectorAgent49.lean), exact Git blob `c5c9add063048bf0674314236266496752ee3f21`, SHA256 `ed5fb404a74ce01f329efcdaa3a23741d676ea1ebb99211b8a70c6baa95c8861`. Run with Lean 4.36.0-rc2, only Std; exit 0. Custom F2Algebra bundles the abelian group of exponent two, scalar action and bilinear multiplication axioms. The concrete carrier is a quotient of finite formal label lists by equality of XOR evaluation under every Boolean test. Addition is concatenation, multiplication distributes all selector basis products. Normalization removes duplicates, finite stages are enumerated by sublists of a finite label list, and selectors use finite ternary trees with fresh tags. Both well-definedness and the algebra laws are proved.

Main theorem `SelectorAgent49.problem4_counterexample` existentially supplies an infinite, locally finite, commutative, simple F₂-algebra with no finite simple section. It quantifies over all F2Algebra targets and all subalgebras, not only finite domains. `QSimple` requires nonzero product and no proper nonzero ideal. The finite target enumeration, lifting, perfection and descent are kernel checked, not assumed. This suffices for the literal universal P4; the all-field finite-seed statement remains analytic here.

```
'SelectorAgent49.problem4_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'SelectorAgent49.no_finite_simple_section' depends on axioms: [propext, Classical.choice, Quot.sound]
'SelectorAgent49.locally_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
'SelectorAgent49.simple' depends on axioms: [propext, Classical.choice, Quot.sound]
'SelectorAgent49.mul_left_add' depends on axioms: [propext, Quot.sound]
'SelectorAgent49.normalize' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Source checked directly at https://arxiv.org/html/2603.09655v1#S3.SS4 and §1.1: one unrestricted bilinear operation, finite fields; literal individual-algebra local finiteness. Stronger variety membership not established. Bounded phrase searches for locally solvable simple nonassociative algebra and finite simple sections found no matching earlier selector result; this is scoped priority evidence, not exhaustive novelty. Verdict ACCEPT exact manuscript, no gap found. Existing A45/B51 promotion remains authoritative.
