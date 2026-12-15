import Std

namespace HopfPole5
open Lean.Grind

/- Exact scalar arithmetic only; the complex continuation and the curvature
   arguments are in the manuscript. -/
theorem halfIntegerIndicial (m n : Int) :
    (2*n+1)*((2*n+1)-(4*m+6)) ≠ 0 := by
  intro h
  rcases Int.mul_eq_zero.mp h with h0 | h1 <;> omega

-- The integer equation at a one-scale, isolated nonpolar ramification.
theorem isolatedRamification (r q m : Int) (hr : 2 ≤ r) (hq : 1 ≤ q) (hm : 0 ≤ m) :
    5*(m*r+(r+1)*q)*(m*r+(r+1)*q-r) ≠ 8*(r+1)*q*q := by
  intro h
  let a := m*r
  have ha : 0 ≤ a := Int.mul_nonneg hm (by omega)
  change 5*(a+(r+1)*q)*(a+(r+1)*q-r) = 8*(r+1)*q*q at h
  by_cases hq1 : q = 1
  · subst q
    by_cases hm0 : m = 0
    · have ha0 : a = 0 := by simp [a, hm0]
      rw [ha0] at h
      grind
    · have hmr : r ≤ a := by
        have hm1 : 1 ≤ m := by omega
        have hle := Int.mul_le_mul_of_nonneg_right hm1 (show 0 ≤ r by omega)
        simpa [a] using hle
      have hp := Int.mul_nonneg (show 0 ≤ 5*(a-r) by omega) (show 0 ≤ a+2*r+2 by omega)
      have hn := Int.mul_pos (show 0 < r+1 by omega) (show 0 < 10*r-3 by omega)
      have hid : 5*(a+(r+1)*1)*(a+(r+1)*1-r)-8*(r+1)*1*1 =
          5*(a-r)*(a+2*r+2)+(r+1)*(10*r-3) := by grind
      omega
  · have hq2 : 2 ≤ q := by omega
    let b := (r+1)*q
    have hb : 0 < b := Int.mul_pos (by omega) (by omega)
    have hbr : r ≤ b := by
      have hle := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ r+1 by omega)
      have : (r+1)*1 = r+1 := by omega
      change r ≤ (r+1)*q
      omega
    let d := (5*r-3)*q-5*r
    have hd : 0 < d := by
      have hn := Int.mul_nonneg (show 0 ≤ 5*r-3 by omega) (show 0 ≤ q-2 by omega)
      have he : d = (5*r-3)*(q-2)+(5*r-6) := by dsimp [d]; grind
      omega
    have hp := Int.mul_nonneg (show 0 ≤ 5*a by omega) (show 0 ≤ a+b+b-r by omega)
    have hn := Int.mul_pos hb hd
    have hid : 5*(a+(r+1)*q)*(a+(r+1)*q-r)-8*(r+1)*q*q =
        5*a*(a+b+b-r)+b*d := by dsimp [b,d]; grind
    omega

end HopfPole5
#print axioms HopfPole5.halfIntegerIndicial
#print axioms HopfPole5.isolatedRamification
