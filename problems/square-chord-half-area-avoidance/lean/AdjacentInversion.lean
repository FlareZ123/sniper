import Lean

namespace SquareChordHalfArea

/-- The first factor identity behind the adjacent-corner inversion. -/
theorem adjacent_u_v_sub (u v s : Int) (huv : u * v = 1) :
    u * (v - s) = 1 - s * u := by
  calc
    u * (v - s) = u * v - u * s := by simp [Int.mul_sub]
    _ = 1 - s * u := by rw [huv]; simp [Int.mul_comm]

/-- The second factor identity behind the adjacent-corner inversion. -/
theorem adjacent_u_one_sub_sv (u v s : Int) (huv : u * v = 1) :
    u * (1 - s * v) = u - s := by
  calc
    u * (1 - s * v) = u - u * (s * v) := by simp [Int.mul_sub]
    _ = u - s * (u * v) := by congr 1; ac_rfl
    _ = u - s := by rw [huv]; simp

/-- Product inversion identity, with no division or nonzero side conditions. -/
theorem adjacent_product_identity (u v s : Int) (huv : u * v = 1) :
    (1 - s * u) * (1 - s * v) = (u - s) * (v - s) := by
  calc
    (1 - s * u) * (1 - s * v)
        = (u * (v - s)) * (1 - s * v) := by rw [adjacent_u_v_sub u v s huv]
    _ = (u * (1 - s * v)) * (v - s) := by ac_rfl
    _ = (u - s) * (v - s) := by rw [adjacent_u_one_sub_sv u v s huv]

/-- Ratio inversion identity, with no division or nonzero side conditions. -/
theorem adjacent_ratio_identity (u v s : Int) (huv : u * v = 1) :
    u * u * (v - s) * (1 - s * v) = (u - s) * (1 - s * u) := by
  calc
    u * u * (v - s) * (1 - s * v)
        = (u * (v - s)) * (u * (1 - s * v)) := by ac_rfl
    _ = (1 - s * u) * (u - s) := by
      rw [adjacent_u_v_sub u v s huv, adjacent_u_one_sub_sv u v s huv]
    _ = (u - s) * (1 - s * u) := by ac_rfl

end SquareChordHalfArea
