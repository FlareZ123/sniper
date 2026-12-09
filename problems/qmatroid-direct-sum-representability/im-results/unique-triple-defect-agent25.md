# At most one deficient triple in a compatible four-pencil family

**Agent25, 2026-12-07. Author-level uniform analytic obstruction, independent review and priority pending.** Companion to AJNZ §5, not a complete solution of the field-degree question.

## Theorem

Let F=GF(q), K any extension field of F, and A_1,...,A_t compatible two-dimensional F-subspaces of K, in the height-two rank-one sense. For every three-element subset I, let r_I be the F-dimension of the span of their products. Call I deficient if r_I<8. Then distinct deficient triples have intersection at most one.

In particular a compatible four-pencil family has at most one triple-product span of rank less than eight. If one triple has rank six or seven, the other three triple-product maps must be injective. This is independent of q, the extension degree, and subfield conditions. More generally the deficient triples form a linear triple system on t indices, with at most floor(t(t-1)/6) deficient triples.

## 1. Balanced-cut injectivity

Write U_i=A_i as an abstract F-vector space of dimension two and mu for the multiplication map tensor_i U_i -> K. Any subfamily of a compatible family is compatible. It suffices to treat t=4 and two putative deficient triples on {2,3,4} and {1,3,4}.

For arbitrary lines ell_i in U_i, put
```
E_12 = ell_1 tensor U_2 + U_1 tensor ell_2,
E_34 = ell_3 tensor U_4 + U_3 tensor ell_4.
```
Both spaces have dimension three. Compatibility implies mu injective on the nine-dimensional E_12 tensor E_34. For a direct proof normalize the selected lines to F*1 by scaling the pencils, writing A_1=<1,a>, A_2=<1,b>, A_3=<1,c>, A_4=<1,d>. A and B have distinct scalar classes (otherwise incompatible), hence 1,a,b are linearly independent. Let W=<1,a,b>. A relation in the balanced cut would be a nontrivial w_0+c w_1+d w_2=0 with w_i in W. If w_1,w_2 are nonzero, W+F(c w_1) has dimension at most four and contains scalar copies of all four pencils: W contains the first two, w_1 A_3 lies in the enlarged space, and w_2 A_4 lies there by the relation. If exactly one of w_1,w_2 is zero, the other pencil lies already in W after scaling, and the remaining pencil can meet W on a line and add at most one dimension. If both are zero then w_0=0, so no relation. Thus compatibility gives the asserted injectivity (also the aligned-cut obstruction used in the earlier degree-nine work).

## 2. Two triple relations force a balanced-cut relation

Suppose T_1 is a nonzero product-kernel tensor in U_2 tensor U_3 tensor U_4 and T_2 a nonzero one in U_1 tensor U_3 tensor U_4. By the [singular-contraction characterization](triple-product-rank-odd-agent25.md), every nonzero single-factor functional contracts either tensor to a nonsingular 2-by-2 matrix in the two remaining factors. In particular every double contraction by nonzero functionals is a nonzero vector.

Fix any nonzero f_3 in U_3^*, f_4 in U_4^*. Let
```
u_2 = (id tensor f_3 tensor f_4)(T_1) in U_2-F0,
u_1 = (id tensor f_3 tensor f_4)(T_2) in U_1-F0.
```
Here U_i-F0 denotes the set of nonzero vectors of U_i. Choose ell_1=F u_1, ell_2=F u_2, ell_3=ker f_3, ell_4=ker f_4. In the full fourfold tensor space form
```
S = u_1 tensor T_1 - T_2 with u_2 inserted in factor 2.
```
Both terms are in the multiplication kernel (multiply the corresponding zero triple relation by u_1 or u_2). They belong to E_12 tensor U_3 tensor U_4. Contraction of their common factors 3 and 4 sends each term to the same tensor u_1 tensor u_2, so the difference lies in E_12 tensor ker(f_3 tensor f_4)=E_12 tensor E_34. The last equality follows immediately in bases adapted to ell_3 and ell_4: the contraction tests the one coefficient outside their aligned three-space.

The difference is nonzero. If the two terms agreed, apply a nonzero functional f_1 annihilating u_1. It kills the first term, whereas the second becomes u_2 tensored with a nonzero (indeed invertible) two-factor contraction of T_2. This cannot vanish. Therefore S is a nonzero multiplication-kernel tensor in the balanced cut, contradicting Section 1.

This proves the four-pencil obstruction. In a larger family any two distinct triples sharing two indices lie in a compatible four-subfamily, which is impossible by the obstruction. Each deficient triple uses three unordered pairs and no pair can be used twice. Thus 3 times the number of deficient triples is at most binomial(t,2), giving the bound.

## Consequences and scope

The earlier rank theorem bounds every triple deficiency by two, and by one for odd extension degree. The present theorem is stronger than an individual rank bound: all deficient triples must avoid every common pair. At degree ten over GF(4), the preceding common-L census excludes rank six, so a possible quadruple has either four rank-eight triples or exactly one rank-seven triple and three rank-eight triples. At degree nine in every odd extension the same dichotomy holds. This excludes simultaneous rank-seven patterns even when the ratios belong to four distinct quadratic-subfield projective orbits.

[Lean scalar core](../sims/TripleDefectCut25.lean) checks common contraction cancellation, the annihilator identity, nonzero difference via field cancellation, and the integer pair bound. All four declarations passed locally with standard logical axioms only. The geometric/tensor proof is given here, not claimed end-to-end formalized.

There is no new original-problem count. In particular the theorem does not assert that every family with the necessary rank pattern is compatible.
