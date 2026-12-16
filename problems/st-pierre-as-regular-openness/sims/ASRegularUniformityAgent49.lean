import Lean

/-! Auxiliary logical lemmas for the AS-regular openness review.
These are not a formalization of rings, graded modules, localization, or Ext.
The hypotheses explicitly encode the corresponding elementary algebraic laws. -/

namespace ASRegularUniformity

/-- Finite many local annihilators have one common annihilator in a multiplicative set.
The two preservation hypotheses are the two scalar-action associativity/centrality
consequences; no commutativity of the ambient module is assumed. -/
theorem commonAnnihilator {S X : Type} (ok : S → Prop)
    (one : S) (mul : S → S → S) (ann : S → X → Prop)
    (hOne : ok one)
    (hMul : ∀ s t, ok s → ok t → ok (mul s t))
    (hLeft : ∀ s t x, ann s x → ann (mul s t) x)
    (hRight : ∀ s t x, ann t x → ann (mul s t) x)
    (xs : List X)
    (hex : ∀ x ∈ xs, ∃ s, ok s ∧ ann s x) :
    ∃ s, ok s ∧ ∀ x ∈ xs, ann s x := by
  induction xs with
  | nil => exact ⟨one, hOne, by simp⟩
  | cons a xs ih =>
    obtain ⟨s, hs, ha⟩ := hex a (by simp)
    obtain ⟨t, ht, htail⟩ := ih (by
      intro x hx
      exact hex x (by simp [hx]))
    refine ⟨mul s t, hMul s t hs ht, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hLeft s t x ha
    · exact hRight s t x (htail x hx)

/-- A lower-degree term in grade n of a bounded-below graded module. -/
structure LowerTerm (V R : Nat → Type) (n : Nat) where
  i : Nat
  lt : i < n
  x : V i
  a : R (n - i)

/-- Graded Nakayama in its well-founded form: if every element is a finite sum
of positive-degree multiples of lower-degree elements, the module is zero.
V may model a quotient module and its grading can be translated to start at 0.
The scalar action maps the zero element to zero; addition has a zero identity. -/
theorem gradedNakayama (V R : Nat → Type)
    (zero : ∀ n, V n) (add : ∀ n, V n → V n → V n)
    (act : ∀ i n, i < n → V i → R (n-i) → V n)
    (hadd : ∀ n x, add n (zero n) x = x)
    (hact : ∀ i n (h : i < n) a, act i n h (zero i) a = zero n)
    (hgen : ∀ n (x : V n), ∃ ts : List (LowerTerm V R n),
      x = ts.foldr (fun t acc => add n (act t.i n t.lt t.x t.a) acc) (zero n)) :
    ∀ n (x : V n), x = zero n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro x
    obtain ⟨ts, rfl⟩ := hgen n x
    induction ts with
    | nil => rfl
    | cons t ts hts =>
      simp only [List.foldr_cons]
      rw [ih t.i t.lt t.x, hact, hadd, hts]

#print axioms commonAnnihilator
#print axioms gradedNakayama
end ASRegularUniformity
