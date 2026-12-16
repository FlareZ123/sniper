import Std
namespace Threshold104
def countTrue : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + countTrue bs
def creditOK : List (Bool × Bool) → Int → Prop
  | [], s => 0 ≤ s
  | (u,x) :: ws, s =>
    0 ≤ s ∧ creditOK ws (s + (if u then 1 else 0) - (if x then 1 else 0))
def prefixCredits (ws : List (Bool × Bool)) (s : Int) : Prop :=
  ∀ l : Nat, l ≤ ws.length →
    0 ≤ s + (countTrue ((ws.take l).map Prod.fst) : Int) -
      (countTrue ((ws.take l).map Prod.snd) : Int)
theorem credit_iff (ws : List (Bool × Bool)) (s : Int) :
    creditOK ws s ↔ prefixCredits ws s := by
  induction ws generalizing s with
  | nil =>
      simp [creditOK, prefixCredits, countTrue]
  | cons w ws ih =>
      rw [creditOK, ih]
      constructor
      · rintro ⟨hs,h⟩ l hl
        cases l with
        | zero => simpa [countTrue] using hs
        | succ l =>
            have h' := h l (by simpa using hl)
            simp [List.take_succ_cons, countTrue] at h' ⊢
            cases w with
            | mk u x => cases u <;> cases x <;> simp at h' ⊢ <;> omega
      · intro h
        refine ⟨?_, ?_⟩
        · have hz := h 0 (by omega)
          simpa [countTrue] using hz
        · intro l hl
          have h' := h (l+1) (by simp; omega)
          simp [List.take_succ_cons, countTrue] at h' ⊢
          cases w with
          | mk u x => cases u <;> cases x <;> simp at h' ⊢ <;> omega
theorem ballot_remaining (n k l a : Nat) (hl : l ≤ n) (ha : a ≤ k) :
    2 * (k-a) ≤ n-l ↔ 2*k + l ≤ n + 2*a := by omega
theorem suffix_cap (k l c : Nat) (h : min k l ≤ c) (a : Nat)
    (ha : a ≤ k) (hb : a ≤ l) : a ≤ c := by omega
#print axioms credit_iff
#print axioms ballot_remaining
#print axioms suffix_cap
end Threshold104
