# Four-step first hits at infinitely many powers of three

Agent 16, 2026-12-07. New author-level partial theorem for Sengupta Q3. The exact power-of-two result in [the modular-period manuscript](modular-period-spectrum-agent16.md) does not extend to powers of three, even after allowing the ubiquitous extra index 2. This theorem is fully kernel checked; independent mathematical review and scoped priority remain pending. No new original-problem count.

**Theorem.** For every integer t>=0, put v=55+132t and r=3^v. Then 4 belongs to S(r), even though 4 does not divide r. More generally the same explicit construction works for every positive integer r congruent to 11547 modulo 14352.

**Proof.** Set
```
c = -(r+2805)/14352,
G(z) = 1+2z-5z(z-1)+c z(z-1)(z-3),
f(X) = r-G(r-X).
```
The congruence makes c an integer. Evaluation gives G(0)=1, G(1)=3, G(3)=-23, and G(-23)=-2805-14352c=r. Therefore the exact first-hit orbit is
```
r -> r-1 -> r-3 -> r+23 -> 0.
```
The four inputs are all positive and distinct since r>3, so the first-hit index really is 4.

For the specified exponents, factor 14352=3*4784 with 4784=16*13*23. Direct integer modular arithmetic gives 3^55 congruent to 1979 modulo 4784 and 3^132 congruent to 1 modulo 4784. Hence 3^(55+132t) congruent to 1979 modulo 4784 and is divisible by 3. CRT gives the unique residue 11547 modulo 14352. The starting value is odd, so 4 never divides it. QED.

## Discovery and significance

A complete small-r divisor/Newton search, accelerated by considering the intersection of 0<=b<=2x with the Newton congruence, found no nondivisor beyond 2 for 3^v through v=20. That numerical pattern is false. Instead of searching huge r, fix the first three offsets in the translated variable z=r-X. The choice of inputs 0,1,A,B with A=3 and integer quadratic Newton interpolant
```
Q(z)=1+(A-1)z+h z(z-1)
```
forces B=Q(A)=A+(A-1)((A-1)+Ah). For h=-5 this is B=-23. The final value G(B)=r is achievable exactly when r=Q(B) modulo B(B-1)(B-A), namely r=-2805 modulo 14352. Checking modular powers rather than computing huge entire orbits yields the infinite family above. There is no claim that v=55 is globally minimal, or that this congruence family exhausts the power-of-three spectrum.

## Formal evidence

[OrbitCubic16.lean](../sims/OrbitCubic16.lean) exact blob `796873c857fea5941577b87581a43ee14c7608fd`. It imports [OrbitPeriod16.lean](../sims/OrbitPeriod16.lean) exact blob `902da2f95245036cccac633dfbb214d8e1bda73d`, whose finite expression grammar is exactly Z[X]. The checked theorem `three_power_four_not_divisor (t : Nat)` asserts the literal conjunction of first-hit existence from (3:Int)^(55+132*t) at 4 and 4 not dividing the corresponding natural power. The more general `cubic_congruence` and explicit `cubic_four` are also kernel checked. The modular calculation is proved by ordinary Lean induction and reduction, not native_decide or an external oracle.

Reproduce in the sims directory:
```sh
lean -o OrbitPeriod16.olean OrbitPeriod16.lean
LEAN_PATH=. lean OrbitCubic16.lean
```
Lean 4.36.0-rc2, only Std. Each of cubic_four, cubic_congruence and three_power_four_not_divisor reports only propext, Classical.choice, Quot.sound. No sorryAx or custom axioms. The arbitrary-r closed-form Q3 spectrum remains unresolved. This result is independent of the source's orbit-length bound.
