import Std
namespace FiberRigidity68
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n
theorem fac_pos (m : Nat) : 0 < fac m := by
  induction m with
  | zero => decide
  | succ m ih => exact Nat.mul_pos (Nat.succ_pos m) ih
theorem equality_spine (m b S T : Nat)
    (hb : b ≤ m) (hs : S ≤ b * fac m) (ht : T ≤ fac m)
    (he : S + T = fac (m+1)) :
    b = m ∧ S = m * fac m ∧ T = fac m := by
  have hp := fac_pos m
  have hmul := Nat.mul_le_mul_right (fac m) hb
  have he' : S + T = m * fac m + fac m := by
    simpa [fac, Nat.succ_mul] using he
  have hbe : b = m := by
    by_cases h : b = m
    · exact h
    · have hlt : b < m := by omega
      have hml := Nat.mul_lt_mul_of_pos_right hlt hp
      omega
  exact ⟨hbe, by omega, by omega⟩
theorem capacity_equality (m blocks : Nat) (z : List Nat)
    (hblocks : blocks = z.length) (hpos : ∀ a ∈ z, 1 ≤ a)
    (hm : m ≤ blocks) (hs : z.sum ≤ m) :
    blocks = m ∧ ∀ a ∈ z, a = 1 := by
  have aux : ∀ l : List Nat, (∀ a ∈ l, 1 ≤ a) → l.length ≤ l.sum := by
    intro l h
    induction l with
    | nil => simp
    | cons a t ih =>
      have ha := h a (by simp)
      have ht : ∀ x ∈ t, 1 ≤ x := by
        intro x hx
        exact h x (by simp [hx])
      have hi := ih ht
      simp only [List.length_cons, List.sum_cons]
      omega
  have hlen := aux z hpos
  have heq : z.sum = z.length := by omega
  refine ⟨by omega, ?_⟩
  clear hblocks hm hs hlen
  induction z with
  | nil => simp
  | cons a t ih =>
    have ha := hpos a (by simp)
    have ht : ∀ x ∈ t, 1 ≤ x := by
      intro x hx
      exact hpos x (by simp [hx])
    have hlen := aux t ht
    simp only [List.sum_cons, List.length_cons] at heq
    have hae : a = 1 := by omega
    have hte : t.sum = t.length := by omega
    intro x hx
    simp at hx
    rcases hx with rfl | hx
    · exact hae
    · exact ih ht hte x hx
#print axioms equality_spine
#print axioms capacity_equality
end FiberRigidity68
