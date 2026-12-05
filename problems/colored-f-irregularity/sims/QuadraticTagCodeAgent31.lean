import Std

/-! Core arithmetic for the quadratic mixed-radix tag-code construction.
The graph, asymptotic and number-field embedding arguments remain analytic. -/
namespace QuadraticTagCodeAgent31

theorem mixedRadix (L a b c d : Nat) (ha : a < L) (hc : c < L)
    (h : a + L*b = c + L*d) : a = c ∧ b = d := by
  have hL : 0 < L := by omega
  have hm := congrArg (fun x : Nat => x % L) h
  simp [Nat.add_mod, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hc] at hm
  have hab : L*b = L*d := by omega
  exact ⟨hm, Nat.eq_of_mul_eq_mul_left hL hab⟩

-- A difference vector cannot vanish in both linear coordinates if their
-- determinant is nonzero.
theorem invertibleIntegerPair (a b c d p q : Int)
    (hdet : a*d - b*c ≠ 0)
    (h1 : a*p + b*q = 0) (h2 : c*p + d*q = 0) : p = 0 ∧ q = 0 := by
  have hp : (a*d - b*c)*p = 0 := by grind
  have hq : (a*d - b*c)*q = 0 := by grind
  exact ⟨(Int.mul_eq_zero.mp hp).resolve_left hdet, (Int.mul_eq_zero.mp hq).resolve_left hdet⟩

-- The exact norm and descent identities for Q(sqrt 2).
theorem normMul (a b c d : Int) :
    (a*c + 2*b*d)^2 - 2*(a*d + b*c)^2 = (a^2 - 2*b^2)*(c^2 - 2*d^2) := by
  grind

theorem squareEven (a : Nat) (h : a*a % 2 = 0) : a % 2 = 0 := by
  have h' : (a % 2)*(a % 2) % 2 = 0 := by rw [← Nat.mul_mod]; exact h
  have hr : a % 2 < 2 := Nat.mod_lt _ (by decide)
  by_cases hn : a % 2 = 0
  · exact hn
  · have hodd : a % 2 = 1 := by omega
    simp [hodd] at h'

theorem nonsquareTwo (a b : Nat) (h : a*a = 2*(b*b)) : a = 0 ∧ b = 0 := by
  induction b using Nat.strongRecOn generalizing a with
  | ind b ih =>
    by_cases hz : b = 0
    · subst b; simp at h; exact ⟨(Nat.mul_eq_zero.mp h).elim id id, rfl⟩
    · have ha2 : a % 2 = 0 := squareEven a (by omega)
      have ha : a = 2*(a/2) := by omega
      have he : b*b = 2*((a/2)*(a/2)) := by
        have hh : (2*(a/2))*(2*(a/2)) = 2*(b*b) := by
          rw [← ha]
          exact h
        grind
      have hb2 : b % 2 = 0 := squareEven b (by omega)
      have hba : b = 2*(b/2) := by omega
      have hs : (a/2)*(a/2) = 2*((b/2)*(b/2)) := by
        have hh : (2*(b/2))*(2*(b/2)) = 2*((a/2)*(a/2)) := by
          rw [← hba]
          exact he
        grind
      have hlt : b/2 < b := by omega
      obtain ⟨_, hb⟩ := ih (b/2) hlt (a/2) hs
      omega

end QuadraticTagCodeAgent31
#print axioms QuadraticTagCodeAgent31.mixedRadix
#print axioms QuadraticTagCodeAgent31.invertibleIntegerPair
#print axioms QuadraticTagCodeAgent31.normMul
#print axioms QuadraticTagCodeAgent31.nonsquareTwo
