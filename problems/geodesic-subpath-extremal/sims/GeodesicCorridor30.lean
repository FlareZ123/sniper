import Std

namespace GeodesicCorridor30

-- The two endpoint distance functions in a diameter-D bipartite graph.
theorem ball_intersection_exact (D i a b : Nat)
    (hi : i ≤ D) (hab : D ≤ a + b) (ha : a ≤ i) (hb : b ≤ D-i) :
    a = i ∧ b = D-i := by omega

theorem forbidden_forward (D i dxu dyu dxv dyv : Nat)
    (hi : i+1 ≤ D) (hu : dxu = i) (hv : dxv = i+1)
    (hoff : D < dxu+dyu) (hon : dxv+dyv = D) :
    ¬ dyu ≤ dyv+1 := by omega

-- The local edge deficit bounds the size of the preceding corridor slice.
theorem corridor_lower (w c d l m : Nat) (hc : c ≤ w)
    (hl : 0 < l) (hd : l ≤ d) (hm : (w-c)*d ≤ m) :
    w - m/l ≤ c := by
  have h₁ : (w-c)*l ≤ (w-c)*d := Nat.mul_le_mul_left _ hd
  have h₂ : (w-c)*l ≤ m := Nat.le_trans h₁ hm
  have h₃ : w-c ≤ m/l := (Nat.le_div_iff_mul_le hl).2 h₂
  omega

-- Inclusion-exclusion over a finite vertex list (or one fixed color class).
def count (p : α → Bool) : List α → Nat
  | [] => 0
  | a::as => (if p a then 1 else 0) + count p as

theorem intersection_lower (p q : α → Bool) (xs : List α) :
    count p xs + count q xs ≤ xs.length + count (fun x => p x && q x) xs := by
  induction xs with
  | nil => simp [count]
  | cons a xs ih =>
    cases hp : p a <;> cases hq : q a <;> simp [count, hp, hq] <;> omega

-- The size of two exclusive successor/predecessor sets controls pair extensions.
theorem product_quarter (a b w : Nat) (h : a+b ≤ w) : a*b ≤ w*w/4 := by
  have hab : a*b*4 ≤ (a+b)*(a+b) := by
    rcases Nat.le_total a b with h₁ | h₂
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h₁
      simp only [Nat.add_mul, Nat.mul_add]
      have he : a*k = k*a := Nat.mul_comm _ _
      omega
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h₂
      simp only [Nat.add_mul, Nat.mul_add]
      have he : b*k = k*b := Nat.mul_comm _ _
      omega
  exact (Nat.le_div_iff_mul_le (by decide : 0<4)).2
    (Nat.le_trans hab (Nat.mul_le_mul h h))

-- A complete cut and monotone arms imply exact distance, not just reachability.
theorem cross_cut_distance (a t b d left right : Nat)
    (h₁ : a ≤ t) (h₂ : t+1 ≤ b)
    (hl : left = t-a) (hr : right = b-(t+1))
    (hlower : b-a ≤ d) (hupper : d ≤ left+1+right) : d = b-a := by omega

-- A shortest excursion across a complete cut has exactly two steps.
theorem excursion_two (d : Nat) (hlo : 2 ≤ d) (hhi : d ≤ 2) : d = 2 := by omega

#print axioms ball_intersection_exact
#print axioms forbidden_forward
#print axioms corridor_lower
#print axioms intersection_lower
#print axioms product_quarter
#print axioms cross_cut_distance
#print axioms excursion_two
end GeodesicCorridor30
