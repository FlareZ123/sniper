import Std

namespace SteinerCoins20

-- A copy of a coin extends an integer interval whenever the shift is
-- no larger than the old interval length plus one.
theorem interval_step (A : Int → Prop) (a b w : Int)
    (hw : 0 ≤ w ∧ w ≤ b-a+1)
    (hA : ∀ x, a ≤ x → x ≤ b → A x) :
    ∀ x, a ≤ x → x ≤ b+w → A x ∨ A (x-w) := by
  intro x h1 h2
  by_cases hx : x ≤ b
  · exact Or.inl (hA x h1 hx)
  · exact Or.inr (hA (x-w) (by omega) (by omega))

-- One odd switch joins the even interval to its translate.
theorem odd_seed (q W x : Int) (hq : q % 2 = 1) (hq0 : 0 ≤ q)
    (hx : q ≤ x ∧ x ≤ W) :
    (0 ≤ x ∧ x ≤ W ∧ x % 2 = 0) ∨
    (0 ≤ x-q ∧ x-q ≤ W ∧ (x-q) % 2 = 0) := by
  omega

theorem scale_gate (old new base : Int)
    (hbase : 0 ≤ base) (h1 : base ≤ 2*old) (h2 : new ≤ 4*base) :
    new ≤ 16*old := by omega

theorem sum_lower (xs : List Int) (F : Int)
    (h : ∀ x ∈ xs, F ≤ x) : (xs.length : Int)*F ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons, Int.natCast_succ, Int.add_mul]
    omega

theorem internal_edges_gate (xs : List Int) (F k : Int)
    (hF : 0 < F) (h : ∀ x ∈ xs, F ≤ x) (hsmall : xs.sum < k*F) :
    (xs.length : Int) < k := by
  have hh := sum_lower xs F h
  by_cases hn : (xs.length : Int) < k
  · exact hn
  · have hmul := Int.mul_le_mul_of_nonneg_right (show k ≤ (xs.length : Int) by omega) (Int.le_of_lt hF)
    omega

theorem tail_gate (L c : Int) (h : 0 ≤ c ∧ c < L) :
    0 ≤ L-1-c ∧ (L-1)-(L-1-c)+1 > c := by omega

#print axioms interval_step
#print axioms odd_seed
#print axioms scale_gate
#print axioms sum_lower
#print axioms internal_edges_gate
#print axioms tail_gate
end SteinerCoins20
