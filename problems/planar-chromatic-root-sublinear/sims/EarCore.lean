import Std

namespace EarCore

/-- Two distinct incident vertices on each side force a matching of size two.
    Applied to attachments of an outside connected component to a core. -/
theorem attachment_matching {A B : Type} (E : A → B → Prop)
    (ha : ∃ a₁ a₂ b₁ b₂, a₁ ≠ a₂ ∧ E a₁ b₁ ∧ E a₂ b₂)
    (hb : ∃ a₁ a₂ b₁ b₂, b₁ ≠ b₂ ∧ E a₁ b₁ ∧ E a₂ b₂) :
    ∃ a₁ a₂ b₁ b₂, a₁ ≠ a₂ ∧ b₁ ≠ b₂ ∧ E a₁ b₁ ∧ E a₂ b₂ := by
  classical
  obtain ⟨a₁,a₂,b₁,b₂,hne,h₁,h₂⟩ := ha
  by_cases he : b₁ = b₂
  · subst b₂
    obtain ⟨a₃,a₄,b₃,b₄,hb,h₃,h₄⟩ := hb
    have aux : ∀ a b, b ≠ b₁ → E a b →
        ∃ x y u v, x ≠ y ∧ u ≠ v ∧ E x u ∧ E y v := by
      intro a b hneq hab
      by_cases haa : a = a₁
      · exact ⟨a,a₂,b,b₁,by simpa [haa] using hne,hneq,hab,h₂⟩
      · exact ⟨a,a₁,b,b₁,haa,hneq,hab,h₁⟩
    by_cases h : b₃ = b₁
    · apply aux a₄ b₄ _ h₄
      intro h₄₁
      exact hb (h.trans h₄₁.symm)
    · exact aux a₃ b₃ h h₃
  · exact ⟨a₁,a₂,b₁,b₂,hne,he,h₁,h₂⟩

/-- Every path, or closed cycle, has an orientation of traversal using at most
    floor(length/2) reverse arcs. -/
theorem choose_direction (len rev : Nat) (h : rev ≤ len) :
    rev ≤ len/2 ∨ len-rev ≤ len/2 := by omega

/-- Block and ear assembly sizes add without double-counting the anchor. -/
theorem attachment_size (n m : Nat) (hn : 1 ≤ n) (hm : 1 ≤ m) :
    (n+m-1)-1 = (n-1)+(m-1) := by omega

/-- Coarse uniform constants for the analytic block summation. -/
theorem eta_constant : 2 * 64 < (10000:Nat) := by decide

theorem delta_constant : 4 * (512 * 100 + 13824) < (1000000:Nat) := by decide

theorem power3_bound (d : Nat) : d^3 ≤ (d+1)^4 := by
  have h : d^3 ≤ (d+1)^3 := Nat.pow_le_pow_left (by omega) 3
  have h' : (d+1)^3 ≤ (d+1)^3*(d+1) := by
    calc
      (d+1)^3 = (d+1)^3*1 := by simp
      _ ≤ (d+1)^3*(d+1) := Nat.mul_le_mul_left _ (by omega)
  exact Nat.le_trans h (by simpa [Nat.pow_succ] using h')

theorem power4_bound (d : Nat) : d^4 ≤ (d+1)^6 := by
  have h : d^4 ≤ (d+1)^4 := Nat.pow_le_pow_left (by omega) 4
  have h' : (d+1)^4 ≤ (d+1)^4*(d+1)^2 := by
    calc
      (d+1)^4 = (d+1)^4*1 := by simp
      _ ≤ (d+1)^4*(d+1)^2 := Nat.mul_le_mul_left _ (Nat.one_le_pow 2 (d+1) (by omega))
  exact Nat.le_trans h (by simpa [← Nat.pow_add] using h')

#print axioms attachment_matching
#print axioms choose_direction
#print axioms attachment_size
#print axioms eta_constant
#print axioms delta_constant
#print axioms power3_bound
#print axioms power4_bound

end EarCore
