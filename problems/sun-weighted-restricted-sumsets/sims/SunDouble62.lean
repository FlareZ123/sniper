import Std

/-! Arithmetic lemmas used by the sharp characteristic-zero one-doubled
slot theorem. These are not a formalization of arbitrary field sumsets.
The manuscript supplies the ordered-set/cardinality arguments. -/
namespace SunDouble62

def admissible (prev : Int) : List Int → Prop
  | [] => True
  | a :: xs => -1 ≤ a ∧ (a < 0 → 1 ≤ prev) ∧ admissible a xs

-- A deficit of one can use only a preceding surplus of at least one.
theorem amortized (prev : Int) (xs : List Int) (h : admissible prev xs) :
    xs.sum ≥ -(if 1 ≤ prev then 1 else 0) := by
  induction xs generalizing prev with
  | nil => simp; split <;> omega
  | cons a xs ih =>
    change -1 ≤ a ∧ (a < 0 → 1 ≤ prev) ∧ admissible a xs at h
    have ht := ih a h.2.2
    simp only [List.sum_cons]
    by_cases ha : 1 ≤ a
    · simp [ha] at ht
      split <;> omega
    · simp [ha] at ht
      by_cases hn : a < 0
      · have hp := h.2.1 hn
        simp [hp]
        omega
      · split <;> omega

theorem amortized_no_initial_credit (xs : List Int) (h : admissible 0 xs) :
    0 ≤ xs.sum := by
  have := amortized 0 xs h
  simpa using this

theorem first_deficit_cost (prev : Int) (xs : List Int) (h : admissible prev xs) :
    -1 ≤ xs.sum := by
  have := amortized prev xs h
  split at this <;> omega

-- A newly introduced strict surplus survives when the following step is
-- not a deficit, regardless of the size of the subsequent admissible list.
theorem protected_surplus (a b : Int) (xs : List Int)
    (ha : 1 ≤ a) (hb : 0 ≤ b) (h : admissible b xs) :
    1 ≤ (a :: b :: xs).sum := by
  have ht := amortized b xs h
  simp only [List.sum_cons]
  split at ht <;> omega

theorem pair_surplus (n : Int) (hn : 3 ≤ n) :
    0 ≤ ((2*n-1) - (n+1)) + (n-(n+1)) := by omega

theorem first_pair_strict (n : Int) (hn : 3 ≤ n) :
    1 ≤ (4*n-2)-(2*n+1)+(n-(n+1)) := by omega

-- Difference-set construction at the base and affine progression span.
theorem omit_double (T b d : Int) : T - d + b = T + (b-d) := by omega

theorem ap_span (m n tri : Int) :
    (n*(m-n)+tri+m-1)-tri+1 = (n+1)*(m-n)+n := by grind

theorem ap_initial_budget (n : Int) :
    2*n+(n+1)+1 = (n+1)*2+n := by omega

theorem strict_initial_budget (n : Int) :
    2*n+(n+3) = (n+1)*2+n+1 := by omega

#print axioms amortized
#print axioms amortized_no_initial_credit
#print axioms first_deficit_cost
#print axioms protected_surplus
#print axioms pair_surplus
#print axioms first_pair_strict
#print axioms omit_double
#print axioms ap_span
#print axioms ap_initial_budget
#print axioms strict_initial_budget
end SunDouble62
