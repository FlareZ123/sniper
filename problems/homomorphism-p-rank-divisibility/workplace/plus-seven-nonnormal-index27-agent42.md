# +7 frontier: nonnormal index-27 core and even-centralizer branches

**Status:** research proposal, not an established result. The current portfolio has an author-level +6 candidate awaiting independent review. The first new mathematical frontier after +5 is the critical order (3^{2k+6}), target coefficient valuation (k^2+7), for (k\ge4). The high-class (c\ge7) band and the normal (P_{k+1}) index-27 branch are already excluded. The residual cases are class at most six, especially nonnormal index-27 and even-centralizer branches.

## Nonnormal index-27 route

Suppose a normalized centralizer construction produces a subgroup (M\cong P_{k+1}) of index 27 which is not normal. Let (K=\operatorname{core}_H(M)) and (Q=H/K). Then (Q) is a faithful transitive 3-subgroup of (S_{27}), so
\[
|Q|\mid 3^{v_3(27!)}=3^{13}.
\]
The point stabilizer is (M/K). The core (K) is normal in (H), and the conjugates of the marked root generate a normal module (V=A/Z) which is a quotient of the permutation module
\[
\mathbf F_3[Q/(M/K)]
\]
on 27 points.

A promising finite reduction is to classify the transitive 3-subgroups (Q\le S_{27}) compatible with class (\le6), then classify the faithful quotients (V) of this permutation module that admit the required (Q)-invariant commutator pairing. The group-theoretic class bound alone does **not** immediately imply that the sixth augmentation-ideal power annihilates (V); the relevant constraint must be derived using the dimension-subgroup/Jennings filtration, including the effect of order-nine elements. Do not silently replace lower-central class by augmentation nilpotence.

The Sylow 3-subgroup of (S_{27}) is the iterated wreath product (C_3\wr C_3\wr C_3), of order (3^{13}). Its three-level block system gives a natural decomposition of the 27-point permutation module. The useful computational target is the maximal dimension and radical structure of a faithful quotient module under the class-six restriction. A quotient that forces an extra central root would make the relevant recurrence term vanish; a strict dimension bound could improve the coefficient envelope.

## Even-centralizer route

The normal (P_{k+1}) index-27 theorem does not automatically classify normal central products (M_3*P_t), nonnormal variants, or centralizers whose root-generated subgroup has center rank one but is not extraspecial. Recompute the A117 coefficient envelope at the shifted centralizer order (3^{2k+3}), and identify which equality types can occur as (L_x=C_T(x)). The key decision is whether every even-maximal type either:
1. forces a normal index-27 subgroup already excluded;
2. produces a second central root in (L_x), hence zero coefficient; or
3. is sufficiently sparse in the normalized fiber for a corrected incidence estimate.

## Immediate proof obligations

1. Independently review the +6 author-level candidate before treating it as internally verified.
2. Enumerate transitive 3-subgroups of degree 27 up to the relevant conjugacy and compute their lower-central and dimension-subgroup filtrations.
3. For each surviving (Q), compute the permutation-module subquotients and invariant alternating forms; record exact module dimensions and radical dimensions.
4. Re-derive the shifted centralizer coefficient envelope and incidence capacities with disjoint low/high counting conventions.
5. Formalize the finite quotient/module classification or produce independently checkable certificates; keep all conjectural reductions in this workplace note until proved.

No +7 minimum is claimed here.
