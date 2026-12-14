import Std
namespace BilateralResonance46Review33
def validWalk (w : List Int) : Prop := ∀ s ∈ w, s = 2 ∨ s = -1
def pcount : List Int → Nat
  | [] => 0
  | s :: w => (if s = 2 then 1 else 0) + pcount w
def qcount : List Int → Nat
  | [] => 0
  | s :: w => (if s = -1 then 1 else 0) + qcount w
theorem sum_eq_counts (w : List Int) (hw : validWalk w) :
    w.sum = 2 * (pcount w : Int) - (qcount w : Int) := by
  induction w with
  | nil => simp [pcount, qcount]
  | cons s w ih =>
    have hs : s = 2 ∨ s = -1 := hw s (by simp)
    have htail : validWalk w := by intro t ht; exact hw t (by simp [ht])
    simp only [List.sum_cons, pcount, qcount]
    rw [ih htail]
    rcases hs with h | h <;> simp [h] <;> omega
theorem length_eq_counts (w : List Int) (hw : validWalk w) :
    w.length = pcount w + qcount w := by
  induction w with
  | nil => simp [pcount, qcount]
  | cons s w ih =>
    have hs : s = 2 ∨ s = -1 := hw s (by simp)
    have htail : validWalk w := by intro t ht; exact hw t (by simp [ht])
    simp only [List.length_cons, pcount, qcount]
    rw [ih htail]
    rcases hs with h | h <;> simp [h] <;> omega
/-- Every closed walk using +2 and -1 has length divisible by three. -/
theorem return_length_multiple_three (w : List Int) (hw : validWalk w)
    (hsum : w.sum = 0) : ∃ t : Nat, w.length = 3*t := by
  have hcounts := sum_eq_counts w hw
  have hlen := length_eq_counts w hw
  have hq : qcount w = 2 * pcount w := by omega
  exact ⟨pcount w, by omega⟩
/-- The three and only three first-return words of length three. -/
theorem first_return_words (w : List Int) (hw : validWalk w)
    (hlen : w.length = 3) (hsum : w.sum = 0) :
    w = [2, -1, -1] ∨ w = [-1, 2, -1] ∨ w = [-1, -1, 2] := by
  cases w with
  | nil => simp at hlen
  | cons x xs =>
    cases xs with
    | nil => simp at hlen
    | cons y ys =>
      cases ys with
      | nil => simp at hlen
      | cons z zs =>
        cases zs with
        | nil =>
          have hx := hw x (by simp)
          have hy := hw y (by simp)
          have hz := hw z (by simp)
          simp only [List.sum_cons, List.sum_nil] at hsum
          rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> rcases hz with rfl | rfl <;> simp_all <;> omega
        | cons a as => simp at hlen
#print axioms sum_eq_counts
#print axioms length_eq_counts
#print axioms return_length_multiple_three
#print axioms first_return_words
end BilateralResonance46Review33
