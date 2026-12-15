import Std

namespace HopfPoleConstant5
open Lean.Grind

/-- A nonzero integer square has no integer square exactly one above it. -/
theorem squareGap (a b : Nat) (ha : 0 < a) : b*b ≠ a*a+1 := by
  intro h
  by_cases hab : b ≤ a
  · have hh := Nat.mul_self_le_mul_self hab
    omega
  · have hab1 : a+1 ≤ b := by omega
    have hh := Nat.mul_self_le_mul_self hab1
    have he : (a+1)*(a+1) = a*a+2*a+1 := by grind
    omega

/-- A rational square which is an integer must have denominator one. -/
theorem denominatorOneOfSquare (r : Rat) (a : Int) (h : r*r = (a : Rat)) : r.den = 1 := by
  have hc : (r.num.natAbs*r.num.natAbs).Coprime r.den := r.reduced.mul_left r.reduced
  have hc2 : (r.num.natAbs*r.num.natAbs).Coprime (r.den*r.den) := hc.mul_right hc
  have hg : (r.num*r.num).natAbs.gcd (r.den*r.den) = 1 := by
    rw [Int.natAbs_mul]
    exact hc2.gcd_eq_one
  have hd := congrArg Rat.den h
  rw [Rat.den_mul, hg, Nat.div_one, Rat.den_intCast] at hd
  have hp := r.den_pos
  by_cases hn : r.den = 1
  · exact hn
  · have h2 : 2 ≤ r.den := by omega
    have hh := Nat.mul_self_le_mul_self h2
    omega

/-- The arithmetic obstruction at unequal polar amplitude orders, and at a pole endpoint. -/
theorem rationalSquareGap (r : Rat) (d : Nat) (hd : 0 < d) :
    r*r ≠ ((d*d+1 : Nat) : Rat) := by
  intro h
  have hc : (r.num.natAbs*r.num.natAbs).Coprime r.den := r.reduced.mul_left r.reduced
  have hc2 : (r.num.natAbs*r.num.natAbs).Coprime (r.den*r.den) := hc.mul_right hc
  have hg : (r.num*r.num).natAbs.gcd (r.den*r.den) = 1 := by
    rw [Int.natAbs_mul]
    exact hc2.gcd_eq_one
  have hn := congrArg Rat.num h
  rw [Rat.num_mul, hg, Rat.num_natCast] at hn
  simp only [Int.natCast_one, Int.ediv_one] at hn
  have hna := congrArg Int.natAbs hn
  rw [Int.natAbs_mul] at hna
  rw [Int.natAbs_natCast] at hna
  exact squareGap d r.num.natAbs hd hna

end HopfPoleConstant5
#print axioms HopfPoleConstant5.squareGap
#print axioms HopfPoleConstant5.denominatorOneOfSquare
#print axioms HopfPoleConstant5.rationalSquareGap
