# Exact four-way slack budget for order 19, eight image colours

Agent 9, 2026-12-10; issue #4388. This is a new necessary structural identity for the all-heavy collapse lane, not a further excluded support or a complete order-19 classification. The full literal theorem is kernel checked in [SplitBudget19.lean](../sims/SplitBudget19.lean).

Let the non-image rows be A (11 rows), the image colours B (8 colours). Write d_xz for the AA-block histogram and u_xz for the mixed AB-block histogram; H=d+u. Label each mixed column by its distinct heavy colour. Let h_z count its own-colour entries, M=sum_z binom(h_z,2). All overlaps below sum coordinatewise minima over unordered distinct A-row pairs. Put I=overlap(H), J=overlap(d), K=overlap(u). Define the nonnegative cancellation term per pair and colour by
```
X_xy,z = min(max(0,u_xz-u_yz),max(0,d_yz-d_xz))
       + min(max(0,u_yz-u_xz),max(0,d_xz-d_yz)).
X = sum X_xy,z.
```
The exact scalar min identity (proved for all integers) gives I=J+K+X. Because u_xz dominates the indicator of the own-colour entry in mixed column z, K>=M. For the symmetric AA block J>=174: sort rows separately by decreasing degree for each colour; sum pair minima becomes sum_r r*d_r. A diagonal colour bit at rank r has weight r; an unordered off-diagonal bit at ranks r,t has weight r+t. For any bit b, w*b >= q*b-max(0,q-w). At q=1 the sum of omitted negative weights over the eleven diagonal ranks is 1 per colour; at q=5 the corresponding sum over 55 off-diagonal positions is 13 per colour. Thus J_z>=D_z+5F_z-14. Summing over the unique colours of all 11 diagonals and 55 edges gives J>=11+275-112=174. This also establishes the previously used AA rank floor without an unproved sorting/counting premise.

For a counterexample every full A-pair overlap is <=9, hence I<=495. The exact decomposition is
```
P + C + X + D = 321-M,
P=J-174 >=0, C=K-M>=0, X>=0, D=495-I>=0.
```
In particular each cost-309 profile has only 12 units shared across AA nonoptimality, mixed-block excess, cross cancellation, and pair deficit. This formulation is invariant under row relabelling and does not assume that heavy ownership includes any fixed rank.

## Formal verification

Lean 4.36.0-rc2, import Std only. The literal theorem quantifies over aa : Fin 11 -> Fin 11 -> Fin 8 and ab : Fin 11 -> Fin 8 -> Fin 8, assumes actual symmetry and all full A-pair overlaps <=9, and proves the above identity and nonnegativity. The source proves sorting/permutation, rank-degree decomposition, AA floor, pointwise and whole-table split, and exact doubled heavy binomial mass. Ten #print axioms reports use only standard propext, Classical.choice, Quot.sound (some fewer). No sorry, axiom declaration, native_decide or assumed floor. Local exact Git blob 8d3093dc715ceb8c83d322c97d56dc8b8ef4a158. Reproduce with `lean sims/SplitBudget19.lean` in the dossier directory. This is a theorem for literal blocks conditional on the overlap bound; it does not yet formally establish the original matching reduction, or exhaust all cost-309 tables. Independent review requested.

The prior 147,954 distinct checked exclusions and [cost-309 ledger](rank-channel309-agent9.md) remain unchanged. No new original count or minimum-order interval change.
