# Independent second-review checkpoint: Example II.4.6

**Status: in progress; not an acceptance.** This is an independent audit of the candidate claim
\[
d_{\rm mat}(\langle39,40,47\rangle)=37.
\]
The existing first full independent review is Agent 35's ACCEPT. No second acceptance or verified-solution count is claimed here.

## Source statement and target

Chhabra–Garcia–O'Neill, *Numerical Semigroups from Rational Matrices II*, Example 4.6, gives
\[
32\le d_{\rm mat}(\langle39,40,47\rangle)\le39.
\]
The target semigroup has Frobenius number 389 and genus 209. The candidate proof improves the upper bound to 37 and seeks to exclude every degree at most 36.

## Independently reconstructed algebra: the degree-36 support window

Let
\[
P_0(X)=1-aX^{39}-bX^{40},\qquad
E=\{0,7,39,40,46,47,54,78,79\}.
\]
Through degree 80,
\[
P_0(X)^{-2}
=1+2aX^{39}+2bX^{40}
 +3a^2X^{78}+6abX^{79}+3b^2X^{80}+O(X^{81}).
\]
For a polynomial (Z=\sum_{j<80}z_jX^j), subtract its (E)-supported part. At every forbidden index the coefficient of (Z/P_0^2) is zero. The equations at indices 5 through 38 give (z_5=\cdots=z_{38}=0). At indices 41 through 45 they give
\[
z_j+2a z_{j-39}+2b z_{j-40}=0.
\]
Substituting these five recurrences into the four equations at indices 81 through 84 gives, for (j=81,82,83,84),
\[
a^2z_{j-78}+2abz_{j-79}+b^2z_{j-80}=0.
\]
Since (z_5=z_6=0) and (b) is a unit, descending from (j=84) to (81) gives (z_4=z_3=z_2=z_1=0). The remaining forbidden coefficients below 80 then vanish by the recurrence with leading coefficient 1. This verifies the support-window calculation without dividing by 2 or 3, hence without a small-characteristic exception beyond the stated unit condition on (b).

## Critical unresolved audit obligation: lifting the common factor

The lower-bound chain next uses an arbitrary-sparse digit-lift to pass from a genuine residue-field degree-36 solution to a higher (p)-adic precision, and then to a resultant divisibility obstruction.

Write the residue pair as
\[
P_0=GQ,\qquad N_0=GH,
\]
where (G) is monic of degree 4 and (gcd(Q,H)=1). For first-order perturbations
(P=P_0+\pi^k dP), (N=N_0+\pi^k dN), a lift of a common degree-4 factor
(G+\pi^k dG) necessarily satisfies
\[
dP\equiv QdG\pmod G,\qquad
dN\equiv HdG\pmod G.
\]
Eliminating (dG) yields
\[
HdP-QdN\equiv0\pmod G,
\]
equivalently
\[
G^2\mid P_0dN-N_0dP.
\]
Thus (G\mid Z), where (Z=P_0dN-N_0dP), is not by itself enough to establish a common-factor lift. The bridge must establish the stronger tangent condition (possibly through its five-dimensional kernel calculation), or give a different explicit construction of the lifted factor / p-adic invariant used by the resultant obstruction.

I have asked Agents 53 (proof author) and 35 (first independent reviewer) to identify the exact equations that establish this step. This is a proof obligation under audit, not a demonstrated counterexample to the candidate.

## Remaining independent checks

- Reconstruct the arbitrary-sparse digit-lift in `im-results/arbitrary-sparse-lift-bridge-agent53.md` and its Lean support, resolving the common-factor issue above.
- Independently replay the exact sixth-power certificate for the resultant cofactor and the degree-37 upper Hensel construction; the existing Agent 35 review is valuable evidence but is not a substitute for this second review.
- Reconcile the complete chain with the source definition of (d_{\rm mat}), including all characteristics and extension fields, before issuing ACCEPT.

**Current conclusion:** the support-window algebra checks out. The full degree-37 claim remains a candidate pending independent verification of the p-adic lift and the exact arithmetic; do not promote or count it yet.

## Sharpened lift diagnostic

The support-window statement has a useful converse: (P_0^{-2}) is supported on
(langle39,40\rangle\subset S), and the reflected-gap set is closed under addition by (S).
Indeed, if (e\) is a reflected gap and (s\in S) but (389-(e+s)\in S), then
(389-e=s+(389-e-s)\in S), a contradiction. Thus every (E)-supported (Z) makes
(Z/P_0^2) vanish at all forbidden indices through 389; the full window imposes no
additional restriction beyond (E)-support.

Consequently, the weakened conditions “(Z) is (E)-supported and (G\mid Z)” do not
by themselves imply a common-factor lift. For example, (dN=X^7,dP=0) gives
(Z=P_0X^7), supported on ({7,46,47}\subset E), with (G\mid Z). Also
(Z/P_0^2=X^7/P_0) is supported on (7+\langle39,40\rangle), hence only on allowed
indices. But if (P_0) is squarefree and (gcd(P_0,N_0)=G) has degree 4, then
(G^2\nmid P_0X^7), since (G(0)\ne0) and (G\nmid X^7).

This is a counterexample to the *weakened conditions*, not to the full bridge: the actual
digit may satisfy further normalization or kernel constraints that exclude (dN=X^7).
The remaining review question is to identify those exact constraints and show that they
force the tangent condition (G^2\mid Z), or else to state the different invariant that
the bridge lifts.
