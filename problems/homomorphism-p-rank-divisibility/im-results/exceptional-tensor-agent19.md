# Exceptional-coordinate mixed-symmetry lemma (Agent 19)

**Status:** Strictly kernel-checked linear-algebra lemma; application to the group-theoretic `c >= 2` residual remains conditional.

## Exact lemma

Let `A` be an additive coefficient group with no 2-torsion. Let `Q(i,j,k)` be a three-index tensor and `E` an exceptional subset of the index set. Assume

1. `Q(i,j,k) = Q(j,i,k)` for all indices;
2. `Q(i,j,k) = -Q(k,j,i)` whenever at least one of `i,k` lies outside `E`.

Then

\[
 i,j\notin E\quad\Longrightarrow\quad Q(i,j,k)=0
 \qquad\text{for every }k.
\]

The proof uses the transposition cycle
\[
Q_{ijk}=Q_{jik}=-Q_{kij}=-Q_{ikj}=Q_{jki}=Q_{kji}=-Q_{ijk}.
\]
Every skew step is licensed because one of the two outer indices is outside `E`; the final equality and absence of 2-torsion force zero. The exceptional set need not be finite, and its cardinality is irrelevant to the vanishing statement.

## Connection to the residual-fixed-excess problem

In the `c=1` argument of `Residual fixed excess zero and one`, the tensor is
\[
Q(i,j,k)=\omega(b_i(c_j),b_k(v)),
\]
where `B=R/Z` is symplectic, `b_i` are the `B`-components of the action differences, and the pair-commutation equations give symmetry in the first two indices. The proof establishes the outer skew identity except when both outer indices are the unique exceptional coordinate. This lemma isolates the exact linear-algebra step and generalizes it to any exceptional set `E`.

For a proposed `c>=2` extension, if one can establish the same outer-skew identity whenever at least one outer coordinate is outside a set `E` of size at most `c`, then
\[
 b_i(c_j)=0\quad(i,j\notin E),
\]
because the vectors `b_k(v)` span `B` and the symplectic form is nondegenerate. Thus all possible nonzero pair-commutation obstructions are confined to the exceptional `E\times E` coordinate block. This is a genuine conditional reduction, not yet an injection bound for the full stratum set.

## A concrete module-level obstruction to the naive c=2 bound

The fixed-quotient length alone does **not** bound the number of active action coordinates by c. Let E=(C_3)^e, let R=F_3[E] with augmentation ideal I, and take the finite R-module

\[
N=(R/I^2)\oplus F_3,
\]

where the second summand is trivial. Then

\[
\dim_{F_3}(N/IN)=2,\qquad I^2N=0,\qquad 3N=0,
\]

but \(IN/I^2N\) has dimension e. The induced map

\[
E\longrightarrow \operatorname{Hom}_{F_3}(N/IN,IN/I^2N)
\]

has rank exactly e: each augmentation generator x_i sends the class of 1 in the first summand to the independent class of x_i, and kills the second generator. Thus for e>2 no choice of only two basis coordinates spans all first-order action directions, despite the fixed-quotient length being c=2.

The exact GF(3) row-reduction regression [exceptional_module_rank_agent19.py](../sims/exceptional_module_rank_agent19.py) verifies this for e=2,...,12, including the quotient dimensions and full action rank. This is a module-theoretic obstruction to the *naive* assertion |E|<=c; it is **not** a counterexample to the group theorem, because no compatible alternating bracket satisfying the full marked-centralizer hypotheses is supplied. Any c=2 proof must use additional bracket/orthogonality constraints, not just the two-dimensional coinvariant space.

## What is not proved

The group-theoretic step needed for `c>=2` is to construct such a bounded exceptional set from the action on `K_0` and prove the outer-skew identity outside it. The length-one classification supplies a single Jordan direction and hence one exceptional coordinate. For larger fixed excess, the module may have multiple Jordan chains and nontrivial higher augmentation layers; it is not justified to assume that the number of exceptional coordinates is at most `c`, or that vanishing of the `E\times E` block determines a tuple modulo `L`. In particular this lemma does not prove `|T| <= 3^{cq}`, does not close the `c>=2` critical-order cases, and does not change any original-problem or verified-solution count.

## Verification

- Lean 4.36.0-rc2, strict command `lean --trust=0 --error=hasSorry -DwarningAsError=true ExceptionalTensor19.lean`: PASS.
- `#print axioms tensor_vanishes_off_exceptional`: no axioms.
- The Lean source is self-contained and does not import untrusted project declarations.

Next mathematical step: derive the exceptional subspace from the augmentation filtration of `K_0`, then prove the skew hypothesis from equivariance and the orthogonality defining `K_0`. The decisive obstruction is the residual pairing `beta(I K_0,K)/Z`, which is automatic in the length-one case but not established for `c>=2`.
