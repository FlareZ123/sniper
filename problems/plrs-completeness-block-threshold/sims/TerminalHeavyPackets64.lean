import Std
set_option maxHeartbeats 0
namespace TerminalHeavyPackets64

-- A singleton packet retains its aligned mass a and preceding omitted mass w.
theorem singleton_packet (a w : Nat) (ha : a <= 1 + 2*w) :
    (a-4*w)^2 <= a+w := by
  have hd : a-4*w <= 1 := by omega
  have hd' : a-4*w = 0 ∨ a-4*w = 1 := by omega
  rcases hd' with h | h <;> rw [h] <;> simp <;> omega

-- When two omitted predecessors are available, the square of the charged
-- pair mass is dominated by four times the packet mass.
theorem long_pair_packet (a b w wp : Nat) (ha : a <= 1+2*w)
    (hb : b <= 1+2*a) (hw : w <= 1+2*wp) :
    (a+b-4*(w+wp))^2 <= 4*(a+b+w+wp) := by
  let d := a+b-4*(w+wp)
  change d^2 <= 4*(a+b+w+wp)
  have hd : d <= 6 := by dsimp [d]; omega
  by_cases hz : w+wp=0
  · have hd4 : d<=4 := by dsimp [d]; omega
    have hmul := Nat.mul_le_mul_right d hd4
    rw [Nat.pow_two]
    have he : d=a+b := by dsimp [d]; omega
    omega
  · by_cases hd0 : d=0
    · simp [hd0]
    · have hmass : d+5 <= a+b+w+wp := by dsimp [d] at *; omega
      have hs : d^2 <= 4*d+20 := by
        have cases : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 := by omega
        rcases cases with h|h|h|h|h|h|h <;> rw [h] <;> decide
      omega

-- If the second predecessor is aligned, charge the first pair coefficient
-- to lag two and keep the remaining packet score.
theorem short_pair_packet (a b w : Nat) (ha : a <= 1+2*w)
    (hb : b <= 1+2*a) :
    (b-4*w)^2 <= 4*(a+b+w) := by
  have hd : b-4*w <= 3 := by omega
  have hmul := Nat.mul_le_mul_right (b-4*w) hd
  rw [Nat.pow_two]
  omega

-- Homogenized positive-square certificate for alpha=11/50.
theorem scalar_identity (x y : Int) :
    (310000*x-41184*y)^2 + 91338144*y^2 =
      620000*(155000*x^2-41184*x*y+2883*y^2) := by
  grind

theorem scalar_positive (x y : Int) (hy : y > 0) :
    155000*x^2-41184*x*y+2883*y^2 > 0 := by
  have hs : 0 <= (310000*x-41184*y)^2 := Int.sq_nonneg _
  have hy2 : 0 < y^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_pos hy hy
  have h := scalar_identity x y
  omega

#print axioms singleton_packet
#print axioms long_pair_packet
#print axioms short_pair_packet
#print axioms scalar_identity
#print axioms scalar_positive
end TerminalHeavyPackets64
