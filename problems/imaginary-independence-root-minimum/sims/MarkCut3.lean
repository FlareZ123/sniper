import Std
set_option warningAsError true

namespace MarkCut3

-- A one-vertex cover of the base cut that also hits every defect of a mark.
def ServesAt {V : Type} (E : V → V → Prop) (D : V → Prop) (u : V) : Prop :=
  (∀ a b, E a b → u = a ∨ u = b) ∧ (∀ a, D a → a = u)

-- If both marks miss a forced vertex, any service center is forced.
theorem forced_center {V : Type} (E : V → V → Prop) (Da Db F : V → Prop)
    (ha : ∃ a, F a ∧ Da a) (hb : ∃ b, F b ∧ Db b)
    (h : ∃ u, ServesAt E Da u ∨ ServesAt E Db u) :
    ∃ u, F u ∧ (∀ a b, E a b → u = a ∨ u = b) := by
  obtain ⟨a, hFa, hDa⟩ := ha
  obtain ⟨b, hFb, hDb⟩ := hb
  obtain ⟨u, h|h⟩ := h
  · have eq := h.2 a hDa
    exact ⟨u, eq ▸ hFa, h.1⟩
  · have eq := h.2 b hDb
    exact ⟨u, eq ▸ hFb, h.1⟩

-- Thus a cut edge whose endpoints are both free cannot be serviced.
theorem no_free_edge {V : Type} (E : V → V → Prop) (Da Db F : V → Prop)
    (ha : ∃ a, F a ∧ Da a) (hb : ∃ b, F b ∧ Db b)
    (h : ∃ u, ServesAt E Da u ∨ ServesAt E Db u)
    {a b : V} (he : E a b) (hfa : ¬ F a) (hfb : ¬ F b) : False := by
  obtain ⟨u, hF, hs⟩ := forced_center E Da Db F ha hb h
  rcases hs a b he with heq|heq
  · exact hfa (heq ▸ hF)
  · exact hfb (heq ▸ hF)

-- For the full free-column cut, if every edge target is free, all sources agree.
theorem one_forced_row {V : Type} (E : V → V → Prop) (F : V → Prop)
    (hcenter : ∃ u, F u ∧ (∀ a b, E a b → u = a ∨ u = b))
    (hcol : ∀ a b, E a b → ¬ F b) :
    ∃ u, F u ∧ ∀ a b, E a b → a = u := by
  obtain ⟨u, hu, hc⟩ := hcenter
  refine ⟨u, hu, ?_⟩
  intro a b he
  rcases hc a b he with h|h
  · exact h.symm
  · exact False.elim (hcol a b he (h ▸ hu))

-- A nonempty set of free Q-defects can serve at most one active singleton.
theorem active_singletons_at_most_two {V : Type} (I A B : List V)
    (hI : I.Nodup) (hA : A ≠ []) (hB : B ≠ [])
    (h : ∀ i, i ∈ I → (∀ a, a ∈ A → a = i) ∨ (∀ b, b ∈ B → b = i)) :
    I.length ≤ 2 := by
  cases A with
  | nil => exact False.elim (hA rfl)
  | cons a as =>
    cases B with
    | nil => exact False.elim (hB rfl)
    | cons b bs =>
      have sub : I ⊆ [a,b] := by
        intro i hi
        rcases h i hi with h1|h2
        · have e := h1 a (by simp)
          simp [e]
        · have e := h2 b (by simp)
          simp [e]
      simpa using hI.length_le_of_subset sub

-- Every list of increments has sum of squares at most its squared sum.
theorem sum_squares_le (xs : List Nat) :
    (xs.map (fun x => x*x)).sum ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
    omega

-- Bound a weighted increment sum by one maximum coefficient.
theorem weighted_le (xs : List (Nat × Nat)) (c : Nat)
    (h : ∀ p, p ∈ xs → p.1 ≤ c) :
    (xs.map (fun p => p.1*p.2)).sum ≤ c * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp : p.1 ≤ c := h p (by simp)
    have ht : ∀ q, q ∈ xs → q.1 ≤ c := by
      intro q hq
      exact h q (by simp [hq])
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right p.2 hp) (ih ht)

-- Exact scalar score expansion for a block with activity indicator alpha.
theorem score_expand (l d a : Nat) :
    (l+d)*(l+d)+a*(l+d) = l*l+a*l+d*d+(2*l+a)*d := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.two_mul]
  rw [Nat.mul_comm d l]
  omega

-- Representative r=13, q=8, f=2, k=3 caps for both marks missing
-- one forced Q-vertex and one free Q-vertex. Exhaustive block compositions.
def cap211 (a b c : Nat) : Nat :=
  a*a+b*b+c*c+max (a+b) (max (a+c) (b+c))

theorem cap_13_8_f2_k3 : ∀ a b c : Fin 7,
    0 < a.val → 0 < b.val → 0 < c.val → a.val+b.val+c.val=6 →
    14 + cap211 a.val b.val c.val ≤ 37 := by decide

theorem cap_13_8_f2_k3_attained : 14 + cap211 4 1 1 = 37 := by decide

#print axioms forced_center
#print axioms no_free_edge
#print axioms one_forced_row
#print axioms active_singletons_at_most_two
#print axioms sum_squares_le
#print axioms weighted_le
#print axioms score_expand
#print axioms cap_13_8_f2_k3
#print axioms cap_13_8_f2_k3_attained
end MarkCut3
