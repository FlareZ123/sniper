import Init

namespace SlackProjection138

theorem swap_row_le (a b ma mb : Nat) (hab : a ≤ b) (hm : ma ≤ mb) :
    ma * b + mb * a ≤ ma * a + mb * b := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hm
  rw [hd, Nat.add_mul, Nat.add_mul]
  have h := Nat.mul_le_mul_left d hab
  omega

theorem swap_deadline_le (pa pb ma mb : Nat) (hp : pb ≤ pa) (hm : mb ≤ ma) :
    mb * pa + ma * pb ≤ ma * pa + mb * pb := by
  have h := swap_row_le pb pa mb ma hp hm
  omega

theorem lift_prefix (p q count h : Nat) (hp : p ≤ q)
    (hc : count ≤ q - p + h) : p + count ≤ q + h := by omega

def first (j : Fin 3) : Nat := if j.val = 0 then 1 else 0
def firstTwo (j : Fin 3) : Nat := if j.val ≤ 1 then 1 else 0

def pairAllowed (s : Nat) (e f : Fin 3) : Prop :=
  2 * first e + first f ≤ s + 1 ∧
  2 * firstTwo e + firstTwo f ≤ s + 2

theorem pair_zero : ∀ e f : Fin 3, pairAllowed 0 e f ↔
    e.val = 2 ∨ (e.val = 1 ∧ f.val = 2) := by
  simp only [pairAllowed, first, firstTwo]
  decide

theorem pair_one : ∀ e f : Fin 3, pairAllowed 1 e f ↔
    ¬ (e.val = 0 ∧ f.val = 0) := by
  simp only [pairAllowed, first, firstTwo]
  decide

theorem pair_two : ∀ e f : Fin 3, pairAllowed 2 e f := by
  simp only [pairAllowed, first, firstTwo]
  decide

theorem low_count_example : ∀ x y z : Fin 2,
    (7 + x.val) + (7 + y.val) + (7 + z.val) +
      (if x.val = 0 then 1 else 0) + (if y.val = 0 then 1 else 0) +
      (if z.val = 0 then 1 else 0) ≤ 25 := by decide

def alpha (p : Fin 9) : Nat := if p.val = 5 ∨ p.val = 8 then 3 else 0
def beta (p : Fin 9) : Nat :=
  if p.val = 5 ∨ p.val = 8 then 3
  else if p.val = 1 ∨ p.val = 3 ∨ p.val = 4 then 2
  else if p.val = 2 then 1 else 0

theorem fraction_box : ∀ p : Fin 9, alpha p ≤ beta p ∧ beta p ≤ 3 := by decide

theorem fraction_matching : ∀ p q t : Fin 9,
    p.val + q.val + t.val ≤ 8 →
    alpha p + alpha q + alpha t ≤ 3 * (9 - (p.val + q.val + t.val)) ∧
    beta p + beta q + beta t ≤ 3 * (10 - (p.val + q.val + t.val)) := by decide

theorem fraction_pair_zero : ∀ p q : Fin 9, 2 * p.val + q.val = 8 →
    alpha p = 0 ∧ beta p + beta q ≤ 3 := by decide

theorem fraction_pair_one : ∀ p q : Fin 9, 2 * p.val + q.val = 7 →
    alpha p + alpha q ≤ 3 := by decide

theorem fraction_threshold : ∀ p : Fin 9,
    (3 * p.val = 8 → alpha p = 0 ∧ beta p = 0) ∧
    (3 * p.val = 7 → alpha p = 0) := by decide

#print axioms swap_row_le
#print axioms swap_deadline_le
#print axioms lift_prefix
#print axioms pair_zero
#print axioms pair_one
#print axioms pair_two
#print axioms low_count_example
#print axioms fraction_box
#print axioms fraction_matching
#print axioms fraction_pair_zero
#print axioms fraction_pair_one
#print axioms fraction_threshold

end SlackProjection138
