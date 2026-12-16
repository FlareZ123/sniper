import Std
namespace PrefixHoles43
theorem take_erase_late {α : Type} (l : List α) (r i : Nat) (h : r ≤ i) :
    (l.eraseIdx i).take r = l.take r := by
  induction l generalizing r i with
  | nil => simp
  | cons x xs ih =>
    cases r with
    | zero => simp
    | succ r =>
      cases i with
      | zero => omega
      | succ i =>
        simp only [List.eraseIdx_cons_succ, List.take_succ_cons]
        rw [ih r i (by omega)]

theorem take_erase_prefix {α : Type} (l : List α) (r i : Nat) :
    (l.eraseIdx i).take r = ((l.take (r+1)).eraseIdx (min i r)).take r := by
  induction l generalizing r i with
  | nil => simp
  | cons x xs ih =>
    cases r with
    | zero => simp
    | succ r =>
      cases i with
      | zero => simp [List.take_take]
      | succ i =>
        simp only [Nat.succ_min_succ, List.eraseIdx_cons_succ, List.take_succ_cons]
        exact congrArg (List.cons x) (ih r i)

def ins (x : Int) : List Int → List Int
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins x ys

theorem take_insert_prefix (x : Int) (l : List Int) (r : Nat) :
    (ins x l).take r = (ins x (l.take r)).take r := by
  induction l generalizing r with
  | nil => simp [ins]
  | cons y ys ih =>
    cases r with
    | zero => simp
    | succ r =>
      simp only [List.take_succ_cons, ins]
      split
      · cases r <;> simp [List.take_take]
      · simp [ih]

theorem take_insert_late (x : Int) (l : List Int) (r : Nat)
    (hlen : r ≤ l.length) (h : ∀ y ∈ l.take r, y < x) :
    (ins x l).take r = l.take r := by
  induction l generalizing r with
  | nil => simp at hlen; subst r; simp
  | cons y ys ih =>
    cases r with
    | zero => simp
    | succ r =>
      have hy : y < x := h y (by simp)
      have hh : ∀ z ∈ ys.take r, z < x := by
        intro z hz
        exact h z (by simp [hz])
      simp only [ins, show ¬ x ≤ y by omega, ite_false, List.take_succ_cons]
      rw [ih r (by simpa using hlen) hh]

def gaps : Int → List Int → Int → Int
  | x, [], z => z-x
  | x, y::ys, z => (y-x) + gaps y ys z

theorem gap_telescopes (x : Int) (l : List Int) (z : Int) :
    gaps x l z = z-x := by
  induction l generalizing x with
  | nil => rfl
  | cons y ys ih => simp only [gaps, ih]; omega

def weightedGaps : Int → List Int → Int → Int → Int
  | x, [], z, v => (z-x)*v
  | x, y::ys, z, v => (y-x)*v + weightedGaps y ys z v

theorem weighted_gap_telescopes (x : Int) (l : List Int) (z v : Int) :
    weightedGaps x l z v = (z-x)*v := by
  induction l generalizing x with
  | nil => rfl
  | cons y ys ih =>
    simp only [weightedGaps, ih]
    rw [← Int.add_mul]
    congr 1 <;> omega

theorem survival_budget (b k removed : Nat) (hk : k < b) (hr : removed ≤ k) :
    b - removed ≥ b - k ∧ b - removed - 1 ≥ b - k - 1 := by omega

theorem occupied_budget (o b p e : Nat) (hp : p ≤ o+b) (he : e+b=p) :
    e ≤ o ∧ o-e=o+b-p := by omega

#print axioms take_erase_late
#print axioms take_erase_prefix
#print axioms take_insert_prefix
#print axioms take_insert_late
#print axioms gap_telescopes
#print axioms weighted_gap_telescopes
#print axioms survival_budget
#print axioms occupied_budget
end PrefixHoles43
