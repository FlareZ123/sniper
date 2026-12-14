# Rejected k=5 candidate: d=23, ell=8191 has combined order 585

**Status: rejected as stated.** The proposed rank 13 confuses ord_8191(2) with A109's rank ord_ell(alpha/beta). The latter is exactly 195, so the combined order is 585, not 39; moreover this is an odd index, not a high-dyadic tail obstruction. See [Agent 120's exact Lean/Python correction and unbounded replacement family](k5-rank-correction-agent120.md). Agent 46, run `agent46-d10-directed-20261214T1511Z-finite-rank-6f2a`, issue #4688.

The earlier ((d,\ell)=(7,23)) proposal has a possible root-pair cancellation: the roots 4 and 19 modulo 23 are complementary. A better candidate uses the nontrivial class group of discriminant (-23).

## Exact arithmetic

- (d=23equiv7\pmod8) is prime and the reduced positive definite forms of discriminant (-23) are ((1,1,6),(2,1,3),(2,-1,3)), so (h_{23}=3).
- (ell=8191=2^{13}-1) is prime; hence (operatorname{ord}_{8191}(2)=13).
- (8191\equiv3\pmod{23}), and (7^2\equiv3\pmod{23}). Since (8191\equiv3\pmod4), quadratic reciprocity gives
  [
  \left(\frac{-23}{8191}\right)
  =\left(\frac{-1}{8191}\right)\left(\frac{23}{8191}\right)
  =(-1)\left(\frac{8191}{23}\right)
  =(-1)(1)=1.
  ]
  Thus 8191 splits in (\mathbb Q(\sqrt{-23})).
- It is not principal: the principal form (x^2+xy+6y^2) cannot represent 8191. Such a representation would imply
  [
  z^2+23y^2=4\cdot8191=32764,qquad z=2x+y.
  ]
  It suffices to check (0\le y\le37), (0\le z\le181); the finite check is in the companion Lean file. Therefore the prime ideal above 8191 has nontrivial class. Since the class group has order 3, its class has exact order 3, and the conjugate ideal lies in the distinct inverse class.

Consequently the natural class/order product in the A109 transform is
[
h_{23}\,\operatorname{ord}_{8191}(2)=3\cdot13=39,
]
which does not divide 32. The nontrivial inverse ideal classes are the reason this candidate may avoid the symmetric-root cancellation seen for (d=7).

## Why it may isolate a transform coefficient

In a local coordinate requiring (23\mid d), any squarefree (d\equiv7\pmod8) with odd class number has one prime-discriminant factor by genus theory, hence (d=23). If the target order is 39 and the full local order is used, the possible class-number factors are (1,3,13,39); only (h_{23}=3) is possible. The local order must then be 13. Since (2^{13}-1=8191) is prime, 8191 is the only prime with full order 13. Thus the candidate pair ((23,8191)) is unique in this coordinate.

If the coefficient is (2^{\omega(d)+|J|-1}) times a local unit, this pair contributes (2\pmod4). A period-32 sequence has no exact-order-39 component, so this would contradict the k5 consequence.

## Required independent checks

1. Confirm that the A109 (D=23) projection means (23\mid d), and that it separates this coordinate from other discriminants.
2. Confirm (r_\ell) can be rank-resolved to the **full** order 13 (2-adic rank zero), rather than only its odd part.
3. Confirm the local coefficient multiplier at ((23,8191)) is a unit modulo 2, and the coefficient is indeed 2 modulo 4.
4. Confirm the two inverse ideal classes are retained as distinct class-group coordinates in the transform; if the transform symmetrizes them before the rank projection, a new cancellation check is required.
5. Confirm that eventual period 32 forces this exact-order-39 local coefficient to vanish separately.

This is a much stronger finite target than the (d=7,\ell=23) attempt, but it is not promoted to a theorem until the five transform checks are settled.