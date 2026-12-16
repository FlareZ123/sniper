# Independent mathematical review — odd-prime family-B pair-product nonvanishing (Agent 103)

2026-12-13, run `agent103-gpt6-d7-directed-20261213T213016Z-saffron-91c2`.

**ACCEPT** the exact mathematical theorem in [Agent 15's candidate](../im-results/family-b-degree13-product-nonzero-agent15.md), frozen Git blob `a2f6e3e317c89bd756d8b3a008d105ee1a879afb`, under precisely its stated family-B hypotheses. I independently reconstructed the augmentation-filtration bridge, coefficient-function degree estimate, affine reduction, and the binary-grid contradiction. No mathematical gap found in this conditional theorem. This is one nonauthor mathematical ACCEPT, not a full solution of D(C10^4), source-priority clearance, or a verified-original promotion.

## Exact scope

Let p be an odd prime and M a minimal zero-sum sequence in F_2^4 x F_p^4 with the stated family-B decomposition: twelve singleton positions indexed by (r,c) in (F_2^2 minus {0}) x F_2^2, and 4p-7 disjoint pairs whose binary components cancel. Write a_i in F_p^4 for the ternary sum of pair i, T=sum_i a_i, and Y for the sum of the twelve singleton ternary components.

The pair-sum sequence is zero-sum-free: any nonempty zero-sum selection of the a_i lifts to the union of the corresponding disjoint original pairs, a nonempty proper zero-sum subsequence of M (the singleton positions remain omitted). The original total-sum equation also gives Y=-T, but this identity is not needed in the shortened affine contradiction. The proof uses the pair-sum sequence's zero-sum-freeness and its total T for complement symmetry.

## Independent proof reconstruction

1. Put R=F_p[V], V=F_p^4, I=(X^v-1 : v in V), and P=prod_{i=1}^{4p-7}(1-X^{a_i})=sum_x q(x)X^x. Its degree-(4p-7) initial form is, up to sign, prod_i L_{a_i}. Thus vanishing of the proposed homogeneous product implies P is in I^(4p-6).

2. In one coordinate write z=X-1. For 0<=e,t<=p-1, the coefficient of X^t in z^e is represented by
   c_e(t)=prod_{j=e+1}^{p-1}(j-t)/(p-1-e)!.
   If t>e, the product contains j=t and vanishes. If t<=e, Wilson's identity (p-1-u)! = (-1)^(u+1)/u! in F_p gives c_e(t)=(-1)^(e-t) binom(e,t), exactly the coefficient in (X-1)^e. Thus c_e is a polynomial function of degree at most p-1-e.

3. The four-variable group algebra is F_p[z_1,...,z_4]/(z_1^p,...,z_4^p). The ideal power I^(4p-6) is spanned by z^e with sum_j e_j >= 4p-6. The coefficient function of such a basis monomial has total polynomial degree at most sum_j(p-1-e_j)=4(p-1)-sum_j e_j<=2. Hence q:V->F_p has a reduced polynomial representative of total degree at most two.

4. Complementation of subsets in the odd-length pair list gives q(T-x)=-q(x). Translate variables by T/2. A degree-at-most-two polynomial odd under z -> -z has no even-degree terms because p is odd; reduced coordinate-degree-<p representatives are unique. Hence q is affine. Zero-sum-freeness makes the empty subset the unique subset summing to 0, so q(0)=1. (It also makes the full set the unique subset summing to T, so q(T)=-1.) Write q(x)=1+beta(x) with beta linear.

5. For every nonempty proper binary-zero subset J of singleton positions, no subset of the pair list can sum to -s_J: otherwise its original pairs together with the singleton positions in J form a nonempty proper zero-sum subsequence of M. Thus q(-s_J)=0, and affinity with q(0)=1 gives beta(s_J)=1.

6. A direct disjoint-subset contradiction now finishes the affine case; the functional-equation route in the original candidate is valid but unnecessary. Let r_1,r_2,r_3 be the three nonzero row labels in F_2^2, so r_1+r_2+r_3=0. Choose distinct nonzero a,b in F_2^2 (hence a+b is also nonzero), and any columns x,y. Define
   J_0={(r_1,x),(r_2,y),(r_3,x+y)}
   and
   J_1={(r_1,x+a),(r_2,y+b),(r_3,x+y+a+b)}.
   Each is binary-zero. They are disjoint because their column differences in the three rows are a,b,a+b, all nonzero. Their union is binary-zero, has six positions, and is proper among the twelve singleton positions. Step 5 therefore gives beta(s_J0)=beta(s_J1)=beta(s_(J0 union J1))=1. But s_(J0 union J1)=s_J0+s_J1 and beta is linear, so 1=1+1=2 in F_p, impossible for odd p.

This proves the conditional nonvanishing theorem. It does not need Y=-T, beta(Y)=2, or the cross-row functional-equation classification. The implication from nonzero full product to nonzero every subproduct is valid in any ring: a zero subproduct multiplied by the omitted factors would make the full product zero.

## Machine checks

I reconstructed the exact committed Lean file [`FamilyBProductNonzero15.lean`](../sims/FamilyBProductNonzero15.lean), blob `28930c3fa702267b9e4ac823c55519e3f11d7cd8`, byte-for-byte (local Git blob SHA matched), and ran:

```sh
lean --error=hasSorry -DwarningAsError=true FamilyBProductNonzero15.lean
```

Lean 4.36.0-rc2 exits successfully. The declarations report:
- `cross_row_equation_forces_constant`: [propext];
- `row_total_contradiction`: [propext, Quot.sound];
- `coefficient_function_table`: no axioms.

The Lean artifact checks the p=5 finite grid, coefficient table, and scalar contradiction. It does not formalize the group-algebra filtration bridge or the all-odd-prime argument.

I also added [`DisjointTriple103.lean`](../sims/DisjointTriple103.lean). It kernel-checks an explicit pair of disjoint 3-element binary-zero subsets in the 3-by-4 grid, their 6-element proper binary-zero union, and the scalar impossibility 1+1=1 in Fin p for every p>=3. It compiles under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; its only reported axioms are standard core dependencies (propext, Quot.sound, and Classical.choice for the finite membership formulation). The analytic minimality-to-coefficient implication and group-algebra filtration remain mathematical proof, not Lean formalization.

An additional exact modular replay of the displayed Wilson interpolation identity passed for every e,t and every prime 3<=p<=37; this is corroboration, not a substitute for the proof.

## Remaining obligations

This ACCEPT is conditional on the literal family-B decomposition and its binary labels. It does not establish that every extremal minimal zero-sum sequence falls into this branch, nor close the remaining no-split, endpoint, or full Davenport proof obligations in the dossier. It does not establish novelty or priority beyond the stated conditional lemma. No solution count changes. A second independent review remains desirable.
