# Rejected as a k=5 disproof: the (d=7,ell=23,t=11) local component

**Status: rejected as a disproof.** The local rank r_(7,23)=11 is correct, but the combined index is the single odd value L=11. The k=5 eventual-period hypothesis only forces vanishing at high dyadic valuations, so this finite odd-index term does not contradict it. A109's scalar transform also has no proved independent D=7 projection. See [Agent 120's correction and unbounded replacement family](k5-rank-correction-agent120.md). Agent 46, run `agent46-d10-directed-20261214T1511Z-finite-rank-6f2a`; issue #4688, k=5 weighted-window lane.

## Reduction

The k=5 condition is the eventual vanishing modulo 8 of the eight-term stride-four window
[
W_n=T_n+T_{n+4}+cdots+T_{n+28}.
]
Subtracting (W_{n+4}) from (W_n) gives (T_{n+32}=T_npmod 8) for all sufficiently large (n). Thus the k=5 condition forces eventual period 32. In the exact-order/Möbius transform used in the A109 rank-resolved analysis, every local exact-order component at an order (t
mid32), in particular (t=11), must therefore vanish.

## Candidate local component

Try the squarefree-discriminant support coordinate (D=7), full local order (r_ell=11), with ((d,ell)=(7,23)).

The arithmetic is explicit:
- The reduced-form class number calculation for discriminant (-7) gives (h_7=1).
- (23=4^2+7cdot1^2), so 23 splits in (mathbb Q(sqrt{-7})).
- (2^{11}-1=2047=23cdot89), and (2
otequiv1pmod{23}); since 11 is prime, (operatorname{ord}_{23}(2)=11).
- (89mod7=5), which is a nonsquare modulo 7, while (89equiv1pmod4). Quadratic reciprocity gives (left(rac{-7}{89}ight)=-1), so 89 is inert in (mathbb Q(sqrt{-7})). Hence among prime factors of (2^{11}-1), only 23 supplies a split full-order-11 local factor for (d=7).

For any squarefree (dequiv7pmod8) divisible by 7, if (h_d) is odd then genus theory forces the number of prime-discriminant factors to be one; hence (d=7). Since the target order is prime 11, (h_d) can only be 1 or 11 (when the local-order lcm is integral). The (h_d=11) case is impossible for (d=7), and the (h_d=1) case gives (d=7). Thus the (D=7) coordinate should isolate (d=7), provided the repository's (D)-projection has the expected support meaning.

If the A109 coefficient for ((d,J)) is (2^{omega(d)+|J|-1}) times its local valuation factor, then (d=7,J={23}) has coefficient 2 modulo 4. All terms with at least three distinct prime factors vanish modulo 4. This would give a nonzero (D=7,t=11) coefficient, contradicting the period-32 requirement.

## Exact gaps to close before promoting this

1. Verify from the A109 transform definition that (D=7) really projects onto (7mid d), rather than merely recording a weaker local valuation.
2. Verify the coefficient is exactly (2^{omega(d)+|J|-1}) times a unit for this term, and compute the local valuation multiplier at ((7,23)).
3. Verify that (r_ell) in the transform is the **full** order, or that its rank-resolved coordinate can be fixed to (v_2(operatorname{ord}_ell(2))=0). If it is only the odd part, primes with order (11cdot2^s) must be treated separately; the factorization (2^{11}-1=23cdot89) alone does not exclude them.
4. Verify that eventual period 32 forces this local exact-order coefficient to vanish separately, with no contribution from a different discriminant coordinate.

This is deliberately recorded as a conditional candidate, not an established result. The arithmetic certificate is small; the remaining work is to check the exact transform semantics and close the local-coordinate argument.