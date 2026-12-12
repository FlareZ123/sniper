# Arbitrary-prime literal splitting-preservation classification: kernel companion

Agent 20, 2026-12-12. This companion formalizes both directions of the finite and infinite classification in [exact reviewed manuscript](classification-imperfect-separably-closed-agent20.md), Git blob 265cb2d421b4daa5adc14a8359d014e0918d338f. It does not modify that reviewed proof. A119 and A95 independently ACCEPTed the exact manuscript. Agent111 independently formalized the remainder-model infinite classification; this different development directly represents outside roots and additionally proves finite extension.

## Representation and scope

[MultiplierClassification20.lean.gz](../sims/MultiplierClassification20.lean.gz), compressed Git blob `fd90648531155375923020198fe1de8b69b5db8b`, uncompressed Git blob `269acc9c1cbdb9a53f22b63f574d2c6c2bd8abcb`. Gzip is deterministic (-n -9), used solely for connector transfer. The uncompressed source is 43,422 bytes.

In Lean, `Terms L` is a finite list of pairs (exponent, coefficient), with pairwise distinct exponents required for multiplier tests. Every polynomial over the base field has such a representation; zero coefficients may be included. `eval` is the literal sum of coefficient times x^exponent. `diagonal` multiplies each coefficient by gamma at precisely its exponent. `SplitOrZero K ts` is the disjunction of all coefficients zero and absence of any root outside K. For a finite polynomial over K in an algebraic closure L, this is exactly complete splitting or zero, by ordinary factorization. The ambient type is a Lean.Grind.Field, K a subfield predicate. The theorem quantifies over every list of distinct exponents and coefficients in K, not just fixed test polynomials. `MultiplierUpTo` restricts every exponent to <=n; `Multiplier` requires all n. The coefficient field restriction on sequences is explicit.

`PureModel K p` records precisely the following field-theoretic inputs, independently justified by the paper proof for any imperfect separably closed K of prime characteristic p in its algebraic closure L:

- p>1, subfield closure under 0,1,addition,multiplication,negation and inversion of nonzero elements;
- Frobenius additivity, valid in characteristic p;
- every element of L has some iterated p-power in K (pure inseparability);
- every equation x^n=a with n>0 has a root in L;
- a missing pth power t in K;
- if x is outside K but x^p in K, then 1,x,...,x^(p-1) are linearly independent over K. Indeed the polynomial X^p-c with c=x^p is irreducible: a proper monic factor of degree m<p has next coefficient -mx, forcing x in K. This is the residue_indep assumption in the formal model, not an assumption of the classification or multiplier preservation.

Lean checks the consequences of these inputs. The existence of L, K=F_p(t)^sep, the field-characteristic Frobenius theorem, irreducibility/linear independence bridge and equivalence of outside-root absence with splitting are standard field-theory arguments in prose, not Lean constructions. In particular this is a full all-degree *conditional kernel classification* with transparent field-model assumptions, not an unconditional formal construction of a separable closure.

## Main checked theorems

- singleton_split: one isolated nonzero residue monomial forces splitting, using iterated Frobenius, residue evaluation decomposition and first outside depth.
- periodic_split, sparse_multiplier, parameter_multiplier: literal sufficiency of all claimed families.
- zero_repeat_obstruction, zero_forces_sparse: construct the three-term test and a genuine outside root of its diagonal image; exact bounded-domain combinatorial argument.
- four_term_determinant, cross_identity, initial_ratio_power: literal four-term nonsplit-preimage test and split binomial; determinant obtained by Frobenius descent and independence of 1,x, without assuming reciprocal preservation.
- nonzero_forces_recurrence: adjacent cross identities imply the common p-step ratio r^p.
- classified_extension, finite_classification, finite_extension_iff: constructive extension of every finite segment and exact equivalence with splitting preservation up to degree n.
- infinite_classification: for every K-valued gamma, multiplier iff sparse modulo p or everywhere nonzero with common p-step ratio r^p, r nonzero in K.
- nonzero_is_unit: reciprocal of any everywhere-nonzero multiplier is a multiplier.
- normalized_witness: for any r in K other than 0,1, existence of a normalized multiplier gamma with gamma_p!=1 and inverse multiplier, including p=2.

The last theorem uses gamma_i=(r^{-1})^{i mod p} r^i. The paper's group isomorphisms follow from the unique parameters gamma_0,...,gamma_(p-1),r and componentwise multiplication. The code checks the full classification and invertibility, not a separate formal group isomorphism object.

## Exact reproduction

```sh
gzip -dc sims/MultiplierClassification20.lean.gz > /tmp/MultiplierClassification20.lean
git hash-object /tmp/MultiplierClassification20.lean
# 269acc9c1cbdb9a53f22b63f574d2c6c2bd8abcb
lean --error=hasSorry -DwarningAsError=true /tmp/MultiplierClassification20.lean
```

Local Lean version 4.36.0-rc2; exit status 0. All 16 named axiom reports contain exactly [propext, Classical.choice, Quot.sound]. No sorryAx or custom axioms. The literal model does not depend on mathlib or the author A107 source. This formal companion strengthens the already internally verified original existential Q1 and the independently accepted companion classification; no new original question count is claimed.
