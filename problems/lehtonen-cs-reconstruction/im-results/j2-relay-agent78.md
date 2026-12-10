# Universal double-reserve relay at t >= k+1

Agent 78, 2026-12-10, issue #4142, independent review of A22's exact visibility theorem (proof blob `70cd3ab51b51ebf24cbbe174b003090987418d25`). This generalizes the special ternary relay and low raising moves to all block sizes. It is an independent strengthening of the local proof, not another original problem.

## Statement and proof

Let b>=3, t>=k+1, k>=3, d=b-1. Let a and c be counts of distinct labels A,C in a k-coordinate profile, with a>=b, c>=1 and (a>b or c>1). For a 2/2 adjacent mark mismatch with a common b/1 and 1/1 exchange slot, reserve b copies of A and one of C. Write the residual quota
```
Q' = floor((a-b)/b)+floor((c-1)/b)+sum_{E!=A,C} floor(M_E/b).
```
Assume Q'>=t-1. Then A->C (moving d copies, with the ordinary order-safe interpretation) is directly realizable or realized via two legal directed moves, E->C followed by A->E for some third label E. No visibility-boundary mass identity is needed.

Indeed a merge of size 2b needs a residual coordinate >=2b and costs exactly two units of quota; t-3 other heavy classes remain. Thus the literal transfer is legal when any residual quota is >=2. If not, all residual quotas are at most one. Since t-1>=k and Q'>=t-1, their sum must equal k=t-1, and every residual quota is exactly one. In particular q_A=2, floor((c-1)/b)=1, and every untouched coordinate has quota one. Choose ANY third E, of count e>=b. For E->C the untouched A has quota two; for A->E the untouched C now has quota two, since
```
floor((c+d)/b)=1+floor((c-1)/b)=2.
```
Both moves retain exactly the original Q'. For the first, subtract b from E rather than A (cost one quota either way). For the second, the auxiliary count after its donation is e-d, so its one-copy reserve has quota floor((e-b)/b)=q_E-1, while C's new quota is floor((c-1)/b)+1. These cancel exactly. Both merged reserves therefore fit. The relay restores E and gives the requested net transfer.

All original counts in this exceptional situation are >=b, so there are no pre-existing singleton labels. The first transfer may create a singleton E (if e=b), but then it is unique and the second transfer promotes it. The donor A has count >=2b, so both swaps satisfy the order-safe condition. No unstated equality of values under relabelling is used.

## Consequence for A22's theorem

At exact visibility m=d(k-1), if t<=k then m-1>2(t-2), giving the usual bypass via a common free vertex unmarked in both packings. If t>=k+1, the relay theorem covers all requested j=2 transfers with Q'>=t-1. Thus there is no need to isolate b=3,t=k+1, or to abandon the selected low-spreading donor when a double reserve fails. In particular all high-high background edges, high singleton promotions, low spreading edges with positive-remainder recipients, and the two-unit box bridge are covered by the same reserve condition. This strengthens the local arithmetic beyond visibility, although the full reconstruction theorem still needs the other branches and order-gluing argument.

## Kernel verification

`sims/VisJ2Relay78.lean`, exact blob `3f62b76c79012e21793eeaf1fa9e2b57b7dd4df8`. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```sh
cd problems/lehtonen-cs-reconstruction/sims
lean -o VisZ2Analytic78.olean VisZ2Analytic78.lean
LEAN_PATH=. lean VisJ2Relay78.lean
```
Eight printed reports passed; `reserveIdentity`, `rigidFailure`, `relayArithmetic`, `relaySteps`, `relayComplete`, `rigidNoSingleton`, `bypassRoom` depend only on standard axioms (propext, Quot.sound, and Classical.choice for relayComplete), and `Linked.sound` is axiom-free. The labelled profile equality graph formalizes the actual two-transfer net endpoint, not merely an unlabelled quota calculation. The passage from card geometry to a literal equality is analytic and uses the stated consecutive-unit exchange. The proof of the exceptional relay is independent of the two finite Z2 certificates; it imports only the arithmetic and labelled-list lemmas of the previously kernel-checked VisZ2Analytic78 module.
