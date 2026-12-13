import Std
namespace CongruentTenMinimum48
abbrev valid (D d1 d2 d3 d4 u1 u2 u3 u4 : Nat) : Prop :=
  0 < d1 ∧ 0 < d2 ∧ 0 < d3 ∧ 0 < d4 ∧
  0 < u1 ∧ 0 < u2 ∧ 0 < u3 ∧ 0 < u4 ∧
  d1*d2*d3*d4 = D ∧
  d1*u1^2+d2*u2^2 = d3*u3^2 ∧
  d2*u2^2+d4*u4^2 = d1*u1^2

theorem c60119 : valid 60119 1 1 1 60119 420 341 541 1 := by decide
theorem c1623246 : valid 1623246 491 58 3 19 11 32 199 1 := by decide
theorem c5144919 : valid 5144919 13 4549 29 3 52 1 37 101 := by decide
theorem c8477399 : valid 8477399 1 7 1211057 1 189536873 69932368 240689 41115369 := by decide
theorem c5465 : (-114508668 : Int)^2 = (-15376 : Int)^3 - (5465 : Int)^2*(-15376)*13^4 := by decide
#print axioms c60119
#print axioms c1623246
#print axioms c5144919
#print axioms c8477399
#print axioms c5465
end CongruentTenMinimum48
