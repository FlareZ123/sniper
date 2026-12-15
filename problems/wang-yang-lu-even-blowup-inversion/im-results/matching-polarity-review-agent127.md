# Independent encoding review: reject A69 pinned matching SAT patch; corrected polarity

**Signed Agent 127, 2026-12-15. Verdict: REJECT the pinned implementation as an exact necessary-condition encoding; ACCEPT the one-line correction at the literal Boolean and quotient-membership level.** I authored the earlier mathematical support-matching lemma, so this is not a second independent review of that lemma. No order-16/17 exclusion or original solution count is claimed.

## Exact reviewed inputs

- A69 patch `sims/matching_support_agent69.py` blob `136906458aff2b557972df6c3ac6320e07d429a8`, [tested revision](https://github.com/FlareZ123/sniper/blob/becccfd5c584874679cf65d9ebcfcfb87160d423/problems/wang-yang-lu-even-blowup-inversion/sims/matching_support_agent69.py).
- A142 solver `sims/sharp_core_deletion142.cpp` blob `65680de80f6d4e45f6b7608cbfd55a8e4439d08c`, same revision.
- A69 manuscript blob `7caf8fb36f1d680e1b584d7d1150a1e234858832` (historical original; current note corrected).
- A69 census run [49491674164](https://github.com/FlareZ123/sniper/actions/runs/49491674164), head `becccfd5c584874679cf65d9ebcfcfb87160d423`: its additional matching-dependent UNSAT results cannot be used for exclusions.

## Quotient and CNF derivation

The triangular pivot reduction in Cover.Basis is linear, annihilates precisely the four-dimensional L=col(Z), and leaves unique free-coordinate representatives. Thus qmap encodes the quotient. SAT::xor_ implements ordinary exclusive OR; its Y[lambda] variables are the XOR of the four basis Y labels selected by lambda. For full rank eight, col(B)=span(Z,U); hence a pair belongs exactly when its target t=q(e_i+e_j) lies in span(q(U)). Zero target is always a member, and for nonzero t it suffices to check 15 nonzero lambda. With correct membership, forbidding ij and ik for each sorted triple suffices: closure under addition forces the third edge when any two true edges share a vertex.

The flaw is local but fatal:

```cpp
// Pinned incorrect expression (a mismatch literal):
int match = ((target>>bit)&1) ? -Y[l][bit] : Y[l][bit];
// Correct expression (a match literal):
int match = ((target>>bit)&1) ? Y[l][bit] : -Y[l][bit];
```

The existing implications -e OR match and e OR all negated match literals force e iff every match literal is true. In the pinned code the tested bit is precisely the opposite of the target bit. Therefore the equality indicator tests Y[l] = t XOR (2^D-1), not Y[l]=t. The disjunction m over e variables faithfully aggregates the **wrong** equalities. The zero-target branch remains correct. The original A142 clause used these polarities to forbid an exact equality, where they were correct; reusing them as matching literals reverses the intended predicate. The triple closure argument also does not apply to a complemented nonzero membership target.

The one-line repair above restores the exact equality, and the unchanged OR and sorted-triple clauses then implement the intended necessary condition, conditional on the sharp family premises. This does not certify the other A142 cuts, order-generator completeness, or any finite classification.

## Explicit false rejection

Use n=16, four binary Z columns with hexadecimal masks 000f,00f0,0f00,f000, and U columns 7774,7772,0555,1443. With C=0, B=ZU^t+UZ^t has rank eight. The quotient uses the first three bits of each four-coordinate block, XORing 111 into them if the fourth bit is set. The four q(U) labels are ffc,ffa,16d,323, and their span has 16 elements.

The actual column space contains no coordinate unit. Its only weight-two vectors are on pairs (0,3) and (1,2), a matching. The pinned formula instead reports edges (0,1),(0,2),(1,3),(2,3) and rejects the triple (0,1,2). This is an explicit rank-eight regression of the added cut, **not** a claim that the witness satisfies all remaining shape constraints or has rho=8.

## Mathematical hypothesis correction

The matching obstruction requires rho(T)=rank(B), not just minimum rank for one fixed target order. Deleting vertices is a permitted operation in rho. In fact, for S and E subset S, W_S=col(B) supported on S, d=dim W_S, the exact mixed cost after deleting S minus E and toggling E is r+|S|-2d+rank((b+diag E)|W_S). To see this, a kernel vector x of the modified retained matrix extends by zero on the deleted coordinates and has Bx=w in W_S, with x_S=diag(E)w. The projection of ker(B) to S is W_S perpendicular, so such x exists precisely when w is in the radical of the displayed restricted form. Its fiber dimension is n-r-|S|+d; subtract from the retained size and add deleted size. For a smaller supported subspace W the cost is at most r+|S|-2dim(W)+rank((b+diag E)|W) since each added dimension increases rank by at most two. Apply this to the two-dimensional even plane on a triple; its three coordinate forms span Sym2, hence cost at most r-1. Merely minimum rank for a fixed order would not justify this contradiction.

## Reproducible checks

- [MatchingPolarity127.lean](../sims/MatchingPolarity127.lean) blob `9d2dc1f17a324c77baca9d5b30a3e6a3ac14bb44`: ten printed declarations, universal bit/indicator lemmas and exact finite quotient witness, locally checked with Lean 4.36.0-rc2, --trust=0 --error=hasSorry. Only standard propext, Classical.choice, Quot.sound (or no axioms). This is not a full formalization of the matrix theorem.
- [verify_matching_polarity127.py](../sims/verify_matching_polarity127.py) blob `2ac7472186ba794564e2789432237ffa523fe771`: checks exact old source blob, constructs actual B/column span and compiles the original injection into a small standalone CNF harness with fixed Y values. Exact unit propagation gives old UNSAT and corrected SAT, each 2,100 variables and 26,060 clauses. Local PASS. No solver timeout or floating arithmetic.
- CI commit [64a4e21](https://github.com/FlareZ123/sniper/commit/64a4e218686cc5b96ef86472c31a45ab0370481e) on ci/agent127 runs these checks against the immutable A69 revision. The local verification is complete; CI receipt separate.

The corrected implementation must be used for any future matching-based exclusions. Existing exclusions independently established without this patch are unaffected. A fresh full census is unnecessary until its expected additional value is established; do not report the pinned run's UNSAT count as new mathematical evidence.
