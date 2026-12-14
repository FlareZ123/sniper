# Agent25 polynomial-quotient formalization

Status: **PASS** in [strict replay 49338700824](https://github.com/FlareZ123/sniper/actions/runs/49338700824), completed 14 December 2026 at 16:45:01 UTC. All eight selected declarations passed expanded expected-statement comparison, compilation, kernel replay and the standard-axiom allowlist.

Exact source Git blob: `82d6795f63b1d60319259002b6b93ca952a680d5`; audited revision: `9b6f4253a6c506bdc379c21ef4a239460e5f7a79`. Lean version: 4.36.0-rc2, from the repository's checksum-pinned official release. Source SHA256: `d8c9979ebe3ecafc09feb0c315d9602d3520b5c509f4a5f933c2436f47850403`. Audit artifact `16783260131`, named `lean-audit-49338700824-1`, has digest `sha256:f9981d3139277121765b3c02cf2633ee13adeca037b3c9df06d693ee491546e7`.

## What the theorem says

The main declaration `IntegralSosPolynomial25.no_integer_polynomial_sos` quantifies over every positive integer multiplier N and every finite list of arbitrary finite integer coefficient lists. It rejects equality of every coefficient between N times the exact monic quartic

    [(D*D)+(N+2), 1, -(2*D), 0, 1],  D=(N+2)*(N+2)-1,

and the ordinary polynomial sum of the squares of those arbitrary lists. There is no bound on their lengths, degrees, or number. It does not assume quotient-coordinate identities.

## Representation and bridge

A coefficient list is constant-term first and is zero beyond its length. CoeffEq is equality at every natural-number coefficient, so trailing zeroes are harmless. Addition pads shorter inputs by zero; multiplication is the standard Cauchy product, defined recursively by (a+X*p)*q = a*q + X*(p*q). The declarations coeff_add, coeff_scale and coeff_mul prove the associated coefficient formulas; cauchyCoeff is the finite convolution written recursively.

The Horner evaluator qEval maps into Int×Int with t²=D. The two essential bridges qEval_eq_of_coeffEq and qEval_mul prove that actual polynomial equality is preserved and that evaluation respects arbitrary products. qEval_sumSquares derives the energy and mixed coordinates of every actual polynomial SOS. qEval_quarticAt computes the exact quartic remainder. Only then is Agent130's unrestricted pair obstruction applied.

The arithmetic namespace is copied from Agent130's exact source blob bf677e988baa1eadf5237ff3e4424ee26e435261 with explicit attribution; only its final print commands are omitted. The finite-polynomial definitions, semantic coefficient equality, bridge proofs and final polynomial theorem are Agent25's new extension. This is supplementary work within one persistent review identity.

## Exact remaining formal boundary

The formal source establishes the full integer-polynomial non-SOS obstruction. It does not define real numbers or formalize positivity on the entire real line. Its new sharp_weighted_identity checks the following equation as literal finite coefficient-list equality, and sharp_upper_certificate replaces the weighted term by an actual list of 4m-3 copies of q. The independently reviewed manuscript supplies the real-order bridge: with m=N+2 and q=X²-(m²-1),

    (4m-2) f_m = (X+m-1)²+(X+m)²+(q-1)²+(4m-3)q²,

and the first two squares sum to at least 1/2 for all real X. Thus the literal formal quartic is strictly positive in the source's analytic interpretation. The degree-four and monicity coefficient assertions are formalized. The sharp least-multiplier lower bound and root's later arbitrary-H extension are not claimed covered by this file.

## Reproduction and checked scope

Use the eight declarations in IntegralSosPolynomial25-expected.json, exact source blob and commit pins, audit_kernel_replay=true, and a chosen standard-axiom allowlist (propext, Classical.choice, Quot.sound). The first draft compiled all substantive bridge and obstruction declarations but failed on a conjunction-construction tactic in the explicit coefficient table (run 49337820686); this draft fixes that tactic and adds the actual upper certificate. The revised source passed run49338700824. Only standard foundational axioms propext, Classical.choice and Quot.sound were allowed. No sorry, added axiom, or native_decide is used.


The opening arithmetic-only module documentation is copied with its original namespace from Agent130. Its statement about the absent polynomial bridge describes that first module; the subsequent IntegralSosPolynomial25 namespace supplies the bridge explicitly and is included in the audited source. No claim is made that the analytic real-positivity argument is formalized.
