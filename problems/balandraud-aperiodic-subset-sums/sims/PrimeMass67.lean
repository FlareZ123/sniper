import Std

namespace PrimeMass67

def pay (a C x : Nat) : Nat := a * (x / C) + min a (x % C)

theorem residue_merge (a C x y : Nat) (ha : a ≤ C) (hx : x < C) (hy : y < C) :
    (if C ≤ x+y then a + min a (x+y-C) else min a (x+y)) ≤ min a x + min a y := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> split <;> omega

theorem pay_subadditive (a C x y : Nat) (ha : a ≤ C) (hC : 0 < C) :
    pay a C (x+y) ≤ pay a C x + pay a C y := by
  unfold pay
  rw [Nat.add_div hC, Nat.add_mod, Nat.mul_add, Nat.mul_add]
  have hx := Nat.mod_lt x hC
  have hy := Nat.mod_lt y hC
  have H := residue_merge a C (x%C) (y%C) ha hx hy
  by_cases h : C ≤ x%C+y%C
  · have hh : x%C+y%C-C < C := by omega
    rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt hh]
    simp only [h, ite_true, Nat.mul_one] at H ⊢
    omega
  · have hh : x%C+y%C < C := by omega
    rw [Nat.mod_eq_of_lt hh]
    simp only [h, ite_false, Nat.mul_zero] at H ⊢
    omega

theorem pay_single (a C x : Nat) (ha : a ≤ C) (hC : 0 < C) (hx : x ≤ C) :
    pay a C x = min a x := by
  unfold pay
  by_cases he : x = C
  · subst x
    rw [Nat.div_self hC, Nat.mod_self, Nat.mul_one, Nat.min_zero, Nat.add_zero, Nat.min_eq_left ha]
  · have hlt : x < C := by omega
    rw [Nat.div_eq_of_lt hlt, Nat.mod_eq_of_lt hlt, Nat.mul_zero, Nat.zero_add]

theorem list_mass (a C : Nat) (ha : a ≤ C) (hC : 0 < C) (xs : List Nat)
    (hx : ∀ x ∈ xs, x ≤ C) :
    pay a C xs.sum ≤ (xs.map (min a)).sum := by
  induction xs with
  | nil => simp [pay]
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    have hx0 : x ≤ C := hx x (List.mem_cons_self ..)
    have ht : ∀ z ∈ xs, z ≤ C := fun z hz => hx z (List.mem_cons_of_mem _ hz)
    have h := pay_subadditive a C x xs.sum ha hC
    rw [pay_single a C x ha hC hx0] at h
    have H := ih ht
    omega

theorem pay_step (a C x : Nat) (ha : a ≤ C) (hC : 0 < C) :
    pay a C x ≤ pay a C (x+1) ∧ pay a C (x+1) ≤ pay a C x + 1 := by
  have h := pay_subadditive a C x 1 ha hC
  rw [pay_single a C 1 ha hC (by omega)] at h
  constructor
  · unfold pay
    rw [Nat.add_div hC, Nat.add_mod, Nat.mul_add]
    by_cases h1 : C = 1
    · subst C
      simp [Nat.mul_add]
      omega
    · have hlt : 1 < C := by omega
      rw [Nat.div_eq_of_lt hlt, Nat.mod_eq_of_lt hlt]
      simp only [Nat.add_zero]
      have hr := Nat.mod_lt x hC
      by_cases hc : C ≤ x%C+1
      · have he : x%C+1=C := by omega
        rw [he, Nat.mod_self, Nat.min_zero, ite_eq_left (by omega : C ≤ C), Nat.mul_one, Nat.add_zero]
        exact Nat.add_le_add_left (Nat.min_le_left _ _) _
      · rw [ite_eq_right hc, Nat.mul_zero, Nat.add_zero, Nat.mod_eq_of_lt (by omega : x%C+1<C)]
        have hm : min a (x % C) ≤ min a (x % C + 1) := by
          simp only [Nat.min_def]
          split <;> split <;> omega
        omega
  · omega

theorem pay_monotone (a C x y : Nat) (ha : a ≤ C) (hC : 0 < C) (hxy : x ≤ y) :
    pay a C x ≤ pay a C y := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hxy
  induction k with
  | zero => simp
  | succ k ih =>
    exact Nat.le_trans (ih (by omega)) (pay_step a C (x+k) ha hC).1

def mass (h f z B : Nat) : Nat := f*z+pay (h-f) (h-1) (B-z)

theorem mass_step (h f z B : Nat) (hf : 1 ≤ f) (fh : f < h) :
    mass h f z B ≤ mass h f (z+1) B := by
  unfold mass
  rw [Nat.mul_add, Nat.mul_one]
  by_cases hz : B ≤ z
  · rw [Nat.sub_eq_zero_of_le hz, Nat.sub_eq_zero_of_le (by omega : B ≤ z+1)]
    omega
  · have he : B-z=(B-(z+1))+1 := by omega
    rw [he]
    have hp := (pay_step (h-f) (h-1) (B-(z+1)) (by omega) (by omega)).2
    omega

theorem prime_fibre_payment (h f B : Nat) (hf : 1 ≤ f) (fh : f < h)
    (xs : List Nat) (hx : ∀ x ∈ xs, x ≤ h-1)
    (hB : B ≤ xs.length + xs.sum) :
    mass h f xs.length B ≤ f * xs.length + (xs.map (min (h-f))).sum := by
  unfold mass
  have h1 := pay_monotone (h-f) (h-1) (B-xs.length) xs.sum (by omega) (by omega) (by omega)
  have h2 := list_mass (h-f) (h-1) (by omega) (by omega) xs hx
  omega

-- The exact extreme occupancy pattern is lower than every feasible profile.
#print axioms residue_merge
#print axioms pay_subadditive
#print axioms pay_single
#print axioms list_mass
#print axioms pay_step
#print axioms pay_monotone
#print axioms mass_step
#print axioms prime_fibre_payment
end PrimeMass67
