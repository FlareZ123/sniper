import Std
namespace WeightedPlanar9
theorem selected_counter (d a c p : Nat) (h : a+c=d+1)
    (hle : a ≤ c) : (min (min a c) p = min a c) ↔ a ≤ p := by
  omega
theorem unselected_counter (d a c p : Nat) (h : a+c=d+1)
    (hle : c < a) (hp : p ≤ d) :
    (min (min a c) (d-p) < min a c) ↔ a ≤ p := by
  omega
theorem saturation_join (b p q : Nat) :
    min b (min b p + min b q) = min b (p+q) := by
  omega
theorem high_count (c k t e : Nat) (h1 : (c+1)*t ≤ e)
    (h2 : e ≤ c*(k+t)) : t ≤ c*k := by
  simp [Nat.add_mul, Nat.mul_add] at h1 h2
  omega
theorem high_mass (c k t e b : Nat) (ht : t ≤ c*k)
    (he : e ≤ c*(k+t)) (hb : b ≤ e) : b ≤ c*(c+1)*k := by
  calc
    b ≤ e := hb
    _ ≤ c*(k+t) := he
    _ ≤ c*(k+c*k) := Nat.mul_le_mul_left c (Nat.add_le_add_left ht k)
    _ = c*(c+1)*k := by simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.add_comm]
theorem radius_square (x y : Nat) : (x+y)*(x+y) ≤ 2*x*x + 2*y*y := by
  rcases Nat.le_total x y with hxy | hyx
  · obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le hxy
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    have h := Nat.mul_comm x z
    omega
  · obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le hyx
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
    have h := Nat.mul_comm y z
    omega
end WeightedPlanar9
