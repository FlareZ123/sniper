import Std.Tactic

namespace WeightedTemporal

def total : List Int -> Int
  | [] => 0
  | x :: xs => x + total xs

def weighted : List Int -> Int
  | [] => 0
  | x :: xs => ((xs.length : Int) + 1) * x + weighted xs

def suffixOK : List Int -> Prop
  | [] => True
  | x :: xs => weighted (x :: xs) <= 0 ∧ suffixOK xs

theorem weighted_step (x : Int) (xs : List Int) :
    weighted (x :: xs) =
      ((xs.length : Int) + 1) * total (x :: xs) +
        (weighted xs - (xs.length : Int) * total xs) - total xs := by
  simp only [weighted, total, Int.mul_add, Int.add_mul]
  omega

theorem suffix_bounds (xs : List Int) (h : suffixOK xs) :
    total xs <= 0 ∧ (xs.length : Int) * total xs <= weighted xs := by
  induction xs with
  | nil => simp [total, weighted]
  | cons x xs ih =>
    change weighted (x :: xs) <= 0 ∧ suffixOK xs at h
    obtain ⟨hs, hb⟩ := ih h.2
    have he := weighted_step x xs
    have hb' : ((xs.length : Int) + 1) * total (x :: xs) <= weighted (x :: xs) := by
      omega
    have hp : total (x :: xs) <= 0 := by
      by_cases hpos : total (x :: xs) <= 0
      · exact hpos
      · have hn : 0 ≤ (xs.length : Int) := Int.natCast_nonneg _
        have hl : 0 < (xs.length : Int) + 1 := by omega
        have hm := Int.mul_pos hl (show 0 < total (x :: xs) by omega)
        omega
    constructor
    · exact hp
    · simpa only [List.length_cons, Int.natCast_succ] using hb'

theorem suffix_unique (xs : List Int) (h : suffixOK xs) (hz : total xs = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    change weighted (a :: xs) <= 0 ∧ suffixOK xs at h
    obtain ⟨hs, hb⟩ := suffix_bounds xs h.2
    have he := weighted_step a xs
    rw [hz, Int.mul_zero] at he
    have htail : total xs = 0 := by omega
    have ha : a = 0 := by
      change a + total xs = 0 at hz
      omega
    intro x hx
    rcases List.mem_cons.mp hx with heq | hm
    · simpa [heq] using ha
    · exact ih h.2 htail x hm

#print axioms suffix_unique
end WeightedTemporal
