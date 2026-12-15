import Lean
namespace Packing110

abbrev Entry := Nat × Nat

def entryOK (t : Nat) (p : Entry) : Prop :=
  t ≤ p.1 ∧ p.1 ≤ 13 ∧
  (p.2 = 0 ∨ (p.2 = 1 ∧ 11 ≤ t + p.1) ∨
    (p.2 = 2 ∧ 13 ≤ t + p.1) ∨ (3 ≤ p.2 ∧ p.2 + 12 ≤ t + p.1))

def sumD (xs : List Entry) : Nat := (xs.map Prod.fst).sum
def sumC (xs : List Entry) : Nat := (xs.map Prod.snd).sum
def nPos : List Entry → Nat
  | [] => 0
  | p :: ps => (if p.2 = 0 then 0 else 1) + nPos ps

theorem sumAffine (xs : List Entry) (A B C : Nat)
    (h : ∀ p ∈ xs, A * p.2 + B ≤ C * p.1) :
    A * sumC xs + B * xs.length ≤ C * sumD xs := by
  induction xs with
  | nil => simp [sumC, sumD]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps := ih (fun q hq => h q (by simp [hq]))
    simp only [sumC, sumD, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one] at hp hps ⊢
    omega

theorem sumT4 (xs : List Entry) (h : ∀ p ∈ xs, entryOK 4 p) :
    3 * sumC xs + 3 * nPos xs + 8 * xs.length ≤ 2 * sumD xs := by
  induction xs with
  | nil => simp [sumC, sumD, nPos]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps := ih (fun q hq => h q (by simp [hq]))
    rcases p with ⟨d,c⟩
    simp only [entryOK] at hp
    simp only [sumC, sumD, List.map_cons, List.sum_cons, List.length_cons, nPos] at hps ⊢
    split <;> omega

theorem sumT4exact (xs : List Entry) (h : ∀ p ∈ xs, entryOK 4 p)
    (hc : ∀ p ∈ xs, p.2 ≠ 0 → p.2 = 3) :
    4 * xs.length + 7 * nPos xs ≤ sumD xs := by
  induction xs with
  | nil => simp [sumD, nPos]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hc' := hc p (by simp)
    have hps := ih (fun q hq => h q (by simp [hq])) (fun q hq => hc q (by simp [hq]))
    rcases p with ⟨d,c⟩
    simp only [entryOK] at hp
    simp only [sumD, List.map_cons, List.sum_cons, List.length_cons, nPos] at hps ⊢
    split
    · omega
    · have h3 := hc' (by assumption)
      omega

theorem noLargeIncidence (t : Nat) (xs : List Entry)
    (hlen : 6 ≤ xs.length) (hD : sumD xs + t = 52) (hC : sumC xs = 3*t)
    (ht : 4 ≤ t) (h : ∀ p ∈ xs, entryOK t p)
    (hpos : t = 4 → 4 ≤ nPos xs)
    (hpos4 : t = 4 → nPos xs = 4 → ∀ p ∈ xs, p.2 ≠ 0 → p.2 = 3) : False := by
  have ht7 : t ≤ 7 := by
    by_cases h8 : 8 ≤ t
    · have hs := sumAffine xs 0 8 1 (fun p hp => by
        have hv := h p hp
        unfold entryOK at hv
        omega)
      omega
    · omega
  by_cases h4 : t = 4
  · subst t
    have hb := sumT4 xs h
    have hlo := hpos rfl
    have hn : nPos xs = 4 := by omega
    have hs := sumT4exact xs h (hpos4 rfl hn)
    omega
  by_cases h5 : t = 5
  · subst t
    have hs := sumAffine xs 7 23 5 (fun p hp => by
      have hv := h p hp
      rcases p with ⟨d,c⟩
      unfold entryOK at hv
      omega)
    omega
  · have hs := sumAffine xs 1 5 1 (fun p hp => by
      have hv := h p hp
      rcases p with ⟨d,c⟩
      unfold entryOK at hv
      omega)
    omega

#print axioms sumAffine
#print axioms sumT4
#print axioms sumT4exact
#print axioms noLargeIncidence
end Packing110
