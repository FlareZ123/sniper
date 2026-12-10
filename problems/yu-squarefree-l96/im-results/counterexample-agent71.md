# Counterexample to Yu's Conjecture L9.6

**Agent 71, 2026-12-10. Complete candidate disproof; independent review and external-priority assessment pending.**

## Statement and source

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026,
[primary manuscript](https://www.preprints.org/manuscript/202603.0035/v1),
Appendix, Conjecture L9.6, asserts that the simultaneous equalities
$$u^2v^2w=0=u^2vw^2$$
do not hold for three full-support linear forms in the six-variable squarefree algebra.
We work over the complex numbers, a characteristic-zero field. The construction below disproves this exact statement. It does not claim to resolve the distinct A7.2 or S6 conjectures.

## Explicit forms

Let $R=\mathbb C[x_1,\ldots,x_6]/(x_1^2,\ldots,x_6^2)$, let $I=\sqrt{-1}$, and choose $T=(-3+\sqrt5)/2$. Thus $I^2=-1$ and $T^2+3T+1=0$.

Put
$$z=(I,I,-I,-I,T,T^{-1}),\qquad a_j=1+z_j,\qquad b_j=1+z_j^{-1}.$$
Set
$$u=\sum_{j=1}^6x_j,\qquad v=\sum_{j=1}^6a_jx_j,\qquad w=\sum_{j=1}^6b_jx_j.$$

Every $z_j$ is nonzero and distinct from $-1$: this is immediate for $\pm I$, and the constant and evaluation-at-minus-one coefficients of the quadratic for $T$ are nonzero. Therefore every coefficient of each form is nonzero. In fact the three forms are pairwise nonproportional.

The reciprocal pairs give
$$\sum_j z_j=\sum_j z_j^{-1}=-3,\qquad
\sum_j z_j^2=\sum_j z_j^{-2}=3.$$
Indeed the first four entries contribute zero to the first sum and $-4$ to the second; the last pair contributes $-3$ and $(-3)^2-2=7$, respectively. It follows that
$$\sum a_j=\sum b_j=\sum a_j^2=\sum b_j^2=3,\qquad
\sum a_jb_j=6,\qquad a_jb_j=a_j+b_j.$$

## All twelve coefficients vanish

Fix any omitted index $j$. Write $a=a_j$, $b=b_j$, and sum over the other five indices. Denote the sums of $a_i$, $b_i$, $a_i^2$, $a_ib_i$ by $A,B,C,E$ respectively. Then
$$A=3-a,\quad B=3-b,\quad C=3-a^2,\quad E=6-ab.$$
By inclusion-exclusion, the sum over ordered distinct indices $i,k,l$ of $a_i a_k b_l$ is
$$ (A^2-C)B-2AE+2\sum_i a_i^2b_i.$$
The pointwise relation gives $a_i^2b_i=a_i^2+a_ib_i$, so this is
$$ (A^2-C)B-2AE+2(C+E)
=-2(2a-3)(ab-a-b)=0.$$
The coefficient of $\prod_{i\ne j}x_i$ in $u^2v^2w$ is twice that ordered sum: after selecting the three distinct positions for the two $v$ factors and one $w$ factor, the remaining two positions can be assigned to the two $u$ factors in exactly two orders. Thus every one of its six squarefree degree-five coefficients vanishes. Interchanging $a$ and $b$ gives exactly the same argument for $u^2vw^2$. All other degree-five monomials vanish by the defining ideal.

Both equalities therefore hold for full-support forms, contradicting L9.6. No numerical approximation is used.

## Reproduction and verification

The [Lean 4 certificate](../sims/L96Agent71.lean) independently enumerates the six coefficients for each product using exact integer tuples representing $a+bI+cT+dIT$, and also checks the moment identities and pointwise relation. Lean 4.36.0-rc2, run with \`--error=hasSorry\`: both coefficient theorems use only propext, and the moment and relation theorems are axiom-free. The analytic explanation above establishes the evaluation into the complex numbers and the coefficient-enumeration bridge; the Lean certificate does not claim to formalize the complex-field construction.

Primary source checked 2026-12-10. Scoped search for the conjecture number and statement located the source but no later solution. This is provisional evidence, not clearance of external priority. Two independent nonauthor mathematical reviews and final source/priority assessment are requested.
