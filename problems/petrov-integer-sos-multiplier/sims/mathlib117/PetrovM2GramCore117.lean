import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace PetrovM2GramCore117

abbrev Vec4 := Fin 4 → ℤ

/-- The ordinary dot product on four integral coefficient coordinates. -/
def dot (x y : Vec4) : ℤ := ∑ i : Fin 4, x i * y i

theorem dot_add_left (x y z : Vec4) :
    dot (fun i => x i + y i) z = dot x z + dot y z := by
  simp [dot, Finset.sum_add_distrib, add_mul]

theorem dot_add_right (x y z : Vec4) :
    dot x (fun i => y i + z i) = dot x y + dot x z := by
  simp [dot, Finset.sum_add_distrib, mul_add]

theorem dot_sub_left (x y z : Vec4) :
    dot (fun i => x i - y i) z = dot x z - dot y z := by
  simp [dot, Finset.sum_sub_distrib, sub_mul]

theorem dot_sub_right (x y z : Vec4) :
    dot x (fun i => y i - z i) = dot x y - dot x z := by
  simp [dot, Finset.sum_sub_distrib, mul_sub]

theorem dot_symm (x y : Vec4) : dot x y = dot y x := by
  simp [dot, mul_comm]

theorem dot_self_add_three (v z : Vec4) :
    dot (fun i => v i + z i) (fun i => v i + z i) + 3 * dot v v =
      dot z z + 4 * dot v v + 2 * dot v z := by
  calc
    dot (fun i => v i + z i) (fun i => v i + z i) + 3 * dot v v
        = (dot v v + dot v z) + (dot z v + dot z z) + 3 * dot v v := by
            rw [dot_add_left, dot_add_right, dot_add_right]
    _ = dot z z + 4 * dot v v + 2 * dot v z := by
          rw [dot_symm z v]
          ring

/-- The determinant expansion for the coefficient Gram matrix G_(n,s). -/
def gramDet (n s : ℤ) : ℤ :=
  2 * n * (2 * s * (2 * n - 4 * s) - (n - 2 * s) ^ 2) - 2 * s ^ 3

theorem gramDet_closed (n s : ℤ) :
    gramDet n s = 2 * (n * (n - 2 * s) * (6 * s - n) - s ^ 3) := by
  unfold gramDet
  ring

theorem gramDet_expanded (n s : ℤ) :
    gramDet n s = 2 * (8 * n ^ 2 * s - 12 * n * s ^ 2 - n ^ 3 - s ^ 3) := by
  rw [gramDet_closed]
  ring

/-- Determinant of the (a,z) binary block used at the two-adic place. -/
theorem gramDet_scale (m n s : ℤ) :
    gramDet (m * n) (m * s) = m ^ 3 * gramDet n s := by
  unfold gramDet
  ring

def binaryDet (n s : ℤ) : ℤ := 4 * n * (n - 2 * s) - s ^ 2

theorem binaryDet_mod_eight (a b : ℤ) :
    (binaryDet (2 * a + 1) (2 * b + 1) : ZMod 8) = 3 := by
  simp [binaryDet]
  ring

theorem gramDet_mod_four_even_parameter (a b : ℤ) :
    (gramDet (2 * a + 1) (2 * b) : ZMod 4) = 2 := by
  simp [gramDet]
  ring

/-- The quadratic form on H ⊥ H in hyperbolic coordinates. -/
structure HVec where
  x1 : ℤ
  x2 : ℤ
  x3 : ℤ
  x4 : ℤ

def hyperbolicQuadratic (x : HVec) : ℤ :=
  2 * (x.x1 * x.x2 + x.x3 * x.x4)

/-- The integral diagonal similitude diag(m,1,m,1) of H ⊥ H. -/
def hyperbolicScale (m : ℤ) (x : HVec) : HVec :=
  ⟨m * x.x1, x.x2, m * x.x3, x.x4⟩

theorem hyperbolicScale_similitude (m : ℤ) (x : HVec) :
    hyperbolicQuadratic (hyperbolicScale m x) =
      m * hyperbolicQuadratic x := by
  simp [hyperbolicQuadratic, hyperbolicScale]
  ring

/-- The six Gram equations imply the five q-basis SOS coefficient equations. -/
theorem coefficient_system_from_gram
    (a v z : Vec4) (n s : ℤ)
    (haa : dot a a = 2 * n)
    (hav : dot a v = 0)
    (hvv : dot v v = 2 * s)
    (haz : dot a z = -s)
    (hvz : dot v z = n - 2 * s)
    (hzz : dot z z = 2 * n - 4 * s) :
    dot a a = 2 * n ∧
    dot a v = 0 ∧
    2 * dot a (fun i => v i + z i) + dot v v = 0 ∧
    2 * dot (fun i => v i + z i) v = 2 * n ∧
    dot (fun i => v i + z i) (fun i => v i + z i) + 3 * dot v v = 4 * n := by
  have h1 : dot a (fun i => v i + z i) = -s := by
    rw [dot_add_right, hav, haz]
    ring
  have h2 : dot (fun i => v i + z i) v = n := by
    rw [dot_add_left, dot_symm z v, hvv, hvz]
    ring
  have h3 :
      dot (fun i => v i + z i) (fun i => v i + z i) + 3 * dot v v = 4 * n := by
    rw [dot_self_add_three, hzz, hvv, hvz]
    ring
  exact ⟨haa, hav, by rw [h1, hvv]; ring,
    by rw [h2]; ring, h3⟩

/-- Coefficient comparison recovers the Gram matrix after setting z=u-v. -/
theorem gram_system_from_coefficients
    (a u v : Vec4) (n s : ℤ)
    (hav : dot a v = 0)
    (hau : 2 * dot a u + dot v v = 0)
    (huv : 2 * dot u v = 2 * n)
    (huu : dot u u + 3 * dot v v = 4 * n)
    (hvv : dot v v = 2 * s) :
    dot a (fun i => u i - v i) = -s ∧
    dot v (fun i => u i - v i) = n - 2 * s ∧
    dot (fun i => u i - v i) (fun i => u i - v i) = 2 * n - 4 * s := by
  have hau' : dot a u = -s := by linarith [hau, hvv]
  have huv' : dot u v = n := by linarith [huv]
  have huu' : dot u u = 4 * n - 6 * s := by
    rw [hvv] at huu
    linarith
  refine ⟨?_, ?_, ?_⟩
  · rw [dot_sub_right, hav, hau']
    ring
  · rw [dot_sub_right, dot_symm v u, huv', hvv]
    ring
  · calc
      dot (fun i => u i - v i) (fun i => u i - v i)
          = dot u u - dot u v - dot v u + dot v v := by
              simp only [dot_sub_left, dot_sub_right]
              ring
      _ = 2 * n - 4 * s := by
            rw [huu', huv', dot_symm v u, huv', hvv]
            ring

end PetrovM2GramCore117
