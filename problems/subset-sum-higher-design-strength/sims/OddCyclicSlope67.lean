import Std
namespace Slope67

def primeLike (p : Int) : Prop := ∀ a b : Int, p ∣ a*b → p ∣ a ∨ p ∣ b

theorem no_small_dvd (p x : Int) (_hp : 0 < p) (h0 : 0 ≤ x) (h1 : x < p) (h : p ∣ x) : x = 0 := by
  exact (Int.emod_eq_of_lt h0 h1).symm.trans (Int.emod_eq_zero_of_dvd h)

theorem cancel_dvd (p a b : Int) (h : primeLike p) (ha : ¬ p ∣ a) (hab : p ∣ a*b) : p ∣ b := by
  exact (h a b hab).resolve_left ha

theorem certificate1 (r s : Int) :
  4*(6*s*s-6*r*s+r*(r-1)) + 6*s*(4*(r+1)*(r-s)-1)
    = (r+1-1) * (24*s*(r-s)) + 4*r*(r-1)-6*s := by grind

-- Combination after multiplying the first identity by (r+1).
theorem certificate2 (r s : Int) :
  4*((r+1)*(6*s*s-6*r*s+r*(r-1))) + 6*(s*(4*(r+1)*(r-s)-1))
    = 4*(r+1)*r*(r-1)-6*s := by grind

theorem certificate3 (r s e : Int) :
  2*(2*(r+1)*s*(r-s)+s+r*r-e) - s*(4*(r+1)*(r-s)-1)
    = 3*s+2*r*r-2*e := by grind

theorem certificate4 (r s e : Int) :
  (4*(r+1)*r*(r-1)-6*s) + 2*(3*s+2*r*r-2*e)
    = 4*(r*r*r+r*r-r-e) := by grind

theorem odd_factor (r : Int) : r*r*r+r*r-r-1 = (r+1)*((r+1)*(r-1)) := by grind

theorem even_factor (r : Int) : r*r*r+r*r-r = r*(r*r+r-1) := by grind

theorem certificate5 (r s : Int) :
  (4*(r+1)*(r-s)-1) - 4*(r*r+r-1) = 3-4*(r+1)*s := by grind

theorem certificate6 (r s : Int) :
  r*(3-4*(r+1)*s) + 4*s*(r*r+r-1) = 3*r-4*s := by grind

theorem certificate7 (r s : Int) :
  3*(3*r-4*s) + 4*(3*s+2*r*r) = r*(9+8*r) := by grind

theorem certificate8 (r : Int) :
  64*(r*r+r-1) - (8*r+9)*(8*r-1) = -55 := by grind

theorem not_dvd_small (p x : Int) (hp : 0 < p) (h0 : 0 < x) (h1 : x < p) : ¬ p ∣ x := by
  intro h
  have := no_small_dvd p x hp (by omega) h1 h
  omega

theorem low_residue (p r s : Int) (hp : 5 ≤ p) (hprime : primeLike p)
    (hr0 : 0 ≤ r) (hr : 2*r ≤ p-3) (hs0 : 0 ≤ s) (hs : s < p)
    (hA : p ∣ (r+1)*(6*s*s-6*r*s+r*(r-1)))
    (hB : p ∣ 2*(r+1)*s*(r-s)+s+r*r-r%2)
    (hC : p ∣ s*(4*(r+1)*(r-s)-1)) : s = 0 ∧ (r = 0 ∨ r = 1) := by
  have hp0 : 0 < p := by omega
  have hnr1 : ¬ p ∣ r+1 := not_dvd_small p (r+1) hp0 (by omega) (by omega)
  have hn4 : ¬ p ∣ 4 := not_dvd_small p 4 hp0 (by omega) (by omega)
  have hn2 : ¬ p ∣ 2 := not_dvd_small p 2 hp0 (by omega) (by omega)
  have hn3 : ¬ p ∣ 3 := not_dvd_small p 3 hp0 (by omega) (by omega)
  have hn6 : ¬ p ∣ 6 := by
    intro h
    have hh : p ∣ 2*3 := by simpa using h
    exact (hprime 2 3 hh).elim hn2 hn3
  by_cases hsz : s = 0
  · subst s
    simp at hA
    have hh : p ∣ r*(r-1) := by
      apply cancel_dvd p (r+1) _ hprime hnr1
      simpa using hA
    cases hprime r (r-1) hh with
    | inl h => exact ⟨rfl, Or.inl (no_small_dvd p r hp0 hr0 (by omega) h)⟩
    | inr h =>
      by_cases hz : r = 0
      · exact ⟨rfl, Or.inl hz⟩
      · have := no_small_dvd p (r-1) hp0 (by omega) (by omega) h
        exact ⟨rfl, Or.inr (by omega)⟩
  · exfalso
    have hns : ¬ p ∣ s := not_dvd_small p s hp0 (by omega) hs
    have hC' := cancel_dvd p s _ hprime hns hC
    have hD : p ∣ 4*(r+1)*r*(r-1)-6*s := by
      rw [← certificate2]
      have ha := Int.dvd_mul_of_dvd_right (b := (4 : Int)) hA
      have hc := Int.dvd_mul_of_dvd_right (b := (6 : Int)) hC
      have hh := Int.dvd_add ha hc
      exact hh
    have hF : p ∣ 3*s+2*r*r-2*(r%2) := by
      rw [← certificate3]
      have hb := Int.dvd_mul_of_dvd_right (b := (2 : Int)) hB
      have hh := Int.dvd_sub hb hC
      exact hh
    have hG : p ∣ r*r*r+r*r-r-r%2 := by
      apply cancel_dvd p 4 _ hprime hn4
      rw [← certificate4]
      have hf := Int.dvd_mul_of_dvd_right (b := (2 : Int)) hF
      exact Int.dvd_add hD hf
    have hn6s : ¬ p ∣ 6*s := fun h => hns (cancel_dvd p 6 s hprime hn6 h)
    have hnr0 : r ≠ 0 := by
      intro he
      subst r
      simp at hD
      exact hn6s hD
    have hnr : ¬ p ∣ r := not_dvd_small p r hp0 (by omega) (by omega)
    rcases (show r%2=0 ∨ r%2=1 by omega) with he|ho
    · rw [he, Int.sub_zero, even_factor] at hG
      have hQ := cancel_dvd p r _ hprime hnr hG
      have hJ : p ∣ 3-4*(r+1)*s := by
        rw [← certificate5]
        exact Int.dvd_sub hC' (Int.dvd_mul_of_dvd_right (b := (4 : Int)) hQ)
      have hK : p ∣ 3*r-4*s := by
        rw [← certificate6]
        have h1 := Int.dvd_mul_of_dvd_right (b := r) hJ
        have h2 := Int.dvd_mul_of_dvd_right (b := 4*s) hQ
        exact Int.dvd_add h1 h2
      have hL : p ∣ 8*r+9 := by
        have hf : p ∣ 3*s+2*r*r := by simpa [he] using hF
        have h : p ∣ r*(8*r+9) := by
          rw [Int.add_comm (8*r) 9, ← certificate7 r s]
          exact Int.dvd_add (Int.dvd_mul_of_dvd_right (b := (3 : Int)) hK)
            (Int.dvd_mul_of_dvd_right (b := (4 : Int)) hf)
        exact cancel_dvd p r _ hprime hnr h
      have h55 : p ∣ (55 : Int) := by
        apply Int.dvd_neg.mp
        rw [← certificate8 r]
        exact Int.dvd_sub (Int.dvd_mul_of_dvd_right (b := (64 : Int)) hQ)
          (Int.dvd_mul_of_dvd_left (c := 8*r-1) hL)
      have h511 : p ∣ (5 : Int) ∨ p ∣ (11 : Int) := hprime 5 11 (by simpa using h55)
      have hp511 : p = 5 ∨ p = 11 := by
        rcases h511 with h|h
        · have := Int.le_of_dvd (by decide : (0 : Int) < 5) h
          omega
        · have := Int.le_of_dvd (by decide : (0 : Int) < 11) h
          have hh : p=5 ∨ p=6 ∨ p=7 ∨ p=8 ∨ p=9 ∨ p=10 ∨ p=11 := by omega
          rcases hh with hh|hh|hh|hh|hh|hh|hh <;> subst p
          · exact Or.inl rfl
          · omega
          · omega
          · omega
          · omega
          · omega
          · exact Or.inr rfl
      rcases hp511 with h|h
      · subst p; omega
      · subst p
        have hr24 : r = 2 ∨ r = 4 := by omega
        rcases hr24 with h|h <;> subst r <;> omega
    · rw [ho, odd_factor] at hG
      have h := cancel_dvd p (r+1) _ hprime hnr1 hG
      have h := cancel_dvd p (r+1) _ hprime hnr1 h
      have hr1 := no_small_dvd p (r-1) hp0 (by omega) (by omega) h
      have hre : r = 1 := by omega
      subst r
      simp at hD
      exact hn6s hD

theorem high_residue (p s : Int) (hp : 5 ≤ p) (hodd : p % 2 = 1)
    (hs0 : 0 ≤ s) (hs : s < p)
    (hB : p ∣ 2*p*s*(p-1-s)+s+(p-1)*(p-1)-(p-1)%2) : s = p-1 := by
  have he : (p-1)%2 = 0 := by omega
  rw [he, Int.sub_zero] at hB
  have hsub : p ∣ p*(2*s*(p-1-s)+p-2) := ⟨_, rfl⟩
  have heq : 2*p*s*(p-1-s)+s+(p-1)*(p-1)-p*(2*s*(p-1-s)+p-2) = s+1 := by grind
  have h : p ∣ s+1 := heq ▸ Int.dvd_sub hB hsub
  by_cases hn : s = p-1
  · exact hn
  · exact False.elim (not_dvd_small p (s+1) (by omega) (by omega) (by omega) h)

#print axioms low_residue
#print axioms high_residue
#print axioms certificate2
#print axioms certificate3
#print axioms certificate4
#print axioms odd_factor
#print axioms even_factor
#print axioms certificate5
#print axioms certificate6
#print axioms certificate7
#print axioms certificate8
end Slope67
