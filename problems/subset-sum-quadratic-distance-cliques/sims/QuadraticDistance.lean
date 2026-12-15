import Lean

/-!
Finite-support polarization for the standard quadratic form.
Each list entry stores matching coordinates of x and y. The polynomial
identity is independent of the field and descends modulo any prime.
-/

def qx : List (Int × Int) → Int
  | [] => 0
  | (x, _) :: xs => x * x + qx xs

def qy : List (Int × Int) → Int
  | [] => 0
  | (_, y) :: xs => y * y + qy xs

def dot : List (Int × Int) → Int
  | [] => 0
  | (x, y) :: xs => x * y + dot xs

def qdiff : List (Int × Int) → Int
  | [] => 0
  | (x, y) :: xs => (x - y) * (x - y) + qdiff xs

theorem square_sub (x y : Int) :
    (x - y) * (x - y) = x * x - 2 * (x * y) + y * y := by
  calc
    (x - y) * (x - y) = x * (x - y) - y * (x - y) := by
      rw [Int.sub_mul]
    _ = x * x - x * y - (y * x - y * y) := by
      rw [Int.mul_sub, Int.mul_sub]
    _ = x * x - x * y - (x * y - y * y) := by
      rw [Int.mul_comm y x]
    _ = x * x - 2 * (x * y) + y * y := by
      rw [Int.two_mul]
      omega

theorem qdiff_polarization (v : List (Int × Int)) :
    qdiff v = qx v - 2 * dot v + qy v := by
  induction v with
  | nil => rfl
  | cons h tl ih =>
      rcases h with ⟨x, y⟩
      simp [qdiff, qx, qy, dot, ih, square_sub, Int.two_mul]
      omega

theorem equal_norm_gram_distance (v : List (Int × Int)) (c d : Int)
    (hx : qx v = c) (hy : qy v = c) (hd : dot v = d) :
    qdiff v = 2 * (c - d) := by
  rw [qdiff_polarization, hx, hy, hd]
  omega

#print axioms square_sub
#print axioms qdiff_polarization
#print axioms equal_norm_gram_distance


theorem block_distance_scale (k c d : Int) :
    2 * (k * c + k * (k - 1) * d) - 2 * (k * k * d) =
      k * (2 * (c - d)) := by
  simp only [Int.two_mul, Int.mul_assoc, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.mul_one]
  omega

#print axioms block_distance_scale
