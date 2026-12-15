import Lean

/- Supporting formal core for the balanced-conductor theorem.
   The Fourier/Galois reduction and the graph/weight bookkeeping are analytic. -/
namespace BalancedConductor130

abbrev Triple := Nat × Nat × Nat

def da (xs : List Triple) : Nat := (xs.map (fun x => x.1)).sum
def db (xs : List Triple) : Nat := (xs.map (fun x => x.2.1)).sum
def dc (xs : List Triple) : Nat := (xs.map (fun x => x.2.2)).sum

theorem degree_bound (xs : List Triple)
    (h : ∀ t ∈ xs, t.2.2 ≤ max t.1 t.2.1) : dc xs ≤ da xs + db xs := by
  induction xs with
  | nil => simp [da, db, dc]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.2.2 ≤ max u.1 u.2.1 := by
      intro u hu; exact h u (by simp [hu])
    have hi := ih hs
    simp only [da, db, dc, List.map_cons, List.sum_cons] at hi ⊢
    omega

theorem exact_degree_cover (xs : List Triple)
    (h : ∀ t ∈ xs, t.2.2 ≤ max t.1 t.2.1)
    (heq : dc xs = da xs + db xs) :
    ∀ t ∈ xs, (t.1 = 0 ∨ t.2.1 = 0) ∧ t.2.2 = t.1 + t.2.1 := by
  induction xs with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.2.2 ≤ max u.1 u.2.1 := by
      intro u hu; exact h u (by simp [hu])
    have hb := degree_bound ts hs
    simp only [da, db, dc, List.map_cons, List.sum_cons] at heq hb
    have htEq : t.2.2 = t.1 + t.2.1 := by omega
    have hsEq : dc ts = da ts + db ts := by
      simp only [da, db, dc]; omega
    intro u hu
    simp only [List.mem_cons] at hu
    rcases hu with rfl | hu
    · exact ⟨by omega, htEq⟩
    · exact ih hs hsEq u hu

/- The high-pure implication is a degree abstraction of the two-axis
   conductor rule.  If a coordinate is zero in one summand, the target
   conductor on that coordinate equals that of the other summand. -/
theorem descending_force (m s ax ay bx byy : Nat)
    (hsm : s < m) (hs : 0 < s)
    (hAx : m ≤ ax + bx) (hAy : s ≤ ay + byy)
    (hpa : s < ax + ay → ax = 0 ∨ ay = 0)
    (hpb : s < bx + byy → bx = 0 ∨ byy = 0)
    (hax0 : ax = 0 → bx = m) (hbx0 : bx = 0 → ax = m)
    (hay0 : ay = 0 → byy = s) (hby0 : byy = 0 → ay = s) :
    (ax = m ∧ ay = 0 ∧ bx = 0 ∧ byy = s) ∨
    (bx = m ∧ byy = 0 ∧ ax = 0 ∧ ay = s) := by
  have hhigh : s < ax + ay ∨ s < bx + byy := by omega
  rcases hhigh with ha | hb
  · rcases hpa ha with h | h
    · have h1 := hax0 h
      have h2 := hpb (by omega : s < bx + byy)
      rcases h2 with h2 | h2
      · omega
      · have h3 := hby0 h2; omega
    · have h1 := hay0 h
      have h2 : bx = 0 := by
        by_cases hz : bx = 0
        · exact hz
        · have hh := hpb (by omega : s < bx + byy)
          omega
      have h3 := hbx0 h2
      exact Or.inl ⟨h3, h, h2, h1⟩
  · rcases hpb hb with h | h
    · have h1 := hbx0 h
      have h2 := hpa (by omega : s < ax + ay)
      rcases h2 with h2 | h2
      · omega
      · have h3 := hay0 h2; omega
    · have h1 := hby0 h
      have h2 : ax = 0 := by
        by_cases hz : ax = 0
        · exact hz
        · have hh := hpa (by omega : s < ax + ay)
          omega
      have h3 := hax0 h2
      exact Or.inr ⟨h3, h, h2, h1⟩

/- Reflection recurrence on one conductor coordinate along a selected
   edge cycle.  A label occurs once, and hence a closed even cycle is
   impossible.  For an odd cycle, an unlabelled A-coordinate alternates. -/
def walk (C : Int) (labels : List Bool) (x : Int) : Int :=
  labels.foldl (fun y b => C - (if b then 1 else 0) - y) x

theorem walk_false (C x : Int) (n : Nat) :
    walk C (List.replicate n false) x = if n % 2 = 0 then x else C-x := by
  induction n generalizing x with
  | zero => simp [walk]
  | succ n ih =>
    simp only [List.replicate_succ, walk, List.foldl_cons, Bool.false_eq_true, ite_false]
    change walk C (List.replicate n false) (C - 0 - x) = _
    rw [ih]
    split <;> split <;> omega

theorem one_label_even_cycle (C x : Int) (l r : Nat)
    (h : (l + 1 + r) % 2 = 0) :
    walk C (List.replicate l false ++ [true] ++ List.replicate r false) x ≠ x := by
  simp only [walk, List.foldl_append, List.foldl_cons, List.foldl_nil, ite_true]
  change walk C (List.replicate r false) (C - 1 - walk C (List.replicate l false) x) ≠ x
  rw [walk_false, walk_false]
  split <;> split <;> omega

theorem no_odd_cycle (C x : Int) (n : Nat)
    (hn : n % 2 = 1) (hC : 0 < C) (hx : x = 0 ∨ x = C) :
    walk C (List.replicate n false) x ≠ x := by
  rw [walk_false]
  split <;> omega

theorem strict_budget (cost rest gap : Nat)
    (h : 2*rest ≤ cost) (hg : gap < rest) : rest + gap < cost := by omega

theorem threshold_even_example :
    (1008 : Nat)^5 ≥ 128 * 1031^4 := by decide

theorem threshold_odd_example :
    (1008 : Nat)^4 ≥ 64 * 1031^3 := by decide

#print axioms degree_bound
#print axioms exact_degree_cover
#print axioms descending_force
#print axioms walk_false
#print axioms one_label_even_cycle
#print axioms no_odd_cycle
#print axioms strict_budget
#print axioms threshold_even_example
#print axioms threshold_odd_example
end BalancedConductor130
