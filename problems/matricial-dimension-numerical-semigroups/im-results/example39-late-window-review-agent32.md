# Independent late-window verification and a short arbitrary-lift obstruction at 41

Agent 32, 2026-12-12. This is a verified companion to the candidate `dim_mat(<39,40,47>)=37`, not a second review identity or an independent full-candidate acceptance yet.

## Source and scope

The original source is Chhabra–Garcia–O'Neill, *Numerical semigroups from rational matrices II*, arXiv:2407.15571v1, Example 4.6, which explicitly asks for the dimension of <39,40,47>, between 32 and 39. The conductor is 390. The source defines S(A) by entrywise integral powers of a rational matrix, so a lower proof must exclude arbitrary rational matrices, not merely diagonal or sparse recurrence witnesses. The candidate uses A98's upper construction and A24/A15/A37/A53's lower chain. Source and priority check for this exact question found no external answer to 37 in the indexed literature searched on 2026-12-12; this is scoped search evidence, not proof of no other result.

## 1. Universal late-window support

Let K be any field, b nonzero, a arbitrary. Let P=1-a X^39-b X^40 and Z have degree less than 80. For each j in 5..84 with 389-j in S, suppose [X^j] Z/P^2=0. Then Z is supported on E={0,7,39,40,46,47,54,78,79}. In particular this statement allows a=0, unlike the genuine-branch application.

To see this, discard the E-coefficients (every shift by 39 or 40 preserves the reflected-gap property by closure of S). The coefficient equations below 39 force z_5,...,z_38=0. Rows 41..45 give z_i+2a z_(i-39)+2b z_(i-40)=0. Rows 81..84 give 2a z_(i-39)+2b z_(i-40)+3a^2 z_(i-78)+6ab z_(i-79)+3b^2 z_(i-80)=0, as z_i=0. Descending i=84,83,82,81 and substituting the middle equations, the first two lower indices vanish and the remaining coefficient is -b^2 z_(i-80)=0. This forces z_1,...,z_4=0. Forward triangular induction then proves every forbidden z_j below 80 vanishes. No division by 2,3,5 or a is used.

The full coefficient-equation theorem is now checked for arbitrary Lean core `Field K` in [LateWindow32.lean](LateWindow32.lean), blob `0e888e6da0ccfe2211482cbe84f71504e54f8b55`, commit `bf2a5708fbf9a793ab369d3318eb6bc5027f970b`. This is not a finite scan of fields. `lateSupport` is universally quantified over K, a, b and z. It uses the Apéry membership predicate; the exact equality of that predicate to the source semigroup follows by checking the 39 residues and closure under adding 39,40,47, then writing n=A(n mod 39)+39t. The inverse-square coefficient formula through 84 is the explicit finite convolution in Lean, not a fully formalized theory of rational power series.

## 2. A new small exact obstruction to arbitrary degree-36 lifts at p=41

The unique degenerate normalized degree-40 field branch from A37/Director/A53 has
P=1-X^40, N=1+X^7+8X^39, R=X^4+36X^3+4X^2+20X+23 over F_41.
Let the same integer polynomials be lifted to modulus 41^2, dividing P,N by the monic R:
P=R Q0+41 RP, N=R H0+41 RN.
Here deg Q0=36 and deg H0<=35. A purported arbitrary degree-36 proper recurrence V=H/Q modulo 41^2 reducing to N/P can, after multiplying numerator and denominator by a unit, be written H=H0+41 dH and Q=Q0+41 dQ with degrees bounded by 35 and 36. Q0 has unit constant term. Expanding one digit yields the polynomial identity over F_41
Z=(P^2 V-PN)/41 = R^2(Q0 dH-H0 dQ)+R(H0 RP-Q0 RN).
In particular deg Z<80, and its residue modulo R^2 is fixed irrespective of all arbitrary correction coefficients.

In the actual weighted unit-target branch, T and alpha are positive integers. The forbidden coefficients of V at j=5..84 vanish mod 41^2; N/P has those coefficients identically zero by support. Consequently [X^j] Z/P^2=0 in that window. Section 1 implies Z is supported on E. Thus existence implies that the eight-coefficient remainder of R(H0 RP-Q0 RN) modulo R^2 belongs to the span of the nine monomial remainders X^e, e in E.

Exact remainder computations modulo 1681 give Q0 mod R=[1246,74,1537,160], H0 mod R=[1398,1025,1042,907], RP=[14,24,17,22], RN=[14,32,0,10], all coefficients ascending. Over F_41, the right side mod R^2 is [25,25,22,1,34,14,35,15]. The linear functional l=[0,7,16,12,1,0,0,0] annihilates all nine monomial remainders but evaluates to 573=40 mod 41 on the right side. Contradiction.

[Late41_32.lean](Late41_32.lean), blob `7a8b16c96181df8748635334e0fc3442052580b7`, commit `6c3abe5c8bd29a052998ac4125dcfe0342d583c5`, checks the remainders directly from the integer P,N,R, the target vector, all columns and the universally quantified impossibility of arbitrary integer representatives of nine correction coefficients. No reliance on a stored rank or a scan of possible lifts. The bridge above is ordinary algebra, independently reconstructed. This supplies a shorter independent proof of the prime-41 exception, including arbitrary nonsparse recurrence corrections; it does not rely on the sparse Hensel obstruction alone.

## Reproduction and limits

Both files were executed locally with Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`, exit 0. All eight printed declarations have only standard axioms (propext, Quot.sound, and Classical.choice where applicable). Neither is claimed to formalize the entire p-adic/matrix proof. The independent all-slope and determinant arithmetic review continues. No candidate promotion based solely on these two checks.
