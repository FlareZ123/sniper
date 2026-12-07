import Std
namespace ExternalSpine68
theorem above_or_first_below (js : List Nat) (j : Nat)
    (hneq : ∀ i ∈ js, i ≠ j) :
    (∀ i ∈ js, j < i) ∨
      ∃ (pre : List Nat) (i : Nat) (post : List Nat),
        js = pre ++ i :: post ∧ (∀ x ∈ pre, j < x) ∧ i < j := by
  induction js with
  | nil => exact Or.inl (by simp)
  | cons a rest ih =>
    have ha : a ≠ j := hneq a (by simp)
    by_cases hab : j < a
    · have hr : ∀ i ∈ rest, i ≠ j := by
        intro i hi
        exact hneq i (by simp [hi])
      rcases ih hr with hall | ⟨pre, i, post, heq, hp, hi⟩
      · left
        intro x hx
        simp at hx
        rcases hx with rfl | hx
        · exact hab
        · exact hall x hx
      · right
        refine ⟨a :: pre, i, post, ?_, ?_, hi⟩
        · simp [heq]
        · intro x hx
          simp at hx
          rcases hx with rfl | hx
          · exact hab
          · exact hp x hx
    · right
      exact ⟨[], a, rest, by simp, by simp, by omega⟩

theorem first_single_bound (js : List Nat) (j e d D : Nat)
    (hneq : ∀ i ∈ js, i ≠ j)
    (hd : d ≤ D)
    (hcap : ∀ pre rest : List Nat, js = pre ++ rest →
        (∀ i ∈ pre, j < i) → 2 * (e + pre.length) ≤ d + 1)
    (hcost : ∀ (pre : List Nat) (i : Nat) (post : List Nat),
        js = pre ++ i :: post → i < j →
        d + 2 * (post.length + 1) + 1 ≤ D) :
    e + js.length ≤ (D + 1) / 2 := by
  rcases above_or_first_below js j hneq with hall | ⟨pre, i, post, heq, hp, hi⟩
  · have h := hcap js [] (by simp) hall
    omega
  · have h₁ := hcap pre (i :: post) heq hp
    have h₂ := hcost pre i post heq hi
    have hlen : js.length = pre.length + (post.length + 1) := by
      simp [heq, Nat.add_comm]
    omega

theorem all_double_bound (K D e₀ eFinal : Nat)
    (he : e₀ ≤ D) (hc : 2*K + eFinal ≤ e₀ + 1) :
    K ≤ (D+1)/2 := by omega
theorem all_double_final (K D e₀ eFinal : Nat)
    (he : e₀ ≤ D) (hf : 0 < eFinal) (hc : 2*K + eFinal ≤ e₀) :
    K + 1 ≤ (D+1)/2 := by omega
theorem after_first_single (K₀ e Kafter eFinal D : Nat)
    (hfirst : K₀ + e ≤ (D+1)/2)
    (hrest : Kafter + eFinal ≤ e) :
    K₀ + Kafter + eFinal ≤ (D+1)/2 := by omega
theorem block_charge (l z K last : Nat)
    (hL : l ≥ 2) (hz : l ≤ 2*z)
    (hK : K + last ≤ l/2) :
    K + last ≤ z := by omega
theorem sum_le_cap (xs : List Nat) (B : Nat)
    (h : ∀ x ∈ xs, x ≤ B) :
    xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons a rest ih =>
    have ha := h a (by simp)
    have hr : ∀ x ∈ rest, x ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have hi := ih hr
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n
theorem spine_leaf_bound (m terminal : Nat) (branches : List Nat)
    (hb : branches.length ≤ m)
    (ht : terminal ≤ fac m)
    (h : ∀ x ∈ branches, x ≤ fac m) :
    branches.sum + terminal ≤ fac (m+1) := by
  have hs := sum_le_cap branches (fac m) h
  have hm := Nat.mul_le_mul_right (fac m) hb
  rw [fac, Nat.succ_mul]
  omega
#print axioms first_single_bound
#print axioms all_double_bound
#print axioms all_double_final
#print axioms after_first_single
#print axioms block_charge
#print axioms spine_leaf_bound
end ExternalSpine68
