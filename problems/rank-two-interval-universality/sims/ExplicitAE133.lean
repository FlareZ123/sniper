import Std
namespace ExplicitAE133
open Lean.Grind Std
set_option maxHeartbeats 3000000

theorem ratSquareNe29 (q : Rat) : q*q ≠ 29 := by
  intro h
  have hcop : (q.num.natAbs*q.num.natAbs).Coprime (q.den*q.den) :=
    (q.reduced.mul_left q.reduced).mul_right (q.reduced.mul_left q.reduced)
  have hg : (q.num.natAbs*q.num.natAbs).gcd (q.den*q.den)=1 := hcop
  have hn := congrArg Rat.num h
  rw [Rat.num_mul,Int.natAbs_mul,hg] at hn
  have hsq : q.num*q.num = 29 := by simpa using hn
  have hh : q.num.natAbs*q.num.natAbs=29 := by
    have := congrArg Int.natAbs hsq
    simpa [Int.natAbs_mul] using this
  by_cases hle : q.num.natAbs ≤ 5
  · have hmul := Nat.mul_le_mul hle hle
    omega
  · have hh6 : 6 ≤ q.num.natAbs := by omega
    have hmul := Nat.mul_le_mul hh6 hh6
    omega

theorem anchorNoRationalRoot (t : Rat) : t*t-3*t-5 ≠ 0 := by
  intro h
  apply ratSquareNe29 (2*t-3)
  grind

theorem exactSchurCycle {K : Type} [Field K] (t : K) :
  (t-1)*(t-1)*(t-1)-(8*t-1)=t*(t*t-3*t-5) := by grind

#print axioms ratSquareNe29
#print axioms anchorNoRationalRoot
#print axioms exactSchurCycle
end ExplicitAE133
