import Std
import Lean

/-- The denominator-cleared local quadratic is an exact square plus a
strictly positive cubic when d >= 3. -/
theorem corner_identity (d k : Int) :
    36*(d+1)^2*k*(k-1)-48*d*(d-1)*(d+1)*k+16*d*(d-1)*(d+1)^2 =
    (6*(d+1)*k-(4*d*d-d+3))^2 + (24*d^3-41*d^2-10*d-9) := by
  grind

theorem cubic_positive (d : Int) (hd : 3 <= d) :
    0 < 24*d^3-41*d^2-10*d-9 := by
  have h : 0 <= d-3 := by omega
  have h2 : 0 <= (d-3)*(d-3) := Int.mul_nonneg h h
  have h3 : 0 <= (d-3)*(d-3)*(d-3) := Int.mul_nonneg h2 h
  have hi : 24*d^3-41*d^2-10*d-9 = 240 + 392*(d-3) + 175*((d-3)*(d-3)) + 24*((d-3)*(d-3)*(d-3)) := by grind
  have h4 : 0 <= 392*(d-3) := Int.mul_nonneg (by decide) h
  have h5 : 0 <= 175*((d-3)*(d-3)) := Int.mul_nonneg (by decide) h2
  have h6 : 0 <= 24*((d-3)*(d-3)*(d-3)) := Int.mul_nonneg (by decide) h3
  omega

theorem strict_corner (d k : Int) (hd : 3 <= d) :
    0 < 36*(d+1)^2*k*(k-1)-48*d*(d-1)*(d+1)*k+16*d*(d-1)*(d+1)^2 := by
  rw [corner_identity]
  have h := cubic_positive d hd
  have hs : 0 <= (6*(d+1)*k-(4*d*d-d+3))^2 := by
    let z := 6*(d+1)*k-(4*d*d-d+3)
    change 0 <= z^2
    by_cases hz : 0 <= z
    · have h := Int.mul_nonneg hz hz
      grind
    · have hn : z <= 0 := by omega
      have h := Int.mul_nonneg (show 0 <= -z by omega) (show 0 <= -z by omega)
      grind
  omega

/-- The denominator-cleared exact rational evaluation of the explicit finite witness.
All denominators divide 8100000; no native computation axioms are required. -/
theorem rational_witness_numerator :
    (2 : Int)*45000 + (2*432-1)*1250 + (432-1) +
    (2*432)*50 + (808706-1) = 2*1010543 := by decide

theorem strict_witness_numerator : (4 : Int)*(2*1010543) < 8100000 := by decide

theorem witness_denominators :
    (5*36 : Int)*45000 = 8100000 ∧
    (15*432 : Int)*1250 = 8100000 ∧
    (10*810000 : Int) = 8100000 ∧
    (5*36*900 : Int)*50 = 8100000 := by decide

#print axioms corner_identity
#print axioms cubic_positive
#print axioms strict_corner
#print axioms rational_witness_numerator
#print axioms strict_witness_numerator
#print axioms witness_denominators
