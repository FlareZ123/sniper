import Lean

namespace EqualInradiusThin

/-- Even square has even root. -/
theorem even_of_even_sq (a : Nat) (h : a * a % 2 = 0) : a % 2 = 0 := by
  rw [Nat.mul_mod] at h
  have ha : a % 2 < 2 := Nat.mod_lt _ (by decide)
  by_cases hn : a % 2 = 0
  · exact hn
  ·
    have : a % 2 = 1 := by omega
    simp [this] at h

/-- Integer obstruction behind the quantitative sqrt(2)-trapezoid bound. -/
theorem no_sqrt_two (b a : Nat) (ha : 0 < a) : b*b ≠ 2*a*a := by
  induction a using Nat.strongRecOn generalizing b with
  | ind a ih =>
    intro he
    have hb2 : b % 2 = 0 := even_of_even_sq b (by rw [he]; simp [Nat.mul_assoc])
    let c := b / 2
    have hb : b = 2*c := by dsimp [c]; omega
    have hc : a*a = 2*c*c := by
      rw [hb] at he
      grind
    have hc2 : a % 2 = 0 := even_of_even_sq a (by rw [hc]; simp [Nat.mul_assoc])
    let d := a / 2
    have hd : a = 2*d := by dsimp [d]; omega
    have hda : d < a := by dsimp [d]; omega
    have hdp : 0 < d := by omega
    have he' : c*c = 2*d*d := by
      rw [hd] at hc
      grind
    exact ih d hda c hdp he'

/-- Squared integer gap at least 1 in one direction. -/
theorem sqrt_two_square_gap (b a : Nat) (ha : 0 < a) :
    b*b + 1 ≤ 2*a*a ∨ 2*a*a + 1 ≤ b*b := by
  have h := no_sqrt_two b a ha
  omega

#print axioms even_of_even_sq
#print axioms no_sqrt_two
#print axioms sqrt_two_square_gap
end EqualInradiusThin
