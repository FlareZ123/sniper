import Lean

namespace SquareChordHalfArea

theorem adjacent_u_v_sub (u v s : Int) (huv : u * v = 1) :
    u * (v - s) = 1 - s * u := by
  calc
    u * (v - s) = u * v - u * s := by simp [Int.mul_sub]
    _ = 1 - s * u := by rw [huv]; simp [Int.mul_comm]

theorem adjacent_u_one_sub_sv (u v s : Int) (huv : u * v = 1) :
    u * (1 - s * v) = u - s := by
  calc
    u * (1 - s * v) = u - u * (s * v) := by simp [Int.mul_sub]
    _ = u - s * (u * v) := by
      congr 1
      simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    _ = u - s := by rw [huv]; simp

theorem adjacent_product_identity (u v s : Int) (huv : u * v = 1) :
    (1 - s * u) * (1 - s * v) = (u - s) * (v - s) := by
  calc
    (1 - s * u) * (1 - s * v)
        = (u * (v - s)) * (1 - s * v) := by rw [adjacent_u_v_sub u v s huv]
    _ = (u * (1 - s * v)) * (v - s) := by
      simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    _ = (u - s) * (v - s) := by rw [adjacent_u_one_sub_sv u v s huv]

theorem adjacent_ratio_identity (u v s : Int) (huv : u * v = 1) :
    u * u * (v - s) * (1 - s * v) = (u - s) * (1 - s * u) := by
  calc
    u * u * (v - s) * (1 - s * v)
        = (u * (v - s)) * (u * (1 - s * v)) := by
      simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    _ = (1 - s * u) * (u - s) := by
      rw [adjacent_u_v_sub u v s huv, adjacent_u_one_sub_sv u v s huv]
    _ = (u - s) * (1 - s * u) := by
      simp [Int.mul_comm]

end SquareChordHalfArea
