import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace WindmillReview95

-- A blade is losing under a center hypothesis precisely when its
-- actual observation belongs to the corresponding safe set.
def Safe {B C T : Type} (A : B → C → T → Prop)
    (obs : B → T) (x : C) : Prop := ∀ b, A b x (obs b)

theorem separation_iff_unique {B C T : Type} (A : B → C → T → Prop) :
    (∀ x y : C, x ≠ y → ∃ b : B, ∀ t : T, ¬ (A b x t ∧ A b y t)) ↔
    (∀ (obs : B → T) (x y : C), Safe A obs x → Safe A obs y → x = y) := by
  classical
  constructor
  · intro h obs x y hx hy
    apply Classical.byContradiction
    intro hn
    obtain ⟨b, hb⟩ := h x y hn
    exact hb (obs b) ⟨hx b, hy b⟩
  · intro h x y hxy
    apply Classical.byContradiction
    intro hn
    have he (b : B) : ∃ t : T, A b x t ∧ A b y t := by
      apply Classical.byContradiction
      intro hno
      exact hn ⟨b, fun t ht => hno ⟨t, ht⟩⟩
    let obs : B → T := fun b => Classical.choose (he b)
    have hx : Safe A obs x := fun b => (Classical.choose_spec (he b)).1
    have hy : Safe A obs y := fun b => (Classical.choose_spec (he b)).2
    exact hxy (h obs x y hx hy)

-- The actual literal peripheral rules, on all center and peripheral colors.
def tab6 (s z : Nat) : Nat :=
  if s = 0 then ([0,3,3,4,1,3] : List Nat)[z]! else ([0,2,4,1,1,2] : List Nat)[z]!
def tab7 (z : Nat) : Nat := ([0,3,3,5,5,2,2] : List Nat)[z]!
def guess6 (s : Fin 2) (x a : Fin 6) : Nat :=
  (x.val + tab6 s.val ((a.val + 6 - x.val) % 6)) % 6
def guess7 (s : Fin 3) (x a : Fin 7) : Nat :=
  let d := s.val + 1
  let inv := ([1,4,5] : List Nat)[s.val]!
  (x.val + d * tab7 ((inv * (a.val + 7 - x.val)) % 7)) % 7

def legal {q : Nat} (x y a b : Fin q) : Prop :=
  a ≠ b ∧ a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y
instance {q : Nat} (x y a b : Fin q) : Decidable (legal x y a b) :=
  inferInstanceAs (Decidable (a ≠ b ∧ a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y))

def hits {q : Nat} (g : Fin q → Fin q → Nat) (x a b : Fin q) : Prop :=
  g x a = b.val ∨ g x b = a.val
instance {q : Nat} (g : Fin q → Fin q → Nat) (x a b : Fin q) : Decidable (hits g x a b) :=
  inferInstanceAs (Decidable (g x a = b.val ∨ g x b = a.val))

theorem six_full_pairs : ∀ x y : Fin 6, x ≠ y → ∃ s : Fin 2,
    ∀ a b : Fin 6, legal x y a b → hits (guess6 s) x a b ∨ hits (guess6 s) y a b := by decide

theorem seven_full_pairs : ∀ x y : Fin 7, x ≠ y → ∃ s : Fin 3,
    ∀ a b : Fin 7, legal x y a b → hits (guess7 s) x a b ∨ hits (guess7 s) y a b := by decide

-- Safe sets include both peripheral properness and avoidance of the center.
def A6 (s : Fin 2) (x : Fin 6) (t : Fin 6 × Fin 6) : Prop :=
  t.1 ≠ t.2 ∧ t.1 ≠ x ∧ t.2 ≠ x ∧ ¬ hits (guess6 s) x t.1 t.2
def A7 (s : Fin 3) (x : Fin 7) (t : Fin 7 × Fin 7) : Prop :=
  t.1 ≠ t.2 ∧ t.1 ≠ x ∧ t.2 ≠ x ∧ ¬ hits (guess7 s) x t.1 t.2

theorem six_unique (obs : Fin 2 → Fin 6 × Fin 6) (x y : Fin 6)
    (hx : Safe A6 obs x) (hy : Safe A6 obs y) : x = y := by
  apply (separation_iff_unique A6).mp _ obs x y hx hy
  intro x y hxy
  obtain ⟨s, hs⟩ := six_full_pairs x y hxy
  refine ⟨s, ?_⟩
  intro t h
  obtain ⟨h1,h2⟩ := h
  exact (hs t.1 t.2 ⟨h1.1,h1.2.1,h2.2.1,h1.2.2.1,h2.2.2.1⟩).elim h1.2.2.2 h2.2.2.2

theorem seven_unique (obs : Fin 3 → Fin 7 × Fin 7) (x y : Fin 7)
    (hx : Safe A7 obs x) (hy : Safe A7 obs y) : x = y := by
  apply (separation_iff_unique A7).mp _ obs x y hx hy
  intro x y hxy
  obtain ⟨s, hs⟩ := seven_full_pairs x y hxy
  refine ⟨s, ?_⟩
  intro t h
  obtain ⟨h1,h2⟩ := h
  exact (hs t.1 t.2 ⟨h1.1,h1.2.1,h2.2.1,h1.2.2.1,h2.2.2.1⟩).elim h1.2.2.2 h2.2.2.2

-- Count saturation: if every element is hit at least once and the total
-- hit budget is the number of elements, then each element is hit exactly once.
theorem sum_ge_length (l : List Nat) (h : ∀ a ∈ l, 1 ≤ a) : l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun b hb => h b (by simp [hb]))
    simp at *
    omega

theorem saturated_hits (l : List Nat) (h : ∀ a ∈ l, 1 ≤ a)
    (hb : l.sum ≤ l.length) : ∀ a ∈ l, a = 1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ l, 1 ≤ b := fun b hb => h b (by simp [hb])
    have hs := sum_ge_length l ht
    simp only [List.sum_cons, List.length_cons] at hb
    have ha1 : a = 1 := by omega
    have htail : l.sum ≤ l.length := by omega
    intro b hb
    rcases List.mem_cons.mp hb with rfl | hm
    · exact ha1
    · exact ih ht htail b hm

-- Alternating hit-counts along any path of separated center hypotheses.
theorem alternating_path (f : Nat → Nat) (k : Nat)
    (h : ∀ i < k, f i + f (i+1) = 1) :
    (k % 2 = 0 → f k = f 0) ∧ (k % 2 = 1 → f k + f 0 = 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hk := h k (by omega)
    constructor
    · intro he
      have ho : k % 2 = 1 := by omega
      have hs := hp.2 ho
      omega
    · intro ho
      have he : k % 2 = 0 := by omega
      have hs := hp.1 he
      omega

theorem no_odd_closed_walk (f : Nat → Nat) (k : Nat)
    (h : ∀ i < k, f i + f (i+1) = 1)
    (hclose : f k = f 0) (hodd : k % 2 = 1) : False := by
  have hs := (alternating_path f k h).2 hodd
  omega

theorem hourglass_upper_arithmetic : 42^2 < 7*18^2 := by decide

theorem eight_common_safe_arithmetic : 4*6 < 6*5 := by decide

theorem rank3_three_blades_edge_budget : 2*11+20 < 45 := by decide

#print axioms separation_iff_unique
#print axioms six_full_pairs
#print axioms seven_full_pairs
#print axioms six_unique
#print axioms seven_unique
#print axioms sum_ge_length
#print axioms saturated_hits
#print axioms alternating_path
#print axioms no_odd_closed_walk
#print axioms hourglass_upper_arithmetic
#print axioms eight_common_safe_arithmetic
#print axioms rank3_three_blades_edge_budget
end WindmillReview95
