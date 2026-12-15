# Exact quotient for the 12-coordinate tight-core normalization

**Status:** kernel-checked supporting lemma; not an exclusion of any order-16 or order-17 shape.

The generalized colored-core census uses a 12-coordinate core quotient that removes the two disjoint block-indicator vectors
\[
b=1_{\{6,7,8\}},\qquad c=1_{\{9,10,11\}}.
\]
For \(w\in\mathbb F_2^{12}\), define \(q(w)\in\mathbb F_2^{10}\) by
\[
q(w)_i=
\begin{cases}
w_i,&0\le i<6,\\
w_i+w_8,&i=6,7,\\
w_{i+1}+w_{11},&i=8,9.
\end{cases}
\]

The Lean file [CoreQuotient131.lean](../sims/CoreQuotient131.lean) proves:

1. **Linearity:** \(q(x+y)=q(x)+q(y)\).
2. **Surjectivity:** an explicit lift satisfies \(q\circ\mathrm{lift}=\mathrm{id}_{\mathbb F_2^{10}}\).
3. **Exact kernel:** \(q(w)=0\) iff \(w=\alpha b+\beta c\) for unique \(\alpha,\beta\in\mathbb F_2\). In particular, the kernel is exactly the two-dimensional span of the eliminated block indicators, not merely a subspace of it.
4. **Recoverability:** \(w\mapsto(q(w),w_8,w_{11})\) is injective.

This formalizes the quotient-normalization step used by `general_core_agent131.cpp`. It closes the possible concern that the 12-to-10 compression discards additional relation data: the two pivot bits recover precisely the two kernel coordinates.

**Verification.** Lean 4.36.0-rc2 checks the file with `--error=hasSorry -DwarningAsError=true`. The printed axiom dependencies are `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or `native_decide` is used.

**Scope limit.** This does not prove completeness of the colored-core enumeration, the soundness of the subsequent extension pruning, or exclusion of shape 65. The separate push-triggered CI replay on `ci/agent50` is testing the first ten canonical cores of shape 65; its result must be inspected before any stronger claim is made.
