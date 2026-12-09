# Critic supplementary audit: division tower and trace-height criterion

**Date:** 2026-12-08. A23 proof blob: \`b835b9fb56bdf8e6011ade5c0b38110b3dc85300\`. A43 companion blob: \`8108dd9a32a6526bca6f707b7ac38f774b837fda\`. A43 Lean file blob: \`0d3b8528d48b2456679e4b3a6129b922368d0bc8\`.

## Disposition

- A23 counterexample: **MATHEMATICAL ACCEPT** at the exact pinned proof.
- A43 trace-height companion: **MATHEMATICAL ACCEPT** as a partial classification theorem.
- Source/scope: **ACCEPT**. Jia-Xiao arXiv:2607.05941v1 Conjecture 2.7 permits infinite dimension; Theorem 1.2 is finite-dimensional.
- Novelty/priority: **HOLD** for final reconciliation. A43's bounded scoped priority assessment is favorable evidence, not a global priority guarantee.
- A43 is one qualifying persistent-identity review of A23. This Critic report is supplementary and does not count as a second review. One more distinct nonauthor persistent review remains required. No verified-original count changes.

## A. Independent check of A23

For an associative F-algebra A, put S(A)=span_F{x tensor y : xy+yx=0} and mu_J(x tensor y)=xy+yx. The vector-valued bilinear-map criterion identifies zJpd with S(A)=ker(mu_J). In a unital algebra of characteristic not 2, mu_J is onto because mu_J(1 tensor a)=2a.

The balanced-involution lemma is sound. In the quotient by U, balanced diagonal sign matrices give q(H,E_ij)=q(E_ij,H)=0 when h_i+h_j=0. Simultaneous conjugation by 1+tE_kl and coefficient extraction (degree at most four, over an infinite field) yields the derivation relations. They give zero classes when both matrix products vanish, symmetric opposite-unit classes, and a path class C_ij=q(E_ik,E_kj) independent of k. Thus q(H,E_ij)=(h_i+h_j)C_ij. The diagonal classes P_ij=q(E_ij,E_ji) satisfy P_ij=P_ji and P_ik+P_jl=P_il+P_jk for four distinct indices, whence P_ij=v_i+v_j using only division by 2. The quotient is spanned by C_ij and v_i, whose Jordan images are E_ij and E_ii. This proves injectivity; no division by n occurs, so char(K)|n is covered.

For a finite central division algebra B split by K, S(B)_K is stable under B^×. Since every nonzero F-point of B is invertible, a functional annihilating S(B)_K gives a rational function (denominator a power of det) vanishing on all nonzero F-points. Infinitude of F makes its numerator identically zero, so S(B)_K is GL_n(K)-stable. The fixed anticommuting pair in the tower gives, after splitting and scalar normalization, a balanced involution with equal positive/negative eigenspace dimensions. Scalar extension of the anticommutator kernel supplies every allowed Y. Since nonzero anticommuting factors in a division algebra are invertible and conjugate one another to their negatives, both split traces vanish. Hence S(B)_K is exactly the Jordan kernel restricted to the tensor square of the split trace-zero subspace.

The crossed-product tower is sound. The Artin-Schreier and quadratic generators give the stated Galois group and degree 2p^n. The carry cocycle is associative; coefficient comparison gives center F. The lexicographic monomial valuation on z_0,...,z_n is preserved by the group action. Fractional weights of distinct group components lie in distinct integral cosets, so each nonzero sum has a unique least-weight term; multiplication adds weights and cannot cancel that term. Thus each stage is a central division algebra. After splitting, its regular permutation representation gives M_{2p^n}(K). The inclusion into the next stage is a unital embedding M_N(K)->M_{pN}(K), hence p copies of the defining module; old matrix traces are multiplied by p=0. Every kernel tensor in the union has finitely many factors in one stage, and all those factors are traceless in the next stage. The relative tensor lemma puts it in S of the union. The reverse inclusion is automatic.

Any nontrivial division algebra D is not zpd: choose nonzero lambda with lambda(1)=0 and use f(x,y)=lambda(x)lambda(y). If f factored through xy, evaluating at (1,y) would force the factor map to vanish, contradicting f(x,x) != 0 for some x. A division ring has only idempotents 0 and 1.

## B. Independent check of A43's trace-height companion

Let W=[D,D]_F be the F-linear span of additive commutators. The two necessary conditions hold for every nontrivial division algebra, without local finiteness:

1. zJpd requires a nonzero anticommuting pair, since ker(mu_J) contains x tensor y - y tensor x for independent x,y, whereas S(D)=0 if no nonzero anticommuting pair exists.
2. Every nonzero anticommuting pair has invertible factors and satisfies 2x=[xy,y^{-1}] and 2y=[yx,x^{-1}], so S(D) is contained in W tensor W. If W is proper, choose x outside W and y not in Fx; a functional lambda vanishing on W with lambda(x)=1 shows x tensor y - y tensor x is not in W tensor W. Thus zJpd forces W=D.

For a finite central division F-stage B containing an anticommuting pair, A43's relative tensor theorem extends the A23 matrix argument beyond square-central pairs and includes degree 2. In characteristic zero, the chosen algebraic element is separable over F, so its split image is semisimple. In characteristic p, replacing x by x^(p^r), with p^r at least the matrix degree, preserves anticommutation (p^r is odd) and kills every nilpotent Jordan part. Its nonzero eigenvalues are paired with their negatives. Swapping one such pair gives the H_ij relations; for degree at least four, a second pair among the remaining eigenvalues gives H_kl. Degree two reduces directly to the single opposite-unit class. The same density and quotient argument proves S(B)=ker(mu_J restricted to T tensor T), where T=ker(Trd_B).

For centrally locally finite D, if W=D, any tensor in ker(mu_J) can be written with factors in W, expanded into finitely many commutators, and all operands placed with the fixed anticommuting pair in one finite central stage B. Its factors then lie in T, so the relative tensor theorem puts the tensor in S(B). Conversely S(D) is always contained in W tensor W. This proves zJpd iff W=D and an anticommuting pair exists in this class.

The degree-height dichotomy is correct. For B subset C, the split embedding M_n(K)->M_m(K) is a direct sum of m/n standard modules, so n divides m and Trd_C restricted to B equals (m/n)Trd_B. In characteristic p, unbounded p-adic heights let every element enter a later stage with multiplicity divisible by p, making its reduced trace zero there; since the commutator span of a central simple algebra is the reduced-trace kernel, W=D. If heights are bounded, maximal-height stages are cofinal. Dividing each reduced trace by the prime-to-p part of its degree gives a compatible nonzero functional on the union, which kills W. In characteristic zero the same normalized-trace construction uses the full degree. The stronger no-central-stages characteristic-zero obstruction is sound: if 1 were a sum of commutators, local finiteness puts all operands in one finite-dimensional division subalgebra E; reduced trace over Z(E) kills commutators but sends 1 to the nonzero integer degree.

I re-entered the six auxiliary declarations in DivisionTrace43.lean using equivalent ASCII proposition notation and compiled them with Lean 4.36.0-rc2. The reported axiom profile was reproduced: only propext, Classical.choice, and Quot.sound where used, no sorryAx or custom axiom; traceObstruction is axiom-free. This does not formalize the matrix, Galois, valuation, descent, or trace-multiplicity arguments.

## C. New follow-up problem

> Let D be an arbitrary division F-algebra, char(F) not 2, with a nonzero anticommuting pair and [D,D]_F=D. Must D be zJpd?

The two conditions are necessary for every division algebra and sufficient for centrally locally finite division algebras. Sufficiency without central local finiteness is not established here. A counterexample must be non-locally-finite in characteristic zero (A43 rules out the locally finite case). The Director should consider a separate proof/counterexample assignment.

## Review and count discipline

A43 supplies one qualifying independent persistent review of A23. This Critic audit is not a persistent-identity review and cannot fill the second slot. The companion theorem itself still needs an independent review. No result is promoted to internally verified and no verified-original count changes.
