import Std

namespace House75
abbrev Color (q : Nat) := Fin q

def proper (a b c d r : Color q) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a ∧ a ≠ r ∧ b ≠ r

def offsetsA : Fin 5 → Fin 5 := fun d =>
  match d.val with | 1 => 4 | 2 => 1 | 3 => 1 | 4 => 3 | _ => 0

def offsetsB : Fin 5 → Fin 5 := fun d =>
  match d.val with | 1 => 3 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0

def offsetsR : Fin 5 → Fin 5 := fun d =>
  match d.val with | 1 => 3 | 2 => 4 | 3 => 4 | 4 => 3 | _ => 0

def A (b r : Fin 5) : Fin 5 := b + offsetsA (r-b)
def B (a r : Fin 5) : Fin 5 := a + offsetsB (r-a)
def R (a b : Fin 5) : Fin 5 := a + offsetsR (b-a)

theorem triangle_five : ∀ a b r : Fin 5, a ≠ b → a ≠ r → b ≠ r →
    A b r = a ∨ B a r = b ∨ R a b = r := by decide

theorem house_five (a b c d r : Fin 5) (h : proper a b c d r) :
    A b r = a ∨ B a r = b ∨ R a b = r :=
  triangle_five a b r h.1 h.2.2.2.2.1 h.2.2.2.2.2

-- Exact scalar bottleneck in the six-color counting reduction.
theorem local_four (x y i : Nat) (hx : x ≤ 5) (hy : y ≤ 5)
    (hi : i ≤ min x y) (hc : x*y ≤ x+y+i) : x+y ≤ 6 := by
  have h : ∀ x y i : Fin 6, i.val ≤ min x.val y.val →
      x.val*y.val ≤ x.val+y.val+i.val → x.val+y.val ≤ 6 := by decide
  exact h ⟨x, by omega⟩ ⟨y, by omega⟩ ⟨i, by omega⟩ hi hc

theorem sum_le {α : Type} (l : List α) (s t : α → Nat)
    (hle : ∀ a ∈ l, t a ≤ s a) : (l.map t).sum ≤ (l.map s).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hle a (by simp)) (ih (fun b hb => hle b (by simp [hb])))

-- For nonnegative scores, the only way to meet an aggregate lower bound
-- exactly is for every score to equal its pointwise lower bound.
theorem sum_saturation {α : Type} (l : List α) (s t : α → Nat)
    (hle : ∀ a ∈ l, t a ≤ s a)
    (heq : (l.map s).sum = (l.map t).sum) : ∀ a ∈ l, s a = t a := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hhead := hle a (by simp)
    have htail : ∀ b ∈ l, t b ≤ s b := fun b hb => hle b (by simp [hb])
    have hsum := sum_le l s t htail
    simp only [List.map_cons, List.sum_cons] at heq
    have hh : s a = t a := by omega
    have htailEq : (l.map s).sum = (l.map t).sum := by omega
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with h | h
    · subst b; exact hh
    · exact ih htail htailEq b h

#print axioms triangle_five
#print axioms house_five
#print axioms local_four
#print axioms sum_saturation
end House75
